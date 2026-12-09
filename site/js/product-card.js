import { el, imageNode, safeImage, route, money, api, button, openModal } from './common.js';
import { addToCartForm } from './cart-handoff.js';

/** Reusable product card for catalogue, category and home pages. */
export function ProductCard(product, { images = {}, onQuickView = showProductPreview, eager = false, detailPage = 'product.html' } = {}) {
  const record = images[product.slug];
  const href = route(detailPage, { slug: product.slug });
  const card = el('article', { class: 'product-card card', 'data-product-slug': product.slug });
  const media = el('div', { class: 'product-media' }, el('a', { href, tabindex: '-1', 'aria-hidden': 'true' }, imageNode(record?.image || product.image, product.name, '', eager, {
    preview: record?.preview, sizes: '(max-width: 700px) 46vw, (max-width: 1000px) 23vw, (max-width: 1320px) 18vw, 235px'
  })));
  const purchase = addToCartForm(product);
  const quickView = button('Quick view', () => onQuickView(product, images, quickView, purchase.elements.quantity), 'quick-view');
  quickView.setAttribute('aria-label', `Quick view ${product.name}`);
  media.append(quickView);
  card.append(media, el('div', { class: 'product-info card__body' }, el('p', { class: 'product-brand', text: product.brand?.name || '' }), el('h3', {}, el('a', { href, text: product.name })), el('p', { class: 'product-price', text: money(product.price, product.currency) }), purchase));
  return card;
}
export default ProductCard;

export async function showProductPreview(product, images, opener, cardQuantity) {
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
    const picture = imageNode(record?.image || data.image, data.name, 'preview-image', true);
    const motion = matchMedia('(prefers-reduced-motion: no-preference)');
    picture.addEventListener('load', () => {
      if (motion.matches && dialog.open) {
        picture.animate([{ opacity: .65 }, { opacity: 1 }], { duration: 170, easing: 'ease-out' });
      }
    });
    const media = el('div', { class: 'preview-media' }, el('div', { class: 'photo-stage' }, picture));
    if (record?.gallery?.length > 1) {
      const choices = el('div', { class: 'photo-choices', role: 'group', 'aria-label': 'Product photos' });
      for (const [index, view] of record.gallery.entries()) {
        const choice = button(view.label, () => {
          picture.src = safeImage(view.image);
          picture.alt = data.name + ' — ' + view.label;
          for (const other of choices.children) other.setAttribute('aria-pressed', String(other === choice));
        }, 'photo-choice');
        choice.setAttribute('aria-pressed', String(index === 0));
        choices.append(choice);
      }
      media.append(choices);
    }
    info.append(list, addToCartForm(data, cardQuantity));
    if (data.sku) info.append(el('p', { class: 'small item-reference', text: 'SKU ' + data.sku }));
    body.replaceChildren(media, info);
  } catch (error) { if (dialog.isConnected) body.replaceChildren(el('p', { role: 'alert', text: error.message }), button('Try again', () => { dialog.close(); showProductPreview(product, images, opener, cardQuantity); })); }
}
