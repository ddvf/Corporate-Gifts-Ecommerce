// Run on a disposable PHP shop, --pages for the local export, or --hosted for the Pages demo.
const assert = require('node:assert/strict');
const { chromium } = require('playwright');
const path = require('node:path');
const pages = process.argv.includes('--pages');
const preview = pages || process.argv.includes('--hosted');
const prefix = '/Corporate-Gifts-Ecommerce/';
const root = preview ? 'https://ddvf.github.io' + prefix : process.env.SHOP_BASE_URL + '/';
if (!preview && !process.env.SHOP_BASE_URL) throw Error('Set SHOP_BASE_URL to a disposable test shop.');
const logo = { name: 'shared.png', mimeType: 'image/png', buffer: Buffer.from('iVBORw0KGgoAAAANSUhEUgAAABgAAAAICAIAAABsw6g0AAAAG0lEQVR4nGMUCXBjoAZgooopDKMGEQMGX2ADAJbhALrNLP3mAAAAAElFTkSuQmCC', 'base64') };
const otherLogo = { ...logo, name: 'other.png', buffer: Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=', 'base64') };

async function test(browser, width) {
  const mobile = width < 900;
  const page = await browser.newPage({ viewport: { width, height: 810 }, isMobile: mobile, hasTouch: mobile, reducedMotion: 'reduce' });
  page.setDefaultTimeout(13000);
  const errors = [];
  page.on('pageerror', error => errors.push(error.message));
  if (pages) await page.route('https://ddvf.github.io/**', route => {
    const url = new URL(route.request().url());
    assert(url.pathname.startsWith(prefix));
    const artifact = path.resolve(__dirname, '..') + '-pages-preview';
    const file = path.resolve(artifact, decodeURIComponent(url.pathname.slice(prefix.length)));
    assert(file.startsWith(artifact + path.sep));
    return route.fulfill({ path: file });
  });
  if (preview) page.on('request', r => {
    if (/\.php\b/.test(r.url()) || !['GET', 'HEAD'].includes(r.method())) errors.push(r.url());
  });
  const check = async () => {
    assert(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth), 'Overflow at ' + width);
    assert.doesNotMatch(await page.locator('body').innerText(), /BHD|subtotal|checkout|payment|pay on delivery|add to cart/i);
  };
  const tap = locator => mobile ? locator.tap() : locator.click();
  const lines = page.locator('.cart-line');
  await page.goto(root + 'site/checkout.html');
  await page.locator('#cart-items').getByText(/empty/).waitFor();
  assert(page.url().endsWith('cart.html'));
  for (let i = 0; i < 3; i++) {
    await tap(page.locator('.add-gifts'));
    const cards = page.locator('#product-grid .product-card');
    await cards.nth(i).waitFor();
    if (mobile) assert.equal((await cards.first().boundingBox()).y, (await cards.nth(1).boundingBox()).y);
    await check();
    await tap(cards.nth(i).locator('.buy-button'));
    await lines.nth(i).waitFor();
  }
  const first = lines.first();
  await tap(first.locator('.quote-stepper button').last());
  await page.getByText('151 units').waitFor();
  await tap(first.locator('.quote-stepper button').first());
  await page.getByText('150 units').waitFor();
  await first.locator('.qty').fill('49');
  assert.equal(await first.locator('.qty').evaluate(el => el.checkValidity()), false);
  await first.locator('.qty').fill('75');
  await first.locator('.qty').blur();
  await page.getByText('175 units').waitFor();
  await page.locator('#logo').setInputFiles(logo);
  await page.locator('#artwork-thumb').waitFor();
  await lines.nth(1).locator('.logo-mode').selectOption('custom');
  await lines.nth(1).locator('.instructions').fill('Front, centred');
  await lines.nth(2).locator('.logo-mode').selectOption('none');
  for (const [key, value] of Object.entries({name:'Guest Visitor', company:'Example', phone:'5550100',
      email:'guest@example.test', delivery_location:'Manama', required_date:'2035-05-05', message:'Sample note'})) {
    await page.locator('#quote-form [name=' + key + ']').fill(value);
  }
  const send = page.locator('#quote-form [type=submit]');
  await tap(send);
  assert.equal(await lines.nth(1).locator('.item-logo').evaluate(el => el.validity.valueMissing), true);
  await lines.nth(1).locator('.item-logo').setInputFiles({ ...logo, buffer: Buffer.from('broken') });
  await tap(send);
  await page.locator('#status').getByText(/valid PNG/).waitFor();
  assert.equal(await lines.count(), 3);
  await lines.nth(1).locator('.item-logo').setInputFiles(otherLogo);
  await check();
  if (process.env.QUOTE_SCREENSHOTS) await page.screenshot({ path: path.join(process.env.QUOTE_SCREENSHOTS,'basket-' + width + '.jpg'),fullPage:true });
  await tap(send);
  await page.locator('.quote-reference').waitFor();
  assert.match(await page.locator('.quote-reference').innerText(), /AQ-/);
  assert.match(await page.locator('.quote-receipt').innerText(), preview ? /Nothing was sent/ : /in touch shortly/);
  await check();
  await page.goto(root + 'site/cart.html');
  await page.locator('#cart-items').getByText(/empty/).waitFor();
  assert.deepEqual(errors, []);
  console.log(width, 'px, three gifts, 175 units, shared, custom, no logo and receipt passed.');
  await page.close();
}

(async () => {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE });
  try { for (const width of [390, 320, 1280]) await test(browser, width); }
  finally { await browser.close(); }
})().catch(error => { console.error(error); process.exitCode = 1; });
