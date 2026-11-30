# Alqoud Corporate Gifts

This repository contains the PHP catalogue API and the Alqoud storefront. Open `site/index.html` through the local web server described below. Home links to the category directory, products and blog.

## Where to make changes

| Location | Purpose |
| --- | --- |
| `site/` | Public pages. `styles.css` defines the theme, `components.css` styles shared components, and `components.js` renders the header and footer. |
| `site/css/storefront.css` | Page layouts, product cards, quick view and animations. |
| `site/js/` | Page controllers and shared UI components, including `product-card.js`. |
| `site/assets/` | Local fonts in `fonts/` and images used by the storefront. Full-size product and blog photos live in `catalogue/`, with generated thumbnails in `catalogue/cards/`. |
| [`sources/catalogue/`](sources/catalogue/) | Supplier reference photos in `references/`. The `photos.json` index records PDF pages, image origins and preparation notes. |
| `api/` | PHP endpoints, PDO helpers and the database configuration example. |
| `schema.sql`, `seed.sql` | Database setup and sample data. Both are imported from the repository root. |
| `tools/` | Developer scripts for regenerating the seed data, processing catalogue photos and building thumbnails. |
| `tests/` | API smoke checks and browser layout regression checks. |
| `docs/` | [Storefront integration and photo workflow](docs/catalogue.md) and [API reference](docs/api.md). |

## Requirements

- XAMPP (or Laragon) with PHP and MySQL.
- A local web server configured to serve the project directory and execute PHP files.
- The storefront runs directly on PHP and MySQL.

## XAMPP Setup

1. Install XAMPP and open the XAMPP Control Panel.
2. Start **Apache** and **MySQL**.
3. Copy or clone this repository into a directory served by Apache, for example:
   - Windows: `C:\xampp\htdocs\Corporate-Gifts-Ecommerce`
   - macOS/Linux: `~/xampp/htdocs/Corporate-Gifts-Ecommerce`
4. Keep the `site` and `api` folders at the repository root. The API files are under `api/`; the front-end pages live under `site/`.
5. Open the following URL (adjust the path if your repository has a different name):

   `http://localhost/Corporate-Gifts-Ecommerce/api/categories.php`

   A JSON response means Apache and PHP are working.

## Create the Database and Import the Data

The database is named `shop`.

### phpMyAdmin

1. Open `http://localhost/phpmyadmin`.
2. Import `schema.sql`. It creates the `shop` database and the following catalogue tables:
   - `categories`
   - `brands`
   - `products`
   - `product_images`
   - `product_options`
   - `blog_posts`
3. Import `seed.sql` **after** `schema.sql`. It inserts:
   - 16 categories
   - 3 fictional brands
   - 40 sample products
   - 5 published blog posts

**Important:** Importing `schema.sql` drops and recreates the six catalogue tables. Running `seed.sql` replaces the sample catalogue data. Back up any data you need before importing these files.

### MySQL Command Line (Optional)

```bash
mysql -u root -p < schema.sql
mysql -u root -p shop < seed.sql
```

## Configure `api/config.php`

1. Copy `api/config.example.php` to `api/config.php`:

   ```bash
   cp api/config.example.php api/config.php
   ```

2. Open `api/config.php` and enter the MySQL credentials for your local machine.

   For a default XAMPP installation, use:

   ```php
   return [
       'host' => '127.0.0.1',
       'port' => 3306,
       'dbname' => 'shop',
       'username' => 'root',
       'password' => '',
       'charset' => 'utf8mb4',
   ];
   ```

   Use your own local credentials. Do not put real hosting or production passwords in this file or in the README.

3. **Never commit `api/config.php`.** The repository's `.gitignore` excludes the configuration file. `api/.htaccess` also denies direct HTTP access to the real configuration and to `db.php`.

4. `api/db.php` reads this configuration through PDO, uses prepared statements, and returns a generic JSON error if the configuration or database connection is invalid.

## Run the checks

Start the seeded PHP site first. From the repository root, `python tests/api_smoke.py` checks the API. It defaults to `http://127.0.0.1:8080`. For a different server, set `SHOP_BASE_URL` to the repository URL, including any subdirectory.

The browser check uses Node.js and Playwright as development tools. Run these commands in `tests/`:

```sh
pnpm install --frozen-lockfile
pnpm exec playwright install chromium
pnpm test
```

The browser tests follow links from Home to the catalogue and blog, verify the shared fonts and mobile menu, check image sizes at four viewport widths, open a full-resolution Quick View, and exercise quantity selection and cart navigation with a simulated cart endpoint. They use the same `SHOP_BASE_URL` as the API check. Set `CHROME_EXECUTABLE` to use an existing Chrome installation.

## Header & footer

The header, navigation, Reseller Portal mega menu, mobile drawer, footer and floating WhatsApp button come from one script, `site/js/header.js` (owner: Vivan). To use them on a page in `site/`, add these three things:

```html
<link rel="stylesheet" href="css/header.css">          <!-- in <head>, after styles.css -->

<div id="site-header"></div>   <!-- top of <body> -->
...
<div id="site-footer"></div>   <!-- end of <body> -->

<script src="js/header.js" defer></script>
```

- After adding an item to the cart, update the header count with `document.dispatchEvent(new Event('cart:updated'))` or `window.SiteHeader.refreshCartCount()`.
- The script calls `api/cart.php`, `api/brands.php`, `api/categories.php`, `api/products.php?search=` and `api/newsletter.php`. If any of them fail, it uses `site/js/mock-header-data.js` and logs a console warning.
- The company name, contact details and WhatsApp number are constants at the top of `header.js`.
- Test page: `site/header-demo.html`.
