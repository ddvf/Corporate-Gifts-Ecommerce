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

function initCheckoutPage() {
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
      const data = Object.fromEntries(new FormData(form));
      data.cart_version = version;
      const order = await apiRequest('orders.php', {method:'POST', body:JSON.stringify(data)});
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

function initBrandingPage() {
  const form = document.querySelector('#quote-form');
  const button = form.querySelector('button[type="submit"]');
  const fileInput = document.querySelector('#logo');
  const status = document.querySelector('#status');
  let previewUrl;
  function clearPreview() {
    if (previewUrl) URL.revokeObjectURL(previewUrl);
    previewUrl = null;
    document.querySelectorAll('.mockup').forEach(card => {
      card.classList.remove('has-logo');
      card.querySelector('.preview-logo').removeAttribute('src');
    });
  }
  form.addEventListener('reset', clearPreview);
  fileInput.addEventListener('change', () => {
    clearPreview();
    showStatus(status, '');
    const file = fileInput.files[0];
    if (!file) return;
    if (!['image/png', 'image/jpeg'].includes(file.type) || file.size > 2 * 1024 * 1024) {
      fileInput.value = ''; showStatus(status, 'Choose a PNG or JPG file no larger than 2 MB.', true); return;
    }
    previewUrl = URL.createObjectURL(file);
    document.querySelectorAll('.mockup').forEach(card => {
      card.classList.add('has-logo'); card.querySelector('.preview-logo').src = previewUrl;
    });
    showStatus(status, window.AlqoudPages ? 'Logo preview updated on this device.' : 'Logo preview updated. The server checks the file again when you submit.');
  });
  form.addEventListener('submit', async event => {
    event.preventDefault();
    if (button.disabled) return;
    button.disabled = true;
    try {
      const result = await apiRequest('quotes.php', {method:'POST', body:new FormData(form)});
      showStatus(status, window.AlqoudPages ? 'Quote reference: ' + result.request_id : `Quote request ${result.request_id} received. We will be in touch.`);
      form.reset();
    } catch (error) { showStatus(status, error.message, true); }
    finally { button.disabled = false; }
  });
  button.disabled = false;
}

document.addEventListener('DOMContentLoaded', () => {
  if (document.body.dataset.page === 'cart') initCartPage();
  if (document.body.dataset.page === 'checkout') initCheckoutPage();
  if (document.body.dataset.page === 'branding') initBrandingPage();
});
