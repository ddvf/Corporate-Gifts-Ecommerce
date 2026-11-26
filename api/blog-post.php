<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $slug = query_slug('slug');

    $row = execute_statement(
        $pdo,
        'SELECT id, title, slug, excerpt, content, image_path, author, published_at
         FROM blog_posts
         WHERE slug = ? AND is_published = 1',
        [$slug]
    )->fetch();

    if ($row === false) {
        json_response([
            'success' => false,
            'message' => 'Blog post not found.',
        ], 404);
    }

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => [
            'id' => (int) $row['id'],
            'title' => (string) $row['title'],
            'slug' => (string) $row['slug'],
            'excerpt' => (string) $row['excerpt'],
            'content' => (string) $row['content'],
            'image' => $row['image_path'] !== null ? (string) $row['image_path'] : null,
            'author' => (string) $row['author'],
            'published_at' => $row['published_at'] !== null ? (string) $row['published_at'] : null,
        ],
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'The blog post could not be loaded.');
}
