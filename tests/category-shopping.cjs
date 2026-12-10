const assert = require('node:assert/strict');

// Leave the item in the cart so the caller can continue to checkout.
module.exports = async function shopFromCategory(page, site) {
  await page.goto(new URL('all-products.html', site).href);
  const chips = page.getByRole('group', { name: 'Filter products by category' });
  await chips.getByRole('button', { name: 'More categories' }).click();
  const safety = chips.getByRole('button', { name: 'Safety & tools', exact: true });
  await safety.click();
  const slug = 'safety-gear-and-utility-tools';
  assert.equal(new URL(page.url()).searchParams.get('category'), slug);
  assert.equal(await safety.getAttribute('aria-pressed'), 'true');
  assert(await page.locator('.directory-body').isHidden());

  const next = page.locator('#pagination').getByRole('button', { name: 'Next' });
  await next.click();
  await page.waitForFunction(() => document.querySelector('#product-grid')?.getAttribute('aria-busy') === 'false');
  assert.equal(new URL(page.url()).searchParams.get('page'), '2');
  const expected = await page.evaluate(async category => {
    const { api } = await import('./js/common.js');
    return (await api('products.php', { category, page: 2, per_page: 12 })).data.map(item => item.slug);
  }, slug);
  const cards = page.locator('#product-grid .product-card');
  assert.deepEqual(await cards.evaluateAll(nodes => nodes.map(n => n.dataset.productSlug)), expected);

  const card = cards.first();
  const name = await card.locator('h3 a').textContent();
  await card.locator('input[name=quantity]').fill('75');
  await card.getByRole('button', { name: 'Add to cart' }).click();
  const line = page.locator('.cart-line').filter({ hasText: name }).first();
  await line.waitFor();
  assert.equal(await line.locator('.qty').inputValue(), '75');
};
