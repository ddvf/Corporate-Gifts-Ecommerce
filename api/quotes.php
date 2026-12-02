<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';

commerce_method(['POST']);
try {
    $pdo = db();
    $data = $_POST;
    $name = required_text($data, 'name', 120, 'Name');
    $email = required_email($data);
    $company = required_text($data, 'company', 160, 'Company');
    $product = required_text($data, 'product', 200, 'Product');
    $quantity = filter_var($data['quantity'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1, 'max_range' => 1000000]]);
    if ($quantity === false) {
        json_response(['success' => false, 'message' => 'Quantity must be a positive whole number.'], 400);
    }
    $message = optional_text($data, 'message', 3000, 'Message');
    $logoPath = null;
    $savedFile = null;

    if (isset($_FILES['logo']) && $_FILES['logo']['error'] !== UPLOAD_ERR_NO_FILE) {
        $file = $_FILES['logo'];
        if ($file['error'] !== UPLOAD_ERR_OK || !is_uploaded_file($file['tmp_name'])) {
            json_response(['success' => false, 'message' => 'The logo upload failed.'], 400);
        }
        if ((int) $file['size'] < 1 || (int) $file['size'] > 2 * 1024 * 1024) {
            json_response(['success' => false, 'message' => 'Logo files must be 2 MB or smaller.'], 400);
        }
        $mime = (new finfo(FILEINFO_MIME_TYPE))->file($file['tmp_name']);
        $extensions = ['image/png' => 'png', 'image/jpeg' => 'jpg'];
        if (!is_string($mime) || !isset($extensions[$mime]) || @getimagesize($file['tmp_name']) === false) {
            json_response(['success' => false, 'message' => 'Upload a valid PNG or JPG logo.'], 400);
        }
        $uploadDirectory = __DIR__ . '/uploads/logos';
        if (!is_dir($uploadDirectory) && !mkdir($uploadDirectory, 0750, true) && !is_dir($uploadDirectory)) {
            json_response(['success' => false, 'message' => 'Logo uploads are not available.'], 500);
        }
        $filename = bin2hex(random_bytes(20)) . '.' . $extensions[$mime];
        $destination = $uploadDirectory . '/' . $filename;
        if (!move_uploaded_file($file['tmp_name'], $destination)) {
            json_response(['success' => false, 'message' => 'The logo could not be saved.'], 500);
        }
        $savedFile = $destination;
        $logoPath = 'api/uploads/logos/' . $filename;
    }

    try {
        execute_statement($pdo,
            'INSERT INTO quote_requests (name, email, company, product, quantity, message, logo_path) VALUES (?, ?, ?, ?, ?, ?, ?)',
            [$name, $email, $company, $product, $quantity, $message, $logoPath]);
    } catch (Throwable $exception) {
        if ($savedFile !== null && is_file($savedFile)) {
            unlink($savedFile);
        }
        throw $exception;
    }
    json_response(['success' => true, 'message' => 'Quote request received.', 'data' => ['request_id' => (int) $pdo->lastInsertId()]], 201);
} catch (Throwable $exception) {
    api_error($exception, 'Your quote request could not be sent.');
}
