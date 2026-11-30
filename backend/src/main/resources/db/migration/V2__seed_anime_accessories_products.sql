-- Flyway V2: Seed 50 curated anime accessories products with categories, brands, series, variants, inventory, and images
-- Idempotent inserts safe for both fresh and existing databases.

-- 1. Categories
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Enamel Pins & Badges', 'Hard-enamel collector pins, studio crests, and numbered metal badges.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Enamel Pins & Badges');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Keychains & Charms', 'Die-cast alloy keychains, acrylic charms, and bag tags from Tokyo studios.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Keychains & Charms');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Anime Jewelry & Rings', 'Sterling silver rings, pendant necklaces, and minimalist symbol earrings.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Anime Jewelry & Rings');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Bags & Ita Pouches', 'Monochrome sling bags, tote bags, and collector ita display pouches.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Bags & Ita Pouches');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Headwear & Caps', 'Embroidered dad caps, knit beanies, and structured Tokyo streetwear hats.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Headwear & Caps');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Phone & Tech Accessories', 'Matte protective cases, woven wrist lanyards, and collector cable charms.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Phone & Tech Accessories');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Watches & Timepieces', 'Limited edition quartz chronographs and minimalist anime dial watches.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Watches & Timepieces');
INSERT INTO categories (name, description, image_url, created_at, updated_at)
SELECT 'Desk Mats & Stationery', 'Extended stitched desk mats, metal bookmarks, and archival collector notebooks.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ECAT%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE name = 'Desk Mats & Stationery');

-- 2. Brands
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'ANTEIKU Studio', 'seed_brand_anteiku_studio', 'Minimalist Tokyo monochrome anime accessories house.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'ANTEIKU Studio');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'Good Smile Company', 'seed_brand_good_smile_company', 'Official Japanese collectibles and licensed character goods.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'Good Smile Company');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'Bandai Namco', 'seed_brand_bandai_namco', 'Premier Japanese studio accessories and collector editions.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'Bandai Namco');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'Movic Japan', 'seed_brand_movic_japan', 'Authentic Animate-group anime charms, pins, and stationery.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'Movic Japan');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'Cospa Tokyo', 'seed_brand_cospa_tokyo', 'Everyday anime streetwear accessories, caps, and bags.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'Cospa Tokyo');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'SuperGroupies', 'seed_brand_supergroupies', 'Luxury anime-inspired timepieces, jewelry, and leather goods.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'SuperGroupies');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'Aniplex+', 'seed_brand_aniplex_', 'Official studio-direct limited edition anime merchandise.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'Aniplex+');
INSERT INTO brands (name, public_id, description, logo_url, created_at, updated_at)
SELECT 'Kotobukiya', 'seed_brand_kotobukiya', 'Artisan Japanese collectibles, charms, and desk accessories.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23111''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23fff''%3EBRD%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE name = 'Kotobukiya');

-- 3. Anime Series
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Tokyo Ghoul', 'seed_series_tokyo_ghoul', 'Dark urban fantasy set in modern Tokyo.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Tokyo Ghoul');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Jujutsu Kaisen', 'seed_series_jujutsu_kaisen', 'Cursed energy sorcerers and Tokyo Jujutsu High.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Jujutsu Kaisen');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Attack on Titan', 'seed_series_attack_on_titan', 'Survey Corps emblems and Marleyan archival gear.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Attack on Titan');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Demon Slayer', 'seed_series_demon_slayer', 'Nichirin blade motifs and Demon Slayer Corps crests.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Demon Slayer');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Chainsaw Man', 'seed_series_chainsaw_man', 'Public Safety Devil Hunters monochrome goods.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Chainsaw Man');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Naruto Shippuden', 'seed_series_naruto_shippuden', 'Hidden Leaf shinobi artifacts and Akatsuki emblems.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Naruto Shippuden');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'One Piece', 'seed_series_one_piece', 'Grand Line jolly rogers and Straw Hat collector gear.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'One Piece');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Berserk', 'seed_series_berserk', 'Brand of Sacrifice metalwork and dark fantasy relics.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Berserk');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Neon Genesis Evangelion', 'seed_series_neon_genesis_evangelion', 'NERV headquarters minimalist industrial accessories.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Neon Genesis Evangelion');
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Fullmetal Alchemist', 'seed_series_fullmetal_alchemist', 'State Alchemist pocket watches and transmutation symbols.', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 64 64''%3E%3Crect width=''64'' height=''64'' fill=''%23f4f4f5''/%3E%3Ctext x=''32'' y=''37'' text-anchor=''middle'' font-size=''14'' fill=''%23111''%3ESRS%3C/text%3E%3C/svg%3E', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Fullmetal Alchemist');

-- 4. 50 Anime Accessories Products, Variants, Inventory, and Images

-- 1. Survey Corps Wings of Freedom Metal Pin (ACC-001)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Survey Corps Wings of Freedom Metal Pin', 'ACC-001', 'Die-cast matte silver and obsidian hard-enamel crest pin with dual rubber clutch backing.', 18.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'Movic Japan'),
  (SELECT MIN(id) FROM series WHERE name = 'Attack on Titan'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-001');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-001-V1', 'Matte Silver / One Size', 18.00, 'One Size', 'Matte Silver',
  (SELECT id FROM products WHERE sku = 'ACC-001'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-001-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 35, 0, 5, 35, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-001-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-001-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-001-V2', 'Limited Edition Noir / One Size', 24.00, 'One Size', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-001'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-001-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 17, 0, 5, 17, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-001-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-001-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-001', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-001%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ESurvey%20Corps%20Wings%20of%20Fr%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EATTACK%20ON%20TITAN%3C/text%3E%3C/svg%3E', 'Survey Corps Wings of Freedom Metal Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-001'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-001');

-- 2. NERV Industrial Leaf Enamel Badge (ACC-002)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'NERV Industrial Leaf Enamel Badge', 'ACC-002', 'Minimalist brushed gunmetal NERV emblem badge etched with Tokyo-3 archival serial numbering.', 19.50, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-002');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-002-V1', 'Gunmetal / One Size', 19.50, 'One Size', 'Gunmetal',
  (SELECT id FROM products WHERE sku = 'ACC-002'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-002-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 28, 0, 5, 28, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-002-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-002-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-002', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-002%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ENERV%20Industrial%20Leaf%20Ena%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'NERV Industrial Leaf Enamel Badge', 0,
  (SELECT id FROM products WHERE sku = 'ACC-002'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-002');

-- 3. Brand of Sacrifice Forged Iron Pin (ACC-003)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Brand of Sacrifice Forged Iron Pin', 'ACC-003', 'Heavyweight antiqued blackened steel Brand of Sacrifice lapel pin in collector velvet pouch.', 22.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Berserk'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-003');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-003-V1', 'Blackened Steel / One Size', 22.00, 'One Size', 'Blackened Steel',
  (SELECT id FROM products WHERE sku = 'ACC-003'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-003-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 24, 0, 5, 24, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-003-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-003-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-003-V2', 'Limited Edition Noir / One Size', 28.00, 'One Size', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-003'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-003-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 12, 0, 5, 12, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-003-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-003-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-003', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-003%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EBrand%20of%20Sacrifice%20Forge%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EBERSERK%3C/text%3E%3C/svg%3E', 'Brand of Sacrifice Forged Iron Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-003'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-003');

-- 4. Tokyo Jujutsu High Swirl Crest Pin (ACC-004)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Tokyo Jujutsu High Swirl Crest Pin', 'ACC-004', 'Official uniform button replica converted into a precision satin-finish lapel pin.', 16.50, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'Jujutsu Kaisen'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-004');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-004-V1', 'Brushed Gold / One Size', 16.50, 'One Size', 'Brushed Gold',
  (SELECT id FROM products WHERE sku = 'ACC-004'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-004-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 42, 0, 5, 42, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-004-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-004-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-004', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-004%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ETokyo%20Jujutsu%20High%20Swirl%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EJUJUTSU%20KAISEN%3C/text%3E%3C/svg%3E', 'Tokyo Jujutsu High Swirl Crest Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-004'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-004');

-- 5. Akatsuki Cloud Monochrome Enamel Pin (ACC-005)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Akatsuki Cloud Monochrome Enamel Pin', 'ACC-005', 'High-contrast black and white cloisonne enamel Akatsuki cloud pin with polished silver trim.', 17.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Naruto Shippuden'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-005');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-005-V1', 'Obsidian/White / One Size', 17.00, 'One Size', 'Obsidian/White',
  (SELECT id FROM products WHERE sku = 'ACC-005'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-005-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 50, 0, 5, 50, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-005-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-005-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-005', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-005%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EAkatsuki%20Cloud%20Monochrom%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENARUTO%20SHIPPUDEN%3C/text%3E%3C/svg%3E', 'Akatsuki Cloud Monochrome Enamel Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-005'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-005');

-- 6. Pochita Starter Cord Hard Enamel Pin (ACC-006)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Pochita Starter Cord Hard Enamel Pin', 'ACC-006', 'Minimalist line-art enamel pin featuring the iconic starter pull-cord motif.', 18.50, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'Good Smile Company'),
  (SELECT MIN(id) FROM series WHERE name = 'Chainsaw Man'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-006');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-006-V1', 'Matte Black / One Size', 18.50, 'One Size', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-006'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-006-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 30, 0, 5, 30, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-006-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-006-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-006', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-006%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EPochita%20Starter%20Cord%20Har%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ECHAINSAW%20MAN%3C/text%3E%3C/svg%3E', 'Pochita Starter Cord Hard Enamel Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-006'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-006');

-- 7. Flamel Cross Transmutation Lapel Pin (ACC-007)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Flamel Cross Transmutation Lapel Pin', 'ACC-007', 'Precision-stamped Flamel serpent cross pin finished in dark pewter.', 21.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'Aniplex+'),
  (SELECT MIN(id) FROM series WHERE name = 'Fullmetal Alchemist'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-007');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-007-V1', 'Dark Pewter / One Size', 21.00, 'One Size', 'Dark Pewter',
  (SELECT id FROM products WHERE sku = 'ACC-007'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-007-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 26, 0, 5, 26, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-007-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-007-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-007', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-007%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EFlamel%20Cross%20Transmutati%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EFULLMETAL%20ALCHEMIST%3C/text%3E%3C/svg%3E', 'Flamel Cross Transmutation Lapel Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-007'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-007');

-- 8. Anteiku Coffee Cup Minimalist Studio Pin (ACC-008)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Anteiku Coffee Cup Minimalist Studio Pin', 'ACC-008', 'Subtle black-and-white Anteiku cafe insignia pin designed for jackets and tote bags.', 15.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Enamel Pins & Badges'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-008');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-008-V1', 'Monochrome / One Size', 15.00, 'One Size', 'Monochrome',
  (SELECT id FROM products WHERE sku = 'ACC-008'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-008-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 45, 0, 5, 45, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-008-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-008-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-008', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-008%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EAnteiku%20Coffee%20Cup%20Minim%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Anteiku Coffee Cup Minimalist Studio Pin', 0,
  (SELECT id FROM products WHERE sku = 'ACC-008'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-008');

-- 9. Kaneki Mask Die-Cast Alloy Keychain (ACC-009)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Kaneki Mask Die-Cast Alloy Keychain', 'ACC-009', 'Weighted zinc-alloy sculpted mask charm with matte black split ring and engraved tag.', 24.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-009');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-009-V1', 'Matte Black / Standard', 24.00, 'Standard', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-009'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-009-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 32, 0, 5, 32, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-009-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-009-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-009-V2', 'Limited Edition Noir / Standard', 30.00, 'Standard', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-009'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-009-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 16, 0, 5, 16, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-009-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-009-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-009', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-009%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EKaneki%20Mask%20Die-Cast%20All%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Kaneki Mask Die-Cast Alloy Keychain', 0,
  (SELECT id FROM products WHERE sku = 'ACC-009'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-009');

-- 10. Sukuna Finger Sealed Charm Keychain (ACC-010)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Sukuna Finger Sealed Charm Keychain', 'ACC-010', 'Talisman-wrapped cursed object keychain with woven black strap and carabiner clip.', 26.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'Jujutsu Kaisen'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-010');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-010-V1', 'Obsidian / Standard', 26.00, 'Standard', 'Obsidian',
  (SELECT id FROM products WHERE sku = 'ACC-010'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-010-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 29, 0, 5, 29, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-010-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-010-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-010', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-010%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ESukuna%20Finger%20Sealed%20Cha%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EJUJUTSU%20KAISEN%3C/text%3E%3C/svg%3E', 'Sukuna Finger Sealed Charm Keychain', 0,
  (SELECT id FROM products WHERE sku = 'ACC-010'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-010');

-- 11. Nichirin Tsuba Guard Metal Keychain (ACC-011)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Nichirin Tsuba Guard Metal Keychain', 'ACC-011', 'Miniature forged sword guard keychain modeled after classic Demon Slayer Corps hilt geometry.', 25.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Aniplex+'),
  (SELECT MIN(id) FROM series WHERE name = 'Demon Slayer'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-011');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-011-V1', 'Charcoal / Standard', 25.00, 'Standard', 'Charcoal',
  (SELECT id FROM products WHERE sku = 'ACC-011'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-011-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 38, 0, 5, 38, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-011-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-011-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-011-V2', 'Limited Edition Noir / Standard', 31.00, 'Standard', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-011'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-011-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 19, 0, 5, 19, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-011-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-011-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-011', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-011%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ENichirin%20Tsuba%20Guard%20Met%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EDEMON%20SLAYER%3C/text%3E%3C/svg%3E', 'Nichirin Tsuba Guard Metal Keychain', 0,
  (SELECT id FROM products WHERE sku = 'ACC-011'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-011');

-- 12. Dragonslayer Miniature Blade Keyring (ACC-012)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Dragonslayer Miniature Blade Keyring', 'ACC-012', 'Solid steel miniature greatsword keyring with brushed bevels and dark leather loop.', 29.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Kotobukiya'),
  (SELECT MIN(id) FROM series WHERE name = 'Berserk'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-012');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-012-V1', 'Brushed Steel / Standard', 29.00, 'Standard', 'Brushed Steel',
  (SELECT id FROM products WHERE sku = 'ACC-012'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-012-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 20, 0, 5, 20, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-012-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-012-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-012', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-012%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EDragonslayer%20Miniature%20B%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EBERSERK%3C/text%3E%3C/svg%3E', 'Dragonslayer Miniature Blade Keyring', 0,
  (SELECT id FROM products WHERE sku = 'ACC-012'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-012');

-- 13. Straw Hat Jolly Roger Metal Bag Charm (ACC-013)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Straw Hat Jolly Roger Metal Bag Charm', 'ACC-013', 'Laser-etched monochrome Jolly Roger medallion charm with heavy-duty lobster clasp.', 21.50, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'One Piece'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-013');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-013-V1', 'Silver/Black / Standard', 21.50, 'Standard', 'Silver/Black',
  (SELECT id FROM products WHERE sku = 'ACC-013'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-013-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 44, 0, 5, 44, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-013-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-013-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-013', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-013%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EStraw%20Hat%20Jolly%20Roger%20Me%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EONE%20PIECE%3C/text%3E%3C/svg%3E', 'Straw Hat Jolly Roger Metal Bag Charm', 0,
  (SELECT id FROM products WHERE sku = 'ACC-013'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-013');

-- 14. Hidden Leaf Konoha Plate Keychain (ACC-014)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Hidden Leaf Konoha Plate Keychain', 'ACC-014', 'Brushed stainless steel shinobi forehead-plate charm with laser-engraved Leaf emblem.', 19.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Movic Japan'),
  (SELECT MIN(id) FROM series WHERE name = 'Naruto Shippuden'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-014');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-014-V1', 'Brushed Steel / Standard', 19.00, 'Standard', 'Brushed Steel',
  (SELECT id FROM products WHERE sku = 'ACC-014'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-014-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 40, 0, 5, 40, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-014-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-014-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-014', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-014%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EHidden%20Leaf%20Konoha%20Plate%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ENARUTO%20SHIPPUDEN%3C/text%3E%3C/svg%3E', 'Hidden Leaf Konoha Plate Keychain', 0,
  (SELECT id FROM products WHERE sku = 'ACC-014'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-014');

-- 15. EVA-01 Silhouette Acrylic & Metal Charm (ACC-015)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'EVA-01 Silhouette Acrylic & Metal Charm', 'ACC-015', 'Layered smoked acrylic and anodized aluminum charm featuring Unit-01 technical blueprint lines.', 20.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Good Smile Company'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-015');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-015-V1', 'Smoked Clear / Standard', 20.00, 'Standard', 'Smoked Clear',
  (SELECT id FROM products WHERE sku = 'ACC-015'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-015-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 34, 0, 5, 34, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-015-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-015-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-015', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-015%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EEVA-01%20Silhouette%20Acryli%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'EVA-01 Silhouette Acrylic & Metal Charm', 0,
  (SELECT id FROM products WHERE sku = 'ACC-015'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-015');

-- 16. Public Safety ID Tag Metal Keychain (ACC-016)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Public Safety ID Tag Metal Keychain', 'ACC-016', 'Engraved Tokyo Special Division 4 metal dog-tag keychain with ball-chain attachment.', 23.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Keychains & Charms'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Chainsaw Man'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-016');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-016-V1', 'Brushed Silver / Standard', 23.00, 'Standard', 'Brushed Silver',
  (SELECT id FROM products WHERE sku = 'ACC-016'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-016-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 36, 0, 5, 36, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-016-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-016-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-016', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-016%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EPublic%20Safety%20ID%20Tag%20Met%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ECHAINSAW%20MAN%3C/text%3E%3C/svg%3E', 'Public Safety ID Tag Metal Keychain', 0,
  (SELECT id FROM products WHERE sku = 'ACC-016'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-016');

-- 17. Akatsuki Kanji Signet Ring (ACC-017)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Akatsuki Kanji Signet Ring', 'ACC-017', '925 sterling silver oxidized signet ring engraved with classic monochrome kanji.', 48.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Naruto Shippuden'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-017');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-017-V1', 'Oxidized Silver / Size 9', 48.00, 'Size 9', 'Oxidized Silver',
  (SELECT id FROM products WHERE sku = 'ACC-017'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-017-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 18, 0, 5, 18, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-017-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-017-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-017-V2', 'Limited Edition Noir / Size 9', 54.00, 'Size 9', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-017'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-017-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 9, 0, 5, 9, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-017-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-017-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-017', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-017%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EAkatsuki%20Kanji%20Signet%20Ri%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENARUTO%20SHIPPUDEN%3C/text%3E%3C/svg%3E', 'Akatsuki Kanji Signet Ring', 0,
  (SELECT id FROM products WHERE sku = 'ACC-017'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-017');

-- 18. Brand of Sacrifice Sterling Pendant (ACC-018)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Brand of Sacrifice Sterling Pendant', 'ACC-018', 'Minimalist vertical bar pendant deeply etched with the Brand of Sacrifice on a 55cm box chain.', 64.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Berserk'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-018');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-018-V1', 'Sterling Silver / 55cm Chain', 64.00, '55cm Chain', 'Sterling Silver',
  (SELECT id FROM products WHERE sku = 'ACC-018'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-018-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 15, 0, 5, 15, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-018-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-018-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-018-V2', 'Limited Edition Noir / 55cm Chain', 70.00, '55cm Chain', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-018'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-018-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 8, 0, 5, 8, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-018-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-018-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-018', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-018%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EBrand%20of%20Sacrifice%20Sterl%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EBERSERK%3C/text%3E%3C/svg%3E', 'Brand of Sacrifice Sterling Pendant', 0,
  (SELECT id FROM products WHERE sku = 'ACC-018'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-018');

-- 19. Hanafuda Monochrome Drop Earrings (ACC-019)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Hanafuda Monochrome Drop Earrings', 'ACC-019', 'Ultra-light titanium and enamel hanafuda-inspired geometric earrings in crisp black and white.', 36.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'Aniplex+'),
  (SELECT MIN(id) FROM series WHERE name = 'Demon Slayer'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-019');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-019-V1', 'Black/White / One Size', 36.00, 'One Size', 'Black/White',
  (SELECT id FROM products WHERE sku = 'ACC-019'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-019-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 25, 0, 5, 25, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-019-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-019-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-019', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-019%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EHanafuda%20Monochrome%20Drop%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EDEMON%20SLAYER%3C/text%3E%3C/svg%3E', 'Hanafuda Monochrome Drop Earrings', 0,
  (SELECT id FROM products WHERE sku = 'ACC-019'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-019');

-- 20. Gojo Blindfold Engraved Band Ring (ACC-020)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Gojo Blindfold Engraved Band Ring', 'ACC-020', 'Brushed titanium band ring featuring subtle interior infinity coordinates and matte finish.', 52.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Jujutsu Kaisen'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-020');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-020-V1', 'Matte Titanium / Size 8', 52.00, 'Size 8', 'Matte Titanium',
  (SELECT id FROM products WHERE sku = 'ACC-020'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-020-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 22, 0, 5, 22, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-020-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-020-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-020-V2', 'Limited Edition Noir / Size 8', 58.00, 'Size 8', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-020'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-020-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 11, 0, 5, 11, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-020-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-020-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-020', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-020%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EGojo%20Blindfold%20Engraved%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EJUJUTSU%20KAISEN%3C/text%3E%3C/svg%3E', 'Gojo Blindfold Engraved Band Ring', 0,
  (SELECT id FROM products WHERE sku = 'ACC-020'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-020');

-- 21. Ouroboros Minimalist Cuff Bracelet (ACC-021)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Ouroboros Minimalist Cuff Bracelet', 'ACC-021', 'Open-cuff brushed stainless bracelet engraved with the Ouroboros geometric sigil.', 58.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Fullmetal Alchemist'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-021');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-021-V1', 'Brushed Steel / Adjustable', 58.00, 'Adjustable', 'Brushed Steel',
  (SELECT id FROM products WHERE sku = 'ACC-021'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-021-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 16, 0, 5, 16, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-021-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-021-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-021', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-021%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EOuroboros%20Minimalist%20Cuf%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EFULLMETAL%20ALCHEMIST%3C/text%3E%3C/svg%3E', 'Ouroboros Minimalist Cuff Bracelet', 0,
  (SELECT id FROM products WHERE sku = 'ACC-021'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-021');

-- 22. Centipede Articulated Silver Ring (ACC-022)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Centipede Articulated Silver Ring', 'ACC-022', 'Sculptural dark-rhodium plated wrap ring inspired by Tokyo Ghoul''s iconic monochrome artwork.', 54.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-022');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-022-V1', 'Dark Rhodium / Size 9', 54.00, 'Size 9', 'Dark Rhodium',
  (SELECT id FROM products WHERE sku = 'ACC-022'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-022-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 19, 0, 5, 19, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-022-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-022-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-022', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-022%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ECentipede%20Articulated%20Si%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Centipede Articulated Silver Ring', 0,
  (SELECT id FROM products WHERE sku = 'ACC-022'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-022');

-- 23. Trafalgar Jolly Roger Chain Necklace (ACC-023)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Trafalgar Jolly Roger Chain Necklace', 'ACC-023', 'Matte black coin medallion necklace on a heavy curb chain with engraved clasp.', 44.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'One Piece'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-023');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-023-V1', 'Matte Black / 50cm Chain', 44.00, '50cm Chain', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-023'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-023-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 27, 0, 5, 27, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-023-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-023-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-023', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-023%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ETrafalgar%20Jolly%20Roger%20Ch%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EONE%20PIECE%3C/text%3E%3C/svg%3E', 'Trafalgar Jolly Roger Chain Necklace', 0,
  (SELECT id FROM products WHERE sku = 'ACC-023'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-023');

-- 24. Spear of Longinus Minimalist Ear Cuff (ACC-024)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Spear of Longinus Minimalist Ear Cuff', 'ACC-024', 'Architectural spiral ear cuff crafted in polished rhodium-plated brass.', 39.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Anime Jewelry & Rings'),
  (SELECT MIN(id) FROM brands WHERE name = 'Good Smile Company'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-024');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-024-V1', 'Polished Silver / One Size', 39.00, 'One Size', 'Polished Silver',
  (SELECT id FROM products WHERE sku = 'ACC-024'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-024-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 21, 0, 5, 21, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-024-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-024-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-024', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-024%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ESpear%20of%20Longinus%20Minima%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'Spear of Longinus Minimalist Ear Cuff', 0,
  (SELECT id FROM products WHERE sku = 'ACC-024'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-024');

-- 25. Anteiku Archival Canvas Tote Bag (ACC-025)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Anteiku Archival Canvas Tote Bag', 'ACC-025', 'Heavyweight 16oz organic black canvas tote with minimalist white Tokyo Archive typography and inner zip pocket.', 42.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Bags & Ita Pouches'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-025');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-025-V1', 'Jet Black / Large', 42.00, 'Large', 'Jet Black',
  (SELECT id FROM products WHERE sku = 'ACC-025'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-025-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 30, 0, 5, 30, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-025-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-025-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-025-V2', 'Limited Edition Noir / Large', 48.00, 'Large', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-025'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-025-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 15, 0, 5, 15, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-025-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-025-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-025', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-025%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EAnteiku%20Archival%20Canvas%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Anteiku Archival Canvas Tote Bag', 0,
  (SELECT id FROM products WHERE sku = 'ACC-025'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-025');

-- 26. Collector Monochrome Ita Crossbody Bag (ACC-026)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Collector Monochrome Ita Crossbody Bag', 'ACC-026', 'Structured matte vegan-leather crossbody bag with clear front display window and removable pin insert.', 68.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Bags & Ita Pouches'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Jujutsu Kaisen'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-026');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-026-V1', 'Matte Black / Medium', 68.00, 'Medium', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-026'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-026-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 18, 0, 5, 18, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-026-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-026-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-026-V2', 'Limited Edition Noir / Medium', 74.00, 'Medium', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-026'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-026-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 9, 0, 5, 9, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-026-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-026-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-026', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-026%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ECollector%20Monochrome%20Ita%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EJUJUTSU%20KAISEN%3C/text%3E%3C/svg%3E', 'Collector Monochrome Ita Crossbody Bag', 0,
  (SELECT id FROM products WHERE sku = 'ACC-026'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-026');

-- 27. NERV Tactical Sling Messenger Bag (ACC-027)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'NERV Tactical Sling Messenger Bag', 'ACC-027', 'Water-resistant ballistic nylon sling pack with tonal NERV stencil print and quick-release buckle.', 79.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Bags & Ita Pouches'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-027');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-027-V1', 'Charcoal Black / One Size', 79.00, 'One Size', 'Charcoal Black',
  (SELECT id FROM products WHERE sku = 'ACC-027'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-027-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 14, 0, 5, 14, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-027-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-027-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-027', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-027%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ENERV%20Tactical%20Sling%20Mess%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'NERV Tactical Sling Messenger Bag', 0,
  (SELECT id FROM products WHERE sku = 'ACC-027'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-027');

-- 28. Survey Corps Field Utility Pouch (ACC-028)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Survey Corps Field Utility Pouch', 'ACC-028', 'Compact zippered utility organizer pouch with woven emblem patch and carabiner loop.', 46.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Bags & Ita Pouches'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Attack on Titan'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-028');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-028-V1', 'Slate Black / Compact', 46.00, 'Compact', 'Slate Black',
  (SELECT id FROM products WHERE sku = 'ACC-028'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-028-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 25, 0, 5, 25, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-028-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-028-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-028', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-028%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ESurvey%20Corps%20Field%20Utili%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EATTACK%20ON%20TITAN%3C/text%3E%3C/svg%3E', 'Survey Corps Field Utility Pouch', 0,
  (SELECT id FROM products WHERE sku = 'ACC-028'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-028');

-- 29. Public Safety Document Sleeve Case (ACC-029)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Public Safety Document Sleeve Case', 'ACC-029', 'Minimalist 14-inch padded laptop and artbook sleeve with debossed Special Division typography.', 52.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Bags & Ita Pouches'),
  (SELECT MIN(id) FROM brands WHERE name = 'Movic Japan'),
  (SELECT MIN(id) FROM series WHERE name = 'Chainsaw Man'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-029');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-029-V1', 'Obsidian / 14 Inch', 52.00, '14 Inch', 'Obsidian',
  (SELECT id FROM products WHERE sku = 'ACC-029'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-029-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 20, 0, 5, 20, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-029-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-029-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-029', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-029%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EPublic%20Safety%20Document%20S%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ECHAINSAW%20MAN%3C/text%3E%3C/svg%3E', 'Public Safety Document Sleeve Case', 0,
  (SELECT id FROM products WHERE sku = 'ACC-029'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-029');

-- 30. Grand Line Minimalist Drawstring Pack (ACC-030)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Grand Line Minimalist Drawstring Pack', 'ACC-030', 'Heavy cotton-nylon drawstring daypack featuring tonal compass rose and Grand Line coordinates.', 38.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Bags & Ita Pouches'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'One Piece'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-030');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-030-V1', 'Off-White/Black / Standard', 38.00, 'Standard', 'Off-White/Black',
  (SELECT id FROM products WHERE sku = 'ACC-030'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-030-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 28, 0, 5, 28, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-030-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-030-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-030', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-030%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EGrand%20Line%20Minimalist%20Dr%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EONE%20PIECE%3C/text%3E%3C/svg%3E', 'Grand Line Minimalist Drawstring Pack', 0,
  (SELECT id FROM products WHERE sku = 'ACC-030'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-030');

-- 31. Tokyo Archive Embroidered 6-Panel Cap (ACC-031)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Tokyo Archive Embroidered 6-Panel Cap', 'ACC-031', 'Low-profile brushed cotton twill cap with tonal front embroidery and matte metal strapback buckle.', 34.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Headwear & Caps'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-031');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-031-V1', 'Washed Black / Adjustable', 34.00, 'Adjustable', 'Washed Black',
  (SELECT id FROM products WHERE sku = 'ACC-031'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-031-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 40, 0, 5, 40, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-031-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-031-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-031-V2', 'Limited Edition Noir / Adjustable', 40.00, 'Adjustable', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-031'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-031-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 20, 0, 5, 20, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-031-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-031-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-031', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-031%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ETokyo%20Archive%20Embroidere%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Tokyo Archive Embroidered 6-Panel Cap', 0,
  (SELECT id FROM products WHERE sku = 'ACC-031'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-031');

-- 32. Jujutsu High Minimalist Ribbed Beanie (ACC-032)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Jujutsu High Minimalist Ribbed Beanie', 'ACC-032', 'Fine-gauge merino-blend cuffed beanie finished with a woven monochrome crest label.', 32.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Headwear & Caps'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Jujutsu Kaisen'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-032');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-032-V1', 'Charcoal / One Size', 32.00, 'One Size', 'Charcoal',
  (SELECT id FROM products WHERE sku = 'ACC-032'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-032-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 35, 0, 5, 35, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-032-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-032-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-032', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-032%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EJujutsu%20High%20Minimalist%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EJUJUTSU%20KAISEN%3C/text%3E%3C/svg%3E', 'Jujutsu High Minimalist Ribbed Beanie', 0,
  (SELECT id FROM products WHERE sku = 'ACC-032'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-032');

-- 33. Wings of Freedom Monochrome Dad Hat (ACC-033)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Wings of Freedom Monochrome Dad Hat', 'ACC-033', 'Unstructured cotton cap with crisp white high-density stitched Survey Corps emblem.', 35.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Headwear & Caps'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Attack on Titan'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-033');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-033-V1', 'Jet Black / Adjustable', 35.00, 'Adjustable', 'Jet Black',
  (SELECT id FROM products WHERE sku = 'ACC-033'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-033-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 33, 0, 5, 33, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-033-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-033-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-033', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-033%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EWings%20of%20Freedom%20Monochr%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EATTACK%20ON%20TITAN%3C/text%3E%3C/svg%3E', 'Wings of Freedom Monochrome Dad Hat', 0,
  (SELECT id FROM products WHERE sku = 'ACC-033'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-033');

-- 34. NERV Technical Ripstop Bucket Hat (ACC-034)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'NERV Technical Ripstop Bucket Hat', 'ACC-034', 'Lightweight nylon ripstop bucket hat with reflective monochrome NERV serial lettering.', 39.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Headwear & Caps'),
  (SELECT MIN(id) FROM brands WHERE name = 'Good Smile Company'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-034');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-034-V1', 'Matte Black / M/L', 39.00, 'M/L', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-034'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-034-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 24, 0, 5, 24, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-034-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-034-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-034', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-034%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ENERV%20Technical%20Ripstop%20B%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'NERV Technical Ripstop Bucket Hat', 0,
  (SELECT id FROM products WHERE sku = 'ACC-034'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-034');

-- 35. Akatsuki Cloud Stitched Knit Beanie (ACC-035)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Akatsuki Cloud Stitched Knit Beanie', 'ACC-035', 'Soft double-knit black beanie featuring minimalist white outline cloud embroidery.', 31.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Headwear & Caps'),
  (SELECT MIN(id) FROM brands WHERE name = 'Movic Japan'),
  (SELECT MIN(id) FROM series WHERE name = 'Naruto Shippuden'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-035');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-035-V1', 'Black/White / One Size', 31.00, 'One Size', 'Black/White',
  (SELECT id FROM products WHERE sku = 'ACC-035'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-035-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 37, 0, 5, 37, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-035-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-035-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-035', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-035%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EAkatsuki%20Cloud%20Stitched%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENARUTO%20SHIPPUDEN%3C/text%3E%3C/svg%3E', 'Akatsuki Cloud Stitched Knit Beanie', 0,
  (SELECT id FROM products WHERE sku = 'ACC-035'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-035');

-- 36. Devil Hunter Structured Snapback Cap (ACC-036)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Devil Hunter Structured Snapback Cap', 'ACC-036', 'Flat-brim structured wool-blend cap with bold monochrome Tokyo Division lettering.', 36.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Headwear & Caps'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'Chainsaw Man'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-036');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-036-V1', 'Black / Adjustable', 36.00, 'Adjustable', 'Black',
  (SELECT id FROM products WHERE sku = 'ACC-036'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-036-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 29, 0, 5, 29, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-036-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-036-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-036', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-036%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EDevil%20Hunter%20Structured%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ECHAINSAW%20MAN%3C/text%3E%3C/svg%3E', 'Devil Hunter Structured Snapback Cap', 0,
  (SELECT id FROM products WHERE sku = 'ACC-036'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-036');

-- 37. NERV Telemetry Matte MagSafe Phone Case (ACC-037)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'NERV Telemetry Matte MagSafe Phone Case', 'ACC-037', 'Shock-absorbing matte polycarbonate case printed with minimalist Evangelion telemetry grid lines.', 38.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Phone & Tech Accessories'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-037');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-037-V1', 'Matte Black / Universal Pro', 38.00, 'Universal Pro', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-037'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-037-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 45, 0, 5, 45, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-037-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-037-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-037-V2', 'Limited Edition Noir / Universal Pro', 44.00, 'Universal Pro', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-037'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-037-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 22, 0, 5, 22, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-037-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-037-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-037', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-037%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ENERV%20Telemetry%20Matte%20Mag%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'NERV Telemetry Matte MagSafe Phone Case', 0,
  (SELECT id FROM products WHERE sku = 'ACC-037'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-037');

-- 38. Demon Slayer Checkered Woven Wrist Lanyard (ACC-038)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Demon Slayer Checkered Woven Wrist Lanyard', 'ACC-038', 'High-density jacquard woven phone wrist strap in monochrome checkered pattern with matte clasp.', 19.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Phone & Tech Accessories'),
  (SELECT MIN(id) FROM brands WHERE name = 'Aniplex+'),
  (SELECT MIN(id) FROM series WHERE name = 'Demon Slayer'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-038');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-038-V1', 'Black/White / One Size', 19.00, 'One Size', 'Black/White',
  (SELECT id FROM products WHERE sku = 'ACC-038'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-038-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 55, 0, 5, 55, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-038-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-038-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-038', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-038%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EDemon%20Slayer%20Checkered%20W%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EDEMON%20SLAYER%3C/text%3E%3C/svg%3E', 'Demon Slayer Checkered Woven Wrist Lanyard', 0,
  (SELECT id FROM products WHERE sku = 'ACC-038'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-038');

-- 39. Cursed Seal Silicone Earbud Protective Case (ACC-039)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Cursed Seal Silicone Earbud Protective Case', 'ACC-039', 'Matte soft-touch protective earbud shell with metal carabiner and debossed cursed seal.', 24.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Phone & Tech Accessories'),
  (SELECT MIN(id) FROM brands WHERE name = 'Bandai Namco'),
  (SELECT MIN(id) FROM series WHERE name = 'Jujutsu Kaisen'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-039');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-039-V1', 'Obsidian / Pro Gen', 24.00, 'Pro Gen', 'Obsidian',
  (SELECT id FROM products WHERE sku = 'ACC-039'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-039-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 40, 0, 5, 40, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-039-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-039-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-039', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-039%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ECursed%20Seal%20Silicone%20Ear%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EJUJUTSU%20KAISEN%3C/text%3E%3C/svg%3E', 'Cursed Seal Silicone Earbud Protective Case', 0,
  (SELECT id FROM products WHERE sku = 'ACC-039'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-039');

-- 40. Kaneki Monochrome Braided USB-C Cable (ACC-040)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Kaneki Monochrome Braided USB-C Cable', 'ACC-040', '1.5m braided nylon fast-charging cable with anodized aluminum Anteiku-engraved connectors.', 22.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Phone & Tech Accessories'),
  (SELECT MIN(id) FROM brands WHERE name = 'Cospa Tokyo'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-040');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-040-V1', 'Black/Silver / 1.5 Meter', 22.00, '1.5 Meter', 'Black/Silver',
  (SELECT id FROM products WHERE sku = 'ACC-040'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-040-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 38, 0, 5, 38, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-040-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-040-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-040', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-040%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EKaneki%20Monochrome%20Braide%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Kaneki Monochrome Braided USB-C Cable', 0,
  (SELECT id FROM products WHERE sku = 'ACC-040'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-040');

-- 41. Pochita Pull-Cord Phone Grip Stand (ACC-041)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Pochita Pull-Cord Phone Grip Stand', 'ACC-041', 'Collapsible magnetic phone grip featuring clean monochrome embossed line artwork.', 18.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Phone & Tech Accessories'),
  (SELECT MIN(id) FROM brands WHERE name = 'Good Smile Company'),
  (SELECT MIN(id) FROM series WHERE name = 'Chainsaw Man'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-041');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-041-V1', 'Matte Black / One Size', 18.00, 'One Size', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-041'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-041-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 48, 0, 5, 48, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-041-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-041-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-041', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-041%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EPochita%20Pull-Cord%20Phone%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ECHAINSAW%20MAN%3C/text%3E%3C/svg%3E', 'Pochita Pull-Cord Phone Grip Stand', 0,
  (SELECT id FROM products WHERE sku = 'ACC-041'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-041');

-- 42. State Alchemist Pocket Watch Edition (ACC-042)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'State Alchemist Pocket Watch Edition', 'ACC-042', 'Engraved stainless steel hunter-case quartz pocket watch with chain and archival presentation box.', 128.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Watches & Timepieces'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Fullmetal Alchemist'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-042');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-042-V1', 'Brushed Silver / 48mm Case', 128.00, '48mm Case', 'Brushed Silver',
  (SELECT id FROM products WHERE sku = 'ACC-042'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-042-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 12, 0, 5, 12, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-042-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-042-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-042-V2', 'Limited Edition Noir / 48mm Case', 134.00, '48mm Case', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-042'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-042-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 8, 0, 5, 8, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-042-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-042-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-042', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-042%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EState%20Alchemist%20Pocket%20W%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EFULLMETAL%20ALCHEMIST%3C/text%3E%3C/svg%3E', 'State Alchemist Pocket Watch Edition', 0,
  (SELECT id FROM products WHERE sku = 'ACC-042'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-042');

-- 43. Tokyo Ghoul Monochrome Minimalist Watch (ACC-043)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Tokyo Ghoul Monochrome Minimalist Watch', 'ACC-043', 'Japanese Miyota quartz watch with matte black sunray dial, Roman numerals, and calfskin strap.', 145.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Watches & Timepieces'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-043');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-043-V1', 'Black/Silver / 40mm Case', 145.00, '40mm Case', 'Black/Silver',
  (SELECT id FROM products WHERE sku = 'ACC-043'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-043-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 10, 0, 5, 10, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-043-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-043-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-043-V2', 'Limited Edition Noir / 40mm Case', 151.00, '40mm Case', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-043'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-043-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 8, 0, 5, 8, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-043-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-043-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-043', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-043%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ETokyo%20Ghoul%20Monochrome%20M%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Tokyo Ghoul Monochrome Minimalist Watch', 0,
  (SELECT id FROM products WHERE sku = 'ACC-043'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-043');

-- 44. NERV Field Chronograph Wristwatch (ACC-044)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'NERV Field Chronograph Wristwatch', 'ACC-044', 'Matte gunmetal tactical chronograph with luminous monochrome indices and nylon NATO strap.', 149.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Watches & Timepieces'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-044');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-044-V1', 'Gunmetal / 42mm Case', 149.00, '42mm Case', 'Gunmetal',
  (SELECT id FROM products WHERE sku = 'ACC-044'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-044-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 9, 0, 5, 9, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-044-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-044-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-044', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-044%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ENERV%20Field%20Chronograph%20W%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'NERV Field Chronograph Wristwatch', 0,
  (SELECT id FROM products WHERE sku = 'ACC-044'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-044');

-- 45. Survey Corps Leather Strap Quartz Watch (ACC-045)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Survey Corps Leather Strap Quartz Watch', 'ACC-045', 'Clean architectural dial watch featuring subtle debossed emblem at 12 o''clock and black leather band.', 135.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Watches & Timepieces'),
  (SELECT MIN(id) FROM brands WHERE name = 'SuperGroupies'),
  (SELECT MIN(id) FROM series WHERE name = 'Attack on Titan'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-045');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-045-V1', 'Obsidian / 40mm Case', 135.00, '40mm Case', 'Obsidian',
  (SELECT id FROM products WHERE sku = 'ACC-045'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-045-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 11, 0, 5, 11, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-045-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-045-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-045', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-045%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ESurvey%20Corps%20Leather%20Str%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3EATTACK%20ON%20TITAN%3C/text%3E%3C/svg%3E', 'Survey Corps Leather Strap Quartz Watch', 0,
  (SELECT id FROM products WHERE sku = 'ACC-045'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-045');

-- 46. Berserk Eclipse Stitched Extended Desk Mat (ACC-046)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Berserk Eclipse Stitched Extended Desk Mat', 'ACC-046', '900x400mm micro-woven speed-surface desk mat with monochrome ink artwork and anti-fray stitched edges.', 44.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Desk Mats & Stationery'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Berserk'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-046');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-046-V1', 'Black/White / 900x400mm', 44.00, '900x400mm', 'Black/White',
  (SELECT id FROM products WHERE sku = 'ACC-046'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-046-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 30, 0, 5, 30, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-046-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-046-V1'));
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-046-V2', 'Limited Edition Noir / 900x400mm', 50.00, '900x400mm', 'Limited Edition Noir',
  (SELECT id FROM products WHERE sku = 'ACC-046'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-046-V2');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 15, 0, 5, 15, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-046-V2'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-046-V2'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-046', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-046%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EBerserk%20Eclipse%20Stitched%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EBERSERK%3C/text%3E%3C/svg%3E', 'Berserk Eclipse Stitched Extended Desk Mat', 0,
  (SELECT id FROM products WHERE sku = 'ACC-046'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-046');

-- 47. Evangelion Blueprint XL Archival Desk Mat (ACC-047)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Evangelion Blueprint XL Archival Desk Mat', 'ACC-047', 'Technical schematic desk mat printed in crisp white vector lines on deep matte charcoal neoprene.', 46.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Desk Mats & Stationery'),
  (SELECT MIN(id) FROM brands WHERE name = 'Kotobukiya'),
  (SELECT MIN(id) FROM series WHERE name = 'Neon Genesis Evangelion'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-047');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-047-V1', 'Charcoal/White / 900x400mm', 46.00, '900x400mm', 'Charcoal/White',
  (SELECT id FROM products WHERE sku = 'ACC-047'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-047-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 26, 0, 5, 26, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-047-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-047-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-047', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-047%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3EEvangelion%20Blueprint%20XL%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ENEON%20GENESIS%20EVANGELIO%3C/text%3E%3C/svg%3E', 'Evangelion Blueprint XL Archival Desk Mat', 0,
  (SELECT id FROM products WHERE sku = 'ACC-047'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-047');

-- 48. Nichirin Etched Brass Metal Bookmark (ACC-048)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Nichirin Etched Brass Metal Bookmark', 'ACC-048', 'Photo-etched blackened steel bookmark with woven black silk tassel and protective sleeve.', 16.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Desk Mats & Stationery'),
  (SELECT MIN(id) FROM brands WHERE name = 'Movic Japan'),
  (SELECT MIN(id) FROM series WHERE name = 'Demon Slayer'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-048');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-048-V1', 'Blackened Steel / 120mm', 16.00, '120mm', 'Blackened Steel',
  (SELECT id FROM products WHERE sku = 'ACC-048'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-048-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 52, 0, 5, 52, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-048-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-048-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-048', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-048%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3ENichirin%20Etched%20Brass%20Me%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EDEMON%20SLAYER%3C/text%3E%3C/svg%3E', 'Nichirin Etched Brass Metal Bookmark', 0,
  (SELECT id FROM products WHERE sku = 'ACC-048'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-048');

-- 49. Tokyo Archive Hardcover Dot-Grid Notebook (ACC-049)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Tokyo Archive Hardcover Dot-Grid Notebook', 'ACC-049', 'A5 lay-flat clothbound notebook with 160gsm ivory paper, black ribbon marker, and debossed cover.', 26.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Desk Mats & Stationery'),
  (SELECT MIN(id) FROM brands WHERE name = 'ANTEIKU Studio'),
  (SELECT MIN(id) FROM series WHERE name = 'Tokyo Ghoul'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-049');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-049-V1', 'Matte Black / A5', 26.00, 'A5', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-049'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-049-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 34, 0, 5, 34, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-049-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-049-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-049', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23f4f4f5''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%23d4d4d8''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%2309090b'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%2309090b''%3EACC-049%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%2309090b''%3ETokyo%20Archive%20Hardcover%20%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%2371717a''%3ETOKYO%20GHOUL%3C/text%3E%3C/svg%3E', 'Tokyo Archive Hardcover Dot-Grid Notebook', 0,
  (SELECT id FROM products WHERE sku = 'ACC-049'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-049');

-- 50. Straw Hat Grand Line Metal Pen & Case Set (ACC-050)
INSERT INTO products (product_name, sku, description, price, status, release_date, category_id, brand_id, series_id, created_at, updated_at)
SELECT 'Straw Hat Grand Line Metal Pen & Case Set', 'ACC-050', 'Weighted matte aluminum rollerball pen engraved with nautical coordinates in a hinged tin case.', 38.00, 'ACTIVE', CURRENT_TIMESTAMP,
  (SELECT MIN(id) FROM categories WHERE name = 'Desk Mats & Stationery'),
  (SELECT MIN(id) FROM brands WHERE name = 'Aniplex+'),
  (SELECT MIN(id) FROM series WHERE name = 'One Piece'),
  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM products WHERE sku = 'ACC-050');
INSERT INTO product_variant (sku, name, price, size, color, product_id, created_at, updated_at)
SELECT 'ACC-050-V1', 'Matte Black / Standard', 38.00, 'Standard', 'Matte Black',
  (SELECT id FROM products WHERE sku = 'ACC-050'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_variant WHERE sku = 'ACC-050-V1');
INSERT INTO inventory (quantity, reserved_quantity, re_order_level, available_quantity, update_at, product_variant_id, created_at, updated_at)
SELECT 22, 0, 5, 22, CURRENT_TIMESTAMP,
  (SELECT id FROM product_variant WHERE sku = 'ACC-050-V1'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM inventory WHERE product_variant_id = (SELECT id FROM product_variant WHERE sku = 'ACC-050-V1'));
INSERT INTO product_images (public_id, image_url, alt_text, display_order, product_id, created_at, updated_at)
SELECT 'seed_img_acc-050', 'data:image/svg+xml,%3Csvg xmlns=''http://www.w3.org/2000/svg'' viewBox=''0 0 600 750''%3E%3Crect width=''600'' height=''750'' fill=''%23111''/%3E%3Crect x=''24'' y=''24'' width=''552'' height=''702'' fill=''none'' stroke=''%2327272a''/%3E%3Ccircle cx=''300'' cy=''290'' r=''88'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Cpolygon points=''300,220 352,290 300,360 248,290'' fill=''none'' stroke=''%23fafafa'' stroke-width=''1.5''/%3E%3Ctext x=''300'' y=''297'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''20'' font-weight=''700'' fill=''%23fafafa''%3EACC-050%3C/text%3E%3Ctext x=''300'' y=''455'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''19'' font-weight=''700'' fill=''%23fafafa''%3EStraw%20Hat%20Grand%20Line%20Met%3C/text%3E%3Ctext x=''300'' y=''486'' text-anchor=''middle'' font-family=''sans-serif'' font-size=''12'' fill=''%23a1a1aa''%3EONE%20PIECE%3C/text%3E%3C/svg%3E', 'Straw Hat Grand Line Metal Pen & Case Set', 0,
  (SELECT id FROM products WHERE sku = 'ACC-050'), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM product_images WHERE public_id = 'seed_img_acc-050');
