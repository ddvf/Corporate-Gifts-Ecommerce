// Run after python tools/export_pages.py. Use --hosted to check the deployed GitHub Pages site.
const assert = require('node:assert/strict');
const fs = require('node:fs/promises');
const path = require('node:path');
const { chromium } = require('playwright');

const origin = 'https://ddvf.github.io';
const prefix = '/Corporate-Gifts-Ecommerce/';
const site = origin + prefix + 'site/';
const api = (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080') + '/api/';
const root = path.resolve(__dirname, '..');
const artifact = root + '-pages-preview';
const hosted = process.argv.includes('--hosted');
const mime = { '.js': 'text/javascript', '.css': 'text/css', '.html': 'text/html', '.json': 'application/json',
  '.svg': 'image/svg+xml', '.webp': 'image/webp', '.woff2': 'font/woff2' };

async function serveArtifact(route) {
  const url = new URL(route.request().url());
  assert(url.pathname.startsWith(prefix), 'Broken project-relative URL: ' + url.pathname);
  const name = path.resolve(artifact, decodeURIComponent(url.pathname.slice(prefix.length)) || 'index.html');
  assert(name.startsWith(artifact + path.sep));
  try {
    await route.fulfill({ body: await fs.readFile(name), contentType: mime[path.extname(name)] || 'application/octet-stream' });
  } catch (err) {
    if (err.code !== 'ENOENT') throw err;
    await route.fulfill({ status: 404, body: '' });
  }
}

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE });
  try {
    const page = await browser.newPage({ reducedMotion: 'reduce' });
    page.setDefaultTimeout(10000);
    if (!hosted) await page.route(origin + '/**', serveArtifact);
    const requests = [];
    const errors = [];
    page.on('pageerror', err => errors.push(err.message));
    page.on('request', req => requests.push(req));
    page.on('response', res => { if (res.status() >= 400) errors.push(res.status() + ' ' + res.url()); });
    await page.goto(origin + prefix);
    await page.locator('#new-grid a').first().waitFor();
    await page.locator('#brand-grid a').first().waitFor();
    const payloads = requests.map(req => new URL(req.url()).pathname).filter(p => p.endsWith('.json'));
    assert.deepEqual([...new Set(payloads)], [prefix + 'site/data/home.json']);
    await page.locator('#cat-grid a').first().click();
    const card = page.locator('.product-card').first();
    await card.locator('.quick-view').click();
    await page.locator('.product-dialog .preview-info h2').waitFor();
    await page.getByRole('button', { name: 'Close product preview' }).click();
    const name = await card.locator('h3 a').textContent();
    const productURL = await card.locator('h3 a').getAttribute('href');
    await card.locator('h3 a').click();
    await page.waitForFunction(n => document.querySelector('#product-title')?.textContent === n, name);
    await page.goto(new URL(productURL, site).href);
    await page.getByRole('tab', { name: 'Specifications' }).click();
    await page.getByRole('tab', { name: 'Reviews' }).click();
    assert.match(await page.locator('#panel-reviews').innerText(), /live store/i);
    await page.locator('#related-grid a').first().waitFor();
    assert(await page.locator('#cart-form [type=submit]').isDisabled());

    await page.goto(site + 'all-products.html');
    await page.locator('.directory-card').first().waitFor();
    const home = await (await page.request.get(api + 'categories.php')).json();
    assert.equal(await page.locator('.directory-card').count(), home.data.length);
    const brands = (await (await page.request.get(api + 'brands.php')).json()).data;
    const queries = ['', 'page=2', 'sort=price_asc', 'sort=price_desc', 'search=bamboo', 'search=%25',
      'new=1', 'brand=' + brands.slice(0, 2).map(b => b.slug).join(','),
      ...home.data.map(c => 'category=' + c.slug), ...brands.map(b => 'brand=' + b.slug)];
    for (const query of queries) {
      const local = await (await page.request.get(api + 'products.php?' + query)).json();
      const preview = await page.evaluate(async q => (await import('./js/common.js')).api('products.php', new URLSearchParams(q)), query);
      assert.equal(preview.meta.total, local.meta.total, query);
      assert.deepEqual(preview.data.map(p => p.slug), local.data.map(p => p.slug), query);
    }
    const search = page.getByRole('combobox', { name: 'Search products', exact: true });
    await search.fill('bamboo');
    await page.locator('.sh-suggest a').first().waitFor();
    await search.press('Enter');
    await card.waitFor();
    assert.equal(await page.locator('#product-search').inputValue(), 'bamboo');
    await page.goto(site + 'all-products.html?page=2#catalogue');
    await page.waitForFunction(() => document.querySelector('#result-count')?.textContent.includes('Showing'));
    await page.locator('#sort').selectOption('price_desc');
    await page.waitForFunction(() => new URL(location.href).searchParams.get('sort') === 'price_desc');
    await page.goto(site + 'blog.html');
    await page.locator('.story-card h3 a').first().click();
    await page.locator('.article-body p').first().waitFor();
    for (const slug of ['cart', 'checkout', 'account', 'dealer-portal']) {
      await page.goto(site + slug + '.html');
      assert.match(await page.locator('main').innerText(), /available on the live store/i);
    }
    for (const [slug, selector] of [['login', '#sign-in'], ['contactus', '#contact'], ['custom-branding', 'main form']]) {
      await page.goto(site + slug + '.html');
      await page.waitForFunction(s => document.querySelector(s)?.textContent.includes('Live store only'), selector);
      assert(await page.locator(selector + ' [type=submit]').isDisabled());
    }
    await page.setViewportSize({ width: 360, height: 780 });
    await page.goto(site + 'all-products.html');
    await page.locator('.directory-card').first().waitFor();
    assert(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth));
    assert.deepEqual(requests.filter(req => /\.php\b/.test(req.url()) || req.method() !== 'GET').map(r => r.url()), []);
    assert.deepEqual(errors, []);
    requests.length = 0;
    const localSite = new URL('../site/', api).href;
    await page.goto(localSite + 'index.html');
    await page.locator('#new-grid a').first().click();
    await page.locator('#product-page:visible').waitFor();
    assert(requests.some(req => req.url().includes('/api/product.php')));
    assert(!requests.some(req => /\/site\/data\/|pages-catalogue\.js/.test(req.url())));
    assert.equal(await page.evaluate(() => typeof window.AlqoudPages), 'undefined');
    assert.deepEqual(errors, []);
    console.log((hosted ? 'Hosted' : 'Local artifact') + ' browse flow passed, including ' + queries.length + ' PHP comparisons and PHP-only routing.');
  } finally { await browser.close(); }
}
run().catch(err => { console.error(err); process.exitCode = 1; });
