# Catalogue and reviews API

## Conventions

- Base URL used in the examples:

  `http://localhost/Corporate-Gifts-Ecommerce/api/`

- Fetch catalogue data with GET. Reviews also accept POST for signed-in customers and OPTIONS for method discovery.
- Successful JSON responses include `success: true`, a `message` and `data`. Paginated catalogue lists also include `meta`.
- Error responses use `success: false` and a message.
- Common HTTP status codes:
   - `400` – Invalid input.
   - `401` – Sign in to submit a review.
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
      "image": "assets/catalogue/bamboo-desk-organiser.webp",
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
      "image": "assets/catalogue/matte-steel-bottle.webp",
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
- `related` contains up to four other active products in the same category.
- `complementary` fills any remaining slots from nearby categories. The storefront shows these after the same-category matches. Both lists exclude the current product and keep the original category of each suggestion.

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
    "image": "assets/catalogue/matte-steel-bottle.webp",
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
        "path": "assets/catalogue/matte-steel-bottle.webp",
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
      "image": "assets/catalogue/hero.webp",
      "author": "AlQoud Gifts",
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
    "image": "assets/catalogue/logo-placement.webp",
    "author": "AlQoud Gifts",
    "published_at": "2026-11-18 09:00:00"
  }
}
```

### 7. Product reviews

Use `GET /api/reviews.php?product_id=8` to read public reviews. The response includes `data.reviews`, `data.count`, `data.average` (null when unrated) and `data.user` (null for a guest).

To submit a review, sign in and send `POST /api/reviews.php` with the same session cookie and a JSON body such as `{"product_id":8,"rating":5,"comment":"The bottle keeps water cold."}`. Use an integer rating from 1 to 5 and a nonempty comment of up to 1,000 characters. The server takes the author from the session and returns HTTP 401 for guests.

## Verification Status

The database schema and sample data have been successfully imported into MySQL using XAMPP.

The six read-only catalogue endpoints were checked in a browser and Postman.

- Categories
- Brands
- Products, including filtering, sorting, searching, and pagination
- Product details
- Blog posts
- Individual blog post details

The browser integration tests also cover public review loading and signed-in submission (HTTP 201). Run the commerce tests against a disposable database with the account API installed.
