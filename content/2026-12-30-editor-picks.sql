-- Eight stories the editor asked for on 2026-12-29 (10:28 PM ET) for Wednesday, Dec. 30, 2026, from the Boston-area Google Trends list and local news.
-- Each loads once into EDITORIAL_REVIEW; the editor publishes from the console. Nothing here publishes on its own.
-- Photos: Wikimedia Commons, licences read from the file records on 2026-12-29. None is used on another story.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-noreaster-outages', 'massachusetts-power-outages-after-noreaster-december-30-2026-national-grid-timeline-north-shore-warming-centers', 'newsroom', 'news_story', 'local', 'EDITORIAL_REVIEW', 0, 'Tens of Thousands Still Without Power After Nor''easter as National Grid Aims for New Year''s Eve', 'The state counted 72,549 customers out late Tuesday afternoon. The Merrimack Valley and North Shore were hit hardest, and some isolated repairs could take longer.', 'Tens of thousands of Massachusetts homes and businesses were still without power late Tuesday, a day after a nor''easter brought down trees and lines across the eastern part of the state.

The Massachusetts Emergency Management Agency counted 72,549 customers out at 4:30 p.m. on Tuesday, Dec. 29, down from 94,645 that morning. More than 160,000 lost power at the height of Monday''s storm.

## When the power could be back

National Grid laid out its targets on Tuesday, according to published reports:

- **Tuesday:** about half of its affected customers were back by the afternoon, with another 25 percent expected by the evening.
- **Wednesday, Dec. 30:** another 15 percent.
- **Before New Year''s Eve:** everyone else, although some isolated outages could last longer.

"So our goal right now is we want everyone to enjoy New Year''s Eve with their lights on," said Shaun Vacher, the company''s vice president of electric operations for New England.

State officials were more cautious. MEMA director Dawn Brantley said the utilities had not given the state restoration estimates.

Eversource said it had restored more than 78,400 customers and had about 8,500 still out on Tuesday. It was moving crews from western Massachusetts to Greater Boston and MetroWest.

## Where it is worst

National Grid named the Merrimack Valley and the North Shore as the hardest-hit areas. On Tuesday morning nearly every customer in Topsfield, Boxford and Newbury was out. About 94 percent of Newburyport had no power, and Ipswich and Georgetown reported townwide outages.

The National Weather Service recorded an 88 mph gust in Wellfleet. In Merrimac, a tree destroyed a home and displaced a family. In Ipswich, five people who depend on oxygen equipment were taken to the hospital after the power failed.

## Places to warm up and charge

These sites were listed as open on Tuesday. Call your town before you go, because hours can change.

- **Georgetown:** Perley School, 51 North St.
- **Newburyport:** Salvation Army, 40 Water St., and Pita Hall on Plum Island
- **North Andover:** Stevens Memorial Library, 345 Main St., and the Senior Center, 481 Sutton St.
- **Newbury:** the police station, for warming and charging only
- **North Reading:** the Police Department''s training and community room

## Stay safe

- Keep at least 35 feet from any downed wire and treat it as live. If a wire falls on your car, stay inside and call 911.
- Run generators outdoors only, away from doors and windows.
- Do not drive through standing water. The Weather Service said river flooding remains a concern for several days.
- Report National Grid outages at 800-465-1212, not through 911.

This story will be updated as new counts are released.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Newburyport,_Massachusetts.jpg?width=1280', 'Downtown Newburyport, where about 94 percent of customers lost power (file photo, September 2026). Photo: Quintin Soloviev / Wikimedia Commons, CC BY 4.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 9, 1, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src1', 'bd-20261230-noreaster-outages', 'When will power return in Massachusetts? MEMA says there''s no timeline', 'https://www.yahoo.com/news/weather-news/articles/power-return-massachusetts-mema-says-213425149.html', 'Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '72,549 out at 4:30 p.m.; 94,645 at 10:30 a.m.; Brantley: no utility estimates.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src2', 'bd-20261230-noreaster-outages', 'When will power be fully restored in Mass.? National Grid outlines timeline for repairs', 'https://www.yahoo.com/news/weather-news/articles/power-fully-restored-mass-national-185734604.html', 'Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '25%/15%/before New Year''s Eve targets; Vacher quote.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src3', 'bd-20261230-noreaster-outages', 'Eversource restores power to nearly 80,000 Massachusetts customers following nor''easter', 'https://www.yahoo.com/news/weather-news/articles/eversource-restores-power-nearly-80-213423190.html', 'WWLP', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '78,400 restored; about 8,500 out; crews redirected.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src4', 'bd-20261230-noreaster-outages', 'Thousands still without power after Nor''easter rips through Massachusetts', 'https://www.wgbh.org/news/local/2026-12-29/thousands-still-without-power-after-noreaster-rips-through-massachusetts', 'GBH News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '160,000 total; hardest-hit areas.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src5', 'bd-20261230-noreaster-outages', 'North Shore Police and Fire Departments Work to Ensure Public Safety in Wake of Powerful Storm', 'https://news.jgpr.net/2026/12/29/north-shore-police-and-fire-departments-work-to-ensure-public-safety-in-wake-of-powerful-storm/', 'JGPR, for local police and fire departments', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:40:00.000Z', 'Warming sites, Merrimac and Ipswich incidents, safety advice, outage number.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src6', 'bd-20261230-noreaster-outages', 'Nor''easter aftermath (live updates)', 'https://www.boston25news.com/news/local/storm-aftermath-live-updates-mass-cleans-up-after-noreaster-leaves-widespread-damage-outages/2K2FMEH2QRHRRDCKWZWT6IMJGE/', 'Boston 25 News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '88 mph gust in Wellfleet.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src7', 'bd-20261230-noreaster-outages', 'What Boston meteorologists are saying about flooding, impacts as storm moves out', 'https://www.boston.com/weather/local-news/2026/12/29/what-boston-meteorologists-are-saying-about-flooding-impacts-as-storm-moves-out/', 'Boston.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'NWS on river flooding.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src8', 'bd-20261230-noreaster-outages', 'Over 100K without power in Mass. as nor''easter moves out', 'https://www.yahoo.com/news/weather-news/articles/over-100k-without-power-mass-122747184.html', 'Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Topsfield, Boxford and Newbury near 100% out.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-noreaster-outages-src9', 'bd-20261230-noreaster-outages', 'File:Newburyport, Massachusetts.jpg', 'https://commons.wikimedia.org/wiki/File:Newburyport,_Massachusetts.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: Newburyport, Massachusetts.jpg (CC BY 4.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-noreaster-outages-ev1', 'bd-20261230-noreaster-outages', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'BEFORE PUBLISHING: refresh the MEMA count and the National Grid progress; the figures are from Tuesday, 4:30 p.m. Then consider archiving the Dec. 28 storm forecast story.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-records-bill-passes', 'massachusetts-legislature-passes-narrower-public-records-bill-h5758-question-1-healey-10-days', 'newsroom', 'news_story', 'local', 'EDITORIAL_REVIEW', 0, 'Lawmakers Pass a Narrower Records Law Days Before Voters'' Version Takes Effect', 'The House voted 114-30 and the Senate 31-9 to replace much of Question 1. The bill now goes to Gov. Healey.', 'The Massachusetts Legislature on Tuesday passed a narrower version of the public records law that voters approved in November, three days before the voters'' version is due to take effect.

The House voted 114-30 and the Senate 31-9, Boston.com reported. All Republicans in both chambers and several Democrats voted no.

The bill, H.5758, now goes to Gov. Maura Healey, who has 10 days to act. It carries an emergency preamble, so it would take effect as soon as she signs it.

## What would change

Question 1 won almost 86 percent of the vote on Nov. 3. It put the Legislature and the governor''s office under the state public records law from Friday, Jan. 1. The bill would change that in several ways:

- **The Legislature:** the public could ask for 20 listed kinds of records, such as committee votes, testimony, staff salaries, contracts and settlement agreements.
- **The governor:** the governor''s office would stay under the records law.
- **The auditor:** the state auditor could audit only the Legislature''s fiscal functions.
- **Journalists:** a new press shield would protect confidential sources, with an exception for an overriding public interest.

## Who is for it, and who is against it

The ACLU of Massachusetts, Common Cause Massachusetts and the Massachusetts Newspaper Publishers Association back the bill. Geoff Foster of Common Cause told GBH News that naming the records in advance could avoid years of lawsuits over access.

Supporters of Question 1 want a veto. John Griffin of Partners In Democracy MA Action told GBH the bill "lets the Legislature decide what is public and what is not." State Auditor Diana DiZoglio, who led the Question 1 campaign, called it an attack on government accountability.

## What happens next

Healey said in October that she would veto an attempt to weaken the measure. Her office now says only that she will review the bill. Unless she signs it first, Question 1 takes effect on Friday as voters approved it.

GBH reported that the bill must be signed by Jan. 5, when the session ends, to replace Question 1. The dispute over the auditor''s access to legislative records is also before the Supreme Judicial Court.

Do you have a view? The [1st Amendment Page](https://bostondaily.us/section/opinion) is open to readers, or write to [editor@bostondaily.us](mailto:editor@bostondaily.us).', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Massachusetts_House_of_Representatives_01.jpg?width=1280', 'The Massachusetts House chamber at the State House in Boston (file photo, Nov. 8, 2019). Photo: Lëa-Kim Châteauneuf / Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 8, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-records-bill-passes-src1', 'bd-20261230-records-bill-passes', 'Mass. lawmakers pass watered-down version of transparency law approved by voters in November', 'https://www.boston.com/news/politics/2026/12/29/mass-lawmakers-pass-watered-down-version-of-transparency-law-approved-by-voters-in-november/', 'Boston.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Votes 114-30 and 31-9; 10 days; emergency preamble; contents; Healey position.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-records-bill-passes-src2', 'bd-20261230-records-bill-passes', 'In showdown over public records, Mass. Legislature finds unlikely allies', 'https://www.wgbh.org/news/politics/2026-12-29/in-showdown-over-public-records-mass-legislature-finds-unlikely-allies', 'GBH News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Supporters and opponents; Griffin quote; Jan. 5; SJC case.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-records-bill-passes-src3', 'bd-20261230-records-bill-passes', 'H.5758: An Act promoting transparency and public access in state government', 'https://malegislature.gov/Bills/194/H5758', 'Massachusetts Legislature', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:40:00.000Z', 'Bill number and title, as recorded for the Dec. 29 story. Roll calls not re-checked on this page.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-records-bill-passes-src4', 'bd-20261230-records-bill-passes', 'File:Massachusetts House of Representatives 01.jpg', 'https://commons.wikimedia.org/wiki/File:Massachusetts_House_of_Representatives_01.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: Massachusetts House of Representatives 01.jpg (CC BY-SA 4.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-records-bill-passes-ev1', 'bd-20261230-records-bill-passes', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Follow-up to the Dec. 29 draft bd-20261229-question-1-records, written before the votes. Publish this one and reject the older draft if it is still waiting; if the older one is live, keep both. Check overnight whether Healey has acted.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-first-night-guide', 'first-night-boston-2027-copley-square-50th-schedule-fireworks-parade-road-closures-parking-free-mbta', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'First Night Turns 50 and Returns to Copley Square: Times, Fireworks, Street Closures and Free T Rides', 'Boston''s free New Year''s Eve celebration leaves City Hall Plaza after three years. Here is what to know before Thursday.', 'First Night Boston is back in Copley Square on Thursday, Dec. 31, for its 50th anniversary. The free celebration spent the past three years at City Hall Plaza.

## Schedule for Thursday, Dec. 31

- **9 a.m.:** free programming begins
- **3 and 5:30 p.m.:** skating shows at the Boston Common Frog Pond
- **5:45 p.m.:** Mayor Michelle Wu speaks on the Copley Square main stage
- **6 p.m.:** the parade leaves Copley Square for Boston Common
- **7 p.m.:** family fireworks over Boston Common
- **11:40 p.m.:** headliner Couch takes the main stage
- **Midnight:** a fireworks display in Copley Square and another over Boston Harbor at Long Wharf

Performances are free. Indoor venues may fill up, and entry is first come, first served.

## Getting there

The city is urging people to leave the car at home. **The subway, buses, ferries and The RIDE are free after 8 p.m. on Thursday.** Check the MBTA site for last trains.

## Street closures and parking bans

- **Charles Street** is closed to traffic from 5 to 8 p.m. on Thursday.
- **Dartmouth Street** loses parking first, from Wednesday, Dec. 30, to Friday, Jan. 1, between Saint James and Boylston streets.
- **Blagden Street** and **Trinity Place** have parking bans Thursday and Friday.
- **Thursday only:** parking is banned on parts of Arlington, Beacon, Boylston and Charles streets, Charles Street South and Atlantic Avenue.

The parade goes along Dartmouth Street, turns right onto Boylston Street, then left onto Charles Street to the Common.

## Rules and weather

Public drinking, marijuana and drones are not allowed. Police ask anyone who sees something worrying to tell an officer or call 911.

Forecasts call for a mostly sunny Thursday with a high near 40, falling to around freezing or below by midnight. "Dress for the weather, plan ahead for a ride home," said Boston EMS Chief Jim Hooley.

For more, see the city''s [First Night traffic advisory](https://www.boston.gov/news/traffic-advisory-first-night-boston-2027) and [Boston Events](https://bostondaily.us/section/boston-events).', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Boston_Harbor_Fireworks_-_Composite_(21189670832).jpg?width=1280', 'Fireworks over Boston Harbor, a composite of four frames (file photo, Sept. 5, 2015). Photo: Eric Kilby / Wikimedia Commons, CC BY-SA 2.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 7, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src1', 'bd-20261230-first-night-guide', 'Mayor Michelle Wu announces public safety preparations ahead of First Night', 'https://www.boston.gov/news/mayor-michelle-wu-announces-public-safety-preparations-ahead-first-night-0', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:40:00.000Z', 'Copley return, 50th, free MBTA after 8 p.m., rules, Hooley quote.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src2', 'bd-20261230-first-night-guide', 'Traffic Advisory for First Night Boston 2027', 'https://www.boston.gov/news/traffic-advisory-first-night-boston-2027', 'City of Boston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:40:00.000Z', 'Closures, parking bans, parade route.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src3', 'bd-20261230-first-night-guide', 'City Of Boston Prepares For First Night 2027 Celebrations', 'https://wbznewsradio.iheart.com/content/city-of-boston-prepares-for-first-night-2027-celebrations/', 'WBZ NewsRadio', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '9 a.m. start, 6 p.m. parade, 7 p.m. and midnight fireworks.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src4', 'bd-20261230-first-night-guide', 'Mayor Michelle Wu Announces Public Safety Preparations Ahead of First Night 2027', 'https://bytewire.news/mayor-michelle-announces-public-safety-preparations-ahead-first-night/', 'ByteWire News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '5:45 p.m. speech, Couch at 11:40 p.m., two midnight displays.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src5', 'bd-20261230-first-night-guide', 'First Night Boston 2027', 'https://www.bostonvacay.com/events/first-night-boston-2027', 'Boston Vacay', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Frog Pond shows; indoor venue limits.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src6', 'bd-20261230-first-night-guide', 'Boston Snow Showers Wednesday, Sunny New Year''s Ahead', 'https://www.newsminimalist.com/articles/boston-snow-showers-wednesday-sunny-new-years-ahead-d9bfcec6', 'News Minimalist', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Thursday forecast.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-first-night-guide-src7', 'bd-20261230-first-night-guide', 'File:Boston Harbor Fireworks - Composite (21189670832).jpg', 'https://commons.wikimedia.org/wiki/File:Boston_Harbor_Fireworks_-_Composite_(21189670832).jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: Boston Harbor Fireworks - Composite (21189670832).jpg (CC BY-SA 2.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-first-night-guide-ev1', 'bd-20261230-first-night-guide', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Some listings (Meet Boston) still say City Hall Plaza; the city says Copley Square. Overlaps the First Night entry in the Dec. 28 to Jan. 3 events list, which can link here.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-jan-1-laws', 'massachusetts-new-laws-january-1-2027-paid-leave-benefit-medical-debt-bus-lane-cameras-public-records', 'newsroom', 'analysis', 'ma-laws', 'EDITORIAL_REVIEW', 0, 'MA Laws Explained: What Changes in Massachusetts on Jan. 1, 2027', 'Higher paid leave benefits, bus lane camera tickets and a medical debt rule, plus one records law that may not last.', 'Several Massachusetts laws and rules change with the new year. Here are the ones most likely to affect you, and what stays the same.

## Paid leave pays more

The maximum weekly Paid Family and Medical Leave benefit rises to **$1,284.61**, from $1,230.39. If your benefit year began in 2026, your 2026 maximum stays in place until a new benefit year starts.

The total contribution stays at 0.88 percent of eligible wages at employers with 25 or more covered workers. The employer''s share moves from medical leave to family leave. No worker can be charged more than 0.46 percent.

## Cameras start ticketing in bus lanes

MBTA cameras begin issuing real tickets on Jan. 1, after a warning period that began Oct. 1. Bus lane fines run from $25 to $125, and blocking a bus stop costs $100. Our [MA Laws Explained](https://bostondaily.us/section/ma-laws) page covers how to appeal.

## Medical debt and credit reports

A new state rule stops licensed health care providers from reporting medical debt to credit bureaus. It starts in January. According to one published legal guide, debt already on a report is not automatically removed.

## Beacon Hill records, for now

Question 1, the voter-approved law opening records of the Legislature and governor''s office, is set to begin Jan. 1. Lawmakers passed a narrower replacement on Dec. 29. If Gov. Maura Healey signs it, the new version takes over at once.

## A federal Medicaid rule

Under federal law, some adults on MassHealth will have to show 80 hours a month of work, school or volunteering. It applies to the group covered by the Affordable Care Act expansion. If you get a notice, contact MassHealth before you assume your coverage has changed.

## What does not change on Jan. 1

- **Minimum wage:** still $15 an hour, or $6.75 for tipped workers.
- **Move Over Law:** the expanded version starts March 1, 2027.
- **School phone ban:** starts with the 2027-28 school year.
- **Under-14 social media rules:** start Jan. 1, 2028.

*This guide is general information, not legal advice.*', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Massachusetts_State_House_Dome_(6222821759).jpg?width=1280', 'The dome of the Massachusetts State House in Boston (file photo, Sept. 21, 2011). Photo: Tony Hisgett / Wikimedia Commons, CC BY 2.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 7, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-jan-1-laws-src1', 'bd-20261230-jan-1-laws', 'Paid Family and Medical Leave (PFML) overview and benefits', 'https://www.mass.gov/info-details/paid-family-and-medical-leave-pfml-overview-and-benefits', 'Commonwealth of Massachusetts', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:40:00.000Z', '$1,284.61; benefit year rule.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-jan-1-laws-src2', 'bd-20261230-jan-1-laws', 'Massachusetts Paid Family and Medical Leave Changes Require Action Ahead of 2027', 'https://www.morganbrown.com/legal-update/client-alert-massachusetts-paid-family-and-medical-leave-changes-require-action-ahead-of-2027/', 'Morgan, Brown & Joy', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', '0.88% total, employer share shift, 0.46% worker maximum.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-jan-1-laws-src3', 'bd-20261230-jan-1-laws', 'New Massachusetts Laws for 2027: What Changes January 1', 'https://masslegalresources.com/2026/12/16/new-massachusetts-laws-january-1-2027/', 'Mass Legal Resources', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Medical debt rule, camera fines, Medicaid rule, items not changing.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-jan-1-laws-src4', 'bd-20261230-jan-1-laws', 'Mass. lawmakers pass watered-down version of transparency law', 'https://www.boston.com/news/politics/2026/12/29/mass-lawmakers-pass-watered-down-version-of-transparency-law-approved-by-voters-in-november/', 'Boston.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Records bill passed Dec. 29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-jan-1-laws-src5', 'bd-20261230-jan-1-laws', 'Gov. Healey signs bill banning cellphones in Mass. schools, restricting social media', 'https://www.boston25news.com/news/local/gov-healey-signs-bill-banning-cellphones-mass-schools-restricting-social-media/PZ54KG4QTJGO5CRLPU6YNYRNZQ/', 'Boston 25 News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Phone ban fall 2027; social media rules Jan. 1, 2028.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-jan-1-laws-src6', 'bd-20261230-jan-1-laws', 'File:Massachusetts State House Dome (6222821759).jpg', 'https://commons.wikimedia.org/wiki/File:Massachusetts_State_House_Dome_(6222821759).jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: Massachusetts State House Dome (6222821759).jpg (CC BY 2.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-jan-1-laws-ev1', 'bd-20261230-jan-1-laws', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Check whether Healey has signed or vetoed H.5758 before publishing. Medical debt start date is given only as January 2027.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-grid-emergency', 'power-grid-emergency-december-2026-what-it-means-202c-orders-coal-plants-washington-tennessee-indiana-colorado-minnesota', 'newsroom', 'news_story', 'us', 'EDITORIAL_REVIEW', 0, '''Grid Emergency'' Is Trending. It Means Coal Plants Must Stay Ready, Not That a Blackout Is Coming', 'Six federal orders cover plants in five states through March. None of them is in Massachusetts.', 'Searches for "electrical grid" jumped on Tuesday after headlines about a power grid emergency in five states. The orders are real, but they do not announce a blackout.

The U.S. Department of Energy issued six emergency orders between Dec. 11 and Dec. 18. They tell utilities to keep certain coal-fired units available this winter, including some that had been due to close.

## Which plants are covered

- **Washington:** Centralia, Unit 2, from Dec. 12 to March 11
- **Tennessee:** Cumberland, from Dec. 15 to March 14
- **Indiana:** Schahfer, Units 17 and 18, from Dec. 19 to March 18
- **Indiana:** Culley, Unit 2, from Dec. 19 to March 18
- **Colorado:** Craig, Unit 1, from Dec. 26 to March 24
- **Minnesota:** Sherco, Unit 1, from Dec. 31 to March 31

A separate order for Guam, reported on Tuesday, takes effect Jan. 1.

## What the word "emergency" means here

The orders use Section 202(c) of the Federal Power Act, which lets the department require power plants to be available when it sees a risk of shortages. Keeping a plant ready is different from cutting off customers.

Energy Secretary Chris Wright says the policy has prevented blackouts. Critics have questioned keeping older coal plants open. In Tennessee, environmental groups sued the Tennessee Valley Authority in September over its continued operation of the Cumberland plant.

## What it means in Massachusetts

None of the six orders covers a Massachusetts plant. The outages here this week came from Monday''s nor''easter, which knocked down trees and lines. They are not connected to the federal orders.

If your power is out, use your utility''s outage map, and see our [Local](https://bostondaily.us/section/local) page for the latest.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Cumberland_Fossil_Plant-3.jpg?width=1280', 'The Tennessee Valley Authority''s Cumberland Fossil Plant, one of the plants covered by the orders (file photo, March 3, 2010). Photo: TVA Web Team / Wikimedia Commons, CC BY 2.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 5, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-grid-emergency-src1', 'bd-20261230-grid-emergency', '2026 DOE 202(c) Orders', 'https://www.energy.gov/ceser/2026-doe-202c-orders', 'U.S. Department of Energy', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-30T03:40:00.000Z', 'Order numbers, units and dates.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-grid-emergency-src2', 'bd-20261230-grid-emergency', 'US Power Grid Emergency: Which States Are Under DOE Orders?', 'https://allaboutlawyer.com/us-power-grid-emergency-orders/', 'All About Lawyer', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Guam order; meaning of the orders.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-grid-emergency-src3', 'bd-20261230-grid-emergency', 'Power Grid Emergency Declared Across 5 US States as Officials Race to Prevent Blackouts', 'https://www.yahoo.com/news/us/articles/power-grid-emergency-declared-across-191808285.html', 'Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Not a blackout warning.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-grid-emergency-src4', 'bd-20261230-grid-emergency', 'Trump''s Energy Department Throws Coal Plants A Lifeline', 'https://dailycaller.com/2026/12/21/coal-plants-christmas-emergency-orders-chris-wright-sherco-craig-schahfer-culley/', 'Daily Caller', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Plants set to retire; Wright position.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-grid-emergency-src5', 'bd-20261230-grid-emergency', 'Cumberland Steam Plant', 'https://www.gem.wiki/Cumberland_Fossil_Plant', 'Global Energy Monitor', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'September 2026 lawsuit.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-grid-emergency-src6', 'bd-20261230-grid-emergency', 'File:Cumberland Fossil Plant-3.jpg', 'https://commons.wikimedia.org/wiki/File:Cumberland_Fossil_Plant-3.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: Cumberland Fossil Plant-3.jpg (CC BY 2.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-grid-emergency-ev1', 'bd-20261230-grid-emergency', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Trend story from the Boston-area Google Trends list; explains the headlines rather than repeating them.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-davis-green-trade', 'warriors-anthony-davis-trade-draymond-green-kristaps-porzingis-wizards-december-29-2026', 'newsroom', 'news_story', 'nba', 'EDITORIAL_REVIEW', 0, 'Warriors Reportedly Land Anthony Davis and Send Draymond Green, Ex-Celtic Porzingis to Washington', 'ESPN reports Golden State is also giving up Moses Moody and an unprotected 2032 first-round pick. Neither team had confirmed it in early reports.', 'The Golden State Warriors are trading Draymond Green to the Washington Wizards in a deal for Anthony Davis, ESPN''s Shams Charania reported on Tuesday, citing league sources. It was the top search in the Boston area on Tuesday evening.

Washington would also receive Kristaps Porzingis, Moses Moody and an unprotected first-round pick in 2032. Early reports did not include confirmation from either team.

## The deal

- **To Golden State:** Anthony Davis
- **To Washington:** Draymond Green, Kristaps Porzingis, Moses Moody and the 2032 first-round pick

## The Boston connection

Celtics fans know Porzingis well. He was part of Boston''s 2024 championship team, and Washington is where he played before he came here. He has not appeared this season. In November he said he was stepping away from basketball to put his health first.

## What each side gets

Davis, a 10-time All-Star, has averaged 24.2 points and 11.3 rebounds in 27 games this season. He joins Stephen Curry on a team trying to win now. His salary is $58.4 million, and he holds a $62 million option for next season.

Green won four titles and a Defensive Player of the Year award in 14 seasons, all with the Warriors. He is averaging 4.3 points, 4.5 rebounds and 5.7 assists, and his $27.6 million contract is expiring. ClutchPoints reported that Washington is trying to move him on to another team.

Moody has not played this season while he recovers from a torn patellar tendon.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Chase_Center.jpg?width=1280', 'Chase Center in San Francisco, home of the Golden State Warriors (file photo, May 23, 2020). Photo: dtstuff9 / Wikimedia Commons, CC BY 2.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 4, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-davis-green-trade-src1', 'bd-20261230-davis-green-trade', 'Reports: Wizards trade Anthony Davis to Warriors', 'https://www.nba.com/news/reports-wizards-trade-anthony-davis-to-warriors', 'NBA.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Reported, not confirmed; season stats; Porzingis and Moody status.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-davis-green-trade-src2', 'bd-20261230-davis-green-trade', 'Sources: Warriors land Anthony Davis, ship Draymond Green to Wizards', 'https://abc7news.com/post/sources-warriors-land-anthony-davis-ship-draymond-green-wizards/20204984/', 'ESPN via ABC7', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Terms, salaries.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-davis-green-trade-src3', 'bd-20261230-davis-green-trade', 'Warriors end Draymond Green era with Anthony Davis blockbuster trade', 'https://clutchpoints.com/nba/golden-state-warriors/warriors-end-draymond-green-era-with-anthony-davis-blockbuster-trade', 'ClutchPoints', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Washington trying to reroute Green.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-davis-green-trade-src4', 'bd-20261230-davis-green-trade', 'File:Chase Center.jpg', 'https://commons.wikimedia.org/wiki/File:Chase_Center.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: Chase Center.jpg (CC BY 2.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-davis-green-trade-ev1', 'bd-20261230-davis-green-trade', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'National sports story, included because it was the top Boston-area trend and has a Celtics angle. If the teams have announced the trade, remove ''reportedly'' and update the second paragraph.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-suki-ewers', 'suki-ewers-mazzy-star-founding-member-dies-at-66', 'newsroom', 'news_story', 'entertainment', 'EDITORIAL_REVIEW', 1, 'Suki Ewers, a Founding Member of Mazzy Star, Dies at 66', 'She played keyboards, guitar and bass with the Los Angeles dream-pop band behind "Fade Into You."', 'Suki Ewers, a founding member of the dream-pop band Mazzy Star, died on Sunday, Dec. 27. She was 66.

The band announced her death on Facebook on Monday. "We have lost a true artist," it wrote. It did not give a cause.

Ewers was born Susan Ewers in Seattle on Sept. 26, 1960. She moved to Los Angeles in the 1980s and played keyboards in the psychedelic band Opal with David Roback and Keith Mitchell. When Hope Sandoval became the singer, the group took the name Mazzy Star.

She played with the band from 1988 to 1997 and again after its 2011 reunion. Her work runs from the 1990 debut "She Hangs Brightly" through "So Tonight That I Might See," the 1993 album that includes "Fade Into You," to the 2018 EP "Still."

Ewers also led the band Anemone and made solo records, including "Kind of Hazy" in 2008 and "Strange Lullaby" in 2025.

Mitchell died in 2017 and Roback in 2020. Sandoval is the last surviving member of the core lineup.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/VOX_Super_Continental.jpg?width=1280', 'A Vox Super Continental, an electric organ of the kind heard in psychedelic rock; not her instrument (file photo, April 23, 2009). Photo: Michael Calore / Wikimedia Commons, CC BY 2.0', 'licensed', 'newsroom', 'content/2026-12-30-editor-picks.sql', 4, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-suki-ewers-src1', 'bd-20261230-suki-ewers', 'Suki Ewers, founding Mazzy Star member, dies at 66', 'https://www.yahoo.com/entertainment/celebrity/deaths-obituaries/articles/suki-ewers-founding-mazzy-star-183214359.html', 'Yahoo Entertainment', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Career dates, no cause given, solo work, bandmates.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-suki-ewers-src2', 'bd-20261230-suki-ewers', 'Mazzy Star''s Suki Ewers Dies at 66', 'https://www.yahoo.com/entertainment/celebrity/deaths-obituaries/articles/mazzy-star-suki-ewers-dies-200929333.html', 'Pitchfork', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Date of death; albums.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-suki-ewers-src3', 'bd-20261230-suki-ewers', 'Founding Mazzy Star member Suki Ewers dead at 66', 'https://www.pastemagazine.com/article/founding-mazzy-star-member-suki-ewers-dead-at-66', 'Paste', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Band statement; instruments.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-suki-ewers-src4', 'bd-20261230-suki-ewers', 'File:VOX Super Continental.jpg', 'https://commons.wikimedia.org/wiki/File:VOX_Super_Continental.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: VOX Super Continental.jpg (CC BY 2.0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-suki-ewers-ev1', 'bd-20261230-suki-ewers', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Obituary, marked sensitive so no products or ads run beside it. The photo shows an instrument, not her.', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261230-barry-cutler', 'barry-cutler-seinfeld-days-of-our-lives-parrot-man-actor-dies-at-79', 'newsroom', 'news_story', 'entertainment', 'EDITORIAL_REVIEW', 1, 'Barry Cutler, Character Actor of ''Seinfeld'' and ''Days of Our Lives,'' Dies at 79', 'Soap fans knew him as the Parrot Man, who spoke in rhyme. He also played a police officer on "Seinfeld."', 'Barry Cutler, a character actor whose face turned up in decades of American television, died on Dec. 22. He was 79.

His sister, Cindy Andress, told The Hollywood Reporter that he died of sepsis at Eisenhower Medical Center in California after treatment for a gallstone.

Cutler was best known as Logan Michaels, the Parrot Man, on NBC''s "Days of Our Lives" from August 1995 to May 1996. The character walked around town with a stuffed parrot on his shoulder and spoke in rhyme.

He played a police officer on "Seinfeld," and his other credits include "Cheers," "ER," "Roseanne," "7th Heaven," "Scrubs" and five episodes of "Superboy." On film, he appeared in the 1999 comedy "Deuce Bigalow: Male Gigolo."

Born in Los Angeles on Sept. 9, 1947, he began acting at age 7. On stage he played Scrooge in "A Christmas Carol" and Shylock in "The Merchant of Venice."

He is survived by his sisters, Adrienne and Cindy, and a nephew, Adam.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/The_burbank_studios_alameda.jpg?width=1280', 'The Burbank Studios in California, formerly NBC Studios (file photo, Feb. 25, 2014). Photo: Junkyardsparkle / Wikimedia Commons, CC0', 'public_domain', 'newsroom', 'content/2026-12-30-editor-picks.sql', 3, 0, 'newsroom-assistant', '2026-12-30T03:40:00.000Z', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-barry-cutler-src1', 'bd-20261230-barry-cutler', '"Days of Our Lives" and "Seinfeld" Actor Barry Cutler Dies at 79', 'https://www.aol.com/articles/days-lives-seinfeld-actor-barry-190357000.html', 'AOL', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Birth, career, stage roles, survivors, cause given by his sister.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-barry-cutler-src2', 'bd-20261230-barry-cutler', 'Superboy, Scrubs, & Seinfeld Star Barry Cutler Passes Away', 'https://www.yahoo.com/entertainment/celebrity/deaths-obituaries/articles/superboy-scrubs-seinfeld-star-barry-232119729.html', 'Yahoo Entertainment', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-30T03:40:00.000Z', 'Police officer on Seinfeld; Superboy; Scrubs.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261230-barry-cutler-src3', 'bd-20261230-barry-cutler', 'File:The burbank studios alameda.jpg', 'https://commons.wikimedia.org/wiki/File:The_burbank_studios_alameda.jpg', 'Wikimedia Commons', 'web', 'PUBLIC_DOMAIN', 1, 0, '2026-12-30T03:40:00.000Z', 'Hero photo licence: The burbank studios alameda.jpg (CC0). Checked 2026-12-29.', 'newsroom-assistant', '2026-12-30T03:40:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261230-barry-cutler-ev1', 'bd-20261230-barry-cutler', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Obituary, marked sensitive so no products or ads run beside it. The photo shows a studio, not him.', '2026-12-30T03:40:00.000Z');
