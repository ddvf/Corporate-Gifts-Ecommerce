<?php
declare(strict_types=1);

require_once __DIR__ . '/account.php';

account_request('POST', function (array $data): void {
    $email = required_email($data);
    $password = $data['password'] ?? null;
    $invalid = ['success' => false, 'message' => 'Email or password is incorrect.'];
    if (!is_string($password) || $password === '' || strlen($password) > 72 || str_contains($password, "\0")) {
        json_response($invalid, 401);
    }
    $row = execute_statement(db(), 'SELECT id, name, email, password_hash, role FROM users WHERE email = ?', [$email])->fetch();
    $hash = $row['password_hash'] ?? '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.';
    if (!password_verify($password, $hash) || !$row) {
        json_response($invalid, 401);
    }

    start_commerce_session();
    if (!session_regenerate_id(true)) {
        throw new RuntimeException('Could not rotate account session.');
    }
    $_SESSION['user_id'] = (int) $row['id'];
    json_response(['success' => true, 'data' => account_user($row)]);
});
