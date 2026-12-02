<?php
declare(strict_types=1);
require __DIR__ . '/account.php';

account_request('GET', function (): void {
    if (account_require_user()['role'] !== 'dealer') {
        json_response(['success' => false, 'message' => 'This area requires an approved dealer account.'], 403);
    }

    $catalogues = [
        'corporate-gifts' => 'Corporate Gifts Catalogue',
        'branding' => 'Custom Branding Catalogue',
    ];
    $download = $_GET['download'] ?? null;
    if ($download === null) {
        json_response(['success' => true, 'data' => [
            'catalogues' => $catalogues,
            'faq' => [
                ['question' => 'How do I request bulk pricing?', 'answer' => 'Use the contact form with the product names and quantities you need.'],
                ['question' => 'Can I add my company logo?', 'answer' => 'Include your branding requirements and target delivery date in your request.'],
                ['question' => 'How do I become a reseller?', 'answer' => 'Contact us with your company name and the products you plan to resell.'],
            ],
        ]]);
    }

    if (!is_string($download) || !isset($catalogues[$download])) {
        json_response(['success' => false, 'message' => 'Catalogue not found.'], 404);
    }

    $pdf = require __DIR__ . '/dealer-catalogue-pdf.php';
    header('Content-Type: application/pdf');
    header('Cache-Control: private, no-store');
    header('X-Content-Type-Options: nosniff');
    header('Content-Disposition: attachment; filename="' . $download . '.pdf"');
    echo $pdf($catalogues[$download]);
    exit;
});
