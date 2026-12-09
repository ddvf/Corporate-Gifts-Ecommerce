import { $, $$, el, api, imageManifest, imageNode, categoryURL, productPage, route, statusBox, button, pagination, skeletons } from './common.js';
import { ProductCard, showProductPreview } from './product-card.js';

const isCategoryPage = document.body.dataset.page === 'category';
const grid = $('#product-grid');
let categories = [], brands = [], images = {}, request, filterReturnFocus;
const categoryLabels = {
  'eco-friendly-and-sustainable-gifts': 'Eco-friendly gifts', 'drinkware-and-tableware': 'Drinkware & tableware',
  'office-essentials-and-writing-instruments': 'Office & writing', 'apparel-and-headwear': 'Apparel & headwear',
  'exhibition-and-conference': 'Exhibition & conference', 'combination-gift-sets': 'Gift sets',
  'travel-gear-and-bags': 'Travel & bags', 'thematic-and-seasonal-gifts': 'Seasonal gifts',
  'safety-gear-and-utility-tools': 'Safety & tools', 'active-lifestyle-and-sports-gear': 'Active lifestyle'
};
let directoryMembers, directoryLoading = false, picked = '', expandedChips = false;
const compactDirectory = matchMedia('(max-width: 700px)');
compactDirectory.addEventListener('change', () => { if (directoryMembers && !resultsMode()) renderDirectory(); });
function resultsMode() {
  return isCategoryPage || location.hash === '#catalogue' || new URLSearchParams(location.search).size > 0;
}
let displayedURL;
function updateView() {
  displayedURL = location.href;
  const listing = resultsMode();
  if ($('#directory')) $('#directory').hidden = listing;
  $('#catalogue').hidden = !listing;
  if (listing) {
    renderResults();
  } else {
    if (sidebar.classList.contains('is-open')) {
      closeFilters();
      $('#collection-search').focus({ preventScroll: true });
    }
    document.title = 'All products | Alqoud Gifts';
    if (directoryMembers) renderDirectory();
    else if (!directoryLoading) loadDirectory();
  }
}
function readState() {
  const params = new URLSearchParams(location.search);
  const page = Number(params.get('page') || 1);
  return { category: (isCategoryPage ? params.get('slug') : params.get('category')) || '',
    brand: [...new Set([...(params.get('brand') || '').split(','), ...params.getAll('brand[]')].filter(Boolean))],
    search: (params.get('search') || '').slice(0, 100), sort: ['price_asc', 'price_desc', 'newest'].includes(params.get('sort')) ? params.get('sort') : 'newest',
    page: Number.isInteger(page) && page > 0 && page <= 10000 ? page : 1, new: params.get('new') === '1' };
}
function setState(changes, { replace = false, scroll = false } = {}) {
  const state = { ...readState(), ...changes };
  const params = new URLSearchParams();
  if (state.category) params.set(isCategoryPage ? 'slug' : 'category', state.category);
  if (state.brand.length) params.set('brand', state.brand.join(','));
  if (state.search) params.set('search', state.search);
  if (state.sort !== 'newest') params.set('sort', state.sort);
  if (state.new) params.set('new', '1');
  if (state.page > 1) params.set('page', state.page);
  const query = params.size ? '?' + params : '';
  if (isCategoryPage && !state.category) {
    const fullListing = 'all-products.html' + query + '#catalogue';
    if (replace) location.replace(fullListing);
    else location.assign(fullListing);
    return;
  }
  history[replace ? 'replaceState' : 'pushState']({}, '', `${location.pathname}${query}${scroll || !isCategoryPage ? '#catalogue' : location.hash}`);
  updateView();
  if (scroll) $('#catalogue').scrollIntoView();
}
function clearFilters() {
  const category = isCategoryPage ? selectedCategory(readState())?.slug : '';
  setState({ category: category || '', brand: [], search: '', sort: 'newest', page: 1, new: false });
}
function selectedCategory(state) { return categories.find(c => c.slug === state.category || String(c.id) === state.category); }
function updateControls(state) {
  $('#product-search').value = state.search;
  $('#sort').value = state.sort;
  $$('[name="category"]').forEach(input => { input.checked = input.value === state.category || (selectedCategory(state)?.slug === input.value); });
  $$('[name="brand"]').forEach(input => { input.checked = state.brand.includes(input.value); });
  const category = selectedCategory(state);
  const title = state.category ? category?.name || 'Collection not found' : 'All products';
  $('#catalogue-heading').textContent = title;
  document.title = `${title} | Alqoud Gifts`;
  $('#breadcrumb-current').textContent = title;
  const chips = [];
  const chip = (text, remove) => { const b = button(`${text} ×`, remove, 'filter-chip'); b.setAttribute('aria-label', `Remove ${text} filter`); chips.push(b); };
  if (state.category) chip(category?.name || state.category, () => setState({ category: '', page: 1 }));
  state.brand.forEach(slug => chip(brands.find(b => b.slug === slug)?.name || slug, () => setState({ brand: state.brand.filter(b => b !== slug), page: 1 })));
  if (state.search) chip(`“${state.search}”`, () => setState({ search: '', page: 1 }));
  if (state.new) chip('New arrivals', () => setState({ new: false, page: 1 }));
  $('#active-filters').replaceChildren(...chips);
  const fixedCategoryChip = isCategoryPage && category ? 1 : 0;
  $('#clear-filters').hidden = chips.length === fixedCategoryChip && state.sort === 'newest';
  $('#mobile-filter-count').textContent = chips.length ? ` (${chips.length})` : '';
}
function buildFilters() {
  const categoryList = $('#category-options');
  function option(name, value, text, count, type) {
    const input = el('input', { type, name, value });
    input.addEventListener('change', () => {
      const state = readState();
      setState({ [name]: name === 'category' ? input.value : input.checked ? [...new Set([...state.brand, input.value])] : state.brand.filter(v => v !== input.value), page: 1 });
    });
    return el('label', { class: 'filter-option' }, input, el('span', { text }), el('small', { text: String(count) }));
  }
  categoryList.replaceChildren(option('category', '', 'All products', categories.reduce((n, c) => n + c.product_count, 0), 'radio'), ...categories.map(c => option('category', c.slug, c.name, c.product_count, 'radio')));
  $('#brand-options').replaceChildren(...brands.map(b => option('brand', b.slug, b.name, b.product_count, 'checkbox')));
}

async function loadDirectory() {
  directoryLoading = true;
  const grid = $('#collection-grid');
  grid.setAttribute('aria-busy', 'true');
  try {
    const products = [];
    let page = 1, lastPage = 1;
    do {
      const batch = await api('products.php', { page, per_page: 48 });
      products.push(...batch.data);
      lastPage = batch.meta.total_pages;
    } while (++page <= lastPage);
    directoryMembers = new Map();
    for (const product of products) {
      const key = product.category?.slug;
      if (!directoryMembers.has(key)) directoryMembers.set(key, []);
      directoryMembers.get(key).push(product);
    }
    if (!resultsMode()) renderDirectory();
  } catch (error) {
    grid.replaceChildren(statusBox('Categories unavailable', error.message, button('Try again', loadDirectory)));
  } finally { directoryLoading = false; grid.setAttribute('aria-busy', 'false'); }
}

function renderDirectory() {
  if (!directoryMembers) return;
  const term = $('#collection-search').value.trim().toLocaleLowerCase();
  const pills = $('#category-jumps');
  function pill(label, slug) {
    const item = button(label, () => {
      picked = slug;
      renderDirectory();
      Array.from(pills.children).find(child => child.getAttribute('aria-pressed') === 'true')?.focus();
    }, 'category-pill');
    item.setAttribute('aria-pressed', String(picked === slug));
    return item;
  }
  const limit = compactDirectory.matches ? 3 : 6;
  const visible = expandedChips ? categories : categories.slice(0, limit);
  pills.replaceChildren(pill('All', ''), ...visible.map(c => pill(categoryLabels[c.slug] || c.name, c.slug)));
  if (categories.length > limit) {
    const more = button(expandedChips ? 'Fewer categories' : 'More categories', () => {
      expandedChips = !expandedChips;
      if (!expandedChips && !categories.slice(0, limit).some(c => c.slug === picked)) picked = '';
      renderDirectory();
      pills.lastElementChild.focus();
    }, 'category-more');
    more.setAttribute('aria-expanded', String(expandedChips)); pills.append(more);
  }
  const cards = [];
  for (const category of categories) {
    if (picked && category.slug !== picked) continue;
    const members = directoryMembers.get(category.slug) || [];
    const title = categoryLabels[category.slug] || category.name;
    const categoryMatch = (title + ' ' + category.name).toLowerCase().includes(term);
    const matches = categoryMatch ? members : members.filter(p => (p.name + ' ' + p.sku).toLowerCase().includes(term));
    if (!categoryMatch && !matches.length) continue;
    const cover = matches.find(p => images[p.slug]?.categoryCover === category.slug) || matches[0];
    const categoryHref = categoryURL(category.slug);
    const list = el('ul', { class: 'directory-products' }, ...matches.slice(0, 4).map(p =>
      el('li', {}, el('a', { href: route(productPage, { slug: p.slug }) }, p.name, el('span', { 'aria-hidden': 'true', text: '›' })))));
    const card = el('article', { class: 'directory-card card' });
    if (cover) card.append(el('a', { class: 'directory-photo', href: categoryHref, 'aria-label': title }, imageNode(images[cover.slug]?.image || cover.image, '', '', cards.length < 3, {
      preview: images[cover.slug]?.preview, sizes: '(max-width: 480px) 116px, (max-width: 800px) 140px, 224px'
    })));
    card.append(el('div', { class: 'directory-details' }, el('h3', {}, el('a', { href: categoryHref, text: title })), list,
      el('a', { class: 'view-category', href: categoryHref, 'aria-label': 'View all ' + title }, 'View all', el('span', { 'aria-hidden': 'true', text: ' →' }))));
    cards.push(card);
  }
  $('#collection-grid').replaceChildren(...cards);
  $('#collection-empty').hidden = cards.length > 0;
}
async function renderResults() {
  request?.abort(); request = new AbortController();
  const controller = request;
  const state = readState();
  if (isCategoryPage && !state.category) {
    setState({}, { replace: true });
    return;
  }
  updateControls(state);
  grid.setAttribute('aria-busy', 'true'); skeletons(grid);
  $('#pagination').replaceChildren(); $('#result-count').textContent = 'Finding your next great gift…';
  const params = { sort: state.sort, page: state.page, per_page: 12 };
  if (state.category) params.category = state.category;
  if (state.brand.length) params.brand = state.brand.join(',');
  if (state.search) params.search = state.search;
  if (state.new) params.new = '1';
  try {
    const { data, meta } = await api('products.php', params, controller.signal);
    if (controller.signal.aborted) return;
    if (data.length) {
      grid.replaceChildren(...data.map((p, i) => ProductCard(p, { images, eager: i < 2, detailPage: productPage })));
      const first = (meta.page - 1) * meta.per_page + 1;
      $('#result-count').textContent = `Showing ${first}–${first + data.length - 1} of ${meta.total} gifts`;
    } else {
      grid.replaceChildren(statusBox('No gifts found this time.', 'Try a different search or remove a filter to discover more.', button('Clear filters', clearFilters)));
      $('#result-count').textContent = '0 gifts found';
    }
    $('#pagination').replaceChildren(pagination(meta, page => setState({ page }, { scroll: true })));
  } catch (error) {
    if (controller.signal.aborted) return;
    const isPageError = error.status === 404 && error.meta?.total_pages > 0;
    $('#result-count').textContent = 'Products unavailable';
    if (isPageError) {
      grid.replaceChildren(statusBox('This page doesn’t exist.', 'Return to the first page of these results.', button('Go to first page', () => setState({ page: 1 }, { replace: true }))));
    } else if (error.status === 404) {
      grid.replaceChildren(statusBox('Filter unavailable', error.message, button('Clear filters', clearFilters)));
    } else {
      grid.replaceChildren(statusBox('We couldn’t load the gifts.', error.message, button('Try again', renderResults)));
    }
  } finally { if (!controller.signal.aborted) grid.setAttribute('aria-busy', 'false'); }
}
$('#search-form').addEventListener('submit', e => { e.preventDefault(); setState({ search: $('#product-search').value.trim(), page: 1 }); });
$('#sort').addEventListener('change', e => setState({ sort: e.target.value, page: 1 }));
$('#clear-filters').addEventListener('click', clearFilters);
$('#category-search').addEventListener('input', e => {
  const value = e.target.value.trim().toLowerCase();
  $$('.filter-option', $('#category-options')).forEach(label => { label.hidden = !label.textContent.toLowerCase().includes(value); });
  $('#category-no-match').hidden = $$('.filter-option', $('#category-options')).some(label => !label.hidden);
});
$('#collection-search')?.addEventListener('input', () => { picked = ''; renderDirectory(); });
$('#reset-directory')?.addEventListener('click', () => { $('#collection-search').value = ''; picked = ''; renderDirectory(); $('#collection-search').focus(); });
const sidebar = $('#filter-sidebar');
function closeFilters() { sidebar.classList.remove('is-open'); $('#filter-overlay').hidden = true; document.body.classList.remove('filters-open'); $('#mobile-filters').setAttribute('aria-expanded', 'false'); filterReturnFocus?.focus(); }
$('#mobile-filters').addEventListener('click', e => { filterReturnFocus = e.currentTarget; sidebar.classList.add('is-open'); $('#filter-overlay').hidden = false; document.body.classList.add('filters-open'); e.currentTarget.setAttribute('aria-expanded', 'true'); $('#close-filters').focus(); });
$('#close-filters').addEventListener('click', closeFilters);
$('#filter-overlay').addEventListener('click', closeFilters);
document.addEventListener('keydown', event => {
  if (!sidebar.classList.contains('is-open')) return;
  if (event.key === 'Escape') closeFilters();
  if (event.key === 'Tab') {
    const focusable = $$('button, input, summary, a', sidebar).filter(node => node.getClientRects().length && !node.disabled);
    const first = focusable[0], last = focusable.at(-1);
    if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
    else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
  }
});
const desktop = matchMedia('(min-width: 1001px)'); desktop.addEventListener('change', e => { if (e.matches && sidebar.classList.contains('is-open')) closeFilters(); });
// One history traversal can dispatch both events for the same URL.
function syncLocation() { if (location.href !== displayedURL) updateView(); }
window.addEventListener('popstate', syncLocation);
window.addEventListener('hashchange', syncLocation);
async function initialise() {
  try {
    const [cats, brandData, assets] = await Promise.all([api('categories.php'), api('brands.php'), imageManifest()]);
    categories = cats.data; brands = brandData.data; images = assets;
    buildFilters();
    updateView();
    const previewSlug = new URLSearchParams(location.search).get('preview');
    if (previewSlug) {
      const url = new URL(location.href);
      url.searchParams.delete('preview');
      if (!isCategoryPage) url.hash = 'catalogue';
      history.replaceState({}, '', url);
      showProductPreview({ slug: previewSlug, name: 'Product' }, images, $('#product-search'));
    }
  } catch (error) {
    if ($('#directory')) $('#directory').hidden = resultsMode();
    $('#catalogue').hidden = !resultsMode();
    $('#result-count').textContent = 'Catalogue unavailable';
    grid.setAttribute('aria-busy', 'false');
    grid.replaceChildren(statusBox('The catalogue is taking a moment.', error.message, button('Try again', initialise)));
    $('#collection-grid')?.replaceChildren(statusBox('Categories unavailable', error.message, button('Try again', initialise)));
  }
}
initialise();
