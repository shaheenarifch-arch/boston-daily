-- Local sub-section drafts for 2026-12-29 (Tuesday): Boston Events (daily) and Boston How-To (Tuesday and Friday).
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- bd-20261229-boston-events-dec-29-jan-4 replaces bd-20261228-boston-events-dec-28-jan-3.
-- LIVE-SITE CHECK: bostondaily.us could not be opened from this run. The repeat check used every file in content/.
-- PHOTOS: licences were read on Commons mirror pages (download.osmand.net); confirm each Special:FilePath address loads. Neither appears in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261229-boston-events-dec-29-jan-4', 'whats-on-in-boston-december-29-2026-to-january-4-2027-ice-sculptures-first-day-hikes-pbr-td-garden', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'What''s on in Boston, Tuesday, Dec. 29 to Monday, Jan. 4: Ice Sculptures, a Free New Year''s Eve Concert, First Day Hikes and Bull Riding at TD Garden', 'New in this list: free waterfront ice carving and a sculpture stroll, the Handel and Haydn Society at Trinity Church, the library''s winter reading kickoff and PBR at the Garden.', 'Times and prices change, so confirm with each organizer before you go. Snow showers are possible on Wednesday morning, Dec. 30; see [bostondaily.us/weather](https://bostondaily.us/weather).

New in this list: free ice sculptures on the waterfront, a free New Year''s Eve concert at Trinity Church, First Day Hikes, the Boston Public Library''s winter reading kickoff, bull riding at TD Garden and a Monday, Jan. 4, film night. For the First Night Boston schedule, fireworks and street closures, see our First Night guide in [Boston Events](https://bostondaily.us/section/boston-events).

## Free

- **Live ice sculpture carving,** Central Wharf Plaza outside the New England Aquarium. Wednesday, Dec. 30, 10 a.m. to noon (moved from Tuesday because of weather). Free.
- **Emancipation Proclamation Concert** by the Handel and Haydn Society, Trinity Church, 206 Clarendon St. Thursday, Dec. 31, 1 p.m. (doors 12:15 p.m.). Free; donations welcome.
- **Waterfront Ice Sculpture Stroll,** Boston Harborwalk. Thursday, Dec. 31, 1 to 5 p.m. Free, with a shuttle from Long Wharf at 12:30, 1:45 and 3 p.m.
- **Free Greenway rides:** the Frostival Ferris wheel and the Greenway Carousel, Rose Kennedy Greenway. Thursday, Dec. 31, noon to 8 p.m. Free, according to GoBoston''s listing.
- **First Day Hikes,** state parks. Friday, Jan. 1, including Blue Hills Reservation in Milton, 11 a.m. to 1 p.m., and Breakheart Reservation in Saugus, 10 a.m. to noon. Free; check each park''s requirements on mass.gov.
- **Winter Reading Kickoff,** Boston Public Library, Copley Square. Saturday, Jan. 2, 2 to 4 p.m. Free.
- **Somerville Winter Farmers Market,** Center for Arts at the Armory, 191 Highland Ave., Somerville. Saturday, Jan. 2, 9:30 a.m. to 1:30 p.m. Free admission.

## Ticketed

- **Bruins vs. Edmonton Oilers,** TD Garden. Wednesday, Dec. 30, 7:30 p.m. Tickets through TD Garden.
- **Pigeons Playing Ping Pong,** Citizens House of Blues, 15 Lansdowne St. Thursday, Dec. 31, 8 p.m. $55 to $121.55.
- **Gov''t Mule,** MGM Music Hall at Fenway, 2 Lansdowne St. Thursday, Dec. 31, 8 p.m. $47.70 to $103.
- **PBR Unleash the Beast,** professional bull riding at TD Garden. Saturday, Jan. 2, and Sunday, Jan. 3. $45.85 to $651.35.
- **The Wages of Fear,** Coolidge Corner Theatre, 290 Harvard St., Brookline. Monday, Jan. 4, 7 p.m. $17 to $19.75.

## Still running

Disney On Ice at Agganis Arena and Sister''s Christmas Catechism at the Charles Playhouse run through Sunday, Jan. 3. Boston Ballet''s The Nutcracker ends Thursday, Dec. 31. The Patriots host the Denver Broncos at Gillette Stadium on Sunday, Jan. 3, at 8:20 p.m.

Listings come from GoBoston, Boston magazine and the Downtown Boston Alliance. Some items came from parts of those pages read only in summary; confirm each with the organizer.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Copley_Square_looking_east_1905_loc.jpg?width=1280', 'Copley Square looking east around 1905, with Trinity Church, site of the free New Year''s Eve concert (historical file photo). Photo: Rotograph Company, Library of Congress, via Wikimedia Commons (File:Copley_Square_looking_east_1905_loc.jpg), public domain.', 'public_domain', 'newsroom', 'content/2026-12-29-local.sql', 7, 0, 'newsroom-assistant', '2026-12-30T03:30:00.000Z', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-boston-events-dec-29-jan-4-src1', 'bd-20261229-boston-events-dec-29-jan-4', 'What''s Happening in Boston: Events & Things to Do', 'https://www.goboston.com/whats-happening-boston', 'GoBoston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). Page dated Dec. 29, 2026. Ice carving moved to Dec. 30, Emancipation Proclamation Concert, Ice Sculpture Stroll and shuttle times, free Greenway rides Dec. 31, First Day Hikes, Winter Reading Kickoff, farmers market, Bruins-Oilers, Wages of Fear. Items after about the first 40% of the page were read only as a model summary (First Day Hikes, Winter Reading Kickoff, Wages of Fear); editor: confirm.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-boston-events-dec-29-jan-4-src2', 'bd-20261229-boston-events-dec-29-jan-4', 'Things to Do This Week in Boston', 'https://www.bostonmagazine.com/things-to-do/weekend/', 'Boston magazine', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). Modified Dec. 28. Pigeons Playing Ping Pong and Govt Mule Dec. 31, PBR Jan. 2-3 and price range (summary portion), Disney On Ice and Sisters Christmas Catechism runs.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-boston-events-dec-29-jan-4-src3', 'bd-20261229-boston-events-dec-29-jan-4', 'Events for December 29, 2026', 'https://www.downtownboston.org/event/2026-12-29/', 'Downtown Boston Alliance', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). Nutcracker at Citizens Opera House through Dec. 31.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-boston-events-dec-29-jan-4-src4', 'bd-20261229-boston-events-dec-29-jan-4', 'Free Emancipation Proclamation Concert on New Years Eve', 'https://handelandhaydn.org/free-emancipation-proclamation-concert-on-new-years-eve-traces-emotional-journey-from-bondage-to-freedom/', 'Handel and Haydn Society', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:30:00.000Z', 'Organizer page linked from GoBoston; details as listed by GoBoston (not opened separately). Editor: confirm time.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261229-boston-events-dec-29-jan-4-ev1', 'bd-20261229-boston-events-dec-29-jan-4', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Daily Boston Events list. Replaces bd-20261228-boston-events-dec-28-jan-3: reject that draft in /admin if not live. Left out: City Winery shows (earlier address conflict), events with no printed price, MeetBoston listings (its article covered Dec. 25-27). PHOTO: public-domain (PD-1923) status read on a Commons mirror; confirm the Special:FilePath address loads. Not used in any earlier content or seed file. LIVE-SITE CHECK: bostondaily.us could not be opened from this run (all six section pages refused: the fetch permission went unanswered), so the repeat check used every file in content/.', '2026-12-30T03:30:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261229-howto-bps-registration', 'boston-public-schools-registration-2027-2028-documents-proof-of-residency-welcome-centers-phone-numbers-how-to', 'newsroom', 'feature', 'boston-how-to', 'EDITORIAL_REVIEW', 0, 'Boston How-To: Registering Your Child for Boston Public Schools, From Proof of Residency to Welcome Center Hours', 'Priority registration for the next school year usually opens in early January. Here are the documents, addresses, phone numbers and assignment rules BPS lists.', 'Boston Public Schools usually opens its first, priority round of registration for the next school year in early January, and that round is when most families of children entering K0, K1, K2 and grades 6, 7 and 9 sign up. BPS had not posted dates for the **2027-2028** school year on the registration pages Boston Daily could read on Tuesday, Dec. 29, so check [bostonpublicschools.org/register](https://district.bostonpublicschools.org/register) or call before you go. Here is what the district''s pages say about how it works.

## Who is eligible for which grade

In the most recent posted cycle, BPS required children to be 3 by Sept. 1 for K0, 4 for K1 and 5 for K2, and 6 by Sept. 1 for Grade 1, with no waivers, according to its registration page and FAQ. Confirm the cutoff for 2027-28 when BPS posts it.

## What to bring

According to BPS''s registration checklist:

- the child''s original birth certificate, I-94 form or passport (a passport needs a BPS Parent Affidavit);
- an up-to-date immunization record and a physical exam record from the last year;
- a photo ID for the parent or guardian;
- **two proofs of Boston residency from different categories,** such as a utility bill (not water or cell phone) or bank statement from the last 60 days, a property tax bill from the last year, a pay stub from the last 60 days, a current lease, Section 8 agreement or BPS Landlord Affidavit, or a recent letter from an agency such as DOR, DTA or Social Security;
- a copy of any IEP.

Families living in a shelter can register under the federal McKinney-Vento law with a letter from shelter staff, BPS says.

## How to register

Pre-register online through the district''s student system, then finish with a registration specialist by appointment (virtual or in person) or by walking into a Welcome Center. Pre-registration alone does not complete registration.

## Welcome Centers

- **Roxbury:** 2300 Washington St. (Bolling Building), (617) 635-9010
- **Dorchester:** 1216 Dorchester Ave., (617) 635-8015
- **Roslindale:** 515 Hyde Park Ave., (617) 635-8040
- **East Boston** (part time): 312 Border St., (617) 635-9597

BPS lists hours of 9 a.m. to 5 p.m. on Monday, Tuesday, Thursday and Friday and noon to 5 p.m. on Wednesday at the full-time centers. Centers are closed on Thursday, Dec. 31, and Friday, Jan. 1.

## How seats are assigned

Your home address determines a list of schools you can choose from. Assignments are made when each round closes, not first come, first served, using any sibling or other priority, a random number, open seats and the order of your choices, BPS says. Every K2 child is guaranteed a seat, though not always at a chosen school; K0 and K1 seats are limited. BPS encourages families to rank every school on their list.

## Transfers

For the current 2026-27 year, the K0-K2 transfer period runs through **Sunday, Jan. 31, 2027**, according to the transfer page; the window for grades 1 to 12 ended Nov. 30. Transfers require a visit to a Welcome Center with photo ID and are not guaranteed.

## Who to call

Registration hotline **(617) 635-9046**; Welcome Centers **(617) 635-9010**; BPS Helpline **(617) 635-8873**; email welcomeservices@bostonpublicschools.org.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Administration_Building_-_403002002_-_City_of_Boston_Archives.jpg?width=1280', 'The Boston School Committee''s Administration Building at 15 Beacon St., Oct. 17, 1924 (historical file photo). Photo: Frank B. Conlin, City of Boston Archives, via Wikimedia Commons (File:Administration_Building_-_403002002_-_City_of_Boston_Archives.jpg), public domain.', 'public_domain', 'newsroom', 'content/2026-12-29-local.sql', 7, 0, 'newsroom-assistant', '2026-12-30T03:30:00.000Z', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-howto-bps-registration-src1', 'bd-20261229-howto-bps-registration', 'Registration', 'https://district.bostonpublicschools.org/register', 'Boston Public Schools', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). Stored copy; no last-updated date shown; describes the 2025-26 cycle. Age cutoffs, document checklist, residency proofs, pre-registration, registration hotline (617) 635-9046.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-howto-bps-registration-src2', 'bd-20261229-howto-bps-registration', 'Welcome Centers', 'https://district.bostonpublicschools.org/Page/6539', 'Boston Public Schools', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). Addresses, phones, hours and Dec. 31/Jan. 1 closures (year not printed).', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-howto-bps-registration-src3', 'bd-20261229-howto-bps-registration', 'Frequently Asked Questions', 'https://district.bostonpublicschools.org/Page/6489', 'Boston Public Schools', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). No Grade 1 waivers, landlord affidavit, McKinney-Vento, assignment algorithm, K2 guarantee, K0/K1 limits, welcomeservices email.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-howto-bps-registration-src4', 'bd-20261229-howto-bps-registration', 'Contact BPS Welcome Services', 'https://district.bostonpublicschools.org/Page/8895', 'Boston Public Schools', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). 617-635-9010 and Helpline 617-635-8873.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-howto-bps-registration-src5', 'bd-20261229-howto-bps-registration', 'Transferring schools', 'https://www.bostonpublicschools.org/enrollment/welcome-services/transferring-schools', 'Boston Public Schools', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:30:00.000Z', 'Opened and read on 2026-12-29 (ET). 2026-27 transfer periods: grades 1-12 ended Nov. 30, 2026; K0-K2 through Jan. 31, 2027.', 'newsroom-assistant', '2026-12-30T03:30:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261229-howto-bps-registration-ev1', 'bd-20261229-howto-bps-registration', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Tuesday Boston How-To. grep of content/ found no earlier story on BPS registration. The BPS pages read show no 2027-28 dates; the story says so and does not guess them. Discover BPS now redirects to a new "Great Starts" site that was not opened. Editor: check for 2027-28 dates and current Welcome Center hours before publishing. PHOTO: public-domain status read on a Commons mirror; confirm the Special:FilePath address loads. Not used in any earlier content or seed file. LIVE-SITE CHECK: bostondaily.us could not be opened from this run (all six section pages refused: the fetch permission went unanswered), so the repeat check used every file in content/.', '2026-12-30T03:30:00.000Z');
