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

    $isMultipart = str_starts_with(strtolower($_SERVER['CONTENT_TYPE'] ?? ''), 'multipart/form-data');
    $data = $isMultipart ? $_POST : request_data();
    $artwork = null;
    $file = $_FILES['logo'] ?? null;
    if ($file !== null && ($file['error'] ?? null) !== UPLOAD_ERR_NO_FILE) {
        if (($file['error'] ?? null) !== UPLOAD_ERR_OK || !is_uploaded_file($file['tmp_name'])
            || $file['size'] < 1 || $file['size'] > 2 * 1024 * 1024) {
            json_response(['success' => false, 'message' => 'Choose a PNG or JPG logo no larger than 2 MB.'], 400);
        }
        $info = @getimagesize($file['tmp_name']);
        if (!$info || !in_array($info['mime'], ['image/png', 'image/jpeg'], true)) {
            json_response(['success' => false, 'message' => 'Choose a valid PNG or JPG logo.'], 400);
        }
        $artwork = file_get_contents($file['tmp_name']);
        if ($artwork === false) {
            throw new RuntimeException('Could not read uploaded artwork.');
        }
    }
    $name = required_text($data, 'name', 120, 'Name');
    $phone = required_text($data, 'phone', 40, 'Phone');
    $address = required_text($data, 'address', 2000, 'Address');
    $notes = optional_text($data, 'notes', 2000, 'Notes');

    $pdo->beginTransaction();
    $cart = load_cart($pdo, $sessionKey, true);
    // Compare the reviewed cart while its lines and prices are locked for this order.
    if (array_key_exists('cart_version', $data) && $data['cart_version'] !== $cart['version']) {
        $pdo->rollBack();
        json_response(['success' => false, 'message' => 'Your cart changed. Review the updated order before placing it.'], 409);
    }
    $rows = $cart['items'];
    if ($rows === []) {
        $pdo->rollBack();
        json_response(['success' => false, 'message' => 'Your cart is empty.'], 422);
    }
    foreach ($rows as $row) {
        if ((int) $row['quantity'] < 50) {
            $pdo->rollBack();
            json_response(['success' => false, 'message' => 'Update each cart line to at least 50 units before checkout.'], 422);
        }
    }
    $orderNumber = 'AG-' . gmdate('ymd') . '-' . strtoupper(bin2hex(random_bytes(3)));
    execute_statement($pdo,
        'INSERT INTO orders (order_number, customer_user_id, customer_name, customer_phone, delivery_address, notes, subtotal, payment_method)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
        [$orderNumber, !empty($_SESSION['user_id']) ? (int) $_SESSION['user_id'] : null, $name, $phone, $address, $notes, $cart['subtotal'], 'pay_on_delivery']);
    $orderId = (int) $pdo->lastInsertId();
    if ($artwork !== null) {
        execute_statement($pdo, 'INSERT INTO order_artwork (order_id, mime_type, image_data) VALUES (?, ?, ?)',
            [$orderId, $info['mime'], $artwork]);
    }
    foreach ($rows as $row) {
        execute_statement($pdo,
            'INSERT INTO order_items (order_id, product_id, product_name, product_sku, unit_price, quantity, line_total, option_label) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
            [$orderId, $row['product_id'], $row['name'], $row['sku'], $row['price'], $row['quantity'], $row['line_total'], $row['option_label']]);
    }
    execute_statement($pdo, 'DELETE FROM cart_items WHERE session_key=?', [$sessionKey]);
    $pdo->commit();
    json_response(['success' => true, 'message' => 'Order placed successfully.', 'data' => [
        'order_number' => $orderNumber, 'subtotal' => $cart['subtotal'],
        'currency' => 'BHD', 'payment_method' => 'pay_on_delivery',
    ]], 201);
} catch (Throwable $exception) {
    if (isset($pdo) && $pdo instanceof PDO && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    api_error($exception, 'Your order could not be placed.');
}
