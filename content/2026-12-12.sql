-- Newsroom drafts for 2026-12-12 (Saturday), prepared the morning of Dec. 12 for editor approval. Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Dates are written as days ("Friday, Dec. 11"), never "today" or "tonight", so they stay right at release.
-- Each photo file name was found in Wikimedia Commons search results and checked against every image URL in content/, seed/, src/ and public/ (1,076 earlier URLs); none is reused.
-- Commons file pages could not be opened from the newsroom sandbox on this run, so the URLs are original-file URLs built from file names (MD5 path). The editor must confirm each loads and check its author and licence on the file page before approval.
-- Results only: Celtics-Spurs (Friday, Dec. 11), Vikings-Patriots and Bruins-Lightning (Thursday, Dec. 10). No game previews. This package adds no product images or ads.
-- Proposed front-page lead: bd-20261212-senate-passes-stopgap-82-14 (alternate: bd-20261212-celtics-win-nba-cup-94-84).

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-senate-passes-stopgap-82-14', 'senate-passes-stopgap-82-14-friday-december-11-2026-shutdown-averted-march-19', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'Senate passes stopgap 82-14 on Friday night, sending a bill to Trump that funds the government through March 19', 'The vote came hours before the midnight deadline on Friday, Dec. 11. Defense policy, the farm bill, surveillance renewal and $67 billion in Iran war money were left for later.', 'The Senate voted 82-14 on Friday night, Dec. 11, to pass the stopgap spending bill the House approved on Wednesday, Dec. 9, sending it to President Donald Trump ahead of the midnight funding deadline, Fox News reported. The president''s signature was the last step needed to avoid a shutdown; Fox had not reported a signing as of its last update at 10:01 p.m. Eastern on Friday.

The bill keeps most federal agencies running at current spending levels through Friday, March 19, 2027. It also carries full-year funding through Sept. 30, 2027, for veterans'' health care, military construction and base housing, the legislative branch and the Capitol Police, according to Fox News and Government Executive.

## How it got there

Senators first voted 85-14 to move ahead on the bill at 12:35 p.m. on Friday, Fox News reported. The House had passed the same measure 344-74 on Wednesday.

Majority Leader John Thune had tried to pair the stopgap with the annual defense policy bill, a five-year farm bill and a renewal of the FISA surveillance law. That version failed a test vote on Wednesday, Government Executive reported. Thune said he was disappointed the Senate was not doing more, according to the outlet.

## What was left out

- **Iran war money.** The bill does not include roughly $67 billion in emergency Pentagon funding the White House requested for Iran war operations and munitions, Fox News reported. It extends baseline defense funding only.
- **Defense policy, farm and surveillance bills.** Each now needs its own House and Senate votes, Government Executive reported.
- **A Duckworth-Kaine amendment** to cut off money for offensive operations in the Iran war was not included. "We''re about to hit month 10 of this war," Sen. Tammy Duckworth, D-Ill., said, according to Government Executive.
- **Permanent daylight saving time.** Sen. Rick Scott, R-Fla., dropped his hold after speaking with Trump and Thune and said he expects a vote before the end of the year, Fox News reported.

## Complaints on both sides

Scott said Republicans "wanted a longer continuing resolution, not such a short one," Fox News reported. House Speaker Mike Johnson, defending the House''s approach, said last-minute "mega-omnibus bills are not the responsible way to govern."

Federal employee unions called the bill "well-intentioned, but inadequate," Government Executive reported, because fights over workforce rules are still ahead. Time is short: a Democratic-controlled House takes over in January.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/9/9e/US_Senate_Chamber_c1873.jpg', 'The U.S. Senate chamber, about 1873 (historical file photo). Via Wikimedia Commons (File:US_Senate_Chamber_c1873.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 9, 1, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-senate-passes-stopgap-82-14-src1', 'bd-20261212-senate-passes-stopgap-82-14', 'Government shutdown averted as funding measure heads to Trump''s desk (live updates)', 'https://www.foxnews.com/live-news/senate-house-votes-avoid-government-shutdown-midnight-deadline-12-11-26', 'Fox News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Last updated 10:01 p.m. ET Dec. 11. Source of the 82-14 and 85-14 votes, the $67 billion Iran request, Sept. 30 full-year items, and the Scott and Johnson quotes. No signing reported.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-senate-passes-stopgap-82-14-src2', 'bd-20261212-senate-passes-stopgap-82-14', 'Stopgap funding bill to avert government shutdown clears early Senate vote', 'https://www.govexec.com/management/2026/12/stopgap-funding-bill-avert-government-shutdown-clears-early-senate-vote/417736/', 'Government Executive', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Published 1:24 p.m. ET Dec. 11. Source of the March 19 date, what was left out, Thune''s reaction, the Duckworth quote and the AFGE reaction.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-senate-passes-stopgap-82-14-ev1', 'bd-20261212-senate-passes-stopgap-82-14', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-trump-violent-crime-compact-order', 'trump-executive-order-national-compact-defeat-violent-crime-minors-adults-30-year-minimum-december-10-2026', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump order asks states to try violent minors as adults and set 30-year minimum sentences', 'The order, signed Thursday, Dec. 10, at the FBI National Academy, has the Justice Department write model state laws. It does not change any state law by itself.', 'President Donald Trump signed an executive order on Thursday, Dec. 10, directing the Justice Department to write model state laws that would treat minors charged with serious violent crimes as adults, Reuters and The National News Desk reported.

Trump signed the order, titled "Establishing the National Compact to Defeat Violent Crime," at the graduation of the FBI National Academy in Quantico, Virginia, according to The National News Desk. Reuters described the venue as the FBI Academy.

## What the order asks for

The order does not impose penalties nationwide; states would have to pass their own laws, The National News Desk reported. The model legislation would include:

- Adult prosecution for minors who commit serious violent offenses, subject to constitutional limits.
- Expulsion of students who commit violent offenses at school or school activities.
- A 30-year mandatory minimum sentence for adults convicted of crimes such as drive-by shootings, armed robbery, armed carjacking, home invasion and attempted murder.
- Life without parole for an adult''s third serious felony.
- Pretrial detention for repeat felons, subject to a judge''s findings.
- Civil penalties for officials and judges who knowingly show excessive leniency to repeat offenders.

States that sign on would get priority for federal grants, law enforcement deployments and training, both outlets reported.

## The cases he cited

Trump pointed to the killing of a Brooklyn chef on a New York subway, a case in which three teenagers have been charged, Reuters reported. He also cited the killing of Minneapolis police chief Craig Bell, whose suspect the White House says was in the country illegally, according to The National News Desk.

Before his speech to 296 graduates of the academy''s 300th session, FBI Director Kash Patel gave Trump an honorary special agent title, The National News Desk reported.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/5/59/FBI_Academy.jpg', 'The FBI Academy in Quantico, Virginia (file photo). Via Wikimedia Commons (File:FBI_Academy.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 8, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-trump-violent-crime-compact-order-src1', 'bd-20261212-trump-violent-crime-compact-order', 'Trump Seeks Adult Prosecution of Minors for Violent Crimes in New Executive Order (Reuters)', 'https://gvwire.com/2026/12/10/trump-seeks-adult-prosecution-of-minors-for-violent-crimes-in-new-executive-order/', 'Reuters via GV Wire', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Published 17:33 UTC Dec. 10. Source of the order title, three teens charged, grant incentives. Says "FBI Academy in Washington"; the story uses Quantico per The National News Desk.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-trump-violent-crime-compact-order-src2', 'bd-20261212-trump-violent-crime-compact-order', 'Trump signs order directing DOJ to draft tougher state laws on violent crime', 'https://cbs12.com/news/nation-world/president-donald-trump-set-to-receive-honorary-fbi-special-agent-title-at-quantico-graduation-virginia-fbi-national-academy-administration-crime-policies-new-york-subway-killing-illegal-immigrants', 'The National News Desk (CBS12)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Updated 2:07 p.m. Dec. 10. Source of the model-law details, Quantico venue, Bell case, Patel title and graduate count.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-trump-violent-crime-compact-order-ev1', 'bd-20261212-trump-violent-crime-compact-order', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-federal-offices-closed-dec-24', 'trump-closes-federal-agencies-thursday-december-24-2026-christmas-eve-executive-order', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump gives federal workers Thursday, Dec. 24, off, closing agencies on Christmas Eve', 'The order, dated Friday, Dec. 11, lets agency heads keep some offices open for national security, defense or other public need.', 'President Donald Trump signed an executive order dated Friday, Dec. 11, closing federal executive departments and agencies on Thursday, Dec. 24, the day before Christmas, according to the order published by the White House.

Federal employees are excused from duty that day. Agency heads may decide that some offices must stay open, and that some employees must report, for national security, defense or other public need, the order says.

## Pay and leave

The order treats Dec. 24 like a holiday for pay and leave purposes under existing federal rules, including a 1971 executive order on holiday pay. The Director of the Office of Personnel Management is responsible for carrying it out.

The order also says it must be carried out consistent with applicable law and subject to available funding, and it creates no rights that anyone can enforce in court.

## Why it matters now

The order came the same day the Senate passed a stopgap spending bill to keep agencies funded through March 19, 2027. Federal workers and contractors should check with their agencies about whether their office will stay open on Thursday, Dec. 24.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/8/8a/Office_of_Personnel_Management,_Washington,_DC_2012.JPG', 'The Office of Personnel Management headquarters in Washington, 2012 (file photo). Via Wikimedia Commons (File:Office_of_Personnel_Management,_Washington,_DC_2012.JPG). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 6, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-federal-offices-closed-dec-24-src1', 'bd-20261212-federal-offices-closed-dec-24', 'Providing for the Closing of Executive Departments and Agencies of the Federal Government on December 24, 2026', 'https://www.whitehouse.gov/presidential-actions/2026/12/providing-for-the-closing-of-executive-departments-and-agencies-of-the-federal-government-on-december-24-2026/', 'The White House', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Order dated Dec. 11, 2026; published 21:27 UTC. Source of all terms.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-federal-offices-closed-dec-24-ev1', 'bd-20261212-federal-offices-closed-dec-24', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from primary sources; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-scotus-grants-horseracing-ny-ag', 'supreme-court-agrees-hear-horseracing-integrity-safety-act-case-december-11-2026-orders', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Supreme Court agrees to hear challenge to the federal horseracing safety law, in four new grants of review', 'Friday''s order list, dated Dec. 11, also adds a Justice Department case against the New York attorney general''s office.', 'The Supreme Court granted four petitions for review on Friday, Dec. 11, including a challenge to the law that created a private national authority to police horse racing, according to the Court''s order list as compiled by Supreme Court Report.

## The horseracing case

The Court consolidated two petitions: one from the Horseracing Integrity and Safety Authority and one from the Federal Trade Commission, both against the National Horsemen''s Benevolent and Protective Association. The question is whether the enforcement parts of the Horseracing Integrity and Safety Act are unconstitutional on their face under the "private nondelegation" doctrine, which limits how much government power Congress can hand to private groups.

The Court set aside one hour for argument. No argument date was listed.

## The other grants

- **United States v. Office of the New York State Attorney General** (No. 26-348). The Court granted review and allotted one hour of argument. The order list does not describe the question.
- **United States v. Jackson** (No. 26-304). Granted, with no question or argument time shown in the listing.

No argument dates have been set. Boston Daily will report the questions in the New York case once the Court''s docket is published.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/d/dc/Keeneland_Race_Course.jpg', 'Keeneland Race Course in Lexington, Kentucky (file photo). Via Wikimedia Commons (File:Keeneland_Race_Course.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 6, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-scotus-grants-horseracing-ny-ag-src1', 'bd-20261212-scotus-grants-horseracing-ny-ag', 'Miscellaneous order, December 11, 2026', 'https://supremecourt.report/orders/2026-12-11-misc.html', 'Supreme Court Report', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Third-party compilation of the Court order list (supremecourt.gov/orders/courtorders/121126zr_8758.pdf, not opened). Source of case names, numbers, question presented and argument time.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-scotus-grants-horseracing-ny-ag-ev1', 'bd-20261212-scotus-grants-horseracing-ny-ag', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-celtics-win-nba-cup-94-84', 'celtics-beat-spurs-94-84-win-nba-cup-hinkle-fieldhouse-december-11-2026-paul-george-tatum', 'newsroom', 'news_story', 'nba', 'EDITORIAL_REVIEW', 0, 'Celtics win their first NBA Cup, beating the Spurs 94-84 at Hinkle Fieldhouse', 'Paul George scored 22, Derrick White added 19 and Jayson Tatum had 14 points and 18 rebounds on Friday, Dec. 11, in Indianapolis. Victor Wembanyama had 30 for San Antonio.', 'The Boston Celtics won the NBA Cup on Friday night, Dec. 11, beating the San Antonio Spurs 94-84 at Hinkle Fieldhouse in Indianapolis, the Associated Press reported. It was Boston''s first trip to the Cup final and its first Cup title.

Paul George led Boston with 22 points. Derrick White scored 19, Baylor Scheierman added 14, and Jayson Tatum had 14 points, 18 rebounds and seven assists, according to the AP. Tatum lifted the MVP trophy after the game, an ABC News photo caption showed.

Victor Wembanyama scored 30 points with 14 rebounds for San Antonio. Stephon Castle had 15 and Devin Vassell 13.

## How Boston won it

Boston took the lead for good just past the middle of the first quarter and led by as many as 16, the AP reported. San Antonio trailed by 12 entering the fourth. Wembanyama''s jumper with 7:51 left cut the lead to three, but the Spurs got no closer as Boston answered every run.

CBS Boston called the Celtics the team with the NBA''s stingiest defense this season.

## A college gym and a payday

The final was the first NBA game at Hinkle, on Butler University''s campus, since 1953; the first three Cup finals were played in Las Vegas. Celtics players on standard contracts earn just over $600,000 each for winning, and two-way players just over $300,000, the AP reported. Spurs players get about $242,000 each. The game does not count in the regular-season standings.

Boston is the fourth Cup champion in four years, after the Lakers, Milwaukee and New York. San Antonio lost in the Cup final for a second straight year.

The Celtics play at Brooklyn on Sunday, Dec. 13.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/1/13/Hinkle_panorama_inside.JPG', 'Inside Hinkle Fieldhouse, Butler University, Indianapolis (file photo). Via Wikimedia Commons (File:Hinkle_panorama_inside.JPG). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 9, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-celtics-win-nba-cup-94-84-src1', 'bd-20261212-celtics-win-nba-cup-94-84', 'Boston Celtics win the NBA Cup, beating the San Antonio Spurs 94-84 (AP)', 'https://www.cbsnews.com/boston/news/boston-celtics-win-nba-cup-beat-san-antonio-spurs-94-84/', 'CBS Boston (Associated Press)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. AP story by Tim Reynolds, 10:49 p.m. EST Dec. 11. Source of score, scorers, runs, prize money, Hinkle history and next games.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-celtics-win-nba-cup-94-84-src2', 'bd-20261212-celtics-win-nba-cup-94-84', 'Boston Celtics win the NBA Cup, beating the San Antonio Spurs 94-84', 'https://abcnews.com/US/wireStory/boston-celtics-win-nba-cup-beating-san-antonio-138865937', 'ABC News (Associated Press)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Source of the MVP trophy photo caption and Hinkle hosting NBA games 1949-1953.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-celtics-win-nba-cup-94-84-ev1', 'bd-20261212-celtics-win-nba-cup-94-84', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-vikings-beat-patriots-10-9', 'vikings-beat-patriots-10-9-thursday-night-football-december-10-2026-devito-interception-borregales-60-yard', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'Vikings edge Patriots 10-9 as a late interception ends New England''s comeback try', 'Andy Borregales kicked three field goals, including a 60-yarder, on Thursday, Dec. 10, at Gillette Stadium. New England fell to 7-6.', 'The New England Patriots lost 10-9 to the Minnesota Vikings on Thursday night, Dec. 10, at Gillette Stadium when rookie Jacob Thomas intercepted Tommy DeVito in the final minutes, NBC Sports and CBS Sports reported.

The loss dropped the Patriots to 7-6. Minnesota improved to 10-3.

## Three field goals, no touchdown

All of New England''s points came from kicker Andy Borregales, who made field goals of 47, 60 and 29 yards, the outlets reported. NBC Sports said the 60-yarder was the longest field goal in Gillette Stadium history.

Minnesota scored its touchdown on a 3-yard run by Jordan Mason in the third quarter, and Will Reichard added a 57-yard field goal in the fourth.

## The last drive

DeVito completed 16 of 33 passes for 163 yards, with no touchdowns and two interceptions, CBS Sports reported. Romeo Doubs caught four passes for 54 yards, according to NBC Sports.

On New England''s final drive, a pass deflected off a Vikings defender and into Thomas''s hands. NBC Sports put the interception at Minnesota''s 41-yard line with 38 seconds left, about 15 yards short of another long field-goal try. CBS Sports reported a different time for the play; the editor should confirm it against the official play-by-play before release.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/6/6f/Gillette_Stadium01.jpg', 'Gillette Stadium in Foxborough, Massachusetts (file photo). Via Wikimedia Commons (File:Gillette_Stadium01.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 8, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-vikings-beat-patriots-10-9-src1', 'bd-20261212-vikings-beat-patriots-10-9', 'Thursday Night Football: Vikings hold on for 10-9 win over Patriots', 'https://www.nbcsports.com/nfl/profootballtalk/rumor-mill/news/thursday-night-football-vikings-hold-on-for-10-9-win-over-patriots', 'NBC Sports (ProFootballTalk)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. By Charean Williams, 11:36 p.m. Dec. 10. Source of score, records, field goals, longest-kick note, Doubs line, interception at the MIN 41 with 38 seconds left.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-vikings-beat-patriots-10-9-src2', 'bd-20261212-vikings-beat-patriots-10-9', 'Patriots vs. Vikings score: Minnesota''s defense bails out mistake-prone offense in ugly ''TNF'' win', 'https://www.cbssports.com/nfl/news/patriots-vs-vikings-live-updates-score-highlights-tnf/live/', 'CBS Sports', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. Live blog, 12:11 a.m. ET Dec. 11. Source of DeVito''s 16-of-33, 163 yards, two interceptions. Times the interception at about 1:18 left, which conflicts with NBC; flagged for the editor.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-vikings-beat-patriots-10-9-ev1', 'bd-20261212-vikings-beat-patriots-10-9', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-bruins-beat-lightning-5-1', 'bruins-beat-lightning-5-1-tampa-december-10-2026-dipietro-minten-poitras-peterka-geekie', 'newsroom', 'news_story', 'nhl', 'EDITORIAL_REVIEW', 0, 'Bruins beat the Lightning 5-1 in Tampa behind Michael DiPietro and five different scorers', 'Fraser Minten, Matthew Poitras, JJ Peterka, Marat Khusnutdinov and Morgan Geekie scored on Thursday, Dec. 10. Boston hosts New Jersey on Saturday, Dec. 12, at 1 p.m.', 'The Boston Bruins beat the Tampa Bay Lightning 5-1 on Thursday night, Dec. 10, at Benchmark International Arena in Tampa, the Associated Press reported, closing a road trip with a win.

Goalie Michael DiPietro made 33 saves, the AP reported; 98.5 The Sports Hub said he stopped 32 of 33 shots for his sixth win of the season.

## The goals

- Fraser Minten opened the scoring at 4:44 of the first period, set up by Connor Clifton.
- Matthew Poitras tipped in a Frederic Brunet point shot at 13:31 of the first.
- Yanni Gourde scored Tampa Bay''s only goal later in the first period.
- JJ Peterka scored on a one-timer during a 5-on-3 in the second period.
- Marat Khusnutdinov was awarded an empty-net goal with 6:48 left after he was hooked on the play.
- Morgan Geekie made it 5-1 with 5:25 to go.

Minten, Peterka and Geekie each had a goal and an assist, the AP reported. Andrei Vasilevskiy made 26 saves for Tampa Bay.

## Injuries

Boston played without David Pastrnak, who was placed on injured reserve on Wednesday, Dec. 9, the AP reported. Nikita Zadorov left with an upper-body injury, and Tanner Jeannot and Will Borgen missed the game with illness.

The Bruins host the New Jersey Devils at TD Garden on Saturday, Dec. 12, at 1 p.m.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/c/ca/Amalie_Arena.jpg', 'The Tampa Bay Lightning''s arena in Tampa, now Benchmark International Arena (file photo). Via Wikimedia Commons (File:Amalie_Arena.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 7, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-bruins-beat-lightning-5-1-src1', 'bd-20261212-bruins-beat-lightning-5-1', 'Bruins roll past the Lightning 5-1 as DiPietro shines with 33 saves (AP)', 'https://turnto10.com/sports/boston-bruins/bruins-roll-past-the-lightning-5-1-as-dipietro-shines-with-33-saves-december-10-2026', 'NBC 10 WJAR (Associated Press)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. AP story by Erik Erlendsson, 10:18 p.m. Dec. 10. Source of scorers, times, saves, injuries and next game.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-bruins-beat-lightning-5-1-src2', 'bd-20261212-bruins-beat-lightning-5-1', 'Bruins grind out 5-1 win over Lightning', 'https://985thesportshub.com/2026/12/10/bruins-lightning-recap-5-1-win/', '98.5 The Sports Hub', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. By Ty Anderson, 9:50 p.m. Dec. 10. Source of 32-of-33 save count, sixth win, and 1 p.m. Saturday start.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-bruins-beat-lightning-5-1-ev1', 'bd-20261212-bruins-beat-lightning-5-1', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-red-sox-acquire-serretti', 'red-sox-acquire-danny-serretti-diamondbacks-complete-johan-oviedo-trade-mlb-lockout-december-11-2026', 'newsroom', 'news_story', 'mlb', 'EDITORIAL_REVIEW', 0, 'Red Sox get infielder Danny Serretti from Arizona to finish the Johan Oviedo trade during the lockout', 'The deal went through on Friday, Dec. 11, because Serretti was not on Arizona''s 40-man roster, NESN reported.', 'The Boston Red Sox acquired minor league infielder Danny Serretti from the Arizona Diamondbacks on Friday, Dec. 11, completing the November trade that sent pitcher Johan Oviedo to Arizona, NESN reported, citing MassLive''s Sean McAdam.

Boston had already received left-hander Luke Dotson in the deal. Serretti was the last piece.

## Who he is

Serretti, 26, is a switch-hitting infielder. He hit .287 with 19 home runs and 59 RBIs in 2026 between Double-A Amarillo and Triple-A Reno, according to NESN. Detroit drafted him in the sixth round in 2022, and Arizona took him in the Triple-A phase of the Rule 5 draft in December 2025.

## Trading during a lockout

Major League Baseball''s lockout began on Wednesday, Dec. 2, NESN reported. Teams cannot make moves involving players on 40-man rosters while it lasts, but Serretti was not on Arizona''s 40-man roster, so the trade could be completed.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/a/a0/Fenway_Park_at_night.jpg', 'Fenway Park at night (file photo). Via Wikimedia Commons (File:Fenway_Park_at_night.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 6, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-red-sox-acquire-serretti-src1', 'bd-20261212-red-sox-acquire-serretti', 'Red Sox Acquire Minor League Infielder, Completing Trade With Diamondbacks', 'https://nesn.com/boston-red-sox/news/red-sox-acquire-minor-league-infielder-complete-diamondbacks-trade/22162feee365c6d84d3f6f3d', 'NESN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. By Ryleigh Tupper, 5:44 p.m. ET Dec. 11. Source of all facts, citing MassLive.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-red-sox-acquire-serretti-ev1', 'bd-20261212-red-sox-acquire-serretti', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-mit-data-center-nox-from-space', 'mit-study-satellite-detects-nitrogen-oxide-pollution-ai-data-center-colossus-2-memphis-tempo', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT study uses a NASA satellite to spot nitrogen oxide pollution from an AI data center in Memphis', 'Researchers estimate the Colossus 2 site emitted about 870 kilograms of nitrogen oxides an hour, about 19 times what standard pollution controls would allow.', 'A NASA satellite can detect air pollution from a single large AI data center, according to a study by MIT engineers reported by MIT News on Wednesday, Dec. 9.

The team used the satellite to estimate nitrogen oxide (NOx) emissions at the Colossus 2 data center in Memphis, Tennessee, which began operating in January 2026 and runs mainly on temporary gas turbines. The study, "Quantifying AI data center nitrogen oxide (NOx) emissions from space," appears in the Proceedings of the National Academy of Sciences.

## How they measured it

The researchers used NASA''s TEMPO instrument, launched in April 2023, which measures air pollution over North America every hour. They gathered hourly readings from August 2025 to August 2026 and combined them into two-week averages, adjusted for wind direction.

To check the method, they ran the same analysis on seven U.S. power plants that report measurements from their smokestacks, then calibrated the satellite estimates against those numbers, MIT News reported.

## What they found

- The site emitted an average of about 870 kilograms of NOx per hour over the study period.
- The highest rate, about 1,250 kilograms per hour, came in August 2026.
- The average was about 19 times what the site would be expected to emit with turbines fitted with standard emissions controls.

As of July 2026, 14 of the site''s 69 turbines had selective catalytic reduction, a control that can remove more than 90% of nitrogen oxides, MIT News said.

"Turbines that are not equipped with this technology will emit a lot of NOx, which is what we''re seeing," said Daniel Varon, an MIT assistant professor of aeronautics and astronautics and a study author. Graduate student Kevin Gauld led the work, with researchers from the nonprofit Carbon Mapper.

## Limits

This is an observational study based on satellite data, not direct stack measurements at the site. Each satellite reading covers about 4 square kilometers, and the authors describe single passes as "noisy and coarse," which is why they averaged over two weeks. Varon said he hopes emissions will fall as the site''s turbines are upgraded.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/8/8a/Gas_Turbine_Power_Plant.JPG', 'A gas turbine power plant (file photo, not the Memphis site). Via Wikimedia Commons (File:Gas_Turbine_Power_Plant.JPG). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 7, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-mit-data-center-nox-from-space-src1', 'bd-20261212-mit-data-center-nox-from-space', 'Data centers can produce pollution that is detectable from space, MIT study finds', 'https://news.mit.edu/2026/data-centers-can-produce-pollution-detectable-from-space-1208', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. By Jennifer Chu, Dec. 9, 2026. Paper: "Quantifying AI data center nitrogen oxide (NOx) emissions from space," PNAS. MIT News photo (Getty Images) not used.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-mit-data-center-nox-from-space-ev1', 'bd-20261212-mit-data-center-nox-from-space', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from primary sources; awaiting editor approval', '2026-12-12T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261212-mit-meridian-robot-navigation-no-gps', 'mit-meridian-robot-navigation-without-gps-aerial-images-cross-view-geo-localization', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT''s Meridian system lets a robot find itself without GPS by matching the ground to aerial photos', 'In field tests in a park, a wilderness camp and forests near Boston, a four-wheeled rover placed itself within about 2 meters of its true location.', 'MIT engineers have built a navigation system that lets robots work out where they are without GPS by comparing what they see on the ground with satellite or drone images, MIT News reported on Thursday, Dec. 10.

The system, called Meridian, is described in the journal IEEE Robotics and Automation Letters in a paper titled "Meridian: Metric-Semantic Primitive Matching for Cross-View Geo-Localization Beyond Urban Environments."

## How it works

Meridian turns an aerial image, such as a Google Earth view, into a simple map of lines and dots. Lines are continuous borders like field edges or trails; dots are distinct objects like trees or park benches. The robot turns its own camera views into the same kind of map and uses its wheel odometry, meaning how far it has driven and turned, to place those features along its path. The software then looks for the stretch of aerial map that matches.

Many earlier systems were trained on roads and buildings. Meridian does not need training and is meant for unstructured places like woods and fields, MIT News said.

## Field results

The team tested a four-wheeled rover in a park, a wilderness camp and forested areas near Boston, plus a demonstration on MIT''s campus. In every setting the rover located itself to within about 2 meters, even when the aerial image was taken in a different season, with leaves on the trees, than the ground views.

"It expands the capability for navigation in places where GPS is not accessible," said Jonathan How, the Ford Professor of Aeronautics and Astronautics, who led the work with graduate student Mason Peterson.

## What comes next

The system is still a research prototype, not a GPS replacement. The researchers see uses in remote or GPS-denied areas on Earth and, eventually, on the moon and Mars. "Planetary exploration would be a really exciting use case for Meridian," Peterson said.

The work was supported in part by the U.S. Army Research Laboratory and Singapore''s Defense Science and Technology Agency, with co-authors from the University of Pennsylvania and the Army lab.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/a/a8/Lunar_Electric_Rover_2008_desert_testing.jpg', 'NASA''s Lunar Electric Rover during desert field testing in 2008 (file photo, not the MIT rover). Via Wikimedia Commons (File:Lunar_Electric_Rover_2008_desert_testing.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-12.sql', 7, 0, 'newsroom-assistant', '2026-12-12T11:00:00.000Z', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261212-mit-meridian-robot-navigation-no-gps-src1', 'bd-20261212-mit-meridian-robot-navigation-no-gps', 'No GPS? No problem.', 'https://news.mit.edu/2026/no-gps-no-problem-1210', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-12T11:00:00.000Z', 'Opened and read on 2026-12-12. By Jennifer Chu, Dec. 10, 2026. Paper: "Meridian: Metric-Semantic Primitive Matching for Cross-View Geo-Localization Beyond Urban Environments," IEEE Robotics and Automation Letters. MIT News photo not used.', 'newsroom-assistant', '2026-12-12T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261212-mit-meridian-robot-navigation-no-gps-ev1', 'bd-20261212-mit-meridian-robot-navigation-no-gps', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from primary sources; awaiting editor approval', '2026-12-12T11:00:00.000Z');
