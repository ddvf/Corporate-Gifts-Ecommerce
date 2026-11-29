import { el, imageNode, safeImage, route, money, api, button, openModal } from './common.js';

function cartLink() {
  return el('a', { href: 'cart.html', class: 'buy-button', text: 'Go to cart' });
}

/** Reusable product card for catalogue, category and home pages. */
export function ProductCard(product, { images = {}, onQuickView = showProductPreview, eager = false, detailPage = 'product.html' } = {}) {
  const record = images[product.slug];
  const href = route(detailPage, { slug: product.slug });
  const card = el('article', { class: 'product-card', 'data-product-slug': product.slug });
  const media = el('div', { class: 'product-media' }, el('a', { href, tabindex: '-1', 'aria-hidden': 'true' }, imageNode(record?.image || product.image, product.name, '', eager, {
    preview: record?.preview, sizes: '(max-width: 700px) 46vw, (max-width: 1000px) 23vw, (max-width: 1320px) 18vw, 235px'
  })));
  const quickView = button('Quick view', () => onQuickView(product, images, quickView), 'quick-view');
  quickView.setAttribute('aria-label', `Quick view ${product.name}`);
  media.append(quickView);
  card.append(media, el('div', { class: 'product-info' }, el('p', { class: 'product-brand', text: product.brand?.name || '' }), el('h3', {}, el('a', { href, text: product.name })), el('p', { class: 'product-price', text: money(product.price, product.currency) }), cartLink()));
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
    const initial = { label: 'Product photo', image: record?.image || safeImage(data.image), kind: record?.kind, page: record?.page };
    const views = record?.gallery?.length ? [...record.gallery] : [initial];
    if (record?.logoPlacement) views.push({ ...initial, label: 'Logo placement', placement: record.logoPlacement });
    const picture = imageNode(views[0].image, data.name, 'preview-image', true);
    const motion = matchMedia('(prefers-reduced-motion: no-preference)');
    picture.addEventListener('load', () => {
      if (motion.matches && dialog.open) {
        picture.animate([{ opacity: .65 }, { opacity: 1 }], { duration: 170, easing: 'ease-out' });
      }
    });
    const zone = el('span', { class: 'imprint-zone', hidden: true, 'aria-hidden': 'true' });
    const note = el('p', { class: 'placement-note', hidden: true });
    const media = el('div', { class: 'preview-media' }, el('div', { class: 'photo-stage' }, picture, zone));
    const reference = el('p', { class: 'small item-reference' });
    const choices = el('div', { class: 'photo-choices', role: 'group', 'aria-label': 'Product photos' });
    function showView(view, index) {
      const url = safeImage(view.image);
      if (picture.src !== url) picture.src = url;
      picture.alt = data.name + (views.length > 1 ? ' — ' + view.label : '');
      const guide = view.placement;
      zone.hidden = note.hidden = !guide;
      if (guide) {
        const [x, y, width, height, angle = 0] = guide.area;
        zone.textContent = width >= 20 && height >= 8 ? 'Your logo' : '';
        zone.style.left = x + '%'; zone.style.top = y + '%';
        zone.style.width = width + '%'; zone.style.height = height + '%';
        zone.style.transform = 'translate(-50%, -50%) rotate(' + angle + 'deg)';
        note.textContent = 'Suggested logo position · ' + guide.surface;
      }
      const provenance = {
        'catalogue-reconstruction': 'Reconstructed from the supplier catalogue',
        'photographic-illustration': 'Illustrative product image',
        'catalogue-reference': 'Supplier catalogue photograph'
      }[view.kind] || '';
      const page = view.page || record?.page;
      reference.textContent = [data.sku, provenance, page ? 'PDF p. ' + page : ''].filter(Boolean).join(' · ');
      [...choices.children].forEach((choice, i) => choice.setAttribute('aria-pressed', String(i === index)));
    }
    if (views.length > 1) {
      views.forEach((view, index) => choices.append(button(view.label, () => showView(view, index), 'photo-choice')));
      media.append(choices, note);
    }
    showView(views[0], 0);
    info.append(list, cartLink(), reference);
    if (record?.sourceNote) info.append(el('p', { class: 'small source-note', text: record.sourceNote }));
    body.replaceChildren(media, info);
  } catch (error) { if (dialog.isConnected) body.replaceChildren(el('p', { role: 'alert', text: error.message }), button('Try again', () => { dialog.close(); showProductPreview(product, images, opener); })); }
}
