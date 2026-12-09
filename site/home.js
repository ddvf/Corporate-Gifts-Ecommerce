import { $, api, categoryURL, el, imageManifest, money, route, productPage, preview } from './js/common.js';

const slides = [
  ['choose-gifts', 'A selection of corporate gifts'],
  ['sustainable-gifting', 'A reusable canvas gift bag'],
  ['logo-placement', 'Two pens with space for branding'],
  ['conference-merchandise', 'Business gifts at a team meeting']
];
const track = $('#track');
for (const [photo, alt] of slides) {
  track.append(el('img', { src: `assets/catalogue/${photo}.webp`, alt, loading: 'lazy', decoding: 'async', width: 800, height: 600 }));
}
function moveSlide(direction) {
  const current = Math.round(track.scrollLeft / track.clientWidth);
  const next = (current + direction + slides.length) % slides.length;
  track.scrollTo({ left: next * track.clientWidth });
}
$('#prev').addEventListener('click', () => moveSlide(-1));
$('#next').addEventListener('click', () => moveSlide(1));

const previews = imageManifest().then(records => new Map(Object.values(records).map(item => [item.image, item.preview])));
async function populate(id, title, subtitle, request, render) {
  const grid = $('#' + id + '-grid');
  $('#' + id + '-title').innerHTML = SectionTitle(title, subtitle);
  grid.setAttribute('aria-busy', 'true');
  try {
    const { data } = await request;
    grid.replaceChildren();
    if (data.length) await render(grid, data);
    else grid.append(el('p', { text: 'No items to display yet.' }));
  } catch {
    grid.replaceChildren(el('p', { role: 'status', text: title + ' are temporarily unavailable.' }));
  } finally {
    grid.setAttribute('aria-busy', 'false');
  }
}

async function renderCards(grid, cards) {
  const photos = await previews;
  grid.innerHTML = cards.map(card => Card({ ...card, preview: photos.get(card.image) })).join('');
}

populate('cat', 'Top categories', 'Explore gifts by category.', api('categories.php'), (grid, categories) =>
  renderCards(grid, categories.slice(0, 8).map(c => ({ title: c.name, image: c.image, href: categoryURL(c.slug) }))));

populate('new', 'New arrivals', 'Just added to the shop.', api('products.php', { new: 1, per_page: 4 }), (grid, products) =>
  renderCards(grid, products.map(p => ({ title: p.name, image: p.image, subtitle: money(p.price, p.currency),
    href: route(productPage, { slug: p.slug }) }))));

populate('brand', 'Top brands', 'Brands we work with.', api('brands.php'), (grid, brands) => {
  for (const brand of brands) {
    const link = el('a', { class: 'brand', href: route('all-products.html', { brand: brand.slug }) });
    if (brand.logo) {
      const image = el('img', { src: brand.logo, alt: brand.name, loading: 'lazy' });
      image.addEventListener('error', () => { link.textContent = brand.name; }, { once: true });
      link.append(image);
    } else {
      link.textContent = brand.name;
    }
    grid.append(link);
  }
});

if (preview) preview.disableForm($('#sub-form'), 'Newsletter signup');
else $('#sub-form').addEventListener('submit', async event => {
  event.preventDefault();
  const form = event.currentTarget;
  const submit = form.querySelector('button');
  if (submit.disabled) return;
  submit.disabled = true;
  const status = $('#sub-msg');
  try {
    const reply = await fetch('../api/newsletter.php', { method: 'POST', headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: $('#sub-email').value.trim() }) });
    if ([404, 410].includes(reply.status)) { status.textContent = 'Newsletter signup is coming soon.'; return; }
    const result = await reply.json();
    if (!reply.ok || !result.success) throw new Error();
    status.textContent = 'Thanks, you are subscribed.';
    form.reset();
  } catch {
    status.textContent = 'Signup is temporarily unavailable. Please try again later.';
  } finally { submit.disabled = false; }
});
