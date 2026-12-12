import { api, button, el, pagination, productPage, route, safeImage, statusBox } from '../common.js';
import { ProductCard } from '../product-card.js';
import { categories } from './categories.js';
import { createReveal } from './reveal.js';

const byId = (id) => document.getElementById(id);
const search = byId('find'),
  kind = byId('kind'),
  sort = byId('sort');
const collection = byId('collection'),
  grid = byId('grid');
const perPage = 12;
const featured = [
  'GS-06',
  'TM-005',
  'MB-05-C',
  'SB-03',
  'JU-WCP-2-BK',
  '207',
  'GS-047',
  '140',
  'TM-042',
  'SB-02',
  'MB-05',
  'GS-048',
].map((code) => 'QF-' + code);

function groupProducts(products) {
  const groups = new Map();
  for (const { category } of products) {
    if (!groups.has(category.slug)) groups.set(category.slug, { name: category.name, count: 0 });
    groups.get(category.slug).count++;
  }
  const result = [];
  const [, all, icon] = categories.at(-1);
  for (const [slug, label, path] of categories) {
    if (!groups.has(slug)) continue;
    result.push([slug, label, path, groups.get(slug).count]);
    groups.delete(slug);
  }
  // Newly published categories stay reachable even before a custom icon is chosen.
  for (const [slug, { name, count }] of groups) result.push([slug, name, icon, count]);
  result.push(['', all, icon, products.length]);
  return result;
}

function browse(products) {
  const groups = groupProducts(products);
  const names = new Map(groups.map(([slug, label]) => [slug, label]));
  for (const [slug, label] of groups) if (slug) kind.add(new Option(label, slug));
  const spotlight = products.find((p) => p.sku === 'QF-GS-06');
  byId('viewGift').hidden = !spotlight;
  if (spotlight) byId('viewGift').href = route(productPage, { slug: spotlight.slug });
  const fallback = byId('fallback');
  byId('signature-status').hidden = true;
  byId('signature-content').hidden = false;
  let page = 1;
  const reveal = createReveal(groups, choose);
  // The catalogue and checkout stay usable even if WebGL or the 3D module is unavailable.
  async function showBox() {
    try {
      const { presentation } = await import('./box.js');
      await presentation(reveal);
    } catch (error) {
      fallback.src = safeImage((spotlight || products[0]).image);
      fallback.alt = (spotlight || products[0]).name;
      fallback.hidden = false;
      console.warn('Showing the product photograph instead of 3D.', error);
      byId('viewer').hidden = true;
      byId('dragHint').hidden = true;
    }
  }
  showBox();
  function choose(slug) {
    kind.value = slug;
    search.value = '';
    sort.value = 'pick';
    page = 1;
    display('pushState', true);
  }
  function display(historyMethod, move = false) {
    const query = search.value.trim().toLowerCase();
    const rows = products.filter(
      (p) =>
        (!kind.value || kind.value === p.category.slug) &&
        (!query ||
          [p.sku, p.name, p.category.name, names.get(p.category.slug)].some((text) =>
            text.toLowerCase().includes(query)
          ))
    );
    function rank(p) {
      const index = featured.indexOf(p.sku);
      return index < 0 ? featured.length : index;
    }
    rows.sort((a, b) => {
      if (sort.value === 'up' || sort.value === 'down') {
        if ((a.price == null) !== (b.price == null)) return a.price == null ? 1 : -1;
        const order = (Number(a.price) - Number(b.price)) * (sort.value === 'up' ? 1 : -1);
        if (order) return order;
      }
      if (sort.value === 'pick' && rank(a) !== rank(b)) return rank(a) - rank(b);
      return a.catalogue_page - b.catalogue_page || a.sku.localeCompare(b.sku);
    });
    const pages = Math.ceil(rows.length / perPage);
    page = Math.max(1, Math.min(page, pages));
    reveal.select(kind.value);
    byId('selection').textContent = kind.value ? names.get(kind.value) : 'All Signature gifts';
    byId('count').textContent = rows.length + (rows.length === 1 ? ' gift' : ' gifts');
    const items = rows.slice((page - 1) * perPage, page * perPage);
    grid.replaceChildren(...items.map((product) => ProductCard(product, { detailPage: productPage })));
    if (!items.length)
      grid.append(
        statusBox(
          'No gifts found',
          'Try a different search or category.',
          button('Clear filters', () => choose(''))
        )
      );
    byId('pager').replaceChildren(
      pagination({ page, total_pages: pages }, (next) => {
        page = next;
        display('pushState', true);
      })
    );
    if (historyMethod) {
      const url = new URL(location.href);
      url.hash = 'collection';
      url.search = '';
      if (kind.value) url.searchParams.set('category', kind.value);
      if (query) url.searchParams.set('search', search.value.trim());
      if (sort.value !== 'pick') url.searchParams.set('sort', sort.value);
      if (page > 1) url.searchParams.set('page', page);
      history[historyMethod](null, '', url);
    }
    if (move) {
      collection.scrollIntoView({ block: 'start' });
      byId('selection').focus({ preventScroll: true });
    }
  }
  function restore() {
    const params = new URLSearchParams(location.search);
    const slug = params.get('category');
    kind.value = names.has(slug) ? slug : '';
    search.value = params.get('search') || '';
    sort.value = params.get('sort') || 'pick';
    if (!sort.value) sort.value = 'pick';
    page = parseInt(params.get('page'), 10) || 1;
    display();
  }
  restore();
  if (location.hash === '#collection' || location.search) {
    collection.scrollIntoView({ block: 'start', behavior: 'instant' });
  }
  for (const control of [kind, sort, search])
    control.addEventListener('input', () => {
      page = 1;
      display(control === search ? 'replaceState' : 'pushState');
    });
  window.addEventListener('popstate', restore);
}

async function start() {
  const status = byId('signature-status');
  try {
    const { data } = await api('signatures.php');
    if (!data.length) throw new Error('No catalogue gifts are currently available.');
    browse(data);
  } catch (error) {
    status.hidden = false;
    status.replaceChildren(
      statusBox(
        'Could not load AlQoud Signatures',
        error.message,
        button('Try again', () => location.reload())
      ),
      el('a', { href: 'assets/alqoud-gifts-catalogue.pdf', text: 'Open the catalogue PDF' })
    );
  }
}
start();
