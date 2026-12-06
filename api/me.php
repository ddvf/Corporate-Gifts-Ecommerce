<?php
declare(strict_types=1);

require_once __DIR__ . '/account.php';

account_request('GET', function (): void {
    json_response(['success' => true, 'data' => account_require_user()]);
});
