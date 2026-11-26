<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $rows = execute_statement(
        $pdo,
        'SELECT c.id, c.name, c.slug, c.description, c.image_path, c.sort_order,
                (
                    SELECT COUNT(*)
                    FROM products p
                    WHERE p.category_id = c.id AND p.is_active = 1
                ) AS product_count
         FROM categories c
         ORDER BY c.sort_order ASC, c.name ASC'
    )->fetchAll();

    $categories = [];
    foreach ($rows as $row) {
        $categories[] = [
            'id' => (int) $row['id'],
            'name' => (string) $row['name'],
            'slug' => (string) $row['slug'],
            'description' => $row['description'] !== null ? (string) $row['description'] : null,
            'image' => $row['image_path'] !== null ? (string) $row['image_path'] : null,
            'sort_order' => (int) $row['sort_order'],
            'product_count' => (int) $row['product_count'],
        ];
    }

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => $categories,
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'Categories could not be loaded.');
}
