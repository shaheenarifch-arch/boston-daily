-- Local sub-section drafts for 2026-12-25 (Friday): Boston Events (daily) and Boston How-To (Tuesday and Friday).
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- bd-20261225-boston-events-dec-25-31 replaces bd-20261224-boston-events-dec-24-30.
-- LIVE-SITE CHECK: bostondaily.us could not be opened from this run. The repeat check used every file in content/.
-- PHOTOS: commons.wikimedia.org could not be opened from this run; see each story_events note. Neither file appears in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261225-boston-events-dec-25-31', 'whats-on-in-boston-december-25-to-31-2026-first-night-50th-new-years-eve-fireworks-snowport-celtics', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'What''s on in Boston, Friday, Dec. 25 to Thursday, Dec. 31: First Night Turns 50, Two Fireworks Shows and the Last Holiday-Market Weekend', 'New this week: the free First Night Boston schedule for Thursday, Dec. 31, from Frog Pond skating shows to the midnight harbor fireworks, plus New Year''s Eve concerts and the final days of Snowport and SoWa.', '**Weather first:** rain ends on Friday, Dec. 25, and the weekend looks dry, but forecasters expect a coastal storm with rain and wind on Monday, Dec. 28. Many venues are closed on Christmas Day. Times and prices change, so check with each organizer before you go.

New in this week''s list: First Night Boston and New Year''s Eve plans. For the Pops'' Muppet Christmas Carol (Dec. 27 and 28), the Nutcracker and BCYF vacation-week programs, see the Dec. 24 list.

## Free

- **First Night Boston, 50th edition,** Thursday, Dec. 31, from about 10 a.m. into the night at Copley Square, Boston Common, the Rose Kennedy Greenway, Long Wharf, City Hall Plaza, the Boston Public Library, Old South Church and Trinity Church. Free; indoor shows can fill up and are first come, first served. Highlights:
  - Frog Pond skating shows on Boston Common at 3 p.m. and 5:30 p.m.
  - A procession from Copley Square to Boston Common at about 6 p.m.
  - Fireworks over Boston Common at 7 p.m.
  - Fireworks over Boston Harbor at midnight.
  - Ice sculptures in Copley Square.
- **Waterfront Ice Sculpture Stroll,** Boston Harborwalk, Thursday, Dec. 31, 1 to 5 p.m. Free.
- **Free New Year''s Eve bingo,** Miracle of Science Bar + Grill, Cambridge, Thursday, Dec. 31, from 7 p.m. Free.
- **Free T on New Year''s Eve:** the MBTA lists subway, bus, ferry and The RIDE service as free from 8 p.m. on Thursday, Dec. 31, to the end of service.

## Holiday and seasonal

- **Holiday Market at Snowport,** 100 Seaport Blvd., Seaport, Saturday, Dec. 26, 10 a.m. to 9 p.m., and Sunday, Dec. 27, 10 a.m. to 8 p.m., its last day. Free to enter; a weekend fast pass is $15 for adults.
- **SoWa Christmas Market,** 550 Harrison Ave., South End, Saturday, Dec. 26, 10 a.m. to 10 p.m., and Sunday, Dec. 27, 10 a.m. to 7 p.m., its last day. $10; children 12 and under free.
- **ZooLights,** Stone Zoo, Stoneham, 4 to 9:30 p.m. (last entry 8:30 p.m.), through Sunday, Jan. 3; closed Christmas Day. Date-based tickets.

## Family

- **Happy Noon Year,** Boston Children''s Museum, Fort Point, Thursday, Dec. 31, 9:30 a.m. to 3:30 p.m. Listed at $24.

## Ticketed and sports

- **Celtics vs. Miami Heat,** TD Garden, Friday, Dec. 25, 2:30 p.m., on ABC and ESPN.
- **Wasabi Fenway Bowl,** Pitt vs. James Madison, Fenway Park, Saturday, Dec. 26.
- **New Year''s Eve with Samara Joy and the Boston Pops,** Symphony Hall, Back Bay, Thursday, Dec. 31, 8 to 11 p.m.
- **Gov''t Mule & Friends,** MGM Music Hall at Fenway, Thursday, Dec. 31, 8 p.m.
- **Azure NYE,** SoWa Power Station, South End, Thursday, Dec. 31, 8 p.m. to 2 a.m. Listed at $119.99 to $161.89.

Listings come from Meet Boston, Boston Newsroom, The Boston Report, Secret Boston and NBC Boston. Prices are as listed and can change.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Ice_sculpture_Copley_Square_Boston.jpg?width=1280', 'An ice sculpture in Copley Square (file photo). Photo: Wikimedia Commons (File:Ice_sculpture_Copley_Square_Boston.jpg). Editor: confirm author and licence on the file page.', 'licensed', 'newsroom', 'content/2026-12-25-local.sql', 7, 0, 'newsroom-assistant', '2026-12-25T11:00:00.000Z', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-boston-events-dec-25-31-src1', 'bd-20261225-boston-events-dec-25-31', 'First Night Boston 2027', 'https://www.meetboston.com/event/first-night-boston-2027/93896/', 'Meet Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-25T11:00:00.000Z', 'Opened and read on 2026-12-25 (stored copy Dec. 24; only the summary text was readable). Source of free admission, first-come indoor shows, City Hall Plaza, the 7 p.m. Common fireworks, the midnight harbor fireworks and the Frog Pond show times.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-boston-events-dec-25-31-src2', 'bd-20261225-boston-events-dec-25-31', 'Boston''s Free First Night Returns for 50th Anniversary With Fireworks, Ice Sculptures, Live Music', 'https://bostonnewsroom.com/2026/12/23/bostons-free-first-night-returns-for-50th-anniversary-with-fireworks-ice-sculptures-live-music/', 'Boston Newsroom', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-25T11:00:00.000Z', 'Opened and read on 2026-12-25. Dec. 23, 2026. Source of the 50th edition, the venues, Copley Square ice sculptures, the 7 p.m. fireworks and the free MBTA service from 8 p.m.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-boston-events-dec-25-31-src3', 'bd-20261225-boston-events-dec-25-31', 'Boston Holiday Events 2026: Every Date in One Place', 'https://thebostonreport.com/boston-news/boston-holiday-events-2026/', 'The Boston Report', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-25T11:00:00.000Z', 'Opened and read on 2026-12-25 (modified Dec. 24, 2026). Source of the 6 p.m. procession, Snowport and SoWa hours and prices, ZooLights hours and the Christmas Day closures.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-boston-events-dec-25-31-src4', 'bd-20261225-boston-events-dec-25-31', 'Boston New Year''s Eve 2026: 170 plans', 'https://secretboston.co/boston-new-years-eve/', 'Secret Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-25T11:00:00.000Z', 'Opened and read on 2026-12-25 (stored copy Dec. 24; only part of the page was readable verbatim). Source of the Harborwalk ice sculpture stroll, Miracle of Science bingo, Samara Joy and the Pops, Gov''t Mule, Azure NYE and Happy Noon Year. Items seen only in a summary were left out.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-boston-events-dec-25-31-src5', 'bd-20261225-boston-events-dec-25-31', 'NBA Christmas Day schedule 2026: Games, times, teams and how to watch', 'https://www.nbcboston.com/nba/nba-christmas-schedule-2026-games-times-teams-watch/4064993/', 'NBC Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-25T11:00:00.000Z', 'Read for the Dec. 25 evening package (bd-20261225-celtics-heat-christmas-preview); source of the 2:30 p.m. tip and ABC/ESPN. Not reopened in this run.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261225-boston-events-dec-25-31-ev1', 'bd-20261225-boston-events-dec-25-31', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Replaces the Dec. 24-30 events list (bd-20261224-boston-events-dec-24-30): reject it in /admin if it is not live. Leads with what is new (First Night and New Year''s Eve) and points readers to the Dec. 24 list for the items it already had. The Boston Calendar''s First Night schedule was left out because it repeats the 2025-26 schedule. Secret Boston lists 170 plans; only items read verbatim are included, and many listings have no price. No Bruins home game in the window was found in any source opened in this run. LIVE-SITE CHECK: bostondaily.us could not be opened from this run (all six section pages refused), so the repeat check used every file in content/. commons.wikimedia.org could not be opened from this run (every file page refused), so the photo was not viewed; the Special:FilePath address is built from a file name found in Commons search results. Editor: confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.', '2026-12-25T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261225-howto-holiday-recycling', 'boston-how-to-recycle-after-holidays-boxes-wrapping-paper-string-lights-batteries-foam', 'newsroom', 'feature', 'boston-how-to', 'EDITORIAL_REVIEW', 0, 'Boston How-To: Recycling After the Holidays, From Boxes and Wrapping Paper to String Lights and Batteries', 'Flatten boxes and keep them under 3 feet, skip the foam and plastic bags, and keep string lights and rechargeable batteries out of the blue cart. Here is what goes where.', 'Holiday boxes and wrapping pile up fast after Christmas. Here is what Boston''s curbside recycling takes, what it does not, and where the rest goes. For Christmas tree pickup and the holiday trash schedule, see Boston Daily''s Dec. 11 guide.

## Who gets curbside recycling

The city collects recycling at the curb from buildings with fewer than seven units, on the same day as trash. Recycling is single stream: everything goes loose in one cart, not in bags. Clear recycling bags are allowed only in Back Bay and Bay Village, Beacon Hill, Chinatown, the Leather District, the Financial District, the Fenway, the North End and the South End.

Put recycling out after 5 p.m. the night before your pickup day and by 6 a.m. on the day. Putting it out earlier can get you a fine. Everything must fit with the lid closed.

## Boxes and paper

- **Cardboard:** flatten every box. Extra cardboard can go next to the cart, bundled and tied, with no piece longer than 3 feet. Cut down very large boxes, take out any foam or plastic, and don''t use boxes in place of a recycling bin.
- **Paper:** clean, dry paper goes in, including mail, paper bags and catalogs.
- **Gift bags:** recyclable once you cut off string handles, unless they have foil, glitter or metallic ink, according to MassDEP.
- **Greeting cards:** recyclable unless they have foil, glitter or metallic ink. Cards with sound chips hold button batteries and go in neither the cart nor the trash.
- **Wrapping paper, tissue paper, ribbons and bows:** MassDEP says these go in the trash unless you reuse them. Boston''s recycling page does not list wrapping paper as accepted.

## What stays out of the blue cart

- **Plastic bags, bubble wrap and plastic-padded mailers:** return them to a store drop-off bin. Bags tangle the sorting machines.
- **Foam (Styrofoam) and packing peanuts:** trash.
- **String lights, cords and hoses:** they wrap around equipment. Check for a holiday or e-waste collection near you, or put dead lights in the trash.
- **Electronics:** book a special item pickup or bring them to a city Zero Waste Day.
- **Black plastic, bottle caps and small items under 2 inches:** trash.
- **Wreaths:** trash, because of the wire frame.

## Batteries

Boston''s recycling page says ordinary alkaline batteries (AA, AAA, C, D and 9-volt) can go in the regular trash. Rechargeable lithium-ion and nickel-cadmium batteries, lithium primary batteries and lead-acid batteries are hazardous: tape the ends and bring them to a retailer that takes them or to a Zero Waste Day. Sources differ on button batteries: Boston''s page lists them with trash, while MassDEP says they should go in neither the trash nor recycling because they can start fires. When in doubt, tape them and take them to a drop-off.

## Need a cart or have a question?

Homes in buildings with six units or fewer can get a free 65-gallon blue recycling cart; renters can request one too, and broken or stolen carts can be replaced. Request one at [boston.gov/trash-and-recycling/recycling](https://www.boston.gov/trash-and-recycling/recycling) or call 311 at 617-635-4500. To check what goes where, use [RecycleSmart MA](https://recyclesmartma.org/).', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Recyclables.JPG?width=1280', 'Sorted recyclables (file photo). Photo: Wikimedia Commons (File:Recyclables.JPG). Editor: confirm author and licence on the file page.', 'licensed', 'newsroom', 'content/2026-12-25-local.sql', 7, 0, 'newsroom-assistant', '2026-12-25T11:00:00.000Z', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-howto-holiday-recycling-src1', 'bd-20261225-howto-holiday-recycling', 'Recycling', 'https://www.boston.gov/trash-and-recycling/recycling', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-25T11:00:00.000Z', 'Opened and read on 2026-12-25. Page last updated Dec. 5, 2026. Source of who gets curbside service, set-out times, clear-bag neighborhoods, cardboard rules, what stays out, batteries, carts and the 311 number.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261225-howto-holiday-recycling-src2', 'bd-20261225-howto-holiday-recycling', 'Recycle Smart This Holiday Season!', 'https://www.mass.gov/doc/holiday-recycling-tips/download', 'MassDEP', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-25T11:00:00.000Z', 'Opened and read on 2026-12-25 (no printed date). Source of the rules for gift bags, cards, wrapping paper, ribbons, bubble wrap, packing peanuts, string lights, wreaths and the button-battery warning.', 'newsroom-assistant', '2026-12-25T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261225-howto-holiday-recycling-ev1', 'bd-20261225-howto-holiday-recycling', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Friday Boston How-To. grep of content/ found no earlier recycling guide; it links to bd-20261211-howto-holiday-trash-tree-pickup for tree pickup instead of repeating it. The two sources disagree on button batteries, and the story says so. LIVE-SITE CHECK: bostondaily.us could not be opened from this run (all six section pages refused), so the repeat check used every file in content/. commons.wikimedia.org could not be opened from this run (every file page refused), so the photo was not viewed; the Special:FilePath address is built from a file name found in Commons search results. Editor: confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.', '2026-12-25T11:00:00.000Z');
