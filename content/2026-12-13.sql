-- Newsroom drafts for 2026-12-13 (Sunday), prepared the morning of Dec. 13 for editor approval. Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Dates are written as days ("Saturday, Dec. 12"), never "today" or "tonight", so they stay right at release.
-- Each photo file name was found in Wikimedia Commons search results and checked against every image URL in content/, seed/, src/ and public/; none is reused.
-- Commons file pages could not be opened from the newsroom sandbox on this run, so the URLs are original-file URLs built from file names (MD5 path). The editor must confirm each loads and check its author and licence on the file page before approval.
-- Results only: Heisman (Saturday night, Dec. 12), Army-Navy and Devils-Bruins (Saturday, Dec. 12). No game previews. This package adds no product images or ads.
-- Proposed front-page lead: bd-20261213-trump-signs-stopgap-march-19 (alternate: bd-20261213-judge-murphy-blocks-hud-mixed-status-rule).

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-trump-signs-stopgap-march-19', 'trump-signs-stopgap-funding-bill-saturday-december-12-2026-no-shutdown-march-19-deadline', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump signs stopgap on Saturday, Dec. 12, ending the shutdown threat until Friday, March 19', '"There''ll be no shutdown," the president said as he left for the Army-Navy game. The next funding fight lands in front of a Democratic Congress.', 'President Donald Trump signed the short-term spending bill on Saturday, Dec. 12, keeping the federal government open after Congress sent it to him late Friday, the Associated Press and TIME reported.

"There''ll be no shutdown," Trump told reporters as he left the White House for the Army-Navy game, according to the AP. He added, "We''ll be talking about it next year."

## What the law does

The measure funds most federal agencies at current levels through Friday, March 19, 2027, the AP reported. It also gives a full year of money to the Department of Veterans Affairs, military construction projects and the legislative branch.

TIME reported one smaller change tucked into the bill: the president, rather than the Librarian of Congress, will now appoint the Register of Copyrights, subject to Senate confirmation.

## How it got there

The Senate passed the bill 82-14 on Friday night, Dec. 11, hours before the midnight deadline, after the House approved it 344-74 on Wednesday, Dec. 9, TIME reported. TIME described the narrower bill as a win for outgoing House Speaker Mike Johnson, who had pushed for it.

Sen. Rick Scott, R-Fla., held up the vote for hours over his bill to make daylight saving time permanent, then relented after Trump posted that he did not want to distract the Senate from keeping the government open, according to the AP and TIME. The daylight saving bill was not included.

## What was left out

Senate Democrats blocked a broader year-end package, the AP reported. Republicans had wanted to attach the annual defense bill, but Democrats demanded limits on money for offensive operations in the Iran war, and the two sides did not reach a deal.

## What comes next

The March 19 date sets up the next deadline. By then the balance of power will have shifted: Democrats won control of both chambers in the November midterms and take over in January, the AP reported.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/8/8f/White_House_South_Portico.jpg', 'The South Portico of the White House (file photo). Via Wikimedia Commons (File:White_House_South_Portico.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 9, 1, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-trump-signs-stopgap-march-19-src1', 'bd-20261213-trump-signs-stopgap-march-19', 'Trump signs bill that keeps the government open and averts shutdown. The next deadline is in March', 'https://www.news4jax.com/business/2026/12/12/trump-signs-bill-that-keeps-the-government-open-and-averts-shutdown-the-next-deadline-is-in-march/', 'Associated Press (via News4JAX)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. AP story published 12:59 p.m. Dec. 12. Source of the Saturday signing, both Trump quotes, the March 19 date, full-year VA/military construction/legislative branch money, the Iran war dispute and the January Democratic takeover.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-trump-signs-stopgap-march-19-src2', 'bd-20261213-trump-signs-stopgap-march-19', 'Trump Signs Stopgap Funding Bill to Prevent Government Shutdown', 'https://time.com/article/2026/12/12/trump-signs-stopgap-funding-bill-to-fund-government-through-march/', 'TIME', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Published Dec. 12. Source of the 82-14 and 344-74 votes, the Register of Copyrights change, the Scott daylight saving hold and the description of the bill as a win for Johnson.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-trump-signs-stopgap-march-19-ev1', 'bd-20261213-trump-signs-stopgap-march-19', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-congress-national-security-logjam', 'congress-national-security-logjam-ndaa-fisa-702-iran-war-funding-december-2026', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'With the shutdown off the table, Congress faces a national security logjam in its final days of 2026', 'The $1.15 trillion defense policy bill has not advanced in either chamber, surveillance powers lapse into a court-ordered extension, and Iran war talks have all but collapsed.', 'The stopgap that kept the government open did nothing for a stack of national security bills, and lawmakers have only days left in the year to move them, The Washington Post reported on Saturday, Dec. 12.

## The defense bill

The annual defense policy bill, known as the NDAA, has passed for more than 60 consecutive years. This year''s $1.15 trillion version has not advanced in either chamber, the first time in 65 years the Pentagon bill has stalled that way, according to the Post. A House vote to take up the bill failed on Thursday, Dec. 10.

Republicans in both chambers released nearly final text of the bill without restrictions on the Iran war, the Post reported.

## Iran war talks

Democrats had offered money to help replenish the Pentagon''s stock of precision weapons in exchange for limits on the war. Those talks all but collapsed in the week of Dec. 7, the Post reported. Sen. Tim Kaine, D-Va., said in a statement late Friday, Dec. 11, that a bipartisan negotiation to prohibit war funding was making progress and that he would push to pass it before the session ends.

On Wednesday, Dec. 9, President Donald Trump said on social media that he would resist Democrats'' calls to bring the troops home, according to the Post.

## Surveillance law

Congress repeatedly failed to renew Section 702 of the Foreign Intelligence Surveillance Act this year. A secret court has ruled that the program can keep running until March without lawmakers'' approval, the Post reported.

## What happens in January

"The Senate''s running out of time for this year," Majority Leader John Thune, R-S.D., said, according to the Post. Any bill that does not pass now carries over to a new Congress in which Democrats hold large majorities in both chambers, and its fate would depend on a deal between that Congress and the Trump administration.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/d/da/The_Pentagon_DCA_08_2010_9854.jpg', 'The Pentagon, Arlington, Va. (file photo). Via Wikimedia Commons (File:The_Pentagon_DCA_08_2010_9854.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 8, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-congress-national-security-logjam-src1', 'bd-20261213-congress-national-security-logjam', 'Congress faces a national security logjam with days left this year', 'https://www.spokesman.com/stories/2026/dec/12/congress-faces-a-national-security-logjam-with-day/', 'The Washington Post (via The Spokesman-Review)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. By Noah Robertson, updated 2:31 p.m. Dec. 12. Source of the $1.15 trillion NDAA figure, 65-year mark, failed Thursday House vote, Iran talks, FISA 702 court ruling, Thune quote, Kaine statement and Trump social media post.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-congress-national-security-logjam-ev1', 'bd-20261213-congress-national-security-logjam', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-louisiana-runoffs-firment-miguez', 'louisiana-house-runoffs-december-12-2026-firment-miguez-win-final-midterm-seats', 'newsroom', 'news_story', 'elections', 'EDITORIAL_REVIEW', 0, 'Republicans Gabe Firment and Blake Miguez win Louisiana runoffs, settling the last House seats of the midterms', 'The Saturday, Dec. 12, results leave Democrats with 260 House seats to 175 for Republicans when the new Congress meets in January, CBS News reported.', 'Republicans won both Louisiana congressional runoffs on Saturday, Dec. 12, the last two House races of the 2026 midterms, CBS News projected.

## The two races

- **5th District:** Republican Gabe Firment defeated Democrat Pat Moore, a state lawmaker. Firment replaces Rep. Julia Letlow, a Republican who was elected to the U.S. Senate in November.
- **6th District:** Republican Blake Miguez defeated Democrat Chauna Banks, a mental health counselor and former local elected official. Miguez replaces Rep. Cleo Fields, a Democrat who chose not to run again after his majority-Black district was redrawn.

Republicans redrew Louisiana''s congressional map in May, and the two runoffs give the party a net gain of one seat in the state, CBS reported. CBS had not published vote percentages as of its last update at 11:11 p.m. Eastern on Saturday.

## Who weighed in

Trump endorsed both Republicans. "So proud of them," he wrote on Truth Social, according to CBS. Kamala Harris backed the Democratic candidates, and Illinois Gov. JB Pritzker helped them through a super PAC, CBS reported.

## The House that takes over in January

With the last seats filled, Democrats will hold 260 seats to 175 for Republicans, their largest House majority since 1990, according to CBS. In Louisiana''s Senate race in November, Democrats lost narrowly, by less than two points.

Baton Rouge station WAFB listed the same matchups on its results page.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/2/26/Louisiana_State_Capitol,_Baton_Rouge.jpg', 'The Louisiana State Capitol in Baton Rouge (file photo). Via Wikimedia Commons (File:Louisiana_State_Capitol,_Baton_Rouge.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 8, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-louisiana-runoffs-firment-miguez-src1', 'bd-20261213-louisiana-runoffs-firment-miguez', 'Republicans win last 2 House seats of midterms in Louisiana runoffs, CBS News projects', 'https://www.cbsnews.com/news/louisiana-house-runoffs-republicans-win-midterm-seats/', 'CBS News / AP', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Updated 11:11 p.m. ET Dec. 12. Source of both winners and opponents, Letlow and Fields context, May redistricting, Trump quote, Harris and Pritzker roles, 260-175 House count and Senate race margin. No vote percentages given.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-louisiana-runoffs-firment-miguez-src2', 'bd-20261213-louisiana-runoffs-firment-miguez', 'Louisiana election results: Congressional, mayoral and local races decided', 'https://www.wafb.com/2026/12/13/louisiana-runoff-election-results-6th-congressional-district-central-mayor/', 'WAFB', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Results page; listed the 5th (Moore vs. Firment) and 6th (Banks vs. Miguez) matchups. Results were still pending when read.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-louisiana-runoffs-firment-miguez-ev1', 'bd-20261213-louisiana-runoffs-firment-miguez', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-judge-murphy-blocks-hud-mixed-status-rule', 'boston-judge-brian-murphy-blocks-hud-rule-mixed-status-families-housing-aid-december-11-2026', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Boston federal judge blocks HUD rule that would have cut housing aid to mixed-status families', 'Judge Brian Murphy halted the rule on Friday, Dec. 11, days before it was set to take effect on Monday, Dec. 14. HUD says up to 80,000 people could be affected.', 'A federal judge in Boston on Friday, Dec. 11, blocked a Department of Housing and Urban Development rule that would have stripped subsidized housing from families in which some members lack eligible immigration status, Reuters and the Associated Press reported.

U.S. District Judge Brian Murphy postponed the rule while the lawsuit goes forward. It had been set to take effect on Monday, Dec. 14.

## What the rule would do

The rule, adopted by HUD in November, requires every member of a family in a subsidized unit to be a U.S. citizen or have eligible immigration status, Reuters reported. Mixed-status families would get limited help for 60 days while they document their status. After that they could face eviction, though HUD could grant deferrals of up to 18 months. The AP reported that the earliest eviction cases could start is March 14, 2027.

HUD estimated that nearly 80,000 people in mixed-status households would be affected, according to Reuters. The plaintiffs, citing HUD data, put the number at as many as 80,000 people, including 35,000 children, the AP reported.

## Why the judge stepped in

Murphy found the plaintiffs likely to win their argument that the rule conflicts with a 1980 housing law that authorizes help for mixed-status families, Reuters reported. "Plaintiffs have persuasively argued, and HUD appears to concede, that the rule will result in homelessness, displacement, and family separation," he wrote.

The suit was brought by tenant and immigrant rights groups, including the Massachusetts Union of Public Housing Tenants, according to Reuters. The AP said it is one of four lawsuits against the rule.

## The administration''s response

HUD Secretary Scott Turner said the agency would not compromise on keeping aid for eligible citizens, the AP reported. "America is not a piggybank for ineligible foreign nationals," he said. HUD had argued that families had time to find housing. Neither outlet reported whether the government will appeal.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/1/11/2017_Moakley_US_Courthouse_from_Boston_Harbor.jpg', 'The John Joseph Moakley U.S. Courthouse on Boston Harbor (file photo). Via Wikimedia Commons (File:2017_Moakley_US_Courthouse_from_Boston_Harbor.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 8, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-judge-murphy-blocks-hud-mixed-status-rule-src1', 'bd-20261213-judge-murphy-blocks-hud-mixed-status-rule', 'US judge blocks Trump rule ending housing aid for mixed immigration status families', 'https://kfgo.com/2026/12/11/us-judge-blocks-trump-rule-ending-housing-aid-for-mixed-immigration-status-families/', 'Reuters (via KFGO)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. By Nate Raymond, Dec. 11. Source of the ruling, Monday effective date, 60-day and 18-month terms, nearly 80,000 estimate, 1980 law reasoning, judge quote and plaintiffs.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-judge-murphy-blocks-hud-mixed-status-rule-src2', 'bd-20261213-judge-murphy-blocks-hud-mixed-status-rule', 'Federal judge halts HUD rule that would have stripped assistance from mixed-status families', 'https://www.wftv.com/news/business/federal-judge-halts/52QRBS4TCE5TNEX2ZODBQKUNG4/', 'Associated Press (via WFTV)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. By Michael Casey, 9:06 p.m. ET Dec. 11. Source of the March 14 earliest eviction date, 35,000 children figure, four lawsuits and the Turner quote.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-judge-murphy-blocks-hud-mixed-status-rule-ev1', 'bd-20261213-judge-murphy-blocks-hud-mixed-status-rule', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-jeremiah-smith-wins-heisman', 'jeremiah-smith-ohio-state-wins-2026-heisman-trophy-december-12-dampier-lopez-mensah', 'newsroom', 'news_story', 'college-football', 'EDITORIAL_REVIEW', 0, 'Ohio State receiver Jeremiah Smith wins the 2026 Heisman Trophy', 'Smith beat Utah quarterback Devon Dampier by 497 points on Saturday, Dec. 12, giving Ohio State its eighth Heisman, tied with USC for the most.', 'Ohio State wide receiver Jeremiah Smith won the Heisman Trophy on Saturday night, Dec. 12, at the ceremony in New York, NCAA.com and the FTW sports site reported.

Smith finished 497 points ahead of runner-up Devon Dampier, Utah''s quarterback, according to NCAA.com. Wake Forest quarterback Gio Lopez was third and Miami quarterback Darian Mensah fourth. FTW listed Georgia''s Gunnar Stockton fifth.

## The season

Smith caught 94 passes for 1,572 yards and 20 touchdowns, NCAA.com reported, leading the top tier of college football in receiving yards, receiving touchdowns and yards per game. His Ohio State career totals of 257 catches, 4,130 yards and 47 touchdowns are all school records.

He had already collected the Biletnikoff, Maxwell and Walter Camp awards and was named AP National Player of the Year, according to NCAA.com.

## History

The award is Ohio State''s eighth Heisman, tying USC for the most of any program, and the school''s first since 2006, NCAA.com reported. Receivers rarely win the trophy, which has gone mostly to quarterbacks and running backs.

FTW reported that Smith is expected to enter the 2027 NFL Draft.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/0/0c/Matt_Leinart''s_Heisman_Trophy.jpg', 'A Heisman Trophy on display (file photo of an earlier winner''s trophy). Via Wikimedia Commons (File:Matt_Leinart''s_Heisman_Trophy.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 8, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-jeremiah-smith-wins-heisman-src1', 'bd-20261213-jeremiah-smith-wins-heisman', 'Ohio State''s Jeremiah Smith wins 2026 Heisman Trophy', 'https://www.ncaa.com/news/football/article/2026-12-12/ohio-states-jeremiah-smith-wins-2026-heisman-trophy', 'NCAA.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Dec. 12. Source of the 497-point margin, finalists, season and career stats, awards, eighth Heisman and first since 2006.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-jeremiah-smith-wins-heisman-src2', 'bd-20261213-jeremiah-smith-wins-heisman', '2026 Heisman Trophy final votes revealed as Jeremiah Smith wins honor', 'https://sports.yahoo.com/college-football/articles/2026-heisman-trophy-final-votes-010432833.html', 'FTW (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Dec. 12. Source of the New York ceremony, Stockton fifth place and NFL Draft expectation.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-jeremiah-smith-wins-heisman-ev1', 'bd-20261213-jeremiah-smith-wins-heisman', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-army-beats-navy-27-24', 'army-beats-navy-27-24-127th-army-navy-game-metlife-stadium-december-12-2026', 'newsroom', 'news_story', 'college-football', 'EDITORIAL_REVIEW', 0, 'Army beats Navy 27-24 at MetLife Stadium, winning on a late field goal after a forced fumble', 'Bryson Luter ran for a career-high 188 yards and Army ended a two-game skid in the 127th meeting on Saturday, Dec. 12. Trump handled the coin toss.', 'Army beat Navy 27-24 in the 127th Army-Navy Game on Saturday, Dec. 12, at MetLife Stadium in East Rutherford, N.J., Military Times reported. A crowd of 82,312 watched, and President Donald Trump took part in the ceremonial coin toss.

## How it went

Army opened the scoring on a 57-yard touchdown run by Bryson Luter, who finished with a career-high 188 rushing yards. The teams traded touchdowns, and Navy''s Nolan Bartley kicked a 53-yard field goal, the longest in the rivalry''s history, to tie it 17-17 at halftime.

Navy quarterback Jackson Gutierrez threw a 66-yard touchdown pass to Casey Smith to start the second half. Army answered when Cale Hellums threw a 16-yard touchdown pass to freshman Noah Dolbin.

The deciding play came from Army''s Jack Bousum, who forced a Gutierrez fumble and recovered it. Army turned the takeaway into a 38-yard field goal for a 27-24 lead with 7:26 left, and the defense held from there.

## The numbers

Gutierrez completed 12 of 19 passes for 173 yards and three touchdowns and ran for 118 yards. He was the first quarterback to throw three touchdown passes in an Army-Navy game since 1957, Military Times reported.

## What''s next

Army finished the regular season 7-5 and will play Virginia Tech in the Military Bowl in Annapolis on Monday, Dec. 28. Navy finished 5-7.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/2/24/MetLife_Stadium_Exterior.jpg', 'MetLife Stadium in East Rutherford, N.J. (file photo). Via Wikimedia Commons (File:MetLife_Stadium_Exterior.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 8, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-army-beats-navy-27-24-src1', 'bd-20261213-army-beats-navy-27-24', 'Army beats Navy 27-24 in 127th clash', 'https://www.navytimes.com/news/your-navy/2026/12/12/army-beats-navy-27-24-in-127th-clash/', 'Military Times (Navy Times)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. By J.D. Simkins, Dec. 12. Source of every score, play, stat, attendance, coin toss and bowl game.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-army-beats-navy-27-24-ev1', 'bd-20261213-army-beats-navy-27-24', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-devils-beat-bruins-5-3', 'devils-beat-bruins-5-3-td-garden-december-12-2026-meier-short-handed-geekie-zadorov-surgery', 'newsroom', 'news_story', 'nhl', 'EDITORIAL_REVIEW', 0, 'Devils beat Bruins 5-3 at TD Garden for their 10th straight win; Zadorov out at least two months', 'Timo Meier scored twice, including the first short-handed goal of his career, as New Jersey moved to 25-8-0 on Saturday, Dec. 12.', 'The New Jersey Devils beat the Bruins 5-3 at TD Garden on Saturday afternoon, Dec. 12, extending their winning streak to 10 games, NHL.com and ESPN reported.

## How it went

Marc McLaughlin put New Jersey ahead 2:56 into the game. Charlie McAvoy tied it on a power play at 7:19, but Timo Meier scored short-handed with 1:14 left in the first period, the first short-handed goal of his 731-game career, according to NHL.com.

Jack Hughes and Luke Hughes scored 36 seconds apart early in the second period to make it 4-1. Casey Mittelstadt pulled Boston within two, and Meier answered with a power-play goal for a 5-2 lead. Morgan Geekie scored for the Bruins 3:34 into the third period, but they got no closer.

Jeremy Swayman made 19 saves for Boston. Connor Hellebuyck stopped 17 shots for New Jersey.

## Injury news

Bruins defenseman Nikita Zadorov will miss at least two months after surgery on a fractured right forearm, NHL.com and ESPN reported.

## Where they stand

The Bruins fell to 18-12-1. The Devils, at 25-8-0, are off to the best start in franchise history and have scored five or more goals in six straight games, a franchise first, ESPN reported. Boston was scheduled to play at Carolina on Sunday, Dec. 13.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/d/d9/Prudential_Center_hockey_rink.jpg', 'The hockey rink at Prudential Center, the Devils'' home arena in Newark, N.J. (file photo). Via Wikimedia Commons (File:Prudential_Center_hockey_rink.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 8, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-devils-beat-bruins-5-3-src1', 'bd-20261213-devils-beat-bruins-5-3', 'Meier, Devils top Bruins, extend win streak to 10', 'https://www.nhl.com/news/new-jersey-devils-boston-bruins-game-recap-december-12-2026', 'NHL.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Dec. 12 recap. Source of goal times, Meier career note, goalies, records and Zadorov surgery.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-devils-beat-bruins-5-3-src2', 'bd-20261213-devils-beat-bruins-5-3', 'Devils 5-3 Bruins (Dec 12, 2026) Game Recap', 'https://www.espn.com/nhl/recap?gameId=401892909', 'ESPN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Dec. 12 recap. Confirms linescore; source of franchise-best start, six straight five-goal games and next game at Carolina.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-devils-beat-bruins-5-3-ev1', 'bd-20261213-devils-beat-bruins-5-3', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-mit-stellar-reactions-omega-nif', 'mit-psfc-gatu-johnson-fusion-lasers-omega-nif-recreate-stellar-nuclear-reactions', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT physicists use fusion lasers to recreate the nuclear reactions inside stars', 'A team led by Maria Gatu Johnson is running experiments at the OMEGA laser in Rochester and the National Ignition Facility to measure reactions that build the elements.', 'Researchers at MIT''s Plasma Science and Fusion Center are borrowing the giant lasers built for fusion energy research to study how stars make the elements, MIT News reported on Friday, Dec. 11.

The work is a set of experiments in progress, not a finished result. The team has not reported new measurements yet.

## The idea

Inside stars, light atomic nuclei fuse into heavier ones. Many of those reactions are hard to measure on Earth because they happen at energies and densities that ordinary particle accelerators struggle to reach. Laser-driven fusion experiments, which crush tiny fuel capsules into hot, dense plasma, can come closer to stellar conditions.

"We''re tackling some age-old questions in a new way," said Maria Gatu Johnson, the center''s assistant director, according to MIT News.

## The experiments

The group works at the University of Rochester''s OMEGA laser facility and at Lawrence Livermore National Laboratory''s National Ignition Facility. MIT News described four projects:

- Graduate student Andrew Lanzrath is measuring the energies of protons released when two helium-3 nuclei fuse, a step in the chain of reactions that powers the sun.
- Postdoc Shahina is investigating why earlier OMEGA experiments with deuterium and carbon-13 produced fewer reactions than predicted, as groundwork for studying the carbon-nitrogen-oxygen cycle that powers heavier stars.
- Lanzrath and Livermore''s Justin Jeet are preparing an experiment on electron screening, the way surrounding electrons change reaction rates.
- Postdoc Nick Schwartz and Rochester''s Chad Forrest are testing ways to slow neutrons so the National Ignition Facility can be used for neutron-capture experiments.

## Why it is hard

The uncertainties are large. "Our theoretical calculations can be up to a hundred percent off," Schwartz said, according to MIT News.

The project is funded by a National Science Foundation grant, with an MIT seed grant supporting a collaboration with Imperial College London.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/7/7c/National_Ignition_Facility''s_target_chamber.jpg', 'The target chamber of the National Ignition Facility at Lawrence Livermore National Laboratory (file photo). Via Wikimedia Commons (File:National_Ignition_Facility''s_target_chamber.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 7, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-mit-stellar-reactions-omega-nif-src1', 'bd-20261213-mit-stellar-reactions-omega-nif', 'From Earth, a new view of the universe', 'https://news.mit.edu/2026/from-earth-new-view-of-universe-1211', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Boston Daily title: "MIT physicists use fusion lasers to recreate the nuclear reactions inside stars." By Julianna Mullen, MIT Plasma Science and Fusion Center, Dec. 11. Full article read. Experiments in progress; no new results reported. MIT photo (Jake Deats) not used.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-mit-stellar-reactions-omega-nif-ev1', 'bd-20261213-mit-stellar-reactions-omega-nif', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from primary sources; awaiting editor approval', '2026-12-13T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261213-mit-algopilot-llm-strategy', 'mit-algopilot-guides-large-language-models-choose-problem-solving-strategy-neurips', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT''s AlgoPilot nearly doubles AI accuracy on complex planning problems by choosing the right strategy first', 'The system picks whether a language model should reason in words, write code or call an engineering solver. Average accuracy rose from about 38 percent to 72 percent on 13 benchmarks.', 'Researchers at MIT, Harvard and the MIT-IBM Computing Research Lab have built a system that helps large language models choose how to attack a hard problem before they try to solve it, MIT News reported on Thursday, Dec. 10.

## The problem

Language models often stumble on multistep tasks such as robot planning or supply chain optimization. Some of those problems are best solved by reasoning in plain language, others by writing code, and others by handing the math to a specialized solver. Models tend to pick poorly on their own.

## How AlgoPilot works

The system has three parts, according to MIT News:

- **SteerLLM**, a small fine-tuned model, picks one of five approaches: natural language, code generation or one of three types of engineering solvers. It also decides whether extra guidance is needed.
- **GuideLLM**, another small fine-tuned model, writes step-by-step instructions for setting up the problem.
- **ExecuteLLM** formulates the problem for the chosen method and runs the solver.

"Guidance is often needed for more complex problems," said lead author Yilun Hao, an MIT aeronautics and astronautics graduate student, according to MIT News.

## The results

Tested on 13 benchmark datasets covering 66 problem types, AlgoPilot raised average model accuracy from about 38 percent to 72 percent, MIT News reported. It also beat a leading prompting method by nearly 12 percent and held up on reworded problems and on domains it had not seen in training. The two small steering models also worked with other language models doing the execution.

The results come from benchmark tests, not deployed systems. The team said fine-tuning GuideLLM was the hardest part. Next it plans to tackle problems that take several rounds, mix more than one approach, or involve visual reasoning.

The work, led by senior author Chuchu Fan, an associate professor of aeronautics and astronautics, is being presented at the NeurIPS conference.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/8/8a/Person_walking_between_Hopper_Cray_XE6_racks.jpg', 'Supercomputer racks at a U.S. national laboratory (file photo). Via Wikimedia Commons (File:Person_walking_between_Hopper_Cray_XE6_racks.jpg). Licence to be confirmed by the editor on the file page; Commons could not be opened from the newsroom sandbox on this run.', 'licensed', 'newsroom', 'content/2026-12-13.sql', 7, 0, 'newsroom-assistant', '2026-12-13T11:00:00.000Z', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261213-mit-algopilot-llm-strategy-src1', 'bd-20261213-mit-algopilot-llm-strategy', 'Reasoning system guides LLMs to choose the best problem-solving strategy', 'https://news.mit.edu/2026/reasoning-system-guides-llms-choose-best-problem-solving-strategy-1210', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-13T11:00:00.000Z', 'Opened and read on 2026-12-13. Boston Daily title: "MIT''s AlgoPilot nearly doubles AI accuracy on complex planning problems by choosing the right strategy first." By Adam Zewe, Dec. 10. Full article read. Paper: arXiv 2611.04079, NeurIPS. MIT/Getty image not used.', 'newsroom-assistant', '2026-12-13T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261213-mit-algopilot-llm-strategy-ev1', 'bd-20261213-mit-algopilot-llm-strategy', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from primary sources; awaiting editor approval', '2026-12-13T11:00:00.000Z');
