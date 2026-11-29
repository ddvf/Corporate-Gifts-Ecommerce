/* home.js - fills the home page sections. */
document.addEventListener('DOMContentLoaded', async () => {
  const $ = id => document.getElementById(id);
  const pick = (o, keys, d = '') => { for (const k of keys) if (o[k] != null && o[k] !== '') return o[k]; return d; };

  // Carousel images (replace with your own files in assets/img)
  const slides = ['car1', 'car2', 'car3', 'car4'];
  $('track').innerHTML = slides.map(s =>
    `<img src="https://picsum.photos/seed/${s}/800/600" alt="Branded gift example">`).join('');
  const step = () => $('track').clientWidth;
  $('prev').onclick = () => $('track').scrollBy({ left: -step() });
  $('next').onclick = () => $('track').scrollBy({ left: step() });

  // Top categories (first 8 only)
  $('cat-title').innerHTML = SectionTitle('Top categories', 'Our most popular gift collections.');
  const cats = (await getData('categories', '../api/categories.php')).slice(0, 8);
  $('cat-grid').innerHTML = cats.map(c => Card({
    image: c.image,
    title: pick(c, ['name', 'title']),
    subtitle: c.description || '',
    href: `shop.html?cat=${encodeURIComponent(pick(c, ['slug', 'id']))}`
  })).join('');

  // New arrivals
  $('new-title').innerHTML = SectionTitle('New arrivals', 'Just added to the shop.');
  const prods = await getData('products', '../api/products.php?new=1');
  $('new-grid').innerHTML = prods.map(p => Card({
    image: pick(p, ['image', 'image_url', 'thumbnail', 'primary_image']),
    title: pick(p, ['name', 'title']),
    subtitle: p.price != null ? `BHD ${Number(p.price).toFixed(3)}` : '',
    href: `product.html?slug=${encodeURIComponent(pick(p, ['slug', 'id']))}`
  })).join('');

  // Top brands
  $('brand-title').innerHTML = SectionTitle('Top brands', 'Brands we work with.');
  const brands = await getData('brands', '../api/brands.php');
  $('brand-grid').innerHTML = brands.map(b => {
    const logo = pick(b, ['logo_path', 'logo']);
    return `<div class="brand">${logo
      ? `<img src="${esc(imgUrl(logo))}" alt="${esc(b.name)}" loading="lazy" onerror="this.replaceWith(document.createTextNode(this.alt))">`
      : esc(b.name)}</div>`;
  }).join('');

  // Newsletter form (front end only for now)
  $('sub-form').addEventListener('submit', e => {
    e.preventDefault();
    $('sub-msg').textContent = 'Thanks, you are subscribed.';
    e.target.reset();
  });
});