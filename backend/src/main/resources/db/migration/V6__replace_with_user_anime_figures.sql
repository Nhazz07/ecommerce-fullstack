-- Flyway V6: Replace all generated/external images with the 15 user-uploaded official anime figure & chibi photos
-- (Bleach, Hunter x Hunter, and Attack on Titan) across products, categories, brands, and series.

-- 1. Ensure Bleach and Hunter x Hunter exist in series
INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Bleach', 'series-bleach', 'Soul Reaper captains, Hollow transformations, and Thousand-Year Blood War collector statues.', '/images/products/bleach-mugetsu-ichigo.jpg', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Bleach');

INSERT INTO series (name, public_id, description, image_url, created_at, updated_at)
SELECT 'Hunter x Hunter', 'series-hunter-x-hunter', 'Hunters, Phantom Troupe leaders, Chimera Ant statues, and official Nendoroid & Look Up figures.', '/images/products/hxh-adult-gon-freecss.jpg', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM series WHERE name = 'Hunter x Hunter');

-- 2. Replace all series images with the user's uploaded images
UPDATE series SET image_url = '/images/products/bleach-mugetsu-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Bleach';
UPDATE series SET image_url = '/images/products/hxh-adult-gon-freecss.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Hunter x Hunter';
UPDATE series SET image_url = '/images/products/aot-eren-attack-titan-diorama.png', updated_at = CURRENT_TIMESTAMP WHERE name = 'Attack on Titan';
UPDATE series SET image_url = '/images/products/bleach-vasto-lorde-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Berserk';
UPDATE series SET image_url = '/images/products/bleach-renji-abarai-zabimaru.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Demon Slayer';
UPDATE series SET image_url = '/images/products/hxh-chrollo-lucilfer.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Tokyo Ghoul';
UPDATE series SET image_url = '/images/products/hxh-killua-zoldyck-yoyo.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Jujutsu Kaisen';
UPDATE series SET image_url = '/images/products/aot-levi-vs-beast-titan.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Chainsaw Man';
UPDATE series SET image_url = '/images/products/hxh-kurapika-chain.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('Naruto', 'Naruto Shippuden');
UPDATE series SET image_url = '/images/products/aot-eren-mikasa-armin-diorama.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'One Piece';
UPDATE series SET image_url = '/images/products/aot-erwin-levi-forest-statue.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Neon Genesis Evangelion';
UPDATE series SET image_url = '/images/products/hxh-gon-nendoroid.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Fullmetal Alchemist';
UPDATE series SET image_url = '/images/products/bleach-vasto-lorde-ichigo.jpg', updated_at = CURRENT_TIMESTAMP
WHERE image_url IS NULL OR image_url NOT LIKE '/images/products/%';

-- 3. Replace all category images with the user's uploaded images
UPDATE categories SET image_url = '/images/products/bleach-mugetsu-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Scale Figures';
UPDATE categories SET image_url = '/images/products/bleach-renji-abarai-zabimaru.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Replica Katanas';
UPDATE categories SET image_url = '/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Chibi & Nendoroids';
UPDATE categories SET image_url = '/images/products/hxh-gon-nendoroid.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Anime Plushies';
UPDATE categories SET image_url = '/images/products/hxh-killua-zoldyck-yoyo.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Anime Apparel';
UPDATE categories SET image_url = '/images/products/aot-eren-mikasa-armin-diorama.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Manga & Box Sets';
UPDATE categories SET image_url = '/images/products/aot-erwin-levi-forest-statue.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Blu-ray & Vinyl';
UPDATE categories SET image_url = '/images/products/aot-eren-attack-titan-diorama.png', updated_at = CURRENT_TIMESTAMP WHERE name = 'Gaming & Keycaps';
UPDATE categories SET image_url = '/images/products/bleach-vasto-lorde-ichigo.jpg', updated_at = CURRENT_TIMESTAMP
WHERE image_url IS NULL OR image_url NOT LIKE '/images/products/%';

-- 4. Replace all brand logo_url values with the user's uploaded images
UPDATE brands SET logo_url = '/images/products/bleach-vasto-lorde-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 1;
UPDATE brands SET logo_url = '/images/products/bleach-mugetsu-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 2;
UPDATE brands SET logo_url = '/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 3;
UPDATE brands SET logo_url = '/images/products/hxh-adult-gon-freecss.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 4;
UPDATE brands SET logo_url = '/images/products/aot-eren-attack-titan-diorama.png', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 5;
UPDATE brands SET logo_url = '/images/products/aot-levi-vs-beast-titan.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 6;
UPDATE brands SET logo_url = '/images/products/hxh-kurapika-chain.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 7;
UPDATE brands SET logo_url = '/images/products/aot-erwin-levi-forest-statue.jpg', updated_at = CURRENT_TIMESTAMP WHERE id % 8 = 0;

-- 5. Update ACC-001 through ACC-015 to showcase the exact 15 user-uploaded anime characters
UPDATE products
SET product_name = 'Bleach - Vasto Lorde Ichigo Kurosaki (Full Hollow) Scale Statue',
    description = 'Hand-painted 1/6 scale resin statue capturing Vasto Lorde Ichigo Kurosaki unleashing crimson spiritual energy atop a shattered rock base.',
    price = 189.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-001';

UPDATE products
SET product_name = 'Bleach - Renji Abarai (Zabimaru Shikai) Battle Statue',
    description = 'Dynamic battle statue of Lieutenant Renji Abarai wielding his segmented Zanpakuto Zabimaru in mid-strike with impact shockwave base.',
    price = 159.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-002';

UPDATE products
SET product_name = 'Bleach - Mugetsu Ichigo Kurosaki (Final Getsuga Tensho) Statue',
    description = 'Collector-grade resin statue of Ichigo Kurosaki in Final Getsuga Tensho Mugetsu form wrapped in translucent blue-violet spirit flames.',
    price = 219.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-003';

UPDATE products
SET product_name = 'Bleach - Ichigo Kurosaki (Horn of Salvation) FWX Chibi Figure',
    description = 'FWX Studio stylized vinyl chibi figure of Ichigo Kurosaki in Horn of Salvation form with translucent flame effects and collector window box.',
    price = 49.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-004';

UPDATE products
SET product_name = 'Hunter x Hunter - Kurapika (Judgment Chain) Action Figure',
    description = 'Articulated collector figure of Kurapika with Scarlet Eyes and silver Judgment Chain wrapped across his hand in iconic blue-and-gold tabard.',
    price = 94.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-005';

UPDATE products
SET product_name = 'Hunter x Hunter - Chrollo Lucilfer (Phantom Troupe) Scale Figure',
    description = 'Detailed scale figure of Phantom Troupe leader Chrollo Lucilfer in his fur-trimmed coat holding Bandit''s Secret skill book.',
    price = 124.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-006';

UPDATE products
SET product_name = 'Hunter x Hunter - Killua Zoldyck (Yo-Yo) Banpresto Figure',
    description = 'Official Banpresto action pose figure of Killua Zoldyck spinning his signature weighted alloy yo-yo in dynamic mid-sprint stance.',
    price = 54.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-007';

UPDATE products
SET product_name = 'Hunter x Hunter - Hisoka & Chrollo Look Up Chibi 2-Pack',
    description = 'Official MegaHouse Look Up series sitting chibi figure 2-pack featuring Hisoka Morow and Chrollo Lucilfer with articulated tilting heads.',
    price = 79.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-008';

UPDATE products
SET product_name = 'Hunter x Hunter - Adult Gon Freecss (Chimera Ant) Resin Statue',
    description = 'Towering collector resin statue of Adult Gon Freecss unleashing Jajanken aura with sculpted golden energy vortex base.',
    price = 239.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-009';

UPDATE products
SET product_name = 'Hunter x Hunter - Gon Freecss Nendoroid Chibi Figure',
    description = 'Good Smile Company Nendoroid chibi figure of Gon Freecss complete with interchangeable expressions, Jajanken effect parts, and display stand.',
    price = 59.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-010';

UPDATE products
SET product_name = 'Hunter x Hunter - Killua Zoldyck Nendoroid Chibi Figure',
    description = 'Good Smile Company Nendoroid chibi figure of Killua Zoldyck featuring his yo-yo accessory, interchangeable face plates, and display base.',
    price = 59.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-011';

UPDATE products
SET product_name = 'Attack on Titan - Eren, Mikasa & Armin ODM Battle Diorama',
    description = 'Tri-character collector diorama showcasing Eren Yeager, Mikasa Ackerman, and Armin Arlert launching in Survey Corps ODM gear over Shiganshina rooftops.',
    price = 269.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-012';

UPDATE products
SET product_name = 'Attack on Titan - Eren Yeager Attack Titan Shiganshina Statue',
    description = 'Masterpiece large-scale resin diorama of Eren''s Attack Titan smashing through Shiganshina wall ruins amid billowing smoke and flying debris.',
    price = 349.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-013';

UPDATE products
SET product_name = 'Attack on Titan - Levi Ackerman vs. Beast Titan Scale Figure',
    description = 'Final Season collector statue capturing Captain Levi Ackerman mid-air with dual ultrahard steel blades above the shattered Beast Titan base.',
    price = 179.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-014';

UPDATE products
SET product_name = 'Attack on Titan - Erwin Smith & Levi Ackerman Forest Diorama',
    description = 'Museum-scale diorama statue of Commander Erwin Smith and Captain Levi Ackerman standing watch atop the Giant Forest tree branches.',
    price = 299.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-015';

-- Sync variant prices for ACC-001 through ACC-015 so cards display the updated prices
UPDATE product_variant
SET price = (SELECT p.price FROM products p WHERE p.id = product_variant.product_id),
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (
    SELECT id FROM products
    WHERE sku IN (
        'ACC-001','ACC-002','ACC-003','ACC-004','ACC-005',
        'ACC-006','ACC-007','ACC-008','ACC-009','ACC-010',
        'ACC-011','ACC-012','ACC-013','ACC-014','ACC-015'
    )
);

-- 6. Assign exact user-uploaded images to ACC-001 .. ACC-015
UPDATE product_images SET image_url = '/images/products/bleach-vasto-lorde-ichigo.jpg', alt_text = 'Vasto Lorde Ichigo Kurosaki Scale Statue', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-001');
UPDATE product_images SET image_url = '/images/products/bleach-renji-abarai-zabimaru.jpg', alt_text = 'Renji Abarai Zabimaru Battle Statue', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-002');
UPDATE product_images SET image_url = '/images/products/bleach-mugetsu-ichigo.jpg', alt_text = 'Mugetsu Ichigo Kurosaki Statue', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-003');
UPDATE product_images SET image_url = '/images/products/bleach-ichigo-horn-of-salvation-chibi.jpg', alt_text = 'Ichigo Kurosaki Horn of Salvation Chibi Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-004');
UPDATE product_images SET image_url = '/images/products/hxh-kurapika-chain.jpg', alt_text = 'Kurapika Judgment Chain Action Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-005');
UPDATE product_images SET image_url = '/images/products/hxh-chrollo-lucilfer.jpg', alt_text = 'Chrollo Lucilfer Scale Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-006');
UPDATE product_images SET image_url = '/images/products/hxh-killua-zoldyck-yoyo.jpg', alt_text = 'Killua Zoldyck Yo-Yo Banpresto Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-007');
UPDATE product_images SET image_url = '/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg', alt_text = 'Hisoka and Chrollo Look Up Chibi 2-Pack', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-008');
UPDATE product_images SET image_url = '/images/products/hxh-adult-gon-freecss.jpg', alt_text = 'Adult Gon Freecss Resin Statue', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-009');
UPDATE product_images SET image_url = '/images/products/hxh-gon-nendoroid.jpg', alt_text = 'Gon Freecss Nendoroid Chibi Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-010');
UPDATE product_images SET image_url = '/images/products/hxh-killua-nendoroid.jpg', alt_text = 'Killua Zoldyck Nendoroid Chibi Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-011');
UPDATE product_images SET image_url = '/images/products/aot-eren-mikasa-armin-diorama.jpg', alt_text = 'Eren Mikasa Armin ODM Battle Diorama', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-012');
UPDATE product_images SET image_url = '/images/products/aot-eren-attack-titan-diorama.png', alt_text = 'Eren Yeager Attack Titan Shiganshina Statue', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-013');
UPDATE product_images SET image_url = '/images/products/aot-levi-vs-beast-titan.jpg', alt_text = 'Levi Ackerman vs Beast Titan Scale Figure', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-014');
UPDATE product_images SET image_url = '/images/products/aot-erwin-levi-forest-statue.jpg', alt_text = 'Erwin Smith and Levi Ackerman Forest Diorama', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku = 'ACC-015');

-- 7. Replace ALL remaining product images (ACC-016 .. ACC-050 and any other products) using ONLY the user's 15 images
UPDATE product_images SET image_url = '/images/products/bleach-vasto-lorde-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-016','ACC-031','ACC-046'));
UPDATE product_images SET image_url = '/images/products/bleach-renji-abarai-zabimaru.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-017','ACC-032','ACC-047'));
UPDATE product_images SET image_url = '/images/products/bleach-mugetsu-ichigo.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-018','ACC-033','ACC-048'));
UPDATE product_images SET image_url = '/images/products/bleach-ichigo-horn-of-salvation-chibi.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-019','ACC-034','ACC-049'));
UPDATE product_images SET image_url = '/images/products/hxh-kurapika-chain.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-020','ACC-035','ACC-050'));
UPDATE product_images SET image_url = '/images/products/hxh-chrollo-lucilfer.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-021','ACC-036'));
UPDATE product_images SET image_url = '/images/products/hxh-killua-zoldyck-yoyo.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-022','ACC-037'));
UPDATE product_images SET image_url = '/images/products/hxh-hisoka-chrollo-lookup-chibi.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-023','ACC-038'));
UPDATE product_images SET image_url = '/images/products/hxh-adult-gon-freecss.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-024','ACC-039'));
UPDATE product_images SET image_url = '/images/products/hxh-gon-nendoroid.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-025','ACC-040'));
UPDATE product_images SET image_url = '/images/products/hxh-killua-nendoroid.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-026','ACC-041'));
UPDATE product_images SET image_url = '/images/products/aot-eren-mikasa-armin-diorama.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-027','ACC-042'));
UPDATE product_images SET image_url = '/images/products/aot-eren-attack-titan-diorama.png', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-028','ACC-043'));
UPDATE product_images SET image_url = '/images/products/aot-levi-vs-beast-titan.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-029','ACC-044'));
UPDATE product_images SET image_url = '/images/products/aot-erwin-levi-forest-statue.jpg', updated_at = CURRENT_TIMESTAMP WHERE product_id IN (SELECT id FROM products WHERE sku IN ('ACC-030','ACC-045'));

-- Catch-all safety: ensure no product image still points to any deleted AI image or external Crunchyroll URL
UPDATE product_images
SET image_url = '/images/products/bleach-mugetsu-ichigo.jpg',
    updated_at = CURRENT_TIMESTAMP
WHERE image_url LIKE 'https://store.crunchyroll.com/%'
   OR image_url LIKE '/images/series/%'
   OR image_url LIKE '/images/brands/%'
   OR image_url = '/images/hero-banner.jpg'
   OR image_url IN (
       '/images/products/enamel-pins.jpg',
       '/images/products/keychains.jpg',
       '/images/products/jewelry.jpg',
       '/images/products/bags.jpg',
       '/images/products/headwear.jpg',
       '/images/products/phone-tech.jpg',
       '/images/products/watches.jpg',
       '/images/products/desk-mats.jpg'
   );
