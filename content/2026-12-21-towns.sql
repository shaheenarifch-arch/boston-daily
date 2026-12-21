-- District town drafts for 2026-12-21 (Monday): Hopkinton and Holliston. All four town guides already exist.
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- Sherborn skipped: no page could confirm the result of the Thursday, Dec. 17 Special Town Meeting, and the library e-waste notice links to a page with different dates.
-- Millis skipped: the only item on the town news page from Dec. 11-21 is the train station museum notice, already covered on Dec. 18.
-- No election, campaign, candidate or crime stories. No mention of the editor.
-- LIVE-SITE CHECK: the home page was read (stored copy, Updated 8:27 AM ET on Dec. 20); the five section pages could not be opened. The repeat check also used every file in content/.
-- PHOTOS: loc.gov, tile.loc.gov, commons.wikimedia.org and upload.wikimedia.org could not be opened from this run, so no photo was viewed. Library of Congress, CDC and NOAA photos are government or no-known-restrictions files; Wikimedia Commons photos (Holliston) need the editor to confirm author and licence on the file page. None appears in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-hopkinton-school-calendar', 'hopkinton-2027-28-school-calendar-starts-after-labor-day-september-7-charleswood-i-495-ramp', 'newsroom', 'news_story', 'hopkinton', 'EDITORIAL_REVIEW', 0, 'Hopkinton Schools Will Start After Labor Day in 2027, on Tuesday, Sept. 7', 'The School Committee adopted the 2027-28 calendar on Thursday, Dec. 17. The later start gives time to open the new Charleswood School.', 'Hopkinton students in Grades 1 to 12 will start the 2027-28 school year on Tuesday, Sept. 7, the day after Labor Day, under a calendar the School Committee adopted on Thursday, Dec. 17, the Hopkinton Independent reported.

## Key dates

- **Grades 1 to 12:** Tuesday, Sept. 7, 2027
- **Kindergarten:** Wednesday, Sept. 8
- **Preschool:** orientation on Thursday, Sept. 9, and first day on Friday, Sept. 10
- **Last day:** Friday, June 16, 2028, if there are no snow days

## Why the later start

The Charleswood School, first due in January 2028, is now expected to be ready for September 2027. The later start and other changes were worked out with the Hopkinton Teachers'' Association, the Independent reported.

## Other changes

- Good Friday, April 14, 2028, will be an early-release day. It returns to a full day off in 2028-29, though that is open for discussion.
- The calendar has 10 early-release days: four for the whole district and six for elementary schools.
- A staff training day that had been planned for Nov. 2 moves to before students arrive.

## Building requests

The schools'' proposed capital requests for fiscal 2028 total $545,000, the Independent reported. A separate $22.4 million request for a geothermal heating and cooling system at the high school was put off for a year.

The Capital Improvement Committee did not recommend two items: a $25,000 stormwater study at the Marathon School and $100,000 for interior painting at the middle school.

## Also in town

- **Highway ramp:** The I-495 north ramp to I-90 (Exit 58) was due to move about 1,000 feet north after overnight work on Wednesday, Dec. 16. The Independent reported that the shift will last until August 2027.
- **Historic sign:** Evan McDaniel, 16, an Eagle Scout candidate in Troop 1, designed and installed a sign about early settler John Howe at the Olde Towne Pound on Main Street. The Historical Commission paid for it.

Our earlier story covered [the proposed $74 million school budget](https://bostondaily.us/story/hopkinton-school-committee-proposes-74-million-fy2028-budget-charleswood-school-e-waste-december-2026).', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/habshaer/ma/ma1300/ma1366/photos/080336pv.jpg', 'The Hopkinton Supply Company Building on Main Street in Hopkinton (historic file photo). Photo: Historic American Buildings Survey, Library of Congress (MA-1366), no known restrictions on images made by the U.S. Government.', 'public_domain', 'newsroom', 'content/2026-12-21-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-hopkinton-school-calendar-src1', 'bd-20261221-hopkinton-school-calendar', 'School calendar with later start date adopted', 'https://hopkintonindependent.com/school-calendar-with-later-start-date-adopted/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Susan Gonsalves, published Dec. 19, 2026. Source of the calendar and capital requests. The vote count was not given.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-hopkinton-school-calendar-src2', 'bd-20261221-hopkinton-school-calendar', 'Traffic realignment, ramp closure planned for I-90/I-495 interchange Wednesday', 'https://hopkintonindependent.com/traffic-realignment-ramp-closure-planned-for-i-90-i-495-interchange-wednesday/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Published Dec. 15, 2026. Source of the ramp shift.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-hopkinton-school-calendar-src3', 'bd-20261221-hopkinton-school-calendar', 'Hopkinton Today for Wednesday, Dec. 16: Scouts install historical sign at Olde Towne Pound', 'https://hopkintonindependent.com/hopkinton-today-for-wednesday-dec-16-scouts-install-historical-sign-at-olde-towne-pound/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Published Dec. 16, 2026. Source of the sign item.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-hopkinton-school-calendar-ev1', 'bd-20261221-hopkinton-school-calendar', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Conflict-of-interest check: a town committee appointment reported in the same week was left out on purpose. The photo is a different view of a building shown in the Dec. 18 Hopkinton story (080335); this is photo 080336, not used before. HABS files carry the standard government-work rights line; the item page could not be opened from this run. Editor: confirm it loads.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-holliston-sewer-update', 'holliston-downtown-sewer-scope-not-set-bids-january-2027-gelineau-update-simbang-gabi', 'newsroom', 'news_story', 'holliston', 'EDITORIAL_REVIEW', 0, 'Holliston Sewer Commission Says the Downtown Line''s Scope and Fees Are Not Set, With Bids Due to Go Out in January', 'A Friday, Dec. 18 update adds limits to the under-$1 million estimate for the main line.', 'The reach and cost of Holliston''s downtown sewer line are still undecided, and no connection fees have been set, according to an update The Holliston Ledger published on Friday, Dec. 18.

The clarification came from Stacia Gelineau, the Sewer Commission''s clerk, after an engineer told the commission on Dec. 10 that the main line could be laid for less than $1 million.

## What the update says

- The figure is a "conceptual estimate for the main line alone."
- The commission has not approved a construction scope. Whether the line will reach Washington Street, and at what cost, is still to be determined.
- The goal is to pay for connections with grants. A plan with no direct connection fee has been discussed, but costs, available money and any fee structure still have to be studied.

## The schedule

Plans and specifications are due by Friday, Jan. 15, 2027. Bidding would open in January and last about 30 days, earlier than the March date reported before. A contract could follow in late March or early April.

Bidding the work in phases has saved almost $200,000 so far compared with hiring one general contractor, facilities director James Keast told the commission, according to the update.

A $1,092,000 federal earmark for the project has not been released, the Ledger reported. The state turned down a grant request in October.

Our earlier story covered [the commission''s Dec. 10 votes and the town''s new tax rate](https://bostondaily.us/story/holliston-fy2027-tax-rate-14-42-abatement-deadline-february-1-2027-sewer-contract).

## Health budget vote on Tuesday, Dec. 22

The Board of Health is due to vote on its fiscal 2028 budget on Tuesday, Dec. 22. The draft is $188,191, up from $184,892. The board has also talked about allowing only nicotine pouches and vapes authorized by the Food and Drug Administration. That would need a public hearing, and no date is set.

## Nine nights of Christmas

Holliston''s Filipino community is holding its second annual Simbang Gabi, nine nights of services before Christmas, at the Missionary Shrine of Our Lady of Fatima, 101 Summer St. The celebration opened on Wednesday, Dec. 16, with music, lights and Filipino refreshments after Mass, Patch reported.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/3/3d/Fiskes_General_Store%2C_Holliston_MA.jpg', 'Fiske''s General Store in downtown Holliston (file photo). Photo: Wikimedia Commons (File:Fiskes_General_Store,_Holliston_MA.jpg); author and licence to be confirmed by the editor on the file page.', 'licensed', 'newsroom', 'content/2026-12-21-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-holliston-sewer-update-src1', 'bd-20261221-holliston-sewer-update', 'Downtown sewer''s main line could be laid for under $1 million, engineer tells Sewer Commission', 'https://www.hollistonledger.com/p/downtown-sewers-main-line-could-be', 'The Holliston Ledger', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Ben Grimsley, published Dec. 12, 2026, updated Friday, Dec. 18, 2026. Source of the clarification, schedule, earmark and savings.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-holliston-sewer-update-src2', 'bd-20261221-holliston-sewer-update', 'Board of Health backs off a proposed nicotine pouch ban and moves toward allowing only FDA-authorized products', 'https://www.hollistonledger.com/p/board-of-health-backs-off-a-proposed', 'The Holliston Ledger', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Ben Grimsley, published Dec. 10, 2026. Source of the budget figures and the Dec. 22 vote.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-holliston-sewer-update-src3', 'bd-20261221-holliston-sewer-update', 'Holliston''s Filipino Community Opens Nine Nights Of Christmas Celebration', 'https://patch.com/massachusetts/holliston-hopkinton/hollistons-filipino-community-opens-nine-nights-christmas', 'Patch', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Jesse Corwin, published Dec. 16, 2026. Source of the Simbang Gabi item.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-holliston-sewer-update-ev1', 'bd-20261221-holliston-sewer-update', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'New development on the Dec. 16 story: the Dec. 18 clarification changes the bid date (January, not March) and says scope and fees are undecided. Photo URL is a Wikimedia Commons original-file URL built from a file name found in web search (MD5 path). Commons could not be opened from this run, so the editor must confirm the image loads and check author and licence on the file page, or swap the photo, before approval. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
