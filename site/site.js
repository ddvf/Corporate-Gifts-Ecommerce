const API_BASE = '../api';

async function apiRequest(endpoint, options = {}) {
  const response = await fetch(`${API_BASE}/${endpoint}`, {
    credentials: 'same-origin',
    ...options,
    headers: options.body instanceof FormData ? options.headers : {
      'Content-Type': 'application/json',
      ...(options.headers || {}),
    },
  });
  const payload = await response.json().catch(() => ({}));
  if (!response.ok || !payload.success) throw new Error(payload.message || 'Something went wrong. Please try again.');
  return payload.data;
}

function showStatus(element, message, isError = false) {
  element.textContent = message;
  element.classList.toggle('error', isError);
  element.hidden = !message;
}

function formatBHD(amount) {
  return `${Number(amount).toFixed(3)} BHD`;
}

async function loadCart(element) {
  const cart = await apiRequest('cart.php');
  element.innerHTML = cart.items.length ? cart.items.map(item => `
    <article class="cart-line" data-product-id="${item.product_id}" data-options="${escapeHtml(JSON.stringify(item.option_ids))}">
      <div><div class="product-name">${escapeHtml(item.name)}</div><div class="muted">${item.option_label ? escapeHtml(item.option_label) + " · " : ""}${escapeHtml(item.sku)} · ${formatBHD(item.price)} each</div></div>
      <div class="line-tools"><input class="qty" type="number" required min="50" max="65535" value="${item.quantity}" aria-label="Quantity for ${escapeHtml(item.name)}"><strong>${formatBHD(item.line_total)}</strong><button class="text-button remove" type="button">Remove</button></div>
    </article>`).join('') : `<div class="empty"><h2>Your cart is empty</h2><p class="muted">Add something useful for your next team event.</p><a class="button" href="custom-branding.html">Explore custom branding</a></div>`;
  document.querySelector('#subtotal').textContent = formatBHD(cart.subtotal);
  document.querySelector('#item-count').textContent = `${cart.item_count} item${cart.item_count === 1 ? '' : 's'}`;
  return cart;
}

function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, char => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[char]));
}

function initCartPage() {
  const list = document.querySelector('#cart-items');
  const status = document.querySelector('#status');
  const refresh = async () => {
    try { await loadCart(list); }
    catch (error) { showStatus(status, error.message, true); }
  };
  list.addEventListener('change', async event => {
    if (!event.target.matches('.qty')) return;
    const row = event.target.closest('[data-product-id]');
    try {
      if (!event.target.reportValidity()) {
        showStatus(status, 'Enter a whole quantity from 50 to 65,535.', true);
        return;
      }
      const quantity = event.target.valueAsNumber;
      await apiRequest('cart.php', {method:'PUT', body:JSON.stringify({product_id:Number(row.dataset.productId), option_ids:JSON.parse(row.dataset.options), quantity})});
      await refresh(); document.dispatchEvent(new Event('cart:updated')); showStatus(status, 'Cart updated.');
    } catch (error) { showStatus(status, error.message, true); }
  });
  list.addEventListener('click', async event => {
    if (!event.target.matches('.remove')) return;
    const row = event.target.closest('[data-product-id]');
    try {
      await apiRequest('cart.php', {method:'DELETE', body:JSON.stringify({product_id:Number(row.dataset.productId), option_ids:JSON.parse(row.dataset.options)})});
      await refresh(); document.dispatchEvent(new Event('cart:updated')); showStatus(status, 'Item removed.');
    } catch (error) { showStatus(status, error.message, true); }
  });
  refresh();
}

function initCheckoutPage() {
  const form = document.querySelector('#checkout-form');
  const status = document.querySelector('#status');
  const summary = document.querySelector('#checkout-summary');
  apiRequest('cart.php').then(cart => {
    summary.innerHTML = cart.items.length
      ? `${cart.items.map(item => `<div class="summary-row"><span>${escapeHtml(item.name)} ${escapeHtml(item.option_label)} × ${item.quantity}</span><span>${formatBHD(item.line_total)}</span></div>`).join('')}<div class="summary-row summary-total"><span>Total</span><span>${formatBHD(cart.subtotal)}</span></div><p class="muted">Payment on delivery. Delivery cost will be confirmed by our team.</p>`
      : '<p class="muted">Your cart is empty.</p>';
    form.querySelector('button[type="submit"]').disabled = cart.items.length === 0;
  }).catch(error => showStatus(status, error.message, true));
  form.addEventListener('submit', async event => {
    event.preventDefault();
    const button = form.querySelector('button[type="submit"]');
    button.disabled = true;
    try {
      const data = Object.fromEntries(new FormData(form));
      const order = await apiRequest('orders.php', {method:'POST', body:JSON.stringify(data)});
      summary.innerHTML = `<div class="notice"><strong>Order received.</strong><br>Order ${escapeHtml(order.order_number)} · ${formatBHD(order.subtotal)} · Pay on delivery</div>`;
      document.dispatchEvent(new Event('cart:updated'));
      form.reset(); showStatus(status, 'We will contact you to confirm delivery.');
    } catch (error) { showStatus(status, error.message, true); button.disabled = false; }
  });
}

function initBrandingPage() {
  const form = document.querySelector('#quote-form');
  const fileInput = document.querySelector('#logo');
  const status = document.querySelector('#status');
  fileInput.addEventListener('change', () => {
    const file = fileInput.files[0];
    if (!file) return;
    if (!['image/png', 'image/jpeg'].includes(file.type) || file.size > 2 * 1024 * 1024) {
      fileInput.value = ''; showStatus(status, 'Choose a PNG or JPG file no larger than 2 MB.', true); return;
    }
    const previewUrl = URL.createObjectURL(file);
    document.querySelectorAll('.mockup').forEach(card => {
      card.classList.add('has-logo'); card.querySelector('.preview-logo').src = previewUrl;
    });
    showStatus(status, 'Logo preview updated. The server checks the file again when you submit.');
  });
  form.addEventListener('submit', async event => {
    event.preventDefault();
    const button = form.querySelector('button[type="submit"]');
    button.disabled = true;
    try {
      const result = await apiRequest('quotes.php', {method:'POST', body:new FormData(form)});
      showStatus(status, `Quote request ${result.request_id} received. We will be in touch.`);
      form.reset();
      document.querySelectorAll('.mockup').forEach(card => card.classList.remove('has-logo'));
    } catch (error) { showStatus(status, error.message, true); }
    finally { button.disabled = false; }
  });
}

document.addEventListener('DOMContentLoaded', () => {
  if (document.body.dataset.page === 'cart') initCartPage();
  if (document.body.dataset.page === 'checkout') initCheckoutPage();
  if (document.body.dataset.page === 'branding') initBrandingPage();
});
