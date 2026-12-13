-- Run once on the existing shop database. Older requests remain intact.
CREATE TABLE IF NOT EXISTS quote_details (
  request_id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
  reference VARCHAR(32) NOT NULL UNIQUE,
  customer_user_id INT UNSIGNED NULL,
  phone VARCHAR(40) NOT NULL,
  delivery_location VARCHAR(255) NOT NULL,
  required_date DATE NULL,
  logo MEDIUMBLOB NULL,
  notified_at DATETIME NULL,
  KEY idx_quote_customer (customer_user_id, request_id),
  FOREIGN KEY (request_id) REFERENCES quote_requests (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS quote_items (
  request_id BIGINT UNSIGNED NOT NULL,
  line_number INT UNSIGNED NOT NULL,
  product_id INT UNSIGNED NULL,
  sku VARCHAR(64) NULL,
  product_name VARCHAR(200) NOT NULL,
  option_label VARCHAR(600) NULL,
  quantity INT UNSIGNED NOT NULL,
  logo_mode ENUM('shared','custom','none') NOT NULL,
  logo MEDIUMBLOB NULL,
  instructions VARCHAR(600) NULL,
  PRIMARY KEY (request_id, line_number),
  FOREIGN KEY (request_id) REFERENCES quote_requests (id) ON DELETE CASCADE,
  CHECK (quantity >= 50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

UPDATE products
SET description = REPLACE(description, 'The unit price covers one case.', 'Select the number of cases you need.')
WHERE description LIKE '%The unit price covers one case.%';

UPDATE products
SET description = REPLACE(description, 'Lanyard and Badge Set is priced for', 'Lanyard and Badge Set is designed for')
WHERE description LIKE '%Lanyard and Badge Set is priced for%';
