-- District town drafts for 2026-12-24 (Thursday). One story: Holliston.
-- Skipped: Hopkinton (no new town news found since the Dec. 23 draft), Sherborn (no new news since the Dec. 22 warrant and electronics draft) and Millis (the one new item, the Dec. 22 water-department service-line notice, could not be opened from this run).
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- LIVE-SITE CHECK: bostondaily.us could not be opened from this run. The repeat check used every file in content/.
-- PHOTOS: commons.wikimedia.org could not be opened from this run; the editor must confirm the photo loads and check author and licence on the file page. Not used in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261224-holliston-norfolk-street-golf-leases', 'holliston-select-board-norfolk-street-estimate-6-9-million-anthonys-pinecrest-leases-december-21-2026', 'newsroom', 'news_story', 'holliston', 'EDITORIAL_REVIEW', 0, 'Holliston: Norfolk Street Rebuild Estimate Falls to About $6.9 Million, and the Select Board Extends Golf Course and Restaurant Deals', 'The project between Central and Clark streets could go out to bid around mid-March, with sidewalks by summer 2028. Pinecrests operator and Anthonys on the Green each get one more year.', 'The estimated cost of rebuilding Norfolk Street in Holliston has dropped, and the town''s golf course and its restaurant will keep their current operators for another year, after the Select Board met on Monday, Dec. 21, the Holliston Ledger reported.

## Norfolk Street

The estimate for the Norfolk Street project, between Central Street and Clark Street, is now about $6.9 million, down from about $9.3 million in August. The work could go out to bid around mid-March, and sidewalks are expected by summer 2028. State road money will cover the contingency, the Ledger reported.

## Pinecrest and Anthony''s

- **Pinecrest Golf Course:** New England Golf gets a one-year extension to keep running the town-owned course.
- **Anthony''s on the Green:** the restaurant''s lease was extended for one year, on the condition that a plan to pay what is owed for October through December is approved.

The Golf Course Advisory Committee was scheduled to review the Anthony''s contract on Tuesday, Dec. 22, at 7 p.m.

## Other board news

- **Community Preservation Committee:** a youth soccer group is asking for about $1.1 million for parking and field lights, and about $11,000 is set to return from the Goodwill Park project. Funding requests are due Friday, Jan. 15, 2027.
- **Conservation Commission:** members said a dog park at Mission Springs is worth pursuing, though flooding is a concern, and an assessment of the Adams Street trail starts in March.
- **High school building committee:** the School Committee is looking for one student and one teacher to fill non-voting seats.

## Holiday schedule

Town Hall closes at noon on Thursday, Dec. 24. Trash and recycling pickup for Friday, Dec. 25, moves to Saturday, Dec. 26. Minutes of the Dec. 21 meeting had not been approved when the Ledger reported; agendas and minutes are posted at [townofholliston.us](https://www.townofholliston.us/).', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Lake_Winthrop,_Holliston,_MA.JPG?width=1280', 'Lake Winthrop in Holliston (file photo). Photo: Wikimedia Commons (File:Lake_Winthrop,_Holliston,_MA.JPG). Editor: confirm author and licence on the file page.', 'licensed', 'newsroom', 'content/2026-12-24-towns.sql', 6, 0, 'newsroom-assistant', '2026-12-24T11:00:00.000Z', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261224-holliston-norfolk-street-golf-leases-src1', 'bd-20261224-holliston-norfolk-street-golf-leases', 'The Briefing, Tuesday, December 22', 'https://www.hollistonledger.com/p/the-briefing-tuesday-december-22', 'Holliston Ledger', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-24T11:00:00.000Z', 'Opened and read on 2026-12-24. By Ben Grimsley, Dec. 22, 2026. Source of the Dec. 21 Select Board items (Norfolk Street estimate and timeline, Pinecrest and Anthonys extensions), CPC, Conservation Commission and School Committee items, the Dec. 22 meeting and the holiday schedule.', 'newsroom-assistant', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261224-holliston-norfolk-street-golf-leases-src2', 'bd-20261224-holliston-norfolk-street-golf-leases', 'Town of Holliston', 'https://www.townofholliston.us/', 'Town of Holliston', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-24T11:00:00.000Z', 'Opened and read on 2026-12-24 (stored copy Dec. 23). Agendas, minutes and town notices.', 'newsroom-assistant', '2026-12-24T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261224-holliston-norfolk-street-golf-leases-ev1', 'bd-20261224-holliston-norfolk-street-golf-leases', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'New Select Board decisions from Dec. 21, not covered before: grep of content/ for "Norfolk Street" found nothing; Pinecrest appeared on Dec. 18 only as a warrant plan, and this is the operator extension vote. No election, candidate, crime or political content; the site owner is not mentioned. LIVE-SITE CHECK: bostondaily.us could not be opened from this run, so the repeat check used every file in content/. commons.wikimedia.org could not be opened from this run (every file page refused), so the photo was not viewed; the Special:FilePath address is built from a file name found in Commons search results. Editor: confirm it loads and check author and licence on the file page. Not used in any earlier content or seed file.', '2026-12-24T11:00:00.000Z');
