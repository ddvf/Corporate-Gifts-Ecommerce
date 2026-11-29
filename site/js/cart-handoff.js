import { el } from './common.js';

export const cartPage = 'cart.html';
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

async function cartPageReady(control) {
  try {
    let response = await fetch(cartPage, { method: 'HEAD', cache: 'no-store' });
    if (response.status === 405 || response.status === 501) {
      response = await fetch(cartPage, { cache: 'no-store' });
    }
    if (response.ok) return true;
    if ([404, 410].includes(response.status)) {
      notify(control, comingSoon);
      return false;
    }
  } catch {
    // An unreachable page must also stop the add before the cart is changed.
  }
  notify(control, 'The cart is temporarily unavailable.');
  return false;
}

export async function openCart(control) {
  if (await cartPageReady(control)) location.assign(cartPage);
}

export function addToCartForm(product, cardQuantity) {
  const quantity = el('input', {
    type: 'number', name: 'quantity', min: 1, max: Number.MAX_SAFE_INTEGER, step: 1, required: true,
    inputmode: 'numeric', value: cardQuantity?.validity.valid ? cardQuantity.value : 1,
    'aria-label': `Quantity for ${product.name}`
  });
  if (cardQuantity) {
    quantity.addEventListener('input', () => {
      if (quantity.validity.valid) cardQuantity.value = quantity.value;
    });
  }
  const control = el('button', { type: 'submit', class: 'buy-button', text: 'Add to cart' });
  const form = el('form', { class: 'add-to-cart' }, el('label', {}, 'Qty', quantity), control);
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (control.disabled) return;
    const count = quantity.valueAsNumber;
    control.disabled = true;
    quantity.readOnly = true;
    try {
      if (!await cartPageReady(control)) return;
      const response = await fetch('../api/cart.php', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
        body: JSON.stringify({ product_id: product.id, quantity: count })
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
      quantity.readOnly = false;
    }
  });
  return form;
}
