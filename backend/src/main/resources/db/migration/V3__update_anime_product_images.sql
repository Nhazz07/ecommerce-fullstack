-- Flyway V3: Assign real high-resolution studio anime accessory images to all seeded products and categories

UPDATE categories SET image_url = '/images/products/enamel-pins.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Enamel Pins & Badges';
UPDATE categories SET image_url = '/images/products/keychains.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Keychains & Charms';
UPDATE categories SET image_url = '/images/products/jewelry.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Anime Jewelry & Rings';
UPDATE categories SET image_url = '/images/products/bags.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Bags & Ita Pouches';
UPDATE categories SET image_url = '/images/products/headwear.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Headwear & Caps';
UPDATE categories SET image_url = '/images/products/phone-tech.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Phone & Tech Accessories';
UPDATE categories SET image_url = '/images/products/watches.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Watches & Timepieces';
UPDATE categories SET image_url = '/images/products/desk-mats.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Desk Mats & Stationery';

UPDATE product_images
SET image_url = '/images/products/enamel-pins.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-001','ACC-002','ACC-003','ACC-004','ACC-005','ACC-006','ACC-007','ACC-008'));

UPDATE product_images
SET image_url = '/images/products/keychains.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-009','ACC-010','ACC-011','ACC-012','ACC-013','ACC-014','ACC-015','ACC-016'));

UPDATE product_images
SET image_url = '/images/products/jewelry.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-017','ACC-018','ACC-019','ACC-020','ACC-021','ACC-022','ACC-023','ACC-024'));

UPDATE product_images
SET image_url = '/images/products/bags.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-025','ACC-026','ACC-027','ACC-028','ACC-029','ACC-030'));

UPDATE product_images
SET image_url = '/images/products/headwear.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-031','ACC-032','ACC-033','ACC-034','ACC-035','ACC-036'));

UPDATE product_images
SET image_url = '/images/products/phone-tech.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-037','ACC-038','ACC-039','ACC-040','ACC-041'));

UPDATE product_images
SET image_url = '/images/products/watches.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-042','ACC-043','ACC-044','ACC-045'));

UPDATE product_images
SET image_url = '/images/products/desk-mats.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-046','ACC-047','ACC-048','ACC-049','ACC-050'));
