-- Four stories the editor asked for on 2026-12-31 from the Boston-area Google Trends list (10:24 AM ET).
-- 'Happy new year' is already covered by the First Night and T guides, so it has no new story.
-- Each loads once into EDITORIAL_REVIEW; the editor publishes from the console. Nothing here publishes on its own.
-- Photos: Wikimedia Commons, licences read from the file records on 2026-12-31. None is used on another story.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261231-ball-drop', 'times-square-ball-drop-2027-how-to-watch-from-boston-tv-channels-free-stream-start-times', 'newsroom', 'feature', 'entertainment', 'EDITORIAL_REVIEW', 0, 'Ball Drop Tonight: How to Watch Times Square From Boston, Free or on TV', 'The free webcast starts at 6 p.m. and the ball moves at 11:59. Here are the channels, plus the Boston fireworks at the same minute.', 'The Times Square ball begins its 60-second drop at 11:59 p.m. tonight, Thursday, Dec. 31. You can watch it from Boston without paying for cable.

## Watch free

The Times Square Alliance streams the whole evening online from 6 p.m. to about 12:15 a.m. It has no commercials and needs no sign-in. Look for it at [TimesSquareNYC.org](https://www.timessquarenyc.org) or on the Times Square NYC YouTube channel. Jonathan Bennett and Jeremy Hassell host.

## Watch on TV

- **ABC, 8 p.m.:** "Dick Clark''s New Year''s Rockin'' Eve," with Ryan Seacrest and Rita Ora. In Boston, ABC is WCVB Channel 5. The show also streams live on Disney+ for the first time, and reaches Hulu on Friday.
- **CNN, 8 p.m.:** Anderson Cooper and Andy Cohen.

## The evening in Times Square

- **3 p.m.:** viewing areas open. They are free, first come, first served, and close when full.
- **6 p.m.:** the ball is lit and raised.
- **11:59 p.m.:** the countdown starts.
- **Midnight:** 2027 begins.

Performers include Lainey Wilson, Boyz II Men, Bebe Rexha, Train and Carly Rae Jepsen, according to CBS New York. Backpacks, large bags, umbrellas and alcohol are not allowed.

## Staying in Boston?

First Night has its own midnight show over Boston Harbor, and an earlier one at 7 p.m. over Boston Common. Both are free. See our [First Night guide](https://bostondaily.us/story/first-night-boston-2027-copley-square-50th-schedule-fireworks-parade-road-closures-parking-free-mbta) for times and street closures, and our [holiday T guide](https://bostondaily.us/story/new-years-eve-2026-boston-free-mbta-after-8-pm-last-trains-new-years-day-schedule-rmv-hov-lane) for free rides after 8 p.m.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Constellation_Ball_at_Times_Square,_2026.jpg?width=1280', 'The Times Square ball at One Times Square in New York (file photo, April 2026). Photo: User697755 / Wikimedia Commons, CC0', 'licensed', 'newsroom', 'content/2026-12-31-trends.sql', 8, 0, 'newsroom-assistant', '2026-12-31T15:45:00.000Z', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-ball-drop-src1', 'bd-20261231-ball-drop', 'Times Square guide for New Year''s Eve 2027 in NYC', 'https://www.cbsnews.com/newyork/news/nyc-new-years-eve-ball-drop-times-square-2027-guide/', 'CBS New York', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Timeline, performers, hosts, viewing areas, banned items.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-ball-drop-src2', 'bd-20261231-ball-drop', 'Where to Watch the 2027 Ball Drop This New Year''s Eve', 'https://www.today.com/life/holidays/watch-ball-drop-channels-stream-2027-new-years-rcna616728', 'TODAY', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'ABC 8 p.m., Disney+ live, Hulu next day.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-ball-drop-src3', 'bd-20261231-ball-drop', 'Where to Watch the New Year''s Eve Ball Drop on TV', 'https://www.latintimes.com/how-watch-new-years-eve-2027-603647', 'Latin Times', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Free webcast 6 p.m. to 12:15 a.m., hosts, first live Disney+ stream.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-ball-drop-src4', 'bd-20261231-ball-drop', 'New Year''s Rockin'' Eve 2027: Performers, Hosts, How to Watch', 'https://adigitalboom.com/culture/new-years-rockin-eve-2027/', 'aDigitalBoom', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'CNN show at 8 p.m.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-ball-drop-src5', 'bd-20261231-ball-drop', 'File:Constellation Ball at Times Square, 2026.jpg', 'https://commons.wikimedia.org/wiki/File:Constellation_Ball_at_Times_Square,_2026.jpg', 'Wikimedia Commons', 'web', 'PUBLIC_DOMAIN', 1, 0, '2026-12-31T15:45:00.000Z', 'Hero photo licence: Constellation Ball at Times Square, 2026.jpg (CC0). Checked 2026-12-31.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261231-ball-drop-ev1', 'bd-20261231-ball-drop', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Google Trends: ball drop, happy new year. TIME-SENSITIVE: publish this afternoon; archive on Jan. 1.', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261231-winter-classic', 'nhl-winter-classic-2027-avalanche-mammoth-start-time-tv-how-to-watch-december-31', 'newsroom', 'news_story', 'nhl', 'EDITORIAL_REVIEW', 0, 'Winter Classic 2027: Avalanche and Mammoth Play Outdoors Tonight at 6', 'The NHL''s outdoor game goes to Utah for the first time, on New Year''s Eve. Here is how to watch in Massachusetts.', 'The NHL plays its Winter Classic tonight, Thursday, Dec. 31, and this year it is on New Year''s Eve instead of New Year''s Day. The Utah Mammoth host the Colorado Avalanche at Rice-Eccles Stadium in Salt Lake City.

## How to watch

- **Start:** 6 p.m. Eastern
- **TV:** TNT and truTV
- **Streaming:** HBO Max

## What is new this year

It is the first NHL outdoor game played in Utah and the first Winter Classic for both teams. The stadium sits at 4,657 feet, which SportsLogos.net reports is the highest site the event has used.

Rice-Eccles is the University of Utah''s football stadium. It held the opening and closing ceremonies of the 2002 Winter Olympics and is due to host again in 2034.

## Weather could matter

A forecast cited by SportsLogos.net on Wednesday night called for a high of 48 degrees, mostly cloudy skies and an 85 percent chance of precipitation in Salt Lake City. Check for a schedule change before you settle in.

## The Boston connection

The game has been to Fenway Park twice. The Bruins hosted it there in 2010 and again on Jan. 2, 2023.

Benson Boone performs in the first intermission.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Rice_Eccles_Stadium,_Salt_Lake_City,_Utah.jpg?width=1280', 'Rice-Eccles Stadium in Salt Lake City during a Utah football game (file photo, Oct. 29, 2016). Photo: Byarin / Wikimedia Commons, CC0', 'licensed', 'newsroom', 'content/2026-12-31-trends.sql', 6, 0, 'newsroom-assistant', '2026-12-31T15:45:00.000Z', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-winter-classic-src1', 'bd-20261231-winter-classic', '2027 NHL Winter Classic: Time, TV Channel, Uniforms, Weather', 'https://news.sportslogos.net/2026/12/31/2027-nhl-winter-classic-time-tv-channel-uniforms/hockey/', 'SportsLogos.net', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Time, TV, venue, elevation, forecast, performers.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-winter-classic-src2', 'bd-20261231-winter-classic', 'NHL Winter Classic 2027: Where to watch Avalanche vs. Mammoth', 'https://www.cbssports.com/nhl/news/where-to-watch-nhl-winter-classic-2027-avalanche-vs-mammoth-tv-channel-start-time/', 'CBS Sports', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', '6 p.m. ET, TNT and truTV.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-winter-classic-src3', 'bd-20261231-winter-classic', '2023 NHL Winter Classic', 'https://en.wikipedia.org/wiki/2023_NHL_Winter_Classic', 'Wikipedia', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Bruins hosted at Fenway Park, Jan. 2, 2023.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-winter-classic-src4', 'bd-20261231-winter-classic', 'File:Rice Eccles Stadium, Salt Lake City, Utah.jpg', 'https://commons.wikimedia.org/wiki/File:Rice_Eccles_Stadium,_Salt_Lake_City,_Utah.jpg', 'Wikimedia Commons', 'web', 'PUBLIC_DOMAIN', 1, 0, '2026-12-31T15:45:00.000Z', 'Hero photo licence: Rice Eccles Stadium, Salt Lake City, Utah.jpg (CC0). Checked 2026-12-31.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261231-winter-classic-ev1', 'bd-20261231-winter-classic', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Google Trends: winter classic 2027. TIME-SENSITIVE: puck drops at 6 p.m. ET today; do not publish after the game starts.', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261231-peter-walker', 'peter-walker-marlboro-man-broadway-follies-actor-dies-at-99-connecticut', 'newsroom', 'news_story', 'entertainment', 'EDITORIAL_REVIEW', 1, 'Peter Walker, an Early Marlboro Man and Broadway Actor, Dies at 99', 'He sang in the original "Follies," played Van Helsing in "Dracula" and spent his retirement on stage in Connecticut.', 'Peter Walker, an actor who became one of the first Marlboro Men and went on to a long Broadway career, died on Dec. 12 in Connecticut. He was 99.

His niece, the actress Susan Thomas Walker, told The Hollywood Reporter that he died at the West Haven VA Medical Center. She called him "a real renaissance man." No cause of death was given in the reports.

## From the Navy to the stage

Walker was born in Mineola, New York, on July 24, 1927. He joined the Navy in 1945, and after his service he apprenticed at the Westport Country Playhouse in Connecticut. He later spent about six years working in France.

Back in the United States in the 1950s, he appeared in cigarette ads on a Sunset Boulevard billboard, in magazines and on cartons.

## Television and Broadway

He had guest parts on "Father Knows Best," "The Twilight Zone" and "Alfred Hitchcock Presents," and a role on the soap opera "Somerset."

His Broadway credits ran from 1964 to 1986. He was in the original company of Stephen Sondheim''s "Follies" and in "Where''s Charley?" with Raul Julia, and he played Van Helsing in "Dracula." He also wrote lyrics for the musical "Harrigan ''n Hart."

## A New England retirement

Walker settled in Chester, Connecticut, where he acted at the nearby Ivoryton Playhouse and took up photography and sculpture. His partner of 42 years, Jess Maghan, died in 2020.

He is survived by two nieces, a nephew, a great-nephew and a great-niece.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Back_to_the_Future-_The_Musical_at_the_Winter_Garden_Theatre,_August_2023.jpg?width=1280', 'The Winter Garden Theatre on Broadway, where "Follies" opened in 1971 (file photo, August 2023). Photo: Joshcoin / Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-12-31-trends.sql', 6, 0, 'newsroom-assistant', '2026-12-31T15:45:00.000Z', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-peter-walker-src1', 'bd-20261231-peter-walker', 'Peter Walker, Marlboro Man and Actor in Film, Television and Broadway, Dies at 99', 'https://uk.news.yahoo.com/peter-walker-marlboro-man-actor-000905446.html', 'The Hollywood Reporter, via Yahoo News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Birth, career, family, retirement, survivors, niece quote.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-peter-walker-src2', 'bd-20261231-peter-walker', 'Actor, model and ''Marlboro Man'' Peter Walker has died', 'https://www.wcvb.com/article/marlboro-man-peter-walker-dies-99/74821800', 'WCVB', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Date and place of death; Navy service.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-peter-walker-src3', 'bd-20261231-peter-walker', 'File:Back to the Future- The Musical at the Winter Garden Theatre, August 2023.jpg', 'https://commons.wikimedia.org/wiki/File:Back_to_the_Future-_The_Musical_at_the_Winter_Garden_Theatre,_August_2023.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-31T15:45:00.000Z', 'Hero photo licence: Back to the Future- The Musical at the Winter Garden Theatre, August 2023.jpg (CC BY-SA 4.0). Checked 2026-12-31.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261231-peter-walker-ev1', 'bd-20261231-peter-walker', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Google Trends: peter walker. Obituary, marked sensitive so no products or ads run beside it. The photo shows a theatre, not him.', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261231-florence-pugh', 'florence-pugh-443-million-box-office-record-avengers-doomsday-dune-part-three-midsommar-leaves-hulu', 'newsroom', 'news_story', 'entertainment', 'EDITORIAL_REVIEW', 0, 'Why Florence Pugh Is Trending: A $443 Million Weekend and a Hulu Deadline', 'Two of her films opened on the same day in December. Tonight is the last night to stream "Midsommar" on Hulu.', 'Florence Pugh ends 2026 as one of the most searched names in the Boston area, with a box office record behind her and a streaming deadline tonight.

## Last call for "Midsommar"

Thursday, Dec. 31, is the final day to watch "Midsommar" on Hulu, Collider reported. The 2019 horror film, directed by Ari Aster, helped make Pugh a star. It is rated R.

## A record weekend

Pugh appears in both "Avengers: Doomsday" and "Dune: Part Three," which opened on Dec. 18. Together they took in an estimated $443 million in the United States and Canada that weekend:

- **"Avengers: Doomsday":** about $365 million. She plays Yelena Belova.
- **"Dune: Part Three":** about $78 million. She plays Princess Irulan.

Several outlets described it as the largest combined domestic opening weekend for one actor. The figures are estimates, and both films have large casts.

## What else

Her Netflix series "East of Eden," from the John Steinbeck novel, came out in the fall. Pugh, who was nominated for an Oscar for "Little Women," turns 31 on Sunday, Jan. 3.

"Little Women" also has a local tie: it was filmed in Massachusetts, and Louisa May Alcott''s story is rooted in Concord.', 'Boston Daily Staff', 'https://commons.wikimedia.org/wiki/Special:FilePath/Florence_Pugh_at_the_2024_Toronto_International_Film_Festival_8.jpg?width=1280', 'Florence Pugh at the Toronto International Film Festival (file photo, Sept. 6, 2024). Photo: Frank Sun / Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-12-31-trends.sql', 5, 0, 'newsroom-assistant', '2026-12-31T15:45:00.000Z', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-florence-pugh-src1', 'bd-20261231-florence-pugh', 'Florence Pugh''s Very R-Rated Masterpiece Is Officially Leaving Streaming', 'https://collider.com/florence-pugh-midsommar-leaving-streaming-january-2027/', 'Collider', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Midsommar leaves Hulu after Dec. 31.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-florence-pugh-src2', 'bd-20261231-florence-pugh', 'How ''Avengers: Doomsday'' and ''Dune: Part Three'' Gave Florence Pugh a $443M Record', 'https://www.ibtimes.co.uk/florence-pugh-avengers-dune-box-office-record-1840148', 'International Business Times UK', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', '$443 million combined estimate, opened Dec. 18.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-florence-pugh-src3', 'bd-20261231-florence-pugh', 'Florence Pugh box office record: $443M Dunesday weekend', 'https://el-balad.com/17079122', 'El-Balad', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Split of $365 million and $78 million; roles.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-florence-pugh-src4', 'bd-20261231-florence-pugh', 'Florence Pugh', 'https://en.wikipedia.org/wiki/Florence_Pugh', 'Wikipedia', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-31T15:45:00.000Z', 'Birth date; East of Eden.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261231-florence-pugh-src5', 'bd-20261231-florence-pugh', 'File:Florence Pugh at the 2024 Toronto International Film Festival 8.jpg', 'https://commons.wikimedia.org/wiki/File:Florence_Pugh_at_the_2024_Toronto_International_Film_Festival_8.jpg', 'Wikimedia Commons', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-31T15:45:00.000Z', 'Hero photo licence: Florence Pugh at the 2024 Toronto International Film Festival 8.jpg (CC BY-SA 4.0). Checked 2026-12-31.', 'newsroom-assistant', '2026-12-31T15:45:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261231-florence-pugh-ev1', 'bd-20261231-florence-pugh', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Google Trends: florence pugh. TIME-SENSITIVE: the Hulu deadline is tonight; after midnight, change the headline and that section.', '2026-12-31T15:45:00.000Z');
