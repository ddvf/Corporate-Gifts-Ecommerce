# Catalogue and journal

Serve the repository root using PHP and the MySQL setup in the main README. The site uses native browser modules and Sara's PHP endpoints. The delivered images are ready to serve. The image preparation script is optional.

| Page | Example |
| --- | --- |
| Category directory | `site/all-products.html` |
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

The brand name comes from Alqoud's catalogue and the database. The shared stylesheet matches Aqeela's design branch. Product names, prices and specifications are the database's sample records. Thirty product photos come from the supplier PDF and use Real-ESRGAN x4plus. The bamboo organiser is reconstructed from two catalogue photos. Both original angles can also be viewed with 4× super-resolution in quick view. Nine products use original illustrative images. The manifest records the source for each asset. Check the sample SKUs, colours and prices against the supplier list before accepting orders.

Product cards and quick view use the same Add to cart control. The session cart in `api/catalogue-cart.php` resolves active product IDs and totals from MySQL. The preview pages are `site/cart.html` and `site/checkout.html`. Checkout validates delivery details and displays an order review locally. It does not store customer details, place an order, or clear the cart. At integration, route `site/js/shopping.js` to Yousif’s cart API and connect the checkout review to the order endpoint.
