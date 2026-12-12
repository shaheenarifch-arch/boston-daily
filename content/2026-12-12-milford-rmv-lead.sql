-- Editor's request (2026-12-12, "make this viral"): lead with the Milford RMV column.
-- 1) Flag it as a lead candidate with top priority, so it heads tomorrow's morning email and the Opinion/1st Amendment listings.
UPDATE stories SET is_lead_candidate = 1, priority = 100 WHERE slug = 'milford-rmv-two-road-tests-two-rejections-no-one-to-help';
-- 2) Make it the lead of today's (Dec 12) front-page edition, if that edition exists; the previous lead moves to the top row.
UPDATE edition_items SET slot = 'top', position = 99 WHERE slot = 'lead' AND edition_id = (SELECT id FROM editions WHERE edition_date = '2026-12-12');
INSERT INTO edition_items (edition_id, story_id, slot, position) SELECT e.id, s.id, 'lead', 0 FROM editions e, stories s WHERE e.edition_date = '2026-12-12' AND s.slug = 'milford-rmv-two-road-tests-two-rejections-no-one-to-help' ON CONFLICT(edition_id, story_id) DO UPDATE SET slot = 'lead', position = 0;
