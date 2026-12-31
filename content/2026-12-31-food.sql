-- Food & Culture story the editor asked for on 2026-12-31. Loads once into EDITORIAL_REVIEW; the editor publishes it.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261231-new-years-day-brunch', 'new-years-day-brunch-boston-2027-restaurants-open-january-1-hours', 'newsroom', 'feature', 'food-culture', 'EDITORIAL_REVIEW', 0, 'New Year''s Day Brunch in Boston: 12 Restaurants Open on Jan. 1, With Hours', 'From a $45 all-you-can-eat brunch in Fort Point to live jazz in Belmont, here is where to eat on the first day of 2027.', 'New Year''s Day is Friday, and many Boston-area kitchens are opening for it. These places have posted hours for Jan. 1, 2027. Call or book before you go, because holiday tables fill up and hours can change.

## Back Bay and Fenway

- **Sonsie,** 327 Newbury St.: 10 a.m. to 10 p.m., with brunch first. 617-351-2500
- **Buttermilk & Bourbon,** 160 Commonwealth Ave.: brunch from 10:30 a.m. to 3 p.m. The Watertown restaurant keeps the same hours.
- **Eastern Standard,** 775 Beacon St.: brunch from 11 a.m. to 3 p.m., then regular dinner. 617-530-1590
- **LPM Boston,** 1 Dalton St.: brunch from 11:30 a.m. to 2:30 p.m., and dinner from 5 p.m. 857-576-2700

## Downtown, Beacon Hill and the West End

- **Bostonia Public House,** 131 State St.: brunch from 10 a.m. to 3 p.m., then lunch and dinner to 11 p.m. 617-948-9800
- **Clink,** 215 Charles St.: brunch from 10 a.m. to 2 p.m. 617-224-4004
- **City Winery,** 80 Beverly St.: brunch from 10 a.m. to 3 p.m.

## South Boston and Fort Point

- **Petula''s,** 81 L St.: opens at 10 a.m., with brunch and live music until 3 p.m. 617-752-4531
- **Citrus & Salt,** 321 A St.: all-you-can-eat brunch from 10:30 a.m. to 3 p.m., $45 a person. 617-424-6711

## Outside the city

- **Town Meeting Bistro,** 2027 Massachusetts Ave., Lexington: Champagne brunch from 11 a.m. to 3 p.m., $80 for adults and $45 for ages 4 to 12. 781-301-6655
- **The Wellington,** 75 Leonard St., Belmont: brunch with live jazz from 11:30 a.m. to 3 p.m. 617-932-1750
- **The Rail Trail Flatbread Co.,** 33 Main St., Hudson: brunch from 11 a.m. to 3 p.m. 978-293-3552

## Getting there

The T runs a Sunday schedule on New Year''s Day, and ferries do not run. Our [holiday T guide](https://bostondaily.us/story/new-years-eve-2026-boston-free-mbta-after-8-pm-last-trains-new-years-day-schedule-rmv-hov-lane) has the details. For what to do after brunch, see [Boston Events](https://bostondaily.us/section/boston-events).

Know a place we missed? Write to [editor@bostondaily.us](mailto:editor@bostondaily.us).', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Eggs_Benedict_(Unsplash).jpg?width=1280', 'Eggs Benedict at brunch (file photo, October 2016). Photo: Constance Chen / Wikimedia Commons, CC0', 'licensed', 'newsroom', 'content/2026-12-31-food.sql', 8, 0, 'newsroom-assistant', '2026-12-31T16:00:00.000Z', '2026-12-31T16:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-new-years-day-brunch-src1', 'bd-20261231-new-years-day-brunch', 'New Year''s Day in Boston 2027', 'https://www.bostonchefs.com/holiday/new-years-day-boston-restaurants/', 'BostonChefs.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:00:00.000Z', 'Hours, prices, addresses and phones for ten of the restaurants.', 'newsroom-assistant', '2026-12-31T16:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-new-years-day-brunch-src2', 'bd-20261231-new-years-day-brunch', 'Boston New Year''s Eve & New Year''s Day Dining Guide 2027', 'https://rock929rocks.com/2026/12/27/boston-new-years-eve-new-years-day-dining-guide-2027/', 'ROCK 92.9', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:00:00.000Z', 'Buttermilk & Bourbon hours; LPM dinner from 5 p.m.', 'newsroom-assistant', '2026-12-31T16:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-new-years-day-brunch-src3', 'bd-20261231-new-years-day-brunch', 'New Year''s Day brunch at City Winery', 'https://secretboston.co/event/new-years-day-brunch-at-city-winery/', 'Secret Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:00:00.000Z', 'City Winery hours and address.', 'newsroom-assistant', '2026-12-31T16:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-new-years-day-brunch-src4', 'bd-20261231-new-years-day-brunch', 'Where to Ring in 2027 in the Neighborhood', 'https://www.newsbreak.com/caught-in-southie-560615/5092460003694-where-to-ring-in-2027-in-the-neighborhood', 'Caught in Southie, via NewsBreak', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:00:00.000Z', 'Petula''s brunch and live music, 10 a.m. to 3 p.m.', 'newsroom-assistant', '2026-12-31T16:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-new-years-day-brunch-src5', 'bd-20261231-new-years-day-brunch', 'File:Eggs Benedict (Unsplash).jpg', 'https://commons.wikimedia.org/wiki/File:Eggs_Benedict_(Unsplash).jpg', 'Wikimedia Commons', 'web', 'PUBLIC_DOMAIN', 1, 0, '2026-12-31T16:00:00.000Z', 'Hero photo licence: CC0. Checked 2026-12-31.', 'newsroom-assistant', '2026-12-31T16:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261231-new-years-day-brunch-ev1', 'bd-20261231-new-years-day-brunch', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'TIME-SENSITIVE: publish today; archive after Jan. 1. The photo is a file photo, not from a listed restaurant.', '2026-12-31T16:00:00.000Z');
