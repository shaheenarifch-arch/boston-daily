-- Switch Boston Daily's Amazon links from the shared Associates tag (get786-20) to the
-- site's own tag (bostondailyus-20) so Associates reports show Boston Daily separately.
-- The merchant's network_merchant_id stays get786-20 because product ingest uses it as a key.
UPDATE products SET deep_link = REPLACE(deep_link, 'tag=get786-20', 'tag=bostondailyus-20') WHERE deep_link LIKE '%tag=get786-20%';
UPDATE merchants SET publisher_account_id = 'bostondailyus-20' WHERE network = 'amazon' AND publisher_account_id = 'get786-20';
