// Run against the seeded PHP site. See the repository README for the test commands.
const assert = require('node:assert/strict');
const { chromium } = require('playwright');

const root = (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080').replace(/\/+$/, '');
const site = new URL(root + '/site/');
const pages = ['all-products.html#catalogue', 'category.html?slug=technology'];

async function checkProducts(page, route, width) {
  await page.goto(new URL(route, site).href);
  const photos = page.locator('.product-media img');
  await photos.first().waitFor();
  const boxes = await photos.evaluateAll(images => images.map(image => {
    const { width, height } = image.getBoundingClientRect();
    const media = image.closest('.product-media').getBoundingClientRect();
    return { width, height, frameHeight: media.height };
  }));
  for (const box of boxes) {
    assert(box.width > 0 && Math.abs(box.width - box.height) <= 2 && box.frameHeight <= box.width + 3,
      `${route} at ${width}px: thumbnail ${box.width} × ${box.height}, frame height ${box.frameHeight}`);
  }
  const columns = await page.locator('.product-grid').evaluate(grid => getComputedStyle(grid).gridTemplateColumns.split(' ').length);
  assert.equal(columns, width <= 700 ? 2 : 4);
  await page.locator('.quick-view').first().click();
  const detail = page.locator('dialog .preview-image');
  await detail.evaluate(image => image.decode());
  assert(await detail.evaluate(image => !image.currentSrc.includes('/cards/') && !image.currentSrc.endsWith('-320.webp')
    && (image.currentSrc.endsWith('.svg') || Math.max(image.naturalWidth, image.naturalHeight) >= 900)));
  await page.keyboard.press('Escape');
  await page.locator('dialog').waitFor({ state: 'detached' });
  console.log(`${route} at ${width}px: ${Math.round(boxes[0].width)} × ${Math.round(boxes[0].height)} thumbnail`);
}

async function checkFilterRecovery(page) {
  const tech = new URL('category.html?slug=technology', site);
  await page.goto(tech.href + '&search=unmatched-catalogue-test');
  const empty = page.locator('#product-grid .status-box');
  await empty.getByRole('button', { name: 'Clear filters' }).click();
  await page.locator('.product-card').first().waitFor();
  assert.equal(page.url(), tech.href);
  assert(await page.locator('input[value="technology"]').isChecked());
  await page.locator('#category-options input[value=""]').check();
  await page.waitForURL(new URL('all-products.html#catalogue', site).href);

  await page.goto(tech.href + '&brand=retired-test-brand');
  await page.locator('.product-card').first().waitFor();
  assert(await page.locator('input[value="technology"]').isChecked());
  assert.equal(await page.locator('#brand-options').count(), 0);
  console.log('Category search recovers and old brand URLs still open the category.');
}

async function checkMobileFilterHistory(page) {
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto(new URL('all-products.html', site).href);
  await page.getByRole('link', { name: 'Browse all products', exact: true }).click();
  await page.locator('.product-card').first().waitFor();
  await page.locator('#mobile-filters').click();
  await page.goBack();
  await page.locator('.directory-card').first().waitFor();
  assert(await page.locator('#filter-overlay').isHidden());
  assert(await page.evaluate(() => getComputedStyle(document.body).overflowY !== 'hidden'));
  assert(await page.locator('#collection-search').evaluate(input => document.activeElement === input));
  await page.goForward();
  await page.locator('.product-card').first().waitFor();
  assert.equal(await page.locator('#mobile-filters').getAttribute('aria-expanded'), 'false');
}

async function checkRelatedProductPreview(page) {
  await page.goto(new URL('product.html?slug=recycled-cotton-tote', site).href);
  const related = page.locator('#related-grid [data-product-slug]').first();
  const relatedName = await related.locator('h3 a').textContent();
  await related.locator('.quick-view').click();
  assert.equal(await page.locator('dialog .preview-info h2').textContent(), relatedName);
  await page.keyboard.press('Escape');

  await page.goto(new URL('all-products.html?search=Bamboo+Desk+Organiser#catalogue', site).href);
  const card = page.locator('.product-card[data-product-slug="bamboo-desk-organiser"]');
  assert(await card.locator('.product-media img').getAttribute('srcset'), 'Bamboo organiser should use responsive thumbnails');
  await card.getByRole('button', { name: 'Quick view Bamboo Desk Organiser' }).click();
  const dialog = page.getByRole('dialog');
  const picture = dialog.locator('.preview-image');
  const original = await picture.evaluate(image => image.src);
  await dialog.getByRole('button', { name: 'In use', exact: true }).click();
  await picture.evaluate(image => image.decode());
  assert.notEqual(await picture.evaluate(image => image.src), original);
  await page.keyboard.press('Escape');
}

async function checkProductRecovery(page) {
  for (const path of ['product.html', 'product.html?slug=missing-test-product']) {
    await page.goto(new URL(path, site).href);
    await page.locator('#product-status a[href="all-products.html"]').waitFor();
    assert.equal(await page.locator('#product-tabs').isVisible(), false);
    assert.doesNotMatch(await page.locator('main').innerText(), /Loading/);
  }

  await page.route('**/api/product.php?*', route => route.fulfill({
    status: 503, json: { success: false, message: 'Temporarily unavailable' }
  }), { times: 1 });
  await page.goto(new URL('product.html?slug=recycled-cotton-tote', site).href);
  await page.getByRole('button', { name: 'Try again' }).click();
  await page.getByRole('tab', { name: 'Description' }).waitFor();
  assert.equal(await page.locator('#product-status').isVisible(), false);
  await page.setViewportSize({ width: 320, height: 720 });
  await page.locator('#quote-open').click();
  const dialog = page.locator('#quote-dialog');
  assert(await dialog.evaluate(node => node.scrollWidth <= node.clientWidth), 'Quote form must fit the dialog');
  await page.keyboard.press('Escape');
}

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    const retina = await browser.newPage({ viewport: { width: 1059, height: 900 }, deviceScaleFactor: 2 });
    for (const [search, slug, asset] of [
      ['2015-A', 'qf-2015-a', 'supplier/p204-17649'],
      ['Bamboo Cutlery Travel Set', 'bamboo-cutlery-travel-set', 'retail/alg-041'],
      ['USB-34', 'qf-usb-34', 'supplier/p045-3137901'],
    ]) {
      const listing = new URL('all-products.html#catalogue', site);
      listing.searchParams.set('search', search);
      await retina.goto(listing.href);
      const card = retina.locator(`[data-product-slug="${slug}"]`);
      const thumbnail = card.locator('.product-media img');
      await thumbnail.evaluate(image => image.decode());
      assert.equal(await thumbnail.evaluate(image => image.currentSrc), new URL(`assets/${asset}-640.webp`, site).href);
      await card.locator('.quick-view').click();
      const detail = retina.locator('.preview-image');
      await detail.evaluate(image => image.decode());
      assert.equal(await detail.evaluate(image => image.currentSrc), new URL(`assets/${asset}.webp`, site).href);
      assert.deepEqual(await detail.evaluate(image => [image.naturalWidth, image.naturalHeight]), [1200, 1200]);
    }
    await retina.close();
    const page = await browser.newPage({ reducedMotion: 'reduce' });
    for (const width of [390, 768, 1059, 1440]) {
      await page.setViewportSize({ width, height: 900 });
      for (const route of pages) await checkProducts(page, route, width);
      await page.goto(new URL('blog.html', site).href);
      const photo = page.locator('.story-photo').first();
      await photo.evaluate(image => image.decode());
      const box = await photo.boundingBox();
      const expectedRatio = width <= 430 ? 1.95 : 1.5;
      assert(Math.abs(box.width / box.height - expectedRatio) < 0.02, `Blog image at ${width}px: ${box.width} × ${box.height}`);
    }
    await checkFilterRecovery(page);
    await checkMobileFilterHistory(page);
    await checkRelatedProductPreview(page);
    await checkProductRecovery(page);
  } finally {
    await browser.close();
  }
}

run().catch(error => { console.error(error); process.exitCode = 1; });
