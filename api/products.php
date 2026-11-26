<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $category = query_category();
    $brandSlugs = query_brand_slugs();
    $search = query_string('search', 100);
    $sort = query_sort();
    $page = query_int('page', 1, 1, 10000);
    $perPage = query_int('per_page', 12, 1, 48);
    $newOnly = query_new_flag();

    if ($category !== null) {
        if (is_int($category)) {
            $exists = execute_statement($pdo, 'SELECT id FROM categories WHERE id = ?', [$category])->fetchColumn();
        } else {
            $exists = execute_statement($pdo, 'SELECT id FROM categories WHERE slug = ?', [$category])->fetchColumn();
        }
        if ($exists === false) {
            json_response([
                'success' => false,
                'message' => 'Category not found.',
            ], 404);
        }
    }

    if ($brandSlugs !== []) {
        $placeholders = implode(', ', array_fill(0, count($brandSlugs), '?'));
        $found = execute_statement(
            $pdo,
            "SELECT slug FROM brands WHERE slug IN ($placeholders)",
            $brandSlugs
        )->fetchAll();
        if (count($found) !== count($brandSlugs)) {
            json_response([
                'success' => false,
                'message' => 'Brand not found.',
            ], 404);
        }
    }

    $where = ['p.is_active = 1'];
    $params = [];

    if (is_int($category)) {
        $where[] = 'c.id = ?';
        $params[] = $category;
    } elseif (is_string($category)) {
        $where[] = 'c.slug = ?';
        $params[] = $category;
    }

    if ($brandSlugs !== []) {
        $placeholders = implode(', ', array_fill(0, count($brandSlugs), '?'));
        $where[] = "b.slug IN ($placeholders)";
        foreach ($brandSlugs as $slug) {
            $params[] = $slug;
        }
    }

    if ($search !== null) {
        $where[] = "(p.name LIKE ? ESCAPE '\\\\' OR p.short_description LIKE ? ESCAPE '\\\\'
            OR p.sku LIKE ? ESCAPE '\\\\' OR c.name LIKE ? ESCAPE '\\\\' OR b.name LIKE ? ESCAPE '\\\\')";
        $pattern = like_pattern($search);
        $params[] = $pattern;
        $params[] = $pattern;
        $params[] = $pattern;
        $params[] = $pattern;
        $params[] = $pattern;
    }

    if ($newOnly) {
        $where[] = 'p.is_new = 1';
    }

    $whereSql = implode(' AND ', $where);
    $fromSql = 'FROM products p
        INNER JOIN categories c ON c.id = p.category_id
        INNER JOIN brands b ON b.id = p.brand_id
        WHERE ' . $whereSql;

    $total = (int) execute_statement($pdo, 'SELECT COUNT(*) ' . $fromSql, $params)->fetchColumn();
    $totalPages = $total === 0 ? 0 : (int) ceil($total / $perPage);
    $filters = [
        'category' => $category,
        'brand' => $brandSlugs,
        'search' => $search,
        'sort' => $sort,
        'new' => $newOnly,
    ];

    if ($totalPages > 0 && $page > $totalPages) {
        json_response([
            'success' => false,
            'message' => 'Page not found.',
            'meta' => [
                'page' => $page,
                'per_page' => $perPage,
                'total' => $total,
                'total_pages' => $totalPages,
                'filters' => $filters,
            ],
        ], 404);
    }

    $offset = ($page - 1) * $perPage;
    $limit = $perPage;

    $listSql = 'SELECT p.id, p.name, p.slug, p.sku, p.short_description, p.price,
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
        ' . $fromSql . '
        ORDER BY ' . product_order_sql($sort) . '
        LIMIT ' . $limit . ' OFFSET ' . $offset;

    $rows = execute_statement($pdo, $listSql, $params)->fetchAll();
    $cards = [];
    foreach ($rows as $row) {
        $cards[] = product_card($row);
    }

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => $cards,
        'meta' => [
            'page' => $page,
            'per_page' => $perPage,
            'total' => $total,
            'total_pages' => $totalPages,
            'filters' => $filters,
        ],
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'Products could not be loaded.');
}
