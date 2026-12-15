-- Newsroom drafts for 2026-12-15 (Tuesday), prepared the morning of Dec. 15 for editor approval.
-- Proposed front-page lead: bd-20261215-g20-ukraine-truce (alternate: bd-20261215-farm-bill-senate).
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Weekdays and dates are written out. This package adds no product images or ads.
-- PHOTOS: no image URL or file name repeats anything in content/ or seed/. Commons file pages could not be opened on this run, so authors and licences are NOT verified and image URLs were built from file names (MD5 path), not loaded.
-- hero_image_rights is therefore left NULL on every story. The approval check blocks publishing until the editor confirms the licence, completes the credit and sets the rights value.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-g20-ukraine-truce', 'trump-g20-doral-christmas-ceasefire-russia-ukraine-xi-dinner-december-15-2026', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump Announces Christmas Truce in Ukraine at G20, With Xi Dinner Closing the Summit on Tuesday, Dec. 15', 'Russia and Ukraine both signaled they would hold fire from Dec. 24 to Dec. 26. Trade talks with China are the last big item at the Doral summit.', 'President Donald Trump said on Monday, Dec. 14, that Russia and Ukraine had agreed to a complete ceasefire on Dec. 24, 25 and 26, ABC News reported. He made the announcement as he opened the Group of 20 leaders'' summit at his Trump National Doral resort in Florida.

Ukrainian President Volodymyr Zelenskyy, who was not invited to the summit, confirmed the truce in an address on Monday evening and said Ukraine was "ready to ensure this on its part," according to ABC News.

## What Russia said

Russia''s Defense Ministry said on Monday that artillery, missile, air and drone strikes would stop during the pause. CBS News reported that Moscow announced three separate holiday pauses: Dec. 24 to 26, New Year''s Day, and Jan. 6 to 8, when many Orthodox Christians celebrate Christmas. Russia said it would respond to any violation.

President Vladimir Putin spoke to the summit by video and thanked Trump for his role, ABC News reported. European Commission President Ursula von der Leyen pressed Putin to end the war outright rather than pause it.

Zelenskyy said Kyiv was also preparing what he called the largest prisoner exchange of the war, according to CBS News. The truce is a pause of a few days, not a settlement.

## Trade: Vietnam and India

Trump announced a trade agreement with Vietnam. He said it would remove Vietnamese tariffs on almost all U.S. exports, ABC News reported. Vietnamese companies also signed deals to buy more than $2.6 billion in U.S. farm products.

Reuters reported that Trump struck trade pacts with both India and Vietnam on the summit''s first day. GSM News described the announcements as joint statements saying the talks had "substantially concluded," and reported that the full agreement with India had not yet been signed.

## Xi on Tuesday

Trump and Chinese President Xi Jinping are scheduled to hold trade talks and a private dinner on Tuesday, Dec. 15, as the summit closes, Reuters reported. It would be their fourth meeting of the year.

The U.S.-China trade truce agreed in late 2025 expires on Jan. 10, according to Reuters, and Trump has predicted it will be extended. White House aides played down the chance of a major breakthrough. Reuters also listed friction over China''s access to advanced chips and a $14 billion arms package for Taiwan that Trump has held up for months.

Britain takes over the G20 presidency next.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/e/ec/President_Donald_Trump_participates_in_a_bilateral_meeting_with_Chinese_President_Xi_Jinping_at_the_Gimhae_International_Airport_terminal_(54890689554).jpg', 'President Donald Trump and Chinese President Xi Jinping at an earlier bilateral meeting at Gimhae International Airport, South Korea (file photo). Photo: via Wikimedia Commons (File:President_Donald_Trump_participates_in_a_bilateral_meeting_with_Chinese_President_Xi_Jinping_at_the_Gimhae_International_Airport_terminal_(54890689554).jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 9, 1, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-g20-ukraine-truce-src1', 'bd-20261215-g20-ukraine-truce', 'At G20, Trump announces Christmas ceasefire between Russia, Ukraine', 'https://abcnews.com/Politics/trump-host-global-leaders-including-xi-jinping-g20/story?id=138827178', 'ABC News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026. Source of truce dates, Zelenskyy confirmation and quote, Putin video remarks, von der Leyen remarks, Vietnam terms.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-g20-ukraine-truce-src2', 'bd-20261215-g20-ukraine-truce', 'Russia declares ceasefire in Ukraine war over Christmas and New Year holidays', 'https://www.cbsnews.com/news/russia-ukraine-war-ceasefire-christmas-new-year-holidays/', 'CBS News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Updated Dec. 14, 2026. Source of the three Russian pauses and the prisoner exchange remark. ABC says New Year''s Eve where CBS says New Year''s Day; the CBS account of the ministry statement is used.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-g20-ukraine-truce-src3', 'bd-20261215-g20-ukraine-truce', 'Trump, Xi take center stage at G20 as trade truce nears expiry', 'https://www.jpost.com/international/article-918242', 'Reuters (via The Jerusalem Post)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 15, 2026. Source of Xi talks and dinner, Jan. 10 truce expiry, Taiwan package, chips friction, India and Vietnam pacts.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-g20-ukraine-truce-src4', 'bd-20261215-g20-ukraine-truce', 'World Leaders Crowd Into Doral for the G20: a Christmas Ceasefire and Two Trade Statements on Day One', 'https://gsmglobalnews.com/article/d20261215-g20feat1.html', 'GSM News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 15, 2026. Used only for the wording of the India and Vietnam joint statements and the UK handover.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-g20-ukraine-truce-ev1', 'bd-20261215-g20-ukraine-truce', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting. Reuters says trade pacts were struck; GSM News says joint statements only; both are stated. Prisoner totals reported by one outlet were left out.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-farm-bill-senate', 'senate-advances-farm-bill-83-6-december-14-2026-snap-e15', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'Senate Advances Five-Year Farm Bill 83-6, Setting Up a Final Vote Before Christmas', 'The bill would delay a SNAP cost shift to the states by two years and allow year-round sales of higher-ethanol gasoline.', 'The U.S. Senate voted 83 to 6 on Monday, Dec. 14, to move a five-year farm bill closer to passage, Reuters reported. The House approved the bill by a wide margin the week before.

Monday''s vote was an early procedural step. Mid-West Farm Report said senators voted to limit debate on the bill, H.R. 11270, and that a final Senate vote is expected during the week.

Senate Majority Leader John Thune, Republican of South Dakota, said he intends to get the bill to President Donald Trump''s desk before senators leave for Christmas, according to Reuters.

## What is in it

The bill funds farm and nutrition programs. Reuters highlighted two provisions:

- **SNAP costs:** a two-year delay of a rule in the 2025 tax law that requires states to pay part of the cost of food stamp benefits. Democrats pushed for the delay so that states could plan.
- **E15 gasoline:** year-round sales of gasoline blended with 15% ethanol, a goal of the biofuels industry and farm groups.

## Why it has taken so long

The last farm bill expired in 2023, and Congress has extended it several times since, Reuters reported. Party divisions stalled earlier attempts at a new one. The House and Senate agriculture committees negotiated this version.

## What happens next

If the Senate passes the bill without changes, it goes to Trump. If senators amend it, it returns to the House for another vote, Mid-West Farm Report said.

Reuters reported that the House is also considering separate legislation that would change the farm bill it just passed.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/9/94/Combine-harvesting-corn.jpg', 'A combine harvests corn (file photo). Photo: via Wikimedia Commons (File:Combine-harvesting-corn.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 8, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-farm-bill-senate-src1', 'bd-20261215-farm-bill-senate', 'US Senate advances farm bill toward passage', 'https://whtc.com/2026/12/14/us-senate-advances-farm-bill-toward-passage/', 'Reuters (via WHTC)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026. Source of 83-6 vote, Thune remarks, SNAP and E15 provisions, history, House side legislation.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-farm-bill-senate-src2', 'bd-20261215-farm-bill-senate', 'Farm Bill Update: Senate Takes Step Forward Monday Night', 'https://www.midwestfarmreport.com/2026/12/14/farm-bill-update-senate-takes-step-forward-monday-night/', 'Mid-West Farm Report', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026. Source of cloture, bill number and next steps. It gives no tally.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-farm-bill-senate-ev1', 'bd-20261215-farm-bill-senate', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; vote tally from Reuters, procedure and bill number from Mid-West Farm Report.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-fema-grants-ruling', 'judge-mcelroy-fema-grants-immigration-conditions-massachusetts-december-14-2026', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Judge Strikes Immigration Conditions From $2 Billion in FEMA Grants in Case Joined by Massachusetts', 'The Rhode Island federal court ordered new award letters within seven days for the states that sued.', 'A federal judge in Rhode Island ruled on Monday, Dec. 14, that the Trump administration cannot tie about $2 billion in emergency preparedness and counterterrorism grants to immigration enforcement, The Associated Press reported. Massachusetts is among the states that sued.

U.S. District Judge Mary S. McElroy, whom Trump appointed in his first term, issued a 29-page order siding with the states. She called the conditions "unduly coercive" and found them arbitrary and capricious, according to the AP.

## What the conditions required

A September notice from the Federal Emergency Management Agency set the terms. The AP reported that states, and local agencies that receive the money through them, would have had to:

- share information on citizenship status with the Department of Homeland Security;
- give immigration agents access to detainees;
- avoid disclosing or publicizing enforcement operations.

McElroy also threw out a term that would have let FEMA end grants "for convenience" if an award no longer matched agency priorities.

## What happens next

The order bars DHS and FEMA from imposing the same or similar conditions on the states that sued. The agencies must send those states new award letters, without the conditions, within seven days. DHS and FEMA did not respond to the AP''s requests for comment.

## A repeat fight

The same court ruled on a nearly identical attempt about a year earlier. In September 2025, Judge William Smith blocked similar conditions, the AP reported.

A separate case in Washington, D.C., concerns election-related requirements attached to homeland security grants. A judge there ruled against the administration in September, and FEMA and DHS have appealed.

The AP listed 25 states and the District of Columbia as plaintiffs. Besides Massachusetts, they include Rhode Island, Connecticut, Maine, Vermont and New York. Arizona and North Carolina did not join the complaint over the immigration conditions.

The grants pay for work by state and local emergency management agencies.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/6/62/FEMA_-_38186_-_Emergency_Operations_Center_in_Texas.jpg', 'A state emergency operations center in Texas (FEMA file photo). Photo: via Wikimedia Commons (File:FEMA_-_38186_-_Emergency_Operations_Center_in_Texas.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 8, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-fema-grants-ruling-src1', 'bd-20261215-fema-grants-ruling', 'Judge again orders Trump administration to remove immigration enforcement rules from FEMA grants', 'https://www.wsls.com/news/politics/2026/12/14/judge-again-orders-trump-administration-to-remove-immigration-enforcement-rules-from-fema-grants/', 'Associated Press (via WSLS)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026, by Gabriela Aoun Angueira. Source of all facts: judge, order, conditions, plaintiffs, seven-day deadline, earlier rulings.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-fema-grants-ruling-ev1', 'bd-20261215-fema-grants-ruling', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from one opened Associated Press report; other outlets carried the same ruling in search results but were not opened.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-celtics-wizards', 'celtics-beat-wizards-134-103-scheierman-25-points-14-rebounds-december-14-2026', 'newsroom', 'news_story', 'nba', 'EDITORIAL_REVIEW', 0, 'Scheierman Scores 25 as Celtics Rout Wizards 134-103 Without Tatum on Monday, Dec. 14', 'Boston had a season-high 43 assists at TD Garden and moved into first place in the East at 18-8.', 'Baylor Scheierman had 25 points and a career-high 14 rebounds as the Boston Celtics beat the Washington Wizards 134-103 at TD Garden on Monday, Dec. 14. Boston led from start to finish, Boston.com reported.

The Celtics won without Jayson Tatum, who rested on the second night of a back-to-back. Boston had beaten the Nets in Brooklyn on Sunday, Dec. 13. Payton Pritchard, out for personal reasons, and Mitchell Robinson, who was resting, also sat out, according to NBC Boston.

## Passing carried the night

Boston finished with 43 assists, a season high. The game broadcast said it was the team''s highest total since 1990, according to Boston.com. NBC Sports Boston reported that the Celtics made 23 three-pointers and shot 54% from the field.

- **Scheierman:** 9-of-12 shooting, 5-of-7 from three, and five assists.
- **Derrick White:** 23 points and nine assists, with 15 of the points in the first 12 minutes.
- **Luka Garza:** 20 points and three blocks.
- **Dillon Mitchell:** his first NBA basket, on an alley-oop dunk.

## A Brockton native at the Garden

Washington''s AJ Dybantsa, who is from Brockton, scored 15 points on 5-of-17 shooting. He was held scoreless in the first half, Boston.com reported.

## First in the East

The win put the Celtics at 18-8 and in first place in the Eastern Conference, NBC Sports Boston reported. Philadelphia and Miami were half a game back, with Atlanta and Detroit behind them.

The result came three days after Boston beat San Antonio for its first NBA Cup title on Friday, Dec. 11.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/b/b5/Derrick_White_2023.png', 'Derrick White of the Boston Celtics in 2023 (file photo, not from this game). Photo: via Wikimedia Commons (File:Derrick_White_2023.png). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 8, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-celtics-wizards-src1', 'bd-20261215-celtics-wizards', 'Baylor Scheierman does everything as Celtics blowout Wizards start to finish: 7 takeaways', 'https://www.boston.com/sports/boston-celtics/2026/12/14/baylor-scheierman-does-everything-as-celtics-blowout-wizards-start-to-finish-7-takeaways/', 'Boston.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026, by Tom Westerholm. Source of final score, player lines, assists, Dybantsa and Mitchell details.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-celtics-wizards-src2', 'bd-20261215-celtics-wizards', 'Boston sports live updates', 'https://www.nbcsportsboston.com/news/boston-sports/nfl-playoff-picture-tommy-devito-injury-nba-cup/819776/', 'NBC Sports Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dec. 14, 2026. Source of 23 threes, 54% shooting, 18-8 record, East standings, NBA Cup reference.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-celtics-wizards-src3', 'bd-20261215-celtics-wizards', 'Live updates: Celtics return home, put winning streak on the line vs. Wizards', 'https://www.nbcboston.com/nba/boston-celtics/live-updates-winning-streak-wizards-aj-dybantsa/4064135/', 'NBC Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dec. 14, 2026, early-game version. Used only for who was out and why.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-celtics-wizards-ev1', 'bd-20261215-celtics-wizards', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting. Winning-streak length left out because outlets count the NBA Cup final differently.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-patriots-barmore', 'patriots-release-christian-barmore-mutual-decision-december-14-2026', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'Patriots Part Ways With Christian Barmore in Reported ''Mutual Decision''', 'The defensive tackle asked for his release as his playing time fell, according to one report. He signed a $92 million extension in 2024.', 'The New England Patriots are releasing defensive tackle Christian Barmore, Boston.com reported on Monday, Dec. 14, citing Ian Rapoport, who called it a "mutual decision." Barmore, 27, will go through waivers.

Mike Giardi of Boston Sports Journal reported that Barmore asked for his release as his snaps declined, according to Boston.com.

## A shrinking role

Barmore played 37.2% of New England''s defensive snaps this season and started two games. His share fell to a season-low 29.4% in the 10-9 loss to Minnesota on Thursday, Dec. 10. A knee injury also limited him this year, Boston.com reported.

He still had 4.5 sacks and 12 tackles in 11 games.

## The contract

The Patriots signed Barmore to a four-year, $92 million extension in 2024. He was due about $18 million in 2027, none of it guaranteed, and carried the team''s fourth-highest salary cap hit, according to Boston.com.

Albert Breer of Sports Illustrated reported that New England had made Barmore available for a fifth-round pick before the November trade deadline and was willing to take less.

## Six seasons in New England

The Patriots drafted Barmore with the 38th pick in 2021. His best season was 2023, when he had 8.5 sacks and 16 quarterback hits. He played only four games in 2024 because of a blood clot in his lung.

He leaves with 20 sacks and 180 tackles in 76 games.

New England was eighth in the AFC playoff race after Week 14, NBC Sports Boston reported. Only seven teams in each conference reach the playoffs.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/b/bb/New_England_Patriots_grand_entrance_(6837539245).jpg', 'The New England Patriots take the field (file photo). Photo: via Wikimedia Commons (File:New_England_Patriots_grand_entrance_(6837539245).jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 8, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-patriots-barmore-src1', 'bd-20261215-patriots-barmore', 'Patriots reportedly release DT Christian Barmore in ''mutual decision''', 'https://www.boston.com/sports/new-england-patriots/2026/12/14/christian-barmore-new-england-patriots-release-nfl-football-issue-contract/', 'Boston.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026, by Conor Ryan. Source of release, snaps, statistics, contract and the Rapoport, Giardi and Breer reports.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-patriots-barmore-src2', 'bd-20261215-patriots-barmore', 'Boston sports live updates', 'https://www.nbcsportsboston.com/news/boston-sports/nfl-playoff-picture-tommy-devito-injury-nba-cup/819776/', 'NBC Sports Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dec. 14, 2026. Source of eighth place in the AFC race; also reports the release.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-patriots-barmore-ev1', 'bd-20261215-patriots-barmore', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting. The release was reported, not yet seen in a team statement. Dropped off-field charges were left out as not relevant to this decision.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-patriots-devito-ribs', 'patriots-tommy-devito-rib-injury-expected-to-play-chiefs-december-21-2026', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'DeVito Says He Will Be Ready for the Chiefs on Monday, Dec. 21, Despite Rib Injury', 'Coach Mike Vrabel expects his quarterback to play. Rookie Behren Morton and veteran Brandon Allen are the backups.', 'Patriots quarterback Tommy DeVito says a rib injury will not keep him out of New England''s game at Kansas City on Monday night, Dec. 21. "I feel good. I''ll be even better Monday night," he told WBZ, according to Boston.com.

His comments on Monday, Dec. 14, followed a report by Ian Rapoport that his availability was in doubt.

## What the team is saying

Coach Mike Vrabel told WEEI he had no update on the injury, but he expects DeVito to play, Boston.com reported. Karen Guregian of MassLive reported that the injury is not expected to be a long-term problem and is more a matter of how much pain he can tolerate.

DeVito has taken a beating. He was hit 10 times and sacked three times in the 10-9 loss to Minnesota on Thursday, Dec. 10. Buffalo sacked him six times on Sunday, Dec. 6, in a game the Patriots won.

## If he cannot go

- **Behren Morton:** a rookie seventh-round pick from Texas Tech who has not thrown a pass in a regular-season game.
- **Brandon Allen:** a 34-year-old on the practice squad with 19 career appearances and a 2-8 record as a starter.

Drake Maye, the regular starter, is still recovering from a fractured fibula. He was hurt in November in the loss to Detroit in Munich.

## Other injuries

First-round pick Caleb Lomu is also reported to be missing time with a knee injury, Boston.com said.

New England stood eighth in the AFC playoff race after Week 14, NBC Sports Boston reported.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/b/bb/Gillette_Stadium_Patriots_Home_Sign.JPG', 'A Patriots sign at Gillette Stadium in Foxborough (file photo). Photo: via Wikimedia Commons (File:Gillette_Stadium_Patriots_Home_Sign.JPG). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 7, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-patriots-devito-ribs-src1', 'bd-20261215-patriots-devito-ribs', 'Tommy DeVito brushes aside concerns about missing Chiefs game due to injury', 'https://www.boston.com/sports/new-england-patriots/2026/12/14/new-england-patriots-tommy-devito-injury-update-kansas-city-chiefs-rib/', 'Boston.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 14, 2026, by Conor Ryan. Source of quotes, injury reports, sack counts, backups, Maye and Lomu.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-patriots-devito-ribs-src2', 'bd-20261215-patriots-devito-ribs', 'Boston sports live updates', 'https://www.nbcsportsboston.com/news/boston-sports/nfl-playoff-picture-tommy-devito-injury-nba-cup/819776/', 'NBC Sports Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dec. 14, 2026. Source of AFC standing after Week 14.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-patriots-devito-ribs-ev1', 'bd-20261215-patriots-devito-ribs', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; injury news, not a game preview.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-jaguars-steelers', 'jaguars-beat-steelers-27-9-monday-night-football-december-14-2026', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'Jaguars Run Past Steelers 27-9 on Monday Night, Ending Pittsburgh''s Six-Game Winning Streak', 'Bhayshul Tuten and J.K. Dobbins combined for 126 rushing yards in the rain, and Jacksonville moved to 9-4.', 'The Jacksonville Jaguars beat the Pittsburgh Steelers 27-9 in steady rain at EverBank Stadium on Monday, Dec. 14, the AP reported in a recap carried by ESPN. The loss ended Pittsburgh''s six-game winning streak.

Jacksonville improved to 9-4. Pittsburgh fell to 8-5, behind 9-4 Cincinnati in the AFC North and level with Cleveland.

## The ground game decided it

Bhayshul Tuten, back after missing two games with foot and ankle injuries, scored on a 5-yard run. J.K. Dobbins ran in from 8 yards in his first game for the Jaguars. Together they gained 126 rushing yards.

Trevor Lawrence completed 17 of 28 passes for 175 yards. He lost a fumble in the first quarter that led to a Pittsburgh field goal, and he threw a late interception.

Travis Hunter''s interception in the fourth quarter set up the final touchdown, a 5-yard pass from Lawrence to Jakobi Meyers with 8:15 to play.

## Pittsburgh held to field goals

Mason Rudolph went 19 of 30 for 231 yards for the Steelers, who did not score a touchdown. They were stopped three times on fourth down. DK Metcalf caught three passes for 91 yards, one of them for 54.

Travon Walker had two of Jacksonville''s sacks, and Josh Hines-Allen had one. The Jaguars allowed 270 yards.

## Why it matters in New England

The Patriots are chasing a wild-card place from eighth in the AFC after Week 14, according to NBC Sports Boston. Pittsburgh''s loss leaves the Steelers at 8-5 in a crowded race.

The Steelers also lost running back Travis Homer to an ankle injury and cornerback Sean Murphy-Bunting to a quad injury during the game.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/b/bc/Everbank_Stadium_2024.jpg', 'EverBank Stadium in Jacksonville, Florida, in 2024 (file photo, not from this game). Photo: via Wikimedia Commons (File:Everbank_Stadium_2024.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 7, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-jaguars-steelers-src1', 'bd-20261215-jaguars-steelers', 'Jaguars lean on ground game and defense to beat Steelers 27-9 in a steady rain', 'https://www.espn.com/nfl/recap/_/gameId/401873123', 'AP (via ESPN)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Updated Dec. 14, 2026. Source of score, statistics, injuries and standings.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-jaguars-steelers-src2', 'bd-20261215-jaguars-steelers', 'Boston sports live updates', 'https://www.nbcsportsboston.com/news/boston-sports/nfl-playoff-picture-tommy-devito-injury-nba-cup/819776/', 'NBC Sports Boston', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Dec. 14, 2026. Source of the Patriots'' place in the AFC race.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-jaguars-steelers-ev1', 'bd-20261215-jaguars-steelers', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; result only.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-mit-iceberg-molecules', 'mit-iceberg-ai-model-identifies-unknown-molecules-mass-spectrometry', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT Model Helps Chemists Name Unknown Molecules, From Disease Markers to Pesticide Byproducts', 'ICEBERG 2.0 predicts how a molecule will break apart, then ranks the best matches. The work is computational and has limits.', 'Scientists can detect far more molecules than they can name. A team led by MIT has built a computer model that narrows the list of suspects, MIT News reported on Wednesday, Dec. 9.

The model, ICEBERG 2.0, is described in the journal Nature Methods. MIT News said the correct molecule was among its top 10 guesses up to 92% of the time.

## The problem

Chemists often identify a substance with tandem mass spectrometry. An instrument breaks molecules into pieces and measures the mass and quantity of each piece. Researchers then compare that pattern with reference libraries.

Most molecules are not in those libraries, so many patterns have no match.

"We still don''t know what most small molecules are that form the majority of components inside the human body," senior author Connor Coley, an associate professor at MIT, told MIT News.

## How the model works

ICEBERG works in the other direction. It starts with the structure of a candidate molecule and predicts the pieces it would break into. It repeats this for many candidates and ranks the closest matches to the measured pattern.

The new version accounts for collision energy, which strongly affects how a molecule breaks. It also pays more attention to small fragments. Its first guess was right 15% more often than before, according to MIT News.

## Where it has been tried

The researchers applied it to several cases:

- possible markers of depression and of tuberculous meningitis in patients;
- a new product that forms when a pesticide breaks down in water;
- compounds in the medicinal plant ashwagandha.

## What it does not do yet

This is a computer model that suggests likely answers. It is not a medical test, and the article does not describe use in patient care. The 92% figure is a best case across 10 guesses, not one.

The team wants to add a confidence score so scientists know which answers to trust, and to test the method on harder problems.

MIT postdoc Runzhong Wang is the lead author. Researchers from the Broad Institute, Northeastern University, ETH Zurich and UC Riverside also took part. Funding came in part from the National Institutes of Health.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/5/50/Thermo_-_Finnigan_LCQ_Mass_Spectrometer_(15797493459).jpg', 'A Thermo Finnigan LCQ mass spectrometer, an example of the type of instrument that produces this data (file photo, not from the MIT study). Photo: via Wikimedia Commons (File:Thermo_-_Finnigan_LCQ_Mass_Spectrometer_(15797493459).jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 7, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-mit-iceberg-molecules-src1', 'bd-20261215-mit-iceberg-molecules', 'A better way to identify unknown molecules', 'https://news.mit.edu/2026/better-way-to-identify-unknown-molecules-1209', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 9, 2026, by Adam Zewe. Paper: "Neural Spectral Prediction for Structure Elucidation with Tandem Mass Spectrometry," Nature Methods. Source of all facts and quotes.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-mit-iceberg-molecules-ev1', 'bd-20261215-mit-iceberg-molecules', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Single source, the MIT News article, opened and read in full. No MIT photo used.', '2026-12-15T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261215-mit-google-quantum', 'mit-google-quantum-computer-quantum-systems-laboratory-building-39-2028', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT to House a Google Quantum Computer on Campus, With Opening Planned for 2028', 'The machine will sit in a state-backed lab in Building 39. Google has not installed one in a university research lab before.', 'MIT will host a Google quantum computer in a new laboratory on its Cambridge campus, MIT News reported on Wednesday, Dec. 9. The machine is expected to be available in 2028, when the lab opens.

It will be the first Google quantum computer installed in a university research lab, according to MIT News. It is also the first time MIT has used an outside company to place a quantum computer on campus.

## The building

The Quantum Systems Laboratory was announced in May 2026 and is being developed in Building 39. The Commonwealth of Massachusetts, MIT and private donors, including Thomas Tull, are paying for the renovation. MIT News did not give a cost.

The lab will be shared. MIT researchers, startups and other outside partners will be able to use it, much like the university''s MIT.nano facility.

The building has a place in computing history. In the 1960s, MIT researchers there worked on Project MAC and Multics, early systems that let many people share one computer.

## Why have it on site

Quantum computers store information in fragile states that can last only microseconds. Ian Waitz, MIT''s vice president for research, told MIT News that this is a reason to keep the machine and the researchers in the same place.

Students are also expected to get hands-on time with the hardware and with error correction, the methods used to catch and fix mistakes in quantum calculations.

## What Google is providing

Hartmut Neven, who founded Google Quantum AI, said the company will supply the latest version of its technology when the lab opens. He said its processors have improved greatly since the system Google announced in 2024.

"Our scientific horizons will expand vastly," MIT professor Isaac Chuang said.

## What is not known

This is an installation plan, not a research result. The machine is not in place, and the announcement did not say how many qubits it will have or how well it will perform. The 2028 date is a target.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/1/18/Helium_dilution_cryostat.jpg', 'A helium dilution cryostat, a type of ultra-cold refrigerator used in quantum research (file photo, not the Google machine). Photo: via Wikimedia Commons (File:Helium_dilution_cryostat.jpg). Author and licence not yet confirmed.', NULL, 'newsroom', 'content/2026-12-15.sql', 7, 0, 'newsroom-assistant', '2026-12-15T11:00:00.000Z', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261215-mit-google-quantum-src1', 'bd-20261215-mit-google-quantum', 'MIT to site a Google quantum computer at its new Quantum Systems Laboratory', 'https://news.mit.edu/2026/mit-site-google-quantum-computer-new-quantum-systems-laboratory-1209', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-15T11:00:00.000Z', 'Opened and read on 2026-12-15. Published Dec. 9, 2026, by Abby Abazorius. No research paper is tied to this announcement. Source of all facts and quotes.', 'newsroom-assistant', '2026-12-15T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261215-mit-google-quantum-ev1', 'bd-20261215-mit-google-quantum', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Single source, the MIT News article, opened and read in full. No MIT photo used.', '2026-12-15T11:00:00.000Z');
