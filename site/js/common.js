export const $ = (selector, root = document) => root.querySelector(selector);
export const $$ = (selector, root = document) => [...root.querySelectorAll(selector)];
export function el(tag, attrs = {}, ...children) {
  const node = document.createElement(tag);
  for (const [key, value] of Object.entries(attrs)) {
    if (value === undefined || value === null || value === false) continue;
    if (key === 'class') node.className = value;
    else if (key === 'text') node.textContent = value;
    else node.setAttribute(key, value === true ? '' : String(value));
  }
  for (const child of children.flat()) if (child != null) node.append(child);
  return node;
}
export const route = (page, params = {}) => `${page}?${new URLSearchParams(params)}`;
// Only the static Pages build loads this adapter, before any page scripts.
export const preview = window.AlqoudPages;
export function storeFetch(url, options) {
  return preview ? preview.request(url, options) : fetch(url, options);
}
export const productPage = preview ? 'product.html' : 'product-link.php';
export const categoryURL = slug => route('category.html', { slug });
export function safeImage(path) {
  if (!path) return 'assets/image-pending.svg';
  try {
    const url = new URL(path, document.baseURI);
    return url.origin === location.origin || url.protocol === 'https:' ? url.href : 'assets/image-pending.svg';
  } catch { return 'assets/image-pending.svg'; }
}
let manifestPromise;
export function imageManifest() {
  if (preview && document.body.dataset.page === 'home') return preview.homeImages();
  return manifestPromise ??= fetch('assets/catalogue-manifest.json').then(r => {
    if (!r.ok) throw new Error('Image manifest unavailable');
    return r.json();
  }).catch(() => ({}));
}
export function cataloguePreview(src) {
  if (!/^assets\/(?:supplier\/p\d+-\d+|retail\/alg-\d{3})\.webp$/.test(src)) return;
  const base = src.slice(0, -5);
  return {
    src: base + '-320.webp', width: 320, height: 320,
    srcset: base + '-320.webp 320w, ' + base + '-640.webp 640w, ' + src + ' 1200w'
  };
}
export function imageNode(src, alt, className = '', eager = false, responsive) {
  const full = safeImage(src);
  const preview = responsive && (responsive.preview || cataloguePreview(src));
  const image = el('img', { alt, class: className, loading: eager ? 'eager' : 'lazy', decoding: 'async',
    width: preview?.width, height: preview?.height, sizes: preview && responsive.sizes,
    srcset: preview?.srcset, src: preview ? safeImage(preview.src) : full });
  image.addEventListener('error', () => {
    if (image.hasAttribute('srcset')) {
      image.removeAttribute('srcset');
      image.removeAttribute('sizes');
      image.src = full;
    } else if (image.src !== safeImage('assets/image-pending.svg')) {
      image.src = 'assets/image-pending.svg';
    }
  });
  return image;
}
export async function api(endpoint, params = {}, signal) {
  if (preview) return preview.read(endpoint, new URLSearchParams(params), signal);
  const response = await fetch(`../api/${endpoint}?${new URLSearchParams(params)}`, { signal, headers: { Accept: 'application/json' } });
  let payload;
  try { payload = await response.json(); } catch { throw new Error('The catalogue is temporarily unavailable. Please try again.'); }
  if (!response.ok || !payload.success) {
    const error = new Error(payload.message || 'Something went wrong. Please try again.');
    error.status = response.status;
    error.meta = payload.meta;
    throw error;
  }
  return payload;
}
export function statusBox(title, detail, action) {
  const box = el('div', { class: 'status-box', role: 'status' }, el('span', { class: 'status-icon', 'aria-hidden': 'true', text: '◇' }), el('h2', { text: title }), el('p', { text: detail }));
  if (action) box.append(action);
  return box;
}
export function button(text, onClick, className = 'btn') {
  const node = el('button', { type: 'button', class: className, text });
  node.addEventListener('click', onClick);
  return node;
}
export function pagination(meta, onChange) {
  const nav = el('nav', { class: 'pagination', 'aria-label': 'Pagination' });
  if (!meta || meta.total_pages < 2) return nav;
  const add = (label, page, disabled = false) => {
    const control = button(label, () => onChange(page), page === meta.page ? 'page-button current' : 'page-button');
    control.disabled = disabled;
    if (page === meta.page && /^\d+$/.test(label)) control.setAttribute('aria-current', 'page');
    nav.append(control);
  };
  add('Previous', meta.page - 1, meta.page <= 1);
  const pages = [...new Set([1, meta.page - 1, meta.page, meta.page + 1, meta.total_pages])].filter(p => p >= 1 && p <= meta.total_pages).sort((a, b) => a - b);
  pages.forEach((page, i) => { if (i && page - pages[i - 1] > 1) nav.append(el('span', { text: '…' })); add(String(page), page); });
  add('Next', meta.page + 1, meta.page >= meta.total_pages);
  return nav;
}
export function dateLabel(value) {
  const date = new Date(String(value || '').replace(' ', 'T'));
  return Number.isNaN(date.getTime()) ? '' : new Intl.DateTimeFormat('en-GB', { day: 'numeric', month: 'long', year: 'numeric' }).format(date);
}
export function money(value, currency = 'BHD') {
  if (value == null) return 'Currently unavailable';
  return `${currency} ${Number(value).toLocaleString('en-BH', { minimumFractionDigits: 3, maximumFractionDigits: 3 })}`;
}
export function openModal(dialog, opener) {
  dialog.showModal();
  dialog.addEventListener('close', () => opener?.focus(), { once: true });
  dialog.addEventListener('click', e => { if (e.target === dialog) { const r = dialog.getBoundingClientRect(); if (e.clientX < r.left || e.clientX > r.right || e.clientY < r.top || e.clientY > r.bottom) dialog.close(); } });
}
export function skeletons(target, count = 8) {
  target.replaceChildren(...Array.from({ length: count }, () => el('div', { class: 'skeleton-card', 'aria-hidden': 'true' }, el('div'), el('span'), el('span'))));
}
