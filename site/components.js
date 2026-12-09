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
