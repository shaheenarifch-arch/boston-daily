-- Dead product photos (404), found with an Ahrefs check and a scan of every Special Picks merchant on Dec. 26, 2026. Loaded once.
-- Rows are retired, not deleted, so click history stays. The Sunjoy and Brookwood products are gone from the merchant's shop too.
UPDATE products SET status = 'inactive', updated_at = '2026-12-27T04:00:00.000Z' WHERE id IN (
  'p-91941-069b1261d2',
  'p-91941-fd41d634c2',
  'p-91941-7a20a6eda1',
  'p-47153-8dd7f527ae',
  'p-47153-7d687ba485',
  'p-47153-56f7f445c5',
  'p-124250-204c80f5eb'
);
-- Still on sale at the merchant: swap in its current photo.
UPDATE products SET image_url = 'https://cdn.shopify.com/s/files/1/0527/0123/3328/files/REVO-Smart-Cup-Gliding-Tube_5f00a6ca-54bb-4f9a-94d3-1256dbe7de5e.jpg?width=800' WHERE id = 'p-127003-94e3808971';
