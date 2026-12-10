<?php
/** Shared request validation and session cart helpers for commerce endpoints. */
declare(strict_types=1);

require_once __DIR__ . '/db.php';

function commerce_options(): void
{
    if (strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET')) === 'OPTIONS') {
        http_response_code(204);
        header('Allow: GET, POST, PUT, DELETE, OPTIONS');
        header('Access-Control-Allow-Origin: *');
        header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
        header('Access-Control-Allow-Headers: Content-Type');
        exit;
    }
}

function commerce_method(array $allowed): string
{
    commerce_options();
    $method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));
    if (!in_array($method, $allowed, true)) {
        header('Allow: ' . implode(', ', array_merge($allowed, ['OPTIONS'])));
        json_response(['success' => false, 'message' => 'Method not allowed.'], 405);
    }
    return $method;
}

/** @return array<string, mixed> */
function request_data(): array
{
    $raw = file_get_contents('php://input');
    if ($raw === false || trim($raw) === '') {
        return [];
    }
    $data = json_decode($raw, true);
    if (!is_array($data) || array_is_list($data)) {
        json_response(['success' => false, 'message' => 'Request body must be a JSON object.'], 400);
    }
    return $data;
}

/** @param array<string, mixed> $data */
function required_text(array $data, string $key, int $max, string $label): string
{
    $value = $data[$key] ?? null;
    if (!is_string($value)) {
        json_response(['success' => false, 'message' => $label . ' is required.'], 400);
    }
    $value = trim($value);
    if ($value === '' || mb_strlen($value) > $max || strpos($value, "\0") !== false) {
        json_response(['success' => false, 'message' => 'Please check the ' . strtolower($label) . ' field.'], 400);
    }
    return $value;
}

/** @param array<string, mixed> $data */
function optional_text(array $data, string $key, int $max, string $label): ?string
{
    if (!isset($data[$key]) || $data[$key] === '') {
        return null;
    }
    if (!is_string($data[$key]) || mb_strlen(trim($data[$key])) > $max) {
        json_response(['success' => false, 'message' => 'Please check the ' . strtolower($label) . ' field.'], 400);
    }
    $value = trim($data[$key]);
    return $value === '' ? null : $value;
}

/** @param array<string, mixed> $data */
function required_email(array $data): string
{
    $email = required_text($data, 'email', 254, 'Email');
    if (filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
        json_response(['success' => false, 'message' => 'Enter a valid email address.'], 400);
    }
    return mb_strtolower($email);
}

function start_commerce_session(): string
{
    if (session_status() !== PHP_SESSION_ACTIVE) {
        session_set_cookie_params([
            'httponly' => true,
            'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
            'samesite' => 'Lax',
            'path' => '/',
        ]);
        if (!session_start(['use_strict_mode' => 1, 'use_only_cookies' => 1])) {
            json_response(['success' => false, 'message' => 'The session could not be started.'], 500);
        }
    }
    // Keep the existing cart key when sign-in or logout rotates the session ID.
    return $_SESSION['cart_key'] ??= hash('sha256', session_id());
}

/** @return array{items:list<array<string,mixed>>,subtotal:string,item_count:int,version:string} */
function load_cart(PDO $pdo, string $sessionKey, bool $forUpdate = false): array
{
    $rows = execute_statement($pdo,
        'SELECT ci.product_id, ci.quantity, ci.option_label, ci.option_key, p.name, p.slug, p.sku, p.price,
                (SELECT pi.image_path FROM product_images pi WHERE pi.product_id=p.id
                 ORDER BY pi.is_primary DESC, pi.sort_order ASC, pi.id ASC LIMIT 1) AS image
         FROM cart_items ci INNER JOIN products p ON p.id=ci.product_id
         WHERE ci.session_key=? AND p.is_active=1 AND p.price IS NOT NULL ORDER BY ci.created_at ASC, ci.id ASC'
        . ($forUpdate ? ' FOR UPDATE' : ''), [$sessionKey])->fetchAll();

    $subtotal = 0;
    $itemCount = 0;
    $items = [];
    foreach ($rows as $row) {
        $quantity = (int) $row['quantity'];
        $lineTotal = (int) round((float) $row['price'] * 1000) * $quantity;
        $subtotal += $lineTotal;
        $itemCount += $quantity;
        $items[] = [
            'product_id' => (int) $row['product_id'], 'name' => (string) $row['name'],
            'slug' => (string) $row['slug'], 'sku' => (string) $row['sku'],
            'price' => number_format((float) $row['price'], 3, '.', ''),
            'option_ids' => $row['option_key'] === '' ? [] : array_map('intval', explode(',', $row['option_key'])),
            'option_label' => $row['option_label'],
            'quantity' => $quantity, 'line_total' => amount_from_fils($lineTotal),
            'image' => catalogue_image_path($row['image']),
        ];
    }
    return [
        'items' => $items, 'subtotal' => amount_from_fils($subtotal), 'item_count' => $itemCount,
        'version' => hash('sha256', json_encode($items, JSON_THROW_ON_ERROR)),
    ];
}

function cart_response(PDO $pdo, string $sessionKey): void
{
    $cart = load_cart($pdo, $sessionKey);
    json_response(['success' => true, 'message' => 'OK', 'data' => $cart + ['currency' => 'BHD']]);
}

function amount_from_fils(int $amount): string
{
    return number_format($amount / 1000, 3, '.', '');
}
