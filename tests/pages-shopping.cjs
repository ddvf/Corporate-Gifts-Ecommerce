const assert = require('node:assert/strict');

async function fill(form, values) {
  for (const [name, value] of Object.entries(values)) await form.locator('[name="' + name + '"]').fill(value);
}
const submit = form => form.locator('[type=submit]').click();

module.exports = async function checkShopping(page, site, productURL) {
  const go = route => page.goto(new URL(route, site).href);
  async function checkout() {
    await page.locator('main a[href="checkout.html"]').click();
    const form = page.locator('#checkout-form');
    await fill(form, { name: 'Test Visitor', phone: '5550100', address: 'Example Street 10' });
    await submit(form);
    await page.locator('#checkout-summary .notice').waitFor();
    return (await page.locator('#checkout-summary').innerText()).match(/DEMO-[A-F0-9]+/)[0];
  }

  // Simulate a tab with an item from an earlier version of the catalogue.
  const retired = await page.evaluate(async () => {
    const { respond } = await import('./js/pages-demo.js');
    const key = 'alqoud-gifts:pages:v1';
    const saved = sessionStorage.getItem(key);
    try {
      const active = { product_id: 2, sku: 'CURRENT', slug: 'current', price: '3.200', quantity: 50 };
      sessionStorage.setItem(key, JSON.stringify({ version: 1, lines: [
        { ...active, product_id: 1, sku: 'RETIRED', slug: 'retired' }, active
      ], orders: [] }));
      const file = async path => {
        if (path === 'products/current.json') return { id: 2, sku: active.sku, price: active.price };
        throw Object.assign(new Error('Unavailable'), { status: 404 });
      };
      const order = await respond('orders.php', { method: 'POST', body: JSON.stringify({
        name: 'Test Visitor', phone: '5550100', address: 'Example Street', cart_version: '1'
      }) }, file);
      const { data } = await (await respond('cart.php', {}, file)).json();
      return [order.status, data.version, data.subtotal, data.items.map(item => item.sku)];
    } finally {
      if (saved === null) sessionStorage.removeItem(key);
      else sessionStorage.setItem(key, saved);
    }
  });
  assert.deepEqual(retired, [409, '2', '160.000', ['CURRENT']]);

  await go('all-products.html#catalogue');
  const card = page.locator('.product-card').first();
  await card.locator('.quick-view').click();
  await submit(page.locator('.product-dialog .add-to-cart'));
  await page.locator('.cart-line').waitFor();
  assert.equal(await page.locator('.qty').inputValue(), '50');
  await page.locator('.qty').fill('75');
  await page.locator('.qty').press('Tab');
  await page.waitForFunction(() => document.querySelector('#item-count')?.textContent === '75 items');
  await page.reload();
  await page.waitForFunction(() => document.querySelector('.qty')?.value === '75');
  await page.locator('.cart-line .remove').click();
  await page.getByText('Your cart is empty', { exact: true }).waitFor();
  await go('all-products.html#catalogue');
  await submit(page.locator('.product-card .add-to-cart').first());
  await checkout();
  await go('cart.html');
  await page.getByText('Your cart is empty', { exact: true }).waitFor();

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
  assert.equal(await page.locator('#orders li').count(), 0);
  await go(productURL);
  await page.locator('#product-page:visible').waitFor();
  const selects = page.locator('#product-options select');
  for (const select of await selects.all()) await select.selectOption({ index: 0 });
  await page.locator('#quantity').fill('90');
  await submit(page.locator('#cart-form'));
  await page.locator('.cart-line').waitFor();
  assert.equal(await page.locator('.qty').inputValue(), '90');
  const ref = await checkout();
  await go('account.html');
  await page.locator('#orders li').getByText(ref, { exact: false }).waitFor();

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
  assert.match(await page.locator('#product-price').innerText(), /24\.000/);
  await submit(page.locator('#cart-form'));
  await page.locator('.cart-line').waitFor();
  assert.match(await page.locator('#subtotal').innerText(), /1200\.000/);
  await checkout();
  await go('custom-branding.html');
  assert.equal(await page.locator('.mockup.has-logo').count(), 0);
  assert(await page.locator('#remove-logo').isHidden());
  const quote = page.locator('#quote-form');
  await fill(quote, { name:'Test Shopper', email, company:'Example Co' });
  await submit(quote);
  await page.locator('#status').getByText(/Quote reference: /).waitFor();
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
  assert.equal(await page.locator('#orders li').count(), 0);
  const stored = await page.evaluate(() => JSON.stringify(sessionStorage));
  for (const privateValue of [password, '5550100', 'Example Street 10', 'data:image/png']) assert(!stored.includes(privateValue));
};
