-- Local sub-section drafts for 2026-12-23 (Wednesday): Boston Events and MA Laws (Wednesday rotation).
-- Replaces the Dec. 22-28 events list (bd-20261222-boston-events-dec-22-28).
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- LIVE-SITE CHECK: bostondaily.us could not be opened from this run. The repeat check used every file in content/.
-- PHOTOS: commons.wikimedia.org could not be opened from this run, so no photo was viewed; the editor must confirm each loads and check author and licence on the file page. None appears in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261223-boston-events-dec-23-29', 'whats-on-in-boston-december-23-to-29-2026-disney-on-ice-celtics-christmas-bruins-islanders-tower-hill-night-lights', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'What''s on in Boston, Wednesday, Dec. 23 to Tuesday, Dec. 29: Christmas Day Celtics, Disney On Ice and School Vacation Week', 'New to the list: a Bruins rematch with the Islanders on Dec. 26, Night Lights at Tower Hill and vacation week at the Discovery Museum. Check the storm forecast for Thursday, Dec. 24.', 'Christmas week gives way to school vacation week, with museum programs, ice shows and two home games at TD Garden.

**Weather first:** a Flood Watch, Wind Advisory and Coastal Flood Advisory cover Boston for the storm on Thursday, Dec. 24, with heavy rain and gusts of 40 to 50 mph. Outdoor events that day may close or change. Many venues are also closed on Friday, Dec. 25. Times and prices change, so check with each organizer before you go.

## Free

- **Festivus for the Rest of Us,** Statue Park, Davis Square, Somerville, Wednesday, Dec. 23, noon to 2 p.m. Free.
- **A Tree for Boston,** the last park ranger talk at the Boston Common Christmas tree, 140 Tremont St., Wednesday, Dec. 23, 12:30 p.m. Free.
- **Public skating at state rinks,** Thursday, Dec. 24, 10 a.m. to 2:50 p.m., at participating DCR rinks. Free; skate rental may cost extra. Rinks close on Dec. 25 and add vacation hours from Monday, Dec. 28, GoBoston reports.
- **Snowport Holiday Market,** Seaport Common, 100 Seaport Blvd., final day Sunday, Dec. 27. Free to enter; outdoors.

## Holiday and seasonal

- **Night Lights: Fantastical Forest,** New England Botanic Garden at Tower Hill, Boylston, daily 4 to 10 p.m. through Sunday, Jan. 3. Timed tickets.
- **Midwinter Revels,** Sanders Theatre, 45 Quincy St., Cambridge, Wednesday, Dec. 23, at 1 p.m., then Saturday, Dec. 26, to Monday, Dec. 28; final show Dec. 28 at 1 p.m. GoBoston lists adult tickets at $47 to $107.

## Families and vacation week

- **Disney On Ice: Find Your Hero,** Agganis Arena, 925 Commonwealth Ave., Saturday, Dec. 26, through Sunday, Jan. 3, shows at noon and 4 p.m. Tickets listed from $39.
- **Discovery Museum vacation week,** Acton, Wednesday, Dec. 23, to Wednesday, Dec. 30, closed Dec. 24 and 25; 9 a.m. to 4:30 p.m. on Tuesday, Dec. 29. Admission charged.

## Sports

- **Celtics vs. Portland Trail Blazers,** TD Garden, Wednesday, Dec. 23, 7:30 p.m. Tickets listed from $91.
- **Celtics vs. Miami Heat,** TD Garden, Friday, Dec. 25, 2:30 p.m. Tickets listed from $137.
- **Wasabi Fenway Bowl: Pittsburgh vs. James Madison,** Fenway Park, Saturday, Dec. 26, 2 p.m. Tickets listed from $37.
- **Bruins vs. New York Islanders,** TD Garden, Saturday, Dec. 26, 7 p.m., a rematch of the Islanders'' 5-2 win on Long Island on Tuesday, Dec. 22.

Listings come from GoBoston, Boston Events Guide and organizers'' pages. Prices are the lowest listed and can change.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Boston_Common_Frog_Pond_-_IMG_8279.JPG?width=1280', 'The Frog Pond on Boston Common (file photo). Photo: Wikimedia Commons (File:Boston_Common_Frog_Pond_-_IMG_8279.JPG). Editor: confirm author and licence on the file page.', 'licensed', 'newsroom', 'content/2026-12-23-local.sql', 7, 0, 'newsroom-assistant', '2026-12-23T11:00:00.000Z', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-boston-events-dec-23-29-src1', 'bd-20261223-boston-events-dec-23-29', 'What''s Happening in Boston: Events & Things to Do', 'https://www.goboston.com/whats-happening-boston', 'GoBoston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23 (stored copy from Dec. 22). Source of Festivus, ranger talk, DCR skating, Snowport, Revels, Discovery Museum, Tower Hill, Disney On Ice and Celtics on Dec. 25.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-boston-events-dec-23-29-src2', 'bd-20261223-boston-events-dec-23-29', 'Boston Events in December 2026', 'https://bostonevents.guide/december/', 'Boston Events Guide', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23 (page updated Dec. 23). Source of Celtics on Dec. 23 and 25, Fenway Bowl, Bruins on Dec. 26, Disney On Ice and starting prices.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-boston-events-dec-23-29-src3', 'bd-20261223-boston-events-dec-23-29', 'Bruins Fall 5-2 to Islanders', 'https://www.nhl.com/bruins/news/bruins-fall-5-2-to-islanders-we-have-to-be-better', 'BostonBruins.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23. Confirms the Saturday, Dec. 26, 7 p.m. home game against the Islanders.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261223-boston-events-dec-23-29-ev1', 'bd-20261223-boston-events-dec-23-29', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Replaces bd-20261222-boston-events-dec-22-28: reject that list in /admin (and bd-20261221-boston-events-dec-21-27 if still pending). Twelve dated events; leads with new items (Tower Hill, Discovery Museum, Bruins game). Left out items where sources disagreed (Holiday Pops kids'' matinee date, Sister''s Christmas Catechism dates, Frostival Ferris Wheel operating days, Snowport hours). commons.wikimedia.org could not be opened from this run (every file page refused), so the photo was not viewed; the Special:FilePath address is built from a file name found in web search. Editor: confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.', '2026-12-23T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261223-ma-medical-debt-credit-reports', 'massachusetts-medical-debt-credit-report-ban-105-cmr-95-january-2027-contracts-january-15-april-15-explained', 'newsroom', 'analysis', 'ma-laws', 'EDITORIAL_REVIEW', 0, 'Medical Debt Comes Off the Table for Credit Reports in Massachusetts: What the New Rule Does, and When', 'State health regulators approved the ban on Wednesday, Dec. 9. New collection contracts must bar credit reporting from Friday, Jan. 15, and older contracts must be fixed by Thursday, April 15.', 'Starting in January 2027, health care providers licensed by the Massachusetts Department of Public Health will no longer be allowed to report unpaid medical bills to credit bureaus. Here is what the new rule does and does not do.

## What changes

The rule, 105 CMR 95.00, bars covered health care providers and facilities from reporting medical debt to consumer credit reporting agencies, according to the Department of Public Health. It also requires them to put the same protection into their contracts with debt collectors and buyers of medical debt, the governor''s office said. Debt collectors account for more than 99% of medical debts that show up on credit reports, the National Consumer Law Center said, citing federal data.

## Key dates

- **Wednesday, Dec. 9, 2026:** the Public Health Council approved the rule unanimously, WBUR and the State House News Service reported.
- **Friday, Jan. 1, 2027:** the department filed the rule for publication in the Massachusetts Register on this date. The governor''s office says the rule takes effect in January 2027 but does not name a day.
- **Friday, Jan. 15, 2027:** new contracts to buy, sell or collect medical debt must forbid reporting it to credit agencies, a Department of Public Health official told WBUR.
- **Thursday, April 15, 2027:** providers must update or end existing longer-term contracts, according to WBUR.

## Who is covered

Health care facilities and providers licensed by the Department of Public Health, including licensed health care professionals, the state said. Providers that do not comply could lose their licenses, WBUR reported. The state''s announcements do not list every type of provider, so check with your provider if you are unsure.

## What it does not do

The rule does not cancel medical debt. A department official told WBUR it does not stop providers from collecting legitimate debts in other lawful ways; it removes credit reporting as a tool. None of the sources Boston Daily read says whether debts already on a credit report will be removed, so do not count on that.

## The other side

Some debt collectors and providers opposed the rule, WBUR reported, arguing it could make credit reports less accurate, raise borrowing costs and hurt smaller practices.

## If you have a problem

The Department of Public Health''s information page points to its online contact form: [mass.gov/forms/contact-the-department-of-public-health-online](https://www.mass.gov/forms/contact-the-department-of-public-health-online). You can also check your credit reports for free at [annualcreditreport.com](https://www.annualcreditreport.com).

Gov. Maura Healey first proposed the ban in her State of the Commonwealth speech in January 2026.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Boston_University_Medical_Center.jpg?width=1280', 'Boston University Medical Center in Boston''s South End (file photo). Photo: Wikimedia Commons (File:Boston_University_Medical_Center.jpg). Editor: confirm author and licence on the file page.', 'licensed', 'newsroom', 'content/2026-12-23-local.sql', 7, 0, 'newsroom-assistant', '2026-12-23T11:00:00.000Z', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-ma-medical-debt-credit-reports-src1', 'bd-20261223-ma-medical-debt-credit-reports', 'Governor Healey Announces Final Approval of Regulations Banning Medical Debt from Credit Reports', 'https://www.mass.gov/news/governor-healey-announces-final-approval-of-regulations-banning-medical-debt-from-credit-reports', 'Office of Gov. Maura Healey', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23. Press release dated Dec. 9, 2026. Source of what the rule bars, the collector-contract requirement, "January 2027" and the January 2026 proposal.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-ma-medical-debt-credit-reports-src2', 'bd-20261223-ma-medical-debt-credit-reports', 'Medical Debt Reporting Requirements for Health Care Facilities and Providers Licensed by the Department of Public Health', 'https://www.mass.gov/info-details/medical-debt-reporting-requirements-for-health-care-facilities-and-providers-licensed-by-the-department-of-public-health', 'Massachusetts Department of Public Health', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23. Source of 105 CMR 95.00, the Dec. 9 approval, the Jan. 1, 2027 Massachusetts Register filing and the contact form.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-ma-medical-debt-credit-reports-src3', 'bd-20261223-ma-medical-debt-credit-reports', 'Mass. health regulators approve medical debt credit-reporting ban', 'https://www.wbur.org/news/2026/12/10/massachusetts-medical-debt-credit-report-ban', 'WBUR (State House News Service)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23. By Alison Kuznitz, Dec. 10, 2026. Source of the unanimous vote, Jan. 15 and April 15 contract deadlines, licence penalty, no-cancellation point and opposition.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261223-ma-medical-debt-credit-reports-src4', 'bd-20261223-ma-medical-debt-credit-reports', 'Massachusetts Adopts New Rules to Keep Medical Debt Off Credit Reports', 'https://nclc.org/massachusetts-adopts-new-rules-to-keep-medical-debt-off-credit-reports/', 'National Consumer Law Center', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-23T11:00:00.000Z', 'Opened and read on 2026-12-23. Dec. 9, 2026. Source of the 99% figure.', 'newsroom-assistant', '2026-12-23T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261223-ma-medical-debt-credit-reports-ev1', 'bd-20261223-ma-medical-debt-credit-reports', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Wednesday MA Laws rotation. Not covered before (grep of content/ for "medical debt" and "105 CMR 95" found nothing). Sources disagree on the exact start: the state says January 2027 without a day; WBUR gives Jan. 15 for new contracts. The story says so. commons.wikimedia.org could not be opened from this run (every file page refused), so the photo was not viewed; the Special:FilePath address is built from a file name found in web search. Editor: confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.', '2026-12-23T11:00:00.000Z');
