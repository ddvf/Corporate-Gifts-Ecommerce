<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';

commerce_method(['POST']);
try {
    $data = request_data();
    $email = required_email($data);
    $pdo = db();
    execute_statement($pdo,
        'INSERT INTO newsletter_subscribers (email) VALUES (?) ON DUPLICATE KEY UPDATE email=VALUES(email)', [$email]);
    json_response(['success' => true, 'message' => 'You are on the newsletter list.'], 201);
} catch (Throwable $exception) {
    api_error($exception, 'Your subscription could not be saved.');
}
