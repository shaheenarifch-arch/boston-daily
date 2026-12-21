-- Local sub-section drafts for 2026-12-21 (Monday): Boston Events and Neighborhoods (Monday rotation).
-- Replaces the Dec. 20-26 events list (bd-20261220-boston-events-dec-20-26).
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- LIVE-SITE CHECK: the home page was read (stored copy, Updated 8:27 AM ET on Dec. 20); the five section pages could not be opened. The repeat check also used every file in content/.
-- PHOTOS: loc.gov, tile.loc.gov, commons.wikimedia.org and upload.wikimedia.org could not be opened from this run, so no photo was viewed. Library of Congress, CDC and NOAA photos are government or no-known-restrictions files; Wikimedia Commons photos (Allston) need the editor to confirm author and licence on the file page. None appears in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-boston-events-dec-21-27', 'whats-on-in-boston-december-21-to-27-2026-globetrotters-muppet-christmas-carol-pops-disney-on-ice-snowport-final-day', 'newsroom', 'feature', 'boston-events', 'EDITORIAL_REVIEW', 0, 'What''s on in Boston, Monday, Dec. 21 to Sunday, Dec. 27: Globetrotters, the Muppets With the Pops and Snowport''s Last Day', 'New to the list: two Globetrotters games, "The Muppet Christmas Carol" at Symphony Hall, the final night of Mount Auburn''s solstice walk and free Santa photos.', 'Christmas week ends with a busy Sunday, Dec. 27: the Harlem Globetrotters at TD Garden, the Muppets with the Boston Pops, and the last day of the Snowport market.

Times and prices can change, and many venues close on Friday, Dec. 25, so check with each organizer before you go.

## Free

- **Photos with Santa,** CambridgeSide, Cambridge, Wednesday, Dec. 23, 3 to 7 p.m., first come, first served. Free.
- **A Tree for Boston,** at the Boston Common Christmas tree, 140 Tremont St., Wednesday, Dec. 23, 12:30 to 1:30 p.m., with park rangers. Free.
- **Boston Public Market Holiday Pop-Up,** 100 Hanover St., daily through Thursday, Dec. 24, 11 a.m. to 6 p.m., closing at 3 p.m. on Dec. 24. Free to enter.
- **Snowport Holiday Market,** 100 Seaport Blvd., final day Sunday, Dec. 27. Free to enter.

## Holiday and seasonal

- **Solstice: Reflections on Winter Light,** Mount Auburn Cemetery, 580 Mount Auburn St., Cambridge, final night Monday, Dec. 21. Boston Magazine lists tickets from $28.11 to $49.39.
- **Boston Pops Kids'' Matinee,** Symphony Hall, 301 Massachusetts Ave., Wednesday, Dec. 23, 11 a.m., about an hour. Tickets required.
- **"The Muppet Christmas Carol" in Concert,** with the Boston Pops, Symphony Hall, Sunday, Dec. 27, 2 p.m. Tickets required.
- **Festivus for the Rest of Us,** Statue Park, Davis Square, Somerville, Wednesday, Dec. 23, noon to 2 p.m.

## Families

- **"Disney On Ice: Find Your Hero,"** Agganis Arena, 925 Commonwealth Ave., opens Saturday, Dec. 26, with shows at noon and 4 p.m. Tickets required.
- **Drop-in art making,** Museum of Fine Arts, 465 Huntington Ave., Sunday, Dec. 27, 10 a.m. to 4 p.m. Included with museum admission.

## Music

- **Dar Williams with Wheelzie,** City Winery Boston, Saturday, Dec. 26, and Sunday, Dec. 27, 7:30 p.m. Tickets required.

## Sports

- **Celtics vs. Portland Trail Blazers,** TD Garden, Wednesday, Dec. 23, 7:30 p.m. Tickets required.
- **Wasabi Fenway Bowl,** Pittsburgh vs. James Madison, Fenway Park, Saturday, Dec. 26. GoBoston lists a 2 p.m. start. Tickets required.
- **Harlem Globetrotters,** TD Garden, 100 Legends Way, Sunday, Dec. 27, 2 and 7 p.m. Tickets required.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/57200/57294v.jpg', 'An aerial view of Boston with Boston University''s Agganis Arena in the foreground (file photo). Photo: Carol M. Highsmith Archive, Library of Congress (highsm.57294), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-21-local.sql', 7, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-boston-events-dec-21-27-src1', 'bd-20261221-boston-events-dec-21-27', 'What''s Happening in Boston: Events & Things to Do', 'https://www.goboston.com/whats-happening-boston', 'GoBoston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Page updated Dec. 20, 2026. Source of the Globetrotters, Muppet concert, Kids'' Matinee, Tree for Boston, Festivus, Public Market, Disney On Ice, MFA and Fenway Bowl listings.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-boston-events-dec-21-27-src2', 'bd-20261221-boston-events-dec-21-27', 'Things to Do This Week in Boston', 'https://www.bostonmagazine.com/things-to-do/weekend/', 'Boston Magazine', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Modified Dec. 17, 2026. Source of the Mount Auburn prices and the Snowport end date.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-boston-events-dec-21-27-src3', 'bd-20261221-boston-events-dec-21-27', 'Boston Events for Kids and Families', 'https://www.bostoncentral.com/events/upcoming.php', 'BostonCentral', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Source of the CambridgeSide Santa photos and confirms the Disney On Ice and Dar Williams listings.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-boston-events-dec-21-27-src4', 'bd-20261221-boston-events-dec-21-27', 'Boston events this week', 'https://partiful.com/explore/l/bos/this-week', 'Partiful', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Page updated Dec. 21, 2026. Source of the Dar Williams times; confirms the Public Market dates and hours.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-boston-events-dec-21-27-src5', 'bd-20261221-boston-events-dec-21-27', '4 takeaways as Celtics down Pistons for 9th straight win', 'https://sports.yahoo.com/nba/articles/4-takeaways-celtics-down-pistons-034938699.html', 'MassLive (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Source of the Dec. 23 Celtics game time.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-boston-events-dec-21-27-ev1', 'bd-20261221-boston-events-dec-21-27', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Replaces the Dec. 20-26 list (bd-20261220-boston-events-dec-20-26), which is live; unpublish or let it move down when this goes up. Left out because sources disagree: Midwinter Revels prices, SoWa Christmas Market, Somerville Winter Farmers Market on Dec. 26. Fenway Bowl: BostonCentral''s text says Dec. 27 at 2:15 p.m., but the other sources say Saturday, Dec. 26. The rights line is the collection-wide one; the item page and image could not be opened from this run. Editor: confirm the photo loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-allston-jackson-mann', 'allston-jackson-mann-new-community-center-housing-wu-decision-december-18-2026-cambridge-street-armington', 'newsroom', 'news_story', 'neighborhoods', 'EDITORIAL_REVIEW', 0, 'Allston''s Closed Jackson Mann School Will Give Way to a New Community Center and Housing, Wu Decides', 'The Friday, Dec. 18 decision rules out a new public school on the site. The city has $10 million for design, but no construction money yet.', 'Boston will build a new community center and separate housing on the site of the closed Jackson Mann school in Allston, Mayor Michelle Wu told residents in a letter on Friday, Dec. 18.

The community center will stand at 500 Cambridge St., and the housing at 40 Armington St., the neighborhood news site Allstonia reported. The plan does not include a new public school.

"For years, Allston-Brighton residents have needed a modern, welcoming space," Wu wrote.

## What is decided, and what is not

The campus covers about 130,000 square feet across two plots, The Harvard Crimson reported. The number of homes, the building height and the split between affordable and market-rate units have not been set.

The city will choose a developer, probably a nonprofit, through a public request for proposals.

## The money

The city''s capital plan has $10 million for the project, which is enough for design. Building the center will need a new budget request to the City Council after the design and cost estimates are done, the Crimson reported.

## The timeline

- **Early 2027:** public feedback begins. Allstonia reported that three community meetings will run through fall 2027.
- **Summer 2028:** target for choosing a developer and a designer, according to a city timeline from October.

No opening date has been announced.

## What neighbors said

In an October survey, 67% of 473 people rated the plan 4 or 5 out of 5, the Crimson reported.

Ricky Meinke, a longtime resident who directs the Rat City Arts Festival, told the Crimson he worries that tying the center to housing could affect the timeline.

City Councilor Liz Breadon told Allstonia that the neighborhood must keep pushing for good schools. Wu has also committed to upgrading the Brighton High School auditorium and adding early grades at Mary Lyon Elementary School, Allstonia reported.

## How the site got here

The city said in 2019 that structural damage meant the building would have to come down. The Jackson Mann school closed in 2022, and the Horace Mann School moved to Charlestown in 2024. Boston Centers for Youth & Families still runs programs there.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/6/69/Union_Square%2C_Allston_MA.jpg', 'Union Square in Allston (file photo). Photo: Wikimedia Commons (File:Union_Square,_Allston_MA.jpg); author and licence to be confirmed by the editor on the file page.', 'licensed', 'newsroom', 'content/2026-12-21-local.sql', 7, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-allston-jackson-mann-src1', 'bd-20261221-allston-jackson-mann', 'Mayor Wu makes decision on future of the Jackson Mann: Housing and community center', 'https://allstonia.com/2026/12/18/mayor-wu-makes-decision-on-future-of-the-jackson-mann-housing-and-community-center/', 'Allstonia', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By John Lin, published Dec. 18, 2026. Source of the letter, addresses, meetings, Breadon comment and school commitments.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-allston-jackson-mann-src2', 'bd-20261221-allston-jackson-mann', 'Wu Formalizes Plan for Housing, New Community Center on Jackson Mann Site', 'https://www.thecrimson.com/article/2026/12/20/jackson-mann-center-housing-plan/', 'The Harvard Crimson', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Maya Y. Fu, published Dec. 20, 2026. Source of the campus size, $10 million, survey, 2028 target and Meinke comment.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-allston-jackson-mann-src3', 'bd-20261221-allston-jackson-mann', 'Jackson Mann Community Center Moving Forward in Brighton', 'https://brightonmainstreets.org/jackson-mann-community-center-moving-forward-in-brighton/', 'Brighton Main Streets', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Julie Gosselin, published Dec. 19, 2026. Confirms the two addresses.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-allston-jackson-mann-ev1', 'bd-20261221-allston-jackson-mann', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Monday Neighborhoods rotation; Allston has not had a story yet. Photo URL is a Wikimedia Commons original-file URL built from a file name found in web search (MD5 path). Commons could not be opened from this run, so the editor must confirm the image loads and check author and licence on the file page, or swap the photo, before approval. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
