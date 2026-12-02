-- Add reviews and preserve selections for carts created with the original commerce schema.
USE shop;

CREATE TABLE IF NOT EXISTS reviews (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  product_id INT UNSIGNED NOT NULL,
  name VARCHAR(80) NOT NULL,
  rating TINYINT UNSIGNED NOT NULL,
  comment TEXT NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_reviews_product (product_id, created_at),
  CONSTRAINT fk_reviews_product
    FOREIGN KEY (product_id) REFERENCES products (id)
    ON DELETE CASCADE,
  CONSTRAINT chk_reviews_rating CHECK (rating BETWEEN 1 AND 5)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET @cart_upgrade = IF(EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = DATABASE() AND table_name = 'cart_items' AND column_name = 'option_key'
), 'SELECT 1', 'ALTER TABLE cart_items
    ADD COLUMN option_key VARCHAR(255) NOT NULL DEFAULT '''',
    ADD COLUMN option_label VARCHAR(600) NOT NULL DEFAULT '''',
    DROP INDEX uq_cart_session_product,
    ADD UNIQUE KEY uq_cart_variant (session_key, product_id, option_key)');
PREPARE upgrade_stmt FROM @cart_upgrade;
EXECUTE upgrade_stmt;
DEALLOCATE PREPARE upgrade_stmt;

SET @order_upgrade = IF(EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = DATABASE() AND table_name = 'order_items' AND column_name = 'option_label'
), 'SELECT 1', 'ALTER TABLE order_items ADD COLUMN option_label VARCHAR(600) NOT NULL DEFAULT ''''');
PREPARE upgrade_stmt FROM @order_upgrade;
EXECUTE upgrade_stmt;
DEALLOCATE PREPARE upgrade_stmt;
