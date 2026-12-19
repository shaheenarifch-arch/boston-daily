-- District town drafts for 2026-12-18 (Friday): Hopkinton, Holliston and Millis. All four town guides already exist.
-- Sherborn skipped: no page could confirm the result of the Thursday, Dec. 17 Special Town Meeting, and nothing else new was found from Dec. 11-18.
-- No election, campaign, candidate or crime stories. No mention of the editor.
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Weekdays and dates are written out. This package adds no product images or ads.
-- PHOTOS: Library of Congress files whose rights lines were read on loc.gov item pages opened on 2026-12-18. Wikimedia Commons was unreachable from this run. The images themselves were not viewed from the newsroom sandbox.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261218-hopkinton-granite-street-culvert-economic-director', 'hopkinton-conservation-commission-approves-granite-street-culvert-economic-development-director-search-december-2026', 'newsroom', 'news_story', 'hopkinton', 'EDITORIAL_REVIEW', 0, 'Hopkinton Approves a New Culvert Off Granite Street and Starts Hiring an Economic Development Director', 'The director will be paid from the town''s meals tax. Library trustees also want rules for a camera at the circulation desk.', 'Hopkinton''s Conservation Commission voted 5-0 on Tuesday, Dec. 15, to approve the Department of Public Works'' plan to replace a culvert off Granite Street, the Hopkinton Independent reported.

## The culvert

DPW Director Kerry Reed has proposed a four-sided box culvert built to current standards. The area affects Hayden Rowe Street and Deer Run, near the Granite Street Cemetery and the Echo Brook Trail.

- Work will likely begin in fall 2027. Reed raised concerns about overlap with construction of the new Charleswood School.
- Dan Holmes of the engineering firm Tighe & Bond said the project would use erosion controls, replicate the streambed and wetlands, and lay 3 feet of native material in the culvert.
- The approval requires flood contingency and dewatering plans. Wetlands consultant Joe Orzel pointed out missing or worn wetland boundary flags.

## A new town job, paid by the meals tax

The town has posted a job for an economic development director, the Independent reported on Thursday, Dec. 17. The director will develop and carry out Hopkinton''s economic development plan and work to attract and keep businesses.

Town Manager Elaine Lazarus said the salary and budget come entirely from meals tax revenue. That is the 0.75% local meals tax approved at a 2024 Special Town Meeting. The state did not approve the fund that holds the money until August 2026, the Independent reported.

The director will work closely with the Economic Development Advisory Board. That board and the Hopkinton Chamber of Commerce have asked to take part in interviews.

## Library camera

The Hopkinton Public Library''s Board of Trustees agreed it needs a full policy for a security camera near the circulation desk, the Independent reported on Friday, Dec. 18. Trustees raised questions about whether the camera is needed, how long footage is kept, who can see it and patron privacy.

Assistant Director Jak Miller said the camera was paid for by Annual Town Meeting in 2019, and that staff had earlier been told it was a motion sensor. Trustee Susan Porter said she found no record of it in years of minutes. Trustee Jess McCaffrey favored keeping it for staff safety. The board asked Miller to consult the town manager and town counsel.

## New in town

Lacy Burger held its grand opening on Wednesday, Dec. 16, the Independent reported. Troy Sproul is the owner.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/habshaer/ma/ma1300/ma1366/photos/080335pv.jpg', 'The Hopkinton Supply Company Building, 26-28 Main Street, Hopkinton, built in 1906 (file photo). Historic American Buildings Survey, Library of Congress (HABS MA-1366), no known restrictions on images made by the U.S. Government.', 'public_domain', 'newsroom', 'content/2026-12-18-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-18T11:00:00.000Z', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261218-hopkinton-granite-street-culvert-economic-director-src1', 'bd-20261218-hopkinton-granite-street-culvert-economic-director', 'Conservation Commission approves DPW culvert replacement project off Granite Street', 'https://hopkintonindependent.com/conservation-commission-approves-dpw-culvert-replacement-project-off-granite-street/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-18T11:00:00.000Z', 'Opened and read on 2026-12-18. Dated Dec. 17, 2026. Source of the 5-0 vote, project details and conditions.', 'newsroom-assistant', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261218-hopkinton-granite-street-culvert-economic-director-src2', 'bd-20261218-hopkinton-granite-street-culvert-economic-director', 'Hopkinton Today for Thursday, Dec. 17: Town begins search for economic development director', 'https://hopkintonindependent.com/hopkinton-today-for-thursday-dec-17-town-begins-search-for-economic-development-director/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-18T11:00:00.000Z', 'Opened and read on 2026-12-18. Source of the job posting, meals tax funding and the Lacy Burger opening.', 'newsroom-assistant', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261218-hopkinton-granite-street-culvert-economic-director-src3', 'bd-20261218-hopkinton-granite-street-culvert-economic-director', 'Hopkinton Today for Friday, Dec. 18: HPL security camera concerns', 'https://hopkintonindependent.com/hopkinton-today-for-friday-dec-18-hpl-security-camera-concerns-board-of-trustees/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-18T11:00:00.000Z', 'Opened and read on 2026-12-18. Source of the library trustees discussion.', 'newsroom-assistant', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261218-hopkinton-granite-street-culvert-economic-director-ev1', 'bd-20261218-hopkinton-granite-street-culvert-economic-director', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'New since the live Hopkinton stories (lawsuit, climate roadmap, e-waste, guide). Left out from the same Conservation Commission meeting: a possible wetlands violation at a private home (enforcement involving named residents) and a continued hearing on a house of worship on Wood Street (no decision). The library meeting date is given in the source only as "Wednesday," so the story uses the report date. No election, candidate or police items. Photo is a Library of Congress HABS file; the image itself was not viewed from the newsroom sandbox.', '2026-12-18T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261218-holliston-warrant-pinecrest-walking-school-bus', 'holliston-select-board-opens-warrant-may-10-2027-town-meeting-pinecrest-golf-plan-walking-school-bus', 'newsroom', 'news_story', 'holliston', 'EDITORIAL_REVIEW', 0, 'Holliston Opens the Warrant for Its Monday, May 10, 2027 Town Meeting', 'The Select Board also took an easement for a Cassandra Lane water main, heard plans for Pinecrest Golf Course and learned the town is in line for a walking school bus pilot.', 'Holliston''s Select Board voted on Monday, Dec. 14, to open the warrant, the list of articles, for Annual Town Meeting on Monday, May 10, 2027, The Holliston Ledger reported.

Member Ben Sparrell asked that the board set a closing date and post public notice at its next meeting. Fall Town Meeting is set for Monday, Oct. 18, 2027.

## Cassandra Lane water main

The board voted 3-0 to accept a utility easement, mostly for a water main, on the Cassandra Lane extension, which serves a three-lot subdivision. Planning Director Sarah Scott explained the request.

## Pinecrest Golf Course

Deborah Moore, who chairs the Golf Course Advisory Committee, said the town-owned course had about 22,000 rounds a year when Holliston bought it 40 years ago and now has more than 48,000. The committee plans to hire someone to write a new long-range plan, the Ledger reported.

## Walking school bus

Holliston has been picked for a Boston Region Metropolitan Planning Organization pilot of a "walking school bus," in which adults walk groups of children to school. The pilot will likely run in the 2027-28 school year.

## Budget talk moves to January

The board moved its look at the fiscal 2028 budget to its first meeting after the holidays.

## Holiday hours and a First Night walk

- Town Hall closes at noon on Thursday, Dec. 24, and is closed Friday, Dec. 25. It closes at noon on Thursday, Dec. 31, and is closed Friday, Jan. 1, 2027, the town manager''s update says.
- The Friends of Holliston Trails will hold a First Night Trail Walk on Thursday, Dec. 31, from 5 to 8 p.m. Details are at hollistontrails.org/events.

The same update reported the death of Bill Erickson, who served as the town''s wiring inspector for more than two decades.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/habshaer/ma/ma1200/ma1226/photos/080332pv.jpg', 'The Bogastow Brook Viaduct of the former Boston & Worcester Railroad at Woodland Avenue, Holliston, built about 1847 (file photo). Photo: Jet Lowe, Historic American Engineering Record, Library of Congress (MA-1226), no known restrictions on images made by the U.S. Government.', 'public_domain', 'newsroom', 'content/2026-12-18-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-18T11:00:00.000Z', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261218-holliston-warrant-pinecrest-walking-school-bus-src1', 'bd-20261218-holliston-warrant-pinecrest-walking-school-bus', 'Select Board opens the warrant for May Town Meeting', 'https://hollistonledger.com/p/select-board-opens-the-warrant-for', 'The Holliston Ledger', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-18T11:00:00.000Z', 'Opened and read on 2026-12-18. By Ben Grimsley, published Dec. 15, 2026. Source of the warrant vote, meeting dates, easement, golf, walking school bus and budget timing.', 'newsroom-assistant', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261218-holliston-warrant-pinecrest-walking-school-bus-src2', 'bd-20261218-holliston-warrant-pinecrest-walking-school-bus', 'Town Manager Update for December 16, 2026', 'https://hollistonreporter.com/town-manager-update-for-december-16-2026/', 'Holliston Reporter (town press release)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-18T11:00:00.000Z', 'Opened and read on 2026-12-18. Published Dec. 18, 2026. Source of Town Hall holiday hours, the First Night Trail Walk and the death of Bill Erickson.', 'newsroom-assistant', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261218-holliston-warrant-pinecrest-walking-school-bus-ev1', 'bd-20261218-holliston-warrant-pinecrest-walking-school-bus', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'New since the live Holliston stories (tax rate, sewer, Geoffrey Park lottery, speed limits, guide). Bill Erickson: the town update says he served "over 26 years" and the Ledger says 22, so the story says "more than two decades." Left out: the town election date and a police donation (town-page limits), extra Recycling Center days (Sunday hours already live), and thin Dec. 10 sewer and Kamitian Field items. Photo is a Library of Congress HAER file; the image itself was not viewed from the newsroom sandbox.', '2026-12-18T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261218-millis-train-station-museum-donations', 'millis-lansing-millis-train-station-museum-donations-1886-depot-history', 'newsroom', 'news_story', 'millis', 'EDITORIAL_REVIEW', 0, 'Millis Asks for Help Filling a Town History Museum in Its Restored 1886 Train Station', 'The food pantry already uses the first floor. Volunteers need shelving, lighting, framing supplies and help restoring clocks for the second.', 'The Town of Millis is collecting donations to finish a museum of local history on the second floor of the restored Lansing Millis train station, the town said in a notice posted on Tuesday, Dec. 15.

## The building

The station opened in 1886 on the Woonsocket Division of the New York & New England Railroad. At first it held the town hall, the public library and the depot, the town says.

- **1933:** the library and most town offices moved to the former high school, now the Veterans Memorial Building.
- **1967:** passenger trains stopped, because too few people rode them.
- **1999:** the last town offices left.
- **2018:** the last business tenant moved out, and the building fell into disrepair.

The town is named for Lansing Millis, a railroad businessman who bought a farm in East Medway in the late 1800s. When his neighbors split from Medway, they named the new town after him. His son Charles paid for the station building.

## What is there now

The renovation is complete, and the Millis Food Pantry uses the first floor. A committee formed in summer 2026 has moved hundreds of artifacts upstairs from the Oak Grove Farmhouse, home of the Millis Historical Society. They include a player piano, shoe-making equipment from Herman Shoe and five rows of seats from the old Grange hall.

## What is needed

The committee is asking for framing supplies, shelving and lighting, and for help restoring items such as clocks.

## How to give

Donations are tax-deductible, the town says.

- Make checks payable to "Town of Millis," with "Train Station Fund" on the memo line, and send them to Town Hall, 900 Main St., Millis, MA 02054.
- You can also give online through the Train Station Fund page linked from the town notice.
- Questions: Town Hall, 508-376-7040.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/52400/52427v.jpg', 'The 1882 Providence & Worcester Railroad station in Woonsocket, R.I., on July 29, 2018, shown to illustrate a restored New England depot of the same era (not the Millis station). Photo: Carol M. Highsmith, Carol M. Highsmith Archive, Library of Congress (item 2018700503), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-18-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-18T11:00:00.000Z', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261218-millis-train-station-museum-donations-src1', 'bd-20261218-millis-train-station-museum-donations', 'Lansing Millis Train Station Museum', 'https://www.millisma.gov/article/3665780', 'Town of Millis', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-18T11:00:00.000Z', 'Opened and read on 2026-12-18. Posted Dec. 15, 2026. Source of the building history, museum plans, needs and donation details.', 'newsroom-assistant', '2026-12-18T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261218-millis-train-station-museum-donations-ev1', 'bd-20261218-millis-train-station-museum-donations', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'First Millis news since the Dec. 13 stories (Town Meeting, plow contractors, library, superintendent search) and the guide. No other Millis item from Dec. 11-18 could be found and confirmed. The photo is illustrative: no public-domain photo of the Millis station could be confirmed (Wikimedia Commons was unreachable), so the caption says it is a Woonsocket depot. Image itself was not viewed from the newsroom sandbox.', '2026-12-18T11:00:00.000Z');
