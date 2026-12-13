<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';
require_once __DIR__ . '/quote-notification.php';

function reject_quote(string $message, int $status = 400): never
{
    json_response(['success' => false, 'message' => $message], $status);
}

// Store artwork with the request, outside the publicly served image directory.
function quote_logo(string $key, bool $required): ?string
{
    $file = $_FILES[$key] ?? null;
    if (!$file || $file['error'] === UPLOAD_ERR_NO_FILE) {
        if ($required) {
            reject_quote('A logo is missing. Check your files and try again.');
        }
        return null;
    }
    if ($file['error'] !== UPLOAD_ERR_OK || $file['size'] < 1 || $file['size'] > 2097152
        || !is_uploaded_file($file['tmp_name'])) {
        reject_quote('Choose PNG or JPG logos up to 2 MB each.');
    }
    $info = @getimagesize($file['tmp_name']);
    if (!$info || !in_array($info['mime'], ['image/png', 'image/jpeg'], true)) {
        reject_quote('Choose a valid PNG or JPG logo.');
    }
    $bytes = file_get_contents($file['tmp_name']);
    if ($bytes === false) {
        throw new RuntimeException('Unable to read the uploaded logo.');
    }
    return $bytes;
}

$method = commerce_method(['GET', 'POST']);
$sessionKey = start_commerce_session();
$userId = isset($_SESSION['user_id']) ? (int) $_SESSION['user_id'] : null;
try {
    $pdo = db();
    if ($method === 'GET') {
        if (!$userId) {
            reject_quote('Sign in to view your quote requests.', 401);
        }
        $history = execute_statement($pdo,
            "SELECT d.reference, q.created_at, q.quantity, q.product, 'Received' AS status
             FROM quote_details d JOIN quote_requests q ON q.id=d.request_id
             WHERE d.customer_user_id=? ORDER BY d.request_id DESC", [$userId])->fetchAll();
        json_response(['success' => true, 'data' => $history]);
    }

    $data = $_POST;
    if (!$data && (int) ($_SERVER['CONTENT_LENGTH'] ?? 0) > 0) {
        reject_quote('Unable to read this request. Try smaller logo files.', 413);
    }
    $name = required_text($data, 'name', 120, 'Name');
    $email = required_email($data);
    $company = required_text($data, 'company', 160, 'Company');
    $phone = required_text($data, 'phone', 40, 'Phone');
    $location = required_text($data, 'delivery_location', 255, 'Delivery location');
    $date = optional_text($data, 'required_date', 10, 'Required date');
    $today = new DateTimeImmutable('today', new DateTimeZone('Asia/Bahrain'));
    if ($date !== null && (!preg_match('/^\d{4}-\d{2}-\d{2}$/D', $date)
        || !checkdate((int) substr($date, 5, 2), (int) substr($date, 8), (int) $date)
        || $date < $today->format('Y-m-d'))) {
        reject_quote('Choose today or a later date.');
    }
    $message = optional_text($data, 'message', 3000, 'Message');
    $logo = quote_logo('logo', ($data['has_logo'] ?? '') === '1');
    $basket = isset($data['cart_version']);
    if ($basket) {
        $choices = json_decode(is_string($data['items'] ?? null) ? $data['items'] : '', true);
        if (!is_array($choices) || !array_is_list($choices)) {
            reject_quote('Review your selected gifts.');
        }
        foreach ($choices as $index => &$choice) {
            if (!is_array($choice) || !in_array($choice['mode'] ?? null, ['shared', 'custom', 'none'], true)) {
                reject_quote('Choose a logo option for each gift.');
            }
            $choice['instructions'] = optional_text($choice, 'instructions', 600, 'Branding instructions');
            $choice['logo'] = $choice['mode'] === 'custom' ? quote_logo("logo_$index", true) : null;
        }
        unset($choice);
    } else {
        $product = required_text($data, 'product', 200, 'Product');
        $quantity = filter_var($data['quantity'] ?? null, FILTER_VALIDATE_INT,
            ['options' => ['min_range' => 50, 'max_range' => 1000000]]);
        if (!$quantity) {
            reject_quote('Choose at least 50 units, up to 1,000,000.');
        }
        $items = [['name' => $product, 'quantity' => $quantity]];
        $choices = [['mode' => $logo ? 'shared' : 'none', 'instructions' => null, 'logo' => null]];
    }

    $pdo->beginTransaction();
    if ($basket) {
        // The server owns product identity and quantity. Bind artwork to the reviewed order of lines.
        $cart = load_cart($pdo, $sessionKey, true);
        $items = $cart['items'];
        if (!$items || $cart['version'] !== $data['cart_version'] || count($items) !== count($choices)
            || min(array_column($items, 'quantity')) < 50) {
            $pdo->rollBack();
            reject_quote('Your selection changed. Refresh the basket and check the quantities before resending.', 409);
        }
        $product = count($items) === 1 ? $items[0]['name'] : count($items) . ' selected gifts';
        $quantity = $cart['item_count'];
    }
    $usesShared = in_array('shared', array_column($choices, 'mode'), true);
    execute_statement($pdo,
        'INSERT INTO quote_requests (name,email,company,product,quantity,message) VALUES (?,?,?,?,?,?)',
        [$name, $email, $company, $product, $quantity, $message]);
    $id = (int) $pdo->lastInsertId();
    $reference = sprintf('AQ-%s-%05d', $today->format('Y'), $id);
    execute_statement($pdo,
        'INSERT INTO quote_details (request_id,reference,customer_user_id,phone,delivery_location,required_date,logo)
         VALUES (?,?,?,?,?,?,?)', [$id, $reference, $userId, $phone, $location, $date, $usesShared ? $logo : null]);
    foreach ($items as $index => $item) {
        $choice = $choices[$index];
        $mode = $choice['mode'] === 'shared' && !$logo ? 'none' : $choice['mode'];
        execute_statement($pdo,
            'INSERT INTO quote_items (request_id,line_number,product_id,sku,product_name,option_label,quantity,logo_mode,logo,instructions)
             VALUES (?,?,?,?,?,?,?,?,?,?)',
            [$id, $index + 1, $item['product_id'] ?? null, $item['sku'] ?? null, $item['name'],
             $item['option_label'] ?? null, $item['quantity'], $mode, $choice['logo'], $choice['instructions']]);
    }
    if ($basket) {
        execute_statement($pdo, 'DELETE FROM cart_items WHERE session_key=?', [$sessionKey]);
    }
    $pdo->commit();
} catch (Throwable $exception) {
    if (isset($pdo) && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    api_error($exception, 'Your quote request could not be saved. Please try again.');
}

// A mail outage must never trigger duplicate submissions of an already saved request.
try {
    notify_sales($pdo, $id);
} catch (Throwable $exception) {
    error_log("Notification pending for $reference");
}
json_response(['success' => true, 'message' => 'Quote request received.',
    'data' => ['request_id' => $id, 'reference' => $reference]], 201);
