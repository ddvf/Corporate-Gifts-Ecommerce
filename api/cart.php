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
    $productId = filter_var($data['product_id'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if ($productId === false) {
        json_response(['success' => false, 'message' => 'Choose a valid product.'], 400);
    }
    $ids = $data['option_ids'] ?? [];
    if (!is_array($ids) || !array_is_list($ids) || count($ids) > 16) {
        json_response(['success' => false, 'message' => 'Invalid product options.'], 400);
    }
    foreach ($ids as $id) {
        if (!is_int($id) || $id < 1) {
            json_response(['success' => false, 'message' => 'Invalid product option.'], 400);
        }
    }
    sort($ids, SORT_NUMERIC);
    $key = implode(',', $ids);
    if ($method === 'DELETE') {
        execute_statement($pdo, 'DELETE FROM cart_items WHERE session_key=? AND product_id=? AND option_key=?', [$sessionKey, $productId, $key]);
        cart_response($pdo, $sessionKey);
    }
    $quantity = filter_var($data['quantity'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 50, 'max_range' => 65535]]);
    if ($quantity === false) {
        json_response(['success' => false, 'message' => 'Enter a whole quantity from 50 to 65,535.'], 400);
    }
    $product = execute_statement($pdo, 'SELECT price FROM products WHERE id=? AND is_active=1', [$productId])->fetch();
    if (!$product) {
        json_response(['success' => false, 'message' => 'Product not found.'], 404);
    }
    if ($product['price'] === null) {
        json_response(['success' => false, 'message' => 'This product is currently unavailable.'], 422);
    }
    if ($method === 'PUT') {
        execute_statement($pdo, 'UPDATE cart_items SET quantity=? WHERE session_key=? AND product_id=? AND option_key=?', [$quantity, $sessionKey, $productId, $key]);
        cart_response($pdo, $sessionKey);
    }
    $labels = [];
    if ($ids) {
        $marks = implode(',', array_fill(0, count($ids), '?'));
        $rows = execute_statement($pdo, "SELECT option_name, option_value FROM product_options WHERE product_id=? AND id IN ($marks) ORDER BY option_name", array_merge([$productId], $ids))->fetchAll();
        if (count($rows) !== count($ids) || count(array_unique(array_column($rows, 'option_name'))) !== count($ids)) {
            json_response(['success' => false, 'message' => 'Choose one valid value per product option.'], 400);
        }
        foreach ($rows as $row) {
            $labels[] = $row['option_name'] . ': ' . $row['option_value'];
        }
    }
    $label = implode(' · ', $labels);
    if (mb_strlen($label) > 600) {
        json_response(['success' => false, 'message' => 'Product options are too long.'], 400);
    }
    $pdo->beginTransaction();
    $current = execute_statement($pdo, 'SELECT id, quantity FROM cart_items WHERE session_key=? AND product_id=? AND option_key=? FOR UPDATE', [$sessionKey, $productId, $key])->fetch();
    if ($current) {
        $total = (int) $current['quantity'] + $quantity;
        if ($total > 65535) {
            $pdo->rollBack();
            json_response(['success' => false, 'message' => 'A cart line can contain up to 65,535 units.'], 400);
        }
        execute_statement($pdo, 'UPDATE cart_items SET quantity=? WHERE id=?', [$total, (int) $current['id']]);
    } else {
        execute_statement($pdo, 'INSERT INTO cart_items (session_key, product_id, option_key, option_label, quantity) VALUES (?, ?, ?, ?, ?)', [$sessionKey, $productId, $key, $label, $quantity]);
    }
    $pdo->commit();
    cart_response($pdo, $sessionKey);
} catch (Throwable $exception) {
    if (isset($pdo) && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    api_error($exception, 'The cart could not be updated.');
}
