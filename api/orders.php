<?php
declare(strict_types=1);
require_once __DIR__ . '/commerce.php';

// Old clients must never be able to place an order.
json_response(['success' => false, 'message' => 'Please refresh the site and request a quote.'], 410);
