import { buyControl } from './shopping.js';
import { el, imageNode, safeImage, route, money, api, button, openModal } from './common.js';

/** Reusable DOM component. No interpolation of API text into innerHTML.
 * ProductCard(product, { images, onQuickView }) returns an <article>.
 * Include css/sayed.css (or reuse its .product-card rules) on the host page.
 */
export function ProductCard(product, { images = {}, onQuickView = showProductPreview, detailPage = 'product.html' } = {}) {
  const record = images[product.slug];
  const href = route(detailPage, { slug: product.slug });
  const card = el('article', { class: 'product-card', 'data-product-slug': product.slug });
  const media = el('div', { class: 'product-media' }, el('a', { href, tabindex: '-1', 'aria-hidden': 'true' }, imageNode(record?.image || product.image, product.name)));
  const quickView = button('Quick view', () => onQuickView(product, images, quickView), 'quick-view');
  quickView.setAttribute('aria-label', `Quick view ${product.name}`);
  media.append(quickView);
  card.append(media, el('div', { class: 'product-info' }, el('p', { class: 'product-brand', text: product.brand?.name || '' }), el('h3', {}, el('a', { href, text: product.name })), el('p', { class: 'product-price', text: money(product.price, product.currency) }), buyControl(product)));
  return card;
}
export default ProductCard;

export async function showProductPreview(product, images, opener) {
  const dialog = el('dialog', { class: 'product-dialog', 'aria-label': `${product.name} quick view` });
  const close = button('×', () => dialog.close(), 'dialog-close'); close.setAttribute('aria-label', 'Close product preview');
  const body = el('div', { class: 'preview-content' }, el('p', { role: 'status', text: 'Loading product…' }));
  dialog.append(close, body); document.body.append(dialog);
  dialog.addEventListener('close', () => dialog.remove(), { once: true });
  openModal(dialog, opener);
  try {
    const { data } = await api('product.php', { slug: product.slug });
    if (!dialog.isConnected) return;
    const info = el('div', { class: 'preview-info' }, el('p', { class: 'eyebrow', text: data.brand?.name || '' }), el('h2', { text: data.name }), el('p', { class: 'preview-price', text: money(data.price, data.currency) }), el('p', { text: data.short_description }), el('p', { class: 'preview-description', text: data.description }));
    const list = el('dl', { class: 'specifications' });
    (data.specification_items || []).forEach(item => list.append(el('dt', { text: item.label }), el('dd', { text: item.value })));
    const record = images[data.slug];
    const picture = imageNode(record?.image || safeImage(data.image), data.name, 'preview-image', true);
    const media = el('div', { class: 'preview-media' }, picture);
    const reference = el('p', { class: 'small item-reference' });
    function describe(kind) {
      const note = kind === 'catalogue-reconstruction' ? 'Reconstructed from the supplier catalogue.' : kind === 'photographic-illustration' ? 'Illustrative product image.' : kind === 'catalogue-reference' ? 'Supplier catalogue photograph.' : '';
      reference.textContent = [data.sku, note].filter(Boolean).join(' · ');
    }
    describe(record?.kind);
    if (record?.gallery?.length) {
      const views = el('div', { class: 'photo-choices', role: 'group', 'aria-label': 'Product photos' });
      for (const [index, view] of record.gallery.entries()) {
        const choice = button(view.label, () => {
          picture.src = safeImage(view.image);
          picture.alt = data.name + ' — ' + view.label;
          describe(view.kind);
          for (const item of views.children) item.setAttribute('aria-pressed', String(item === choice));
        }, 'photo-choice');
        choice.setAttribute('aria-pressed', String(index === 0));
        views.append(choice);
      }
      media.append(views);
    }
    info.append(list, buyControl(data, true), reference);
    body.replaceChildren(media, info);
  } catch (error) { if (dialog.isConnected) body.replaceChildren(el('p', { role: 'alert', text: error.message }), button('Try again', () => { dialog.close(); showProductPreview(product, images, opener); })); }
}
