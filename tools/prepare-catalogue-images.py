"""Rebuild the catalogue photographs from the supplier PDF and the shipped manifest.

Needs Pillow, PyMuPDF and Real-ESRGAN ncnn Vulkan (x4plus model).
Illustrations and reference-based studio reconstructions ship as finished assets.
"""
import argparse
import json
import os
from pathlib import Path
import subprocess

import pymupdf
from PIL import Image, ImageChops, ImageOps

SITE = Path(__file__).resolve().parents[1] / "site"
EDITORIAL = {"sustainable-gifting", "logo-placement", "conference-merchandise"}
FULL_BLEED = EDITORIAL | {"celebration-lapel-pin-set"}


def original(document, record):
    xref = record["xref"]
    entry = next(row for row in document[record["page"] - 1].get_images() if row[0] == xref)
    pixels = pymupdf.Pixmap(document, xref)
    if pixels.colorspace.n != 3:
        pixels = pymupdf.Pixmap(pymupdf.csRGB, pixels)
    image = Image.frombytes("RGBA" if pixels.alpha else "RGB", (pixels.width, pixels.height), pixels.samples)
    if entry[1] and not pixels.alpha:
        mask = pymupdf.Pixmap(document, entry[1])
        alpha = Image.frombytes("L", (mask.width, mask.height), mask.samples)
        image.putalpha(alpha.resize(image.size, Image.Resampling.LANCZOS))
    image = image.convert("RGBA")
    background = Image.new("RGBA", image.size, "white")
    background.alpha_composite(image)
    return background.convert("RGB")


def frame(image, slug):
    slug = slug.removesuffix("-original")
    if slug in FULL_BLEED:
        size = (1000, 667) if slug in EDITORIAL else (900, 900)
        return ImageOps.fit(image, size, method=Image.Resampling.LANCZOS)
    difference = ImageChops.difference(image, Image.new("RGB", image.size, "white"))
    red, green, blue = difference.split()
    bounds = ImageChops.lighter(ImageChops.lighter(red, green), blue).point(lambda value: 255 if value > 13 else 0).getbbox()
    if bounds:
        left, top, right, bottom = bounds
        image = image.crop((max(0, left-5), max(0, top-5), min(image.width, right+5), min(image.height, bottom+5)))
    size = (960, 640) if slug == "choose-gifts" else (1080, 1080) if slug in {"crystal-rectangle-award", "cabin-duffel"} else (900, 900)
    canvas = Image.new("RGB", size, "white")
    item = ImageOps.contain(image, tuple(round(x * .90) for x in size), method=Image.Resampling.LANCZOS)
    canvas.paste(item, ((size[0] - item.width) // 2, (size[1] - item.height) // 2))
    return canvas


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pdf", type=Path, default=Path("G:/Work/QF CG V1.pdf"))
    parser.add_argument("--archive", type=Path, default=Path("G:/Work/catalogue-assets/neural-rebuild"))
    parser.add_argument("--upscaler", type=Path, default=Path("G:/Work/tools/super-resolution/realesrgan-ncnn-vulkan.exe"))
    parser.add_argument("--only", nargs="+", help="Rebuild only the specified output slugs")
    args = parser.parse_args()
    inputs, masters, temp = (args.archive / name for name in ("inputs", "masters", "temp"))
    for directory in (inputs, masters, temp):
        directory.mkdir(parents=True, exist_ok=True)
    manifest = json.loads((SITE / "assets/catalogue-manifest.json").read_text(encoding="utf-8"))
    photos = {slug: row for slug, row in manifest.items() if row["kind"] == "catalogue-reference"}
    for row in manifest.values():
        source = row.get("sourcePhoto")
        if source:
            photos[Path(source["image"]).stem] = source
        for extra in row.get("gallery", []):
            if extra.get("kind") == "catalogue-reference":
                photos[Path(extra["image"]).stem] = extra
    if args.only:
        photos = {slug: photos[slug] for slug in args.only}
    with pymupdf.open(args.pdf) as document:
        for slug, record in photos.items():
            original(document, record).save(inputs / (slug + ".png"))
    environment = dict(os.environ, TEMP=str(temp), TMP=str(temp), CUDA_CACHE_PATH=str(temp))
    subprocess.run([str(args.upscaler), "-i", str(inputs), "-o", str(masters), "-m", str(args.upscaler.parent / "models"),
                    "-n", "realesrgan-x4plus", "-s", "4", "-t", "128", "-j", "1:1:1", "-f", "png"],
                   env=environment, check=True)
    for slug, record in photos.items():
        with Image.open(masters / (slug + ".png")) as master:
            if master.size != (4 * record["source_width"], 4 * record["source_height"]):
                raise ValueError(f"Wrong upscale dimensions for {slug}")
            target = SITE / record["image"]
            staged = target.with_suffix(".tmp")
            frame(master.convert("RGB"), slug).save(staged, "WEBP", quality=94, method=6)
            staged.replace(target)
    print(f"Prepared {len(photos)} photographs.")


if __name__ == "__main__":
    main()
