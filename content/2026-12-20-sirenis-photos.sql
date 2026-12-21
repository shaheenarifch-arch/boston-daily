-- The hotel site's resized copies (/content/thumbs/1024_-10/) now come back as blank images; use its original photos.
UPDATE products SET image_url = REPLACE(image_url, '/content/thumbs/1024_-10/content/', '/content/'), updated_at = '2026-12-21T02:00:00.000Z' WHERE merchant_id = 'awin-109948' AND image_url LIKE '%/content/thumbs/1024_-10/content/%';
