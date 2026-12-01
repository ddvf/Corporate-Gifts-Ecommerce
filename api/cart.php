<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';

$method = commerce_method(['GET', 'POST', 'PUT', 'DELETE']);
$sessionKey = start_commerce_session();

try {
    $pdo = db();
    if ($method === 'GET') {
        cart_response($pdo, $sessionKey);
    }

    $data = request_data();
    if ($method === 'POST' || $method === 'PUT') {
        $productId = filter_var($data['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        $quantity = filter_var($data['quantity'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1, 'max_range' => 999]]);
        if ($productId === false || $quantity === false) {
            json_response(['success' => false, 'message' => 'Choose a valid product and a quantity from 1 to 999.'], 400);
        }

        $product = execute_statement($pdo, 'SELECT id FROM products WHERE id=? AND is_active=1', [$productId])->fetchColumn();
        if ($product === false) {
            json_response(['success' => false, 'message' => 'Product not found.'], 404);
        }
        if ($method === 'POST') {
            execute_statement($pdo,
                'INSERT INTO cart_items (session_key, product_id, quantity) VALUES (?, ?, ?)
                 ON DUPLICATE KEY UPDATE quantity=LEAST(quantity + VALUES(quantity), 999)',
                [$sessionKey, $productId, $quantity]);
        } else {
            execute_statement($pdo, 'UPDATE cart_items SET quantity=? WHERE session_key=? AND product_id=?', [$quantity, $sessionKey, $productId]);
        }
    } else {
        $productId = filter_var($data['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
        if ($productId === false) {
            json_response(['success' => false, 'message' => 'Choose a valid product.'], 400);
        }
        execute_statement($pdo, 'DELETE FROM cart_items WHERE session_key=? AND product_id=?', [$sessionKey, $productId]);
    }
    cart_response($pdo, $sessionKey);
} catch (Throwable $exception) {
    api_error($exception, 'The cart could not be updated.');
}
