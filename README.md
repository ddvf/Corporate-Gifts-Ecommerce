# Alqoud Gifts Catalogue API

Backend implementation for the Alqoud corporate-gifts website, including the product catalogue, commerce endpoints, and cart, checkout, and custom-branding pages.

## Requirements

- XAMPP (or Laragon) with PHP and MySQL.
- A local web server configured to serve the project directory and execute PHP files.
- No Node.js is required.

## XAMPP Setup

1. Install XAMPP and open the XAMPP Control Panel.
2. Start **Apache** and **MySQL**.
3. Copy or clone this repository into a directory served by Apache, for example:
   - Windows: `C:\xampp\htdocs\Corporate-Gifts-Ecommerce`
   - macOS/Linux: `~/xampp/htdocs/Corporate-Gifts-Ecommerce`
4. Keep the `site` and `api` folders at the repository root. The API files are under `api/`; the front-end pages will live under `site/`.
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

## Yousif's Commerce Setup

The commerce APIs use PHP sessions for the visitor identity and store cart lines in MySQL. They use the same `api/config.php` PDO connection as the catalogue endpoints.

For a new local database, import `schema.sql` followed by `seed.sql` as described above. The schema creates the six catalogue tables and the commerce tables (`cart_items`, `orders`, `order_items`, `quote_requests`, `contact_messages`, and `newsletter_subscribers`). **Importing `schema.sql` drops and recreates the project tables**, so use it only for a fresh development database or after backing up data. If the catalogue already exists and you need to retain its data, apply `migrations/001_commerce_tables.sql` instead; it creates the commerce tables without dropping existing data.

Open the pages through Apache, not by double-clicking the HTML files:

```text
http://localhost/Corporate-Gifts-Ecommerce/site/cart.html
http://localhost/Corporate-Gifts-Ecommerce/site/checkout.html
http://localhost/Corporate-Gifts-Ecommerce/site/custom-branding.html
```

The quote endpoint accepts an optional `logo` upload. It validates the actual PNG/JPG MIME type, image contents, and 2 MB limit, then stores a randomized filename under `api/uploads/logos/`. The upload directory denies script execution. Set PHP's `post_max_size` to at least `3M` so a 2 MB file plus multipart form fields can reach the endpoint.

### Commerce endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| `GET` | `api/cart.php` | Read the session cart and server-calculated BHD totals |
| `POST` | `api/cart.php` | Add `{ "product_id": 8, "quantity": 2 }` |
| `PUT` | `api/cart.php` | Replace a line quantity using the same JSON fields |
| `DELETE` | `api/cart.php` | Remove a product using `{ "product_id": 8 }` |
| `POST` | `api/orders.php` | Checkout with `{ "name", "phone", "address", "notes" }`; creates order and items transactionally, sets pay-on-delivery, and empties cart |
| `GET` | `api/orders.php?mine=1` | List orders for the signed-in `$_SESSION['user_id']` (provided by the account API) |
| `POST` | `api/quotes.php` | Accept quote fields; supports `multipart/form-data` with optional PNG/JPG `logo` |
| `POST` | `api/contact.php` | Save `{ "name", "email", "phone", "message" }` |
| `POST` | `api/newsletter.php` | Subscribe `{ "email" }`; repeated email submissions are idempotent |

All mutation endpoints accept JSON except quote requests, which use `multipart/form-data` for the optional file. API responses use `{ "success", "message", "data" }`; invalid input returns 400, missing products 404, empty checkout 422, and unauthenticated order history 401.

## API Conventions

- Base URL used in the examples:

  `http://localhost/Corporate-Gifts-Ecommerce/api/`

- Catalogue and blog endpoints use GET. Commerce methods are listed above; unsupported methods return HTTP 405 with JSON.
- Successful responses use `success: true`, `message: "OK"`, and `data`. List endpoints also include `meta`.
- Error responses use `success: false` and a message.
- Common HTTP status codes:
   - `400` – Invalid input.
   - `404` – Resource not found, including an out-of-range page.
   - `405` – Method not allowed.
   - `500` – Server or database configuration error.
- Prices are returned as strings with three decimal places, and the currency is `BHD`.
- The JSON responses below are illustrative examples. Actual IDs, product counts, and returned records may vary depending on the database contents.

## Endpoints

### 1. Categories

**Endpoint:** `GET api/categories.php`

Returns every category with its active product count.

Example URL:

```text
http://localhost/Corporate-Gifts-Ecommerce/api/categories.php
```

Example response:

```json
{
  "success": true,
  "message": "OK",
  "data": [
    {
      "id": 1,
      "name": "Eco-friendly and Sustainable Gifts",
      "slug": "eco-friendly-and-sustainable-gifts",
      "description": "Reusable and lower-waste gifts for teams that want practical merchandise.",
      "image": "images/categories/eco-friendly-and-sustainable-gifts.jpg",
      "sort_order": 1,
      "product_count": 3
    }
  ]
}
```

### 2. Brands

**Endpoint:** `GET api/brands.php`

Returns every brand with its active product count.

Example URL:

```text
http://localhost/Corporate-Gifts-Ecommerce/api/brands.php
```

Example response:

```json
{
  "success": true,
  "message": "OK",
  "data": [
    {
      "id": 1,
      "name": "Alder & Co",
      "slug": "alder-and-co",
      "description": "Fictional house brand for desk, drinkware and gift sets used in this sample shop.",
      "logo": "images/brands/alder-and-co.png",
      "sort_order": 1,
      "product_count": 15
    }
  ]
}
```

### 3. Products

**Endpoint:** `GET api/products.php`

Returns products with support for filtering, searching, sorting, and pagination.

**Parameters:**

| Parameter | Default | Accepted values / limits |
|---|---|---|
| `category` | None | Category ID or slug; unknown values return 404 |
| `brand` | None | Brand slug, comma-separated slugs, or repeated `brand[]=` values (maximum 10) |
| `search` | None | Up to 100 characters; matches name, short description, SKU, category name, and brand name |
| `sort` | `newest` | `newest` / `new`, `price_asc`, `price_desc`, and common hyphenated aliases |
| `page` | 1 | Integer from 1 to 10000; a page after the last page returns 404 |
| `per_page` | 12 | Integer from 1 to 48 |
| `new` | Absent | `1` for new arrivals only; `0` or absent for all products |

**Example URLs:**

```text
http://localhost/Corporate-Gifts-Ecommerce/api/products.php?category=technology&sort=price_asc&page=1&per_page=12

http://localhost/Corporate-Gifts-Ecommerce/api/products.php?brand=alder-and-co,vantage-mark&search=pad&new=1

http://localhost/Corporate-Gifts-Ecommerce/api/products.php?page=999
```

Example successful response (abridged to one product):

```json
{
  "success": true,
  "message": "OK",
  "data": [
    {
      "id": 8,
      "name": "Matte Steel Bottle",
      "slug": "matte-steel-bottle",
      "sku": "ALG-008",
      "short_description": "A double-wall steel bottle for daily use in the office or on the move.",
      "price": "5.500",
      "currency": "BHD",
      "is_new": true,
      "image": "images/products/matte-steel-bottle-1.jpg",
      "category": {
        "name": "Drinkware and Tableware",
        "slug": "drinkware-and-tableware"
      },
      "brand": {
        "name": "Alder & Co",
        "slug": "alder-and-co"
      },
      "created_at": "2026-10-24 09:00:00"
    }
  ],
  "meta": {
    "page": 1,
    "per_page": 12,
    "total": 40,
    "total_pages": 4,
    "filters": {
      "category": null,
      "brand": [],
      "search": null,
      "sort": "newest",
      "new": false
    }
  }
}
```

Example out-of-range response (HTTP 404):

```json
{
  "success": false,
  "message": "Page not found.",
  "meta": {
    "page": 999,
    "per_page": 12,
    "total": 40,
    "total_pages": 4,
    "filters": {
      "category": null,
      "brand": [],
      "search": null,
      "sort": "newest",
      "new": false
    }
  }
}
```

An empty filtered result is still a successful response with an empty `data` array, `total: 0`, and `total_pages: 0`.

### 4. Product Detail

**Endpoint:** `GET api/product.php?slug=`

Parameter: `slug` (required, lowercase hyphenated slug, maximum 180 characters).

Returns detailed information about a product, including:

- Product description.
- Product specifications and parsed specification items.
- Image gallery.
- Grouped product options.
- Up to four related products from the same category.

Example URL:

```text
http://localhost/Corporate-Gifts-Ecommerce/api/product.php?slug=matte-steel-bottle
```

Example response (abridged):

```json
{
  "success": true,
  "message": "OK",
  "data": {
    "id": 8,
    "name": "Matte Steel Bottle",
    "slug": "matte-steel-bottle",
    "sku": "ALG-008",
    "short_description": "A double-wall steel bottle for daily use in the office or on the move.",
    "price": "5.500",
    "currency": "BHD",
    "is_new": true,
    "image": "images/products/matte-steel-bottle-1.jpg",
    "category": {
      "name": "Drinkware and Tableware",
      "slug": "drinkware-and-tableware"
    },
    "brand": {
      "name": "Alder & Co",
      "slug": "alder-and-co"
    },
    "created_at": "2026-10-24 09:00:00",
    "description": "The Matte Steel Bottle is the core drinkware piece in the sample shop.",
    "specifications": "Material: Stainless steel\nWall: Double wall",
    "specification_items": [
      {
        "label": "Material",
        "value": "Stainless steel"
      },
      {
        "label": "Wall",
        "value": "Double wall"
      }
    ],
    "images": [
      {
        "id": 15,
        "path": "images/products/matte-steel-bottle-1.jpg",
        "alt": "Matte Steel Bottle, main view",
        "sort_order": 0,
        "is_primary": true
      }
    ],
    "options": [
      {
        "name": "Colour",
        "values": [
          {
            "id": 1,
            "value": "Matte Black"
          },
          {
            "id": 2,
            "value": "Steel"
          },
          {
            "id": 3,
            "value": "Sage"
          }
        ]
      }
    ],
    "related": []
  }
}
```

### 5. Blog List

**Endpoint:** `GET api/blog.php`

Returns published blog posts with pagination.

**Parameters:**

| Parameter | Default | Accepted values / limits |
|---|---|---|
| `page` | 1 | Integer from 1 to 10000; a page after the last page returns 404 |
| `per_page` | 6 | Integer from 1 to 24 |

Example URL:

```text
http://localhost/Corporate-Gifts-Ecommerce/api/blog.php?page=1&per_page=6
```

Example response (abridged to one post):

```json
{
  "success": true,
  "message": "OK",
  "data": [
    {
      "id": 5,
      "title": "Welcome kits for new employees",
      "slug": "welcome-kits-for-new-employees",
      "excerpt": "A practical first-week kit is more welcome than a single novelty item.",
      "image": "images/blog/welcome-kits.jpg",
      "author": "Alqoud Gifts",
      "published_at": "2026-11-22 09:00:00"
    }
  ],
  "meta": {
    "page": 1,
    "per_page": 6,
    "total": 5,
    "total_pages": 1
  }
}
```

Example out-of-range response (HTTP 404):

```json
{
  "success": false,
  "message": "Page not found.",
  "meta": {
    "page": 999,
    "per_page": 6,
    "total": 5,
    "total_pages": 1
  }
}
```

### 6. Blog Post Detail

**Endpoint:** `GET api/blog-post.php?slug=`

Parameter: `slug` (required, lowercase hyphenated slug, maximum 180 characters).

Only published posts are returned.

Example URL:

```text
http://localhost/Corporate-Gifts-Ecommerce/api/blog-post.php?slug=a-simple-guide-to-logo-placement
```

Example response (abridged):

```json
{
  "success": true,
  "message": "OK",
  "data": {
    "id": 4,
    "title": "A simple guide to logo placement",
    "slug": "a-simple-guide-to-logo-placement",
    "excerpt": "Where a mark should sit on bottles, shirts, notebooks and small giveaways.",
    "content": "One clear mark is better than four faint ones.",
    "image": "images/blog/logo-placement.jpg",
    "author": "Alqoud Gifts",
    "published_at": "2026-11-18 09:00:00"
  }
}
```

## Verification Status

The database schema and sample data have been successfully imported into MySQL using XAMPP.

All six PHP API endpoints have been tested using the browser and Postman and are working as expected:

- Categories
- Brands
- Products, including filtering, sorting, searching, and pagination
- Product details
- Blog posts
- Individual blog post details

Error handling and input validation have also been tested. The API successfully connects to the database and returns the expected JSON responses.
