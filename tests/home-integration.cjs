const assert = require('node:assert/strict');
const { chromium } = require('playwright');

const root = (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080').replace(/\/+$/, '');
const home = root + '/site/index.html';

async function checkTheme(page, active) {
  await page.locator('main h1:visible').first().waitFor();
  const theme = await page.evaluate(async () => {
    // A newly navigated page can have a ready font set before its first text layout.
    await Promise.all([document.fonts.load('700 32px Fraunces'), document.fonts.load('400 16px Manrope')]);
    await document.fonts.ready;
    return {
      heading: getComputedStyle(document.querySelector('main h1')).fontFamily,
      body: getComputedStyle(document.body).fontFamily,
      loaded: [...document.fonts].filter(font => font.status === 'loaded').map(font => font.family),
      width: document.documentElement.scrollWidth,
      viewport: document.documentElement.clientWidth
    };
  });
  assert.match(theme.heading, /Fraunces/);
  assert.match(theme.body, /Manrope/);
  for (const family of ['Fraunces', 'Manrope']) assert(theme.loaded.includes(family), family + ' did not load');
  assert(theme.width <= theme.viewport, 'Page overflows horizontally at ' + theme.viewport);
  assert.equal(await page.locator('nav[aria-label="Main"] a[aria-current="page"]').textContent(), active);
  assert.equal(await page.locator('header .sh-logo').innerText(), 'AlQoud Gifts');
  assert.equal(await page.locator('footer .sh-logo').innerText(), 'AlQoud Gifts');
}

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    const page = await browser.newPage({ reducedMotion: 'reduce', viewport: { width: 1280, height: 850 } });
    const errors = [];
    page.on('pageerror', error => errors.push(error.message));
    await page.goto(home);
    await checkTheme(page, 'Home');
    for (const selector of ['#cat-grid', '#new-grid']) {
      await page.locator(selector + ' a').first().waitFor();
    }
    await page.locator('#cat-grid img,#new-grid img').evaluateAll(images =>
      Promise.all(images.map(async image => { image.loading = 'eager'; await image.decode(); })));
    await page.locator('#next').click();
    await page.waitForFunction(() => document.querySelector('#track').scrollLeft > 0);
    await page.locator('#prev').click();
    await page.waitForFunction(() => document.querySelector('#track').scrollLeft === 0);

    assert.equal(await page.locator('#brand-grid, [data-brand-list], a[href$="#brands"]').count(), 0);
    const catalogueLink = page.getByRole('link', { name: 'Explore our catalogue' });
    assert.equal(await catalogueLink.getAttribute('target'), '_blank');
    const cataloguePdf = await page.request.head(new URL(await catalogueLink.getAttribute('href'), home).href);
    assert(cataloguePdf.ok());
    await page.goto(home);
    await page.locator('#cat-grid a').first().click();
    await page.locator('.product-card').first().waitFor();
    await checkTheme(page, 'All Products');

    await page.goto(home);
    const product = page.locator('#new-grid a').first();
    const title = await product.locator('h3').innerText();
    await product.click();
    await page.getByRole('heading', { name: title, exact: true }).first().waitFor();
    await page.goto(home);
    const search = page.getByRole('combobox', { name: 'Search products', exact: true });
    await search.fill('bamboo');
    await search.press('Enter');
    await page.locator('.product-card').first().waitFor();
    assert.equal(await page.locator('#product-search').inputValue(), 'bamboo');

    for (const width of [360, 768, 1280]) {
      await page.setViewportSize({ width, height: 800 });
      await page.goto(home);
      await checkTheme(page, 'Home');
      if (width < 768) await page.getByRole('button', { name: 'Open menu' }).click();
      await page.getByRole('navigation', { name: width < 768 ? 'Mobile' : 'Main', exact: true }).getByRole('link', { name: 'All Products' }).click();
      await page.locator('.directory-card').first().waitFor();
      await checkTheme(page, 'All Products');
      if (width < 768) await page.getByRole('button', { name: 'Open menu' }).click();
      await page.getByRole('navigation', { name: width < 768 ? 'Mobile' : 'Main', exact: true }).getByRole('link', { name: 'Blog' }).click();
      await page.locator('.story-card').first().waitFor();
      await checkTheme(page, 'Blog');
      await page.locator('.story-card h3 a').first().click();
      await page.locator('.article-body p').first().waitFor();
      await checkTheme(page, 'Blog');
      assert.match(await page.locator('.article-body p').first().evaluate(p => getComputedStyle(p).fontFamily), /Manrope/);
      await page.locator('header .sh-logo').click();
      await page.waitForURL(home);
    }
    assert.deepEqual(errors, []);
    console.log('Passed home, catalogue and blog integration, local fonts, mobile navigation, carousel and linked shop data.');
  } finally {
    await browser.close();
  }
}
run().catch(error => { console.error(error); process.exitCode = 1; });
