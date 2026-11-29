import { el } from './common.js';

let pendingRead;
export function readCart() {
  return pendingRead ??= requestCart('GET').finally(() => { pendingRead = null; });
}
async function requestCart(method, payload) {
  const response = await fetch('../api/catalogue-cart.php', {
    method, cache: 'no-store', credentials: 'same-origin', headers: { Accept: 'application/json', ...(payload ? { 'Content-Type': 'application/json' } : {}) },
    body: payload ? JSON.stringify(payload) : undefined
  });
  const result = await response.json().catch(() => ({}));
  if (!response.ok || !result.success) throw new Error(result.message || 'Your cart is unavailable. Try again.');
  return result.data;
}
export async function changeCart(method, id, quantity) {
  const data = await requestCart(method, { product_id: Number(id), quantity });
  window.dispatchEvent(new CustomEvent('cartchange', { detail: data }));
  return data;
}
export function buyControl(product, withQuantity = false) {
  const form = el('form', { class: 'buy-control' });
  const quantity = el('input', { type: 'number', min: 1, max: 9999, step: 1, value: 1, required: true, 'aria-label': 'Quantity of ' + product.name });
  if (withQuantity) form.append(el('label', { class: 'quantity-label' }, 'Quantity', quantity));
  const add = el('button', { type: 'submit', class: 'buy-button', text: 'Add to cart', 'aria-label': 'Add ' + product.name + ' to cart' });
  const notice = el('span', { role: 'status', class: 'buy-status', hidden: true });
  form.append(add, notice);
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (add.disabled) return;
    add.disabled = true;
    try {
      await changeCart('POST', product.id, quantity.valueAsNumber);
      notice.replaceChildren('Added. ', el('a', { href: 'cart.html', text: 'View cart' }));
      if (withQuantity) notice.append(' · ', el('a', { href: 'checkout.html', text: 'Checkout' }));
    } catch (error) { notice.textContent = error.message; }
    finally { notice.hidden = false; add.disabled = false; }
  });
  return form;
}
