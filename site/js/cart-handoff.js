import { el, storeFetch } from './common.js';

export const cartPage = 'cart.html';
const minimumQuantity = 50;
const comingSoon = 'The cart is coming soon.';

function notify(control, message) {
  const host = control.closest('dialog') || document.body;
  let notice = host.querySelector('.cart-route-notice');
  if (!notice) {
    notice = el('div', { class: 'cart-route-notice', role: 'status' });
    host.append(notice);
  }
  notice.textContent = message;
  clearTimeout(notice.hideTimer);
  notice.hideTimer = setTimeout(() => notice.remove(), 4500);
}

async function pageReady(control, path = cartPage, label = 'The cart') {
  try {
    let response = await fetch(path, { method: 'HEAD', cache: 'no-store' });
    if (response.status === 405 || response.status === 501) {
      response = await fetch(path, { cache: 'no-store' });
    }
    if (response.ok) return true;
    if ([404, 410].includes(response.status)) {
      notify(control, `${label} is coming soon.`);
      return false;
    }
  } catch {
    // An unreachable page must also stop the add before the cart is changed.
  }
  notify(control, `${label} is temporarily unavailable.`);
  return false;
}

export async function openTeamPage(link) {
  const path = link.getAttribute('href');
  if (await pageReady(link, path, link.dataset.teamPage)) location.assign(path);
}

export function addToCartForm(product, cardQuantity, selectedOptions) {
  if (product.price === null) {
    return el('a', { class: 'btn buy-button', href: 'product.html?slug=' + encodeURIComponent(product.slug) + '#request-quote', text: 'Request a quote' });
  }
  const quantity = el('input', {
    type: 'number', name: 'quantity', min: minimumQuantity, max: 65535, step: 1, required: true,
    inputmode: 'numeric', value: cardQuantity?.validity.valid ? cardQuantity.value : minimumQuantity,
    'aria-label': `Quantity for ${product.name}`
  });
  const decrease = el('button', { type: 'button', text: '−', 'aria-label': `Decrease quantity for ${product.name}` });
  const increase = el('button', { type: 'button', text: '+', 'aria-label': `Increase quantity for ${product.name}` });
  function updateSteps() {
    decrease.disabled = !(quantity.valueAsNumber > Number(quantity.min));
    increase.disabled = quantity.valueAsNumber >= Number(quantity.max);
  }
  updateSteps();
  decrease.addEventListener('click', () => {
    quantity.stepDown();
    quantity.dispatchEvent(new Event('input', { bubbles: true }));
  });
  increase.addEventListener('click', () => {
    quantity.stepUp();
    quantity.dispatchEvent(new Event('input', { bubbles: true }));
  });
  quantity.addEventListener('input', () => {
    updateSteps();
    if (cardQuantity && quantity.validity.valid) {
      cardQuantity.value = quantity.value;
      cardQuantity.dispatchEvent(new Event('input', { bubbles: true }));
    }
  });
  const picker = el('fieldset', { class: 'quantity-picker' }, el('legend', { text: `Qty (min. ${minimumQuantity})` }),
    el('div', { class: 'quantity-stepper' }, decrease, quantity, increase));
  const control = el('button', { type: 'submit', class: 'btn buy-button', text: 'Add to cart' });
  const form = el('form', { class: 'add-to-cart' }, picker, control);
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (control.disabled || !quantity.reportValidity()) return;
    const count = quantity.valueAsNumber;
    control.disabled = true;
    picker.disabled = true;
    try {
      if (!await pageReady(control)) return;
      const payload = { product_id: product.id, quantity: count };
      if (selectedOptions) payload.option_ids = selectedOptions();
      const response = await storeFetch('../api/cart.php', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
        body: JSON.stringify(payload)
      });
      const isJson = response.headers.get('content-type')?.includes('json');
      if ([404, 410].includes(response.status) && !isJson) {
        notify(control, comingSoon);
        return;
      }
      const result = response.status === 204 ? null : await response.json();
      if (response.ok && (response.status === 204 || result?.success === true)) {
        location.assign(cartPage);
      } else {
        notify(control, result?.message || 'The cart could not add this item.');
      }
    } catch {
      notify(control, 'Couldn’t confirm the item was added. Check your cart before trying again.');
    } finally {
      control.disabled = false;
      picker.disabled = false;
    }
  });
  return form;
}
