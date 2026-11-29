# Catalogue and journal

Serve the repository root using PHP and the MySQL setup in the [setup guide](../README.md). The site uses native browser modules and Sara's PHP endpoints. The delivered images are ready to serve. The image preparation script is optional.

| Page | Example |
| --- | --- |
| Category directory | `site/all-products.html` |
| All products | `site/all-products.html?brand=vantage-mark&sort=price_asc` |
| Category | `site/category.html?slug=technology` |
| Journal | `site/blog.html` |
| Article | `site/blog-post.html?slug=welcome-kits-for-new-employees` |

To reuse a product card on another page under `site/`, load `styles.css` and the product-card rules from `css/storefront.css`. Import the component in a module script:

```js
import { ProductCard } from './js/product-card.js';
import { imageManifest } from './js/common.js';

const images = await imageManifest();
// product is an entry in the data array returned by api/products.php.
document.querySelector('#products').append(ProductCard(product, { images }));
```

The component links to `product.html?slug=` by default. Sayed's pages use `product-link.php` so that the preview works before the product team's page arrives. Once `site/product.html` exists, the same link opens the full detail page. Replace the `js/shell.js` module with Vivan's header and footer module when integrating the shared navigation. Both use the page mounts `#site-header` and `#site-footer`.

The site uses the Alqoud identity and Aqeela’s shared design tokens. Names, specifications and prices come from the sample product database.

## Bundled images

Keep `site/` and `api/` together when serving the clone, including in a subdirectory. Files in `site/assets/catalogue/` and `site/assets/catalogue/cards/` are ordinary Git files. The PDF, local image tools and drive paths are used only when editing the photography. Teammates can use a product, category or blog API image path directly from a page in `site/`.

Cards use 320- and 640-pixel WebPs and let the browser choose a size for its viewport and pixel density. Quick view and article pages load the larger image. To refresh card sizes after changing photography, run `python tools/build-image-previews.py` with Pillow installed and commit the resulting images and manifest.

Product-card frames in `css/storefront.css` define the square display area. The image manifest’s width and height describe the source file. For an alternate catalogue photo, update the corresponding `gallery` entry in the manifest. Run `python prepare-catalogue-images.py --help` from `tools/` for the PDF, scratch directory and upscaler options.

## Quick-view images

The manifest at `site/assets/catalogue-manifest.json` records supplier PDF page and image references, gallery views, and suggested logo positions. Reconstructed products include a **Catalogue photo** view of the actual embedded image, enlarged using Real-ESRGAN x4plus. **Unprinted view** removes the example artwork to show the blank item. Products without a matching PDF photo are labelled as illustrations. Known differences between a sample listing and its supplier example appear in quick view.

A placement guide uses percentages of the square primary image, in the order centre X, centre Y, width, height, and optional clockwise rotation. Its caption identifies the suggested surface. Update the coordinates when replacing the primary image. Guides are illustrative. The custom branding and upload tool belongs to Yousif.

## Cart handoff

The header, footer and product links target `site/cart.html`, which Yousif owns with checkout and their APIs. The catalogue uses a HEAD request on a normal click to show a brief availability message while the page is pending. Once that file is served, the same link opens it. No cart data is read or written by these pages.
