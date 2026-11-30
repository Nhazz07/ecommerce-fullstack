-- Flyway V7: Match every product title, description, series, category, variant price, and image caption (alt_text)
-- for ACC-016 through ACC-050 to the exact user-uploaded anime figure displayed on each product.

-- Bleach: Vasto Lorde Ichigo Kurosaki (ACC-016, ACC-031, ACC-046)
UPDATE products
SET product_name = 'Bleach - Vasto Lorde Ichigo Kurosaki (DX Metallic Ver.) Statue',
    description = 'Deluxe metallic-finish 1/6 scale resin statue of Vasto Lorde Ichigo Kurosaki with crimson spiritual pressure flames and sculpted rock base.',
    price = 219.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-016';

UPDATE products
SET product_name = 'Bleach - Vasto Lorde Ichigo Kurosaki (Hueco Mundo Edition) Statue',
    description = 'Hueco Mundo arc collector statue of Full Hollow Vasto Lorde Ichigo Kurosaki poised atop shattered Las Noches stone with energy effects.',
    price = 199.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-031';

UPDATE products
SET product_name = 'Bleach - Vasto Lorde Ichigo Kurosaki (Battle Damage Ver.) Figure',
    description = 'Battle-damaged collector edition figure of Vasto Lorde Ichigo Kurosaki featuring hand-painted Hollow mask cracks and dynamic crimson aura.',
    price = 209.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-046';

-- Bleach: Renji Abarai Zabimaru (ACC-017, ACC-032, ACC-047)
UPDATE products
SET product_name = 'Bleach - Renji Abarai (Zabimaru Unsealed DX Ver.) Statue',
    description = 'Deluxe battle statue of Renji Abarai unleashing his extended segmented Zanpakuto Zabimaru with sculpted shockwave impact base.',
    price = 179.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-017';

UPDATE products
SET product_name = 'Bleach - Renji Abarai (6th Division Lieutenant) Collector Figure',
    description = 'Collector scale figure of 6th Division Lieutenant Renji Abarai in mid-strike wielding Zabimaru Shikai over rocky terrain.',
    price = 164.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-032';

UPDATE products
SET product_name = 'Bleach - Renji Abarai (Soul Society Arc Re-Run) Battle Statue',
    description = 'Re-run edition battle statue capturing Renji Abarai swinging his roaring Zabimaru blade with dramatic flowing Soul Reaper robes.',
    price = 169.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-047';

-- Bleach: Mugetsu Ichigo Kurosaki (ACC-018, ACC-033, ACC-048)
UPDATE products
SET product_name = 'Bleach - Mugetsu Ichigo Kurosaki (Translucent Flame DX) Statue',
    description = 'Deluxe resin statue of Mugetsu Ichigo Kurosaki wrapped in translucent blue-violet Final Getsuga Tensho spirit flames on a stone plinth.',
    price = 249.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-018';

UPDATE products
SET product_name = 'Bleach - Mugetsu Ichigo Kurosaki (1/6 Scale Collector Ver.)',
    description = '1/6 scale collector statue showcasing Ichigo Kurosaki in Final Getsuga Tensho Mugetsu form with sculpted bandages and dark spirit aura.',
    price = 229.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-033';

UPDATE products
SET product_name = 'Bleach - Mugetsu Ichigo Kurosaki (Limited Edition Re-Run) Statue',
    description = 'Limited re-run resin statue of Mugetsu Ichigo Kurosaki featuring hand-shaded black hakama and glowing blue-purple flame accents.',
    price = 234.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-048';

-- Bleach: Ichigo Horn of Salvation Chibi (ACC-019, ACC-034, ACC-049)
UPDATE products
SET product_name = 'Bleach - Ichigo Kurosaki (Horn of Salvation) Special Vinyl Chibi',
    description = 'Special edition FWX Studio vinyl chibi figure of Ichigo Kurosaki in Horn of Salvation form with translucent orange flame base.',
    price = 54.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-019';

UPDATE products
SET product_name = 'Bleach - Ichigo Kurosaki (TYBW Horn of Salvation) Chibi Edition',
    description = 'Thousand-Year Blood War chibi vinyl collectible of Horn of Salvation Ichigo Kurosaki wielding Zangetsu on a rocky display stand.',
    price = 52.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-034';

UPDATE products
SET product_name = 'Bleach - Ichigo Kurosaki (Horn of Salvation) Collector Box Chibi',
    description = 'Window-boxed collector chibi figure of Horn of Salvation Ichigo Kurosaki with detailed Hollow horn sculpt and flame effects.',
    price = 59.99,
    series_id = (SELECT id FROM series WHERE name = 'Bleach' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-049';

-- Hunter x Hunter: Kurapika (ACC-020, ACC-035, ACC-050)
UPDATE products
SET product_name = 'Hunter x Hunter - Kurapika (Scarlet Eyes Ver.) Articulated Figure',
    description = 'Articulated action figure of Kurapika with glowing Scarlet Eyes and silver Judgment Chain coiled around his fingers.',
    price = 104.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-020';

UPDATE products
SET product_name = 'Hunter x Hunter - Kurapika (Yorknew City Arc) Collector Figure',
    description = 'Yorknew City arc collector figure of Kurapika in his signature blue-and-gold Kurta tabard wielding real-look metallic chains.',
    price = 99.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-035';

UPDATE products
SET product_name = 'Hunter x Hunter - Kurapika (Chain Jail DX Edition) Scale Figure',
    description = 'Deluxe articulated edition of Kurapika featuring poseable Judgment Chain and Chain Jail accessories.',
    price = 109.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-050';

-- Hunter x Hunter: Chrollo Lucilfer (ACC-021, ACC-036)
UPDATE products
SET product_name = 'Hunter x Hunter - Chrollo Lucilfer (Bandit''s Secret DX) Statue',
    description = 'Deluxe scale statue of Phantom Troupe leader Chrollo Lucilfer holding Bandit''s Secret in his iconic fur-trimmed coat.',
    price = 139.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-021';

UPDATE products
SET product_name = 'Hunter x Hunter - Chrollo Lucilfer (Yorknew Leader Ver.) Figure',
    description = 'Collector scale figure of Chrollo Lucilfer sculpted with crisp coat drapery, forehead cross tattoo, and skill hunter book.',
    price = 129.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-036';

-- Hunter x Hunter: Killua Zoldyck Yo-Yo (ACC-022, ACC-037)
UPDATE products
SET product_name = 'Hunter x Hunter - Killua Zoldyck (Godspeed Yo-Yo Ver.) Figure',
    description = 'Dynamic Banpresto action figure of Killua Zoldyck spinning his weighted alloy yo-yo mid-dash.',
    price = 64.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-022';

UPDATE products
SET product_name = 'Hunter x Hunter - Killua Zoldyck (Hunter Exam Edition) Figure',
    description = 'Official Killua Zoldyck action pose figure featuring crisp sculpted silver hair and weighted yo-yo weapon.',
    price = 59.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-037';

-- Hunter x Hunter: Hisoka & Chrollo Look Up Chibi 2-Pack (ACC-023, ACC-038)
UPDATE products
SET product_name = 'Hunter x Hunter - Hisoka & Chrollo Look Up (Bonus Cushion Set)',
    description = 'Official MegaHouse Look Up chibi 2-pack featuring Hisoka Morow and Chrollo Lucilfer with articulated upward-gazing necks.',
    price = 89.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-023';

UPDATE products
SET product_name = 'Hunter x Hunter - Hisoka & Chrollo MegaHouse Chibi Duo',
    description = 'Sitting chibi collector duo of Phantom Troupe rivals Hisoka and Chrollo from the MegaHouse Look Up figure line.',
    price = 84.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-038';

-- Hunter x Hunter: Adult Gon Freecss (ACC-024, ACC-039)
UPDATE products
SET product_name = 'Hunter x Hunter - Adult Gon Freecss (Jajanken Aura DX) Statue',
    description = 'Deluxe Chimera Ant arc resin statue of Adult Gon Freecss charging Jajanken amidst a swirling golden Nen vortex.',
    price = 269.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-024';

UPDATE products
SET product_name = 'Hunter x Hunter - Adult Gon Freecss (Awakened 1/6 Scale) Statue',
    description = 'Towering 1/6 scale collector statue capturing Adult Gon Freecss''s iconic full-power Nen transformation.',
    price = 249.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-039';

-- Hunter x Hunter: Gon Freecss Nendoroid (ACC-025, ACC-040)
UPDATE products
SET product_name = 'Hunter x Hunter - Gon Freecss Nendoroid (Re-Run Edition)',
    description = 'Good Smile Company Nendoroid re-run of Gon Freecss with cheerful faceplates, Jajanken effect parts, and articulated stand.',
    price = 62.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-025';

UPDATE products
SET product_name = 'Hunter x Hunter - Gon Freecss (Jajanken Set) Chibi Figure',
    description = 'Articulated chibi Nendoroid figure of Gon Freecss in his signature green Hunter jacket with poseable arms and legs.',
    price = 64.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-040';

-- Hunter x Hunter: Killua Zoldyck Nendoroid (ACC-026, ACC-041)
UPDATE products
SET product_name = 'Hunter x Hunter - Killua Zoldyck Nendoroid (Re-Run Edition)',
    description = 'Good Smile Company Nendoroid re-run of Killua Zoldyck complete with yo-yo accessory and swappable expressions.',
    price = 62.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-026';

UPDATE products
SET product_name = 'Hunter x Hunter - Killua Zoldyck (Yo-Yo & Faceplate) Chibi Figure',
    description = 'Articulated chibi Nendoroid figure of Killua Zoldyck featuring interchangeable smirking and combat faceplates.',
    price = 64.99,
    series_id = (SELECT id FROM series WHERE name = 'Hunter x Hunter' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Chibi & Nendoroids' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-041';

-- Attack on Titan: Eren, Mikasa & Armin Diorama (ACC-027, ACC-042)
UPDATE products
SET product_name = 'Attack on Titan - Eren, Mikasa & Armin (Shiganshina DX) Diorama',
    description = 'Deluxe three-character battle diorama of Eren Yeager, Mikasa Ackerman, and Armin Arlert soaring in Survey Corps ODM gear.',
    price = 289.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-027';

UPDATE products
SET product_name = 'Attack on Titan - Survey Corps Trio (ODM Gear 1/6) Statue',
    description = '1/6 scale collector diorama celebrating Eren, Mikasa, and Armin leaping above Shiganshina tile rooftops with dual blades drawn.',
    price = 279.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-042';

-- Attack on Titan: Eren Attack Titan Diorama (ACC-028, ACC-043)
UPDATE products
SET product_name = 'Attack on Titan - Attack Titan (Wall Maria Breach DX) Diorama',
    description = 'Deluxe centerpiece resin diorama of Eren''s Attack Titan crashing through Shiganshina stonework amid swirling dust clouds.',
    price = 379.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-028';

UPDATE products
SET product_name = 'Attack on Titan - Eren Yeager Attack Titan (Collector Ver.)',
    description = 'Museum-grade Attack Titan collector statue featuring hyper-detailed muscular sculpt and shattered rooftop debris base.',
    price = 359.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-043';

-- Attack on Titan: Levi vs Beast Titan (ACC-029, ACC-044)
UPDATE products
SET product_name = 'Attack on Titan - Levi Ackerman (Final Season DX) Scale Statue',
    description = 'Deluxe Final Season collector figure capturing Captain Levi Ackerman diving with dual blades above the Beast Titan base.',
    price = 194.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-029';

UPDATE products
SET product_name = 'Attack on Titan - Captain Levi vs. Beast Titan (Collector Ver.)',
    description = 'Collector scale figure of Captain Levi Ackerman suspended mid-slash with billowing Survey Corps cloak and ODM cables.',
    price = 189.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-044';

-- Attack on Titan: Erwin Smith & Levi Ackerman Forest Diorama (ACC-030, ACC-045)
UPDATE products
SET product_name = 'Attack on Titan - Erwin & Levi (Giant Forest DX Ver.) Statue',
    description = 'Deluxe large-scale diorama of Commander Erwin Smith and Captain Levi Ackerman surveying the Giant Forest from towering tree branches.',
    price = 329.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-030';

UPDATE products
SET product_name = 'Attack on Titan - Commander Erwin & Levi (Survey Corps) Diorama',
    description = 'Collector Survey Corps diorama showcasing Erwin Smith and Levi Ackerman in green cloaks perched atop ancient forest roots.',
    price = 309.99,
    series_id = (SELECT id FROM series WHERE name = 'Attack on Titan' LIMIT 1),
    category_id = (SELECT id FROM categories WHERE name = 'Scale Figures' LIMIT 1),
    updated_at = CURRENT_TIMESTAMP
WHERE sku = 'ACC-045';

-- Sync EVERY product_images.alt_text (image caption) to match its product's exact title
UPDATE product_images
SET alt_text = (SELECT p.product_name FROM products p WHERE p.id = product_images.product_id),
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku LIKE 'ACC-%');

-- Sync EVERY product_variant.price and product_variant.name to match its updated product
UPDATE product_variant
SET price = (SELECT p.price FROM products p WHERE p.id = product_variant.product_id),
    name = 'Collector Edition',
    updated_at = CURRENT_TIMESTAMP
WHERE product_id IN (SELECT id FROM products WHERE sku LIKE 'ACC-%');
