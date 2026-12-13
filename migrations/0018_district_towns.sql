-- District towns (Dec 13, 2026): Hopkinton, Holliston, Sherborn and Millis get top-menu tabs right after Local,
-- as Local sub-sections (so their stories also show under All Local news).
-- To make room, four tabs leave the top menu. Their pages, stories and links keep working:
--   UK            -> off the menu.
--   AI            -> folds into Technology (sub-section; AI stories show on the Technology page).
--   Entertainment -> folds into US Sports, renamed "Sports & Entertainment".
--   Lifestyle     -> moves to the second menu row.
INSERT OR IGNORE INTO sections (slug, name, kind, parent_slug, sort_order, in_nav, commerce_allowed, always_human, description) VALUES
('hopkinton', 'Hopkinton', 'news', 'local', 6, 1, 1, 0, 'Hopkinton, Massachusetts: town government, schools, roads, the library, parks and community events'),
('holliston', 'Holliston', 'news', 'local', 7, 1, 1, 0, 'Holliston, Massachusetts: town government, schools, roads, the library, parks and community events'),
('sherborn', 'Sherborn', 'news', 'local', 8, 1, 1, 0, 'Sherborn, Massachusetts: town government, schools, roads, the library, parks and community events'),
('millis', 'Millis', 'news', 'local', 9, 1, 1, 0, 'Millis, Massachusetts: town government, schools, roads, the library, parks and community events');

-- Boston sub-sections keep their order after the towns.
UPDATE sections SET sort_order = 11 WHERE slug = 'boston-events';
UPDATE sections SET sort_order = 12 WHERE slug = 'ma-laws';
UPDATE sections SET sort_order = 13 WHERE slug = 'boston-how-to';
UPDATE sections SET sort_order = 14 WHERE slug = 'neighborhoods';

UPDATE sections SET in_nav = 0 WHERE slug = 'uk';
UPDATE sections SET in_nav = 0, parent_slug = 'technology' WHERE slug = 'ai';
UPDATE sections SET in_nav = 0, parent_slug = 'us-sports' WHERE slug = 'entertainment';
UPDATE sections SET name = 'Sports & Entertainment', description = 'NFL, NBA, MLB, NHL, college sports, plus film, TV, music and culture' WHERE slug = 'us-sports';
UPDATE sections SET kind = 'niche', sort_order = 195 WHERE slug = 'lifestyle';
