<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';

commerce_method(['POST']);
try {
    $data = request_data();
    $name = required_text($data, 'name', 120, 'Name');
    $email = required_email($data);
    $phone = optional_text($data, 'phone', 40, 'Phone');
    $message = required_text($data, 'message', 5000, 'Message');
    $pdo = db();
    execute_statement($pdo, 'INSERT INTO contact_messages (name, email, phone, message) VALUES (?, ?, ?, ?)', [$name, $email, $phone, $message]);
    json_response(['success' => true, 'message' => 'Thanks. Your message has been received.'], 201);
} catch (Throwable $exception) {
    api_error($exception, 'Your message could not be sent.');
}
