-- Local sub-section drafts for 2026-12-15 (Tuesday): Boston Events and Boston How-To (Tuesday rotation).
-- Replaces the Dec. 14-20 events list (bd-20261214-boston-events-dec-14-20).
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Weekdays and dates are written out. This package adds no product images or ads.
-- PHOTOS: no image URL or file name repeats anything in content/ or seed/. Commons file pages could not be opened on this run, so authors and licences are NOT verified and image URLs were built from file names (MD5 path), not loaded.
-- hero_image_rights is therefore left NULL on every story. The approval check blocks publishing until the editor confirms the licence, completes the credit and sets the rights value.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-boston-events-dec-15-21', 'whats-on-in-boston-december-15-to-21-2026-tea-party-anniversary-lantern-parade', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'What''s on in Boston, Tuesday, Dec. 15 to Monday, Dec. 21: Tea Party anniversary, Somerville''s lantern parade and a free Gardner night', 'Free museum admission on Wednesday, Dec. 16, a handmade lantern walk on Thursday, Dec. 17, and the last shows of the ''Urban Nutcracker.''', 'The 253rd anniversary of the Boston Tea Party leads the list for Tuesday, Dec. 15, through Monday, Dec. 21. The Tea Party Ships & Museum is free on Wednesday, Dec. 16, and Old South Meeting House stages its reenactment that evening. Somerville holds its lantern parade on Thursday, Dec. 17.

Times and prices can change, so check with each organizer before you go.

## Free

- **Boston Tea Party anniversary**, Boston Tea Party Ships & Museum, Wednesday, Dec. 16, 10 a.m. to 4 p.m. Museum admission is free. Free tea-toss tickets are given out in person only, Axios Boston reported.
- **Lantern-making workshop**, Somerville Public Library, Central Branch, Wednesday, Dec. 16, 5:30 to 7:30 p.m. Free, with materials provided, according to Axios Boston.
- **Somerville Lantern Parade**, Community Path at Cedar Street, Somerville, Thursday, Dec. 17, 6 to 7:30 p.m. Free. Friday, Dec. 18, is the rain or snow date.
- **Free Thursday night at the Isabella Stewart Gardner Museum**, 25 Evans Way, Thursday, Dec. 17, 5 to 9 p.m. Timed-entry reservations open on Tuesday, Dec. 15, at 10 a.m., Axios Boston reported.
- **Winter exhibitions opening reception**, Boston City Hall, 1 City Hall Square, Thursday, Dec. 17, 5 to 7 p.m. Free, the City of Boston lists.
- **Icelandic Book Flood reading party**, Porter Square Books: Boston Edition, Seaport, Thursday, Dec. 17, 6 to 8 p.m. The reading party is free. Book-swap tickets are no longer on sale.

## Holiday and seasonal

- **Tea Party reenactment**, Old South Meeting House, 310 Washington St., Wednesday, Dec. 16, at 6:15 p.m. Tickets are $40 to $45 for nonmembers, according to Axios Boston.
- **SoWa Christmas Market**, SoWa Power Station, Friday, Dec. 18, 4 to 10 p.m. Admission is $10, and free for children 12 and under.
- **Midwinter Revels: American Crossroads**, Sanders Theatre, Cambridge, Friday, Dec. 18, at 7 p.m. Tickets are $47 to $107. More shows run through Monday, Dec. 28.
- **Anthony Williams'' "Urban Nutcracker,"** Shubert Theatre. The final shows are on Sunday, Dec. 20, at 1 and 5:30 p.m. Tickets start at $29, the Boch Center lists.

## Music and games

- **Wintery Songs in Eleventy Part Harmony**, Club Passim, Cambridge, Tuesday, Dec. 15, through Thursday, Dec. 17, at 7 p.m. Tickets are $40, Axios Boston reported.
- **Boston Fleet vs. Montreal Victoire**, Agganis Arena, Wednesday, Dec. 16, at 7 p.m. Check the team for ticket prices.

At TD Garden, the Bruins host Florida on Tuesday, Dec. 15, and St. Louis on Thursday, Dec. 17, both at 7 p.m., and Philadelphia on Sunday, Dec. 20, at 1 p.m. The Celtics host Washington on Wednesday, Dec. 16, at 7 p.m., Utah on Friday, Dec. 18, at 7:30 p.m., and Detroit on Sunday, Dec. 20, at 8 p.m. Tickets are required.

We found no listing for Monday, Dec. 21, that we could confirm.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/0/01/Old_South_Meetinghouse_BW.jpg', 'Old South Meeting House in Boston, where colonists met before the 1773 Tea Party (file photo). Photo: via Wikimedia Commons (File:Old_South_Meetinghouse_BW.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15-local.sql', 7, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-boston-events-dec-15-21-src1', 'bd-20261215-boston-events-dec-15-21', 'Boston events Dec. 14-18: Holiday Pops, Celtics and lantern parade', 'https://www.axios.com/local/boston/2026/12/14/boston-events-guide-december-14-18-2026', 'Axios Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026. Source of Tea Party museum and reenactment, lantern workshop and parade, Gardner night, book flood, SoWa, Revels, Passim and Fleet listings.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-boston-events-dec-15-21-src2', 'bd-20261215-boston-events-dec-15-21', 'Events', 'https://www.boston.gov/events', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Source of the City Hall reception.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-boston-events-dec-15-21-ev1', 'bd-20261215-boston-events-dec-15-21', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from listings opened on 2026-12-15 (Axios Boston, City of Boston). TD Garden games and Urban Nutcracker dates carried over from pages the desk opened on 2026-12-14 (tdgarden.com/events, Boch Center). Left out: Harvard Square Holiday Fair (listings disagree on place and dates), Holidays on the Square at Copley (implausible hours on city page), Speedway stroll (dates differ). No confirmed listing found for Monday, Dec. 21.', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-boston-events-dec-15-21-src3', 'bd-20261215-boston-events-dec-15-21', 'TD Garden upcoming events', 'https://www.tdgarden.com/events', 'TD Garden', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read by the desk on 2026-12-14, not reopened on 2026-12-15. Source of game dates and times.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-boston-events-dec-15-21-src4', 'bd-20261215-boston-events-dec-15-21', 'Urban Nutcracker', 'https://www.bochcenter.org/urbannutcracker', 'Boch Center', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read by the desk on 2026-12-14, not reopened on 2026-12-15. Source of Dec. 17-20 performance times, Shubert Theatre, tickets from $29.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-howto-heating-help', 'boston-how-to-heating-help-heap-2026-2027-income-limits-680-oil-relief', 'newsroom', 'feature', 'boston-how-to', 'EDITORIAL_REVIEW', 0, 'Boston How-To: Getting help with heating bills this winter, including the new $680 oil benefit', 'Renters can apply, even if heat is included in the rent. Income limits for 2026-27, what to gather, and who to call.', 'Massachusetts helps households pay for heat through the Home Energy Assistance Program, known as HEAP. This season it covers heating costs from Nov. 1, 2026, to April 30, 2027. The state has also opened a separate, one-time benefit for middle-income homes that heat with oil.

Applying is free. The state warns that anyone charging an "application fee" is running a scam.

## Who qualifies for HEAP

Homeowners and renters can apply, including renters whose heat is included in the rent. You do not need to be behind on bills or on public assistance. Gross yearly household income can be no higher than:

- **1 person:** $53,585
- **2 people:** $70,073
- **3 people:** $86,561
- **4 people:** $103,049
- **5 people:** $119,536
- **6 people:** $136,024

Not all income counts, so the state suggests confirming with your local agency.

## What you get

Benefits this season range from $600 to $1,450, the governor''s office said on Thursday, Dec. 3. The money goes straight to your heating company. It can be used for oil, natural gas, electricity, propane, kerosene and wood.

## How to apply

1. Apply online at [toapply.org/MassLIHEAP](https://www.toapply.org/MassLIHEAP), in person at your local agency, or by mail.
2. First-time applicants also need an intake appointment.
3. To find your agency, call the Cold Relief Heatline at **800-632-8175**.

You must apply again each year.

## What to gather

- Photo ID for the head of household
- A list of everyone in the home
- A heating bill, or the company name and account number
- A lease or mortgage statement
- Proof of income for the 30 days before you apply

## If you earn too much for HEAP and heat with oil

A new benefit pays up to **$680**, once, to households that use No. 2 heating oil. Income must fall within these ranges:

- **1 person:** $53,586 to just under $89,308
- **2 people:** $70,074 to just under $116,788
- **3 people:** $86,562 to just under $144,268
- **4 people:** $103,050 to just under $171,749

Help is available until April 30, 2027, or until the money runs out. Apply through the same local agencies, or start at [mass.gov/HeatingHelp](https://www.mass.gov/HeatingHelp).

## Other help

The HEAP application also opens the door to HEARTWAP, which repairs or replaces broken heating systems, and to the state''s weatherization program. For help with housing costs, call Mass 211 at 877-211-6277, 24 hours a day.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/7/75/Arlex_heating_oil_delivery_truck_-_Arlington,_MA.jpg', 'A heating oil delivery truck in Arlington, Massachusetts (file photo). Photo: via Wikimedia Commons (File:Arlex_heating_oil_delivery_truck_-_Arlington,_MA.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15-local.sql', 7, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-howto-heating-help-src1', 'bd-20261215-howto-heating-help', 'Learn about Home Energy Assistance - HEAP', 'https://www.mass.gov/info-details/learn-about-home-energy-assistance-heap', 'Commonwealth of Massachusetts', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Source of FY 2027 income limits, season dates, how to apply, documents, scam warning, Heatline and 211 numbers, HEARTWAP and weatherization.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-howto-heating-help-src2', 'bd-20261215-howto-heating-help', 'Governor Healey Announces Applications Now Open for New Middle-Income Heating Oil Relief', 'https://www.mass.gov/news/governor-healey-announces-applications-now-open-for-new-middle-income-heating-oil-relief', 'Office of the Governor of Massachusetts', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dated Dec. 3, 2026. Source of the $680 benefit, its income ranges and deadline, and the $600 to $1,450 HEAP range.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-howto-heating-help-ev1', 'bd-20261215-howto-heating-help', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Tuesday rotation. Built only from two mass.gov pages opened and read. Utility shutoff rules were not on those pages, so none are stated.', '2026-12-15T11:00:00.000Z');
