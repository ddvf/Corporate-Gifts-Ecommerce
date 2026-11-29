<?php
// Session-backed preview until the team's cart and order endpoints are integrated.
declare(strict_types=1);
require_once __DIR__ . '/db.php';
session_set_cookie_params(['httponly' => true, 'samesite' => 'Lax', 'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off']);
session_start();
header('Vary: Cookie');

function cart_failure(string $message, int $status): void {
    json_response(['success' => false, 'message' => $message], $status);
}

function cart_snapshot(array $quantities): array {
    $items = [];
    $total = 0;
    $count = 0;
    if ($quantities) {
        $marks = implode(',', array_fill(0, count($quantities), '?'));
        $rows = execute_statement(db(), "SELECT id, slug, sku, name, price FROM products WHERE is_active=1 AND id IN ($marks) ORDER BY name", array_keys($quantities));
        foreach ($rows as $row) {
            $id = (int)$row['id'];
            $qty = $quantities[$id];
            $price = (int)round((float)$row['price'] * 1000);
            $items[] = ['id' => $id, 'slug' => $row['slug'], 'sku' => $row['sku'], 'name' => $row['name'],
                'price' => $row['price'], 'quantity' => $qty, 'line_total' => number_format($qty * $price / 1000, 3, '.', '')];
            $count += $qty;
            $total += $qty * $price;
        }
    }
    return ['items' => $items, 'count' => $count, 'currency' => 'BHD', 'total' => number_format($total / 1000, 3, '.', '')];
}

try {
    $method = $_SERVER['REQUEST_METHOD'];
    $cart = $_SESSION['catalogue_cart'] ?? [];
    if ($method !== 'GET') {
        if (!in_array($method, ['POST', 'PUT', 'DELETE'], true)) cart_failure('Method unavailable.', 405);
        if (strtolower(explode(';', $_SERVER['CONTENT_TYPE'] ?? '')[0]) !== 'application/json'
            || ($_SERVER['HTTP_SEC_FETCH_SITE'] ?? '') === 'cross-site') cart_failure('Invalid cart request.', 403);
        $body = json_decode(file_get_contents('php://input'), true);
        $id = $body['product_id'] ?? null;
        $qty = $body['quantity'] ?? null;
        if (!is_int($id) || $id < 1) cart_failure('Choose a valid product.', 422);
        if ($method === 'DELETE') {
            unset($cart[$id]);
        } else {
            if (!is_int($qty) || $qty < 1 || $qty > 9999) cart_failure('Enter a quantity between 1 and 9,999.', 422);
            if (!execute_statement(db(), 'SELECT id FROM products WHERE id=? AND is_active=1', [$id])->fetchColumn()) cart_failure('This product is no longer available.', 404);
            $quantity = $method === 'POST' ? ($cart[$id] ?? 0) + $qty : $qty;
            if ($quantity > 9999) cart_failure('A cart can contain up to 9,999 of this product.', 422);
            $cart[$id] = $quantity;
        }
    }
    $data = cart_snapshot($cart);
    $_SESSION['catalogue_cart'] = array_column($data['items'], 'quantity', 'id');
    session_write_close();
    json_response(['success' => true, 'data' => $data]);
} catch (Throwable $error) {
    error_log('Could not load the catalogue cart.');
    cart_failure('Your cart could not be updated. Please try again.', 503);
}
