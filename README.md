# Alqoud Gifts Catalogue API

Sara's backend for the corporate-gifts site: a MySQL catalogue and six PHP endpoints that return JSON. The project uses PHP and MySQL with plain HTML, CSS, and JavaScript on the front end.

## Requirements

- XAMPP (or Laragon) with PHP and MySQL.
- A local web server that can run PHP files from the repository's parent directory.
- No Node.js is required.

## XAMPP setup

1. Install XAMPP and open the XAMPP Control Panel.
2. Start **Apache** and **MySQL**.
3. Copy or clone this repository into a directory served by Apache, for example `C:\xampp\htdocs\Corporate-Gifts-Ecommerce` on Windows or `~/xampp/htdocs/Corporate-Gifts-Ecommerce` on macOS/Linux.
4. Keep the `site` and `api` folders at the repository root. The API files are under `api/`; the front-end pages will live under `site/`.
5. Open `http://localhost/Corporate-Gifts-Ecommerce/api/categories.php` (adjust the path if your repository has a different name). A JSON response means Apache and PHP are working.

## Create the database and import the data

The database is named `shop`.

### phpMyAdmin

1. Open `http://localhost/phpmyadmin`.
2. Import `schema.sql`. It creates the `shop` database and the catalogue tables: `categories`, `brands`, `products`, `product_images`, `product_options`, and `blog_posts`.
3. Import `seed.sql` **after** `schema.sql`. It inserts 16 categories, 3 fictional brands, 40 products, and 5 published blog posts.
4. Re-importing `schema.sql` drops and recreates only Sara's catalogue tables. Re-running `seed.sql` replaces the sample catalogue rows.

### MySQL command line (optional)

```bash
mysql -u root -p < schema.sql
mysql -u root -p shop < seed.sql
```

## Configure `api/config.php`

1. Copy `api/config.example.php` to `api/config.php`:

   ```bash
   cp api/config.example.php api/config.php
   ```

2. Edit `api/config.php` with the MySQL account for your machine. The example uses the XAMPP defaults:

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

   Use your own local credentials only. Do not put real hosting or production passwords in this file or in the README.

3. **Never commit `api/config.php`.** The repository's `.gitignore` excludes both `config.php` and `api/config.php`; `api/.htaccess` also denies direct HTTP access to the real configuration and to `db.php`.
4. `api/db.php` reads this file through PDO, uses prepared statements, and returns a generic JSON error if the configuration or database connection is invalid.

## API conventions

- Base URL in these examples: `http://localhost/Corporate-Gifts-Ecommerce/api/`.
- All endpoints accept `GET` (and `OPTIONS` for CORS preflight). Other methods return HTTP 405 with JSON.
- Successful responses use `success: true`, `message: "OK"`, and `data`; list endpoints also include `meta`.
- Errors use `success: false` and a message. Common statuses are 400 (invalid input), 404 (not found, including an out-of-range page), 405 (method not allowed), and 500 (server/configuration error).
- Prices are strings with two decimals and `currency` is `AED`.
- The JSON examples below are representative sample output, not captured runtime test results.

## Endpoints

### 1. Categories

`GET api/categories.php`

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

`GET api/brands.php`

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

`GET api/products.php`

Parameters:

| Parameter | Default | Accepted values / limits |
| --- | --- | --- |
| `category` | none | Category ID or slug; unknown values return 404 |
| `brand` | none | Brand slug, comma-separated slugs, or repeated `brand[]=` values (maximum 10) |
| `search` | none | Up to 100 characters; matches name, short description, SKU, category name, and brand name |
| `sort` | `newest` | `newest`/`new`, `price_asc`, `price_desc`, and common hyphenated aliases |
| `page` | 1 | Integer from 1 to 10000; a page after the last page returns 404 |
| `per_page` | 12 | Integer from 1 to 48 |
| `new` | absent | `1` for new arrivals only; `0` or absent for all products |

Example URLs:

```text
http://localhost/Corporate-Gifts-Ecommerce/api/products.php?category=technology&sort=price_asc&page=1&per_page=12
http://localhost/Corporate-Gifts-Ecommerce/api/products.php?brand=alder-and-co,vantage-mark&search=pad&new=1
http://localhost/Corporate-Gifts-Ecommerce/api/products.php?page=999
```

Example successful response (abridged to one card):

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
      "price": "55.00",
      "currency": "AED",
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

### 4. Product detail

`GET api/product.php?slug=`

Parameter: `slug` (required, lowercase hyphenated slug, maximum 180 characters).

The response includes description, parsed specification items, image gallery, grouped options, and up to four related products from the same category.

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
    "price": "55.00",
    "currency": "AED",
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
      { "label": "Material", "value": "Stainless steel" },
      { "label": "Wall", "value": "Double wall" }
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
          { "id": 1, "value": "Matte Black" },
          { "id": 2, "value": "Steel" },
          { "id": 3, "value": "Sage" }
        ]
      }
    ],
    "related": []
  }
}
```

### 5. Blog list

`GET api/blog.php`

Parameters:

| Parameter | Default | Accepted values / limits |
| --- | --- | --- |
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

### 6. Blog post detail

`GET api/blog-post.php?slug=`

Parameter: `slug` (required, lowercase hyphenated slug, maximum 180 characters). Only published posts are returned.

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

## Verification status

The endpoint code and sample data are present, but PHP and MySQL were not available in the environment where this README was written. Runtime endpoint tests and browser tests still need to be run after importing the database and starting XAMPP.