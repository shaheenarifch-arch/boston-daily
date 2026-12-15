-- District town drafts for 2026-12-15 (Tuesday): Hopkinton, Holliston, Sherborn. All four town guides already exist.
-- Millis skipped: no town news from the last 7 days was found.
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Weekdays and dates are written out. This package adds no product images or ads.
-- PHOTOS: no image URL or file name repeats anything in content/ or seed/. Commons file pages could not be opened on this run, so authors and licences are NOT verified and image URLs were built from file names (MD5 path), not loaded.
-- hero_image_rights is therefore left NULL on every story. The approval check blocks publishing until the editor confirms the licence, completes the credit and sets the rights value.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-hopkinton-schools-lawsuit', 'hopkinton-public-schools-join-social-media-lawsuit-december-2026', 'newsroom', 'news_story', 'hopkinton', 'EDITORIAL_REVIEW', 0, 'Hopkinton Schools Join National Lawsuit Over Social Media and Student Mental Health', 'The district says it pays nothing up front. Also in town: water main work near the Charleswood School and a reminder for trail users.', 'Hopkinton Public Schools is joining hundreds of districts across the country in a lawsuit against social media companies over the effects on students'' mental health, the Hopkinton Independent reported on Friday, Dec. 11.

School Committee Chair Kyla McSweeney announced the decision in a press release that day. The committee voted for it at its meeting on Thursday, Dec. 3.

## How it came about

A resident urged the district to join, and the committee decided to go ahead after talking with its attorneys, the Independent reported. In October, members had heard a presentation from Hopkinton Organizing for Prevention that drew on a regional survey of adolescent health.

McSweeney said the district is seeking money to cover the costs of dealing with the alleged harm. It also wants platforms to strengthen parental oversight and add safeguards suited to students'' ages.

The companies'' response was not included in the report. The claims have not been decided in court.

## What it costs

Frantz Law Group of California will handle the case on a contingency basis, according to the Independent. That means no upfront cost, with fees and expenses paid only if the district wins money. Murphy, Lamere & Murphy is the local counsel.

## Water main work

Crews were scheduled to work on the Charleswood School water main on Monday, Dec. 14, and Tuesday, Dec. 15, starting at 8 a.m. each day, the Independent reported. Water-Sewer Department manager Jed Fenneuff said nearby homes could see discolored water.

Running the cold water to flush the pipes should clear it. Residents with questions can call the department at 508-497-9765.

## On the trails

Town Manager Elaine Lazarus has reminded trail users to wear blaze orange during hunting season. The primitive firearms season runs from Monday, Dec. 14, through Thursday, Dec. 31, the Independent reported.

Hunting is allowed in places including the Hopkinton Town Forest, Cameron Woods and Phipps Woods. The Hopkinton Trails Club suggests keeping pets leashed and staying off trails at dawn and dusk.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/9/95/Hopkinton_State_Park_beach_P1090915.jpg', 'The beach at Hopkinton State Park (file photo of the town). Photo: via Wikimedia Commons (File:Hopkinton_State_Park_beach_P1090915.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-hopkinton-schools-lawsuit-src1', 'bd-20261215-hopkinton-schools-lawsuit', 'HPS joins nationwide litigation against social media companies to address impacts on student mental health', 'https://hopkintonindependent.com/hps-joins-nationwide-litigation-against-social-media-companies-to-address-impacts-on-student-mental-health/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 11, 2026, by Mary Ellen Gambon. Source of the lawsuit facts.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-hopkinton-schools-lawsuit-src2', 'bd-20261215-hopkinton-schools-lawsuit', 'Charleswood water main work continues Monday, Tuesday', 'https://hopkintonindependent.com/charleswood-water-main-work-continues-monday-tuesday/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 13, 2026. Source of water main dates and phone number.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-hopkinton-schools-lawsuit-src3', 'bd-20261215-hopkinton-schools-lawsuit', 'Hopkinton Today for Monday, Dec. 14: Town officials offer safety reminders during hunting season', 'https://hopkintonindependent.com/hopkinton-today-for-monday-dec-14-town-officials-offer-safety-reminders-during-hunting-season/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026. Source of the trail safety section. Its court item was not used.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-hopkinton-schools-lawsuit-ev1', 'bd-20261215-hopkinton-schools-lawsuit', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed local reporting. No election, candidate or crime content.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-holliston-budget-roads', 'holliston-fy2028-budget-outlook-washington-street-speed-limit-december-2026', 'newsroom', 'news_story', 'holliston', 'EDITORIAL_REVIEW', 0, 'Holliston Starts Its FY2028 Budget Talks as Washington Street Speed Limits Are Set to Drop', 'A town update also covers holiday trash pickup, Sunday recycling hours and work at 20 Cross Street.', 'Holliston''s budget season is under way. The Finance Committee heard revenue projections on Tuesday, Dec. 1, and the early consensus is that operating revenue will grow 3.38% next fiscal year, according to a town manager''s update published by the Holliston Reporter on Monday, Dec. 14.

A budget outlook presentation was on the Select Board''s agenda for that evening, with the School Committee and Finance Committee invited. The results of that meeting were not available when this story was written.

## Slower traffic on Washington Street

MassDOT, working with the town, will lower the speed limit to 35 mph on sections of Washington Street. The state is also reviewing parts of Concord Street near the Ashland line.

## Field lights on hold

The School Committee held off on Thursday, Dec. 10, on opening the Kamitian Field lights to youth sports. A neighbor told members that existing rules for the field are not enforced, the Holliston Reporter said.

## 20 Cross Street

Town, state and federal environmental officials met at 20 Cross Street on Thursday, Nov. 19, to start the second phase of a site assessment. The update links the site to the town''s public works facility.

## Holiday dates to know

- **Town Hall:** closes at noon on Thursday, Dec. 24, and is closed on Friday, Dec. 25. It also closes at noon on Thursday, Dec. 31, and is closed on Friday, Jan. 1, 2027.
- **Trash:** Friday, Dec. 25, pickup moves to Saturday, Dec. 26. Friday, Jan. 1, pickup moves to Saturday, Jan. 2.
- **Marshall Street Recycling Center:** now open on Sundays. Listed dates include Dec. 20, 26 and 27, and Jan. 3, 10, 17 and 24.
- **Overnight parking:** banned on streets from 1 to 5 a.m. through March 2027.
- **First Night Trail Walk:** Thursday, Dec. 31, 5 to 8 p.m., run by the Friends of Holliston Trails.

The update also congratulated William Demko, the town''s chief water operator, on receiving a Massachusetts Water Works Pride Award.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/6/6f/First_Congregational_Church,_Holliston_MA.jpg', 'The First Congregational Church in Holliston (file photo). Photo: via Wikimedia Commons (File:First_Congregational_Church,_Holliston_MA.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-holliston-budget-roads-src1', 'bd-20261215-holliston-budget-roads', 'Town Manager Update 12/2026', 'https://hollistonreporter.com/town-manager-update/', 'Holliston Reporter (town press release)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026. Source of budget, roads, Cross Street, holiday schedule, recycling, parking, trail walk and award.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-holliston-budget-roads-src2', 'bd-20261215-holliston-budget-roads', 'School Committee 12/2026', 'https://hollistonreporter.com/school-committee1226/', 'Holliston Reporter', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026, by Ben Grimsley (summary of a Holliston Ledger story). Source of the Kamitian Field lights item.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-holliston-budget-roads-ev1', 'bd-20261215-holliston-budget-roads', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed local reporting. Outcome of the Dec. 14 Select Board meeting was not available.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-sherborn-town-meeting', 'sherborn-special-town-meeting-december-17-2026-meadowbrook-commons', 'newsroom', 'news_story', 'sherborn', 'EDITORIAL_REVIEW', 0, 'Sherborn Voters Take Up Meadowbrook Commons at Special Town Meeting on Thursday, Dec. 17', 'The 55-and-older development on Coolidge Street needs zoning action. Plans filed in April called for 67 homes, seven of them affordable.', 'Sherborn will hold a Special Town Meeting on Thursday, Dec. 17, at 7 p.m. in the Pine Hill School auditorium, according to the town''s website. The town has posted documents for a zoning change and an amended preliminary plan for Meadowbrook Commons, a proposed development for residents 55 and older.

## What is proposed

The developer is Toll Brothers. Its application dated April 17, 2026, describes:

- **Homes:** 67 for-sale townhomes in duplexes and triplexes. At least one resident in each household must be 55 or older.
- **Affordable units:** seven.
- **Location:** 83 and 104 Coolidge Street, in the north of town near the Natick line.
- **Land:** about 25.2 acres of a 40.4-acre site, most of it wooded.
- **Parking:** 289 spaces.

The company estimated the cost at $60 million. It said construction would start in early 2027 and take up to 36 months.

An amended preliminary plan was filed on Nov. 6, 2026. The figures above come from the April application, so check the newer documents for any changes.

## Why Town Meeting decides

The land is in Sherborn''s Elderly Affordable zoning district. Projects there take two steps. Town Meeting approves a preliminary plan, and the Planning Board then rules on the final plan by special permit.

Town Meeting first approved a plan for this site in December 2017 and a revised one in October 2023, the application says.

## Water, sewer and traffic

The plan calls for water from the Massachusetts Water Resources Authority through Framingham, and sewer service through Natick. A state law passed in 2024 created a North Sherborn Water and Sewer District. The applicant said it would pay for the first phase of that infrastructure.

Its traffic study projected 836 weekday trips. Coolidge Street carries about 10,100 vehicles a day.

## Read before you go

The town has posted the Advisory Committee''s report on the warrant, along with a set of questions and answers dated Dec. 7, 2026, on [sherbornma.org](https://www.sherbornma.org/m/NewsFlash). Town Hall can be reached at 508-651-7850.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/a/ac/Sherborn_Library,_Sherborn_MA.jpg', 'The Sherborn Library (file photo of the town). Photo: via Wikimedia Commons (File:Sherborn_Library,_Sherborn_MA.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-sherborn-town-meeting-src1', 'bd-20261215-sherborn-town-meeting', 'News Flash: Special Town Meeting, Thursday, December 17, 2026', 'https://www.sherbornma.org/m/NewsFlash', 'Town of Sherborn', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Source of date, time, place and the Advisory report posting.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-sherborn-town-meeting-src2', 'bd-20261215-sherborn-town-meeting', 'Planning Board Public Hearing: Special Town Meeting, EA District Zoning and PDP', 'https://www.sherbornma.org/835/Planning-Board-Public-Hearing-Special-To', 'Town of Sherborn', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Source of the list of posted documents, including the Nov. 6 amended plan and Dec. 7 Q&A.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-sherborn-town-meeting-src3', 'bd-20261215-sherborn-town-meeting', 'Meadowbrook Commons Final Development Plan: Site Plan Review, Special Permit and Stormwater Management Permit Application', 'https://www.sherbornma.org/DocumentCenter/View/4165/Final-Development-Plan-Site-Plan-Review-Special-Permit--Stormwater-Management-Permit-Application', 'Town of Sherborn (Tighe & Bond for Toll Brothers)', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dated April 17, 2026. Source of units, acreage, cost, schedule, utilities, traffic and approval history. The second half was read through an extracted summary.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-sherborn-town-meeting-ev1', 'bd-20261215-sherborn-town-meeting', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from town documents. The amended Nov. 6 plan and the warrant text were not opened, and the story says the April figures may have changed.', '2026-12-15T11:00:00.000Z');
