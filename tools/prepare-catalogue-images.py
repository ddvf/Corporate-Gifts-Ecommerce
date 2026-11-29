"""Extract real catalogue images and create restrained, web-sized enhancements.

Run with PyMuPDF and Pillow installed. All inputs/outputs default to G:\\Work.
This never modifies the supplied PDF or invents image detail.
"""
from pathlib import Path
import argparse
import json
import shutil
import pymupdf
from PIL import Image, ImageFilter, ImageOps

ROOT = Path(__file__).resolve().parents[1]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--pdf', type=Path, default=Path('G:/Work/QF CG V1.pdf'))
parser.add_argument('--archive', type=Path, default=Path('G:/Work/catalogue-assets'))
args = parser.parse_args()
PDF, ARCHIVE = args.pdf, args.archive
OUT = ROOT / 'site/assets/catalogue'
OUT.mkdir(parents=True, exist_ok=True)
(ARCHIVE / 'originals').mkdir(parents=True, exist_ok=True)

# Database slugs mapped to actual catalogue photographs. These are style
# references, not a claim that the sample database specifications match exactly.
SOURCES = {
    'brass-ballpoint-pen': (67, 5676),
    'rfid-passport-wallet': (165, 13913),
    'reflective-safety-vest': (178, 14880),
    'cotton-cap': (179, 14938),
    'lanyard-and-badge-set': (206, 17796),
    'retractable-banner-stand': (270, 21882),
    'recycled-cotton-tote': (104, 8876),
    'bamboo-desk-organiser': (14, 897),
    'cork-notebook-set': (238, 19780),
    'wireless-charging-pad': (11, 664),
    'metal-usb-flash-drive': (40, 2770),
    'mini-bluetooth-speaker': (19, 1238),
    'matte-steel-bottle': (124, 10748),
    'ceramic-mug': (137, 12060),
    'double-wall-tumbler': (132, 11642),
    'hardcover-journal': (86, 7161),
    'classic-polo-shirt': (176, 14783),
    'welcome-desk-set': (244, 20048),
    'traveller-gift-box': (248, 20395),
    'executive-stationery-set': (244, 20106),
    'walnut-plaque': (232, 19376),
    'leather-card-holder': (163, 13787),
    'round-button-badge': (161, 13601),
    'round-stress-ball': (166, 13944),
    'year-end-celebration-box': (248, 20368),
    'celebration-lapel-pin-set': (184, 15343),
    'photo-frame-with-plate': (170, 14148),
    'gym-drawstring-bag': (115, 9933),
    'stainless-sports-bottle': (128, 11242),
}

doc = pymupdf.open(PDF)
manifest_file = ROOT / 'site/assets/catalogue-manifest.json'
previous = json.loads(manifest_file.read_text(encoding='utf-8')) if manifest_file.exists() else {}
# Studio illustrations ship with the site and can be reused without Blender.
manifest = {key: item for key, item in previous.items() if item['kind'] == 'studio-mockup'
            and (ROOT / 'site' / item['image']).is_file()}

def extract(page, xref, filename, fit=False):
    image_info = next(x for x in doc[page - 1].get_images() if x[0] == xref)
    pix = pymupdf.Pixmap(doc, xref)
    if pix.colorspace and pix.colorspace.n != 3:
        pix = pymupdf.Pixmap(pymupdf.csRGB, pix)
    mode = 'RGBA' if pix.alpha else 'RGB'
    image = Image.frombytes(mode, (pix.width, pix.height), pix.samples)
    if image_info[1] and not pix.alpha:
        mask_pix = pymupdf.Pixmap(doc, image_info[1])
        mask = Image.frombytes('L', (mask_pix.width, mask_pix.height), mask_pix.samples)
        if mask.size != image.size:
            mask = mask.resize(image.size, Image.Resampling.LANCZOS)
        image.putalpha(mask)
    original = ARCHIVE / 'originals' / f'p{page:03d}-x{xref}.png'
    image.save(original)
    if image.mode == 'RGBA':
        white = Image.new('RGBA', image.size, 'white')
        white.alpha_composite(image)
        image = white.convert('RGB')
    else:
        image = image.convert('RGB')
    # Limit enlargement to 4x: avoid claiming recovered detail from tiny sources.
    scale = min(4, 1000 / max(image.size))
    enhanced = image.resize(tuple(round(v * scale) for v in image.size), Image.Resampling.LANCZOS)
    enhanced = enhanced.filter(ImageFilter.UnsharpMask(radius=1.1, percent=85, threshold=4))
    if fit:
        width = min(1000, enhanced.width, round(enhanced.height * 1.5))
        enhanced = ImageOps.fit(enhanced, (width, round(width / 1.5)), method=Image.Resampling.LANCZOS)
    else:
        enhanced.thumbnail((780, 780), Image.Resampling.LANCZOS)
        canvas = Image.new('RGB', (900, 900), 'white')
        canvas.paste(enhanced, ((900-enhanced.width)//2, (900-enhanced.height)//2))
        enhanced = canvas
    enhanced.save(OUT / filename, 'WEBP', quality=88, method=6)
    return {'image': f'assets/catalogue/{filename}', 'page': page, 'xref': xref,
            'source_width': image.width, 'source_height': image.height,
            'kind': 'catalogue-reference'}

for slug, (page, xref) in SOURCES.items():
    manifest[slug] = extract(page, xref, f'{slug}.webp')

# Editorial photography also comes from the user's catalogue.
editorial = {
    'sustainable-gifting': (104, 8884),
    'logo-placement': (67, 5655),
    'conference-merchandise': (205, 17686),
    'choose-gifts': (238, 19780),
}
for key, (page, xref) in editorial.items():
    manifest[key] = extract(page, xref, f'{key}.webp', fit=True)

manifest['welcome-kits'] = {'image': 'assets/catalogue/hero.webp', 'kind': 'editorial-illustration'}

for path in sorted((ARCHIVE / 'renders').glob('*.webp')):
    shutil.copy2(path, OUT / path.name)
    manifest[path.stem] = {'image': f'assets/catalogue/{path.name}', 'kind': 'studio-mockup'}

manifest_file.write_text(json.dumps(manifest, indent=2), encoding='utf-8')
(ARCHIVE / 'enhancement-notes.json').write_text(json.dumps({
    'source': str(PDF), 'method': 'Original embedded image extraction; white alpha compositing; Lanczos resampling up to 4x; restrained unsharp mask; WebP export.',
    'limitations': 'Catalogue photos illustrate available styles. Studio mockups illustrate sample records without suitable catalogue photos.',
    'images': manifest,
}, indent=2), encoding='utf-8')
print(f'Prepared {len(manifest)} catalogue images in {OUT}')
