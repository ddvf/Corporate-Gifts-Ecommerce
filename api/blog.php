<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $page = query_int('page', 1, 1, 10000);
    $perPage = query_int('per_page', 6, 1, 24);

    $total = (int) execute_statement(
        $pdo,
        'SELECT COUNT(*) FROM blog_posts WHERE is_published = 1'
    )->fetchColumn();
    $totalPages = $total === 0 ? 0 : (int) ceil($total / $perPage);

    if ($totalPages > 0 && $page > $totalPages) {
        json_response([
            'success' => false,
            'message' => 'Page not found.',
            'meta' => [
                'page' => $page,
                'per_page' => $perPage,
                'total' => $total,
                'total_pages' => $totalPages,
            ],
        ], 404);
    }

    $offset = ($page - 1) * $perPage;

    $rows = execute_statement(
        $pdo,
        'SELECT id, title, slug, excerpt, image_path, author, published_at
         FROM blog_posts
         WHERE is_published = 1
         ORDER BY published_at DESC, id DESC
         LIMIT ' . $perPage . ' OFFSET ' . $offset
    )->fetchAll();

    $posts = [];
    foreach ($rows as $row) {
        $posts[] = [
            'id' => (int) $row['id'],
            'title' => (string) $row['title'],
            'slug' => (string) $row['slug'],
            'excerpt' => (string) $row['excerpt'],
            'image' => $row['image_path'] !== null ? (string) $row['image_path'] : null,
            'author' => (string) $row['author'],
            'published_at' => $row['published_at'] !== null ? (string) $row['published_at'] : null,
        ];
    }

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => $posts,
        'meta' => [
            'page' => $page,
            'per_page' => $perPage,
            'total' => $total,
            'total_pages' => $totalPages,
        ],
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'Blog posts could not be loaded.');
}
