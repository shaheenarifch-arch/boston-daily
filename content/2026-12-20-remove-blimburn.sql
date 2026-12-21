-- Editor's request (Dec 20, 2026): take the Blimburn Seeds cannabis listings off Special Picks (/shop).
-- Rows are retired, not deleted, so click history stays; their /go/p links stop redirecting.
UPDATE products SET status = 'inactive', updated_at = '2026-12-21T02:00:00.000Z' WHERE merchant_id IN (SELECT id FROM merchants WHERE network = 'awin' AND network_merchant_id = '113386');
UPDATE merchants SET status = 'removed', updated_at = '2026-12-21T02:00:00.000Z' WHERE network = 'awin' AND network_merchant_id = '113386';
