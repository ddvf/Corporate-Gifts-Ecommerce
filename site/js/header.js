/* header.js - shared header, navigation, mega menu, footer and WhatsApp button (Vivan).
 *
 * Every page only needs:
 *   <link rel="stylesheet" href="css/header.css">
 *   <div id="site-header"></div> ... <div id="site-footer"></div>
 *   <script src="js/header.js" defer></script>
 *
 * Public API:
 *   window.SiteHeader.refreshCartCount()   re-reads the count from api/cart.php
 *   document.dispatchEvent(new Event('cart:updated'))   does the same
 *
 * Data comes from the PHP API. If a call fails, mock data from
 * js/mock-header-data.js is loaded instead and a console warning is logged.
 */
(function () {
  'use strict';

  /* ===== Settings: change these in one place ===== */
  const COMPANY_NAME = 'Alqoud Gifts';
  const COMPANY_ABOUT = 'Corporate gifts and branded merchandise for businesses across Bahrain. Add your logo to any product, from 50 units per item.';
  const PROMO_MESSAGE = 'Free logo setup on year-end gift sets. Order before 15 December.';
  const CONTACT_EMAIL = 'Gifts@AlQoud.com';
  const CONTACT_PHONE = '+973 1760 0090';
  const CONTACT_ADDRESS = 'Manama, Kingdom of Bahrain';
  const OPENING_HOURS = 'Sun to Thu, 8 am to 5 pm';
  const WHATSAPP_NUMBER = '97317600090'; // international format, digits only
  const WHATSAPP_MESSAGE = 'Hello, I would like a quote for corporate gifts.';
  const COMPANY_SITE = 'https://alqoud.com/';
  const API_BASE = '../api/'; // pages live in site/, the API in api/
  const SEARCH_DELAY_MS = 300;
  const MAX_SUGGESTIONS = 5;
  const FOOTER_CATEGORY_LIMIT = 8;

  const SCRIPT_SRC = document.currentScript ? document.currentScript.src : '';
  const whatsappURL = 'https://wa.me/' + WHATSAPP_NUMBER + '?text=' + encodeURIComponent(WHATSAPP_MESSAGE);

  /* ===== Helpers ===== */
  const esc = s => String(s == null ? '' : s).replace(/[&<>"']/g, c =>
    ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

  function el(tag, attrs, ...children) {
    const node = document.createElement(tag);
    for (const [key, value] of Object.entries(attrs || {})) {
      if (value == null || value === false) continue;
      if (key === 'class') node.className = value;
      else if (key === 'text') node.textContent = value;
      else node.setAttribute(key, value === true ? '' : String(value));
    }
    for (const child of children) if (child != null) node.append(child);
    return node;
  }

  const link = (href, text, extra = '') => `<a href="${esc(href)}"${extra}>${esc(text)}</a>`;

  let mockPromise = null;
  function loadMock() {
    if (window.SITE_HEADER_MOCK) return Promise.resolve(window.SITE_HEADER_MOCK);
    if (!mockPromise) {
      mockPromise = new Promise(resolve => {
        const src = SCRIPT_SRC ? new URL('mock-header-data.js', SCRIPT_SRC).href : 'js/mock-header-data.js';
        const tag = el('script', { src });
        tag.onload = () => resolve(window.SITE_HEADER_MOCK || {});
        tag.onerror = () => resolve({});
        document.head.append(tag);
      });
    }
    return mockPromise;
  }

  /* GET an endpoint and return its "data" field; throws on any failure. */
  async function getData(endpoint, signal) {
    const [name, query] = endpoint.split('?');
    const { api } = await import('./common.js');
    return (await api(name, new URLSearchParams(query), signal)).data;
  }

  /* Try the API, fall back to mock data. */
  async function getWithFallback(endpoint, mockKey, signal) {
    try {
      return await getData(endpoint, signal);
    } catch (error) {
      if (error.name === 'AbortError' || window.AlqoudPages) throw error;
      console.warn('[SiteHeader] ' + endpoint + ' unavailable (' + error.message + '). Using mock data.');
      const mock = await loadMock();
      return mock[mockKey];
    }
  }

  /* ===== Icons (inline SVG, decorative) ===== */
  const svg = (body, size = 20, extra = '') =>
    `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false"${extra}>${body}</svg>`;
  const ICONS = {
    globe: svg('<circle cx="12" cy="12" r="9"/><ellipse cx="12" cy="12" rx="4" ry="9"/><path d="M3 12h18"/>'),
    cash: svg('<rect x="2" y="5" width="20" height="14" rx="2"/><circle cx="12" cy="12" r="3"/><path d="M6 12h.1M18 12h.1"/>', 18),
    search: svg('<circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/>'),
    user: svg('<circle cx="12" cy="8" r="4"/><path d="M4 21c1.5-4 4.5-6 8-6s6.5 2 8 6"/>'),
    cart: svg('<path d="M3 4h2l2.4 11.2a2 2 0 0 0 2 1.6h7.7a2 2 0 0 0 2-1.5L21 8H6.2"/><circle cx="10" cy="20.5" r="1.2"/><circle cx="17" cy="20.5" r="1.2"/>', 22),
    menu: svg('<path d="M4 7h16M4 12h16M4 17h16"/>', 22),
    close: svg('<path d="M6 6l12 12M18 6 6 18"/>', 22),
    chevron: svg('<path d="m6 9 6 6 6-6"/>', 16, ' class="sh-chevron"'),
    mail: svg('<rect x="3" y="5" width="18" height="14" rx="2"/><path d="m3 7 9 6 9-6"/>', 16),
    phone: svg('<path d="M5 4h4l2 5-2.5 1.5a11 11 0 0 0 5 5L15 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2"/>', 16),
    pin: svg('<path d="M12 21s-7-6.2-7-12a7 7 0 0 1 14 0c0 5.8-7 12-7 12z"/><circle cx="12" cy="9" r="2.5"/>', 16),
    clock: svg('<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>', 16),
    whatsapp: '<svg width="28" height="28" viewBox="0 0 32 32" aria-hidden="true" focusable="false"><path fill="currentColor" d="M16 3a13 13 0 0 0-11.2 19.6L3 29l6.6-1.7A13 13 0 1 0 16 3zm0 23.6c-2 0-3.9-.5-5.6-1.5l-.4-.2-3.9 1 1-3.8-.3-.4A10.6 10.6 0 1 1 16 26.6zm5.8-7.9c-.3-.2-1.9-.9-2.2-1s-.5-.2-.7.2-.8 1-1 1.2-.4.2-.7.1a8.7 8.7 0 0 1-4.3-3.8c-.3-.6.3-.5.9-1.7.1-.2 0-.4 0-.5l-1-2.4c-.3-.6-.5-.5-.7-.5h-.6a1.2 1.2 0 0 0-.9.4 3.7 3.7 0 0 0-1.1 2.7 6.5 6.5 0 0 0 1.3 3.4 14.6 14.6 0 0 0 5.7 5c2.1.9 2.9 1 4 .8a3.4 3.4 0 0 0 2.2-1.6 2.8 2.8 0 0 0 .2-1.6c-.1-.2-.3-.3-.6-.4z"/></svg>',
  };

  /* Swappable logo: an inline SVG mark plus the company name. */
  const LOGO = `<svg class="sh-logo__mark" width="34" height="34" viewBox="0 0 64 64" aria-hidden="true" focusable="false"><rect width="64" height="64" rx="14" fill="currentColor"/><path d="M14 46h36M20 46V27l12-9 12 9v19M27 46v-9h10v9" fill="none" stroke="#fff" stroke-width="4" stroke-linejoin="round" stroke-linecap="round"/></svg><span class="sh-logo__text">${esc(COMPANY_NAME)}</span>`;

  /* ===== Navigation data ===== */
  const NAV = [
    { href: 'index.html', text: 'Home', pages: ['index.html', ''] },
    { href: 'all-products.html', text: 'All Products', pages: ['all-products.html', 'category.html', 'product.html'] },
    { href: 'index.html#brands', text: 'Top Brands', pages: [] },
    { mega: true, text: 'Reseller Portal', pages: ['dealer-portal.html'] },
    { href: 'blog.html', text: 'Blog', pages: ['blog.html', 'blog-post.html'] },
    { href: 'custom-branding.html', text: 'Custom Branding', pages: ['custom-branding.html'] }
  ];
  const RESELLER_LINKS = [
    { href: 'category.html?slug=promotional-giveaways', text: 'Promotional Gifts', note: 'Giveaways for events and campaigns' },
    { href: 'dealer-portal.html#catalogues', text: 'Catalogues', note: 'Download the latest product PDFs' },
    { href: 'dealer-portal.html#support', text: 'Support', note: 'Answers for resellers and dealers' }
  ];

  const currentPage = (location.pathname.split('/').pop() || 'index.html').toLowerCase();
  const isCurrent = item => item.pages.includes(currentPage);

  /* ===== Header markup ===== */
  function searchForm(id) {
    return `
      <form class="sh-search" role="search" action="all-products.html" method="get" data-search>
        <label class="sh-visually-hidden" for="${id}">Search products</label>
        <input id="${id}" class="sh-search__input" type="search" name="search" placeholder="Search gifts, e.g. bottle" enterkeyhint="search" maxlength="100" autocomplete="off"
          role="combobox" aria-autocomplete="list" aria-expanded="false" aria-controls="${id}-list">
        ${id === 'sh-search' ? '<kbd class="sh-search__kbd" aria-hidden="true" title="Press / to search">/</kbd>' : ''}
        <button class="sh-search__btn" type="submit" aria-label="Search">${ICONS.search}</button>
        <div class="sh-suggest" id="${id}-list" role="listbox" aria-label="Product suggestions" hidden></div>
        <p class="sh-visually-hidden" aria-live="polite" data-search-status></p>
      </form>`;
  }

  function megaPanelMarkup(idPrefix) {
    return `
      <div class="sh-mega__col">
        <h3 class="sh-mega__title" id="${idPrefix}-brands-title">Our brands</h3>
        <ul class="sh-mega__brands" data-brand-list aria-labelledby="${idPrefix}-brands-title"><li class="sh-muted">Loading brands…</li></ul>
      </div>
      <div class="sh-mega__col">
        <h3 class="sh-mega__title">Resources</h3>
        <ul class="sh-mega__list">
          ${RESELLER_LINKS.map(l => `<li><a href="${esc(l.href)}"><strong>${esc(l.text)}</strong><span>${esc(l.note)}</span></a></li>`).join('')}
        </ul>
      </div>
      <div class="sh-mega__col sh-mega__cta">
        <h3 class="sh-mega__title">For dealers</h3>
        <p>Sell our branded gifts to your own clients with trade pricing and ready-made catalogues.</p>
        ${link('dealer-portal.html', 'Dealer login', ' class="sh-btn sh-btn--ghost"')}
        ${link('contactus.html?topic=reseller', 'Become a reseller', ' class="sh-btn"')}
      </div>`;
  }

  function headerMarkup() {
    const navItems = NAV.map(item => {
      const current = isCurrent(item) ? ' aria-current="page"' : '';
      if (item.mega) {
        return `<li class="sh-nav__item sh-nav__item--mega" data-mega>
          <button class="sh-nav__link sh-mega__toggle" type="button" aria-expanded="false" aria-controls="sh-mega-panel"${isCurrent(item) ? ' data-current' : ''}>${esc(item.text)}${ICONS.chevron}</button>
          <div class="sh-mega" id="sh-mega-panel"><div class="sh-container sh-mega__inner">${megaPanelMarkup('sh-mega')}</div></div>
        </li>`;
      }
      return `<li class="sh-nav__item"><a class="sh-nav__link" href="${esc(item.href)}"${current}>${esc(item.text)}</a></li>`;
    }).join('');

    const drawerItems = NAV.map(item => {
      if (item.mega) {
        return `<li>
          <button class="sh-drawer__link sh-drawer__group-toggle" type="button" aria-expanded="false" aria-controls="sh-drawer-group">${esc(item.text)}${ICONS.chevron}</button>
          <div class="sh-drawer__group" id="sh-drawer-group" hidden>
            <p class="sh-drawer__subtitle">Our brands</p>
            <ul data-brand-list><li class="sh-muted">Loading brands…</li></ul>
            <p class="sh-drawer__subtitle">Resources</p>
            <ul>${RESELLER_LINKS.map(l => `<li>${link(l.href, l.text)}</li>`).join('')}</ul>
            <p class="sh-drawer__subtitle">For dealers</p>
            <ul><li>${link('dealer-portal.html', 'Dealer login')}</li><li>${link('contactus.html?topic=reseller', 'Become a reseller')}</li></ul>
          </div>
        </li>`;
      }
      const current = isCurrent(item) ? ' aria-current="page"' : '';
      return `<li><a class="sh-drawer__link" href="${esc(item.href)}"${current}>${esc(item.text)}</a></li>`;
    }).join('');

    return `
    <header class="sh-header">
      <div class="sh-topbar">
        <div class="sh-container sh-topbar__row">
          <p class="sh-topbar__promo">${esc(PROMO_MESSAGE)}</p>
          <ul class="sh-topbar__links">
            <li><a href="${esc(whatsappURL)}" target="_blank" rel="noopener">${ICONS.phone}<span>WhatsApp ${esc(CONTACT_PHONE)}</span></a></li>
            <li><a href="mailto:${esc(CONTACT_EMAIL)}">${ICONS.mail}<span>${esc(CONTACT_EMAIL)}</span></a></li>
            <li>${link('contactus.html', 'Contact Us')}</li>
          </ul>
        </div>
      </div>

      <div class="sh-main">
        <div class="sh-container sh-main__row">
          <button class="sh-icon-btn sh-menu-btn" type="button" aria-label="Open menu" aria-expanded="false" aria-controls="sh-drawer">${ICONS.menu}</button>
          <a class="sh-logo" href="index.html" aria-label="${esc(COMPANY_NAME)} home">${LOGO}</a>
          <div class="sh-main__search">${searchForm('sh-search')}</div>
          <div class="sh-main__tools">
            <button class="sh-icon-btn sh-search-btn" type="button" aria-label="Search products" aria-controls="sh-drawer">${ICONS.search}</button>
            <a class="sh-tool" href="account.html">${ICONS.user}<span class="sh-tool__label">Account</span></a>
            <a class="sh-tool sh-cart" href="cart.html" aria-label="Cart">${ICONS.cart}<span class="sh-tool__label">Cart</span><span class="sh-cart__count" data-cart-count aria-hidden="true">0</span></a>
          </div>
        </div>
      </div>

      <nav class="sh-nav" aria-label="Main">
        <ul class="sh-container sh-nav__list">${navItems}</ul>
      </nav>
    </header>

    <div class="sh-overlay" data-drawer-close></div>
    <div class="sh-drawer" id="sh-drawer" role="dialog" aria-modal="true" aria-label="Menu">
      <div class="sh-drawer__head">
        <a class="sh-logo" href="index.html">${LOGO}</a>
        <button class="sh-icon-btn" type="button" aria-label="Close menu" data-drawer-close>${ICONS.close}</button>
      </div>
      <div class="sh-drawer__search">${searchForm('sh-drawer-search')}</div>
      <nav aria-label="Mobile">
        <ul class="sh-drawer__list">${drawerItems}</ul>
      </nav>
      <ul class="sh-drawer__extra">
        <li>${link('account.html', 'Account')}</li>
        <li><a href="cart.html">Cart (<span data-cart-count>0</span>)</a></li>
        <li>${link('contactus.html', 'Contact Us')}</li>
        <li><a href="${esc(whatsappURL)}" target="_blank" rel="noopener">WhatsApp us</a></li>
      </ul>
    </div>`;
  }

  /* ===== Footer markup ===== */
  function footerMarkup() {
    const year = new Date().getFullYear();
    const contactLinks = [
      ['globe', COMPANY_SITE, 'Al Qoud Foundation website'],
      ['whatsapp', whatsappURL, 'Contact Alqoud Gifts on WhatsApp'],
      ['mail', 'mailto:' + CONTACT_EMAIL, 'Email Alqoud Gifts']
    ].map(([icon, url, label]) =>
      `<li><a href="${esc(url)}"${icon === 'mail' ? '' : ' target="_blank" rel="noopener"'} aria-label="${label}" title="${label}">${ICONS[icon]}</a></li>`).join('');

    return `
    <footer class="sh-footer">
      <div class="sh-container sh-footer__grid">
        <div class="sh-footer__brand">
          <a class="sh-logo sh-logo--light" href="index.html">${LOGO}</a>
          <p>${esc(COMPANY_ABOUT)}</p>
          <form class="sh-news" novalidate data-newsletter>
            <label class="sh-footer__title" for="sh-news-email">Get new products and offers</label>
            <div class="sh-news__row">
              <input id="sh-news-email" type="email" name="email" placeholder="Your work email" autocomplete="email" maxlength="190" required aria-describedby="sh-news-msg">
              <button class="sh-btn" type="submit">Subscribe</button>
            </div>
            <p class="sh-news__msg" id="sh-news-msg" role="status" aria-live="polite"></p>
          </form>
        </div>

        <div>
          <h2 class="sh-footer__title">Quick links</h2>
          <ul class="sh-footer__links">
            <li>${link('all-products.html', 'All Products')}</li>
            <li>${link('index.html#brands', 'Top Brands')}</li>
            <li>${link('custom-branding.html', 'Custom Branding')}</li>
            <li>${link('blog.html', 'Blog')}</li>
            <li>${link('dealer-portal.html', 'Reseller Portal')}</li>
            <li>${link('contactus.html', 'Contact Us')}</li>
          </ul>
        </div>

        <div>
          <h2 class="sh-footer__title">Categories</h2>
          <ul class="sh-footer__links" data-category-list><li class="sh-muted">Loading categories…</li></ul>
        </div>

        <div>
          <h2 id="contact-details" class="sh-footer__title">Contact</h2>
          <ul class="sh-footer__contact">
            <li>${ICONS.pin}<span>${esc(CONTACT_ADDRESS)}</span></li>
            <li>${ICONS.phone}<a href="tel:${esc(CONTACT_PHONE.replace(/\s/g, ''))}">${esc(CONTACT_PHONE)}</a></li>
            <li>${ICONS.mail}<a href="mailto:${esc(CONTACT_EMAIL)}">${esc(CONTACT_EMAIL)}</a></li>
            <li>${ICONS.clock}<span>${esc(OPENING_HOURS)}</span></li>
          </ul>
          <ul class="sh-social" aria-label="Contact options">${contactLinks}</ul>
        </div>
      </div>

      <div class="sh-footer__bottom">
        <div class="sh-container sh-footer__bottom-row">
          <p>&copy; ${year} ${esc(COMPANY_NAME)}. All rights reserved.</p>
          <ul class="sh-payments" aria-label="Payment methods we accept"><li class="sh-pay">${ICONS.cash} Pay on delivery</li></ul>
        </div>
      </div>
    </footer>

    <a class="sh-whatsapp" href="${esc(whatsappURL)}" target="_blank" rel="noopener" aria-label="Chat with ${esc(COMPANY_NAME)} on WhatsApp">${ICONS.whatsapp}<span class="sh-whatsapp__tip" aria-hidden="true">Chat with us</span></a>`;
  }

  /* ===== Cart count ===== */
  function countFromCart(data) {
    if (data == null) return 0;
    if (typeof data === 'number') return data;
    for (const key of ['count', 'item_count', 'items_count', 'total_items']) {
      if (Number.isFinite(Number(data[key])) && data[key] !== null && data[key] !== '') return Number(data[key]);
    }
    if (Array.isArray(data.items)) return data.items.length;
    if (Array.isArray(data)) return data.length;
    return 0;
  }

  async function refreshCartCount() {
    if (window.AlqoudPages) return;
    const data = await getWithFallback('cart.php', 'cart');
    const count = Math.max(0, Math.floor(countFromCart(data)));
    const shown = count > 99 ? '99+' : String(count);
    document.querySelectorAll('[data-cart-count]').forEach(node => {
      if (node.textContent === shown) return;
      node.textContent = shown;
      /* A short "pop" so the visitor notices the cart changed. */
      node.classList.remove('is-bumped');
      void node.offsetWidth;
      node.classList.add('is-bumped');
    });
    const cart = document.querySelector('.sh-cart');
    if (cart) cart.setAttribute('aria-label', 'Cart, ' + count + (count === 1 ? ' item' : ' items'));
    return count;
  }

  /* ===== Brands and categories ===== */
  async function loadBrands() {
    const brands = await getWithFallback('brands.php', 'brands');
    document.querySelectorAll('[data-brand-list]').forEach(list => {
      const items = (Array.isArray(brands) ? brands : []).map(brand =>
        el('li', {}, el('a', { href: 'all-products.html?brand=' + encodeURIComponent(brand.slug), text: brand.name })));
      list.replaceChildren(...(items.length ? items : [el('li', { class: 'sh-muted', text: 'Brands coming soon.' })]));
      list.append(el('li', {}, el('a', { class: 'sh-mega__all', href: 'index.html#brands', text: 'See all brands' })));
    });
  }

  async function loadCategories() {
    const categories = await getWithFallback('categories.php', 'categories');
    const list = document.querySelector('[data-category-list]');
    if (!list) return;
    const items = (Array.isArray(categories) ? categories : []).slice(0, FOOTER_CATEGORY_LIMIT).map(cat =>
      el('li', {}, el('a', { href: 'category.html?slug=' + encodeURIComponent(cat.slug), text: cat.name })));
    list.replaceChildren(...(items.length ? items : [el('li', { class: 'sh-muted', text: 'Categories coming soon.' })]));
  }

  /* ===== Search with suggestions ===== */
  async function findProducts(term, signal) {
    try {
      const data = await getData('products.php?search=' + encodeURIComponent(term) + '&per_page=' + MAX_SUGGESTIONS, signal);
      return Array.isArray(data) ? data : [];
    } catch (error) {
      if (error.name === 'AbortError' || window.AlqoudPages) throw error;
      console.warn('[SiteHeader] products.php search unavailable (' + error.message + '). Using mock data.');
      const mock = await loadMock();
      const needle = term.toLowerCase();
      return (mock.products || []).filter(p => p.name.toLowerCase().includes(needle));
    }
  }

  /* Product name with the typed term wrapped in <mark>, built from text nodes (no innerHTML). */
  function highlighted(name, term) {
    const span = el('span', { class: 'sh-suggest__name' });
    const at = name.toLowerCase().indexOf(term.toLowerCase());
    if (at < 0) { span.textContent = name; return span; }
    span.append(name.slice(0, at), el('mark', { text: name.slice(at, at + term.length) }), name.slice(at + term.length));
    return span;
  }

  const searchCache = new Map(); // term -> products, shared by both search boxes

  function setupSearch(form) {
    const input = form.querySelector('input');
    const list = form.querySelector('[role="listbox"]');
    const status = form.querySelector('[data-search-status]');
    let timer = 0;
    let controller = null;
    let active = -1;
    let shownTerm = '';

    const options = () => [...list.querySelectorAll('[role="option"]')];
    function close() {
      list.hidden = true;
      input.setAttribute('aria-expanded', 'false');
      input.removeAttribute('aria-activedescendant');
      active = -1;
    }
    function open() {
      list.hidden = false;
      input.setAttribute('aria-expanded', 'true');
    }
    function highlight(index) {
      const all = options();
      if (!all.length) return;
      active = (index + all.length) % all.length;
      all.forEach((node, i) => node.setAttribute('aria-selected', i === active ? 'true' : 'false'));
      input.setAttribute('aria-activedescendant', all[active].id);
      all[active].scrollIntoView({ block: 'nearest' });
    }
    function message(text) {
      list.replaceChildren(el('p', { class: 'sh-suggest__empty', text }));
      status.textContent = text;
      open();
    }

    async function run(term) {
      if (controller) controller.abort();
      controller = new AbortController();
      const signal = controller.signal;
      form.classList.add('is-loading');
      try {
        let products = searchCache.get(term.toLowerCase());
        if (!products) {
          products = (await findProducts(term, signal)).slice(0, MAX_SUGGESTIONS);
          searchCache.set(term.toLowerCase(), products);
        }
        if (signal.aborted || input.value.trim() !== term) return;
        shownTerm = term;
        if (!products.length) return message('No products match "' + term + '".');
        const nodes = products.map((p, i) => {
          const a = el('a', { class: 'sh-suggest__item', role: 'option', id: input.id + '-opt-' + i, 'aria-selected': 'false',
            href: 'product.html?slug=' + encodeURIComponent(p.slug), tabindex: '-1' });
          a.append(highlighted(String(p.name || ''), term));
          if (p.price) a.append(el('span', { class: 'sh-suggest__price', text: (p.currency || 'BHD') + ' ' + p.price }));
          return a;
        });
        const all = el('a', { class: 'sh-suggest__all', href: 'all-products.html?search=' + encodeURIComponent(term), tabindex: '-1',
          text: 'See all results for "' + term + '"' });
        list.replaceChildren(...nodes, all);
        active = -1;
        status.textContent = products.length + (products.length === 1 ? ' suggestion' : ' suggestions') + ' available.';
        open();
      } catch (error) {
        if (error.name === 'AbortError') return;
        console.warn('[SiteHeader] search failed:', error);
        message('Suggestions are unavailable. Press Enter to search.');
      } finally {
        if (!signal.aborted) form.classList.remove('is-loading');
      }
    }

    input.addEventListener('input', () => {
      clearTimeout(timer);
      const term = input.value.trim();
      if (term.length < 2) { if (controller) controller.abort(); form.classList.remove('is-loading'); shownTerm = ''; close(); return; }
      /* Cached terms show instantly; new ones wait until typing pauses. */
      timer = setTimeout(() => run(term), searchCache.has(term.toLowerCase()) ? 0 : SEARCH_DELAY_MS);
    });

    /* Coming back to the box shows the last suggestions again. */
    input.addEventListener('focus', () => {
      if (shownTerm && input.value.trim() === shownTerm && list.childElementCount) open();
    });

    /* Mouse hover and keyboard highlight stay in sync. */
    list.addEventListener('pointermove', event => {
      const option = event.target.closest('[role="option"]');
      if (option) highlight(options().indexOf(option));
    });
    /* Keep focus in the input while clicking a suggestion, so focusout does not close the list first. */
    list.addEventListener('mousedown', event => event.preventDefault());

    input.addEventListener('keydown', event => {
      if (event.key === 'ArrowDown') { event.preventDefault(); if (list.hidden && options().length) open(); highlight(active + 1); }
      else if (event.key === 'ArrowUp') { event.preventDefault(); highlight(active - 1); }
      else if (event.key === 'Escape' && !list.hidden) { event.stopPropagation(); close(); }
      else if (event.key === 'Enter' && active >= 0 && !list.hidden) {
        event.preventDefault();
        location.assign(options()[active].href);
      }
    });

    form.addEventListener('submit', event => {
      event.preventDefault();
      const term = input.value.trim();
      if (!term) { input.focus(); return; }
      location.assign('all-products.html?search=' + encodeURIComponent(term));
    });

    form.addEventListener('focusout', event => { if (!form.contains(event.relatedTarget)) close(); });
  }

  /* ===== Mega menu ===== */
  function setupMegaMenu(header) {
    const item = header.querySelector('[data-mega]');
    if (!item) return;
    const toggle = item.querySelector('.sh-mega__toggle');
    const panel = item.querySelector('.sh-mega');
    let hoverTimer = 0;

    const isOpen = () => toggle.getAttribute('aria-expanded') === 'true';
    /* The panel stays in the page and is shown with a CSS fade (visibility keeps it
       out of the tab order and screen readers while closed). */
    function setOpen(open) {
      clearTimeout(hoverTimer);
      if (open === isOpen()) return;
      toggle.setAttribute('aria-expanded', String(open));
      item.classList.toggle('is-open', open);
    }

    /* If hover just opened the menu, a click should keep it open, not close it. */
    let hoverOpenedAt = 0;
    toggle.addEventListener('click', () => {
      if (isOpen() && Date.now() - hoverOpenedAt < 600) return;
      setOpen(!isOpen());
    });
    toggle.addEventListener('keydown', event => {
      if (event.key === 'ArrowDown') {
        event.preventDefault();
        setOpen(true);
        const first = panel.querySelector('a');
        if (first) first.focus();
      }
    });

    /* Hover only for real mice, so a tap on touch screens does not open and close at once.
       Hover intent: a short delay so the menu does not flash open when the
       mouse only passes over it, and a longer grace period before closing. */
    item.addEventListener('pointerenter', event => {
      if (event.pointerType !== 'mouse') return;
      clearTimeout(hoverTimer);
      hoverTimer = setTimeout(() => { if (!isOpen()) hoverOpenedAt = Date.now(); setOpen(true); }, 90);
    });
    item.addEventListener('pointerleave', event => {
      if (event.pointerType !== 'mouse') return;
      clearTimeout(hoverTimer);
      hoverTimer = setTimeout(() => setOpen(false), 220);
    });
    /* Clicking a link inside closes the menu straight away (matters for same-page links). */
    panel.addEventListener('click', event => { if (event.target.closest('a')) setOpen(false); });

    item.addEventListener('keydown', event => {
      if (event.key === 'Escape' && isOpen()) { setOpen(false); toggle.focus(); }
    });
    item.addEventListener('focusout', event => { if (!item.contains(event.relatedTarget)) setOpen(false); });
    document.addEventListener('click', event => { if (isOpen() && !item.contains(event.target)) setOpen(false); });
  }

  /* ===== Mobile drawer ===== */
  function setupDrawer(root) {
    const drawer = root.querySelector('#sh-drawer');
    const overlay = root.querySelector('.sh-overlay');
    const openBtn = root.querySelector('.sh-menu-btn');
    const searchBtn = root.querySelector('.sh-search-btn');
    const groupToggle = drawer.querySelector('.sh-drawer__group-toggle');
    const group = drawer.querySelector('.sh-drawer__group');
    let opener = openBtn;

    const isOpen = () => drawer.classList.contains('is-open');
    const focusables = () => [...drawer.querySelectorAll('a[href], button, input')].filter(n => n.offsetParent !== null);

    /* Opening and closing both slide; CSS visibility keeps the closed drawer out of the tab order. */
    function setOpen(open, focusTarget) {
      if (open === isOpen()) return;
      const html = document.documentElement;
      if (open) {
        /* Keep the page from jumping sideways when the scrollbar disappears. */
        const gap = window.innerWidth - html.clientWidth;
        html.style.setProperty('--sh-scrollbar-gap', gap + 'px');
      }
      html.classList.toggle('sh-scroll-lock', open);
      drawer.classList.toggle('is-open', open);
      overlay.classList.toggle('is-open', open);
      openBtn.setAttribute('aria-expanded', String(open));
      if (searchBtn) searchBtn.setAttribute('aria-expanded', String(open));
      if (open) {
        const target = focusTarget || drawer.querySelector('[data-drawer-close]');
        /* Wait a frame so the drawer is visible before focusing inside it. */
        requestAnimationFrame(() => target && target.focus({ preventScroll: true }));
      } else if (opener) {
        opener.focus({ preventScroll: true });
      }
    }

    openBtn.addEventListener('click', () => { opener = openBtn; setOpen(true); });
    if (searchBtn) searchBtn.addEventListener('click', () => {
      opener = searchBtn;
      setOpen(true, drawer.querySelector('input[type="search"]'));
    });
    root.querySelectorAll('[data-drawer-close]').forEach(n => n.addEventListener('click', () => setOpen(false)));
    /* Following a link closes the drawer (needed for same-page links such as Top Brands on the home page). */
    drawer.addEventListener('click', event => {
      const a = event.target.closest('a[href]');
      if (a && !a.matches('.sh-drawer__head .sh-logo')) setOpen(false);
    });
    groupToggle.addEventListener('click', () => {
      const open = groupToggle.getAttribute('aria-expanded') !== 'true';
      groupToggle.setAttribute('aria-expanded', String(open));
      group.hidden = !open;
    });

    drawer.addEventListener('keydown', event => {
      if (event.key === 'Escape') { event.preventDefault(); setOpen(false); return; }
      if (event.key !== 'Tab') return;
      const nodes = focusables();
      if (!nodes.length) return;
      const first = nodes[0], last = nodes[nodes.length - 1];
      if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
      else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
    });

    /* Close the drawer if the window grows past the mobile breakpoint. */
    window.matchMedia('(min-width: 768px)').addEventListener('change', e => { if (e.matches && isOpen()) setOpen(false); });
  }

  /* ===== Newsletter ===== */
  const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

  function setupNewsletter(form) {
    if (form && window.AlqoudPages) return window.AlqoudPages.disableForm(form, 'Newsletter signup');
    const input = form.querySelector('input[type="email"]');
    const button = form.querySelector('button');
    const msg = form.querySelector('.sh-news__msg');
    const show = (text, kind) => { msg.textContent = text; msg.dataset.kind = kind; };

    form.addEventListener('submit', async event => {
      event.preventDefault();
      const email = input.value.trim();
      if (!EMAIL_PATTERN.test(email) || email.length > 190) {
        input.setAttribute('aria-invalid', 'true');
        show('Please enter a valid email address, for example name@company.com.', 'error');
        input.focus();
        return;
      }
      input.removeAttribute('aria-invalid');
      button.disabled = true;
      show('Subscribing…', 'info');
      try {
        const response = await fetch(API_BASE + 'newsletter.php', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
          credentials: 'same-origin',
          body: JSON.stringify({ email })
        });
        let result = null;
        try { result = await response.json(); } catch (e) { /* not JSON: endpoint missing */ }
        if (response.ok && result && result.success) {
          show('Thanks, you are subscribed.', 'success');
          form.reset();
        } else if (result && result.message) {
          show(result.message, 'error');
        } else {
          console.warn('[SiteHeader] newsletter.php unavailable (HTTP ' + response.status + ').');
          show('Newsletter signup is coming soon. Please try again later.', 'error');
        }
      } catch (error) {
        console.warn('[SiteHeader] newsletter.php unavailable:', error);
        show('Could not reach the server. Please try again later.', 'error');
      } finally {
        button.disabled = false;
      }
    });
    input.addEventListener('input', () => { if (input.hasAttribute('aria-invalid')) { input.removeAttribute('aria-invalid'); show('', 'info'); } });
  }

  /* ===== Sticky header ===== */
  /* The top bar scrolls away; the logo, search and navigation stay on screen.
     A shadow appears once the page has scrolled. */
  function setupSticky(headerRoot) {
    const topbar = headerRoot.querySelector('.sh-topbar');
    headerRoot.classList.add('sh-sticky');
    const measure = () => headerRoot.style.setProperty('--sh-topbar-h', topbar.offsetHeight + 'px');
    measure();
    window.addEventListener('resize', measure, { passive: true });
    let ticking = false;
    const update = () => {
      ticking = false;
      headerRoot.classList.toggle('is-scrolled', window.scrollY > topbar.offsetHeight);
    };
    window.addEventListener('scroll', () => { if (!ticking) { ticking = true; requestAnimationFrame(update); } }, { passive: true });
    update();
  }

  /* Press "/" anywhere (outside a form field) to jump to the search box. */
  function setupSearchShortcut(headerRoot) {
    document.addEventListener('keydown', event => {
      if (event.key !== '/' || event.ctrlKey || event.metaKey || event.altKey) return;
      const t = event.target;
      if (t.isContentEditable || /^(INPUT|TEXTAREA|SELECT)$/.test(t.tagName)) return;
      const input = headerRoot.querySelector('#sh-search');
      if (!input || input.offsetParent === null) return; // hidden on mobile
      event.preventDefault();
      input.focus();
      input.select();
    });
  }

  /* ===== Start ===== */
  function init() {
    const headerRoot = document.getElementById('site-header');
    const footerRoot = document.getElementById('site-footer');

    if (headerRoot) {
      headerRoot.innerHTML = headerMarkup();
      setupMegaMenu(headerRoot);
      setupDrawer(headerRoot);
      headerRoot.querySelectorAll('[data-search]').forEach(setupSearch);
      setupSticky(headerRoot);
      setupSearchShortcut(headerRoot);
    }
    if (footerRoot) {
      footerRoot.innerHTML = footerMarkup();
      // Keep chat within the sticky header whenever there is no clear side gutter.
      const chat = footerRoot.querySelector('.sh-whatsapp');
      const tools = headerRoot?.querySelector('.sh-main__tools');
      if (tools && chat) {
        const compact = matchMedia('(max-width: 1359px)');
        const positionChat = () => compact.matches ? tools.prepend(chat) : footerRoot.append(chat);
        compact.addEventListener('change', positionChat);
        positionChat();
      }
      setupNewsletter(footerRoot.querySelector('[data-newsletter]'));
    }

    const safely = (name, task) => task().catch(error => console.warn('[SiteHeader] ' + name + ' failed:', error));
    if (headerRoot) {
      safely('cart count', refreshCartCount);
      safely('brands', loadBrands);
    }
    if (footerRoot) safely('categories', loadCategories);
  }

  document.addEventListener('cart:updated', () => { refreshCartCount().catch(() => {}); });

  window.SiteHeader = {
    refreshCartCount,
    contact: Object.freeze({
      address: CONTACT_ADDRESS, email: CONTACT_EMAIL, phone: CONTACT_PHONE, hours: OPENING_HOURS
    })
  };

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init);
  else init();
})();
