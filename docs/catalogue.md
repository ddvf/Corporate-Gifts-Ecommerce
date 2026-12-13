# Catalogue and journal

Serve the repository root using PHP and the MySQL setup in the [setup guide](../README.md). The site uses native browser modules and Sara's PHP endpoints. The delivered images are ready to serve. The image preparation script is optional.

| Page | Example |
| --- | --- |
| Home | `site/index.html` |
| Category directory | `site/all-products.html` |
| All products | `site/all-products.html?sort=name_asc#catalogue` |
| Category | `site/category.html?slug=technology` |
| Journal | `site/blog.html` |
| Article | `site/blog-post.html?slug=welcome-kits-for-new-employees` |

To reuse a product card on another page under `site/`, load `styles.css`, `components.css` and `css/storefront.css` in that order. Import the component in a module script:

```js
import { ProductCard } from './js/product-card.js';
import { imageManifest } from './js/common.js';

const images = await imageManifest();
// product is an entry in the data array returned by api/products.php.
document.querySelector('#products').append(ProductCard(product, { images }));
```

Catalogue links open the shared product page by slug. Product details include the gallery, reviews and product options. All storefront pages mount the shared header and footer using `site/js/header.js` and `site/css/header.css`.

The site uses the AlQoud identity and Aqeela’s shared design tokens, with Fraunces headings and Manrope body text bundled under `site/assets/fonts/`. The storefront reads prices from the catalogue database. All seeded products have BHD unit prices and can be purchased in quantities of 50 or more. Supplier listings link to the matching page in the original PDF.

## Bundled images

Keep `site/` and `api/` together when serving the clone, including in a subdirectory. Files in `site/assets/catalogue/` and `site/assets/catalogue/cards/` are ordinary Git files. The PDF, local image tools and drive paths are used only when editing the photography. Teammates can use a product, category or blog API image path directly from a page in `site/`.

Cards use 320- and 640-pixel WebPs and let the browser choose a size for its viewport and pixel density. Quick view and article pages load the larger image. To refresh card sizes after changing photography, run `python tools/build-image-previews.py` with Pillow installed and commit the resulting images and manifest.

Product-card frames in `css/storefront.css` define the square display area. The image manifest’s width and height describe the source file. Run `python prepare-catalogue-images.py --help` from `tools/` for the PDF, scratch directory and upscaler options.

## Quick-view images

Quick View opens the full-size product image. The original collection uses `site/assets/catalogue-manifest.json` for additional angles. When a product has another angle, put the primary image first in its `gallery`, followed by the extra view with a label such as **Inside** or **In use**. The supplier and retail collections use the primary image path returned by the API or Pages data.

The [original product photo index](../sources/catalogue/photos.json) records the first 40 products and their [reference images](../sources/catalogue/references/). For products with a QF model number, use the [supplier photo index](../sources/catalogue/supplier-images.json) to find the original catalogue page, image identifier and preparation method. For retail SKUs ALG-041 through ALG-320, the [product descriptions](../sources/catalogue/cleaned_product_image_prompts.json) are the references for the generated studio views.

## Quote basket

Product cards and Quick View use `site/js/cart-handoff.js`. Each product starts at 50 units. Shoppers can type any whole quantity of 50 or more or adjust it one unit at a time. **Add to quote** checks that `site/cart.html` is available and posts JSON to `api/cart.php` using the visitor’s PHP session. Choosing 75 units of product 12 sends `{"product_id": 12, "quantity": 75}`. A successful HTTP response with `{"success": true}` or a 204 response opens the quote basket. The header **Quote basket** link opens the page directly.

The cart API accepts whole quantities of 50–65,535 per line. Product details pass selected option IDs. The basket displays those selections and preserves them with the quote. Its header badge shows the number of lines. The basket itself shows total units. See [quote requests](../README.md#quote-requests) for artwork, storage and email setup.
