<?php
// Sayed's catalogue can run before the separate product-detail branch is merged.
declare(strict_types=1);
$slug = $_GET['slug'] ?? '';
if (!is_string($slug) || !preg_match('/^[a-z0-9]+(?:-[a-z0-9]+)*$/D', $slug) || strlen($slug) > 180) {
    http_response_code(400);
    exit('Invalid product link.');
}
$destination = is_file(__DIR__ . '/product.html')
    ? 'product.html?slug=' . rawurlencode($slug)
    : 'all-products.html?preview=' . rawurlencode($slug) . '#catalogue';
header('Location: ' . $destination, true, 302);
