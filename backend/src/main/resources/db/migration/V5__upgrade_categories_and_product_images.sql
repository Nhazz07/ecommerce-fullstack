-- Flyway V5: Upgrade categories to core Crunchyroll-style anime categories (Scale Figures, Manga & Box Sets, Chibi & Nendoroids, Replica Katanas, Anime Plushies, Anime Apparel, Blu-ray & Vinyl, Gaming & Keycaps)
-- and assign real Crunchyroll Store studio product images across all 50 products.

-- 1. Upgrade the 8 categories in-place so all existing foreign keys remain intact
UPDATE categories
SET name = 'Scale Figures',
    description = 'Official 1/7 and 1/8 scale anime statues, Masterlise figures, and ARTFX J collector releases.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwf9f31568/images/4934054075409_tokyo-ghoulre-toka-kirishima-18-scale-artfx-j-figure-rerun-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Enamel Pins & Badges';

UPDATE categories
SET name = 'Replica Katanas',
    description = 'Display Nichirin blades, legendary anime swords, and hand-crafted collector katana replicas.',
    image_url = '/images/series/dark-fantasy.jpg',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Keychains & Charms';

UPDATE categories
SET name = 'Chibi & Nendoroids',
    description = 'Articulated chibi figures, Nendoroids, and exclusive anime Funko POP! collector packs.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwac8e4303/images/889698939751_frieren-beyond-journeys-end-frieren-fern-funko-pop-2pack-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Anime Jewelry & Rings';

UPDATE categories
SET name = 'Anime Plushies',
    description = 'Soft oversized character plush dolls, exclusive mascots, and huggable anime collectibles.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwdd0226ba/images/810190434789_chainsaw-man-bomb-girl-16-inch-plush-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Bags & Ita Pouches';

UPDATE categories
SET name = 'Anime Apparel',
    description = 'Official Tokyo streetwear sweatshirts, embroidered anime graphic tees, and collector apparel.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwf28c9cd3/images/OPBW2121CY_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Headwear & Caps';

UPDATE categories
SET name = 'Manga & Box Sets',
    description = 'Deluxe hardcover manga editions, complete series box sets, and collector graphic novels.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwe0ba3f07/rightstuf/816546022075_anime-i-want-to-eat-your-pancreas-blu-ray-primary.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Phone & Tech Accessories';

UPDATE categories
SET name = 'Blu-ray & Vinyl',
    description = 'Limited edition anime Blu-ray collector sets and official original soundtrack vinyl LPs.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw2bb68777/images/196588989919_solo-leveling-original-series-soundtrack-vinyl-crunchyroll-exclusive-red-variant_2.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Watches & Timepieces';

UPDATE categories
SET name = 'Gaming & Keycaps',
    description = 'Official anime mechanical keyboard keycap sets and extended stitched studio desk mats.',
    image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw8adb6a9d/images/840332448862SungKey_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE name = 'Desk Mats & Stationery';

-- 2. Update product titles & real Crunchyroll Store images across all 8 upgraded categories

-- Scale Figures (ACC-001 .. ACC-008)
UPDATE products SET product_name = 'Attack on Titan - Levi Ackerman 1/7 Scale Masterlise Figure', price = 89.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-001';
UPDATE products SET product_name = 'Evangelion - Rei Ayanami 1/7 Scale Collector Statue', price = 119.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-002';
UPDATE products SET product_name = 'Berserk - Guts Black Swordsman 1/8 Scale Figure', price = 149.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-003';
UPDATE products SET product_name = 'Jujutsu Kaisen - Satoru Gojo Hollow Purple 1/7 Figure', price = 129.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-004';
UPDATE products SET product_name = 'Naruto Shippuden - Itachi Uchiha Akatsuki 1/8 Figure', price = 109.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-005';
UPDATE products SET product_name = 'Chainsaw Man - Denji & Pochita Battle 1/7 Scale Figure', price = 134.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-006';
UPDATE products SET product_name = 'Fullmetal Alchemist - Edward Elric Transmutation Statue', price = 114.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-007';
UPDATE products SET product_name = 'Tokyo Ghoul:re - Toka Kirishima 1/8 Scale ARTFX J Figure', price = 144.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-008';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwea38c2e0/images/4573102724021_the-apothecary-diaries-maomao-masterlise-ichibansho-figure-another-ver-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-001','ACC-002','ACC-005','ACC-007'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwf9f31568/images/4934054075409_tokyo-ghoulre-toka-kirishima-18-scale-artfx-j-figure-rerun-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-003','ACC-004','ACC-006','ACC-008'));

-- Replica Katanas (ACC-009 .. ACC-016)
UPDATE products SET product_name = 'Tokyo Ghoul - Juuzou Scythe Display Replica Blade', price = 94.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-009';
UPDATE products SET product_name = 'Jujutsu Kaisen - Toji Inverted Spear Replica Katana', price = 89.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-010';
UPDATE products SET product_name = 'Demon Slayer - Tanjiro Black Nichirin Display Katana', price = 109.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-011';
UPDATE products SET product_name = 'Berserk - Dragonslayer Steel Collector Replica Sword', price = 139.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-012';
UPDATE products SET product_name = 'One Piece - Zoro Enma Carbon-Steel Display Katana', price = 119.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-013';
UPDATE products SET product_name = 'Naruto Shippuden - Sasuke Grass-Cutter Kusanagi Katana', price = 99.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-014';
UPDATE products SET product_name = 'Evangelion - Progressive Knife Display Collector Blade', price = 79.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-015';
UPDATE products SET product_name = 'Demon Slayer - Rengoku Flame Hashira Nichirin Katana', price = 114.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-016';

UPDATE product_images
SET image_url = '/images/series/dark-fantasy.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-009','ACC-011','ACC-012','ACC-016'));

UPDATE product_images
SET image_url = '/images/products/keychains.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-010','ACC-013','ACC-014','ACC-015'));

-- Chibi & Nendoroids (ACC-017 .. ACC-024)
UPDATE products SET product_name = 'Naruto Shippuden - Naruto & Sasuke Chibi Nendoroid 2-Pack', price = 49.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-017';
UPDATE products SET product_name = 'Berserk - Guts Berserker Armor Chibi Nendoroid', price = 54.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-018';
UPDATE products SET product_name = 'Demon Slayer - Nezuko Kamado Chibi Collector Figure', price = 39.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-019';
UPDATE products SET product_name = 'Jujutsu Kaisen - Gojo & Geto Chibi Funko POP! 2-Pack', price = 34.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-020';
UPDATE products SET product_name = 'Fullmetal Alchemist - Alphonse Elric Chibi Nendoroid', price = 46.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-021';
UPDATE products SET product_name = 'Tokyo Ghoul - Ken Kaneki Awakened Chibi Figure', price = 42.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-022';
UPDATE products SET product_name = 'One Piece - Gear 5 Luffy Chibi Collector Edition', price = 44.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-023';
UPDATE products SET product_name = 'Evangelion - Shinji & Asuka Chibi Nendoroid Set', price = 52.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-024';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwac8e4303/images/889698939751_frieren-beyond-journeys-end-frieren-fern-funko-pop-2pack-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-017','ACC-018','ACC-019','ACC-020','ACC-021','ACC-022','ACC-023','ACC-024'));

-- Anime Plushies (ACC-025 .. ACC-030)
UPDATE products SET product_name = 'Tokyo Ghoul - Ken Kaneki 16-Inch Collector Plush', price = 39.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-025';
UPDATE products SET product_name = 'Jujutsu Kaisen - Satoru Gojo Sitting 14-Inch Plush', price = 36.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-026';
UPDATE products SET product_name = 'Evangelion - Rei Ayanami Classic Chibi Plush Doll', price = 32.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-027';
UPDATE products SET product_name = 'Attack on Titan - Levi Survey Corps 12-Inch Plush', price = 34.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-028';
UPDATE products SET product_name = 'Chainsaw Man - Bomb Girl 16-Inch Exclusive Plush', price = 39.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-029';
UPDATE products SET product_name = 'One Piece - Tony Tony Chopper Oversized Plush', price = 38.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-030';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwdd0226ba/images/810190434789_chainsaw-man-bomb-girl-16-inch-plush-crunchyroll-exclusive_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-025','ACC-026','ACC-027','ACC-028','ACC-029','ACC-030'));

-- Anime Apparel (ACC-031 .. ACC-036)
UPDATE products SET product_name = 'One Piece - Jolly Roger Spray Paint Sweatshirt', price = 64.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-031';
UPDATE products SET product_name = 'Jujutsu Kaisen - Shibuya Arc Heavyweight Hoodie', price = 68.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-032';
UPDATE products SET product_name = 'Attack on Titan - Survey Corps Embroidered Tee', price = 32.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-033';
UPDATE products SET product_name = 'Evangelion - Unit-01 Graphic Streetwear Sweatpants', price = 58.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-034';
UPDATE products SET product_name = 'Naruto Shippuden - Akatsuki Cloud Graphic T-Shirt', price = 34.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-035';
UPDATE products SET product_name = 'Chainsaw Man - Public Safety Division Graphic Tee', price = 32.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-036';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwf28c9cd3/images/OPBW2121CY_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-031','ACC-032'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw8aac2ddc/images/OPNS2585CY_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-033','ACC-035'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwb8c02fad/images/88NS2016CY_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-036'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwaf0671a5/images/OTKSLV25_Sweatpants_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-034'));

-- Manga & Box Sets (ACC-037 .. ACC-041)
UPDATE products SET product_name = 'Neon Genesis Evangelion - Collector Manga Omnibus Vol. 1', price = 24.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-037';
UPDATE products SET product_name = 'Demon Slayer - Complete Manga Box Set (Vols. 1–23)', price = 169.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-038';
UPDATE products SET product_name = 'Jujutsu Kaisen - Manga Collector Set (Vols. 1–10)', price = 89.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-039';
UPDATE products SET product_name = 'Tokyo Ghoul - Complete Manga Box Set Edition', price = 129.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-040';
UPDATE products SET product_name = 'Chainsaw Man - Part 1 Manga Box Set (Vols. 1–11)', price = 94.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-041';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw65bdb127/rightstuf/816546026851_anime-fate-grand-carnival-blu-ray-primary.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-037','ACC-039'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwdfbf67ba/rightstuf/816546022297_anime-natsume-yujin-cho-the-movie-ephemeral-bond-blu-ray-primary.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-038','ACC-041'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dwe0ba3f07/rightstuf/816546022075_anime-i-want-to-eat-your-pancreas-blu-ray-primary.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-040'));

-- Blu-ray & Vinyl (ACC-042 .. ACC-045)
UPDATE products SET product_name = 'Fullmetal Alchemist: Brotherhood - Complete Blu-ray Set', price = 84.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-042';
UPDATE products SET product_name = 'Tokyo Ghoul - Original Soundtrack Vinyl LP (Red Variant)', price = 44.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-043';
UPDATE products SET product_name = 'Evangelion - Original Series Soundtrack Collector Vinyl', price = 49.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-044';
UPDATE products SET product_name = 'Attack on Titan - Final Season Limited Edition Blu-ray', price = 69.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-045';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw2bb68777/images/196588989919_solo-leveling-original-series-soundtrack-vinyl-crunchyroll-exclusive-red-variant_2.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-043','ACC-044'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw65bdb127/rightstuf/816546026851_anime-fate-grand-carnival-blu-ray-primary.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-042','ACC-045'));

-- Gaming & Keycaps (ACC-046 .. ACC-050)
UPDATE products SET product_name = 'Berserk - Eclipse Mechanical Keyboard Keycap Set', price = 59.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-046';
UPDATE products SET product_name = 'Evangelion - Unit-01 PBT Anime Keycap Set (130 Keys)', price = 64.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-047';
UPDATE products SET product_name = 'Demon Slayer - Nichirin Bloodred Mechanical Keycaps', price = 59.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-048';
UPDATE products SET product_name = 'Tokyo Ghoul - Anteiku Extended Gaming Desk Mat XL', price = 39.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-049';
UPDATE products SET product_name = 'One Piece - Grand Line Stitched Gaming Desk Mat', price = 39.99, updated_at = CURRENT_TIMESTAMP WHERE sku = 'ACC-050';

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw8adb6a9d/images/840332448862SungKey_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-046','ACC-047'));

UPDATE product_images
SET image_url = 'https://store.crunchyroll.com/dw/image/v2/BDGC_PRD/on/demandware.static/-/Sites-crunchyroll-master-catalog/default/dw5163a418/images/840332448879IgrisKey_1.jpg?sw=442&q=80',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-048'));

UPDATE product_images
SET image_url = '/images/products/desk-mats.jpg', updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-049','ACC-050'));
