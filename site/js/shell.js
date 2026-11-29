import { $, el } from './common.js';

const logo = () => el('a', { class: 'wordmark', href: 'all-products.html', 'aria-label': 'Alqoud Corporate Gifts' },
  el('img', { class: 'brand-mark', src: 'assets/mark.svg', alt: '', width: 40, height: 42 }),
  el('span', {}, el('strong', { text: 'ALQOUD' }), el('small', { text: 'CORPORATE GIFTS' })));
const page = document.body.dataset.page;
function navLink(text, href, pages) {
  return el('a', { href, text, 'aria-current': pages.includes(page) ? 'page' : null });
}
const search = el('form', { class: 'header-search', action: 'all-products.html#catalogue', role: 'search' },
  el('input', { type: 'search', name: 'search', placeholder: 'Search products or brands', 'aria-label': 'Search all products', maxlength: 100 }),
  el('button', { type: 'submit', text: 'Search' }));
const cart = el('a', { class: 'cart-link', href: 'cart.html' },
  el('span', { class: 'bag-icon', 'aria-hidden': 'true' }), 'Cart');
$('#site-header').append(el('div', { class: 'container store-header' }, logo(),
  el('nav', { class: 'store-nav', 'aria-label': 'Main navigation' },
    navLink('All Products', 'all-products.html', ['catalogue', 'category']), navLink('Blog', 'blog.html', ['blog', 'post'])), search, cart));
$('#site-footer').append(el('div', { class: 'footer-main container' },
  el('div', { class: 'footer-brand' }, logo(), el('p', { text: 'Corporate gifts, branded merchandise and presentation sets from Alqoud in Bahrain.' })),
  el('div', {}, el('h3', { text: 'Shop' }), el('a', { href: 'all-products.html', text: 'All Products' }), el('a', { href: 'blog.html', text: 'Blog' }), el('a', { href: 'cart.html', text: 'Cart' })),
  el('div', {}, el('h3', { text: 'Alqoud Gifts' }), el('a', { href: 'mailto:Gifts@AlQoud.com', text: 'Gifts@AlQoud.com' }), el('a', { href: 'tel:+97317600090', text: '+973 1760 0090' }), el('p', { text: 'Kingdom of Bahrain' }))),
  el('div', { class: 'footer-bottom container', text: '© ' + new Date().getFullYear() + ' Alqoud Gifts' }));

// Keep a native link to the team's page. Give feedback while that route is pending.
document.addEventListener('click', async event => {
  const link = event.target.closest('a[href="cart.html"]');
  if (!link || event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
  event.preventDefault();
  const target = link.href;
  try {
    const response = await fetch(target, { method: 'HEAD', cache: 'no-store' });
    if (response.status !== 404 && response.status !== 410) { location.assign(target); return; }
  } catch { location.assign(target); return; }
  const host = link.closest('dialog') || document.body;
  let notice = host.querySelector('.cart-route-notice');
  if (!notice) {
    notice = el('div', { class: 'cart-route-notice', role: 'status' });
    host.append(notice);
  }
  notice.textContent = 'The cart page is coming soon.';
  clearTimeout(notice.hideTimer);
  notice.hideTimer = setTimeout(() => notice.remove(), 4500);
});
