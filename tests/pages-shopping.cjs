const assert = require('node:assert/strict');
const shopFromCategory = require('./category-shopping.cjs');

async function fill(form, values) {
  for (const [name, value] of Object.entries(values)) await form.locator('[name="' + name + '"]').fill(value);
}
const submit = form => form.locator('[type=submit]').click();

module.exports = async function checkShopping(page, site, productURL) {
  const go = route => page.goto(new URL(route, site).href);
  async function sendQuote() {
    const form = page.locator('#quote-form');
    await fill(form, { name: 'Test Visitor', phone: '5550100', email:'visitor@example.test',
      company:'Visitor Co', delivery_location: 'Example Street 10' });
    await submit(form);
    await page.locator('.quote-reference').waitFor();
    return (await page.locator('.quote-reference').innerText()).match(/AQ-[A-F0-9]+/)[0];
  }

  // Simulate a tab with an item from an earlier version of the catalogue.
  const retired = await page.evaluate(async () => {
    const { respond } = await import('./js/pages-demo.js');
    const key = 'alqoud-gifts:pages:v2';
    const saved = sessionStorage.getItem(key);
    try {
      const active = { product_id: 2, sku: 'CURRENT', slug: 'current', quantity: 50 };
      sessionStorage.setItem(key, JSON.stringify({ version: 1, lines: [
        { ...active, product_id: 1, sku: 'RETIRED', slug: 'retired' }, active
      ], quotes: [] }));
      const file = async path => {
        if (path === 'products/current.json') return { id: 2, sku: active.sku };
        throw Object.assign(new Error('Unavailable'), { status: 404 });
      };
      const order = await respond('quotes.php', { method: 'POST', body: JSON.stringify({
        name: 'Test Visitor', phone: '5550100', delivery_location: 'Example Street', company: 'Visitor', email: 'test@example.test', cart_version: '1'
      }) }, file);
      const { data } = await (await respond('cart.php', {}, file)).json();
      return [order.status, data.version, 'subtotal' in data, data.items.map(item => item.sku)];
    } finally {
      if (saved === null) sessionStorage.removeItem(key);
      else sessionStorage.setItem(key, saved);
    }
  });
  assert.deepEqual(retired, [409, '2', false, ['CURRENT']]);

  await go('all-products.html#catalogue');
  const card = page.locator('.product-card').first();
  await card.locator('.quick-view').click();
  await submit(page.locator('.product-dialog .add-to-cart'));
  await page.locator('.cart-line').waitFor();
  assert.equal(await page.locator('.qty').inputValue(), '50');
  await page.locator('.qty').fill('75');
  await page.locator('.qty').press('Tab');
  await page.waitForFunction(() => document.querySelector('#item-count')?.textContent === '75 units');
  await page.reload();
  await page.waitForFunction(() => document.querySelector('.qty')?.value === '75');
  await page.locator('.cart-line .remove').click();
  await page.getByText('Your quote basket is empty. Choose a gift to get started.', { exact: true }).waitFor();
  await shopFromCategory(page, site);
  await sendQuote();
  await go('cart.html');
  await page.getByText('Your quote basket is empty. Choose a gift to get started.', { exact: true }).waitFor();

  const email = 'shopper@example.test';
  const password = 'OnlyForTesting123';
  await go('login.html');
  await page.locator('#create-account summary').click();
  await fill(page.locator('#register'), { name: 'Test Shopper', email, password });
  await submit(page.locator('#register'));
  await page.getByText('Account created.', { exact: false }).waitFor();
  await fill(page.locator('#sign-in'), { email, password: 'WrongPassword123' });
  await submit(page.locator('#sign-in'));
  await page.getByText('Check your email and password.').waitFor();
  await fill(page.locator('#sign-in'), { email, password });
  await submit(page.locator('#sign-in'));
  await page.locator('#profile-name').getByText('Test Shopper').waitFor();
  assert.equal(await page.locator('#quotes li').count(), 0);
  await go(productURL);
  await page.locator('#product-page:visible').waitFor();
  const selects = page.locator('#product-options select');
  for (const select of await selects.all()) await select.selectOption({ index: 0 });
  await page.locator('#quantity').fill('90');
  await submit(page.locator('#cart-form'));
  await page.locator('.cart-line').waitFor();
  assert.equal(await page.locator('.qty').inputValue(), '90');
  const ref = await sendQuote();
  await go('account.html');
  await page.locator('#quotes li').getByText(ref, { exact: false }).waitFor();

  await go(productURL);
  await page.getByRole('tab', { name: 'Reviews' }).click();
  await page.getByRole('button', { name: 'Write a review' }).click();
  await page.locator('.review-dialog label[for="star-4"]').click();
  await page.locator('#review-comment').fill('Review written in a browser test.');
  await submit(page.locator('form.review-form'));
  await page.locator('.review-list').getByText('Review written in a browser test.').waitFor();
  await page.reload();
  await page.getByRole('tab', { name: 'Reviews' }).click();
  await page.locator('.review-list').getByText('Review written in a browser test.').waitFor();
  await go('custom-branding.html');
  assert.deepEqual(await page.locator('.branding-grid figcaption').allTextContents(),
    ['Bottle', 'Cap', 'Notebook', 'Shirt', 'Pen', 'Trophy']);
  assert.equal(await page.locator('.branding-grid a, .branding-grid button, .branding-grid [tabindex]').count(), 0);
  assert.doesNotMatch(await page.locator('main').innerText(), /BHD|unit price/i);
  assert(await page.locator('#remove-logo').isHidden());
  await page.locator('#logo').setInputFiles({ name: 'mark.png', mimeType: 'image/png',
    buffer: Buffer.from('iVBORw0KGgoAAAANSUhEUgAAABgAAAAICAIAAABsw6g0AAAAG0lEQVR4nGMUCXBjoAZgooopDKMGEQMGX2ADAJbhALrNLP3mAAAAAElFTkSuQmCC','base64') });
  await page.waitForFunction(() => document.querySelectorAll('.mockup.has-logo').length === 6);
  await go('all-products.html?search=Glass+Tower+Trophy#catalogue');
  await page.getByRole('link', {name: 'Glass Tower Trophy', exact: true}).last().click();
  await page.locator('#product-title').getByText('Glass Tower Trophy').waitFor();
  assert.doesNotMatch(await page.locator('main').innerText(), /BHD|subtotal|checkout/i);
  await submit(page.locator('#cart-form'));
  await page.locator('.cart-line').waitFor();
  assert.doesNotMatch(await page.locator('main').innerText(), /BHD|subtotal|checkout/i);
  await sendQuote();
  await go('custom-branding.html');
  assert.equal(await page.locator('.mockup.has-logo').count(), 0);
  assert(await page.locator('#remove-logo').isHidden());
  const quote = page.locator('#quote-form');
  await fill(quote, { name:'Test Shopper', email, company:'Example Co', phone:'5550100', delivery_location:'Manama' });
  await submit(quote);
  await page.locator('.quote-reference').waitFor();
  await go('contactus.html?topic=reseller');
  await fill(page.locator('#contact'), { name: 'Test Shopper', email });
  await submit(page.locator('#contact'));
  await page.locator('#contact-status').getByText('Message reference:', { exact: false }).waitFor();
  await go('index.html');
  for (const [form, input, status] of [['#sub-form', '#sub-email', '#sub-msg'], ['.sh-news', '#sh-news-email', '#sh-news-msg']]) {
    await page.locator(input).fill(email);
    await submit(page.locator(form));
    await page.locator(status).getByText('Signup saved for this session.').waitFor();
  }
  await go('dealer-portal.html');
  await page.locator('#dealer-sign-in').click();
  await page.getByRole('button', { name: 'Try a dealer account' }).click();
  await page.locator('#dealer-content:visible').waitFor();
  for (const link of await page.locator('#catalogue-links a').all()) {
    const download = page.waitForEvent('download');
    await link.click();
    assert.match((await download).suggestedFilename(), /\.pdf$/);
  }
  await page.locator('#dealer-faq summary').first().click();
  await go('account.html');
  await page.locator('#log-out').click();
  await page.getByRole('button', { name: 'Try a customer account' }).click();
  await page.locator('#profile-name').getByText('Sample Customer').waitFor();
  assert.equal(await page.locator('#quotes li').count(), 0);
  const stored = await page.evaluate(() => JSON.stringify(sessionStorage));
  for (const privateValue of [password, '5550100', 'Example Street 10', 'data:image/png']) assert(!stored.includes(privateValue));
};
