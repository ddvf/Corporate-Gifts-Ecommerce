import json
import os
import urllib.error
import urllib.parse
import urllib.request

base = os.environ.get("SHOP_BASE_URL", "http://127.0.0.1:8080").rstrip("/")
checks = []


def call(path, method="GET"):
    req = urllib.request.Request(base + path, method=method)
    try:
        with urllib.request.urlopen(req, timeout=10) as response:
            return response.status, json.loads(response.read().decode())
    except urllib.error.HTTPError as error:
        body = error.read().decode()
        try:
            data = json.loads(body)
        except json.JSONDecodeError:
            data = body
        return error.code, data


def expect(name, cond, extra=""):
    checks.append(cond)
    print(("PASS" if cond else "FAIL"), name, extra)


status, data = call("/api/categories.php")
expect("categories 200", status == 200 and data["success"] is True)
expect("16 categories", status == 200 and len(data["data"]) == 16)
expect("eco name exact", data["data"][0]["name"] == "Eco-friendly and Sustainable Gifts")
expect("category product count", data["data"][0]["product_count"] == 3)

status, data = call("/api/brands.php")
expect("brands 3", status == 200 and [b["slug"] for b in data["data"]] == [
    "alder-and-co", "vantage-mark", "pebble-and-pine"
])

status, data = call("/api/products.php")
expect(
    "products default page",
    status == 200 and data["meta"]["total"] == 40 and data["meta"]["per_page"] == 12
    and len(data["data"]) == 12 and data["meta"]["total_pages"] == 4,
)
expect("default sort newest first", data["data"][0]["slug"] == "sparkling-water-labelled-case")
expect("price string", data["data"][0]["price"] == "5.500")
expect("card image", data["data"][0]["image"] == "assets/catalogue/sparkling-water-labelled-case.webp")

status, data = call("/api/products.php?page=4")
expect("page 4 has 4", status == 200 and len(data["data"]) == 4 and data["meta"]["page"] == 4)

status, data = call("/api/products.php?category=technology")
expect("tech count 4", status == 200 and data["meta"]["total"] == 4, data.get("meta", data))

status, data = call("/api/products.php?category=2")
expect("tech by id", status == 200 and data["meta"]["total"] == 4)

status, data = call("/api/products.php?brand=alder-and-co,vantage-mark&per_page=48")
brand_slugs = {p["brand"]["slug"] for p in data["data"]} if status == 200 else set()
expect(
    "two brands",
    status == 200 and brand_slugs == {"alder-and-co", "vantage-mark"} and data["meta"]["total"] == 35,
    data.get("meta", data),
)

status, data = call("/api/products.php?brand[]=pebble-and-pine&per_page=48")
expect(
    "brand array",
    status == 200 and data["meta"]["total"] == 5
    and all(p["brand"]["slug"] == "pebble-and-pine" for p in data["data"]),
    data.get("meta", data),
)

status, data = call("/api/products.php?search=bottle&per_page=48")
expect("search bottle", status == 200 and data["meta"]["total"] >= 3, data.get("meta", data))

status, data = call("/api/products.php?search=%25&per_page=48")
expect("search percent", status == 200 and data["meta"]["total"] == 0, data.get("meta", data))

status, data = call("/api/products.php?search=" + urllib.parse.quote("pad' OR 1=1 --"))
expect("injection search safe", status == 200 and data["meta"]["total"] == 0, data.get("meta", data))

status, data = call("/api/products.php?sort=price_asc&per_page=48")
prices = [float(p["price"]) for p in data["data"]] if status == 200 else []
expect("price asc", status == 200 and prices == sorted(prices) and len(prices) == 40, prices[:3])

status, data = call("/api/products.php?sort=price-high-to-low&per_page=5")
prices = [float(p["price"]) for p in data["data"]] if status == 200 else []
expect("price desc alias", status == 200 and prices == sorted(prices, reverse=True), prices)

status, data = call("/api/products.php?sort=nope")
expect("bad sort 400", status == 400 and data["success"] is False)

status, data = call("/api/products.php?new=1&per_page=48")
expect(
    "new arrivals",
    status == 200 and data["meta"]["total"] == 8 and all(p["is_new"] for p in data["data"]),
    [p["slug"] for p in data["data"]] if status == 200 else data,
)

status, data = call("/api/products.php?category=missing-category")
expect("missing category 404", status == 404 and data["message"] == "Category not found.")

status, data = call("/api/products.php?page=0")
expect("page 0 is 400", status == 400)

status, data = call("/api/products.php?per_page=100")
expect("per_page cap 400", status == 400)

status, data = call("/api/products.php?category=technology&brand=vantage-mark&search=pad&new=0")
expect(
    "combined filters",
    status == 200 and data["meta"]["total"] == 2
    and {p["slug"] for p in data["data"]} == {"wireless-charging-pad", "14-inch-laptop-sleeve"},
    data.get("meta", data),
)

status, data = call("/api/product.php?slug=matte-steel-bottle")
expect("product 200", status == 200 and data["data"]["name"] == "Matte Steel Bottle")
expect("two images", len(data["data"]["images"]) == 2 and data["data"]["images"][0]["is_primary"] is True)
expect("options grouped", {o["name"] for o in data["data"]["options"]} == {"Colour", "Capacity"})
expect("specs parsed", any(item["label"] == "Material" for item in data["data"]["specification_items"]))
expect(
    "related same category",
    len(data["data"]["related"]) == 3
    and all(item["category"]["slug"] == "drinkware-and-tableware" for item in data["data"]["related"]),
)
expect("related excludes self", all(item["slug"] != "matte-steel-bottle" for item in data["data"]["related"]))

status, data = call("/api/product.php?slug=does-not-exist")
expect("missing product 404", status == 404)

status, data = call("/api/product.php?slug=Bad_Slug")
expect("bad slug 400", status == 400)

status, data = call("/api/product.php")
expect("missing slug 400", status == 400)

status, data = call("/api/product.php?slug=matte-steel-bottle", method="POST")
expect("post 405", status == 405 and data["success"] is False)

status, data = call("/api/blog.php")
expect(
    "blog 5",
    status == 200 and data["meta"]["total"] == 5 and len(data["data"]) == 5
    and data["data"][0]["slug"] == "welcome-kits-for-new-employees",
)

status, data = call("/api/blog.php?page=2&per_page=2")
expect("blog page 2", status == 200 and len(data["data"]) == 2 and data["meta"]["total_pages"] == 3)

status, data = call("/api/blog-post.php?slug=a-simple-guide-to-logo-placement")
expect("blog post content", status == 200 and "vector" in data["data"]["content"])

status, data = call("/api/blog-post.php?slug=missing-post")
expect("missing post 404", status == 404)

status, data = call("/api/categories.php", method="DELETE")
expect("delete categories 405", status == 405)

status, data = call("/api/products.php?search=USB")
expect("search sku case", status == 200 and data["meta"]["total"] >= 1, data.get("meta", data))

print("failed", sum(1 for ok in checks if not ok), "of", len(checks))
raise SystemExit(0 if all(checks) else 1)
