-- Editor's request (Dec 23, 2026): take down products from Awin programmes that have closed.
-- EverLeakProof 121298, Triple Bristle 121760, PcNova 125822, Future Skills Academy 77122, United Defense Tactical 128023.
-- Rows are retired, not deleted, so click history stays; their /go/p links stop redirecting. Runs once.
UPDATE products SET status = 'inactive', updated_at = '2026-12-23T21:30:00.000Z' WHERE merchant_id IN (SELECT id FROM merchants WHERE network = 'awin' AND network_merchant_id IN ('121298', '121760', '125822', '77122', '128023'));
UPDATE merchants SET status = 'removed', updated_at = '2026-12-23T21:30:00.000Z' WHERE network = 'awin' AND network_merchant_id IN ('121298', '121760', '125822', '77122', '128023');
