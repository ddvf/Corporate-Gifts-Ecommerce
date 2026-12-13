import { storeFetch, el } from './js/common.js';
import { orderArtwork } from './js/order-artwork.js';

const form = document.querySelector('#quote-form');
const submit = form.querySelector('[type=submit]');
const status = document.querySelector('#status');
const list = document.querySelector('#cart-items');
const artwork = orderArtwork();
let cart;
let pending = Promise.resolve();

async function request(endpoint, options = {}) {
  const response = await storeFetch('../api/' + endpoint, { credentials: 'same-origin', ...options });
  const payload = await response.json().catch(() => ({}));
  if (!response.ok || !payload.success) {
    throw new Error(payload.message || 'Something went wrong. Check your connection and try again.');
  }
  return payload.data;
}

function errorMessage(message) {
  status.textContent = message;
  status.hidden = !message;
  status.classList.add('error');
  if (message) status.scrollIntoView({ block: 'nearest' });
}

function summary() {
  const empty = !cart.items.length;
  document.querySelector('#item-count').textContent = empty ? '' : cart.item_count.toLocaleString('en') + ' units';
  document.querySelector('#quote-details').hidden = empty;
  submit.disabled = empty;
  if (empty) {
    list.replaceChildren(el('p', { class: 'muted', text: 'Your quote basket is empty. Choose a gift to get started.' }));
  }
  document.querySelector('.add-gifts').textContent = empty ? 'Browse all products →' : '+ Add more gifts';
}

function lineKey(item) {
  return item.product_id + ':' + item.option_ids.join(',');
}

// Serialize changes so a quick series of edits cannot submit an older quantity.
// Keep the other rows mounted, including their file inputs.
function update(row, method) {
  const qty = row.querySelector('.qty');
  if (method === 'PUT' && !qty.reportValidity()) return;
  const quantity = qty.valueAsNumber;
  const removing = method === 'DELETE';
  if (removing) row.inert = true;
  pending = pending.then(async () => {
    const item = cart.items.find(item => lineKey(item) === row.dataset.key);
    if (!item || (!removing && quantity === item.quantity)) return;
    try {
      const next = await request('cart.php', {
        method, headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ product_id: item.product_id, option_ids: item.option_ids, quantity })
      });
      const expected = cart.items.filter(line => !removing || line !== item);
      if (expected.length !== next.items.length || expected.some((line, i) =>
        lineKey(line) !== lineKey(next.items[i]) || next.items[i].quantity !== (line === item ? quantity : line.quantity))) {
        throw new Error('Your selection changed in another tab. Refresh to review it.');
      }
      cart = next;
      if (removing) row.remove();
      summary();
      errorMessage('');
      document.dispatchEvent(new Event('cart:updated'));
    } catch (error) {
      row.inert = false;
      errorMessage(error.message);
    }
  });
}

function renderItem(item) {
  const row = el('article', { class: 'cart-line', 'data-key': lineKey(item) });
  const info = el('div', {}, el('a', { class: 'product-name', text: item.name,
    href: 'product.html?slug=' + encodeURIComponent(item.slug) }),
    el('div', { class: 'muted', text: [item.sku, item.option_label].filter(Boolean).join(' · ') }));
  row.append(el('div', { class: 'cart-product' },
    el('img', { width: 84, height: 84, loading: 'lazy', alt: '', src: item.image || 'assets/image-pending.svg' }), info));

  const qty = el('input', { class: 'qty', type: 'number', inputmode: 'numeric', required: true,
    min: 50, max: 65535, value: item.quantity, 'aria-label': 'Quantity for ' + item.name });
  const step = delta => {
    const button = el('button', { type: 'button', text: delta < 0 ? '−' : '+',
      'aria-label': (delta < 0 ? 'Decrease' : 'Increase') + ' quantity for ' + item.name });
    button.addEventListener('click', () => {
      qty.value = Math.max(50, Math.min(65535, (qty.valueAsNumber || 50) + delta));
      update(row, 'PUT');
    });
    return button;
  };
  qty.addEventListener('change', () => update(row, 'PUT'));
  const remove = el('button', { type: 'button', class: 'text-button remove', text: 'Remove' });
  remove.addEventListener('click', () => update(row, 'DELETE'));
  row.append(el('div', { class: 'line-tools' },
    el('div', { class: 'quote-stepper' }, step(-1), qty, step(1)), remove));

  const mode = el('select', { class: 'logo-mode', 'aria-label': 'Logo for ' + item.name },
    new Option('Use shared logo if added', 'shared'), new Option('Upload a different logo', 'custom'),
    new Option('No logo', 'none'));
  const file = el('input', { class: 'item-logo', type: 'file', accept: 'image/png,image/jpeg',
    'aria-label': 'Custom logo for ' + item.name });
  file.addEventListener('change', () => errorMessage(''));
  const upload = el('div', { class: 'field full', hidden: true }, file,
    el('small', { class: 'muted', text: 'PNG or JPG up to 2 MB' }));
  mode.addEventListener('change', () => {
    const custom = mode.value === 'custom';
    upload.hidden = !custom;
    file.required = custom;
    if (!custom) file.value = '';
  });
  row.append(el('div', { class: 'line-options form-grid' },
    el('div', { class: 'field' }, el('label', { text: 'Logo' }), mode),
    el('div', { class: 'field' }, el('label', { text: 'Instructions (optional)' }),
      el('input', { class: 'instructions', maxlength: 600, 'aria-label': 'Instructions for ' + item.name,
        placeholder: 'Colour, placement, finish…' })), upload));
  return row;
}

async function loadBasket() {
  try {
    cart = await request('cart.php');
    list.replaceChildren(...cart.items.map(renderItem));
    summary();
  } catch (error) {
    const retry = el('button', { type: 'button', class: 'button', text: 'Try again' });
    retry.addEventListener('click', loadBasket);
    list.replaceChildren(el('p', { class: 'error notice', text: error.message }), retry);
  }
}

async function attachItems(data) {
  const rows = [...list.querySelectorAll('.cart-line')];
  const items = [];
  for (const [index, row] of rows.entries()) {
    const item = cart.items[index];
    if (!item || lineKey(item) !== row.dataset.key || item.quantity !== row.querySelector('.qty').valueAsNumber) {
      throw new Error('A quantity was not saved. Check your selection and try again.');
    }
    const mode = row.querySelector('.logo-mode').value;
    if (mode === 'custom') {
      const file = row.querySelector('.item-logo').files[0];
      const error = new Error('Choose a valid PNG or JPG up to 2 MB for ' + item.name + '.');
      if (!file || !['image/png', 'image/jpeg'].includes(file.type) || file.size > 2097152) throw error;
      const url = URL.createObjectURL(file);
      try {
        const image = new Image();
        image.src = url;
        await image.decode();
      } catch { throw error; }
      finally { URL.revokeObjectURL(url); }
      data.set('logo_' + index, file);
    }
    items.push({ mode, instructions: row.querySelector('.instructions').value });
  }
  data.set('cart_version', cart.version);
  data.set('items', JSON.stringify(items));
}

function confirmation(reference) {
  const receipt = el('section', { class: 'quote-receipt card', tabindex: '-1', role: 'status' },
    el('span', { class: 'receipt-check', text: '✓', 'aria-hidden': 'true' }),
    el('h1', { class: 'page-title', text: window.AlqoudPages ? 'Quote preview complete' : 'Quote request received' }),
    el('p', { text: window.AlqoudPages
      ? 'This preview saved your request in this tab only. Nothing was sent to AlQoud Gifts.'
      : 'Thank you. Our team will be in touch shortly to discuss your quote.' }),
    el('p', { class: 'quote-reference', text: 'Reference ' + reference }),
    el('a', { class: 'button', href: 'all-products.html', text: 'Explore more gifts' }));
  document.querySelector('main').replaceChildren(receipt);
  document.title = receipt.querySelector('h1').textContent + ' | AlQoud Gifts';
  receipt.focus({ preventScroll: true });
  window.scrollTo(0, 0);
}

form.querySelector('[name=required_date]').min = new Intl.DateTimeFormat('sv-SE',
  { timeZone: 'Asia/Bahrain' }).format(new Date());

let sending = false;
form.addEventListener('submit', async event => {
  event.preventDefault();
  if (sending || submit.disabled) return;
  sending = true;
  const active = document.activeElement;
  if (active?.matches('.qty')) active.blur();
  form.inert = true;
  submit.textContent = 'Sending…';
  errorMessage('');
  try {
    await pending;
    if (list && !cart.items.length) return;
    const data = new FormData(form);
    const logo = await artwork.file();
    data.delete('logo');
    if (logo) {
      data.set('logo', logo);
      data.set('has_logo', '1');
    }
    if (list) await attachItems(data);
    const result = await request('quotes.php', { method: 'POST', body: data });
    if (!result?.reference) throw new Error('No reference was returned. Please check with our team.');
    artwork.clear();
    form.reset();
    confirmation(result.reference);
    document.dispatchEvent(new Event('cart:updated'));
  } catch (error) {
    errorMessage(error.message);
  } finally {
    sending = false;
    form.inert = false;
    submit.textContent = 'Send quote request';
  }
});

if (list) loadBasket();
else submit.disabled = false;
window.addEventListener('pageshow', e => { if (e.persisted && list && form.isConnected) loadBasket(); });
