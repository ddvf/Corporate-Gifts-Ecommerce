'use strict';

const byId = (id) => document.getElementById(id);
const api = '../api/';

class ApiError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

async function request(path, values) {
  const options = { headers: { Accept: 'application/json' }, cache: 'no-store' };
  if (values !== undefined) {
    options.method = 'POST';
    options.headers['Content-Type'] = 'application/json';
    options.body = JSON.stringify(values);
  }

  let response;
  try {
    const { storeFetch } = await import('./common.js');
    response = await storeFetch(api + path, options);
  } catch {
    throw new ApiError(0, 'Could not connect. Check your connection and try again.');
  }
  const data = await response.json().catch(() => null);
  if (!data || response.status >= 500) {
    throw new ApiError(response.status, 'This service is temporarily unavailable. Try again later.');
  }
  if (!response.ok || data.success === false) {
    const error = typeof data.error === 'string' ? data.error : data.message;
    throw new ApiError(response.status, error || 'The request could not be completed.');
  }
  return data;
}

function showStatus(id, message, error = false) {
  const node = byId(id);
  node.textContent = message;
  node.dataset.error = String(error);
}

function bindForm(id, statusId, submit) {
  const form = byId(id);
  const button = form.querySelector('button[type="submit"]');
  form.addEventListener('submit', async (event) => {
    event.preventDefault();
    if (button.disabled) return;
    button.disabled = true;
    showStatus(statusId, '');
    try {
      await submit(Object.fromEntries(new FormData(form)), form);
    } catch (error) {
      showStatus(statusId, error.message, true);
    } finally {
      button.disabled = false;
    }
  });
  // A fast visitor can reach the form before deferred scripts have loaded.
  button.disabled = false;
}

function configureLogin() {
  const next = new URLSearchParams(location.search).get('next');
  for (const button of document.querySelectorAll('[data-sample-role]')) {
    button.addEventListener('click', async () => {
      try {
        const role = button.dataset.sampleRole;
        await request('sample-login', { role });
        location.assign(role === 'dealer' ? 'dealer-portal.html' : 'account.html');
      } catch (error) { showStatus('login-status', error.message, true); }
    });
  }
  bindForm('sign-in', 'login-status', async (values) => {
    await request('login.php', values);
    location.assign(next === 'dealer-portal.html' ? 'dealer-portal.html' : 'account.html');
  });

  bindForm('register', 'register-status', async (values, form) => {
    await request('register.php', values);
    form.reset();
    const signIn = byId('sign-in');
    signIn.elements.email.value = values.email;
    signIn.elements.password.value = '';
    byId('create-account').open = false;
    showStatus('login-status', 'Account created. Sign in with your new password.');
    signIn.elements.password.focus();
  });
}

async function loadAccount() {
  try {
    const { data: user } = await request('me.php');
    byId('profile-name').textContent = user.name;
    byId('profile-email').textContent = user.email;
    byId('account-content').hidden = false;
    showStatus('account-status', '');
  } catch (error) {
    byId('account-sign-in').hidden = error.status !== 401;
    showStatus('account-status', error.message, error.status !== 401);
    return;
  }

  const logout = byId('log-out');
  logout.addEventListener('click', async () => {
    logout.disabled = true;
    try {
      await request('logout.php', {});
      location.assign('login.html');
    } catch (error) {
      showStatus('account-status', error.message, true);
      logout.disabled = false;
    }
  });

  try {
    const data = await request('orders.php?mine=1');
    const orders = data.data;
    if (!Array.isArray(orders)) throw new Error('Order history is temporarily unavailable.');
    showStatus('orders-status', orders.length ? '' : 'You have no orders yet.');
    byId('orders').replaceChildren(...orders.map((order) => {
      const row = document.createElement('li');
      row.textContent = [
        `Order #${order.order_number ?? order.id ?? '—'}`,
        order.created_at,
        order.status,
        order.subtotal != null ? 'BHD ' + order.subtotal : null,
      ].filter(Boolean).join(' · ');
      return row;
    }));
  } catch (error) {
    showStatus('orders-status', error.message, true);
  }
}

async function loadDealerPortal() {
  try {
    const { data: { catalogues, faq } } = await request('dealer.php');
    for (const [slug, title] of Object.entries(catalogues)) {
      const item = document.createElement('li');
      const link = document.createElement('a');
      link.href = window.AlqoudPages ? 'data/dealer/' + encodeURIComponent(slug) + '.pdf' : api + 'dealer.php?download=' + encodeURIComponent(slug);
      if (window.AlqoudPages) link.download = slug + '.pdf';
      link.textContent = title + ' (PDF)';
      item.append(link);
      byId('catalogue-links').append(item);
    }
    for (const { question, answer } of faq) {
      const details = document.createElement('details');
      const summary = document.createElement('summary');
      const paragraph = document.createElement('p');
      summary.textContent = question;
      paragraph.textContent = answer;
      details.append(summary, paragraph);
      byId('dealer-faq').append(details);
    }
    byId('dealer-content').hidden = false;
    showStatus('dealer-status', '');
  } catch (error) {
    byId('dealer-sign-in').hidden = ![401, 403].includes(error.status);
    showStatus('dealer-status', error.message, ![401, 403].includes(error.status));
  }
}

if (byId('sign-in')) configureLogin();
if (byId('account-content')) loadAccount();
if (byId('dealer-content')) loadDealerPortal();
if (byId('contact')) {
  const contact = window.SiteHeader?.contact;
  if (contact) {
    const address = byId('company-contact');
    for (const [scheme, value] of [['mailto:', contact.email], ['tel:', contact.phone]]) {
      const link = document.createElement('a');
      link.href = scheme + (scheme === 'tel:' ? value.replace(/[^+0-9]/g, '') : value);
      link.textContent = value;
      address.append(document.createElement('br'), link);
    }
    address.append(document.createElement('br'), contact.hours);
  }
  if (new URLSearchParams(location.search).get('topic') === 'reseller') {
    byId('contact').elements.message.value = 'I would like to become a reseller.\n\nCompany name: ';
  }
  bindForm('contact', 'contact-status', async (values, form) => {
    const response = await request('contact.php', values);
    form.reset();
    showStatus('contact-status', response.message || 'Your message was sent.');
  });
}
