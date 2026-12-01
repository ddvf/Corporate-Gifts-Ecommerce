<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $slug = query_slug('slug');

    $row = execute_statement(
        $pdo,
        'SELECT p.id, p.name, p.slug, p.sku, p.short_description, p.description, p.specifications,
                p.price, p.is_new, p.created_at, p.category_id,
                c.name AS category_name, c.slug AS category_slug,
                b.name AS brand_name, b.slug AS brand_slug,
                (
                    SELECT pi.image_path
                    FROM product_images pi
                    WHERE pi.product_id = p.id
                    ORDER BY pi.is_primary DESC, pi.sort_order ASC, pi.id ASC
                    LIMIT 1
                ) AS image
         FROM products p
         INNER JOIN categories c ON c.id = p.category_id
         INNER JOIN brands b ON b.id = p.brand_id
         WHERE p.slug = ? AND p.is_active = 1',
        [$slug]
    )->fetch();

    if ($row === false) {
        json_response([
            'success' => false,
            'message' => 'Product not found.',
        ], 404);
    }

    $images = execute_statement(
        $pdo,
        'SELECT id, image_path, alt_text, sort_order, is_primary
         FROM product_images
         WHERE product_id = ?
         ORDER BY is_primary DESC, sort_order ASC, id ASC',
        [(int) $row['id']]
    )->fetchAll();

    $imageList = [];
    foreach ($images as $image) {
        $imageList[] = [
            'id' => (int) $image['id'],
            'path' => catalogue_image_path($image['image_path']),
            'alt' => $image['alt_text'] !== null ? (string) $image['alt_text'] : (string) $row['name'],
            'sort_order' => (int) $image['sort_order'],
            'is_primary' => (int) $image['is_primary'] === 1,
        ];
    }

    $optionRows = execute_statement(
        $pdo,
        'SELECT id, option_name, option_value
         FROM product_options
         WHERE product_id = ?
         ORDER BY sort_order ASC, option_name ASC, id ASC',
        [(int) $row['id']]
    )->fetchAll();

    $relatedRows = execute_statement(
        $pdo,
        'SELECT p.id, p.name, p.slug, p.sku, p.short_description, p.price,
                p.is_new, p.created_at,
                c.name AS category_name, c.slug AS category_slug,
                b.name AS brand_name, b.slug AS brand_slug,
                (
                    SELECT pi.image_path
                    FROM product_images pi
                    WHERE pi.product_id = p.id
                    ORDER BY pi.is_primary DESC, pi.sort_order ASC, pi.id ASC
                    LIMIT 1
                ) AS image
         FROM products p
         INNER JOIN categories c ON c.id = p.category_id
         INNER JOIN brands b ON b.id = p.brand_id
         WHERE p.category_id = ? AND p.id <> ? AND p.is_active = 1
         ORDER BY p.created_at DESC, p.id DESC
         LIMIT 4',
        [(int) $row['category_id'], (int) $row['id']]
    )->fetchAll();

    $related = [];
    foreach ($relatedRows as $relatedRow) {
        $related[] = product_card($relatedRow);
    }

    $product = product_card($row);
    $product['description'] = (string) $row['description'];
    $product['specifications'] = $row['specifications'] !== null ? (string) $row['specifications'] : '';
    $product['specification_items'] = specification_items(
        $row['specifications'] !== null ? (string) $row['specifications'] : null
    );
    $product['images'] = $imageList;
    $product['options'] = group_options($optionRows);
    $product['related'] = $related;

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => $product,
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'The product could not be loaded.');
}
