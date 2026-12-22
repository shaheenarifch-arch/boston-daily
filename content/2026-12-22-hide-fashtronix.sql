-- Editor request (Dec. 21, 2026): take Fashtronix Hub off Recommended Businesses. buybeststores.uk stays as the site promoted instead.
-- Hides the listing; the row is kept. Runs once.
UPDATE businesses SET status = 'hidden', featured = 0, updated_at = '2026-12-22T01:40:00.000Z' WHERE id = 'biz-fashtronix';
