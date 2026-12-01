const assert = require('node:assert/strict');
const { chromium } = require('playwright');

const root = (process.env.SHOP_BASE_URL || 'http://127.0.0.1:8080').replace(/\/+$/, '');

async function run() {
  const browser = await chromium.launch({ executablePath: process.env.CHROME_EXECUTABLE || undefined });
  try {
    const page = await browser.newPage();
    await page.goto(root + '/site/index.html');
    const paths = new Set(['assets/mark.svg', 'assets/image-pending.svg']);
    const manifest = await (await page.request.get(root + '/site/assets/catalogue-manifest.json')).json();
    for (const item of Object.values(manifest)) {
      paths.add(item.image);
      paths.add(item.preview.src);
      for (const candidate of item.preview.srcset.split(',')) paths.add(candidate.trim().split(/\s+/)[0]);
      for (const photo of item.gallery || []) paths.add(photo.image);
    }

    async function rows(endpoint) {
      const response = await page.request.get(root + '/api/' + endpoint);
      assert(response.ok(), 'API request failed: ' + endpoint);
      const payload = await response.json();
      assert.equal(payload.success, true);
      return payload.data;
    }
    for (const row of await rows('categories.php')) paths.add(row.image);
    for (const row of await rows('brands.php')) paths.add(row.logo);
    for (const post of await rows('blog.php?per_page=24')) paths.add(post.image);
    for (const product of await rows('products.php?per_page=48')) {
      paths.add(product.image);
      const detail = await rows('product.php?slug=' + encodeURIComponent(product.slug));
      for (const photo of detail.images) paths.add(photo.path);
    }
    const files = [...paths];
    for (let start = 0; start < files.length; start += 8) {
      const batch = files.slice(start, start + 8);
      await page.evaluate(async filenames => {
        await Promise.all(filenames.map(async name => {
          if (!name) throw new Error('A seeded item has an empty image path');
          const url = new URL(name, document.baseURI);
          if (url.origin !== location.origin) throw new Error('External image: ' + name);
          const img = new Image();
          img.src = url.href;
          try { await img.decode(); } catch { throw new Error('Could not decode ' + name); }
          if (!img.naturalWidth || !img.naturalHeight) throw new Error('Empty image: ' + name);
        }));
      }, batch);
    }
    console.log('Decoded all ' + files.length + ' distinct image URLs from the seeded APIs, manifest and site icons.');
  } finally { await browser.close(); }
}
run().catch(error => { console.error(error); process.exitCode = 1; });
