import { $, el, button, imageManifest, imageNode, money, statusBox } from './common.js';
import { readCart, changeCart } from './shopping.js';

const root = $('#shopping-content');
const checkout = document.body.dataset.page === 'checkout';
const photos = await imageManifest();
const link = (text, href, className = 'text-link') => el('a', { href, class: className, text });
function summary(cart) {
  const box = el('aside', { class: 'order-summary' }, el('h2', { text: 'Order summary' }));
  if (checkout) {
    for (const item of cart.items) box.append(el('div', { class: 'summary-line' },
      el('span', { text: item.name + ' × ' + item.quantity }), el('span', { text: money(item.line_total) })));
  } else {
    box.append(el('div', { class: 'summary-line' }, el('span', { text: 'Items' }), el('span', { text: cart.count })));
  }
  box.append(el('div', { class: 'summary-total' }, el('strong', { text: 'Subtotal' }), el('strong', { text: money(cart.total) })));
  if (!checkout) box.append(link('Continue to checkout', 'checkout.html', 'button'));
  return box;
}

let busy = false;
async function editCart(method, item, quantity, alert) {
  if (busy) return;
  busy = true;
  const controls = [...root.querySelectorAll('button,input')];
  controls.forEach(control => { control.disabled = true; });
  try {
    const data = await changeCart(method, item.id, quantity);
    render(data);
    const target = document.getElementById('qty-' + item.id) || root.querySelector('input,a');
    target?.focus();
  } catch (error) { alert.textContent = error.message; }
  finally { controls.forEach(control => { control.disabled = false; }); busy = false; }
}
function cartLine(item) {
  const productLink = 'product-link.php?slug=' + encodeURIComponent(item.slug);
  const quantity = el('input', { id: 'qty-' + item.id, type: 'number', value: item.quantity, min: 1, max: 9999, required: true, 'aria-label': 'Quantity of ' + item.name });
  const alert = el('div', { class: 'inline-error', role: 'alert' });
  const form = el('form', { class: 'line-controls' }, el('label', {}, 'Qty ', quantity), el('button', { type: 'submit', class: 'text-link', text: 'Update' }),
    button('Remove', () => editCart('DELETE', item, undefined, alert), 'remove-button'));
  form.addEventListener('submit', event => { event.preventDefault(); editCart('PUT', item, quantity.valueAsNumber, alert); });
  return el('article', { class: 'cart-line' }, el('a', { href: productLink, tabindex: -1, 'aria-hidden': 'true' }, imageNode(photos[item.slug]?.image, '', '', true)),
    el('div', { class: 'line-info' }, el('h2', {}, link(item.name, productLink, 'line-name')), el('p', { text: money(item.price) + ' each' }), form, alert),
    el('strong', { class: 'line-total', text: money(item.line_total) }));
}
function deliveryForm(cart) {
  const form = el('form', { class: 'delivery-form' }, el('h2', { text: 'Delivery details' }));
  const fields = [
    ['Name', 'name', 'text', 'name'], ['Phone number', 'phone', 'tel', 'tel'],
    ['Delivery address', 'address', 'textarea', 'street-address'], ['Order notes (optional)', 'notes', 'textarea', 'off']
  ];
  for (const [label, name, type, autocomplete] of fields) {
    const input = el(type === 'textarea' ? 'textarea' : 'input', { name, type: type === 'textarea' ? null : type,
      autocomplete, required: name !== 'notes', maxlength: type === 'textarea' ? 500 : 100, rows: 2 });
    form.append(el('label', {}, label, input));
  }
  form.append(el('div', { class: 'payment-method' }, el('strong', { text: 'Pay on delivery' })),
    el('p', { class: 'checkout-note', text: 'Preview checkout. You can review your order here. Live ordering will be available when the team connects checkout.' }),
    el('button', { type: 'submit', class: 'button', text: 'Review order' }));
  form.addEventListener('submit', async event => {
    event.preventDefault();
    const submit = form.querySelector('[type=submit]');
    submit.disabled = true;
    const status = form.querySelector('[role=alert]') || el('p', { role: 'alert' });
    status.textContent = '';
    try {
      const current = await readCart();
      if (JSON.stringify(current.items) !== JSON.stringify(cart.items)) { render(current); root.prepend(el('p', { role: 'status', text: 'Your cart changed. Please review the updated items.' })); return; }
      const address = new FormData(form);
      const review = el('section', { class: 'delivery-form review-box', tabindex: -1 }, el('h2', { text: 'Review your order' }),
        el('h3', { text: 'Deliver to' }), ...['name','phone','address','notes'].filter(key => address.get(key)).map(key => el('p', { text: address.get(key) })),
        el('h3', { text: 'Pay on delivery' }), el('p', { text: 'This checkout preview ends here. Your cart is saved and no order has been submitted.' }),
        button('Edit delivery details', () => { review.replaceWith(form); form.querySelector('input').focus(); }, 'button'), link('Back to cart', 'cart.html'));
      form.replaceWith(review); review.focus();
    } catch (error) { status.textContent = error.message; form.append(status); }
    finally { submit.disabled = false; }
  });
  return form;
}
function render(cart) {
  if (!cart.items.length) {
    root.replaceChildren(statusBox('Your cart is empty', 'Choose a product from the catalogue to start your order.', link('Browse products', 'all-products.html#catalogue', 'button')));
  } else {
    root.replaceChildren(el('div', { class: 'basket-layout' }, checkout ? deliveryForm(cart) : el('div', { class: 'cart-lines' }, ...cart.items.map(cartLine), link('Continue shopping', 'all-products.html')), summary(cart)));
  }
}
async function load() {
  try { render(await readCart()); }
  catch (error) { root.replaceChildren(statusBox('Cart unavailable', error.message, button('Try again', load))); }
  finally { root.setAttribute('aria-busy', 'false'); }
}
window.addEventListener('pageshow', event => { if (event.persisted) load(); });
load();
