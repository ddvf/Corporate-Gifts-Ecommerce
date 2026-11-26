<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $rows = execute_statement(
        $pdo,
        'SELECT b.id, b.name, b.slug, b.description, b.logo_path, b.sort_order,
                (
                    SELECT COUNT(*)
                    FROM products p
                    WHERE p.brand_id = b.id AND p.is_active = 1
                ) AS product_count
         FROM brands b
         ORDER BY b.sort_order ASC, b.name ASC'
    )->fetchAll();

    $brands = [];
    foreach ($rows as $row) {
        $brands[] = [
            'id' => (int) $row['id'],
            'name' => (string) $row['name'],
            'slug' => (string) $row['slug'],
            'description' => $row['description'] !== null ? (string) $row['description'] : null,
            'logo' => $row['logo_path'] !== null ? (string) $row['logo_path'] : null,
            'sort_order' => (int) $row['sort_order'],
            'product_count' => (int) $row['product_count'],
        ];
    }

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => $brands,
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'Brands could not be loaded.');
}
