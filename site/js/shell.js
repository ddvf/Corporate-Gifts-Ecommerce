// Temporary page shell for Sayed's pages. Vivan can replace the contents of
// #site-header and #site-footer without changing the page controllers.
import { $, el, button, openModal } from './common.js';

const logo = () => el('a', { class: 'wordmark', href: 'all-products.html', 'aria-label': 'Alqoud Gifts catalogue' }, el('span', { class: 'logo-mark', 'aria-hidden': 'true', text: 'a' }), el('span', {}, el('strong', { text: 'ALQOUD' }), el('small', { text: 'CORPORATE GIFTS' })));
const page = document.body.dataset.page;
const blog = page === 'blog' || page === 'post';
const header = $('#site-header');
const search = el('form', { class: 'header-search', action: 'all-products.html', role: 'search' }, el('span', { 'aria-hidden': 'true', text: '⌕' }), el('input', { type: 'search', name: 'search', placeholder: 'Search the catalogue…', 'aria-label': 'Search all products', maxlength: 100 }), el('button', { type: 'submit', 'aria-label': 'Search products', text: 'Search' }));
const menuButton = button('Menu', () => { const expanded = menuButton.getAttribute('aria-expanded') !== 'true'; menuButton.setAttribute('aria-expanded', String(expanded)); $('#primary-navigation').classList.toggle('is-open', expanded); }, 'menu-toggle');
menuButton.setAttribute('aria-expanded', 'false');
menuButton.setAttribute('aria-controls', 'primary-navigation');
const navigation = el('nav', { id: 'primary-navigation', class: 'primary-nav container', 'aria-label': 'Main navigation' },
  el('a', { href: 'all-products.html', class: !blog ? 'active' : '', 'aria-current': !blog ? 'page' : null, text: 'All products' }),
  el('a', { href: 'all-products.html#collections', text: 'Our collections' }),
  el('a', { href: 'all-products.html?new=1#catalogue', text: 'New arrivals' }),
  el('a', { href: 'blog.html', class: blog ? 'active' : '', 'aria-current': blog ? 'page' : null, text: 'The gifting journal' }),
  el('span', { class: 'nav-spacer' }), el('span', { class: 'nav-note', text: 'Bahrain · BHD' }));
header.append(el('div', { class: 'announcement' }, el('div', { class: 'container announcement-inner' }, el('span', { text: 'Corporate gifting and custom branding in Bahrain' }), el('a', { href: 'mailto:Gifts@AlQoud.com', text: 'Gifts@AlQoud.com' }))),
  el('div', { class: 'header-main container' }, logo(), search, el('a', { class: 'header-phone', href: 'tel:+97317600090', text: '+973 1760 0090' }), button('Request a quote', event => showQuote(event.currentTarget), 'button button-small'), menuButton),
  el('div', { class: 'nav-wrap' }, navigation));

$('#site-footer').append(el('section', { class: 'closing-cta' }, el('div', { class: 'container closing-inner' }, el('div', {}, el('h2', { text: 'Planning a branded gift order?' }), el('p', { text: 'Send your shortlist, quantity and delivery date to the gifting team.' })), button('Plan your gifts', event => showQuote(event.currentTarget), 'button button-light'))),
  el('div', { class: 'footer-main container' }, el('div', { class: 'footer-brand' }, logo(), el('p', { text: 'Considered corporate gifts and branded essentials. Made for the people who make your business.' })),
  el('div', {}, el('h3', { text: 'Explore' }), el('a', { href: 'all-products.html', text: 'All products' }), el('a', { href: 'all-products.html#collections', text: 'Shop collections' }), el('a', { href: 'blog.html', text: 'Gifting journal' })),
  el('div', {}, el('h3', { text: 'Get in touch' }), el('a', { href: 'mailto:Gifts@AlQoud.com', text: 'Gifts@AlQoud.com' }), el('a', { href: 'tel:+97317600090', text: '+973 1760 0090' }), el('p', { text: 'Kingdom of Bahrain' }))),
  el('div', { class: 'footer-bottom container' }, el('span', { text: `© ${new Date().getFullYear()} Alqoud Gifts. All rights reserved.` }), el('a', { href: 'blog.html', text: 'Gifting journal' })));

const quote = el('dialog', { class: 'quote-dialog', 'aria-labelledby': 'quote-heading' });
quote.append(button('×', () => quote.close(), 'dialog-close'), el('h2', { id: 'quote-heading', text: 'Request a gifting quote' }), el('p', { text: 'Share your product shortlist, quantity, budget, and delivery date with our team. We’ll help with the details.' }), el('a', { class: 'button', href: 'mailto:Gifts@AlQoud.com?subject=Corporate%20gifting%20enquiry', text: 'Email the gifting team' }), el('a', { class: 'text-link', href: 'tel:+97317600090', text: 'Call +973 1760 0090' }));
quote.querySelector('.dialog-close').setAttribute('aria-label', 'Close enquiry');
document.body.append(quote);
function showQuote(opener) { openModal(quote, opener); }
document.addEventListener('keydown', event => { if (event.key === 'Escape') { navigation.classList.remove('is-open'); menuButton.setAttribute('aria-expanded', 'false'); } });
