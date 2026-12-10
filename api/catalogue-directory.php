<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';
require_get();

try {
    $rows = db()->query(
        'SELECT p.slug, p.name, p.sku, c.slug AS category,
                (SELECT pi.image_path FROM product_images pi WHERE pi.product_id = p.id
                 ORDER BY pi.is_primary DESC, pi.sort_order, pi.id LIMIT 1) AS image
         FROM products p JOIN categories c ON c.id = p.category_id
         WHERE p.is_active = 1 ORDER BY p.created_at DESC, p.id DESC'
    )->fetchAll();
    foreach ($rows as &$row) {
        $row['image'] = catalogue_image_path($row['image']);
    }
    unset($row);
    json_response(['success' => true, 'data' => $rows]);
} catch (Throwable $exception) {
    api_error($exception, 'The catalogue directory could not be loaded.');
}
