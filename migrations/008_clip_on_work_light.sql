-- Replace the parts bowl and its four sets. Distinct products get distinct SKUs so
-- existing orders retain the item actually purchased. Apply after migration 007.
USE shop;
SET NAMES utf8mb4;

DROP TEMPORARY TABLE IF EXISTS light_replacements;
CREATE TEMPORARY TABLE light_replacements (
  old_sku VARCHAR(64) PRIMARY KEY,
  sku VARCHAR(64) NOT NULL UNIQUE,
  slug VARCHAR(180) NOT NULL UNIQUE,
  name VARCHAR(200) NOT NULL,
  summary VARCHAR(500) NOT NULL,
  description TEXT NOT NULL,
  price DECIMAL(10,3) NOT NULL,
  companion_sku VARCHAR(64)
);

INSERT INTO light_replacements VALUES
('ALG-441', 'ALG-562', 'rechargeable-clip-on-work-light', 'Rechargeable Clip-On Work Light',
 'Clip this pocket-sized LED light to a shelf or workbench to keep both hands free.',
 'The broad front panel lights the area directly in front of you. A spring clip holds the light in place, and the side button is easy to reach while it is clipped on.', 3.200, NULL),
('ALG-445', 'ALG-563', 'work-gloves-and-clip-light-set', 'Work Gloves and Clip Light Set',
 'A rechargeable clip-on light and a pair of leather work gloves for event setup crews.',
 'Clip the light above your work area while you keep both hands free. Choose the glove size for your set.', 6.350, 'ALG-262'),
('ALG-453', 'ALG-564', 'desk-organiser-and-task-light-set', 'Desk Organiser and Task Light Set',
 'Keep small desk supplies in a tray and clip the rechargeable light to a nearby shelf.',
 'The desk organiser gives pens, clips and other small supplies a place of their own. The separate task light can move between desks or shelves.', 11.100, 'ALG-096'),
('ALG-458', 'ALG-565', 'workbench-light-and-goggles-set', 'Workbench Light and Goggles Set',
 'A rechargeable clip-on light paired with clear safety goggles for the workbench.',
 'Attach the light to the bench or a shelf to illuminate close-up work. The clear goggles come separately in the same set.', 4.750, 'ALG-250'),
('ALG-463', 'ALG-566', 'canvas-tool-roll-and-clip-light-set', 'Canvas Tool Roll and Clip Light Set',
 'A canvas tool roll and a rechargeable clip-on light for working away from your desk.',
 'Unroll the pockets to lay out your tools, then clip the light nearby. The set includes the roll and light. Supply your own tools.', 9.500, 'ALG-443');

START TRANSACTION;

INSERT INTO products (category_id, brand_id, name, slug, sku, short_description, description, specifications, price, is_new, is_active, created_at)
SELECT old.category_id, old.brand_id, r.name, r.slug, r.sku, r.summary, r.description,
       CASE WHEN r.companion_sku IS NULL THEN CONCAT_WS(CHAR(10), 'Light source: LED panel', 'Mount: Spring clip', 'Power: Rechargeable battery')
            ELSE CONCAT_WS(CHAR(10), 'Sold as: One set', CONCAT('Contents: Rechargeable Clip-On Work Light; ', companion.name)) END,
       r.price, old.is_new, 1, old.created_at
FROM light_replacements r
JOIN products old ON old.sku = r.old_sku
LEFT JOIN products companion ON companion.sku = r.companion_sku
WHERE NOT EXISTS (SELECT 1 FROM products p WHERE p.sku = r.sku)
ORDER BY r.sku;

INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary)
SELECT p.id, CONCAT('assets/retail/', LOWER(r.sku), '.webp'), r.name, 0, 1
FROM light_replacements r JOIN products p ON p.sku = r.sku
WHERE NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id = p.id AND i.is_primary = 1);

-- Each set shows both of its actual components after the main packshot.
INSERT INTO product_images (product_id, image_path, alt_text, sort_order, is_primary)
SELECT kit.id, photo.image_path, component.name, pos.n, 0
FROM light_replacements r JOIN products kit ON kit.sku = r.sku
CROSS JOIN (SELECT 1 AS n UNION ALL SELECT 2) pos
JOIN products component ON component.sku = IF(pos.n = 1, 'ALG-562', r.companion_sku)
JOIN product_images photo ON photo.product_id = component.id AND photo.is_primary = 1
WHERE r.companion_sku IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM product_images i WHERE i.product_id = kit.id AND i.sort_order = pos.n);

INSERT INTO product_options (product_id, option_name, option_value, sort_order)
SELECT kit.id, opt.option_name, opt.option_value, opt.sort_order
FROM light_replacements r JOIN products kit ON kit.sku = r.sku
JOIN products old ON old.sku = r.old_sku JOIN product_options opt ON opt.product_id = old.id
WHERE NOT EXISTS (SELECT 1 FROM product_options o WHERE o.product_id = kit.id AND o.option_name = opt.option_name AND o.option_value = opt.option_value);

UPDATE products old JOIN light_replacements r ON old.sku = r.old_sku
JOIN products replacement ON replacement.sku = r.sku
SET old.is_active = 0 WHERE old.is_active = 1;

COMMIT;
DROP TEMPORARY TABLE light_replacements;
