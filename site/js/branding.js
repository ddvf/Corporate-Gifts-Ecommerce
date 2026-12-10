import { api, money } from './common.js';
import { orderArtwork } from './order-artwork.js';

orderArtwork();
for (const card of document.querySelectorAll('.mockup-area')) {
  const slug = new URL(card.href).searchParams.get('slug');
  api('product.php', new URLSearchParams({slug})).then(({data}) => {
    card.querySelector('.mockup-price').textContent = data.price == null
      ? 'Currently unavailable' : money(data.price, data.currency) + ' each';
  }).catch(() => { /* The product link is still usable if price loading fails. */ });
}

