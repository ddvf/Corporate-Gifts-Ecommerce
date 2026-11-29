import { $, $$, el, api, imageManifest, imageNode, categoryURL, statusBox, button, pagination, skeletons } from './common.js';
import { ProductCard, showProductPreview } from './product-card.js';

const isCategoryPage = document.body.dataset.page === 'category';
const grid = $('#product-grid');
let categories = [], brands = [], images = {}, request, filterReturnFocus;
const shortNames = ['Eco-friendly', 'Technology', 'Drinkware', 'Office & writing', 'Apparel', 'Exhibition', 'Gift sets', 'Awards', 'Travel & bags', 'Accessories', 'Giveaways', 'Seasonal gifts', 'Safety & tools', 'Custom gifts', 'Active lifestyle', 'Bottled water'];
const categoryImages = ['recycled-cotton-tote', 'wireless-charging-pad', 'matte-steel-bottle', 'hardcover-journal', 'classic-polo-shirt', 'round-button-badge', 'executive-stationery-set', 'walnut-plaque', 'cabin-duffel', 'leather-card-holder', 'round-stress-ball', 'year-end-celebration-box', 'reflective-safety-vest', 'photo-frame-with-plate', 'gym-drawstring-bag', 'still-water-labelled-case'];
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
  history[replace ? 'replaceState' : 'pushState']({}, '', `${location.pathname}${params.size ? '?' + params : ''}${scroll ? '#catalogue' : location.hash}`);
  renderResults();
  if (scroll) $('#catalogue').scrollIntoView({ behavior: 'smooth' });
}
function allFilters() { setState({ category: '', brand: [], search: '', sort: 'newest', page: 1, new: false }); }
function selectedCategory(state) { return categories.find(c => c.slug === state.category || String(c.id) === state.category); }
function updateControls(state) {
  $('#product-search').value = state.search;
  $('#sort').value = state.sort;
  $('#new-only').checked = state.new;
  $$('[name="category"]').forEach(input => { input.checked = input.value === state.category || (selectedCategory(state)?.slug === input.value); });
  $$('[name="brand"]').forEach(input => { input.checked = state.brand.includes(input.value); });
  const category = selectedCategory(state);
  const title = state.category ? category?.name || 'Collection not found' : 'All products';
  $('#catalogue-heading').textContent = title;
  document.title = `${title} | Alqoud Gifts`;
  $('#breadcrumb-current').textContent = title;
  if (isCategoryPage) {
    $('#hero-title').textContent = category?.name || (state.category ? 'Find your next great gift.' : 'All products');
    $('#hero-description').textContent = category?.description || 'Explore thoughtful gifts and branded essentials for every business occasion.';
  }
  const chips = [];
  const chip = (text, remove) => { const b = button(`${text} ×`, remove, 'filter-chip'); b.setAttribute('aria-label', `Remove ${text} filter`); chips.push(b); };
  if (state.category) chip(category?.name || state.category, () => setState({ category: '', page: 1 }));
  state.brand.forEach(slug => chip(brands.find(b => b.slug === slug)?.name || slug, () => setState({ brand: state.brand.filter(b => b !== slug), page: 1 })));
  if (state.search) chip(`“${state.search}”`, () => setState({ search: '', page: 1 }));
  if (state.new) chip('New arrivals', () => setState({ new: false, page: 1 }));
  $('#active-filters').replaceChildren(...chips);
  $('#clear-filters').hidden = chips.length === 0;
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
  const collectionGrid = $('#collection-grid');
  collectionGrid.replaceChildren(...categories.map(category => {
    const seedIndex = Number(category.id) - 1;
    const entry = images[categoryImages[seedIndex]];
    return el('a', { class: 'collection-card', href: categoryURL(category.slug), title: category.name }, imageNode(entry?.image || category.image, '', '', seedIndex < 6), el('span', { text: shortNames[seedIndex] || category.name }), el('small', { text: `${category.product_count} gifts` }));
  }));
}
async function renderResults() {
  request?.abort(); request = new AbortController();
  const controller = request;
  const state = readState(); updateControls(state);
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
      grid.replaceChildren(...data.map(p => ProductCard(p, { images, detailPage: 'product-link.php' })));
      const first = (meta.page - 1) * meta.per_page + 1;
      $('#result-count').textContent = `Showing ${first}–${first + data.length - 1} of ${meta.total} gifts`;
    } else {
      grid.replaceChildren(statusBox('No gifts found this time.', 'Try a different search or remove a filter to discover more.', button('Clear filters', allFilters)));
      $('#result-count').textContent = '0 gifts found';
    }
    $('#pagination').replaceChildren(pagination(meta, page => setState({ page }, { scroll: true })));
  } catch (error) {
    if (controller.signal.aborted) return;
    const isPageError = error.status === 404 && error.meta?.total_pages > 0;
    $('#result-count').textContent = 'Products unavailable';
    grid.replaceChildren(statusBox(isPageError ? 'This page doesn’t exist.' : error.status === 404 ? 'Collection not found.' : 'We couldn’t load the gifts.', isPageError ? 'Return to the first page of these results.' : error.message, button(isPageError ? 'Go to first page' : 'Try again', () => isPageError ? setState({ page: 1 }, { replace: true }) : renderResults())));
  } finally { if (!controller.signal.aborted) grid.setAttribute('aria-busy', 'false'); }
}
$('#search-form').addEventListener('submit', e => { e.preventDefault(); setState({ search: $('#product-search').value.trim(), page: 1 }); });
$('#sort').addEventListener('change', e => setState({ sort: e.target.value, page: 1 }));
$('#new-only').addEventListener('change', e => setState({ new: e.target.checked, page: 1 }));
$('#clear-filters').addEventListener('click', allFilters);
$('#category-search').addEventListener('input', e => {
  const value = e.target.value.trim().toLowerCase();
  $$('.filter-option', $('#category-options')).forEach(label => { label.hidden = !label.textContent.toLowerCase().includes(value); });
  $('#category-no-match').hidden = $$('.filter-option', $('#category-options')).some(label => !label.hidden);
});
$('#collection-search').addEventListener('input', e => {
  const term = e.target.value.trim().toLowerCase();
  $$('.collection-card').forEach((card, i) => { card.hidden = !`${categories[i]?.name} ${categories[i]?.description}`.toLowerCase().includes(term); });
  $('#collection-empty').hidden = $$('.collection-card').some(card => !card.hidden);
  $('#collections').classList.toggle('is-searching', !!term);
});
$('#all-collections').addEventListener('click', event => {
  const opened = $('#collections').classList.toggle('expanded');
  event.currentTarget.setAttribute('aria-expanded', String(opened));
  event.currentTarget.textContent = opened ? 'Show fewer collections' : 'See all collections';
  $('.collection-search').hidden = !opened;
  if (!opened) { $('#collection-search').value = ''; $('#collection-search').dispatchEvent(new Event('input')); }
});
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
window.addEventListener('popstate', renderResults);
async function initialise() {
  try {
    const [cats, brandData, assets] = await Promise.all([api('categories.php'), api('brands.php'), imageManifest()]);
    categories = cats.data; brands = brandData.data; images = assets;
    buildFilters();
    if (isCategoryPage && !new URLSearchParams(location.search).get('slug')) $('#hero-description').textContent = 'Choose a collection below to find the right gifts.';
    await renderResults();
    const previewSlug = new URLSearchParams(location.search).get('preview');
    if (previewSlug) {
      const url = new URL(location.href);
      url.searchParams.delete('preview');
      history.replaceState({}, '', url);
      showProductPreview({ slug: previewSlug, name: 'Product' }, images, $('#product-search'));
    }
  } catch (error) {
    $('#result-count').textContent = 'Catalogue unavailable';
    grid.setAttribute('aria-busy', 'false');
    grid.replaceChildren(statusBox('The catalogue is taking a moment.', error.message, button('Try again', initialise)));
    $('#collection-grid').replaceChildren(el('p', { class: 'muted', text: 'Collections will appear when the catalogue is available.' }));
  }
}
initialise();
