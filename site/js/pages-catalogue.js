// Copied into the Pages artifact only. The PHP storefront never loads this file.
(() => {
  if (location.hostname !== 'ddvf.github.io') return;

  const base = new URL('../data/', document.currentScript.src);
  const demoModule = new URL('pages-demo.js', document.currentScript.src);
  async function request(url, options) {
    const { respond } = await import(demoModule.href);
    return respond(url, options, file);
  }
  const cache = new Map();
  function file(path) {
    if (!cache.has(path)) {
      const pending = fetch(new URL(path, base)).then(async response => {
        if (!response.ok) throw Object.assign(new Error('Catalogue item unavailable.'), { status: response.status });
        return response.json();
      }).catch(error => {
        cache.delete(path);
        throw error;
      });
      cache.set(path, pending);
    }
    return cache.get(path);
  }

  function missing(message, meta) {
    throw Object.assign(new Error(message), { status: 404, meta });
  }

  function paginate(rows, params, defaultSize, filters) {
    const page = Number(params.get('page') || 1);
    const size = Number(params.get('per_page') || defaultSize);
    if (!Number.isInteger(page) || page < 1 || !Number.isInteger(size) || size < 1) {
      throw Object.assign(new Error('Invalid page.'), { status: 400 });
    }
    const meta = { page, per_page: size, total: rows.length, total_pages: Math.ceil(rows.length / size) };
    if (filters) meta.filters = filters;
    if (meta.total_pages && page > meta.total_pages) missing('Page not found.', meta);
    return { data: rows.slice((page - 1) * size, page * size), meta };
  }

  const fold = value => value.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase();
  async function products(params) {
    const home = await file('home.json');
    if (params.size === 2 && params.get('new') === '1' && params.get('per_page') === '4') {
      return { data: home.arrivals, meta: home.arrivals_meta };
    }
    const category = params.get('category');
    const selected = home.categories.find(item => item.slug === category || String(item.id) === category);
    if (category && !selected) missing('Category not found.');
    const query = (params.get('search') || '').trim();
    const term = fold(query);
    const sort = params.get('sort') || 'newest';
    const newOnly = params.get('new') === '1';
    const rows = (await file('products.json')).filter(item =>
      (!selected || item.category.slug === selected.slug) &&
      (!newOnly || item.is_new) &&
      (!term || [item.name, item.short_description, item.sku, item.category.name]
        .some(value => fold(value).includes(term)))
    );
    // The export already has the PHP API's newest-first ordering.
    if (sort === 'name_asc' || sort === 'name_desc') {
      const direction = sort === 'name_asc' ? 1 : -1;
      // Match the PHP catalogue's binary ordering, including punctuation in model numbers.
      rows.sort((a, b) => {
        const x = a.name.toLowerCase(), y = b.name.toLowerCase();
        return direction * (x === y ? a.id - b.id : x < y ? -1 : 1);
      });
    }
    return paginate(rows, params, 12, { category, brand: [], search: query || null, sort, new: newOnly });
  }

  async function detail(folder, params) {
    const slug = params.get('slug') || '';
    if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(slug)) missing('Item not found.');
    return { data: await file(folder + '/' + slug + '.json') };
  }

  async function read(endpoint, params, signal) {
    signal?.throwIfAborted();
    let result;
    switch (endpoint) {
      case 'products.php': result = await products(params); break;
      case 'signatures.php': result = { data: await file('signatures.json') }; break;
      case 'product.php': result = await detail('products', params); break;
      case 'catalogue-directory.php': result = { data: await file('directory.json') }; break;
      case 'categories.php': result = { data: (await file('home.json')).categories }; break;
      case 'blog.php': result = paginate(await file('articles.json'), params, 6); break;
      case 'blog-post.php': result = await detail('articles', params); break;
      case 'cart.php': {
        const response = await request('../api/cart.php');
        const payload = await response.json();
        if (!response.ok) throw new Error(payload.message);
        return payload;
      }
      default: throw new Error('Unknown catalogue request.');
    }
    signal?.throwIfAborted();
    return { success: true, message: 'OK', ...result };
  }

  window.AlqoudPages = Object.freeze({
    read, request,
    homeImages: async () => (await file('home.json')).images
  });
})();
