-- Local sub-section drafts for 2026-12-10 (Thursday): the first stories for Boston Events, MA Laws Explained, Boston How-To and Neighborhoods (sections added Dec. 8 in migrations/0017_local_home.sql).
-- Prepared on the morning of Dec. 10 at the editor's request, as a follow-up to content/2026-12-10.sql. Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. No product images or ads are added by this package.
-- Photos: each file name was checked against every file in content/, seed/, src/ and public/; none was used before. Commons could not be opened from the newsroom sandbox on this run, so the URLs are original-file URLs built from file names (MD5 path). The editor must confirm each loads and check its author and licence on the file page before approval.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261210-boston-events-dec-10-16', 'boston-events-december-10-16-2026-drone-show-holiday-markets-jingle-ball-fields-corner-library', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'What''s on in Boston, Thursday, Dec. 10 to Wednesday, Dec. 16: drone shows, holiday markets and a new library', 'Free holiday markets, a drone show over Boston Common, a library opening in Fields Corner and a full weekend at TD Garden.', 'Holiday markets, free shows and a busy weekend at TD Garden fill the Boston calendar from Thursday, Dec. 10 through Wednesday, Dec. 16. Listings were compiled from Meet Boston, Boston Magazine, The Boston Calendar and OnesToWatch, and the City of Boston. Times and prices can change, so check with each organizer before you go.

## Free and outdoors

- **Menorah lighting in the Seaport**, Thursday, Dec. 10. Free, with kosher jelly doughnuts and chocolate gelt, according to The Boston Calendar.
- **Boston Holiday Drone Show on Boston Common**, Saturday, Dec. 12, at 6 p.m. and 8 p.m. Free. The shows run on Saturdays through Dec. 19, Boston Magazine reported.
- **Christmas tree lighting at the VROCC in East Boston**, Sunday, Dec. 13. Free, per The Boston Calendar.
- **Carolers and cocoa at the Prudential Center**, Wednesday, Dec. 16, the last date in the Wednesday series. Free, per The Boston Calendar.

## Holiday markets

- **Faneuil Hall Marketplace holiday market**, upstairs in Quincy Market, Friday, Dec. 11 to Sunday, Dec. 13, 11 a.m. to 7 p.m. Free entry, OnesToWatch reported.
- **Snowport Holiday Market**, 100 Seaport Blvd., open daily through Dec. 27. Admission is free, and an optional $15 Fast Pass is available, according to Boston Magazine.
- **Harvard Square Holiday Fair** in Cambridge, Fridays to Sundays through Dec. 20. Free.

## In the neighborhoods

- **New Fields Corner Branch Library opens**, Saturday, Dec. 12. Festivities start outside at 9 a.m., and Mayor Michelle Wu cuts the ribbon at 10 a.m., the Boston Public Library said. See our Neighborhoods story on the $30.9 million building.
- **Free screening of The Polar Express** at CambridgeSide, Saturday, Dec. 12, 11 a.m. to 2 p.m.

## Tickets required

- **Holiday Pops kids'' matinee** at Symphony Hall, Saturday, Dec. 12, at 11 a.m. Tickets were listed from $91, with limited seats, OnesToWatch reported.
- **Bruins vs. New Jersey Devils** at TD Garden, Saturday, Dec. 12, at 1 p.m.
- **Kiss 108 Jingle Ball** at TD Garden, Sunday, Dec. 13. Doors open at 6 p.m., and tickets were listed from $96.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/c/c3/Boston_City_Hall,_with_Faneuil_Hall_(8616992162).jpg', 'Boston City Hall with Faneuil Hall in the foreground (file photo). Via Wikimedia Commons (File:Boston_City_Hall,_with_Faneuil_Hall_(8616992162).jpg). Author and licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-10-local-guides.sql', 7, 0, 'newsroom-assistant', '2026-12-10T13:00:00.000Z', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-boston-events-dec-10-16-src1', 'bd-20261210-boston-events-dec-10-16', 'Events In Boston This Weekend | December 11-13, 2026', 'https://www.meetboston.com/blog/post/this-weekend/', 'Meet Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (published Dec. 7, 2026). Source for the Faneuil Hall market and the Polar Express screening.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-boston-events-dec-10-16-src2', 'bd-20261210-boston-events-dec-10-16', 'Things to Do This Week in Boston', 'https://www.bostonmagazine.com/things-to-do/weekend/', 'Boston Magazine', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (updated Dec. 8-9, 2026). Source for the drone show times and the Snowport hours and Fast Pass price.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-boston-events-dec-10-16-src3', 'bd-20261210-boston-events-dec-10-16', '105 Magical Things to Do in Boston: December 2026', 'https://www.thebostoncalendar.com/events/105-magical-things-to-do-in-boston-december-2026', 'The Boston Calendar', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10. Source for the Seaport menorah lighting, VROCC tree lighting, Prudential Center carolers and Harvard Square fair dates.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-boston-events-dec-10-16-src4', 'bd-20261210-boston-events-dec-10-16', 'Best Concerts in Boston This Weekend: Dec 11-13', 'https://onestowatch.com/live/boston-weekend-events-december-11/', 'OnesToWatch', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (updated Dec. 9, 2026). Source for the Faneuil Hall market hours, Holiday Pops matinee, Bruins game and Jingle Ball.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-boston-events-dec-10-16-src5', 'bd-20261210-boston-events-dec-10-16', 'Boston Public Library Announce Opening of the New Fields Corner Branch', 'https://www.boston.gov/news/boston-public-library-announce-opening-new-fields-corner-branch', 'City of Boston / Boston Public Library', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (published Nov. 25, 2026). Source for the Dec. 12 opening times.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261210-boston-events-dec-10-16-ev1', 'bd-20261210-boston-events-dec-10-16', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting and City of Boston primary sources; awaiting editor approval', '2026-12-10T13:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261210-ma-ballot-laws-effective-dates', 'massachusetts-2026-ballot-questions-new-laws-when-they-take-effect-public-records-cpcs-same-day-registration-nature-fund', 'newsroom', 'analysis', 'ma-laws', 'EDITORIAL_REVIEW', 0, 'Massachusetts'' new voter-approved laws: what changes, and when', 'Public records for the governor and Legislature start Jan. 1, 2027. Election Day voter registration waits until 2028.', 'Massachusetts voters approved five ballot questions on Nov. 3, 2026, and they take effect on different dates. Gov. Maura Healey and the Governor''s Council certified the results on Tuesday, Dec. 1, WCVB reported, and Secretary of the Commonwealth William Galvin was scheduled to give each new law a chapter number on Wednesday, Dec. 2.

Here is what each one does, in plain English.

## Question 1: Public records for the governor and Legislature

**Starts:** Friday, Jan. 1, 2027.

The governor''s office and the Legislature will fall under the state public records law, much like city halls and state agencies already do, according to WCVB and Massachusetts Legal Resources. Anyone can ask for their records. Offices generally have 10 business days to respond, and some kinds of records are exempt.

## Question 2: Union rights for public defender staff

**Starts:** 30 days after the vote, but sources count it differently.

Employees of the Committee for Public Counsel Services, the state''s public defender agency, may form a union and bargain collectively. WCVB counts the 30 days from the Dec. 1 certification, while Massachusetts Legal Resources counts from Election Day, which put the start around Dec. 3. Pay and working conditions do not change until a union forms and negotiates a contract.

## Question 4: Register to vote on Election Day

**Starts:** Saturday, Jan. 1, 2028.

Voters will be able to register at their polling place on Election Day, with proof of residency and a signed oath. Nothing changes for any election held in 2027.

## Question 6: Nature for All Fund

**Starts:** Thursday, July 1, 2027, and fully on Saturday, July 1, 2028.

Part of the sales tax that the state already collects on sporting goods, recreational vehicles and golf courses will go to a fund for conservation and outdoor access, WCVB reported. Half of that money goes to the fund in the first year, and all of it from July 1, 2028, subject to appropriation by the Legislature. Shoppers will not pay a new tax.

## Question 9: The 2024 gun law stays

Voters kept the 2024 gun law, so nothing changes. Its rules on ghost guns, red-flag orders and licensing remain in force.

## What failed

Questions 3, 5, 7 and 8 failed. They covered an all-party primary, a cap on state revenue, smaller lot sizes for single-family homes and repealing recreational marijuana sales, according to Massachusetts Legal Resources.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/4/43/Mass_statehouse_eb1.jpg', 'The Massachusetts State House on Beacon Hill, Boston (file photo). Via Wikimedia Commons (File:Mass_statehouse_eb1.jpg). Author and licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-10-local-guides.sql', 7, 0, 'newsroom-assistant', '2026-12-10T13:00:00.000Z', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-ma-ballot-laws-effective-dates-src1', 'bd-20261210-ma-ballot-laws-effective-dates', 'Some voter-approved new laws take effect soon in Massachusetts (Phil Tenser)', 'https://www.wcvb.com/article/massachusetts-new-laws-ballot-questions-effective-2027/74549144', 'WCVB', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (published Nov. 27, 2026). Source for effective dates of Questions 1, 2, 4 and 6 and the Question 6 funding split.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-ma-ballot-laws-effective-dates-src2', 'bd-20261210-ma-ballot-laws-effective-dates', 'Approved ballot measures to be formally added to Mass. state law (Phil Tenser)', 'https://www.wcvb.com/article/massachusetts-new-laws-ballot-questions-ceremony-dec-2-2026/74589604', 'WCVB', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (published Dec. 2, 2026). Source for the Dec. 1 certification and the scheduled Dec. 2 chapter-number ceremony (written as a preview).', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-ma-ballot-laws-effective-dates-src3', 'bd-20261210-ma-ballot-laws-effective-dates', 'Massachusetts Ballot Question Results 2026: What Passed, What Failed and When Each Takes Effect (Maury Rovenstein)', 'https://masslegalresources.com/2026/11/05/massachusetts-ballot-question-results-2026-what-passed-when-it-takes-effect/', 'Massachusetts Legal Resources', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (published Nov. 5, 2026, with later updates). Source for the 10-business-day response rule, the Question 2 date count from Election Day, Question 4 details, the Question 6 July 1, 2027 date, the Question 9 outcome and the failed questions.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261210-ma-ballot-laws-effective-dates-ev1', 'bd-20261210-ma-ballot-laws-effective-dates', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting and City of Boston primary sources; awaiting editor approval', '2026-12-10T13:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261210-howto-boston-snow-rules', 'boston-how-to-snow-emergency-parking-shoveling-rules-fines-space-savers-2026-2027', 'newsroom', 'feature', 'boston-how-to', 'EDITORIAL_REVIEW', 0, 'Boston How-To: snow emergency parking, shoveling rules and space savers', 'Where you can park, how fast you must clear the sidewalk, what the fines are, and where space savers are banned.', 'The City of Boston updated its winter rules page on Nov. 30, 2026. Here is what residents need to know before the first big storm. Everything below comes from the City''s own pages, so check Boston.gov for changes.

## Get the alert

Sign up for AlertBoston emergency notifications on Boston.gov to hear when the mayor declares a snow emergency.

## Parking during a snow emergency

- **Stay off posted snow emergency arteries.** Cars parked on a posted artery during a declared emergency will be ticketed and towed, the City says. Lists of the restricted streets in each neighborhood are on the City''s Snow Emergency Parking page, but always check the signs on your street.
- **Use a discounted garage.** You can move into participating lots and garages two hours before an emergency starts. You must leave within two hours after the City lifts the ban, or standard rates apply. Most deals require proof of Boston residency. For example, 200 Stuart Street and the Motor Mart Garage charge Boston residents $14 per 24 hours, and the Channel Center Garage charges $10 a day. Municipal Lot 002 at 398 Market St. and Lot 003 at 125 Harvard Ave. are free.
- **If you are towed,** call the Boston Police tow line at 617-343-4629.

In winter, park at least 20 feet from an intersection and no more than a foot from the curb, and clear at least a foot of snow around your exhaust.

## Clearing your sidewalk

- Clear sidewalks and curb ramps within **three hours after the snow stops**, or within three hours after sunrise if it snowed overnight.
- Leave a path at least **42 inches wide** for wheelchairs and strollers.
- Clear snow away from fire hydrants, curb ramps and storm drains near your property.
- Do not push snow from your property into the street.

## The fines

Each day a sidewalk goes unshoveled counts as a separate violation under the City code. The fine is $50 a day for residential buildings with 16 or fewer units, $100 for larger residential buildings, and $200 for commercial properties. Pushing snow into the street or onto the sidewalk can cost $50 to $200, depending on the type of property and the amount of snow.

## Space savers

You may use a space saver only during a declared snow emergency. You must take it off the street within **48 hours after the emergency ends**. Space savers are banned in the South End and Bay Village.

## Report a problem or get help

- Report an unshoveled sidewalk or a missed street to 311, by phone, online or in the app.
- During a snow emergency, BCYF community centers serve as warming centers during their regular hours. The City says only some centers may open.
- For help paying for heat, call the Cold Relief Heatline at 800-632-8175 or ABCD fuel assistance at 617-357-6012.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/2/29/Shovelling_Snow,_USAF.jpg', 'Shoveling snow (U.S. Air Force photo, likely public domain as a U.S. government work) (file photo). Via Wikimedia Commons (File:Shovelling_Snow,_USAF.jpg). Author and licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-10-local-guides.sql', 7, 0, 'newsroom-assistant', '2026-12-10T13:00:00.000Z', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-howto-boston-snow-rules-src1', 'bd-20261210-howto-boston-snow-rules', 'Managing Winter and Snow', 'https://www.boston.gov/managing-winter-and-snow', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (last updated Nov. 30, 2026). Source for AlertBoston, artery towing, parking distances, space saver rules, warming centers, 311 reporting, the tow line and heating help numbers.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-howto-boston-snow-rules-src2', 'bd-20261210-howto-boston-snow-rules', 'Snow Emergency Parking', 'https://www.boston.gov/departments/311/snow-emergency-parking', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (last updated Nov. 30, 2026). Source for the garage timing rules and the rates quoted (200 Stuart St., Motor Mart, Channel Center, the two free municipal lots).', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-howto-boston-snow-rules-src3', 'bd-20261210-howto-boston-snow-rules', 'Rules on clearing snow', 'https://www.boston.gov/departments/public-works/rules-clearing-snow', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10. Source for the three-hour rule, the 42-inch path and the fine tables (Ordinance 16-12.16).', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261210-howto-boston-snow-rules-ev1', 'bd-20261210-howto-boston-snow-rules', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting and City of Boston primary sources; awaiting editor approval', '2026-12-10T13:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261210-fields-corner-library-opens', 'fields-corner-branch-library-dorchester-opens-december-12-2026-30-9-million-mass-timber', 'newsroom', 'news_story', 'neighborhoods', 'EDITORIAL_REVIEW', 0, 'Dorchester''s new $30.9 million Fields Corner library opens Saturday, Dec. 12', 'The two-story branch replaces a 1969 building. It is the first Boston library built with a mass timber frame and runs entirely on electricity.', 'The new Fields Corner Branch of the Boston Public Library opens to the public on Saturday, Dec. 12, the library and the City of Boston announced. Community festivities start outside the branch at 9 a.m., and Mayor Michelle Wu will cut the ribbon at 10 a.m.

## A bigger branch

The $30.9 million, two-story building has 14,790 square feet and replaces a single-story branch that opened in 1969, according to the announcement. It has:

- a collection that grows to 32,930 volumes;
- a 100-seat community meeting room and a 20-person classroom;
- two study rooms and 45 seats for readers;
- computers, laptops and a printing station;
- a children''s story area with a custom reading nook;
- a second-floor outdoor reading terrace.

Signs for the adult, teen and children''s collections are also in Vietnamese.

## Built differently

The branch is the first in the Boston Public Library system with a glued-laminated mass timber frame, the City said. It runs entirely on electricity with no fossil fuels, was designed to the City''s zero net carbon standard for municipal buildings, and is aiming for LEED Gold certification. The roof is designed to take solar panels later.

Oudens Ello Architecture designed the building, and J&J Contractors built it. The City''s Public Facilities Department managed the project, and six public meetings shaped the design, including one on sustainability.

"Libraries are always evolving, and this building was designed with that in mind," said David Leonard, president of the Boston Public Library.

## Hours

The branch will be open Monday, Wednesday and Thursday from 10 a.m. to 6 p.m., Tuesday from noon to 8 p.m., and Friday and Saturday from 9 a.m. to 5 p.m., according to the announcement.

## More branches to come

The City''s 2027 budget includes money to keep improving library branches, the announcement said. It named Chinatown, Egleston, the South End, Uphams Corner and the West End as branches slated for work.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/7/7d/Fields_Corner_Municipal_Building_Boston_MA_02.jpg', 'The Fields Corner Municipal Building in Dorchester, near the new library (building shown is not the library) (file photo). Via Wikimedia Commons (File:Fields_Corner_Municipal_Building_Boston_MA_02.jpg). Author and licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-10-local-guides.sql', 7, 0, 'newsroom-assistant', '2026-12-10T13:00:00.000Z', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261210-fields-corner-library-opens-src1', 'bd-20261210-fields-corner-library-opens', 'Boston Public Library Announce Opening of the New Fields Corner Branch', 'https://www.boston.gov/news/boston-public-library-announce-opening-new-fields-corner-branch', 'City of Boston / Boston Public Library', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T13:00:00.000Z', 'Opened and read on 2026-12-10 (published Nov. 25, 2026). Source for every fact, figure and quote in the story. The release gives no street address.', 'newsroom-assistant', '2026-12-10T13:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261210-fields-corner-library-opens-ev1', 'bd-20261210-fields-corner-library-opens', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting and City of Boston primary sources; awaiting editor approval', '2026-12-10T13:00:00.000Z');
