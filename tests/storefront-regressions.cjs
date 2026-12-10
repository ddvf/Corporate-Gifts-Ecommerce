const assert = require('node:assert/strict');
const { chromium } = require('playwright');

const root = process.env.SHOP_BASE_URL?.replace(/\/$/, '');
if (!root) throw new Error('Set SHOP_BASE_URL to a seeded storefront with the account pages installed.');

async function testForm(browser, path, id, endpoint, script) {
  const page = await browser.newPage({ viewport: { width: 360, height: 780 } });
  page.setDefaultTimeout(8000);
  let release;
  const ready = new Promise(resolve => { release = resolve; });
  const submissions = [];
  try {
    // Block this form's handler while the HTML and controls are already visible.
    await page.route('**/*', async route => {
      const request = route.request();
      const url = new URL(request.url());
      if (url.pathname.endsWith('/site/' + script)) await ready;
      if (request.method() !== 'GET' || (request.isNavigationRequest() && url.search)) {
        submissions.push(request.method() + ' ' + url.pathname);
        return route.abort();
      }
      return route.continue();
    });
    await page.goto(root + '/site/' + path, { waitUntil: 'commit' });
    const form = page.locator('#' + id);
    await form.waitFor({ state: 'attached' });
    if (id === 'register') await page.locator('#create-account summary').click();
    assert.equal(await form.getAttribute('method'), 'post');
    assert.equal(await form.getAttribute('action'), '../api/' + endpoint + '.php');
    const button = form.locator('button[type=submit]');
    assert.ok(await button.isDisabled(), id + ' can submit before its handler is ready');
    const fields = { name: 'Test User', email: 'test@example.invalid', password: 'ExampleOnly123', company: 'Example', message: 'Test message' };
    for (const [name, value] of Object.entries(fields)) {
      const field = form.locator('[name="' + name + '"]');
      if (await field.count()) await field.fill(value);
    }
    assert.ok(await form.evaluate(node => node.checkValidity()), id + ' fixture is invalid');
    await form.locator('input[type=email]').press('Enter');
    release();
    await page.waitForLoadState('load');
    await form.locator('button[type=submit]:enabled').waitFor();
    assert.deepEqual(submissions, [], id + ' sent data during initialization');
  } finally {
    release();
    await page.close();
  }
}

async function testProducts(page) {
  const response = await page.request.get(root + '/api/products.php?per_page=48');
  assert.ok(response.ok());
  const { data: products, meta } = await response.json();
  for (let number = 2; number <= meta.total_pages; number++) {
    const next = await page.request.get(root + '/api/products.php?per_page=48&page=' + number);
    assert.ok(next.ok());
    products.push(...(await next.json()).data);
  }
  assert.equal(products.length, meta.total);
  assert.ok(products.length >= 5);
  const rendered = new Set();
  for (const product of products) {
    const { slug, category } = product;
    const detail = await page.request.get(root + '/api/product.php?slug=' + encodeURIComponent(slug));
    assert.ok(detail.ok(), slug);
    const { data } = await detail.json();
    await detail.dispose();
    assert.equal(data.slug, slug);
    const suggestions = [...data.related, ...data.complementary].map(item => item.slug);
    assert.equal(suggestions.length, 4, slug);
    assert.equal(new Set([slug, ...suggestions]).size, 5, slug + ' repeated a product');
    assert.ok(suggestions.every(s => products.some(item => item.slug === s)), slug + ' unknown suggestion');
    const matches = products.filter(item => item.slug !== slug && item.category.slug === category.slug);
    assert.ok(suggestions.slice(0, matches.length).every(s => matches.some(item => item.slug === s)),
      slug + ' should prioritize the current category');
    const layout = category.slug + (data.price === null ? '/quote' : '/cart');
    if (!rendered.has(layout)) {
      await page.goto(root + '/site/product.html?slug=' + encodeURIComponent(slug));
      const cards = page.locator('#related-grid [data-product-slug]');
      await cards.first().waitFor();
      assert.deepEqual(await cards.evaluateAll(nodes => nodes.map(node => node.dataset.productSlug)), suggestions, slug);
      assert.equal(await page.locator('#cart-form').count(), data.price === null ? 0 : 1);
      rendered.add(layout);
    }
  }
  return { products: products.length, layouts: rendered.size };
}

async function testLayout(page) {
  const tabs = page.locator('#product-tabs .tab-list');
  await tabs.waitFor();
  await page.evaluate(() => document.fonts.ready);
  for (const width of [320, 360, 390, 768, 1280, 1440]) {
    await page.setViewportSize({ width, height: 800 });
    const docked = width < 1360;
    await page.waitForFunction(expected =>
      !!document.querySelector('.sh-main__tools .sh-whatsapp') === expected, docked);
    assert.equal(await page.locator('.sh-whatsapp').count(), 1);
    assert.equal(await tabs.locator('[role=tab]').count(), 3);
    assert.ok(await tabs.evaluate(el => el.scrollWidth <= el.clientWidth + 1), 'Tabs clipped at ' + width);
    assert.ok(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1),
      'Page overflow at ' + width);
  }
  for (const url of ['https://alqoud.com/', 'https://wa.me/', 'mailto:']) {
    assert.ok(await page.locator('#site-footer a[href^="' + url + '"]').count(), url);
  }
}

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    for (const form of [
      ['login.html', 'register', 'register', 'js/account-pages.js'],
      ['login.html', 'sign-in', 'login', 'js/account-pages.js'],
      ['contactus.html', 'contact', 'contact', 'js/account-pages.js'],
      ['custom-branding.html', 'quote-form', 'quotes', 'site.js'],
    ]) await testForm(browser, ...form);
    const page = await browser.newPage({ viewport: { width: 360, height: 780 }, reducedMotion: 'reduce' });
    page.setDefaultTimeout(8000);
    const errors = [];
    page.on('pageerror', error => errors.push(error.message));
    const { products, layouts } = await testProducts(page);
    await testLayout(page);
    assert.deepEqual(errors, []);
    console.log('Passed four delayed forms, ' + products + ' product responses, ' + layouts
      + ' category and pricing layouts, six viewport widths and footer contacts.');
  } finally {
    await browser.close();
  }
}

run().catch(error => { console.error(error); process.exitCode = 1; });
