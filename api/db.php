<?php
/**
 * Shared database connection and JSON helpers for the catalogue API.
 * Every endpoint in this folder should require this file.
 */
declare(strict_types=1);

if (basename($_SERVER['SCRIPT_FILENAME'] ?? '') === 'db.php') {
    http_response_code(404);
    exit;
}

ini_set('display_errors', '0');

/**
 * @return array{host:string,port:int,dbname:string,username:string,password:string,charset:string}
 */
function db_config(): array
{
    $configPath = __DIR__ . '/config.php';
    if (!is_file($configPath)) {
        json_response([
            'success' => false,
            'message' => 'Server configuration is missing.',
        ], 500);
    }

    $config = require $configPath;
    if (!is_array($config)) {
        json_response([
            'success' => false,
            'message' => 'Server configuration is invalid.',
        ], 500);
    }

    $required = ['host', 'port', 'dbname', 'username', 'password', 'charset'];
    foreach ($required as $key) {
        if (!array_key_exists($key, $config)) {
            json_response([
                'success' => false,
                'message' => 'Server configuration is invalid.',
            ], 500);
        }
    }

    $host = (string) $config['host'];
    $dbname = (string) $config['dbname'];
    $username = (string) $config['username'];
    $charset = (string) $config['charset'];
    $port = (int) $config['port'];

    if (
        $host === '' || $dbname === '' || $username === '' || $charset === ''
        || $port < 1 || $port > 65535
        || !preg_match('/^[A-Za-z0-9._-]+$/', $host)
        || !preg_match('/^[A-Za-z0-9_]+$/', $dbname)
        || !preg_match('/^[A-Za-z0-9_]+$/', $charset)
    ) {
        json_response([
            'success' => false,
            'message' => 'Server configuration is invalid.',
        ], 500);
    }

    return [
        'host' => $host,
        'port' => $port,
        'dbname' => $dbname,
        'username' => $username,
        'password' => (string) $config['password'],
        'charset' => $charset,
    ];
}

function db(): PDO
{
    static $pdo = null;
    if ($pdo instanceof PDO) {
        return $pdo;
    }

    $config = db_config();
    $dsn = sprintf(
        'mysql:host=%s;port=%d;dbname=%s;charset=%s',
        $config['host'],
        $config['port'],
        $config['dbname'],
        $config['charset']
    );

    try {
        $pdo = new PDO($dsn, $config['username'], $config['password'], [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]);
    } catch (PDOException $exception) {
        error_log('Database connection failed.');
        json_response([
            'success' => false,
            'message' => 'Database connection failed.',
        ], 500);
    }

    return $pdo;
}

/**
 * @param array<string, mixed> $payload
 */
function json_response(array $payload, int $status = 200): void
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    header('X-Content-Type-Options: nosniff');
    header('Referrer-Policy: no-referrer');
    header('Cache-Control: no-store');
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
    header('Access-Control-Allow-Headers: Content-Type');

    $json = json_encode(
        $payload,
        JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_HEX_TAG | JSON_HEX_AMP | JSON_HEX_APOS | JSON_HEX_QUOT
    );

    if ($json === false) {
        http_response_code(500);
        echo '{"success":false,"message":"The response could not be encoded."}';
        exit;
    }

    echo $json;
    exit;
}

function require_get(): void
{
    $method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));

    if ($method === 'OPTIONS') {
        http_response_code(204);
        header('Allow: GET, OPTIONS');
        header('Access-Control-Allow-Origin: *');
        header('Access-Control-Allow-Methods: GET, OPTIONS');
        header('Access-Control-Allow-Headers: Content-Type');
        header('Access-Control-Max-Age: 600');
        exit;
    }

    if ($method !== 'GET') {
        header('Allow: GET, OPTIONS');
        json_response([
            'success' => false,
            'message' => 'Method not allowed.',
        ], 405);
    }
}

function is_slug(string $value): bool
{
    return preg_match('/^[a-z0-9]+(?:-[a-z0-9]+)*$/', $value) === 1;
}

function query_string(string $key, int $maxLength): ?string
{
    if (!array_key_exists($key, $_GET)) {
        return null;
    }

    $value = $_GET[$key];
    if (!is_string($value)) {
        json_response([
            'success' => false,
            'message' => 'Invalid request.',
        ], 400);
    }

    $value = trim($value);
    if ($value === '') {
        return null;
    }

    if (strlen($value) > $maxLength || strpos($value, "\0") !== false) {
        json_response([
            'success' => false,
            'message' => 'Invalid request.',
        ], 400);
    }

    return $value;
}

function query_int(string $key, int $default, int $min, int $max): int
{
    if (!array_key_exists($key, $_GET)) {
        return $default;
    }

    $value = $_GET[$key];
    if (!is_string($value) || preg_match('/^\d{1,9}$/', $value) !== 1) {
        json_response([
            'success' => false,
            'message' => 'Invalid request.',
        ], 400);
    }

    $number = (int) $value;
    if ($number < $min || $number > $max) {
        json_response([
            'success' => false,
            'message' => 'Invalid request.',
        ], 400);
    }

    return $number;
}

/**
 * @return int|string|null Numeric category id, slug, or null when the filter is absent.
 */
function query_category()
{
    $value = query_string('category', 160);
    if ($value === null) {
        return null;
    }

    if (preg_match('/^\d{1,9}$/', $value) === 1) {
        $id = (int) $value;
        if ($id < 1) {
            json_response([
                'success' => false,
                'message' => 'Invalid category.',
            ], 400);
        }
        return $id;
    }

    $slug = strtolower($value);
    if (!is_slug($slug)) {
        json_response([
            'success' => false,
            'message' => 'Invalid category.',
        ], 400);
    }

    return $slug;
}

/**
 * Accepts brand=slug, brand=slug-one,slug-two, or brand[]=slug.
 *
 * @return list<string>
 */
function query_brand_slugs(): array
{
    if (!array_key_exists('brand', $_GET)) {
        return [];
    }

    $raw = $_GET['brand'];
    $parts = [];

    if (is_string($raw)) {
        $parts = explode(',', $raw);
    } elseif (is_array($raw)) {
        foreach ($raw as $item) {
            if (!is_string($item)) {
                json_response([
                    'success' => false,
                    'message' => 'Invalid brand.',
                ], 400);
            }
            $parts[] = $item;
        }
    } else {
        json_response([
            'success' => false,
            'message' => 'Invalid brand.',
        ], 400);
    }

    $slugs = [];
    foreach ($parts as $part) {
        $slug = strtolower(trim($part));
        if ($slug === '') {
            continue;
        }
        if (!is_slug($slug) || strlen($slug) > 160) {
            json_response([
                'success' => false,
                'message' => 'Invalid brand.',
            ], 400);
        }
        $slugs[$slug] = $slug;
    }

    if (count($slugs) > 10) {
        json_response([
            'success' => false,
            'message' => 'Too many brands were requested.',
        ], 400);
    }

    return array_values($slugs);
}

function query_slug(string $key): string
{
    if (!array_key_exists($key, $_GET)) {
        json_response([
            'success' => false,
            'message' => 'A slug is required.',
        ], 400);
    }

    $value = $_GET[$key];
    if (!is_string($value)) {
        json_response([
            'success' => false,
            'message' => 'Invalid slug.',
        ], 400);
    }

    $slug = strtolower(trim($value));
    if ($slug === '' || strlen($slug) > 180 || !is_slug($slug)) {
        json_response([
            'success' => false,
            'message' => 'Invalid slug.',
        ], 400);
    }

    return $slug;
}

function query_sort(): string
{
    $aliases = [
        'newest' => 'newest',
        'new' => 'newest',
        'price_asc' => 'price_asc',
        'price_desc' => 'price_desc',
        'price-asc' => 'price_asc',
        'price-desc' => 'price_desc',
        'price_low' => 'price_asc',
        'price_high' => 'price_desc',
        'price-low-to-high' => 'price_asc',
        'price-high-to-low' => 'price_desc',
    ];

    $value = query_string('sort', 40);
    if ($value === null) {
        return 'newest';
    }

    $key = strtolower($value);
    if (!isset($aliases[$key])) {
        json_response([
            'success' => false,
            'message' => 'Invalid sort option.',
        ], 400);
    }

    return $aliases[$key];
}

function product_order_sql(string $sort): string
{
    $orders = [
        'newest' => 'p.created_at DESC, p.id DESC',
        'price_asc' => 'p.price IS NULL, p.price ASC, p.id ASC',
        'price_desc' => 'p.price IS NULL, p.price DESC, p.id DESC',
    ];

    if (!isset($orders[$sort])) {
        json_response([
            'success' => false,
            'message' => 'Invalid sort option.',
        ], 400);
    }

    return $orders[$sort];
}

/**
 * new=1 limits the list to new arrivals. new=0 and a missing value return the full list.
 */
function query_new_flag(): bool
{
    if (!array_key_exists('new', $_GET)) {
        return false;
    }

    $value = $_GET['new'];
    if (!is_string($value) || ($value !== '0' && $value !== '1')) {
        json_response([
            'success' => false,
            'message' => 'Invalid new-arrivals filter.',
        ], 400);
    }

    return $value === '1';
}

function like_pattern(string $value): string
{
    $escaped = str_replace(['\\', '%', '_'], ['\\\\', '\\%', '\\_'], $value);
    return '%' . $escaped . '%';
}

/**
 * @param list<int|string|null> $params
 */
function execute_statement(PDO $pdo, string $sql, array $params = []): PDOStatement
{
    $statement = $pdo->prepare($sql);
    foreach (array_values($params) as $index => $value) {
        if ($value === null) {
            $statement->bindValue($index + 1, null, PDO::PARAM_NULL);
        } elseif (is_int($value)) {
            $statement->bindValue($index + 1, $value, PDO::PARAM_INT);
        } else {
            $statement->bindValue($index + 1, (string) $value, PDO::PARAM_STR);
        }
    }
    $statement->execute();
    return $statement;
}

/**
 * Resolve sample image paths relative to site/. Keep uploaded assets and custom URLs.
 */
function catalogue_image_path(?string $path): ?string
{
    if ($path === null || !preg_match('~^images/(products|categories|blog)/([a-z0-9-]+)\.jpg$~D', $path, $match)) {
        return $path;
    }
    $site = __DIR__ . '/../site/';
    if (is_file($site . $path)) {
        return $path;
    }
    static $records = null;
    static $covers = [];
    if ($records === null) {
        $manifest = $site . 'assets/catalogue-manifest.json';
        $records = is_file($manifest) ? (json_decode((string) file_get_contents($manifest), true) ?: []) : [];
        foreach ($records as $record) {
            if (isset($record['categoryCover'])) {
                $covers[$record['categoryCover']] = $record['image'];
            }
        }
    }
    [, $section, $key] = $match;
    if ($section === 'categories') {
        return $covers[$key] ?? $path;
    }
    if ($section === 'blog') {
        return $records[$key]['image'] ?? $path;
    }
    if (!preg_match('/^(.+)-([12])$/D', $key, $product)) {
        return $path;
    }
    $record = $records[$product[1]] ?? [];
    if ($product[2] === '2' && isset($record['gallery'][1]['image'])) {
        return $record['gallery'][1]['image'];
    }
    return $record['image'] ?? $path;
}

/**
 * @param array<string, mixed> $row
 * @return array<string, mixed>
 */
function product_card(array $row): array
{
    return [
        'id' => (int) $row['id'],
        'name' => (string) $row['name'],
        'slug' => (string) $row['slug'],
        'sku' => (string) $row['sku'],
        'short_description' => (string) $row['short_description'],
        'price' => $row['price'] === null ? null : number_format((float) $row['price'], 3, '.', ''),
        'currency' => 'BHD',
        'is_new' => (int) $row['is_new'] === 1,
        'image' => catalogue_image_path($row['image']),
        'category' => [
            'name' => (string) $row['category_name'],
            'slug' => (string) $row['category_slug'],
        ],
        'brand' => [
            'name' => (string) $row['brand_name'],
            'slug' => (string) $row['brand_slug'],
        ],
        'created_at' => (string) $row['created_at'],
    ];
}

/**
 * @return list<array{label:string,value:string}>
 */
function specification_items(?string $specifications): array
{
    if ($specifications === null || trim($specifications) === '') {
        return [];
    }

    $items = [];
    $lines = preg_split("/\r\n|\n|\r/", $specifications);
    if ($lines === false) {
        return [];
    }

    foreach ($lines as $line) {
        $line = trim($line);
        if ($line === '') {
            continue;
        }
        $parts = explode(':', $line, 2);
        if (count($parts) === 2 && trim($parts[0]) !== '' && trim($parts[1]) !== '') {
            $items[] = [
                'label' => trim($parts[0]),
                'value' => trim($parts[1]),
            ];
            continue;
        }
        $items[] = [
            'label' => 'Detail',
            'value' => $line,
        ];
    }

    return $items;
}

/**
 * @param list<array<string, mixed>> $rows
 * @return list<array{name:string,values:list<array{id:int,value:string}>}>
 */
function group_options(array $rows): array
{
    $grouped = [];
    foreach ($rows as $row) {
        $name = (string) $row['option_name'];
        if (!isset($grouped[$name])) {
            $grouped[$name] = [
                'name' => $name,
                'values' => [],
            ];
        }
        $grouped[$name]['values'][] = [
            'id' => (int) $row['id'],
            'value' => (string) $row['option_value'],
        ];
    }

    return array_values($grouped);
}

function api_error(Throwable $exception, string $publicMessage): void
{
    error_log($publicMessage . ' ' . $exception->getMessage());
    json_response([
        'success' => false,
        'message' => $publicMessage,
    ], 500);
}
