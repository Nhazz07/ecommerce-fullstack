-- Flyway V4: Assign real high-resolution anime artwork images to all anime series and brands

-- Series key-art images
UPDATE series SET image_url = '/images/series/dark-fantasy.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('Attack on Titan', 'Berserk', 'Demon Slayer');
UPDATE series SET image_url = '/images/series/tokyo-urban.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('Tokyo Ghoul', 'Jujutsu Kaisen', 'Chainsaw Man');
UPDATE series SET image_url = '/images/hero-banner.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('Naruto', 'Naruto Shippuden', 'One Piece');
UPDATE series SET image_url = '/images/products/phone-tech.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('Neon Genesis Evangelion', 'Fullmetal Alchemist');

-- Brand studio showcase images
UPDATE brands SET logo_url = '/images/brands/studio-gallery.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('ANTEIKU Studio', 'Aniplex+');
UPDATE brands SET logo_url = '/images/hero-banner.jpg', updated_at = CURRENT_TIMESTAMP WHERE name IN ('Good Smile Company', 'Bandai Spirit');
UPDATE brands SET logo_url = '/images/products/watches.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'SuperGroupies';
UPDATE brands SET logo_url = '/images/products/keychains.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Bandai Namco';
UPDATE brands SET logo_url = '/images/products/enamel-pins.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Movic Japan';
UPDATE brands SET logo_url = '/images/products/headwear.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Cospa Tokyo';
UPDATE brands SET logo_url = '/images/products/desk-mats.jpg', updated_at = CURRENT_TIMESTAMP WHERE name = 'Kotobukiya';
