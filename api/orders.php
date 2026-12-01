<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';

$method = commerce_method(['GET', 'POST']);
$sessionKey = start_commerce_session();

try {
    $pdo = db();
    if ($method === 'GET') {
        if (($_GET['mine'] ?? null) !== '1') {
            json_response(['success' => false, 'message' => 'Use mine=1 to request your order history.'], 400);
        }
        if (empty($_SESSION['user_id'])) {
            json_response(['success' => false, 'message' => 'Sign in to view your orders.'], 401);
        }
        $orders = execute_statement($pdo,
            'SELECT id, order_number, subtotal, payment_method, status, created_at FROM orders WHERE customer_user_id=? ORDER BY created_at DESC, id DESC',
            [(int) $_SESSION['user_id']])->fetchAll();
        foreach ($orders as &$order) {
            $order['id'] = (int) $order['id'];
            $order['subtotal'] = number_format((float) $order['subtotal'], 3, '.', '');
        }
        unset($order);
        json_response(['success' => true, 'message' => 'OK', 'data' => $orders]);
    }

    $data = request_data();
    $name = required_text($data, 'name', 120, 'Name');
    $phone = required_text($data, 'phone', 40, 'Phone');
    $address = required_text($data, 'address', 2000, 'Address');
    $notes = optional_text($data, 'notes', 2000, 'Notes');

    $pdo->beginTransaction();
    $rows = execute_statement($pdo,
        'SELECT ci.product_id, ci.quantity, ci.option_label, p.name, p.sku, p.price FROM cart_items ci
         INNER JOIN products p ON p.id=ci.product_id WHERE ci.session_key=? AND p.is_active=1 FOR UPDATE', [$sessionKey])->fetchAll();
    if ($rows === []) {
        $pdo->rollBack();
        json_response(['success' => false, 'message' => 'Your cart is empty.'], 422);
    }
    $subtotal = 0;
    foreach ($rows as $row) {
        if ((int) $row['quantity'] < 50) {
            $pdo->rollBack();
            json_response(['success' => false, 'message' => 'Update each cart line to at least 50 units before checkout.'], 422);
        }
        $subtotal += (int) round((float) $row['price'] * 1000) * (int) $row['quantity'];
    }
    $orderNumber = 'AG-' . gmdate('ymd') . '-' . strtoupper(bin2hex(random_bytes(3)));
    execute_statement($pdo,
        'INSERT INTO orders (order_number, customer_user_id, customer_name, customer_phone, delivery_address, notes, subtotal, payment_method)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
        [$orderNumber, !empty($_SESSION['user_id']) ? (int) $_SESSION['user_id'] : null, $name, $phone, $address, $notes, amount_from_fils($subtotal), 'pay_on_delivery']);
    $orderId = (int) $pdo->lastInsertId();
    foreach ($rows as $row) {
        $lineTotal = (int) round((float) $row['price'] * 1000) * (int) $row['quantity'];
        execute_statement($pdo,
            'INSERT INTO order_items (order_id, product_id, product_name, product_sku, unit_price, quantity, line_total, option_label) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
            [$orderId, (int) $row['product_id'], (string) $row['name'], (string) $row['sku'], (string) $row['price'], (int) $row['quantity'], amount_from_fils($lineTotal), $row['option_label']]);
    }
    execute_statement($pdo, 'DELETE FROM cart_items WHERE session_key=?', [$sessionKey]);
    $pdo->commit();
    json_response(['success' => true, 'message' => 'Order placed successfully.', 'data' => [
        'order_number' => $orderNumber, 'subtotal' => amount_from_fils($subtotal),
        'currency' => 'BHD', 'payment_method' => 'pay_on_delivery',
    ]], 201);
} catch (Throwable $exception) {
    if (isset($pdo) && $pdo instanceof PDO && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    api_error($exception, 'Your order could not be placed.');
}
