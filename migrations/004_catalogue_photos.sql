-- Update only the shop's bundled product images. Custom paths are preserved.
USE shop;
START TRANSACTION;

UPDATE product_images AS photo
JOIN products AS p ON p.id = photo.product_id
SET photo.image_path = CONCAT('assets/retail/', LOWER(p.sku), '.webp')
WHERE photo.is_primary = 1
  AND photo.image_path LIKE 'assets/illustrations/%.svg'
  AND p.sku REGEXP '^ALG-[0-9]{3}$'
  AND p.sku BETWEEN 'ALG-041' AND 'ALG-320';

-- Give catalogue variants that shared another model's image their own photo.
CREATE TEMPORARY TABLE catalogue_photo_updates (
  slug VARCHAR(191) PRIMARY KEY,
  previous_path VARCHAR(255) NOT NULL,
  new_path VARCHAR(255) NOT NULL
);
INSERT INTO catalogue_photo_updates (slug, previous_path, new_path) VALUES
  ('qf-wpb-l10k-sadu', 'assets/supplier/p027-1792.webp', 'assets/supplier/p027-1792901.webp'),
  ('qf-266', 'assets/supplier/p032-2127.webp', 'assets/supplier/p032-2127901.webp'),
  ('qf-ju-oc-l2', 'assets/supplier/p037-2681.webp', 'assets/supplier/p037-2681901.webp'),
  ('qf-usb-17', 'assets/supplier/p045-3119.webp', 'assets/supplier/p045-3119901.webp'),
  ('qf-usb-34', 'assets/supplier/p045-3137.webp', 'assets/supplier/p045-3137901.webp'),
  ('qf-pn50-w', 'assets/supplier/p067-5670.webp', 'assets/supplier/p067-5670901.webp'),
  ('qf-pn51-w', 'assets/supplier/p067-5676.webp', 'assets/supplier/p067-5676901.webp'),
  ('qf-pn22-w', 'assets/supplier/p068-5710.webp', 'assets/supplier/p068-5710901.webp'),
  ('qf-pn23-w', 'assets/supplier/p068-5704.webp', 'assets/supplier/p068-5704901.webp'),
  ('qf-pn60-bm', 'assets/supplier/p079-6724.webp', 'assets/supplier/p079-6724901.webp'),
  ('qf-gfk-03', 'assets/supplier/p084-7109.webp', 'assets/supplier/p084-7109901.webp'),
  ('qf-sb-02', 'assets/supplier/p114-9808.webp', 'assets/supplier/p114-9808901.webp'),
  ('qf-sb-07', 'assets/supplier/p116-100530.webp', 'assets/supplier/p116-100530901.webp'),
  ('qf-nw-a5-bk', 'assets/supplier/p119-10310.webp', 'assets/supplier/p119-10310901.webp'),
  ('qf-tm-021', 'assets/supplier/p135-12019.webp', 'assets/supplier/p135-12019901.webp'),
  ('qf-154', 'assets/supplier/p140-12283.webp', 'assets/supplier/p140-12283901.webp'),
  ('qf-629-p', 'assets/supplier/p160-13552.webp', 'assets/supplier/p160-13552901.webp'),
  ('qf-157-m', 'assets/supplier/p161-13683.webp', 'assets/supplier/p161-13683901.webp'),
  ('qf-np-01-gy', 'assets/supplier/p164-13860.webp', 'assets/supplier/p164-13860901.webp'),
  ('qf-016-wn', 'assets/supplier/p166-13965.webp', 'assets/supplier/p166-13965901.webp'),
  ('qf-ju-wcp-clk', 'assets/supplier/p169-14107.webp', 'assets/supplier/p169-14107901.webp'),
  ('qf-dsh-03', 'assets/supplier/p182-15189.webp', 'assets/supplier/p182-15189901.webp'),
  ('qf-wsh-03', 'assets/supplier/p182-15219.webp', 'assets/supplier/p182-15219901.webp'),
  ('qf-wsh-01', 'assets/supplier/p182-15219.webp', 'assets/supplier/p182-15219902.webp'),
  ('qf-wsh-02', 'assets/supplier/p182-15207.webp', 'assets/supplier/p182-15207901.webp'),
  ('qf-2030-18n', 'assets/supplier/p188-15751.webp', 'assets/supplier/p188-15751901.webp'),
  ('qf-2065r-bh', 'assets/supplier/p193-16394.webp', 'assets/supplier/p193-16394901.webp'),
  ('qf-2063-n', 'assets/supplier/p197-16791.webp', 'assets/supplier/p197-16791901.webp'),
  ('qf-ln-002-hw', 'assets/supplier/p209-17952.webp', 'assets/supplier/p209-17952901.webp'),
  ('qf-268-h', 'assets/supplier/p214-18419.webp', 'assets/supplier/p214-18419901.webp'),
  ('qf-cr-25', 'assets/supplier/p229-19168.webp', 'assets/supplier/p229-19168901.webp'),
  ('qf-221-f', 'assets/supplier/p230-19235.webp', 'assets/supplier/p230-19235901.webp'),
  ('qf-205', 'assets/supplier/p231-19319.webp', 'assets/supplier/p231-19319901.webp'),
  ('qf-gb-166', 'assets/supplier/p253-20743.webp', 'assets/supplier/p253-20743901.webp'),
  ('qf-gb-162', 'assets/supplier/p253-20725.webp', 'assets/supplier/p253-20725901.webp'),
  ('qf-gb-r-tm2', 'assets/supplier/p255-20838.webp', 'assets/supplier/p255-20838901.webp'),
  ('qf-267-mb', 'assets/supplier/p256-20891.webp', 'assets/supplier/p256-20891901.webp'),
  ('qf-706', 'assets/supplier/p257-20954.webp', 'assets/supplier/p257-20954901.webp'),
  ('qf-p265-custom-made-coated-aluminum-name-badge-for', 'assets/supplier/p265-2157001.webp', 'assets/supplier/p265-2157001901.webp');

UPDATE product_images AS photo
JOIN products AS p ON p.id = photo.product_id
JOIN catalogue_photo_updates AS replacement ON replacement.slug = p.slug
SET photo.image_path = replacement.new_path
WHERE photo.is_primary = 1 AND photo.image_path = replacement.previous_path;

DROP TEMPORARY TABLE catalogue_photo_updates;
COMMIT;
