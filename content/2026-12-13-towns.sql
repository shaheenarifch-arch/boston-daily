-- District town drafts for 2026-12-13 (Sunday): first run of the town sections added in migrations/0018_district_towns.sql (PR #142).
-- Town guides come first. Sherborn gets its evergreen guide. Hopkinton, Holliston and Millis are skipped on this run:
--   Hopkinton: the official town site (hopkintonma.gov) could not be opened from the newsroom sandbox, and no photo with a confirmed licence was found.
--   Holliston: key official pages (department hours, trash and recycling, departments) could not be opened, and no usable real photo was found.
--   Millis: most facts were confirmed, but no Millis photo with a known file name and licence was found, so the guide is held (no photo reuse).
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Numbers, hours and phone numbers only as the official pages show them. No product images or ads are added by this package.
-- No election, candidate, party or crime content; no mention of the editor.
-- Photo: File:Sherborn_1858_Town_House_-_Sherborn,_MA_-_DSC03029.JPG, licence read on a mirror copy of its file page as CC0 (Creative Commons Zero, Public Domain Dedication). Checked against every file in content/, seed/, src/ and public/; not used before. Commons and upload.wikimedia.org could not be opened from the newsroom sandbox on this run, so the URL is an original-file URL built from the file name (MD5 path) and the author is not yet recorded. The editor must confirm the image loads and check the author and licence on the Commons file page before approval.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-town-guide-sherborn', 'town-guide-sherborn', 'newsroom', 'feature', 'sherborn', 'EDITORIAL_REVIEW', 0, 'Living in Sherborn: town hall, schools, trash, library and how to reach officials', 'Where to find Town Hall, when the Select Board meets, how the Recycling Center works, library hours and the numbers for police, fire, the Town Clerk and recreation.', 'Sherborn is a small town southwest of Boston run by an open town meeting, a five-member Select Board and a town administrator. This guide gathers the basics a resident needs, taken from the Town of Sherborn website, the Sherborn Library and the Massachusetts Municipal Association. Hours, fees and schedules change, so check the linked town pages before you go.

## Town Hall

Town Hall is at 19 Washington Street, Sherborn, MA 01770. The main number is 508-651-7850. The Select Board and town administrator''s office is open Monday through Thursday, 8 a.m. to 5 p.m., and Friday, 8 a.m. to noon, the town website says. Other departments keep their own hours. The town keeps a staff directory at sherbornma.org/directory and a list of departments at sherbornma.org/101/Departments.

## Select Board and town government

The Select Board has five members elected to staggered three-year terms, and it hires a town administrator to run day-to-day operations. The board generally meets on the second and fourth Thursdays of the month at 7 p.m., according to its town page. The posted calendar for July through December 2026 lists hybrid meetings, in person in the second-floor meeting room at Town Hall and on Zoom.

Agendas are posted before meetings and minutes after the board approves them, both in the town''s online Agenda Center at sherbornma.org/AgendaCenter. The Select Board office can be reached at 508-651-7850, extension 1.

## Town meeting

Sherborn decides its budget and bylaws at open town meeting, where any registered voter can speak and vote. The Massachusetts Municipal Association lists the annual town meeting as falling in the last half of April or the first week of May. The town has also posted a Special Town Meeting for Thursday, Dec. 17, 2026; the warrant and any updates are on the town home page.

## Schools

Sherborn children attend schools run with neighboring Dover. The town''s departments page links to the Dover-Sherborn school district at doversherborn.org, along with pages for the Sherborn School Committee and the Dover-Sherborn Regional School Committee. Meeting dates and agendas for both committees are posted on the district site; check there for the current schedule.

## Trash, recycling and the transfer station

The town runs the Hap Ruane Recycling Center and Transfer Station. It is open Wednesday through Sunday, 9 a.m. to 3:15 p.m., with no entry after 3:15 p.m. and the gate locked at 3:30 p.m. It is closed Mondays, Tuesdays and holidays, the town says. The center also takes food waste.

Some items carry a fee. Under the town''s fee list dated Jan. 1, 2024, a mattress costs $30, a full-size refrigerator $50, a car tire $5 and a television $10, or $20 for larger sets. Staff issue a fee slip at drop-off, and residents pay the Collector''s office by mail, online or in person.

## Library

The Sherborn Library is at 4 Sanger Street; the phone is 508-653-0770. From September through June it is open Monday noon to 6 p.m.; Tuesday 10 a.m. to 6 p.m.; Wednesday and Thursday 10 a.m. to 8 p.m.; and Friday and Saturday 10 a.m. to 5 p.m. It is closed Sundays. Summer hours in July and August are shorter on Fridays and Saturdays.

## Recreation

The Recreation Commission works out of Town Hall. Coordinator Maura Bennett can be reached at 774-721-2196 or recreation@sherbornma.org, and programs are listed at sherbornma.myrec.com. The town''s lighted tennis and pickleball courts are open to residents.

## Police, fire and outages

In an emergency, call 911. For anything else, the Police Department at 17 Washington Street lists 508-653-2424 and is staffed around the clock. Fire and Rescue at 22 North Main Street lists 508-653-3270. The town tells residents to report power outages to Eversource at 800-592-2000.

## Town Clerk and other offices

Town Clerk John Doyle works out of Town Hall. The office number is 508-651-7853, and it is open Monday through Thursday, 8 a.m. to 5 p.m., and Friday, 8 a.m. to noon, closed on Fridays in July and August. The Assessor''s office is at 508-651-7857.

## Official links

- Town of Sherborn: sherbornma.org
- Agenda Center: sherbornma.org/AgendaCenter
- Recycling Center and Transfer Station: sherbornma.org/559
- Sherborn Library: sherbornlibrary.org
- Dover-Sherborn schools: doversherborn.org', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/d/dc/Sherborn_1858_Town_House_-_Sherborn,_MA_-_DSC03029.JPG', 'The 1858 Town House on Sanger Street in Sherborn center (file photo). Via Wikimedia Commons (File:Sherborn_1858_Town_House_-_Sherborn,_MA_-_DSC03029.JPG), CC0 public domain dedication. Author to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'public_domain', 'newsroom', 'content/2026-12-13-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-13T12:00:00.000Z', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-town-guide-sherborn-src1', 'bd-20261213-town-guide-sherborn', 'Sherborn, MA - Official Website', 'https://sherbornma.org', 'Town of Sherborn', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T12:00:00.000Z', 'Opened and read on 2026-12-13 (stored copy dated Dec. 10). Town Hall address, main phone, Select Board office hours, Special Town Meeting on Dec. 17, 2026.', 'newsroom-assistant', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-town-guide-sherborn-src2', 'bd-20261213-town-guide-sherborn', 'Select Board', 'https://sherbornma.org/572/Select-Board', 'Town of Sherborn', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T12:00:00.000Z', 'Opened and read on 2026-12-13. Five members, staggered three-year terms; meets second and fourth Thursdays at 7 p.m.; agendas and minutes in the Agenda Center; extension 1. The July-December 2026 meeting calendar (sherbornma.org/DocumentCenter/View/3665) lists hybrid Thursday meetings.', 'newsroom-assistant', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-town-guide-sherborn-src3', 'bd-20261213-town-guide-sherborn', 'Recycling Center and Transfer Station', 'https://sherbornma.org/559/Recycling-Center-and-Transfer-Station---', 'Town of Sherborn', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T12:00:00.000Z', 'Opened and read on 2026-12-13 (stored copy dated Dec. 7). Hours, closed days, food waste drop-off. Fees from the Transfer Station Fees page (sherbornma.org/491/Transfer-Station-Fees), as of 1/1/24. No street address or sticker details were shown, so none are given.', 'newsroom-assistant', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-town-guide-sherborn-src4', 'bd-20261213-town-guide-sherborn', 'Departments', 'https://sherbornma.org/101/Departments', 'Town of Sherborn', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T12:00:00.000Z', 'Opened and read on 2026-12-13. Links to the Dover-Sherborn district site and both school committee pages. The school committee pages could not be opened, so no meeting schedule is given. Police (sherbornma.org/238/Police-Department), Fire and Rescue (sherbornma.org/185/Fire-Rescue-Department), Recreation Commission (sherbornma.org/383/Recreation-Commission), Town Clerk (sherbornma.org/250/Town-Clerk) and FAQ (sherbornma.org/m/faq: Assessor and Eversource numbers) pages also opened and read.', 'newsroom-assistant', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-town-guide-sherborn-src5', 'bd-20261213-town-guide-sherborn', 'Hours & Directions', 'https://sherbornlibrary.org/about/hours-directions', 'Sherborn Library', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T12:00:00.000Z', 'Opened and read on 2026-12-13 (stored copy dated Dec. 12). Address, phone, September-June and summer hours.', 'newsroom-assistant', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-town-guide-sherborn-src6', 'bd-20261213-town-guide-sherborn', 'Sherborn community profile', 'https://www.mma.org/community/sherborn/', 'Massachusetts Municipal Association', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T12:00:00.000Z', 'Opened and read on 2026-12-13. Form of government (Select Board - open town meeting, town administrator, five-member board) and annual town meeting timing (last half of April or first week in May).', 'newsroom-assistant', '2026-12-13T12:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-town-guide-sherborn-ev1', 'bd-20261213-town-guide-sherborn', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from the town''s official pages; awaiting editor approval', '2026-12-13T12:00:00.000Z');
