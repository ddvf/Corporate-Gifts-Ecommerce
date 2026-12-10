"""Refresh the committed card images from the shipped WebPs. Requires Pillow."""
import json
import re
from pathlib import Path

from PIL import Image

site = Path(__file__).resolve().parents[1] / "site"
manifest = site / "assets/catalogue-manifest.json"
records = json.loads(manifest.read_text(encoding="utf-8"))
out = site / "assets/catalogue/cards"
out.mkdir(exist_ok=True)

for record in records.values():
    source = site / record["image"]
    with Image.open(source) as image:
        candidates = []
        for width in (320, 640):
            if width >= image.width:
                continue
            target = out / f"{source.stem}-{width}.webp"
            height = max(1, round(width * image.height / image.width))
            resized = image.resize((width, height), Image.Resampling.LANCZOS)
            resized.save(target, "WEBP", quality=84, method=6)
            candidates.append((target.relative_to(site).as_posix(), width))
        candidates.append((record["image"], image.width))
        record["preview"] = {
            "src": candidates[0][0],
            "srcset": ", ".join(f"{path} {width}w" for path, width in candidates),
            "width": image.width,
            "height": image.height,
        }

manifest.write_text(json.dumps(records, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

for folder in ("supplier", "retail"):
    for source in (site / "assets" / folder).glob("*.webp"):
        if not re.fullmatch(r"p\d+-\d+|alg-\d{3}", source.stem):
            continue
        with Image.open(source) as image:
            for width, quality in ((320, 87), (640, 90)):
                target = source.with_name(f"{source.stem}-{width}.webp")
                resized = image.resize((width, width), Image.Resampling.LANCZOS)
                resized.save(target, "WEBP", quality=quality, method=5)
