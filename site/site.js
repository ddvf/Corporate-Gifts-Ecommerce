const API_BASE = '../api';

async function apiRequest(endpoint, options = {}) {
  const { storeFetch } = await import('./js/common.js');
  const response = await storeFetch(`${API_BASE}/${endpoint}`, {
    credentials: 'same-origin',
    ...options,
    headers: options.body instanceof FormData ? options.headers : {
      'Content-Type': 'application/json',
      ...(options.headers || {}),
    },
  });
  const payload = await response.json().catch(() => ({}));
  if (!response.ok || !payload.success) {
    const error = new Error(payload.message || 'Something went wrong. Please try again.');
    error.status = response.status;
    throw error;
  }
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

function renderCart(element, cart) {
  element.innerHTML = cart.items.length ? cart.items.map(item => `
    <article class="cart-line" data-product-id="${item.product_id}" data-options="${escapeHtml(JSON.stringify(item.option_ids))}">
      <div class="cart-product">
        <img width="72" height="72" loading="lazy" alt="" src="${escapeHtml(item.image || 'assets/image-pending.svg')}">
        <div>
          <a class="product-name" href="product.html?slug=${encodeURIComponent(item.slug)}">${escapeHtml(item.name)}</a>
          ${item.option_label ? `<div class="muted">${escapeHtml(item.option_label)}</div>` : ''}
          <div class="muted">${escapeHtml(item.sku)} · ${formatBHD(item.price)} each</div>
        </div>
      </div>
      <div class="line-tools">
        <label>Qty <input class="qty" type="number" inputmode="numeric" required min="50" max="65535"
          value="${item.quantity}" aria-label="Quantity for ${escapeHtml(item.name)}"></label>
        <strong>${formatBHD(item.line_total)}</strong>
        <button class="text-button remove" type="button">Remove</button>
      </div>
    </article>`).join('') : `<div class="empty"><h2>Your cart is empty</h2><p class="muted">Add something useful for your next team event.</p><a class="button" href="all-products.html">Browse all products</a></div>`;
  renderTotals(cart);
}

function renderTotals(cart) {
  document.querySelector('main a[href="checkout.html"]').hidden = !cart.items.length;
  document.querySelector('#subtotal').textContent = formatBHD(cart.subtotal);
  document.querySelector('#item-count').textContent = `${cart.item_count} item${cart.item_count === 1 ? '' : 's'}`;
}

// Another tab may have changed a different line. Reconcile the full response,
// preserving any edits still in progress when the products haven't changed.
function syncCart(list, cart) {
  const rows = list.querySelectorAll('.cart-line');
  const sameLines = rows.length === cart.items.length && cart.items.every((item, index) =>
    Number(rows[index].dataset.productId) === item.product_id &&
    rows[index].dataset.options === JSON.stringify(item.option_ids));
  if (!rows.length || !sameLines) {
    renderCart(list, cart);
    return;
  }
  cart.items.forEach((item, index) => {
    const row = rows[index];
    const input = row.querySelector('.qty');
    if (input.value === input.defaultValue) input.value = item.quantity;
    input.defaultValue = item.quantity;
    row.querySelector('strong').textContent = formatBHD(item.line_total);
  });
  renderTotals(cart);
}

function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, char => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[char]));
}

function showLoadError(element, retry) {
  const button = document.createElement('button');
  button.type = 'button';
  button.className = 'button';
  button.textContent = 'Try again';
  button.addEventListener('click', retry, { once: true });
  element.replaceChildren(button);
}

function initCartPage() {
  const list = document.querySelector('#cart-items');
  const status = document.querySelector('#status');
  const checkout = document.querySelector('main a[href="checkout.html"]');
  const refresh = async () => {
    showStatus(status, '');
    list.textContent = 'Loading your cart…';
    try { renderCart(list, await apiRequest('cart.php')); }
    catch (error) {
      showStatus(status, error.message, true);
      showLoadError(list, refresh);
    }
  };

  // Keep edits in order and leave other inputs intact while the customer is typing.
  let pending = Promise.resolve();
  function update(row, method) {
    const input = row.querySelector('.qty');
    const product_id = Number(row.dataset.productId);
    const option_ids = JSON.parse(row.dataset.options);
    const quantity = input.valueAsNumber;
    pending = pending.then(async () => {
      if (!row.isConnected) return;
      const cart = await apiRequest('cart.php', {
        method, body: JSON.stringify({ product_id, option_ids, quantity }),
      });
      document.dispatchEvent(new Event('cart:updated'));
      if (method === 'DELETE') row.remove();
      syncCart(list, cart);
      showStatus(status, method === 'DELETE' ? 'Item removed.' : 'Cart updated.');
    }).catch(error => {
      showStatus(status, error.message, true);
      checkout.hidden = true;
      document.querySelector('#subtotal').textContent = '—';
      document.querySelector('#item-count').textContent = '';
      showLoadError(list, refresh);
    });
  }

  list.addEventListener('change', event => {
    if (!event.target.matches('.qty')) return;
    if (!event.target.reportValidity()) {
      showStatus(status, 'Enter a whole quantity from 50 to 65,535.', true);
      return;
    }
    update(event.target.closest('.cart-line'), 'PUT');
  });
  list.addEventListener('click', event => {
    if (event.target.matches('.remove')) update(event.target.closest('.cart-line'), 'DELETE');
  });
  checkout.addEventListener('click', async event => {
    event.preventDefault();
    await pending;
    if (checkout.hidden) return;
    for (const input of list.querySelectorAll('.qty')) {
      if (!input.reportValidity() || input.valueAsNumber !== Number(input.defaultValue)) {
        input.focus();
        return;
      }
    }
    location.assign(checkout.href);
  });
  refresh();
}

async function initCheckoutPage() {
  const { orderArtwork } = await import('./js/order-artwork.js');
  const artwork = orderArtwork();
  const form = document.querySelector('#checkout-form');
  const status = document.querySelector('#status');
  const summary = document.querySelector('#checkout-summary');
  const button = form.querySelector('button[type="submit"]');
  let version;
  async function refresh() {
    button.disabled = true;
    summary.textContent = 'Loading order summary…';
    try {
      const cart = await apiRequest('cart.php');
      version = cart.version;
      summary.innerHTML = cart.items.length
        ? `${cart.items.map(item => `<div class="summary-row"><span>${escapeHtml(item.name)} ${escapeHtml(item.option_label)} × ${item.quantity}</span><span>${formatBHD(item.line_total)}</span></div>`).join('')}
           <div class="summary-row summary-total"><span>Total</span><span>${formatBHD(cart.subtotal)}</span></div>
           ${window.AlqoudPages ? '' : '<p class="muted">Payment on delivery. Delivery cost will be confirmed by our team.</p>'}`
        : '<p class="muted">Your cart is empty.</p>';
      button.disabled = !cart.items.length;
    } catch (error) {
      showStatus(status, error.message, true);
      showLoadError(summary, () => {
        showStatus(status, '');
        refresh();
      });
    }
  }
  refresh();
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (button.disabled) return;
    button.disabled = true;
    try {
      const logo = await artwork.file();
      const data = new FormData(form);
      data.delete('logo');
      data.set('cart_version', version);
      if (logo) data.set('logo', logo);
      const order = await apiRequest('orders.php', {method:'POST', body:data});
      artwork.clear();
      summary.innerHTML = `<div class="notice"><strong>Order received.</strong><br>Order ${escapeHtml(order.order_number)} · ${formatBHD(order.subtotal)}${window.AlqoudPages ? '' : ' · Pay on delivery'}</div>`;
      document.dispatchEvent(new Event('cart:updated'));
      form.reset(); showStatus(status, window.AlqoudPages ? 'Checkout complete.' : 'We will contact you to confirm delivery.');
    } catch (error) {
      showStatus(status, error.message, true);
      if (error.status === 409) {
        await refresh();
        summary.scrollIntoView({ block: 'nearest' });
      } else {
        button.disabled = false;
      }
    }
  });
}

async function initBrandingPage() {
  const { orderArtwork } = await import('./js/order-artwork.js');
  const artwork = orderArtwork();
  const form = document.querySelector('#quote-form');
  const status = document.querySelector('#status');
  const button = form.querySelector('[type="submit"]');
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (button.disabled) return;
    button.disabled = true;
    showStatus(status, '');
    try {
      const data = new FormData(form);
      const logo = await artwork.file();
      if (logo) data.set('logo', logo);
      else data.delete('logo');
      const quote = await apiRequest('quotes.php', {method:'POST', body:data});
      form.reset();
      artwork.clear();
      showStatus(status, window.AlqoudPages ? 'Quote reference: ' + quote.request_id
        : 'Quote request ' + quote.request_id + ' received. We will be in touch.');
    } catch (error) {
      showStatus(status, error.message, true);
    } finally {
      button.disabled = false;
    }
  });
  button.disabled = false;
}

document.addEventListener('DOMContentLoaded', () => {
  if (document.body.dataset.page === 'branding') initBrandingPage();
  if (document.body.dataset.page === 'cart') initCartPage();
  if (document.body.dataset.page === 'checkout') initCheckoutPage();
});
