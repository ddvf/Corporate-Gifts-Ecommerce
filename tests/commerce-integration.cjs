const assert = require('node:assert/strict');
const { chromium } = require('playwright');

// This suite writes an order, a review, a quote and a newsletter signup to the test database.
const root = process.env.SHOP_BASE_URL?.replace(/\/$/, '');
if (!root) throw new Error('Set SHOP_BASE_URL to a storefront using a disposable seeded database.');

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    const page = await browser.newPage({ viewport: { width: 1280, height: 850 }, reducedMotion: 'reduce' });
    const errors = [];
    page.on('pageerror', e => errors.push(e.message));
    const email = `integration-${Date.now()}@example.invalid`;
    await page.goto(`${root}/site/index.html`);
    const search = page.getByRole('combobox', { name: 'Search products', exact: true });
    await search.fill('Matte Steel Bottle');
    await page.locator('.sh-suggest a[href*="product.html?slug=matte-steel-bottle"]').first().click();
    const url = page.url();
    const product = (await (await page.request.get(`${root}/api/product.php?slug=matte-steel-bottle`)).json()).data;
    await page.getByRole('heading', { name: product.name, exact: true }).waitFor();
    await page.locator('.gallery-main').evaluate(img => img.decode());
    await page.locator('.gallery-zoom').hover();
    assert(await page.locator('.gallery-zoom.zoomed').count());

    await page.getByRole('button', { name: 'Request a Quote' }).click();
    const productQuote = page.getByRole('dialog', { name: 'Request a quote' });
    await productQuote.getByLabel('Full name').fill('Integration Test');
    await productQuote.getByLabel('Email').fill(email);
    await productQuote.getByLabel('Company').fill('Test company');
    await productQuote.getByLabel('Quantity needed').fill('150');
    const quoteAPI = root + '/api/quotes.php';
    await page.route(quoteAPI, route => route.fulfill({
      status: 503, json: { success: false, message: 'Please try again.' }
    }), { times: 1 });
    const sendQuote = productQuote.getByRole('button', { name: 'Send request' });
    await sendQuote.click();
    await productQuote.getByText('Please try again.').waitFor();
    assert.equal(await productQuote.getByLabel('Quantity needed').inputValue(), '150');
    const [receipt] = await Promise.all([page.waitForResponse(quoteAPI), sendQuote.click()]);
    assert.equal(receipt.status(), 201);
    const { request_id } = (await receipt.json()).data;
    await page.getByText(`Quote request ${request_id} received.`, { exact: true }).waitFor();

    const review = page.locator('#product-reviews');
    await review.getByText('Write a review').click();
    await review.getByLabel('Name', { exact: true }).fill('Integration test');
    await review.getByLabel('Rating').selectOption('4');
    const comment = `Review from the integration test ${Date.now()}`;
    await review.getByLabel('Review', { exact: true }).fill(comment);
    await review.getByRole('button', { name: 'Submit review' }).click();
    await review.getByText(comment, { exact: true }).waitFor();

    // Same product, two option combinations. Editing and removing one must preserve the other.
    for (let index = 0; index < 2; index++) {
      if (index) await page.goto(url);
      await page.locator('.product-options select').first().selectOption({ index });
      await page.getByRole('spinbutton').fill(index ? '50' : '1200');
      await page.getByRole('button', { name: 'Add to cart' }).click();
      await page.waitForURL(`${root}/site/cart.html`);
      await page.locator('.cart-line').nth(index).waitFor();
    }
    const rows = page.locator('.cart-line');
    const selected = await rows.first().getAttribute('data-options');
    assert.notEqual(selected, await rows.nth(1).getAttribute('data-options'));
    const update = await page.request.put(`${root}/api/cart.php`, {
      data: { product_id: product.id, quantity: 49, option_ids: JSON.parse(selected) }
    });
    assert.equal(update.status(), 400);
    await rows.first().getByRole('spinbutton').fill('1500');
    await rows.first().getByRole('spinbutton').press('Tab');
    await page.getByText('Cart updated.', { exact: true }).waitFor();
    assert.equal(await rows.nth(1).getByRole('spinbutton').inputValue(), '50');
    await rows.nth(1).getByRole('button', { name: 'Remove' }).click();
    await page.getByText('Item removed.', { exact: true }).waitFor();
    const line = (await (await page.request.get(`${root}/api/cart.php`)).json()).data.items[0];
    assert.equal(line.quantity, 1500);
    assert.deepEqual(line.option_ids, JSON.parse(selected));
    assert.equal(line.line_total, (1500 * Number(product.price)).toFixed(3));
    await page.getByRole('link', { name: 'Continue to checkout' }).click();
    await page.locator('#checkout-summary').getByText(line.option_label, { exact: false }).waitFor();
    await page.getByLabel('Full name').fill('Integration Test');
    await page.getByLabel('Phone').fill('00000000');
    await page.getByLabel('Delivery address').fill('Test database only');
    await page.getByRole('button', { name: /Place order/ }).click();
    await page.getByText('Order received.', { exact: true }).waitFor();
    assert((await page.locator('#checkout-summary').innerText()).includes(line.line_total));
    assert.equal((await (await page.request.get(`${root}/api/cart.php`)).json()).data.item_count, 0);

    await page.goto(`${root}/site/custom-branding.html`);
    const quote = page.locator('#quote-form');
    await quote.getByLabel('Name', { exact: true }).fill('Integration Test');
    await quote.getByLabel('Work email').fill(email);
    await quote.getByLabel('Company').fill('Test company');
    await quote.getByLabel(/Logo/).setInputFiles({
      name: 'sample.png', mimeType: 'image/png',
      buffer: Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+jM1sAAAAASUVORK5CYII=', 'base64')
    });
    await quote.getByRole('button', { name: /Send quote/ }).click();
    await page.locator('#status').getByText(/Quote request \d+ received/).waitFor();
    const signup = page.locator('[data-newsletter]');
    await signup.locator('input').fill(email);
    await signup.getByRole('button', { name: 'Subscribe' }).click();
    await signup.getByText('Thanks, you are subscribed.').waitFor();
    assert.deepEqual(errors, []);
    console.log('Passed search, product zoom and reviews, bulk cart options, checkout, logo quote and newsletter.');
  } finally {
    await browser.close();
  }
}
run().catch(error => { console.error(error); process.exitCode = 1; });
