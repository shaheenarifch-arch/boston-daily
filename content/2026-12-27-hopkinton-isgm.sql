-- Hopkinton town story requested by the editor on 2026-12-27, from the ISGM Community Update (Dec 22, 2026) he supplied.
-- Loaded once into EDITORIAL_REVIEW; the editor publishes from the console. Nothing here publishes on its own. sensitive=1: no commerce.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety', 'hopkinton-mosque-isgm-town-police-meeting-safety-plan-december-2026', 'newsroom', 'news_story', 'hopkinton', 'EDITORIAL_REVIEW', 1, 'Hopkinton Mosque Leaders Meet With Town and Police on Safety After the Milwaukee Attack', 'The Islamic Society of Greater Milford says police will review security at its Hopkinton mosque and help with preparedness training, after families raised concerns.', 'Leaders of Hopkinton''s mosque met with town officials and police on Friday, Dec. 18, to share the worries of local Muslim families after this month''s deadly attack on a mosque in Milwaukee, according to a community update from the Islamic Society of Greater Milford (ISGM).

The society said it hosted Select Board Chair Shahidul Mannan, Town Manager Elaine Lazarus and the Hopkinton Police at Masjid Al-Ikhlaas, its mosque on West Elm Street. This account of the meeting is based on the society''s Dec. 22 update.

## What was agreed

According to ISGM:

- **Security review:** Hopkinton Police will assess the building''s physical security and give the mosque written recommendations.
- **Training:** the community will take part in preparedness training and a drill.
- **Police presence:** officers will continue to attend the mosque''s main gatherings when they can.
- **Staying in touch:** the mosque will share its schedule regularly, and each side will have more than one person to call.

The society said it asked for a partnership that lasts well beyond this moment, and that the town and police were supportive. The two sides plan to meet again in January to review progress and prepare for Ramadan, when the mosque is much busier.

## Why families are worried

On Dec. 11, a gunman opened fire outside the Milwaukee Islamic Dawah Center during Friday prayers. David Alston, 21, a volunteer security guard, was killed and another person was wounded. The gunman also died. Milwaukee''s police chief called it a targeted attack on the Muslim community.

Mosques across Massachusetts have added protection since then. The Boston Globe reported that the Islamic Society of Boston brought in more guards at its Roxbury and Cambridge sites, and that Wayland police stepped up patrols at the Islamic Center of Boston. A Dartmouth mosque told the Globe it had received emailed death threats on Dec. 9 and 10, before the Milwaukee shooting, and reported them to State Police.

The Council on American-Islamic Relations has urged mosques nationwide to ask local police to be present at Friday prayers through the end of December.

## Part of the town

ISGM said it also used the meeting to describe its weekly programs for children, teenagers and families, and its work in the wider community. That includes youth sandwich drives, soup kitchen service, Red Cross blood drives, a free dental clinic, and interfaith events and open houses. The society has also offered the town use of its parking lot for the Boston Marathon, outside the mosque''s busiest times.

## If you have a concern

In an emergency, call 911 first. ISGM asks community members who notice something that does not feel right to tell a member of its core team or call the Hopkinton Police.

Do you have a view to share? Write to [editor@bostondaily.us](mailto:editor@bostondaily.us).', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/3/34/Town_Hall%2C_Hopkinton%2C_Massachusetts_-_Photo_Taken_June_15%2C_2021.jpg', 'Hopkinton Town Hall, 18 Main St. (file photo, June 2021). Photo: Amy Ritterbusch, via Wikimedia Commons (CC BY-SA 4.0).', 'licensed', 'newsroom', 'content/2026-12-27-hopkinton-isgm.sql', 8, 0, 'newsroom-assistant', '2026-12-27T18:15:00.000Z', '2026-12-27T18:15:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety-src1', 'bd-20261227-hopkinton-isgm-police-safety', 'ISGM Community Update, Dec. 22, 2026', NULL, 'Islamic Society of Greater Milford', 'document', 'PRIMARY_SOURCE', 1, 1, '2026-12-27T18:15:00.000Z', 'Image of the update supplied by the editor and read in full. No public web copy found. The town and police have not separately confirmed the meeting. Left out of the story on purpose: the expected timing of the drill, the week of the next meeting, and use of the lot by patrols.', 'newsroom-assistant', '2026-12-27T18:15:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety-src2', 'bd-20261227-hopkinton-isgm-police-safety', 'Mannan elected chair of Select Board; Town Meeting recapped', 'https://hopkintonindependent.com/mannan-elected-chair-of-select-board-town-meeting-recapped/', 'Hopkinton Independent', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-27T18:15:00.000Z', 'Confirms Mannan as Select Board chair and Lazarus as town manager.', 'newsroom-assistant', '2026-12-27T18:15:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety-src3', 'bd-20261227-hopkinton-isgm-police-safety', '2 dead after Milwaukee mosque attacked by gunman in tactical gear', 'https://wisconsinexaminer.com/2026/12/11/two-dead-after-milwaukee-mosque-attacked-by-gunman-in-tactical-gear/', 'Wisconsin Examiner', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-27T18:15:00.000Z', 'Dec. 11 attack: victim, wounded person, gunman''s death, police chief''s description.', 'newsroom-assistant', '2026-12-27T18:15:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety-src4', 'bd-20261227-hopkinton-isgm-police-safety', '''Stay vigilant'': Mosques in Massachusetts beef up security after Milwaukee shooting', 'https://www.bostonglobe.com/2026/12/15/metro/massachusetts-mosques-winconsin-shooting/', 'The Boston Globe', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-27T18:15:00.000Z', 'Roxbury/Cambridge guards, Wayland patrols, Dartmouth emailed threats of Dec. 9 and 10.', 'newsroom-assistant', '2026-12-27T18:15:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety-src5', 'bd-20261227-hopkinton-isgm-police-safety', 'Milwaukee mosque attack prompts call for police presence nationwide at Friday prayers', 'https://www.wisn.com/article/milwaukee-mosque-attack-prompts-call-for-police-presence-nationwide-at-friday-prayers/74737095', 'WISN 12', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-27T18:15:00.000Z', 'CAIR request for police presence at Friday prayers for the rest of December.', 'newsroom-assistant', '2026-12-27T18:15:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261227-hopkinton-isgm-police-safety-ev1', 'bd-20261227-hopkinton-isgm-police-safety', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted at the editor''s request from the ISGM Community Update. Before publishing: check that ISGM is happy for its community update to be reported publicly, and consider asking the town or police for a comment.', '2026-12-27T18:15:00.000Z');
