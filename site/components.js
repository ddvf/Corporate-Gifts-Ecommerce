/* Shared home-design components. Pages mount the same header and footer. */

/* Escape text before putting it on the page (security rule). */
const esc = s => String(s ?? '').replace(/[&<>"']/g, c =>
  ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

/* ---- Components ---- */
function Button(text, href, variant = '') {
  return `<a class="btn ${esc(variant)}" href="${esc(href)}">${esc(text)}</a>`;
}
function SectionTitle(title, sub = '') {
  return `<div class="section-title"><h2>${esc(title)}</h2>${sub ? `<p>${esc(sub)}</p>` : ''}</div>`;
}
function Card({ image, title, subtitle = '', href = '#', preview }) {
  return `<a class="card" href="${esc(href)}">
    <img src="${esc(preview?.src || image)}" ${preview ? `srcset="${esc(preview.srcset)}" sizes="(max-width: 768px) 46vw, (max-width: 1024px) 30vw, 282px"` : ''} alt="" loading="lazy" decoding="async">
    <div class="card__body"><h3>${esc(title)}</h3>${subtitle ? `<p>${esc(subtitle)}</p>` : ''}</div></a>`;
}

/* ---- Shared header and footer (every page calls these) ---- */
function renderHeader() {
  const el = document.getElementById('site-header');
  if (!el) return;
  el.innerHTML = `
  <header class="header"><div class="container header__row">
    <a class="logo" href="index.html"><img src="assets/mark.svg" width="32" height="32" alt="">Alqoud Gifts</a>
    <nav class="nav" id="nav" aria-label="Main">
      <a href="index.html" data-pages="home">Home</a><a href="all-products.html" data-pages="catalogue category">All Products</a>
      <a href="index.html#brands">Brands</a><a href="dealer-portal.html" data-team-page="The dealer portal">Dealer portal</a>
      <a href="blog.html" data-pages="blog post">Blog</a><a href="#contact-details">Contact</a>
    </nav>
    <div class="header__tools">
      <form class="header-search" role="search" action="all-products.html#catalogue"><input type="search" name="search" aria-label="Search all products" placeholder="Search gifts" maxlength="100"><button type="submit">Search</button></form>
      <a href="login.html" data-team-page="Sign in">Sign in</a>
      <a href="cart.html">Cart</a>
      <button class="burger" id="burger" aria-label="Menu" aria-expanded="false">Menu</button>
    </div></div></header>`;
  const current = document.body.dataset.page;
  for (const link of el.querySelectorAll('[data-pages]')) {
    if (link.dataset.pages.split(' ').includes(current)) link.setAttribute('aria-current', 'page');
  }
  const b = document.getElementById('burger'), n = document.getElementById('nav');
  b.addEventListener('click', () => b.setAttribute('aria-expanded', n.classList.toggle('is-open')));
}
function renderFooter() {
  const el = document.getElementById('site-footer');
  if (!el) return;
  el.innerHTML = `
  <footer class="footer"><div class="container">
    <div class="footer__grid">
      <div><h3>Alqoud Gifts</h3><p>Corporate gifts and branded merchandise for businesses across Bahrain.</p></div>
      <div><h3>Shop</h3><ul><li><a href="all-products.html">All products</a></li><li><a href="category.html?slug=technology">Technology</a></li><li><a href="category.html?slug=drinkware-and-tableware">Drinkware</a></li></ul></div>
      <div><h3>Company</h3><ul><li><a href="blog.html">Blog</a></li><li><a href="dealer-portal.html" data-team-page="The dealer portal">Dealer portal</a></li><li><a href="mailto:Gifts@AlQoud.com">Contact</a></li></ul></div>
      <div id="contact-details"><h3>Contact</h3><ul><li><a href="mailto:Gifts@AlQoud.com">Gifts@AlQoud.com</a></li><li><a href="tel:+97317600090">+973 1760 0090</a></li><li>Kingdom of Bahrain</li></ul></div>
    </div>
    <p class="footer__copy">&copy; ${new Date().getFullYear()} Alqoud Gifts. All rights reserved.</p>
  </div></footer>`;
}
document.addEventListener('DOMContentLoaded', () => { renderHeader(); renderFooter(); });
