# Catalogue and journal

Serve the repository root using PHP and the MySQL setup in the [setup guide](../README.md). The site uses native browser modules and Sara's PHP endpoints. The delivered images are ready to serve. The image preparation script is optional.

| Page | Example |
| --- | --- |
| Home | `site/index.html` |
| Category directory | `site/all-products.html` |
| All products | `site/all-products.html?brand=vantage-mark&sort=price_asc` |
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

The component links to `product.html?slug=` by default. Sayed's pages use `product-link.php` so that the preview works before the product team's page arrives. Once `site/product.html` exists, the same link opens the full detail page. All pages mount the shared header and footer from `site/components.js` at `#site-header` and `#site-footer`. `site/js/shell.js` handles navigation to team pages that are still in development.

The site uses the Alqoud identity and Aqeela’s shared design tokens, with Fraunces headings and Manrope body text bundled under `site/assets/fonts/`. Names, specifications and prices come from the sample product database.

## Bundled images

Keep `site/` and `api/` together when serving the clone, including in a subdirectory. Files in `site/assets/catalogue/` and `site/assets/catalogue/cards/` are ordinary Git files. The PDF, local image tools and drive paths are used only when editing the photography. Teammates can use a product, category or blog API image path directly from a page in `site/`.

Cards use 320- and 640-pixel WebPs and let the browser choose a size for its viewport and pixel density. Quick view and article pages load the larger image. To refresh card sizes after changing photography, run `python tools/build-image-previews.py` with Pillow installed and commit the resulting images and manifest.

Product-card frames in `css/storefront.css` define the square display area. The image manifest’s width and height describe the source file. Run `python prepare-catalogue-images.py --help` from `tools/` for the PDF, scratch directory and upscaler options.

## Quick-view images

Quick View opens the full-size `image` from `site/assets/catalogue-manifest.json`. When a product has another angle, put the primary image first in its `gallery`, followed by the extra view with a label such as **Inside** or **In use**. Products with a single view need only the primary image.

For a supplier match or a photo rebuild, look up the image’s repository-relative path in [the source index](../sources/catalogue/photos.json). Each entry records the image’s origin and any available supplier notes. PDF-derived images include the page and embedded image identifier used by `tools/prepare-catalogue-images.py`. Reference copies live in [`sources/catalogue/references/`](../sources/catalogue/references/).

## Cart handoff

Product cards and Quick View use `site/js/cart-handoff.js`. Each product starts at 50 units. Shoppers can type any whole quantity of 50 or more or adjust it one unit at a time. **Add to cart** checks that `site/cart.html` is available and posts JSON to `api/cart.php` using the visitor’s PHP session. Choosing 75 units of product 12 sends `{"product_id": 12, "quantity": 75}`. A successful HTTP response with `{"success": true}` or a 204 response opens the cart. The header **Cart** link opens the page directly.

Yousif owns the cart page and API. When implementing the cart, enforce the same per-product minimum on the server for additions and quantity updates, and allow shoppers to remove an entire line. A missing page or endpoint shows a coming-soon message on the current page. API errors leave the shopper there and display the returned message.
