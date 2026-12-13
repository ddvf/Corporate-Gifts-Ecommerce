const assert = require('node:assert/strict');
const { chromium } = require('playwright');

const root = (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080').replace(/\/+$/, '');
const category = root + '/site/category.html?slug=technology&sort=name_asc';
const cart = root + '/site/cart.html';

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    const page = await browser.newPage({ viewport: { width: 390, height: 844 }, reducedMotion: 'reduce' });
    let pageReady = false;
    let apiReady = false;
    const requests = [];
    await page.route(cart, route => route.fulfill({ status: pageReady ? 200 : 404, contentType: 'text/html', body: '' }));
    await page.route(root + '/api/cart.php', route => {
      if (route.request().method() === 'GET') return route.fulfill({ json: { success: true, data: { item_count: 0 } } });
      assert.equal(route.request().method(), 'POST');
      requests.push(route.request().postDataJSON());
      return apiReady ? route.fulfill({ status: 201, json: { success: true } }) : route.fulfill({ status: 404 });
    });

    await page.goto(category);
    const card = page.locator('.product-card').first();
    const field = card.getByRole('spinbutton');
    const minus = card.getByRole('button', { name: /^Decrease quantity/ });
    const plus = card.getByRole('button', { name: /^Increase quantity/ });
    const add = card.getByRole('button', { name: 'Add to quote', exact: true });
    const dialog = page.locator('dialog.product-dialog');
    const slug = await card.getAttribute('data-product-slug');
    const product = await (await page.request.get(root + '/api/product.php', { params: { slug } })).json();
    assert.equal(await field.inputValue(), '50');
    assert(await minus.isDisabled());
    await plus.click();
    assert.equal(await field.inputValue(), '51');
    assert.equal(await page.locator('.product-card').nth(1).getByRole('spinbutton').inputValue(), '50');
    await minus.click();
    assert.equal(await field.inputValue(), '50');
    assert(await minus.isDisabled());
    for (const invalid of ['0', '49', '50.5', '']) {
      await field.fill(invalid);
      await add.click();
      assert.equal(await field.evaluate(input => input.matches(':invalid')), true);
    }
    await plus.click();
    assert.equal(await field.inputValue(), '50');
    await field.fill('1200');
    await plus.click();
    assert.equal(await field.inputValue(), '1201');
    await add.click();
    await page.getByText('The quote basket is coming soon.', { exact: true }).waitFor();
    assert.deepEqual(requests, []);

    await card.getByRole('button', { name: /Quick view/ }).click();
    const modalField = dialog.getByRole('spinbutton');
    assert.equal(await modalField.inputValue(), '1201');
    pageReady = true;
    await dialog.getByRole('button', { name: /^Decrease quantity/ }).click();
    assert.equal(await modalField.inputValue(), '1200');
    await modalField.fill('3500');
    await dialog.getByRole('button', { name: /^Increase quantity/ }).press('Space');
    assert.equal(await modalField.inputValue(), '3501');
    await modalField.press('Enter');
    await dialog.getByText('The quote basket is coming soon.', { exact: true }).waitFor();
    assert.equal(page.url(), category);
    assert.deepEqual(requests, [{ product_id: product.data.id, quantity: 3501 }]);
    await page.keyboard.press('Escape');
    assert.equal(await field.inputValue(), '3501');
    assert(await minus.isEnabled());

    apiReady = true;
    await Promise.all([page.waitForURL(cart), add.click()]);
    assert.deepEqual(requests[1], { product_id: product.data.id, quantity: 3501 });

    await page.goto(category);
    await card.getByRole('button', { name: /Quick view/ }).click();
    assert.equal(await modalField.inputValue(), '50');
    assert(await dialog.getByRole('button', { name: /^Decrease quantity/ }).isDisabled());
    await modalField.fill('49');
    await dialog.getByRole('button', { name: 'Add to quote' }).click();
    assert(await modalField.evaluate(input => input.validity.rangeUnderflow));
    assert.equal(requests.length, 2);
    await modalField.fill('50');
    await Promise.all([page.waitForURL(cart), dialog.getByRole('button', { name: 'Add to quote' }).click()]);
    assert.deepEqual(requests[2], { product_id: product.data.id, quantity: 50 });

    await page.goto(category);
    await Promise.all([page.waitForURL(cart), page.locator('#site-header').locator('a.sh-cart').click()]);
    assert.equal(requests.length, 3);
    console.log('Passed quantity validation, card and Quick View handoff, pending-cart feedback and automatic cart navigation.');
  } finally {
    await browser.close();
  }
}

run().catch(error => { console.error(error); process.exitCode = 1; });
