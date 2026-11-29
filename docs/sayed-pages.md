# Catalogue and journal

Serve the repository root using PHP and the MySQL setup in the main README. The site uses native browser modules and Sara's PHP endpoints. The delivered images are ready to serve. The image preparation script is optional.

| Page | Example |
| --- | --- |
| All products | `site/all-products.html?brand=vantage-mark&sort=price_asc` |
| Category | `site/category.html?slug=technology` |
| Journal | `site/blog.html` |
| Article | `site/blog-post.html?slug=welcome-kits-for-new-employees` |

To reuse a product card on another page under `site/`, load `styles.css` and the product-card rules from `css/sayed.css`. Import the component in a module script:

```js
import { ProductCard } from './js/product-card.js';
import { imageManifest } from './js/common.js';

const images = await imageManifest();
// product is an entry in the data array returned by api/products.php.
document.querySelector('#products').append(ProductCard(product, { images }));
```

The component links to `product.html?slug=` by default. Sayed's pages use `product-link.php` so that the preview works before the product team's page arrives. Once `site/product.html` exists, the same link opens the full detail page. Replace the `js/shell.js` module with Vivan's header and footer module when integrating the shared navigation. Both use the page mounts `#site-header` and `#site-footer`.

The brand name comes from Alqoud's catalogue and the database. The shared stylesheet matches Aqeela's design branch. Product names, prices and specifications are the database's sample records. Photo references include a catalogue page, while original renders are labelled as studio illustrations. Confirm the image-to-SKU matches and prices before using the sample catalogue for orders.
