/* components.js - shared helpers. Load AFTER mock/mock-data.js on every page. */

const USE_API = true; // true = real API (Sara). false = mock data

/* Escape text before putting it on the page (security rule). */
const esc = s => String(s ?? '').replace(/[&<>"']/g, c =>
  ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

/* ---- Image helpers ---- */
const IMG_BASE = '../api/'; // change after you know where Sara's images are
const imgUrl = p => !p ? '' : (/^(https?:)?\/\//.test(p) ? p : IMG_BASE + p);
const IMG_FALLBACK = "this.onerror=null;this.src='https://picsum.photos/seed/'+encodeURIComponent(this.alt)+'/600/450'";

/* ---- Components ---- */
function Button(text, href, variant = '') {
  return `<a class="btn ${esc(variant)}" href="${esc(href)}">${esc(text)}</a>`;
}
function SectionTitle(title, sub = '') {
  return `<div class="section-title"><h2>${esc(title)}</h2>${sub ? `<p>${esc(sub)}</p>` : ''}</div>`;
}
function Card({ image, title, subtitle = '', href = '#' }) {
  return `<a class="card" href="${esc(href)}">
    <img src="${esc(imgUrl(image))}" alt="${esc(title)}" loading="lazy" onerror="${IMG_FALLBACK}">
    <div class="card__body"><h3>${esc(title)}</h3>${subtitle ? `<p>${esc(subtitle)}</p>` : ''}</div></a>`;
}

/* ---- Data: real API, falls back to mock if the API fails ---- */
async function getData(key, apiUrl) {
  if (!USE_API) return window.MOCK[key] || [];
  try {
    const r = await fetch(apiUrl);
    if (!r.ok) throw new Error('HTTP ' + r.status);
    const j = await r.json();
    if (Array.isArray(j)) return j;
    if (j.success === false) throw new Error(j.message || 'API error');
    return j.data || j.items || [];
  } catch (e) {
    console.error('API failed, using mock:', e);
    return window.MOCK[key] || [];
  }
}

/* ---- Shared header and footer (every page calls these) ---- */
function renderHeader() {
  const el = document.getElementById('site-header');
  if (!el) return;
  el.innerHTML = `
  <div class="topbar">Fast delivery across Bahrain, with your logo on every item</div>
  <header class="header"><div class="container header__row">
    <a class="logo" href="index.html">Lumora Gifts</a>
    <nav class="nav" id="nav" aria-label="Main">
      <a href="index.html">Home</a><a href="shop.html">Shop</a>
      <a href="index.html#brands">Brands</a><a href="dealer.html">Dealer portal</a>
      <a href="blog.html">Blog</a><a href="contact.html">Contact</a>
    </nav>
    <div class="header__tools">
      <a href="account.html">Sign in</a>
      <a href="cart.html">Cart (<span id="cartCount">0</span>)</a>
      <button class="burger" id="burger" aria-label="Menu" aria-expanded="false">Menu</button>
    </div></div></header>`;
  const b = document.getElementById('burger'), n = document.getElementById('nav');
  b.addEventListener('click', () => b.setAttribute('aria-expanded', n.classList.toggle('is-open')));
}
function renderFooter() {
  const el = document.getElementById('site-footer');
  if (!el) return;
  el.innerHTML = `
  <footer class="footer"><div class="container">
    <div class="footer__grid">
      <div><h3>Lumora Gifts</h3><p>Corporate gifts and branded merchandise for businesses across Bahrain.</p></div>
      <div><h3>Shop</h3><ul><li><a href="shop.html">All products</a></li><li><a href="shop.html?cat=technology">Technology</a></li><li><a href="shop.html?cat=drinkware-and-tableware">Drinkware</a></li></ul></div>
      <div><h3>Company</h3><ul><li><a href="blog.html">Blog</a></li><li><a href="dealer.html">Dealer portal</a></li><li><a href="contact.html">Contact</a></li></ul></div>
      <div><h3>Contact</h3><ul><li>hello@example.com</li><li>+973 0000 0000</li><li>Manama, Bahrain</li></ul></div>
    </div>
    <p class="footer__copy">&copy; ${new Date().getFullYear()} Lumora Gifts. All rights reserved.</p>
  </div></footer>
  <a class="wa" href="https://wa.me/97300000000" aria-label="Chat on WhatsApp">WhatsApp</a>`;
}
document.addEventListener('DOMContentLoaded', () => { renderHeader(); renderFooter(); });