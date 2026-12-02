<?php
declare(strict_types=1);

require_once __DIR__ . '/account.php';

account_request('POST', function (): void {
    start_commerce_session();
    unset($_SESSION['user_id']);
    if (!session_regenerate_id(true)) {
        throw new RuntimeException('Could not rotate the signed-out session.');
    }
    json_response(['success' => true, 'message' => 'Signed out.']);
});
