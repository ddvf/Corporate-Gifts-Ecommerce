<?php
declare(strict_types=1);

require_once __DIR__ . '/account.php';

account_request('POST', function (array $data): void {
    $name = required_text($data, 'name', 120, 'Name');
    $email = required_email($data);
    $password = $data['password'] ?? null;
    if (!is_string($password) || mb_strlen($password) < 8) {
        json_response(['success' => false, 'message' => 'Your password must be at least 8 characters long.'], 422);
    }
    if (strlen($password) > 72) {
        json_response(['success' => false, 'message' => 'Your password is too long. Try a shorter one.'], 422);
    }
    if (str_contains($password, "\0")) {
        json_response(['success' => false, 'message' => 'Your password contains an unsupported character.'], 422);
    }
    try {
        execute_statement(db(), 'INSERT INTO users (name, email, password_hash) VALUES (?, ?, ?)',
            [$name, $email, password_hash($password, PASSWORD_DEFAULT)]);
    } catch (PDOException $exception) {
        if (($exception->errorInfo[0] ?? null) === '23000') {
            json_response(['success' => false, 'message' => 'An account with that email already exists.'], 409);
        }
        throw $exception;
    }
    json_response(['success' => true, 'message' => 'Account created. You can now sign in.'], 201);
});
