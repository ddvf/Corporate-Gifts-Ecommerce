const assert = require('node:assert/strict');
const { chromium } = require('playwright');

const root = (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080').replace(/\/+$/, '');
const category = root + '/site/category.html?slug=technology';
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
      assert.equal(route.request().method(), 'POST');
      requests.push(route.request().postDataJSON());
      return apiReady ? route.fulfill({ status: 201, json: { success: true } }) : route.fulfill({ status: 404 });
    });

    await page.goto(category);
    const card = page.locator('.product-card').first();
    const field = card.getByRole('spinbutton');
    const add = card.getByRole('button', { name: 'Add to cart', exact: true });
    const dialog = page.getByRole('dialog');
    const slug = await card.getAttribute('data-product-slug');
    const product = await (await page.request.get(root + '/api/product.php', { params: { slug } })).json();
    assert.equal(await field.inputValue(), '1');
    for (const invalid of ['0', '1.5', '']) {
      await field.fill(invalid);
      await add.click();
      assert.equal(await field.evaluate(input => input.matches(':invalid')), true);
    }
    await field.fill('4');
    await add.click();
    await page.getByText('The cart is coming soon.', { exact: true }).waitFor();
    assert.deepEqual(requests, []);

    await card.getByRole('button', { name: /Quick view/ }).click();
    const modalField = dialog.getByRole('spinbutton');
    assert.equal(await modalField.inputValue(), '4');
    pageReady = true;
    await modalField.fill('7');
    await modalField.press('Enter');
    await dialog.getByText('The cart is coming soon.', { exact: true }).waitFor();
    assert.equal(page.url(), category);
    assert.deepEqual(requests, [{ product_id: product.data.id, quantity: 7 }]);
    await page.keyboard.press('Escape');
    assert.equal(await field.inputValue(), '7');

    apiReady = true;
    await Promise.all([page.waitForURL(cart), add.click()]);
    assert.deepEqual(requests[1], { product_id: product.data.id, quantity: 7 });

    await page.goto(category);
    await card.getByRole('button', { name: /Quick view/ }).click();
    await modalField.fill('2');
    await Promise.all([page.waitForURL(cart), dialog.getByRole('button', { name: 'Add to cart' }).click()]);
    assert.deepEqual(requests[2], { product_id: product.data.id, quantity: 2 });

    await page.goto(category);
    await Promise.all([page.waitForURL(cart), page.locator('#site-header').getByRole('link', { name: 'Cart', exact: true }).click()]);
    assert.equal(requests.length, 3);
    console.log('Passed quantity validation, card and Quick View handoff, pending-cart feedback and automatic cart navigation.');
  } finally {
    await browser.close();
  }
}

run().catch(error => { console.error(error); process.exitCode = 1; });
