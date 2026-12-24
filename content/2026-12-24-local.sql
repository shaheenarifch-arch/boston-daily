-- Local sub-section drafts for 2026-12-24 (Thursday): Boston Events. Thursday rotation also calls for Neighborhoods, which is skipped (see below).
-- Replaces the Dec. 23-29 events list (bd-20261223-boston-events-dec-23-29).
-- NEIGHBORHOODS SKIPPED: the only Boston neighborhood civic item found from Dec. 17-24 was a Dec. 17 Public Improvement Commission vote on six sidewalk planters at 125 Lincoln St. (Leather District), too thin for a story; boston.gov neighborhood pages had nothing new in the window.
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- LIVE-SITE CHECK: bostondaily.us could not be opened from this run. The repeat check used every file in content/.
-- PHOTOS: commons.wikimedia.org could not be opened from this run, so no photo was viewed; the editor must confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261224-boston-events-dec-24-30', 'whats-on-in-boston-december-24-to-30-2026-holiday-lights-muppet-christmas-carol-bcyf-winter-break-fenway-bowl', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'Whats on in Boston, Thursday, Dec. 24 to Wednesday, Dec. 30: Free Holiday Lights, The Muppet Christmas Carol With the Pops and Free-Time Fun at BCYF Centers', 'New this week: winter-break programs at Boston community centers, the Pops Muppet Christmas Carol on Dec. 27 and 28, and the last days of the Snowport and SoWa holiday markets.', '**Weather first:** a Flood Watch and Wind Advisory cover Boston for the storm on Thursday, Dec. 24, with the heaviest rain and wind expected from the afternoon to about midnight. Outdoor events that day may close or change, and many venues are closed on Friday, Dec. 25. Times and prices change, so check with each organizer before you go.

New in this week''s list: Boston Centers for Youth & Families (BCYF) winter-break programs and the Boston Pops'' Muppet show. For Festivus, Midwinter Revels, Disney On Ice and Tower Hill''s Night Lights, see the Dec. 23 list.

## Free

- **31 Nights of Light,** Prudential Center, Back Bay, nightly through Thursday, Dec. 31. Free.
- **Downtown''s Holiday Kingdom,** Downtown Crossing, daily through Saturday, Jan. 2. Free.
- **Holiday Market at Snowport,** Seaport, final day Sunday, Dec. 27. Free to enter; outdoors.
- **Somerville Illuminations,** homes decorated across Somerville, through Friday, Jan. 1. Free.

## Neighborhood and vacation week (BCYF)

The city lists these winter-break programs; prices are not posted, so call the center:

- **Ms. Sabrina''s Christmas Party,** BCYF Menino, Monday, Dec. 28, noon to 6 p.m. All ages.
- **Holiday Sip & Paint,** BCYF Hyde Park, Tuesday, Dec. 29, 1 to 3 p.m. Youth.
- **Youth Gym Jamboree (broom ball),** BCYF Condon, South Boston, Tuesday, Dec. 29, noon to 2 p.m. Ages 8 to 11.
- **Betty Flaherty Christmas Basketball Classic,** BCYF Condon, Wednesday, Dec. 30, noon to 3 p.m. Boys 14U and girls 15U.

## Holiday and seasonal (tickets)

- **SoWa Winter Festival,** South End, daily through Sunday, Dec. 27. Listed at $10.
- **The Muppet Christmas Carol in Concert,** Boston Pops, Symphony Hall, Back Bay, Sunday, Dec. 27, and Monday, Dec. 28. Tickets listed from $89.
- **The Nutcracker,** Boston Ballet, Theater District, through Thursday, Dec. 31. Tickets listed from $90.

## Sports

- **Wasabi Fenway Bowl,** Fenway Park, Saturday, Dec. 26, a college football bowl game between teams from the ACC and the American conference. Check the bowl''s site for kickoff and tickets.

Listings come from boston.gov, The Boston Calendar and Meet Boston. Prices are the lowest listed and can change.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Boston_Night.jpg?width=1280', 'Boston at night (file photo). Photo: Wikimedia Commons (File:Boston_Night.jpg). Editor: confirm author and licence on the file page.', 'licensed', 'newsroom', 'content/2026-12-24-local.sql', 7, 0, 'newsroom-assistant', '2026-12-24T11:00:00.000Z', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261224-boston-events-dec-24-30-src1', 'bd-20261224-boston-events-dec-24-30', 'Make the Most of Winter in Boston', 'https://www.boston.gov/winter-fun', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-24T11:00:00.000Z', 'Opened and read on 2026-12-24 (page updated Dec. 14, 2026; canonical https://www.boston.gov/news/make-most-winter-boston). Source of the BCYF programs with dates, times and ages, and the Snowport dates.', 'newsroom-assistant', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261224-boston-events-dec-24-30-src2', 'bd-20261224-boston-events-dec-24-30', '105 Magical Things to Do in Boston: December 2026', 'https://www.thebostoncalendar.com/events/105-magical-things-to-do-in-boston-december-2026', 'The Boston Calendar', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-24T11:00:00.000Z', 'Opened and read on 2026-12-24 (stored copy Dec. 23). Source of 31 Nights of Light, Holiday Kingdom, Snowport, Somerville Illuminations, SoWa Winter Festival, the Pops Muppet show and Nutcracker with prices. Items seen only in the fetch summary were left out.', 'newsroom-assistant', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261224-boston-events-dec-24-30-src3', 'bd-20261224-boston-events-dec-24-30', 'Family Fun in Boston This Holiday Season', 'https://www.meetboston.com/blog/post/family-fun-in-boston-this-holiday-season', 'Meet Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-24T11:00:00.000Z', 'Opened and read on 2026-12-24 (published Oct. 31, modified Nov. 10, 2026). Confirms the Fenway Bowl on Dec. 26, the Muppet Christmas Carol dates (Dec. 27 and 28) and the Nutcracker run.', 'newsroom-assistant', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261224-boston-events-dec-24-30-ev1', 'bd-20261224-boston-events-dec-24-30', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Replaces the Dec. 23-29 events list (bd-20261223-boston-events-dec-23-29): reject it in /admin if it is not live. Leads with what is new and does not repeat the Dec. 23 list. Celtics and Bruins home games were left out because no source opened in this run listed them. Two listing pages turned out to be from 2024 and 2025 and were not used. LIVE-SITE CHECK: bostondaily.us could not be opened from this run, so the repeat check used every file in content/. commons.wikimedia.org could not be opened from this run (every file page refused), so the photo was not viewed; the Special:FilePath address is built from a file name found in Commons search results. Editor: confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.', '2026-12-24T11:00:00.000Z');
