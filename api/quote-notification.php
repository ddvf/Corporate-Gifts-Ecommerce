<?php
declare(strict_types=1);

/** Optional host configuration. No recipient addresses or uploads belong in the public export. */
function notify_sales(PDO $pdo, int $id, ?callable $send = null): void
{
    $to = getenv('ALQOUD_QUOTE_EMAIL');
    if (!$to || !filter_var($to, FILTER_VALIDATE_EMAIL)) {
        return;
    }
    $quote = execute_statement($pdo,
        'SELECT q.name,q.company,q.email,q.message,d.reference,d.phone,d.delivery_location,d.required_date
         FROM quote_requests q JOIN quote_details d ON d.request_id=q.id
         WHERE q.id=? AND d.notified_at IS NULL', [$id])->fetch();
    if (!$quote) {
        return;
    }
    $lines = [
        "Quote request {$quote['reference']}", '',
        "{$quote['name']} | {$quote['company']}",
        "{$quote['email']} | {$quote['phone']}",
        'Delivery to ' . $quote['delivery_location'],
        'Required date: ' . ($quote['required_date'] ?? 'Flexible'), '',
    ];
    $items = execute_statement($pdo,
        'SELECT sku,product_name,quantity,option_label,logo_mode,instructions
         FROM quote_items WHERE request_id=? ORDER BY line_number', [$id]);
    foreach ($items as $item) {
        $lines[] = "{$item['quantity']} x {$item['product_name']} {$item['sku']} {$item['option_label']}";
        $lines[] = "Logo: {$item['logo_mode']}  {$item['instructions']}";
    }
    $lines[] = '';
    $lines[] = $quote['message'];
    $lines[] = 'Uploaded artwork is stored with the request in the shop database.';
    $send ??= 'mail';
    if (!@$send($to, 'AlQoud Gifts - ' . $quote['reference'], implode("\r\n", $lines),
        ['Content-Type' => 'text/plain; charset=UTF-8'])) {
        throw new RuntimeException('Mail transport unavailable');
    }
    execute_statement($pdo, 'UPDATE quote_details SET notified_at=CURRENT_TIMESTAMP WHERE request_id=?', [$id]);
}
