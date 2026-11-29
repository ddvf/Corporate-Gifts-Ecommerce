/* home.js - fills the home page sections. */
document.addEventListener('DOMContentLoaded', async () => {
  const $ = id => document.getElementById(id);

  // Carousel images (replace with your own files in assets/img)
  const slides = ['car1', 'car2', 'car3', 'car4'];
  $('track').innerHTML = slides.map(s =>
    `<img src="https://picsum.photos/seed/${s}/800/600" alt="Branded gift example">`).join('');
  const step = () => $('track').clientWidth;
  $('prev').onclick = () => $('track').scrollBy({ left: -step() });
  $('next').onclick = () => $('track').scrollBy({ left: step() });

  // Top categories
  $('cat-title').innerHTML = SectionTitle('Top categories', 'Our most popular gift collections.');
  const cats = await getData('categories', '../api/categories.php');
  $('cat-grid').innerHTML = cats.map(c =>
    Card({ image: c.image, title: c.name, href: `shop.html?cat=${encodeURIComponent(c.slug)}` })).join('');

  // New arrivals
  $('new-title').innerHTML = SectionTitle('New arrivals', 'Just added to the shop.');
  const prods = await getData('products', '../api/products.php?new=1');
  $('new-grid').innerHTML = prods.map(p =>
    Card({ image: p.image, title: p.name, subtitle: `BHD ${Number(p.price).toFixed(2)}`,
           href: `product.html?id=${encodeURIComponent(p.id)}` })).join('');

  // Top brands
  $('brand-title').innerHTML = SectionTitle('Top brands', 'Brands we work with.');
  const brands = await getData('brands', '../api/brands.php');
  $('brand-grid').innerHTML = brands.map(b => `<div class="brand">${
    b.logo ? `<img src="${esc(b.logo)}" alt="${esc(b.name)}" loading="lazy">` : esc(b.name)}</div>`).join('');

  // Newsletter form (front end only for now)
  $('sub-form').addEventListener('submit', e => {
    e.preventDefault();
    $('sub-msg').textContent = 'Thanks, you are subscribed.';
    e.target.reset();
  });
});
