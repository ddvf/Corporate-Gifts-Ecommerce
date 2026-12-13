# AlQoud Corporate Gifts

This repository contains the PHP catalogue API and the AlQoud storefront. Open `site/index.html` through the local web server described below. Home links to the category directory, products and blog.

## Where to make changes

| Location | Purpose |
| --- | --- |
| `site/` | Public pages. `styles.css` defines the theme, `components.css` styles shared components, and `js/header.js` renders the shared header and footer. |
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
- PHP with PDO MySQL, mbstring and fileinfo enabled. Serve the project directory with a local web server that executes PHP files.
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

## Upgrading an existing shop

Apply outstanding migrations in order: [003 catalogue](migrations/003_catalogue.sql), [004 product photos](migrations/004_catalogue_photos.sql), [005 BHD unit prices](migrations/005_catalogue_prices.sql), [006 private order artwork](migrations/006_order_artwork.sql), [007 house catalogue](migrations/007_house_catalogue.sql), [008 clip-on work light](migrations/008_clip_on_work_light.sql), [009 AlQoud capitalisation](migrations/009_alqoud_capitalisation.sql) and [010 quote basket](migrations/010_quote_basket.sql). **If your database already has 009, import only 010 into the existing shop database.** Fresh installs use `schema.sql` and `seed.sql`.

The house catalogue adds AlQoud gift sets, original print designs and individual products (ALG-321 through ALG-566, including retired SKUs). The storefront now accepts quote requests only. Legacy monetary fields and old order records remain in MySQL for backwards compatibility. The public APIs, Pages data and shopping flow do not use them.

The homepage opens [the original catalogue PDF](site/assets/alqoud-gifts-catalogue.pdf). Supplier images are in `site/assets/supplier/`. The [image index](sources/catalogue/supplier-images.json) identifies each model’s source page and how its image was prepared. The 280 retail images in `site/assets/retail/` are generated product views based on the [supplied product descriptions](sources/catalogue/cleaned_product_image_prompts.json). Each product has a 1200 px detail image and 320 px and 640 px card versions.


If your installation is missing the users table, select the existing `shop` database in phpMyAdmin and import only [the users migration](migrations/001-create-users.sql). It adds the users table without replacing catalogue data, orders or reviews. Keep your existing `api/config.php`.

For older catalogue-only installations, apply [commerce](migrations/001_commerce_tables.sql) and [reviews and cart options](migrations/002_reviews_and_cart_options.sql) first, then import the users migration into `shop`. Back up your database before upgrading.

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
   - The original storefront and the 280 additional products
   - Supplier models and custom print items from QF CG V1
   - The full category directory, including packaging, badges, ID supplies and printed stationery
   - 5 published blog posts

**Important:** Importing `schema.sql` drops and recreates the project tables, including carts, orders and reviews. Running `seed.sql` replaces the sample catalogue data. Back up any data you need before importing these files.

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

## Commerce setup

The commerce APIs use PHP sessions for the visitor identity and store cart lines in MySQL. They use the same `api/config.php` PDO connection as the catalogue endpoints.

For a new local database, import `schema.sql` followed by `seed.sql` as described above. The schema creates the catalogue tables, users, product reviews and the commerce tables (`cart_items`, `quote_requests`, `quote_details`, `quote_items`, `contact_messages`, and `newsletter_subscribers`). **Importing `schema.sql` drops and recreates the project tables**, so use it only for a fresh development database or after backing up data. For an existing shop, follow the [upgrade instructions](#upgrading-an-existing-shop).

Open the pages through Apache, not by double-clicking the HTML files:

```text
http://localhost/Corporate-Gifts-Ecommerce/site/cart.html
http://localhost/Corporate-Gifts-Ecommerce/site/custom-branding.html
```

### Quote requests

Guests and signed-in customers can add gifts and choose quantities in the quote basket. Each line requires 50–65,535 units. A shared logo is optional. Each gift can use that logo, carry its own logo or stay unbranded. The separate Custom Branding form submits a single request without clearing the basket.

The server saves contact details, the requested delivery date and location, product snapshots, options, artwork and instructions in one transaction. It returns an AQ reference after committing. To find a request, join `quote_requests.id` to `quote_details.request_id` and `quote_items.request_id` and filter by `quote_details.reference`. The shared PNG or JPEG is in `quote_details.logo`. For lines marked `custom`, use `quote_items.logo`. These are private binary fields. Keep them out of the public site and exports.

Each file can be up to 2 MB. Set PHP’s `upload_max_filesize` to at least 2M. Size `post_max_size` and `max_file_uploads` for the largest set of logos you expect. For example, 24M and 11 files accommodate a shared logo plus ten overrides. Allow room in the web server request limit and MySQL packet size.

To enable sales notifications later, configure PHP’s mail transport and set the server environment variable `ALQOUD_QUOTE_EMAIL` to the sales inbox. Until then, staff should check the database. A missing address or failed mail handoff leaves `notified_at` empty. Enabling the address affects new requests only. A notification includes the reference, contact information and line summary. Artwork stays in MySQL.

### Commerce endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| `GET` | `api/reviews.php?product_id=8` | Read public reviews, count, average rating and the current reviewer’s display name if signed in. |
| `POST` | `api/reviews.php` | Submit JSON with `product_id`, `rating` and `comment`. The server uses the signed-in customer’s name. |
| `GET` | `api/cart.php` | Read the quote basket, total units and the basket `version` |
| `POST` | `api/cart.php` | Add `{ "product_id": 8, "quantity": 50 }` |
| `PUT` | `api/cart.php` | Replace a line quantity (50–65,535). Pass the same `option_ids` for configured lines. |
| `DELETE` | `api/cart.php` | Remove a product using `{ "product_id": 8 }` |
| `GET` | `api/quotes.php?mine=1` | List quote references for the signed-in customer |
| `POST` | `api/quotes.php` | Send a basket or Custom Branding request as multipart form data with optional artwork |
| `POST` | `api/contact.php` | Save `{ "name", "email", "phone", "message" }` |
| `POST` | `api/newsletter.php` | Subscribe `{ "email" }`; repeated email submissions are idempotent |

Both forms send `name`, `email`, `phone`, `company`, `delivery_location`, optional `required_date` and `message`, and an optional shared `logo`. The basket sends its reviewed `cart_version` and a JSON `items` array of `mode` and `instructions`, with optional `logo_0`, `logo_1` and so on for custom uploads. A stale basket returns HTTP 409. The single-item form supplies `product` and `quantity`. The former checkout URL redirects to the basket and the orders endpoint returns HTTP 410.

## AlQoud Signatures

`site/signatures.html` uses the shared navigation, product cards, Quick View and cart. Only this page loads the 3D box and Three.js 0.160.1 (MIT, bundled in `site/vendor/three`). Browsers without WebGL show a product photo.

The collection includes active products with a `QF-` SKU and a positive `Catalogue page` specification. The PHP site reads `api/signatures.php`. The Pages exporter verifies membership against public product details and writes `site/data/signatures.json`. No database changes are required.

Run `node tests/signatures.cjs` against PHP. Add `--pages` to test the local export or `--hosted` after deployment.

## GitHub Pages catalogue preview

The [public preview](https://ddvf.github.io/Corporate-Gifts-Ecommerce/) uses a static copy of the published catalogue and blog and simulates shopping in the visitor's tab. The PHP storefront on localhost and the live domain continues to call the PHP API. Its HTML does not include the Pages adapter.

Start the local PHP site with the current shop database. From the repository root, run:

```sh
python tools/export_pages.py --publish
```

The exporter reads the public API at `http://127.0.0.1:8080/api/`. Supply `--api-base URL` if it is running elsewhere. It follows every listing page, checks totals and images, and writes the static site to a sibling directory named `Corporate-Gifts-Ecommerce-pages-preview`.

Pages builds from `feature/sara-backend` at the repository root. The `_preview` Git submodule pins the public snapshot from `gh-pages`. Jekyll serves its files at their original paths. A normal clone can run PHP without initializing the submodule. The publish command requires Git push access and updates the snapshot and Sara's pin in one transaction. Concurrent edits to Sara's branch cause the push to stop safely. Run the command again to build on the latest commit.

For GitHub Desktop, run `python tools/export_pages.py --prepare-branch` from `main`, then push `gh-pages` first and `feature/sara-backend` second. Switch back to `main` afterwards. Omit both flags to build locally. With the browser-test dependencies installed, `node tests/pages-preview.cjs` checks the local artifact against PHP. Add `--hosted` to check the published site against the same source database.

Only visitor-facing catalogue and blog data are exported. The homepage loads a small summary. The preview keeps quote baskets, accounts, reviews and form confirmations in browser session storage. Quote submission is simulated and keeps only receipt metadata in the tab. The sign-in page also offers sample customer and dealer accounts. Dealer downloads use the public catalogue. Closing the tab ends the demo session. Quote requests, contact details, uploaded logos and credentials are never sent to the shop by the preview.

## Run the checks

Start the seeded PHP site first. From the repository root, `python tests/api_smoke.py` checks the API. It defaults to `http://127.0.0.1:8080`. For a different server, set `SHOP_BASE_URL` to the repository URL, including any subdirectory.

The browser check uses Node.js and Playwright as development tools. Run these commands in `tests/`:

```sh
pnpm install --frozen-lockfile
pnpm exec playwright install chromium
pnpm test
```

Use `pnpm run test:storefront` from `tests/` with `SHOP_BASE_URL` pointing to the seeded site with account pages. This checks the four forms while JavaScript loads, suggested gifts on every product, mobile product tabs and footer links.

With a disposable seeded database, set `SHOP_BASE_URL` to its local storefront and run `pnpm run test:commerce` from `tests/`. The full test needs the account pages, registration and login APIs, and the users table. It creates a test customer, quotes with artwork, review and newsletter signup. It checks pending edits and rejects a stale basket. Run `node tests/quote-basket.cjs` from the repository root for mobile and desktop multi-item tests. Add `--pages` to test the generated artifact or `--hosted` to test the published preview.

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
- The header loads the cart count, categories and product search suggestions. Newsletter signups go to `api/newsletter.php` on the PHP site.
- The company website, contact details and WhatsApp number are constants at the top of `header.js`. On screens narrower than 1360 px the WhatsApp link moves into the header so it stays clear of the shopping controls.
- Test page: `site/header-demo.html`.

## Accounts and reseller portal

For an existing database, import `migrations/001-create-users.sql` to add
accounts without rerunning the catalogue schema or deleting orders. Fresh
installs get the users table from `schema.sql`.

Open `site/login.html` to create a customer account and sign in. The account
page shows quote requests submitted while signed in. An authorised database operator
can promote an existing account to `dealer` by updating its `users.role`.
New registrations are always customers. Both the reseller portal and its PDF
downloads check the current role on the server. The PDFs are placeholders.

The account API uses the same PHP session as the quote basket. `register.php`, `login.php`
and `logout.php` accept POST JSON, and `me.php` and `dealer.php` accept GET.
Authentication responses use the existing `success`, `message`, and `data`
format. Contact messages submitted through `site/contactus.html` use the
existing commerce API and are stored in `contact_messages`.
