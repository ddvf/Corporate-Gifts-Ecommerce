-- Correct the display name in existing catalogue and journal content.
USE shop;
START TRANSACTION;

UPDATE brands
SET name = 'AlQoud Gifts Catalogue'
WHERE slug = 'alqoud-catalogue' AND BINARY name = 'Alqoud Gifts Catalogue';

UPDATE products
SET description = REPLACE(description, 'Alqoud Gifts', 'AlQoud Gifts')
WHERE BINARY description LIKE '%Alqoud Gifts%';

UPDATE blog_posts
SET author = IF(BINARY author = 'Alqoud Gifts', 'AlQoud Gifts', author),
    content = REPLACE(content, 'Alqoud Gifts', 'AlQoud Gifts')
WHERE BINARY author = 'Alqoud Gifts' OR BINARY content LIKE '%Alqoud Gifts%';

COMMIT;
