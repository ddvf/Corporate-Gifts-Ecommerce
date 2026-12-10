const assert = require('node:assert/strict');
const shopFromCategory = require('./category-shopping.cjs');
const { randomUUID } = require('node:crypto');
const { chromium } = require('playwright');

// This suite creates a customer, a quote with a logo, an order, a review, order artwork and a newsletter signup in the test database.
const root = process.env.SHOP_BASE_URL?.replace(/\/$/, '');
if (!root) throw new Error('Set SHOP_BASE_URL to a storefront using a disposable seeded database.');

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    const page = await browser.newPage({ viewport: { width: 1280, height: 850 }, reducedMotion: 'reduce' });
    const errors = [];
    page.on('pageerror', e => errors.push(e.message));
    await shopFromCategory(page, root + '/site/');
    await page.locator('.cart-line .remove').click();
    await page.getByText('Your cart is empty', { exact: true }).waitFor();
    const email = `integration-${Date.now()}@example.invalid`;
    await page.goto(`${root}/site/custom-branding.html`);
    const logo = page.locator('#quote-form #logo');
    const removeLogo = page.getByRole('button', {name:'Remove logo', includeHidden:true});
    assert(await page.locator('#remove-logo').isHidden());
    assert(await page.locator('.branding-grid').evaluate(grid => grid.getBoundingClientRect().bottom <= document.querySelector('#quote-form').getBoundingClientRect().top));
    const png = { name: 'sample.png', mimeType: 'image/png', buffer: Buffer.from('iVBORw0KGgoAAAANSUhEUgAAABgAAAAICAIAAABsw6g0AAAAG0lEQVR4nGMUCXBjoAZgooopDKMGEQMGX2ADAJbhALrNLP3mAAAAAElFTkSuQmCC', 'base64') };
    await logo.setInputFiles({ name: 'bad.png', mimeType: 'image/png', buffer: Buffer.from('invalid') });
    await page.getByText(/Choose a valid PNG/).waitFor();
    assert(await page.locator('#remove-logo').isHidden());
    await page.getByRole('button', {name:'Discard invalid file'}).click();
    assert(await logo.evaluate(input => input.validity.valid));
    await logo.setInputFiles(png);
    await page.waitForFunction(() => document.querySelectorAll('.mockup.has-logo').length === 6);
    await page.reload();
    await page.waitForFunction(() => document.querySelectorAll('.mockup.has-logo').length === 6);
    await removeLogo.click();
    assert(await page.locator('#remove-logo').isHidden());
    assert.equal(await page.locator('.mockup.has-logo').count(), 0);
    await logo.setInputFiles(png);
    await removeLogo.waitFor();
    const quote = page.locator('#quote-form');
    await quote.getByLabel('Name', {exact:true}).fill('Test Shopper');
    await quote.getByLabel('Work email').fill(email);
    await quote.getByLabel('Company').fill('Test Company');
    await quote.getByRole('button', {name:'Send quote request'}).click();
    await page.locator('#status').getByText(/Quote request \d+ received/).waitFor();
    assert(await page.locator('#remove-logo').isHidden());
    await logo.setInputFiles(png);
    await removeLogo.waitFor();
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

    await page.getByRole('tab', { name: 'Reviews' }).click();
    const review = page.locator('#reviews-root');
    const guest = await page.request.post(`${root}/api/reviews.php`, {
      data: { product_id: product.id, rating: 5, comment: 'Guest review', name: 'Unverified' }
    });
    assert.equal(guest.status(), 401);
    await review.getByRole('link', { name: 'Sign in' }).click();
    await page.waitForURL(`${root}/site/login.html`);
    const customer = { name: 'Integration Shopper', email, password: randomUUID() };
    const registration = await page.request.post(`${root}/api/register.php`, { data: customer });
    assert.equal(registration.status(), 201);
    const login = page.locator('#sign-in');
    await login.getByLabel('Email').fill(email);
    await login.getByLabel('Password').fill(customer.password);
    await page.evaluate(() => document.fonts.ready);
    await login.getByRole('button', { name: 'Sign in' }).click();
    await page.waitForURL(`${root}/site/account.html`);
    await page.locator('#profile-email').filter({ hasText: email }).waitFor();
    await page.goto(url + '#reviews');
    await review.getByRole('button', { name: 'Write a review' }).click();
    const name = review.getByLabel('Your name');
    assert.equal(await name.inputValue(), customer.name);
    assert.equal(await name.isEditable(), false);
    await review.locator('label[for="star-4"]').click();
    const comment = `Review from the integration test ${Date.now()} ${'X'.repeat(100)}`;
    await review.getByLabel('Your review', { exact: true }).fill(comment);
    await review.getByRole('button', { name: 'Submit review' }).click();
    const posted = review.locator('.review').filter({ hasText: comment });
    await posted.getByText(customer.name, { exact: true }).waitFor();
    await posted.getByRole('img', { name: '4 out of 5' }).waitFor();
    await page.setViewportSize({ width: 320, height: 740 });
    assert(await posted.evaluate(node => node.scrollWidth <= node.clientWidth), 'Long reviews must wrap');
    await page.setViewportSize({ width: 1280, height: 850 });

    // Same product, two option combinations. Editing and removing one must preserve the other.
    for (let index = 0; index < 2; index++) {
      if (index) await page.goto(url);
      await page.locator('.product-options select').first().selectOption({ index });
      const purchase = page.locator('#cart-form');
      await purchase.getByRole('spinbutton').fill(index ? '50' : '1200');
      await purchase.getByRole('button', { name: 'Add to cart' }).click();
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
    // Hold the save until the checkout click has been dispatched.
    let release;
    const saved = new Promise(resolve => { release = resolve; });
    const delaySave = async route => {
      if (route.request().method() === 'PUT') await saved;
      await route.continue();
    };
    await page.route('**/api/cart.php', delaySave);
    const checkout = page.getByRole('link', { name: 'Continue to checkout' });
    await rows.first().getByRole('spinbutton').fill('1550');
    try {
      await checkout.click();
      assert.equal(page.url(), `${root}/site/cart.html`);
    } finally {
      release();
    }
    const summary = page.locator('#checkout-summary');
    await summary.getByText(`${line.option_label} × 1550`, { exact: false }).waitFor();
    await page.unroute('**/api/cart.php', delaySave);
    await page.getByLabel('Full name').fill('Integration Test');
    await page.getByLabel('Phone').fill('00000000');
    await page.getByLabel('Delivery address').fill('Test database only');

    // Another tab changes the cart after the customer has reviewed the total.
    const change = await page.request.put(`${root}/api/cart.php`, {
      data: { product_id: product.id, quantity: 1500, option_ids: line.option_ids }
    });
    assert.equal(change.status(), 200);
    assert(await page.locator('#artwork-thumb').isVisible());
    const place = page.getByRole('button', { name: /Place order/ });
    const conflict = page.waitForResponse('**/api/orders.php');
    await place.click();
    assert.equal((await conflict).status(), 409);
    await summary.getByText(/× 1500/).waitFor();
    assert.equal(await page.getByLabel('Full name').inputValue(), 'Integration Test');
    await place.click();
    await page.getByText('Order received.', { exact: true }).waitFor();
    assert((await page.locator('#checkout-summary').innerText()).includes(line.line_total));
    assert.equal((await (await page.request.get(`${root}/api/cart.php`)).json()).data.item_count, 0);
    await page.goto(`${root}/site/cart.html`);
    await page.getByText('Your cart is empty', { exact: true }).waitFor();
    assert.equal(await checkout.isVisible(), false);

    const signup = page.locator('[data-newsletter]');
    await signup.locator('input').fill(email);
    await signup.getByRole('button', { name: 'Subscribe' }).click();
    await signup.getByText('Thanks, you are subscribed.').waitFor();
    assert.deepEqual(errors, []);
    console.log('Passed branding quotes with artwork, search, product zoom and reviews, bulk cart options, checkout with artwork and newsletter.');
  } finally {
    await browser.close();
  }
}
run().catch(error => { console.error(error); process.exitCode = 1; });
