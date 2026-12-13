const assert = require('node:assert/strict');
const shopFromCategory = require('./category-shopping.cjs');
const { randomUUID } = require('node:crypto');
const { chromium } = require('playwright');

// This suite creates a customer, a quote with a logo, a basket quote, a review and a newsletter signup in the test database.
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
    await page.getByText('Your quote basket is empty. Choose a gift to get started.', { exact: true }).waitFor();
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
    await quote.locator('#phone').fill('5550100');
    await quote.locator('#delivery-location').fill('Manama');
    await quote.getByRole('button', {name:'Send quote request'}).click();
    await page.locator('.quote-reference').waitFor();
    await page.goto(root + '/site/custom-branding.html');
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
      await purchase.getByRole('button', { name: 'Add to quote' }).click();
      await page.waitForURL(`${root}/site/cart.html`);
      await page.locator('.cart-line').nth(index).waitFor();
    }
    const rows = page.locator('.cart-line');
    const selected = await rows.first().evaluate(row => row.dataset.key.split(':')[1].split(',').map(Number));
    assert.notDeepEqual(selected, await rows.nth(1).evaluate(row => row.dataset.key.split(':')[1].split(',').map(Number)));
    const update = await page.request.put(`${root}/api/cart.php`, {
      data: { product_id: product.id, quantity: 49, option_ids: selected }
    });
    assert.equal(update.status(), 400);
    await rows.first().getByRole('spinbutton').fill('1500');
    await rows.first().getByRole('spinbutton').press('Tab');
    await page.locator('#item-count').getByText('1,550 units').waitFor();
    assert.equal(await rows.nth(1).getByRole('spinbutton').inputValue(), '50');
    await rows.nth(1).getByRole('button', { name: 'Remove' }).click();
    await rows.nth(1).waitFor({ state: 'detached' });
    const line = (await (await page.request.get(`${root}/api/cart.php`)).json()).data.items[0];
    assert.equal(line.quantity, 1500);
    assert.deepEqual(line.option_ids, selected);
    assert(!('price' in line) && !('line_total' in line));
    assert.equal((await page.request.post(root + '/api/orders.php')).status(), 410);
    async function details() {
      await page.locator('#name').fill('Integration Test');
      await page.locator('#email').fill(email);
      await page.locator('#company').fill('Test Company');
      await page.locator('#phone').fill('5550100');
      await page.locator('#delivery-location').fill('Manama');
    }
    await details();
    const send = page.getByRole('button', { name: 'Send quote request' });
    // Another tab changes the selection without the customer's knowledge.
    const change = await page.request.put(root + '/api/cart.php', {
      data: { product_id: product.id, quantity: 1600, option_ids: line.option_ids }
    });
    assert.equal(change.status(), 200);
    const conflict = page.waitForResponse('**/api/quotes.php');
    await send.click();
    assert.equal((await conflict).status(), 409);
    await page.locator('#status').getByText(/selection changed/).waitFor();
    assert.equal(await page.locator('#name').inputValue(), 'Integration Test');
    await page.reload();
    await details();
    assert(await page.locator('#artwork-thumb').isVisible());
    let release;
    const saved = new Promise(resolve => { release = resolve; });
    await page.route('**/api/cart.php', async route => {
      if (route.request().method() === 'PUT') await saved;
      await route.continue();
    });
    await rows.first().getByRole('spinbutton').fill('1550');
    try {
      await send.click();
      assert(await page.locator('#quote-form').isVisible());
    } finally { release(); }
    await page.locator('.quote-reference').waitFor();
    const ref = (await page.locator('.quote-reference').innerText()).split(' ')[1];
    assert.equal((await (await page.request.get(root + '/api/cart.php')).json()).data.item_count, 0);
    await page.goto(root + '/site/account.html');
    await page.locator('#quotes li').getByText(ref, { exact:false }).waitFor();
    await page.goto(root + '/site/cart.html');
    await page.locator('#cart-items .muted').getByText(/empty/).waitFor();
    assert(await send.isHidden());

    const signup = page.locator('[data-newsletter]');
    await signup.locator('input').fill(email);
    await signup.getByRole('button', { name: 'Subscribe' }).click();
    await signup.getByText('Thanks, you are subscribed.').waitFor();
    assert.deepEqual(errors, []);
    console.log('Passed branding quotes with artwork, search, product zoom and reviews, bulk cart options, quote submission with artwork and newsletter.');
  } finally {
    await browser.close();
  }
}
run().catch(error => { console.error(error); process.exitCode = 1; });
