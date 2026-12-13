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
                ['question' => 'How do I request a quote?', 'answer' => 'Add at least 50 units of each gift to your quote basket and send your details. Our team will follow up.'],
                ['question' => 'Can I add my company logo?', 'answer' => 'Preview your logo on the Custom Branding page and attach a PNG or JPG to your quote request.'],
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
