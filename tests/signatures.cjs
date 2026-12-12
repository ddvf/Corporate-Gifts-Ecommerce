// Run with no flag for PHP, --pages after export, or --hosted after deployment.
const { chromium } = require('playwright');
const assert = require('node:assert/strict');
const path = require('node:path');
const pages = process.argv.includes('--pages');
const hosted = process.argv.includes('--hosted');
const origin = 'https://ddvf.github.io';
const base = '/Corporate-Gifts-Ecommerce/';
const site =
  (pages || hosted ? origin + base : (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080') + '/') + 'site/';

async function serve(route) {
  const { pathname } = new URL(route.request().url());
  assert(pathname.startsWith(base), pathname);
  const root = path.resolve(__dirname, '..') + '-pages-preview';
  const file = path.resolve(root, decodeURIComponent(pathname.slice(base.length)));
  assert(file.startsWith(root + path.sep));
  try {
    await route.fulfill({ path: file });
  } catch (error) {
    if (error.code !== 'ENOENT') throw error;
    await route.fulfill({ status: 404, body: '' });
  }
}

async function check(browser, width, height, fallback = false) {
  const touch = width < 950;
  const p = await browser.newPage({
    viewport: { width, height },
    hasTouch: touch,
    isMobile: touch,
    reducedMotion: fallback ? 'reduce' : 'no-preference',
  });
  const errors = [];
  p.on('pageerror', (e) => errors.push(e.message));
  p.on('response', (r) => {
    if (r.status() >= 400) errors.push(r.status() + ' ' + r.url());
  });
  const reads = [];
  p.on('request', (r) => reads.push(new URL(r.url()).pathname));
  p.setDefaultTimeout(12000);
  if (pages) await p.route(origin + '/**', serve);
  if (fallback)
    await p.addInitScript(() => {
      const getContext = HTMLCanvasElement.prototype.getContext;
      HTMLCanvasElement.prototype.getContext = function (type, ...args) {
        return type.includes('webgl') ? null : getContext.call(this, type, ...args);
      };
    });
  const click = (loc) => (touch ? loc.tap() : loc.click());
  await p.goto(site + 'index.html');
  await p.locator('#new-grid a').first().waitFor();
  assert(!reads.some((s) => /signatures|three\.module/.test(s)));
  const nav = p.locator(width < 768 ? 'nav[aria-label="Mobile"]' : 'nav[aria-label="Main"]');
  if (width < 768) await click(p.locator('.sh-menu-btn'));
  const links = await nav.locator('a').evaluateAll((links) => links.map((a) => a.textContent.trim()));
  assert.equal(links[links.indexOf('All Products') - 1], 'AlQoud Signatures');
  const data = p.waitForResponse((r) => /\/signatures\.(json|php)$/.test(new URL(r.url()).pathname));
  await click(nav.getByRole('link', { name: 'AlQoud Signatures' }));
  const source = await (await data).json();
  const items = source.data || source;
  assert(items.every((i) => i.sku.startsWith('QF-') && i.catalogue_page > 0));
  const categories = new Set(items.map((i) => i.category.slug));
  await p.locator('.choice.all').waitFor({ state: 'attached' });
  await p.waitForFunction(
    (isFallback) =>
      isFallback
        ? document.getElementById('viewer').hidden
        : document.getElementById('viewer').width > 300 &&
          !document.getElementById('viewer').hidden &&
          document.getElementById('fallback').hidden,
    fallback
  );
  assert(await nav.locator('a[href="signatures.html"][aria-current="page"]').count());
  const opened = () =>
    p.waitForFunction(
      () =>
        document.querySelector('.choice.all').style.opacity === '1' &&
        Math.abs(
          document.getElementById('stage').getBoundingClientRect().top -
            parseFloat(getComputedStyle(document.documentElement).scrollPaddingTop)
        ) < 2 &&
        Math.abs(
          document.getElementById('stage').getBoundingClientRect().bottom -
            document.getElementById('journey').getBoundingClientRect().bottom
        ) < 2
    );
  const gridTop = () =>
    p.waitForFunction(
      () =>
        Math.abs(
          document.getElementById('collection').getBoundingClientRect().top -
            parseFloat(getComputedStyle(document.documentElement).scrollPaddingTop)
        ) < 2
    );
  await click(p.locator('#explore'));
  await opened();
  assert.equal(await p.locator('.choice').count(), categories.size + 1);
  assert.deepEqual(
    await p.locator('.choice').evaluateAll((cs) =>
      cs
        .filter((c) => {
          const b = c.getBoundingClientRect();
          return (
            b.y < 0 ||
            b.bottom > innerHeight + 1 ||
            !c.contains(document.elementFromPoint(b.x + b.width / 2, b.y + b.height / 2))
          );
        })
        .map((c) => c.innerText)
    ),
    []
  );
  if (!fallback) {
    await p.emulateMedia({ reducedMotion: 'reduce' });
    await p.waitForFunction(() => matchMedia('(prefers-reduced-motion: reduce)').matches);
  }
  await opened();
  const cards = p.locator('#grid .product-card');
  for (const cat of [...categories, '']) {
    await click(p.locator('.choice[data-category="' + cat + '"]'));
    await gridTop();
    const selected = items.filter((i) => !cat || i.category.slug === cat);
    const slugs = new Set(selected.map((i) => i.slug));
    assert.equal(await p.locator('#count').textContent(), selected.length + ' gifts');
    assert.equal(await cards.count(), Math.min(12, selected.length));
    assert((await cards.evaluateAll((cs) => cs.map((c) => c.dataset.productSlug))).every((s) => slugs.has(s)));
    assert(await p.evaluate(() => document.documentElement.scrollWidth <= innerWidth));
    if (cat) {
      await click(p.locator('#changeCategory'));
      await opened();
    }
  }
  if (width <= 700)
    assert.equal(
      await p.locator('#grid').evaluate((e) => getComputedStyle(e).gridTemplateColumns.split(' ').length),
      2
    );
  const pager = p.locator('#pager');
  await click(pager.getByRole('button', { name: 'Next' }));
  assert.equal(new URL(p.url()).searchParams.get('page'), '2');
  await click(pager.getByRole('button', { name: String(Math.ceil(items.length / 12)), exact: true }));
  assert.equal(await cards.count(), items.length % 12 || 12);
  await p.locator('#sort').selectOption('up');
  const prices = await cards.locator('.product-price').allTextContents();
  const values = prices.map((x) => parseFloat(x.replace(/[^\d.]/g, '')));
  assert.deepEqual(
    values,
    [...values].sort((a, b) => a - b)
  );
  await p.locator('#find').fill('QF-GS-06');
  const card = cards.first();
  assert.equal(await card.getAttribute('data-product-slug'), 'qf-gs-06');
  await p.reload();
  await card.waitFor();
  await gridTop();
  assert.equal(await p.locator('#find').inputValue(), 'QF-GS-06');
  assert.equal(await card.locator('input[name=quantity]').inputValue(), '50');
  await click(card.locator('.quick-view'));
  await p.locator('dialog .preview-info').waitFor();
  await p.locator('dialog input[name=quantity]').fill('75');
  await click(p.locator('dialog .dialog-close'));
  assert.equal(await card.locator('input[name=quantity]').inputValue(), '75');
  const detail = await card.locator('h3 a').getAttribute('href');
  await click(card.locator('.buy-button'));
  await p.locator('.cart-line').first().waitFor();
  assert.equal(await p.locator('.cart-line .qty').first().inputValue(), '75');
  await p.goto(new URL(detail, site).href);
  await p.waitForFunction(() => document.querySelector('main').innerText.includes('GS-06'));
  assert(p.url().includes('product.html?slug=qf-gs-06'));
  assert(!reads.some((x) => (pages || hosted ? x.endsWith('.php') : x.endsWith('signatures.json'))));
  assert.deepEqual(errors, []);
  console.log(
    site,
    width,
    height,
    items.length,
    'products',
    categories.size,
    'categories',
    fallback ? 'photo fallback' : '3D',
    'passed'
  );
  await p.close();
}
(async () => {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE });
  try {
    for (const [w, h, f] of [
      [1366, 800],
      [390, 844],
      [844, 390],
      [320, 568, true],
    ])
      await check(browser, w, h, f);
  } finally {
    await browser.close();
  }
})().catch((e) => {
  console.error(e);
  process.exitCode = 1;
});
