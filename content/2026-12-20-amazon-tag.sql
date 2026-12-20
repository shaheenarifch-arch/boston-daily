-- Amazon Associates: Boston Daily's own tracking ID bostondailyus-20 replaces the shared get786-20
-- on stored product links (e.g. the Nov 6 travel-desk Amazon gear), so Associates reports show
-- Boston Daily's clicks and orders separately. Help: https://affiliate-program.amazon.com/home/account/tag/manage
UPDATE products SET deep_link = REPLACE(deep_link, 'tag=get786-20', 'tag=bostondailyus-20'), updated_at = '2026-12-20T18:40:00.000Z' WHERE deep_link LIKE '%tag=get786-20%';
