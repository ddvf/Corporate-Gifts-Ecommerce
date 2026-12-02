<?php
declare(strict_types=1);

require_once __DIR__ . '/commerce.php';

function account_request(string $method, callable $handler): void
{
    commerce_method([$method]);
    try {
        $data = [];
        if ($method === 'POST') {
            $type = strtolower(trim(explode(';', $_SERVER['CONTENT_TYPE'] ?? '')[0]));
            if ($type !== 'application/json') {
                json_response(['success' => false, 'message' => 'Send an application/json request.'], 415);
            }
            $body = file_get_contents('php://input', false, null, 0, 16385);
            if (strlen($body) > 16384) {
                json_response(['success' => false, 'message' => 'Request is too large.'], 413);
            }
            $value = json_decode($body);
            if (!$value instanceof stdClass) {
                json_response(['success' => false, 'message' => 'Send a valid JSON object.'], 400);
            }
            $data = (array) $value;
        }
        $handler($data);
    } catch (Throwable $exception) {
        api_error($exception, 'The account service is temporarily unavailable.');
    }
}

function account_user(array $row): array
{
    return [
        'id' => (int) $row['id'],
        'name' => $row['name'],
        'email' => $row['email'],
        'role' => $row['role'],
    ];
}

function account_require_user(): array
{
    start_commerce_session();
    $id = (int) ($_SESSION['user_id'] ?? 0);
    if ($id > 0) {
        $row = execute_statement(db(), 'SELECT id, name, email, role FROM users WHERE id = ?', [$id])->fetch();
        if ($row) {
            return account_user($row);
        }
        unset($_SESSION['user_id']);
    }
    json_response(['success' => false, 'message' => 'Please sign in to continue.'], 401);
}
