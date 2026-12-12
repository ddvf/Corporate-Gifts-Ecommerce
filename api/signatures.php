<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

// A small card index for this collection only. Full details still use product.php.
try {
    $rows = execute_statement(db(), "SELECT p.id, p.name, p.slug, p.sku, p.price, p.specifications,
            c.name AS category_name, c.slug AS category_slug,
            (SELECT pi.image_path FROM product_images pi WHERE pi.product_id = p.id
             ORDER BY pi.is_primary DESC, pi.sort_order, pi.id LIMIT 1) AS image
        FROM products p
        INNER JOIN categories c ON c.id = p.category_id
        WHERE p.is_active = 1 AND p.sku LIKE 'QF-%'
        ORDER BY p.id");

    $cards = [];
    while ($row = $rows->fetch()) {
        foreach (specification_items($row['specifications']) as $spec) {
            if ($spec['label'] !== 'Catalogue page' || (int) $spec['value'] < 1) {
                continue;
            }
            $cards[] = [
                'id' => (int) $row['id'],
                'name' => $row['name'],
                'slug' => $row['slug'],
                'sku' => $row['sku'],
                'price' => $row['price'] === null ? null : number_format((float) $row['price'], 3, '.', ''),
                'currency' => 'BHD',
                'image' => catalogue_image_path($row['image']),
                'category' => ['name' => $row['category_name'], 'slug' => $row['category_slug']],
                'catalogue_page' => (int) $spec['value'],
            ];
            break;
        }
    }
    json_response(['success' => true, 'message' => 'OK', 'data' => $cards]);
} catch (Throwable $exception) {
    api_error($exception, 'Signature gifts could not be loaded.');
}
