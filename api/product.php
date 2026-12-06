<?php
declare(strict_types=1);

require_once __DIR__ . '/db.php';

require_get();

try {
    $pdo = db();
    $slug = query_slug('slug');

    $row = execute_statement(
        $pdo,
        'SELECT p.id, p.name, p.slug, p.sku, p.short_description, p.description, p.specifications,
                p.price, p.is_new, p.created_at, p.category_id,
                c.name AS category_name, c.slug AS category_slug,
                b.name AS brand_name, b.slug AS brand_slug,
                (
                    SELECT pi.image_path
                    FROM product_images pi
                    WHERE pi.product_id = p.id
                    ORDER BY pi.is_primary DESC, pi.sort_order ASC, pi.id ASC
                    LIMIT 1
                ) AS image
         FROM products p
         INNER JOIN categories c ON c.id = p.category_id
         INNER JOIN brands b ON b.id = p.brand_id
         WHERE p.slug = ? AND p.is_active = 1',
        [$slug]
    )->fetch();

    if ($row === false) {
        json_response([
            'success' => false,
            'message' => 'Product not found.',
        ], 404);
    }

    $images = execute_statement(
        $pdo,
        'SELECT id, image_path, alt_text, sort_order, is_primary
         FROM product_images
         WHERE product_id = ?
         ORDER BY is_primary DESC, sort_order ASC, id ASC',
        [(int) $row['id']]
    )->fetchAll();

    $imageList = [];
    foreach ($images as $image) {
        $imageList[] = [
            'id' => (int) $image['id'],
            'path' => catalogue_image_path($image['image_path']),
            'alt' => $image['alt_text'] !== null ? (string) $image['alt_text'] : (string) $row['name'],
            'sort_order' => (int) $image['sort_order'],
            'is_primary' => (int) $image['is_primary'] === 1,
        ];
    }

    $optionRows = execute_statement(
        $pdo,
        'SELECT id, option_name, option_value
         FROM product_options
         WHERE product_id = ?
         ORDER BY sort_order ASC, option_name ASC, id ASC',
        [(int) $row['id']]
    )->fetchAll();

    // Rank other categories only after every match in this one. Keep the two
    // groups separate in the API so a suggestion never changes category.
    $pairings = [
        'eco-friendly-and-sustainable-gifts' => ['office-essentials-and-writing-instruments', 'drinkware-and-tableware'],
        'technology' => ['office-essentials-and-writing-instruments', 'travel-gear-and-bags'],
        'drinkware-and-tableware' => ['active-lifestyle-and-sports-gear', 'custom-bottled-water'],
        'office-essentials-and-writing-instruments' => ['eco-friendly-and-sustainable-gifts', 'combination-gift-sets'],
        'apparel-and-headwear' => ['active-lifestyle-and-sports-gear', 'travel-gear-and-bags'],
        'exhibition-and-conference' => ['promotional-giveaways', 'custom-bottled-water'],
        'combination-gift-sets' => ['thematic-and-seasonal-gifts', 'customized-gifts'],
        'awards' => ['customized-gifts', 'thematic-and-seasonal-gifts'],
        'travel-gear-and-bags' => ['personal-accessories', 'active-lifestyle-and-sports-gear'],
        'personal-accessories' => ['travel-gear-and-bags', 'customized-gifts'],
        'promotional-giveaways' => ['exhibition-and-conference', 'customized-gifts'],
        'thematic-and-seasonal-gifts' => ['combination-gift-sets', 'customized-gifts'],
        'safety-gear-and-utility-tools' => ['active-lifestyle-and-sports-gear', 'travel-gear-and-bags'],
        'customized-gifts' => ['awards', 'combination-gift-sets'],
        'active-lifestyle-and-sports-gear' => ['apparel-and-headwear', 'drinkware-and-tableware'],
        'custom-bottled-water' => ['drinkware-and-tableware', 'exhibition-and-conference'],
    ];
    [$first, $second] = $pairings[$row['category_slug']] ?? [null, null];
    $relatedRows = execute_statement(
        $pdo,
        'SELECT p.id, p.name, p.slug, p.sku, p.short_description, p.price,
                p.is_new, p.created_at,
                c.name AS category_name, c.slug AS category_slug,
                b.name AS brand_name, b.slug AS brand_slug,
                (
                    SELECT pi.image_path
                    FROM product_images pi
                    WHERE pi.product_id = p.id
                    ORDER BY pi.is_primary DESC, pi.sort_order ASC, pi.id ASC
                    LIMIT 1
                ) AS image
         FROM products p
         INNER JOIN categories c ON c.id = p.category_id
         INNER JOIN brands b ON b.id = p.brand_id
         WHERE p.id <> ? AND p.is_active = 1
         ORDER BY CASE WHEN p.category_id = ? THEN 0
                       WHEN c.slug = ? THEN 1
                       WHEN c.slug = ? THEN 2
                       ELSE 3 END, p.created_at DESC, p.id DESC
         LIMIT 4',
        [(int) $row['id'], (int) $row['category_id'], $first, $second]
    )->fetchAll();

    $related = [];
    $complementary = [];
    foreach ($relatedRows as $relatedRow) {
        if ($relatedRow['category_slug'] === $row['category_slug']) {
            $related[] = product_card($relatedRow);
        } else {
            $complementary[] = product_card($relatedRow);
        }
    }

    $product = product_card($row);
    $product['description'] = (string) $row['description'];
    $product['specifications'] = $row['specifications'] !== null ? (string) $row['specifications'] : '';
    $product['specification_items'] = specification_items(
        $row['specifications'] !== null ? (string) $row['specifications'] : null
    );
    $product['images'] = $imageList;
    $product['options'] = group_options($optionRows);
    $product['related'] = $related;
    $product['complementary'] = $complementary;

    json_response([
        'success' => true,
        'message' => 'OK',
        'data' => $product,
    ]);
} catch (Throwable $exception) {
    api_error($exception, 'The product could not be loaded.');
}
