-- Flyway V8: Remove anime figure photos from brands.logo_url so brands only display clean studio logos/wordmarks
-- (preserves any real uploaded brand logos like Bandai Spirit's Cloudinary/external logo URL).

UPDATE brands
SET logo_url = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 320 120"><rect width="320" height="120" fill="%23FFFFFF"/><text x="160" y="68" text-anchor="middle" font-family="Arial,sans-serif" font-weight="900" font-size="24" letter-spacing="3" fill="%23141519">STUDIO</text></svg>',
    updated_at = CURRENT_TIMESTAMP
WHERE logo_url LIKE '/images/products/%'
   OR logo_url LIKE '/images/brands/%'
   OR logo_url = '/images/hero-banner.jpg';
