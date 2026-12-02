<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

/**
 * @return array{id:int,name:string}|null
 */
function current_user(): ?array
{
    if (session_status() !== PHP_SESSION_ACTIVE) {
        session_start(['read_and_close' => true]);
    }

    $id = $_SESSION['user_id'] ?? null;
    $name = $_SESSION['user_name'] ?? null;

    if (!(is_int($id) || (is_string($id) && ctype_digit($id)))) {
        return null;
    }
    if (!is_string($name) || trim($name) === '') {
        return null;
    }

    return ['id' => (int) $id, 'name' => mb_substr(trim($name), 0, 80)];
}

$method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));

if ($method === 'OPTIONS') {
    http_response_code(204);
    header('Allow: GET, POST, OPTIONS');
    exit;
}

if ($method !== 'GET' && $method !== 'POST') {
    header('Allow: GET, POST, OPTIONS');
    json_response(['success' => false, 'message' => 'Method not allowed.'], 405);
}

try {
    $pdo = db();
    $user = current_user();

    if ($method === 'GET') {
        $productId = query_int('product_id', 0, 1, 999999999);
        if ($productId === 0) {
            json_response(['success' => false, 'message' => 'product_id is required.'], 400);
        }

        $rows = execute_statement(
            $pdo,
            'SELECT id, name, rating, comment, created_at
             FROM reviews
             WHERE product_id = ?
             ORDER BY created_at DESC, id DESC
             LIMIT 100',
            [$productId]
        )->fetchAll();

        $summary = execute_statement(
            $pdo,
            'SELECT COUNT(*) AS total, AVG(rating) AS average FROM reviews WHERE product_id = ?',
            [$productId]
        )->fetch();

        $reviews = [];
        foreach ($rows as $row) {
            $reviews[] = [
                'id' => (int) $row['id'],
                'name' => (string) $row['name'],
                'rating' => (int) $row['rating'],
                'comment' => (string) $row['comment'],
                'created_at' => (string) $row['created_at'],
            ];
        }

        json_response([
            'success' => true,
            'message' => 'OK',
            'data' => [
                'reviews' => $reviews,
                'count' => (int) $summary['total'],
                'average' => $summary['average'] !== null ? round((float) $summary['average'], 1) : null,
                'user' => $user !== null ? $user['name'] : null,
            ],
        ]);
    }

    if ($user === null) {
        json_response(['success' => false, 'message' => 'Please sign in to write a review.'], 401);
    }

    $raw = (string) file_get_contents('php://input');
    if ($raw === '' || strlen($raw) > 10000) {
        json_response(['success' => false, 'message' => 'Invalid request.'], 400);
    }

    $input = json_decode($raw, true);
    if (!is_array($input)) {
        json_response(['success' => false, 'message' => 'Invalid request.'], 400);
    }

    $productId = filter_var($input['product_id'] ?? null, FILTER_VALIDATE_INT);
    $rating = filter_var($input['rating'] ?? null, FILTER_VALIDATE_INT);
    $comment = is_string($input['comment'] ?? null) ? trim($input['comment']) : '';

    if ($productId === false || $productId < 1) {
        json_response(['success' => false, 'message' => 'A valid product is required.'], 400);
    }
    if ($rating === false || $rating < 1 || $rating > 5) {
        json_response(['success' => false, 'message' => 'Rating must be between 1 and 5.'], 400);
    }
    if ($comment === '' || mb_strlen($comment) > 1000) {
        json_response(['success' => false, 'message' => 'Comment is required (maximum 1000 characters).'], 400);
    }

    $product = execute_statement(
        $pdo,
        'SELECT id FROM products WHERE id = ? AND is_active = 1',
        [$productId]
    )->fetch();

    if ($product === false) {
        json_response(['success' => false, 'message' => 'Product not found.'], 404);
    }

    execute_statement(
        $pdo,
        'INSERT INTO reviews (product_id, name, rating, comment) VALUES (?, ?, ?, ?)',
        [$productId, $user['name'], $rating, $comment]
    );

    json_response([
        'success' => true,
        'message' => 'Thank you for your review.',
        'data' => [
            'id' => (int) $pdo->lastInsertId(),
            'name' => $user['name'],
            'rating' => $rating,
            'comment' => $comment,
        ],
    ], 201);
} catch (Throwable $exception) {
    api_error($exception, 'The reviews could not be processed.');
}