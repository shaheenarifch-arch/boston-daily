-- New Year's Eve outage update the editor asked for on 2026-12-31. Loads once into EDITORIAL_REVIEW; the editor publishes it.
-- When it is live, archive and forward bd-20261230-noreaster-outages (Tuesday's figures).

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261231-outages-update', 'massachusetts-power-outages-new-years-eve-december-31-2026-boxford-andover-north-andover-national-grid', 'newsroom', 'news_story', 'local', 'EDITORIAL_REVIEW', 0, 'About 9,000 Still Without Power on New Year''s Eve, With Boxford Hit Hardest', 'More than half of Boxford was dark Thursday morning. National Grid aims to restore most customers by the end of the day.', 'About 9,000 Massachusetts homes and businesses began New Year''s Eve without power, three days after Monday''s nor''easter.

The Massachusetts Emergency Management Agency''s map showed 8,968 customers out at 6:30 a.m. on Thursday, Dec. 31, according to published reports. That is down from 35,393 at the same time on Wednesday, and from more than 160,000 at the height of the storm.

## Where the power is still out

Most of the remaining outages are north of Boston, in Essex County. These were the Thursday morning counts:

- **Boxford:** 1,749 customers, or 56 percent of the town
- **Andover:** 1,926 customers, or 13 percent
- **North Andover:** 1,329 customers, or 10 percent

## When it could be back

National Grid said it aims to restore the large majority of customers by the end of Thursday, CBS Boston reported. The company has not promised that everyone will be back by midnight.

- **Boxford:** town officials did not expect full restoration until Thursday afternoon, The Boston Globe reported.
- **Andover:** the town said National Grid was targeting full restoration sometime Thursday. Crews were repairing a badly damaged substation.
- **North Andover:** the town said repairs could take up to 72 hours from the time it became safe to work.

Crews on the North Shore and in the Merrimack Valley found more than 125 broken utility poles. National Grid told the Globe on Wednesday that its transmission lines were all back in service, and that work had moved to the smaller lines that feed neighborhoods.

## Places to warm up and charge

Call before you go, because hours can change on New Year''s Eve.

- **Andover:** Robb Center, 30 Whittier Court, open from 7 a.m. Thursday
- **North Andover:** Senior Center, 8:30 a.m. to 3 p.m.; Stevens Memorial Library, 10 a.m. to 3 p.m.; and the old senior center behind Town Hall, 8:30 a.m. to 3 p.m.
- **Boxford:** the community center was open on Wednesday for warming and charging

## Stay safe tonight

Boston''s forecast calls for temperatures in the 20s by midnight.

- **Generators:** run them outdoors only, away from doors and windows. Boxford''s fire chief said crews had already answered carbon monoxide alarms at several homes.
- **Downed wires:** stay away, treat them as live and call 911.
- **Still out?** Report it to National Grid at 800-465-1212, even if the map shows your street restored.
- **Medical equipment at home:** National Grid''s line for customers who rely on it is 800-322-3223.

Heading into the city instead? See our [First Night guide](https://bostondaily.us/story/first-night-boston-2027-copley-square-50th-schedule-fireworks-parade-road-closures-parking-free-mbta).', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/West_Boxford_Store,_Post_Office,_and_Monument.jpg?width=1280', 'The village store in West Boxford (file photo, November 2021). Photo: TweedPumpkin / Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-12-31-outages.sql', 10, 1, 'newsroom-assistant', '2026-12-31T16:20:00.000Z', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src1', 'bd-20261231-outages-update', 'Thousands still without power days after nor''easter', 'https://www.yahoo.com/news/weather-news/articles/thousands-still-without-power-days-121210708.html', 'Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:20:00.000Z', 'Dec. 31, 6:30 a.m. MEMA count and town figures. Read as a search extract; the full page could not be opened.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src2', 'bd-20261231-outages-update', '35,000+ still in the dark days after nor''easter hits Mass.', 'https://www.yahoo.com/news/weather-news/articles/35-000-still-dark-days-120352540.html', 'Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:20:00.000Z', '35,393 out at 6:30 a.m. Wednesday. Read as a search extract.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src3', 'bd-20261231-outages-update', '"Most devastating storm I can remember": Thousands still without power in Mass. town days after nor''easter', 'https://www.cbsnews.com/boston/news/boxford-massachusetts-power-outages-noreaster/', 'CBS Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:20:00.000Z', 'End-of-Thursday target, 125 poles, CO alarms, community center.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src4', 'bd-20261231-outages-update', 'Thousands of North Shore, N.H. residents are still without power after nor''easter', 'https://www.bostonglobe.com/2026/12/30/metro/mass-nh-power-outages-drag-on/', 'The Boston Globe', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:20:00.000Z', 'Boxford estimate; transmission lines restored. Read as a search extract.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src5', 'bd-20261231-outages-update', 'Storm Information Center', 'https://andoverma.gov/731/Storm-Center', 'Town of Andover', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-31T16:20:00.000Z', 'Thursday target, substation, Robb Center, National Grid phone lines. Dec. 30 update.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src6', 'bd-20261231-outages-update', 'Smart911 Alert: Afternoon Update 12/30/2026', 'https://www.newsbreak.com/news/5099624619818-smart911-alert-afternoon-update-12-30-2026', 'Town of North Andover, via NewsBreak', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-31T16:20:00.000Z', 'Dec. 31 warming sites and hours; 72-hour note.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src7', 'bd-20261231-outages-update', 'More than 9,000 still without power days after nasty nor''easter', 'https://whdh.com/news/more-than-9000-still-without-power-days-after-nasty-noreaster/', 'WHDH 7 News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T16:20:00.000Z', 'Confirms over 9,000 out Thursday morning and North Andover sites.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-outages-update-src8', 'bd-20261231-outages-update', 'File:West Boxford Store, Post Office, and Monument.jpg', 'https://commons.wikimedia.org/wiki/File:West_Boxford_Store,_Post_Office,_and_Monument.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-31T16:20:00.000Z', 'Hero photo licence: CC BY-SA 4.0. Checked 2026-12-31.', 'newsroom-assistant', '2026-12-31T16:20:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261231-outages-update-ev1', 'bd-20261231-outages-update', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'TIME-SENSITIVE: figures are from Thursday, 6:30 a.m. Refresh the MEMA count if publishing this afternoon. It replaces the Tuesday outage story as lead; archive that one once this is live.', '2026-12-31T16:20:00.000Z');
