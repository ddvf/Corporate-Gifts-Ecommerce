"""Build the interactive GitHub Pages preview from the public PHP catalogue API."""
import argparse
import json
import re
import shutil
import subprocess
import tempfile
from collections import Counter
from pathlib import Path
from urllib.parse import urlencode, urlsplit
from urllib.request import Request, urlopen
from pages.catalogue_pdf import write_sheet

ROOT = Path(__file__).resolve().parents[1]
SITE = ROOT / "site"
OUTPUT = ROOT.parent / (ROOT.name + "-pages-preview")
SLUG = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")
PHOTO = re.compile(r"(?:assets|images)/[\w./-]+\.(?:webp|png|jpe?g|svg)", re.I)
PAGES = ("index signatures all-products category product blog blog-post custom-branding cart "
         "checkout login account dealer-portal contactus").split()
HOME_PHOTOS = {"hero", "choose-gifts", "choose-gifts-768", "sustainable-gifting", "logo-placement",
               "conference-merchandise"}


def pick(row, fields):
    return {key: row[key] for key in fields.split()}


def card(row):
    result = pick(row, "id slug name sku short_description image price currency is_new")
    result["category"] = pick(row["category"], "name slug")
    return result


class Catalogue:
    def __init__(self, base):
        self.base = base.rstrip("/") + "/"

    def get(self, endpoint, **params):
        url = self.base + endpoint + "?" + urlencode(params)
        try:
            with urlopen(Request(url, headers={"Accept": "application/json"}), timeout=20) as response:
                result = json.load(response)
            if result.get("success") is not True:
                raise ValueError("endpoint did not return success")
            return result
        except (OSError, ValueError) as exc:
            raise RuntimeError(f"Cannot read public source {url}: {exc}") from exc

    def listing(self, endpoint):
        # Use the normal storefront page size so pagination is exercised even for a small shop.
        rows = []
        page = 1
        total = None
        while True:
            batch = self.get(endpoint, page=page, per_page=12)
            meta = batch["meta"]
            if total is None:
                total = meta["total"]
            if meta["total"] != total or meta["page"] != page:
                raise ValueError(f"{endpoint} changed during export. Run it again.")
            rows.extend(batch["data"])
            if page >= meta["total_pages"]:
                break
            page += 1
        if len(rows) != total or len({row["slug"] for row in rows}) != total:
            raise ValueError(f"Incomplete or duplicate {endpoint} results")
        for row in rows:
            if not SLUG.fullmatch(row["slug"]):
                raise ValueError(f"Invalid public slug in {endpoint}")
        return rows


def put(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf-8")


def copy_image(site, ref):
    if not ref:
        return
    if not PHOTO.fullmatch(ref) or ".." in ref.split("/"):
        raise ValueError(f"Unsupported public image reference: {ref}")
    src = (SITE / ref).resolve()
    src.relative_to(SITE.resolve())
    dest = site / ref
    dest.parent.mkdir(parents=True, exist_ok=True)
    if not dest.exists():
        shutil.copyfile(src, dest)
    if src.parent in (SITE / "assets/supplier", SITE / "assets/retail") and re.fullmatch(r"p\d+-\d+|alg-\d{3}", src.stem):
        for width in (320, 640):
            thumb = src.with_name(f"{src.stem}-{width}.webp")
            shutil.copyfile(thumb, dest.with_name(thumb.name))


def build(stage, source):
    site = stage / "site"
    data = site / "data"
    products = [card(row) for row in source.listing("products.php")]
    articles = [pick(row, "slug title excerpt image author published_at")
                for row in source.listing("blog.php")]
    categories = [pick(row, "id slug name image product_count")
                  for row in source.get("categories.php")["data"]]
    counts = Counter(row["category"]["slug"] for row in products)
    if (any(counts[row["slug"]] != row["product_count"] for row in categories)
            or set(counts) - {row["slug"] for row in categories}):
        raise ValueError("Published product counts disagree with the categories endpoint")

    public_slugs = {p["slug"] for p in products}
    signatures = []
    images = {p["image"] for p in products + articles + categories}
    images.update("assets/catalogue/" + slug + ".webp" for slug in HOME_PHOTOS)
    for product in products:
        slug = product["slug"]
        row = source.get("product.php", slug=slug)["data"]
        page = next((v["value"] for v in row["specification_items"] if v["label"] == "Catalogue page"), None)
        if product["sku"].startswith("QF-") and page and int(page) > 0:
            signatures.append({**pick(product, "id slug name sku image price currency category"),
                               "catalogue_page": int(page)})
        if card(row) != product:
            raise ValueError(f"Public product changed during export: {slug}")
        detail = {**product, "description": row["description"],
                  "specification_items": [pick(v, "label value") for v in row["specification_items"]],
                  "images": [pick(v, "path alt") for v in row["images"]],
                  "options": [{"name": opt["name"], "values": [pick(v, "id value") for v in opt["values"]]}
                              for opt in row["options"]]}
        for key in ("related", "complementary"):
            detail[key] = [card(v) for v in row[key]]
            if any(v["slug"] not in public_slugs for v in detail[key]):
                raise ValueError("Related item absent from public listing")
        images.update(v["path"] for v in detail["images"])
        put(data / "products" / (slug + ".json"), detail)
    for post in articles:
        row = source.get("blog-post.php", slug=post["slug"])["data"]
        if pick(row, "slug title excerpt image author published_at") != post:
            raise ValueError(f"Public article changed during export: {post['slug']}")
        put(data / "articles" / (post["slug"] + ".json"), {**post, "content": row["content"]})

    # Retain only image variants of the public catalogue and the visible homepage photographs.
    manifest = {}
    for key, record in json.loads((SITE / "assets/catalogue-manifest.json").read_text("utf-8")).items():
        if record["image"] not in images:
            continue
        entry = {"image": record["image"]}
        if "categoryCover" in record:
            entry["categoryCover"] = record["categoryCover"]
        if "preview" in record:
            preview = entry["preview"] = pick(record["preview"], "src srcset width height")
            for variant in preview["srcset"].split(","):
                copy_image(site, variant.strip().split()[0])
            copy_image(site, preview["src"])
        if record.get("gallery"):
            entry["gallery"] = [pick(v, "image label") for v in record["gallery"]]
            for photo in entry["gallery"]:
                copy_image(site, photo["image"])
        manifest[key] = entry
    for ref in images:
        copy_image(site, ref)
    put(site / "assets/catalogue-manifest.json", manifest)
    arrivals = source.get("products.php", new=1, per_page=4)
    latest = [card(p) for p in arrivals["data"]]
    if latest != [p for p in products if p["is_new"]][:4]:
        raise ValueError("New arrivals disagree with public product list")
    home_images = {x["image"] for x in categories[:8] + latest}
    put(data / "home.json", {"categories": categories, "arrivals": latest,
                             "arrivals_meta": pick(arrivals["meta"], "page per_page total total_pages"),
                             "images": {k: pick(v, "image preview") for k, v in manifest.items()
                                        if v["image"] in home_images and "preview" in v}})
    directory = [{**pick(p, "slug name sku image"), "category": p["category"]["slug"]} for p in products]
    if directory != source.get("catalogue-directory.php")["data"]:
        raise ValueError("The directory disagrees with the public product listing")
    put(data / "directory.json", directory)
    # Check the live collection against the public product details before publishing.
    if sorted(signatures, key=lambda item: item["id"]) != source.get("signatures.php")["data"]:
        raise ValueError("Signature gifts differ from the public catalogue")
    put(data / "signatures.json", signatures)
    put(data / "products.json", products)
    put(data / "articles.json", articles)
    write_sheet(data / "dealer/corporate-gifts.pdf", "Corporate Gifts Catalogue",
                [f"{p['sku']}  |  {p['name']}  |  " + (f"{p['currency']} {p['price']}" if p['price'] is not None else "Currently unavailable") for p in products])
    write_sheet(data / "dealer/branding.pdf", "Custom Branding Catalogue", [
        "Choose your gift and quantity, then add the artwork to your order at checkout.",
        "Use the Custom Branding page to preview a PNG or JPG logo.", "",
        *[f"{p['name']}  |  {p['short_description']}" for p in products if p['category']['slug'] == 'combination-gift-sets'],
    ])
    copy_storefront(stage)
    print(f"{len(products)} products, {len(categories)} categories, "
          f"{len(articles)} articles. Public source counts verified.")


def copy_storefront(stage):
    site = stage / "site"
    # Copy frontend code and design assets only. Images were selected from the public API above.
    for pattern in ("*.css", "*.js", "js/*.js", "js/signatures/*.js", "css/*.css", "assets/fonts/*.woff2",
                    "vendor/three/three.module.min.js", "vendor/three/LICENSE"):
        for src in SITE.glob(pattern):
            if src.name == "mock-header-data.js":
                continue
            dest = site / src.relative_to(SITE)
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dest)
    for name in ("mark.svg", "branding.svg", "image-pending.svg"):
        copy_image(site, "assets/" + name)
    shutil.copyfile(SITE / "assets/alqoud-gifts-catalogue.pdf", site / "assets/alqoud-gifts-catalogue.pdf")
    shutil.copyfile(ROOT / "tools/pages/catalogue.js", site / "js/pages-catalogue.js")
    shutil.copyfile(ROOT / "tools/pages/demo.js", site / "js/pages-demo.js")
    for name in PAGES:
        html = (SITE / (name + ".html")).read_text(encoding="utf-8")
        html = html.replace("</head>", '<meta http-equiv="Content-Security-Policy" content="form-action \'none\'">\n'
                            '<script src="js/pages-catalogue.js"></script>\n</head>')
        if name == "login":
            html = html.replace('<p id="login-status"', '<p class="hero__actions">'
                                '<button type="button" class="btn" data-sample-role="customer">Try a customer account</button> '
                                '<button type="button" class="btn" data-sample-role="dealer">Try a dealer account</button></p>'
                                '<p id="login-status"')
        if name == "checkout":
            html = html.replace("Place your order with payment on delivery. Our team will contact you to confirm delivery and any final details.",
                                "Review your items and enter delivery details to place your order.")
            html = html.replace("Place order · pay on delivery", "Place order")
        (site / (name + ".html")).write_text(html, encoding="utf-8")
    (stage / ".nojekyll").touch()
    (stage / "index.html").write_text(
        '<!doctype html><html lang="en"><meta charset="utf-8"><title>AlQoud Gifts</title>'
        '<meta http-equiv="refresh" content="0;url=site/index.html">'
        '<a href="site/index.html">Open AlQoud Gifts</a></html>\n', encoding="utf-8")


def publish(artifact, prepare_only):
    """Publish the static export and advance the Pages source branch's pin together."""
    def git(*args, cwd=ROOT):
        return subprocess.check_output(["git", *args], cwd=cwd, text=True).strip()
    remote = git("remote", "get-url", "--push", "origin")
    if not re.fullmatch(r"(?:https://github\.com/|git@github\.com:)ddvf/Corporate-Gifts-Ecommerce(?:\.git)?", remote, re.I):
        raise ValueError("Expected origin ddvf/Corporate-Gifts-Ecommerce")
    with tempfile.TemporaryDirectory(dir=artifact.parent) as temp:
        work = Path(temp)
        git("init", "-q", "-b", "gh-pages", cwd=work)
        git("remote", "add", "origin", remote, cwd=work)
        if git("ls-remote", "--heads", "origin", "refs/heads/gh-pages", cwd=work):
            git("fetch", "-q", "origin", "refs/heads/gh-pages", cwd=work)
            git("reset", "--mixed", "FETCH_HEAD", cwd=work)
        shutil.copytree(artifact, work, dirs_exist_ok=True)
        git("add", "-A", cwd=work)
        # GitHub Desktop on Windows may check out text as CRLF. Rebuilding the
        # same catalogue should keep the published commit and its existing pin.
        if git("diff", "--cached", "--ignore-cr-at-eol", "--stat", cwd=work):
            git("commit", "-qm", "Refresh public AlQoud Gifts catalogue", cwd=work)
        snapshot = git("rev-parse", "HEAD", cwd=work)
        source = "refs/heads/feature/sara-backend"
        git("fetch", "-q", "--no-recurse-submodules", "origin", source, cwd=work)
        parent = git("rev-parse", "FETCH_HEAD", cwd=work)
        entry = git("ls-tree", parent, "--", "_preview", cwd=work).split()
        if len(entry) != 4 or entry[:2] != ["160000", "commit"]:
            raise ValueError("The Pages source branch must have the _preview submodule configured")
        source_tip = parent
        if entry[2] != snapshot:
            # Read Sara's current tree into this temporary index and change only the pin.
            git("read-tree", parent, cwd=work)
            git("update-index", "--cacheinfo", f"160000,{snapshot},_preview", cwd=work)
            tree = git("write-tree", cwd=work)
            source_tip = git("commit-tree", tree, "-p", parent, "-m", "Refresh the public Pages catalogue", cwd=work)

        git("update-ref", source, source_tip, cwd=work)
        refs = ["refs/heads/gh-pages:refs/heads/gh-pages", f"{source}:{source}"]
        if prepare_only:
            git("fetch", "--atomic", "--no-recurse-submodules", str(work), *refs)
            print("In GitHub Desktop push gh-pages first, then feature/sara-backend.")
        else:
            git("push", "--atomic", "origin", *refs, cwd=work)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--api-base", default="http://127.0.0.1:8080/api/")
    target = parser.add_mutually_exclusive_group()
    target.add_argument("--publish", action="store_true", help="push the snapshot and update Sara's Pages build")
    target.add_argument("--prepare-branch", action="store_true", help="prepare both local branches for GitHub Desktop")
    args = parser.parse_args()
    if urlsplit(args.api_base).scheme not in {"http", "https"}:
        parser.error("Supply the running public HTTP(S) catalogue API")
    # A failed export leaves the last successful output untouched.
    with tempfile.TemporaryDirectory(dir=OUTPUT.parent) as temp:
        stage = Path(temp) / "artifact"
        build(stage, Catalogue(args.api_base))
        if OUTPUT.exists():
            if OUTPUT.is_symlink() or not (OUTPUT / ".nojekyll").is_file() or not (OUTPUT / "site/js/pages-catalogue.js").is_file():
                raise ValueError(f"Output path is already in use: {OUTPUT}")
            OUTPUT.rename(Path(temp) / "previous")
        stage.rename(OUTPUT)
    print(OUTPUT)
    if args.publish or args.prepare_branch:
        publish(OUTPUT, args.prepare_branch)


if __name__ == "__main__":
    main()
