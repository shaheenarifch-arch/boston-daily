-- Newsroom drafts for 2026-12-14 (Monday), prepared the morning of Dec. 14 for editor approval.
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Dates are written as days ("Sunday, Dec. 13"), never "today" or "tonight". This package adds no product images or ads.
-- Each photo was checked against every image URL and file name in content/ and seed/; none is reused. Commons file pages could not be opened from the newsroom sandbox on this run, so Commons URLs are original-file URLs built from file names (MD5 path); licences were read on mirror copies where possible. The editor must confirm each image loads and check its author and licence on the file page before approval.
-- Sports photos marked DVIDS are U.S. military photos (public domain) of similar games, not these games; their credits say so.
-- Results only: Celtics-Nets and Bengals-Chiefs (Sunday, Dec. 13), BU-Northeastern and Boston College basketball (Saturday, Dec. 12). No game previews.
-- Held out: a Mark Kelly/Hegseth appeals-court story (only photo found was a portrait of the senator, and no replacement photo could be found on this run).
-- Proposed front-page lead: bd-20261214-g20-doral (alternate: bd-20261214-ndaa-veto).

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-g20-doral', 'trump-hosts-g20-summit-doral-miami-xi-modi-erdogan-december-14-2026', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump Opens G20 Summit at His Doral Resort on Monday, Dec. 14, With Xi Dinner Set for Tuesday', 'Leaders of the world''s largest economies gather at Trump National Doral Miami for two days of talks on trade and war, with Ukraine''s president not invited and South Africa shut out.', 'President Donald Trump began hosting leaders of the Group of 20 major economies at his Trump National Doral Miami resort on Monday, Dec. 14, for two days of talks expected to center on trade and relationship-building, Reuters reported. The summit closes out the U.S. turn at the G20 presidency; Britain takes over in 2027.

Trump arrived in South Florida on Sunday, Dec. 13, and met Saudi Arabia''s defense minister at Doral that day, according to Reuters. CBS Miami reported that 34 delegations are represented and that Chinese President Xi Jinping''s plane landed at Miami International Airport.

## A packed Monday schedule

According to Reuters, Trump''s Monday program includes the signing of a trade agreement with Vietnam, talks with Turkish President Tayyip Erdogan and a joint meeting with the leaders of Armenia, Azerbaijan, Uzbekistan and Kazakhstan. The full G20 leadership is then due at a dinner at Mar-a-Lago in Palm Beach, roughly 65 miles north of Doral.

Reuters reported that a trade deal with India could reach "substantial completion" during Prime Minister Narendra Modi''s visit, and that Trump said he would also meet the leaders of France and Italy. Asked about his main goal, Trump told reporters it was "just the relationships."

## Xi meeting on Tuesday

Trump is scheduled to have dinner with Xi at Doral on Tuesday night, Dec. 15, their fourth meeting of the year, Reuters reported. The White House described the session as fairly unscripted and said no major announcements are expected; artificial intelligence, the economy and the current trade arrangement are likely topics, and Trump expects to extend a truce that limits U.S.-China tariffs to 20%, according to the agency.

## Who is missing

Ukrainian President Volodymyr Zelenskiy was not invited; Trump has said Ukraine is not a G20 member, Reuters reported. South Africa, a founding member of the group, was excluded. Russian President Vladimir Putin may join by video, and British Prime Minister Andy Burnham said he would call out Russia''s invasion of Ukraine if Putin does, according to Reuters. No resolution of the war in Ukraine is expected.

Reuters described Trump as politically weakened after Republicans'' losses in the November midterm elections.

## Security around Doral

CBS Miami reported that five security checkpoints surround the Doral site, staffed by the Secret Service, Miami-Dade Sheriff''s deputies and Doral police, and that more road closures are planned for Monday and Tuesday. Reuters noted that a stretch of highway between Doral and Palm Beach will close for motorcades and that a stormy forecast could affect events.

The G20 is made up of 19 countries plus the European Union and the African Union, and accounts for about 85% of global economic output, according to Reuters.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/d/df/Doral_Golf_Resort_%26_Spa_Clubhouse_-_back.jpg', 'The clubhouse of the Doral golf resort in Doral, Florida, now Trump National Doral Miami, host of the 2026 G20 summit (file photo). Photo: Andreas Sandberg, CC BY-SA 3.0, via Wikimedia Commons (File:Doral_Golf_Resort_&_Spa_Clubhouse_-_back.jpg).', 'licensed', 'newsroom', 'content/2026-12-14.sql', 9, 1, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-g20-doral-src1', 'bd-20261214-g20-doral', 'Trump gathers world leaders in south Florida for G20 summit', 'https://kfgo.com/2026/12/14/trump-gathers-world-leaders-in-south-florida-for-g20-summit/', 'Reuters (via KFGO)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 14, 2026. Source of summit dates, Monday schedule, Mar-a-Lago dinner, Xi dinner Tuesday, tariff truce, Zelenskiy/South Africa/Putin details, Burnham remark, Trump quote, G20 statistics, highway closure.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-g20-doral-src2', 'bd-20261214-g20-doral', 'Trump opens G20 summit in South Florida as world leaders arrive in Miami', 'https://www.cbsnews.com/miami/news/trump-opens-g20-summit-in-south-florida-as-world-leaders-arrive-in-miami/', 'CBS Miami', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of 34 delegations, Xi plane landing at MIA, security checkpoints and road closures.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-g20-doral-ev1', 'bd-20261214-g20-doral', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; Reuters (via KFGO) for schedule, attendees and Xi dinner, CBS Miami for delegations count and security.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-ndaa-veto', 'trump-threatens-veto-ndaa-iran-war-limits-may-go-offensive-december-13-2026', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'Trump Says He May Veto $1.15 Trillion Defense Bill if It Limits Iran War Funding', 'Speaking at his Doral club on Sunday, Dec. 13, the president warned House Democrats that an amendment barring money for military force against Iran could sink the annual defense policy bill.', 'President Donald Trump said on Sunday, Dec. 13, that he may veto the annual National Defense Authorization Act if Congress uses it to restrict funding for the war against Iran, Reuters reported.

Asked by reporters at his golf club in Doral, Florida, whether he would veto a bill containing such limits, Trump said he might, adding that "we may go offensive and just finish it all up," according to Reuters. He spoke before meeting Saudi Arabia''s defense minister and ahead of the G20 summit he is hosting at the resort, where Iran was expected to be discussed.

## What Democrats are proposing

This year''s bill authorizes a record $1.15 trillion in military spending, Reuters reported. House Democrats have introduced an amendment that would bar funds for "uses of military force" in or against Iran without congressional authorization or a formal declaration of war.

Political.org reported that the amendment was introduced on Wednesday, Dec. 9, by five House Democrats: Gregory Meeks of New York, Jason Crow of Colorado, Adam Smith of Washington, Pat Ryan of New York and Jim Himes of Connecticut. According to that report, the measure would still allow force needed to defend the United States or an ally from imminent attack, and Smith has said a defense bill or broader package must include meaningful language to end the war to win his vote.

Smith and Meeks, the top Democrats on the House Armed Services and Foreign Affairs committees, did not immediately respond to requests for comment on Trump''s remarks, Reuters reported.

## Not yet a formal threat

Political.org noted that Trump''s comments stopped short of a formal veto threat.

## Who decides

Democrats won control of both chambers in the November midterm elections but do not take over until January, so the current Congress will decide the bill''s fate. Overriding a veto requires a two-thirds vote in both the House and the Senate.

The president''s remarks add a new obstacle to a defense bill that had already stalled in Congress in December, alongside fights over surveillance powers and money for the Iran war. Lawmakers averted a government shutdown on Saturday, Dec. 12, when Trump signed a stopgap funding bill that runs through Friday, March 19, 2027.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/7/72/U.S._Sailors_push_back_an_F-A-18C_Hornet_aircraft_assigned_to_Strike_Fighter_Squadron_%28VFA%29_146_on_the_flight_deck_on_board_the_aircraft_carrier_USS_Nimitz_%28CVN_68%29_in_the_U.S._5th_Fleet_area_of_responsibility_130817-N-AZ866-171.jpg', 'Sailors move an F/A-18C Hornet on the flight deck of the aircraft carrier USS Nimitz in the U.S. 5th Fleet area of responsibility, 2013 (file photo). Photo: MCSA Kelly M. Agee, U.S. Navy, public domain (US government work), via Wikimedia Commons (File:U.S._Sailors_push_back_an_F-A-18C_Hornet_aircraft_assigned_to_Strike_Fighter_Squadron_(VFA)_146_on_the_flight_deck_on_board_the_aircraft_carrier_USS_Nimitz_(CVN_68)_in_the_U.S._5th_Fleet_area_of_responsibility_130817-N-AZ866-171.jpg).', 'public_domain', 'newsroom', 'content/2026-12-14.sql', 8, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-ndaa-veto-src1', 'bd-20261214-ndaa-veto', 'Trump says he may veto defense spending bill if it restricts military action in Iran', 'https://kelo.com/2026/12/13/trump-says-he-may-veto-defense-spending-bill-if-it-restricts-military-action-in-iran/', 'Reuters (via KELO)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of Trump''s remarks and quote, Doral setting, $1.15 trillion figure, Democratic amendment, Smith and Meeks no comment.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-ndaa-veto-src2', 'bd-20261214-ndaa-veto', 'Trump says he may veto defense spending bill if it restricts military action in Iran', 'https://www.koreatimes.co.kr/world/20261214/trump-says-he-may-veto-defense-spending-bill-if-it-restricts-military-action-in-iran', 'Reuters (via The Korea Times)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 14, 2026 (KST). Confirms quote, amendment wording on ''uses of military force'' and Saudi meeting.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-ndaa-veto-src3', 'bd-20261214-ndaa-veto', 'Trump Says He May Veto Defense Bill If It Restricts Military Action Against Iran', 'https://political.org/2026/12/13/trump-says-he-may-veto-defense-bill-if-it-restricts-military-action-against-iran/', 'Political.org', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of amendment date and five sponsors, self-defense exemption, Smith''s stated position, and note that no formal veto threat was issued.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-ndaa-veto-src4', 'bd-20261214-ndaa-veto', 'Trump Signs Stopgap Funding Bill to Prevent Government Shutdown', 'https://time.com/article/2026/12/12/trump-signs-stopgap-funding-bill-to-fund-government-through-march/', 'TIME', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14 during the evening QC. Published Dec. 12, 2026. Source of the stopgap signing on Saturday, Dec. 12, funding most agencies through March 19, 2027.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-ndaa-veto-ev1', 'bd-20261214-ndaa-veto', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; Reuters (via KELO and The Korea Times) for Trump''s remarks and the bill, Political.org for amendment sponsors and Smith''s position.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-dnc-philadelphia', 'democrats-pick-philadelphia-2028-convention-boston-finalist-december-13-2026', 'newsroom', 'news_story', 'elections', 'EDITORIAL_REVIEW', 0, 'Democrats Pick Philadelphia Over Boston, Chicago for 2028 National Convention', 'The Democratic National Committee announced on Sunday, Dec. 13, that its next presidential nominee will accept the nomination at Xfinity Mobile Arena in August 2028. Boston was one of five finalists.', 'The Democratic National Committee announced on Sunday, Dec. 13, that Philadelphia will host the party''s 2028 national convention, choosing it over four other finalists that included Boston, the Associated Press reported.

The convention is set for Monday, Aug. 7, through Thursday, Aug. 10, 2028, at Xfinity Mobile Arena in South Philadelphia, where the party''s next presidential nominee will formally accept the nomination, according to the AP and CBS Philadelphia.

## Five finalists

Besides Philadelphia and Boston, the finalists were Atlanta, Chicago and Denver, the AP reported. Chicago hosted the 2024 Democratic convention. The announcement came a day after the party''s executive committee met in Florida.

Philadelphia last hosted the Democratic convention in 2016, when Hillary Clinton accepted the nomination before losing the general election to Donald Trump.

## Pennsylvania''s midterm results

The DNC pointed to the party''s showing in Pennsylvania in the November midterm elections, according to the AP: Democrats picked up four U.S. House seats in the state, expanded their majority in the state House and flipped the state Senate, giving them control of all three branches of state government.

DNC Chair Ken Martin said he was "thrilled Philadelphia will host the 2028 Democratic National Convention," CBS Philadelphia reported, and noted that the arena sits just miles from Independence Hall.

Pennsylvania Gov. Josh Shapiro, a Democrat, called Philadelphia the birthplace of American democracy and said the result shows the road to the White House once again runs through Pennsylvania, according to both outlets.

## Republicans in Houston; 2032 next

Republicans will hold their 2028 convention in Houston, the AP reported. The DNC plans to choose a 2032 host city in the coming months, giving that city more time to prepare, and Denver is the finalist for that convention, according to the AP.

## What it means for Boston

The selection ends Boston''s bid to host the 2028 convention. The AP report did not describe how the DNC weighed the five finalists or say why Boston and the other cities were passed over.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/5/50/Wells_Fargo_Center_-_2019_OWL_Grand_Finals.jpg', 'The arena in South Philadelphia then known as Wells Fargo Center, now Xfinity Mobile Arena, during the 2019 Overwatch League Grand Finals (file photo). Photo: Jen Smith, CC BY 3.0, via Wikimedia Commons (File:Wells_Fargo_Center_-_2019_OWL_Grand_Finals.jpg).', 'licensed', 'newsroom', 'content/2026-12-14.sql', 8, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-dnc-philadelphia-src1', 'bd-20261214-dnc-philadelphia', 'Democrats choose Philadelphia over Chicago, three other cities for 2028 convention', 'https://chicago.suntimes.com/politics/2026/12/13/democrats-choose-philadelphia-over-chicago-three-other-cities-2028-convention', 'Associated Press (via Chicago Sun-Times)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of finalists, dates, venue, executive committee timing, Pennsylvania midterm results, Shapiro remarks, Houston GOP convention, 2032 and Denver.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-dnc-philadelphia-src2', 'bd-20261214-dnc-philadelphia', 'Philadelphia will host 2028 Democratic National Convention', 'https://www.cbsnews.com/philadelphia/news/dnc-2028-philadelphia/', 'CBS Philadelphia', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of announcement date, Martin quote and Independence Hall remark, Shapiro remarks, 2016 history.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-dnc-philadelphia-ev1', 'bd-20261214-dnc-philadelphia', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; AP (via Chicago Sun-Times) and CBS Philadelphia.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-east-potomac', 'judge-ana-reyes-blocks-trump-east-potomac-golf-course-overhaul-december-12-2026', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Judge Orders Trump Administration to Reopen East Potomac Golf Course, Blocks Overhaul', 'U.S. District Judge Ana Reyes issued a preliminary injunction late Saturday, Dec. 12, finding the administration''s safety rationale for closing the historic public course was pretextual. The White House says it will appeal.', 'A federal judge in Washington late on Saturday, Dec. 12, blocked the Trump administration''s planned overhaul of the East Potomac Park Golf Course and ordered the government to keep the historic public course open and operating, the Associated Press reported.

U.S. District Judge Ana Reyes, a nominee of President Joe Biden, issued a preliminary injunction that keeps the course open and accessible to the public, with exceptions for routine seasonal closures and imminent safety threats, according to the AP. The seawall area, which needs repairs, is exempt.

## Deadlines for reopening

TIME reported that the order requires the parties to name the course operator in a joint report by Wednesday, Dec. 23, and that golf operations must be restored by Friday, Jan. 15, 2027. Reyes left it to the National Park Service to decide how to run the course, writing, "The Court prescribes the end, not the means."

Formal golf operations stopped on Nov. 15 under an agreement with the Park Service that required the operator, the National Links Trust, to leave, TIME reported. Since then, bathrooms and the clubhouse have been unavailable and routine maintenance has stopped.

## A ''pretextual'' rationale

Reyes found that the administration''s safety rationale for closing the course was pretextual and that the closure was meant to advance Trump''s own plans for the site, according to TIME. The judge cited nearly two dozen of Trump''s social media posts about the course, TIME reported. Trump has been personally involved in plans to turn the three courses at East Potomac into a championship-level venue, the AP reported.

The suit was brought in February by the DC Preservation League and two local golfers, who argued the government skipped required environmental and historic-preservation reviews. Testimony at a hearing before the ruling showed the park would close for 51 months if shut down, the AP reported. Reyes ruled despite government arguments that a new permitting law passed in December should bar the injunction.

## White House response

White House spokesperson Taylor Rogers called the ruling "yet another escalation by this radical judge" and said the administration expects to win on appeal, according to the AP.

The decision is the latest court setback for the president''s plans to remake Washington, the AP noted. Judges earlier blocked a proposed memorial arch, and lawsuits are pending over the renaming of the Kennedy Center, the razing of the White House East Wing and a planned ballroom. The National Capital Planning Commission, which approved preliminary plans for the park earlier in December, has scheduled a special meeting for Thursday, Dec. 31, to review East Potomac Park and other projects.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/e/ea/Golfers_on_East_Potomac_Golf_Course_Washington_DC_2026-10-30_11-31-27.jpg', 'Golfers on East Potomac Golf Course in Washington, D.C., Oct. 30, 2026 (file photo). Photo: G. Edward Johnson, CC BY 4.0, via Wikimedia Commons (File:Golfers_on_East_Potomac_Golf_Course_Washington_DC_2026-10-30_11-31-27.jpg).', 'licensed', 'newsroom', 'content/2026-12-14.sql', 7, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-east-potomac-src1', 'bd-20261214-east-potomac', 'Judge blocks Trump''s DC golf course redo, in latest setback for the president''s Washington revamp', 'https://www.clickorlando.com/news/politics/2026/12/13/judge-blocks-trumps-dc-golf-course-redo-in-latest-setback-for-the-presidents-washington-revamp/', 'Associated Press (via WKMG ClickOrlando)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 12, 2026, updated Dec. 13. Source of ruling timing, judge, terms of injunction, seawall exemption, 51-month testimony, permitting-law argument, Rogers quote, other setbacks, NCPC Dec. 31 meeting.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-east-potomac-src2', 'bd-20261214-east-potomac', 'Judge Blocks Trump''s Plans for D.C. Golf Course, Orders Its Operations Restored', 'https://time.com/article/2026/12/13/judge-blocks-trump-s-plans-for-d-c-golf-course-orders-operations-restored/', 'TIME', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of Dec. 23 and Jan. 15 deadlines, Reyes quote, Nov. 15 closure, National Links Trust, pretext finding, Truth Social posts, February lawsuit.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-east-potomac-ev1', 'bd-20261214-east-potomac', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; AP (via ClickOrlando/WKMG) and TIME.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-celtics-nets', 'celtics-beat-nets-115-105-brooklyn-december-13-2026-tatum-36-points-third-quarter-comeback', 'newsroom', 'news_story', 'nba', 'EDITORIAL_REVIEW', 0, 'Tatum''s 20-point third quarter carries Celtics past Nets 115-105 on Sunday, Dec. 13', 'Two days after winning the NBA Cup, Boston rallied from an eight-point halftime deficit in Brooklyn behind 36 points and 11 assists from Jayson Tatum.', 'The Boston Celtics beat the Brooklyn Nets 115-105 at Barclays Center on Sunday, Dec. 13, 2026, the Associated Press reported, in their first game since winning the NBA Cup in Indianapolis on Friday, Dec. 11. Jayson Tatum scored 36 points with 11 assists, and 20 of those points came in a third quarter Boston won 44-22.

The win lifted Boston to 17-8 and 10-6 on the road, according to ESPN''s game page. Brooklyn fell to 8-16, and its three-game winning streak ended, the AP reported.

## A cold first half

Tatum made only 2 of 10 shots and missed all six of his 3-point tries in the first half, according to the AP, and the Nets led 55-47 at the break. Brooklyn was still ahead 67-60 with 6:41 left in the third quarter.

From there, the AP reported, Tatum led a 31-10 run over the final 6:28 of the quarter. He made all five of his 3-pointers in the period, and Boston took a 91-77 lead into the fourth.

## Hauser closes it out

Brooklyn won the fourth quarter 28-24 by the box score and cut the lead to 103-100 on a Day''Ron Sharpe dunk with 3:29 to play, the AP reported. Sam Hauser answered with back-to-back 3-pointers to put the game away.

Tatum finished 10 of 24 from the field and 11 of 13 at the free-throw line. Derrick White added 22 points, Hauser had 16 and Baylor Scheierman scored 12, according to the AP.

## Shorthanded Boston

The Celtics played without Paul George and Neemias Queta, who were rested, and Payton Pritchard, who missed the game for personal reasons, the AP reported. Tatum had been named NBA Cup MVP after his 14-point, 18-rebound game in the 94-84 final win over San Antonio.

For Brooklyn, Julius Randle scored 26 points and Mikel Brown Jr. had 18. Trey Murphy III scored 12 in his first start for the Nets, who acquired him and Jordan Poole from New Orleans on Thursday, Dec. 10, according to the AP.

Boston leads the season series 2-0 after a 125-124 overtime win on Oct. 27, ESPN''s game page shows. Attendance was 17,548.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/b/b8/Barclays_Center_Rain_Night.jpg', 'Barclays Center, home of the Brooklyn Nets, on a rainy night in Brooklyn. Photo: Mikhail Kim, CC BY-SA 2.0, via Wikimedia Commons (File:Barclays_Center_Rain_Night.jpg).', 'licensed', 'newsroom', 'content/2026-12-14.sql', 8, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-celtics-nets-src1', 'bd-20261214-celtics-nets', 'Tatum leads the Celtics past the Nets 115-105 in their return from the NBA Cup title', 'https://abcnews.com/Sports/wireStory/tatum-leads-celtics-past-nets-115-105-return-138892720', 'Associated Press (via ABC News)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of scoring lines, third-quarter run, late Brooklyn rally, absences, Nets trade note.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-celtics-nets-src2', 'bd-20261214-celtics-nets', 'Celtics 115-105 Nets (Dec 13, 2026) Game Recap - ESPN', 'https://www.espn.com/nba/recap/_/gameId/401910098', 'ESPN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of quarter scores, records (17-8, 8-16), attendance and season-series result.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-celtics-nets-ev1', 'bd-20261214-celtics-nets', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; game facts from the AP story (via ABC News) and ESPN''s game page.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-bengals-chiefs', 'bengals-beat-chiefs-30-20-paycor-stadium-december-13-2026-mahomes-two-interceptions-patriots-next', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'Bengals beat Chiefs 30-20 on Sunday, Dec. 13, handing the Patriots'' next opponent a costly loss', 'Cincinnati intercepted Patrick Mahomes twice, including in the end zone late in the fourth quarter, and Dexter Lawrence II sealed it with a fumble-recovery touchdown.', 'The Cincinnati Bengals beat the Kansas City Chiefs 30-20 at Paycor Stadium on Sunday, Dec. 13, 2026, according to ESPN and the Bengals'' official website. Both teams were 9-4 after the game; ESPN reported the win gave Cincinnati a half-game lead in the AFC North.

The result matters in Boston: the Chiefs host the New England Patriots on Monday, Dec. 21, ESPN''s schedule shows.

## How it unfolded

Evan McPherson opened the scoring with a 56-yard field goal in the first quarter, the Bengals reported. Joe Burrow scored on a 1-yard quarterback sneak early in the second quarter, and McPherson added a 46-yarder for a 13-6 halftime lead.

Travis Kelce caught a 21-yard touchdown pass, ESPN reported, and Mahomes also threw a 38-yard scoring pass to Cyrus Allen. Chase Brown ran in from 1 yard out for Cincinnati, and the game was tied 20-20 going into the fourth quarter, according to the Bengals.

McPherson''s 48-yard field goal put Cincinnati ahead 23-20. Kansas City then drove deep into Cincinnati territory, but safety Bryan Cook intercepted Mahomes in the end zone on third-and-goal with under four minutes left, the Bengals reported. Defensive tackle Dexter Lawrence II later forced a fumble and recovered it in the end zone for the final touchdown.

## The numbers

Burrow completed 20 of 31 passes for 217 yards. Brown ran 17 times for 80 yards and added four catches for 30 yards, according to the Bengals. McPherson made all three field-goal tries.

Mahomes completed 19 of 34 passes for 243 yards with two touchdowns and two interceptions; safety Jordan Battle had the other one in the second quarter, the Bengals reported. Kelce caught seven passes for 100 yards, ESPN reported.

Boye Mafe sacked Mahomes for a 4-yard loss in the third quarter, raising his league-leading total to 13.5, according to the Bengals. Attendance was 66,501.

## What''s next

The Bengals play at the Carolina Panthers on Sunday, Dec. 20. The Chiefs play the Patriots at home on Monday night, Dec. 21. New England is coming off a 10-9 loss to Minnesota on Thursday, Dec. 10.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2411/8756817/2000w_q95.jpg', 'An Ohio National Guard 122nd Army Band musician sings at a Bengals game at Paycor Stadium in Cincinnati, Nov. 3, 2024. Photo: U.S. Army National Guard, 196th Mobile Public Affairs Detachment, public domain (US government work), via DVIDS (image 8756817).', 'public_domain', 'newsroom', 'content/2026-12-14.sql', 8, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-bengals-chiefs-src1', 'bd-20261214-bengals-chiefs', 'Bengals 30-20 Chiefs (Dec 13, 2026) Game Recap - ESPN', 'https://www.espn.com/nfl/recap/_/gameId/401873119', 'ESPN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of final score, venue, attendance, QB lines, Kelce and Allen touchdowns, records and AFC North standing.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-bengals-chiefs-src2', 'bd-20261214-bengals-chiefs', 'Bengals-Chiefs Week 14 Final Score and Game Recap', 'https://bengals.com/news/bengals-chiefs-recap-postgame-notes-quotes-stats-week-14-2026', 'Cincinnati Bengals', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of scoring sequence, McPherson field goals, interceptions by Battle and Cook, Lawrence fumble-return touchdown, Brown and Mafe stats, next game.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-bengals-chiefs-src3', 'bd-20261214-bengals-chiefs', 'NFL Scores - Regular Season Week 15, 2026 - ESPN', 'https://www.espn.com/nfl/scoreboard/_/week/15/year/2026/seasontype/2', 'ESPN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Source of Patriots at Chiefs on Monday, Dec. 21, 2026.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-bengals-chiefs-ev1', 'bd-20261214-bengals-chiefs', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; ESPN game recap plus the Bengals'' official recap; Patriots-Chiefs date from ESPN''s NFL scoreboard schedule.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-bu-northeastern', 'bu-beats-northeastern-7-5-agganis-arena-december-12-2026-four-goal-third-period-comeback-trethewey', 'newsroom', 'news_story', 'us-sports', 'EDITORIAL_REVIEW', 0, 'BU scores four in the third to beat Northeastern 7-5 at Agganis Arena on Saturday, Dec. 12', 'No. 20 Boston University erased a two-goal deficit late, with Ryder Ritchie scoring twice and Charlie Trethewey netting the winner with a minute left, to split the weekend set with No. 19 Northeastern.', 'No. 20 Boston University scored four times in the third period to beat No. 19 Northeastern 7-5 at Agganis Arena on Saturday, Dec. 12, 2026, according to BU''s athletics website. The win came one night after Northeastern beat the Terriers 4-1 on Friday, Dec. 11, so the Hockey East rivals split the weekend series.

## A fast start, then a Northeastern surge

BU built a 3-1 lead in the first period on goals by Jack Harvey on the power play, Brandon Svoboda and Kamil Bednarik, BU reported. Northeastern answered with a late power-play goal to make it 3-2 after one period.

The Huskies then scored three times in the second period, starting with a power-play goal 2:36 in, and took a 5-3 lead into the third, according to the BU game story.

## The comeback

Ryder Ritchie cut the lead to 5-4 at 10:52 of the third period, BU reported. With an extra attacker on the ice, Ritchie tied it 5-5 with 1:33 left. Charlie Trethewey scored the go-ahead goal with one minute left, assisted by Harvey, and Jonathan Morello added an empty-net goal at 19:35.

Max Lacroix came on in relief of Mikhail Yegorov and made 10 saves over 25:17 to earn the win, according to BU. Northeastern goalie Lawton Zacher made 32 saves as BU outshot the Huskies 39-25.

Both teams were penalized often: Northeastern had seven penalties and BU eight, BU''s statistics show.

## Standings and schedule

BU moved to 10-9-1 overall and 6-4-0 in Hockey East, and Northeastern fell to 9-6-1 and 4-5-0, according to BU''s athletics website.

The Terriers break for the holidays. They return with an exhibition against McGill at Walter Brown Arena on Sunday, Jan. 3, 2027, then play a home-and-home series with UMass on Friday, Jan. 8, and Saturday, Jan. 9, BU''s schedule shows.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2603/9546746/2000w_q95.jpg', 'A college hockey player skates out for lineups before an Air Force-Army game at Cadet Ice Arena in Colorado Springs, Feb. 21, 2026 (illustrative; not from the BU-Northeastern game). Photo: Ray Bahner, U.S. Air Force Academy, public domain (US government work), via DVIDS (image 9546746).', 'public_domain', 'newsroom', 'content/2026-12-14.sql', 7, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-bu-northeastern-src1', 'bd-20261214-bu-northeastern', 'No. 20 Terriers Score Four Times in Third to Complete 7-5 Comeback Win over No. 19 Northeastern', 'https://goterriers.com/news/2026/12/12/mens-ice-hockey-no-20-terriers-score-four-times-in-third-to-complete-7-5-comeback-win-over-no-19-northeastern', 'Boston University Athletics', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 12, 2026. Source of scoring summary, goalies, shots, penalties, records, Friday result and January schedule.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-bu-northeastern-ev1', 'bd-20261214-bu-northeastern', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; all game facts from Boston University''s official game story and box score.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-bc-basketball', 'boston-college-basketball-weekend-december-12-13-2026-george-washington-77-74-grier-30-quinnipiac-87-60', 'newsroom', 'news_story', 'college-basketball', 'EDITORIAL_REVIEW', 0, 'BC men lose 77-74 to George Washington; Grier scores career-high 30 as BC women rout Quinnipiac 87-60', 'Boston College''s men let a 13-point lead slip at Conte Forum on Saturday, Dec. 12, a day before Jocelyne Grier hit eight 3-pointers in the women''s win at Hamden, Conn., on Sunday, Dec. 13.', 'It was a split weekend for Boston College basketball. The men lost 77-74 to George Washington at Conte Forum on Saturday, Dec. 12, 2026, and the women beat Quinnipiac 87-60 in Hamden, Conn., on Sunday, Dec. 13, behind a career-high 30 points from Jocelyne Grier, according to BC''s athletics website.

## Men: late layup sinks the Eagles

Boston College led 42-34 at halftime and 63-50 with 12:22 left, BC reported, before George Washington came back. The Colonials cut the lead to 70-67 with 4:08 to go. Colby Duggan''s jumper made it 74-69 with 1:58 left, but George Washington tied the game 74-74 with 56 seconds remaining and won it on a driving layup with three seconds left, plus a late free throw.

Duggan led BC with 16 points and eight rebounds, making 4 of 7 from 3-point range. Armoni Zeigler added 14 points, Žak Smrekar had 10 points and six assists, and Brandon Benjamin scored 10 with three blocks off the bench, according to BC.

The Eagles shot 10 of 24 from 3-point range, their best percentage of the season, and committed only nine turnovers, BC reported. George Washington won the rebounding battle 38-30. BC fell to 9-3, and George Washington improved to 10-2.

The men host New Haven at Conte Forum on Sunday, Dec. 20, at noon, BC''s schedule shows.

## Women: Grier''s big day

Grier made 11 of 20 shots, including eight 3-pointers, at M&T Bank Arena, according to BC. Grace Oliver added 18 points on 7-of-8 shooting, including 4 of 4 from 3-point range. Eunicia Salgado scored 13, Athena Tomlinson had 10 points and a team-high six assists, and Nora Arozena grabbed a career-high 10 rebounds off the bench.

BC closed the first quarter on a 10-2 run to lead 23-19, then went on a 12-0 run in the second quarter as Quinnipiac went 4:10 without scoring, BC reported. The Eagles led 48-39 at halftime and held Quinnipiac to 11 points in the third quarter to build a 73-50 lead.

The win was BC''s third straight and lifted the Eagles to 8-5, including 1-0 in the ACC, according to BC''s athletics website. Quinnipiac fell to 3-8.

The women play at Miami in Coral Gables, Fla., on Tuesday, Dec. 22, at noon.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/1911/5919630/2000w_q95.jpg', 'A guard brings the ball up the court during an Air Force-Army women''s college basketball game at Clune Arena in Colorado Springs, Nov. 13, 2019 (illustrative; not from a Boston College game). Photo: Joshua Armstrong, U.S. Air Force Academy, public domain (US government work), via DVIDS (image 5919630).', 'public_domain', 'newsroom', 'content/2026-12-14.sql', 7, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-bc-basketball-src1', 'bd-20261214-bc-basketball', 'Boston College Fall, 77-74, to George Washington', 'https://bceagles.com/news/2026/12/12/mens-basketball-boston-college-fall-77-74-to-george-washington', 'Boston College Athletics', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 12, 2026. Source of men''s score, scoring lines, game flow, records and next game.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-bc-basketball-src2', 'bd-20261214-bc-basketball', 'Grier Scores 30 in Eagles'' Win at Quinnipiac', 'https://bceagles.com/news/2026/12/13/womens-basketball-grier-scores-30-in-eagles-win-at-quinnipiac', 'Boston College Athletics', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 13, 2026. Source of women''s score, scoring lines, runs, records and next game.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-bc-basketball-ev1', 'bd-20261214-bc-basketball', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; both game accounts from Boston College''s official athletics game stories.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-mit-sleep-antidepressant', 'mit-ai-radio-sensor-detects-antidepressant-use-from-sleep-breathing-dec-2026', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT AI Reads Sleep Breathing Through Radio Waves to Spot Antidepressant Use', 'A contactless bedroom sensor and an AI model picked out antidepressant nights about 84% of the time in data from more than 20,000 people, MIT News reported Wednesday, Dec. 9. The study looked back at existing data and has not been tested in clinics.', 'MIT researchers have trained an artificial intelligence model to tell whether a person is taking an antidepressant by reading their breathing during sleep, picked up by a contactless radio sensor in the bedroom, MIT News reported on Wednesday, Dec. 9, 2026. The study appeared on Tuesday, Dec. 1, in the journal *Nature Biomedical Engineering*.

The work comes from the lab of Dina Katabi, a professor in MIT''s Department of Electrical Engineering and Computer Science and a principal investigator at the Computer Science and Artificial Intelligence Laboratory (CSAIL). PhD student Ali Mirzazadeh is the lead author. Collaborators include clinicians at Massachusetts General Hospital and Harvard Medical School, along with researchers in Saudi Arabia, Kosovo and Pittsburgh.

## How the system works

According to MIT News, the sensor uses wireless signals to track the rise and fall of a sleeper''s chest, so the patient does not have to wear anything or log anything. The team first trained the model on paired breathing and brain-wave (EEG) recordings so it could estimate brain activity from breathing alone. A second step then used that learned signal to spot antidepressant use. After training, only breathing data is needed.

Doctors now have few ways to check whether patients actually take their medication. Mirzazadeh told MIT News that clinicians usually ask the patient or, at best, use a pillbox that counts how often it is opened.

## What the data showed

The researchers drew on 62,606 nights of sleep from 20,552 people across six datasets, about 1,800 of whom were taking antidepressants. Given two nights, one with the drug and one without, the model picked the right one about 84% of the time, and about 87% on a dataset it had never seen in training.

Accuracy differed by drug class. MIT News reported about 90% for SSRIs such as sertraline and fluoxetine and about 95% for SNRIs such as venlafaxine. It was lower for older tricyclic drugs and lowest for atypical antidepressants such as bupropion. The signal grew stronger at higher doses. It was not set off by benzodiazepines, antipsychotics, anticonvulsants, sleep apnea, body weight or depression itself. For one participant with detailed dosing records, about four nights in a row were enough to pick up a change in dose.

## Limits

The analysis was retrospective, meaning the model was run on in-home sleep data that had already been collected. Medication use was mostly self-reported, and the authors say a prospective study is needed to establish cause and effect. The system has not been tested as a clinical tool.

"Sleep offers a window into how our bodies respond to disease and treatment," Katabi told MIT News.

The work was funded by Panasonic, King Abdulaziz City for Science and Technology and Wistron, according to MIT News.
', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/f/fe/Prozac_pills.jpg', 'Fluoxetine (Prozac) 20 mg capsules, an SSRI antidepressant. Photo: Tom Varco, CC BY-SA 3.0, via Wikimedia Commons (File:Prozac pills.jpg).', 'licensed', 'newsroom', 'content/2026-12-14.sql', 7, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-mit-sleep-antidepressant-src1', 'bd-20261214-mit-sleep-antidepressant', 'An AI sensor can tell from thin air when someone is taking an antidepressant', 'https://news.mit.edu/2026/ai-sensor-can-tell-when-someone-takes-an-antidepressant-1209', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 9, 2026. Research paper: "Non-invasive AI biomarker for detecting antidepressant exposure and supporting remote adherence monitoring," Nature Biomedical Engineering (Dec. 1, 2026, open access). Source of all facts: researchers, method, dataset size, accuracy figures, limits, funding and quotes.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-mit-sleep-antidepressant-ev1', 'bd-20261214-mit-sleep-antidepressant', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; single source, the MIT News article on the Katabi lab study, opened and read in full.', '2026-12-14T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261214-mit-soil-microbe', 'mit-soil-bacterium-pump-defends-against-plant-coumarin-toxins-dec-2026', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT Study Finds Soil Bacterium Uses a Picky Pump to Survive Plants'' Natural Antibiotics', 'A root-dwelling microbe switches on a highly selective efflux pump against plant coumarins, MIT researchers reported in Current Biology, according to MIT News on Wednesday, Dec. 9.', 'A common soil bacterium survives the antibiotics that plants pump into the soil by using a highly selective cellular pump, MIT researchers have found, MIT News reported on Wednesday, Dec. 9, 2026. The study was published in the journal *Current Biology*.

The bacterium, *Pseudomonas synxantha*, lives on the roots of many plant species and can protect plants from certain diseases. Most plants other than grasses release antimicrobial compounds called coumarins into the soil around their roots. The MIT team set out to learn how root-dwelling microbes cope with them.

The work was led by Darcy McRose, an assistant professor in MIT''s Department of Civil and Environmental Engineering. Postdoc David Giacalone is the first author, joined by postdoc Paula Cárdenas-Hernández and undergraduate researcher Vanessa An.

## A pump that picks its targets

In lab experiments, the researchers exposed the bacterium to purified coumarins and looked for genes that switched on in response. Those genes encode an efflux pump, a protein that pushes toxins out of the cell.

Efflux pumps are common in antibiotic-resistant bacteria that infect people, but those usually expel a wide range of molecules. According to MIT News, this one tells apart small differences within the coumarin family and protects only against certain forms. It did not respond to synthetic versions of the same toxic compound.

"The big surprise was how specific this system was," Giacalone told MIT News.

## From the dish to the soil

The team then moved beyond lab cultures. They grew plants that make coumarins and plants that do not in forest soil for a month and sampled the bacteria on their roots. A version of the bacterium without the pump was vulnerable to coumarins, while the version with the pump colonized roots better, MIT News reported. The article did not report percentages or colony counts.

## Why it matters

The researchers say the finding could help explain how microbial communities form around plant roots, and it could point the way to other highly specific pumps. They also see possible links to the gut and skin microbiomes in people. MIT News said the pump might one day be tuned to help helpful bacteria settle on particular crops, or used as a sensor for plant compounds. Those uses have not been tested.

"This study opens up many new lines for research," McRose told MIT News.

The work was supported in part by the Robert and Ardis James Foundation and the National Institutes of Health.
', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/7/7b/Pseudomonas_fluorescens_on_TY_agar_%28white_light%29.JPG', 'Colonies of Pseudomonas fluorescens, a close relative of the soil bacterium in the MIT study, on an agar plate. Photo: Ninjatacoshell, CC BY-SA 3.0, via Wikimedia Commons (File:Pseudomonas fluorescens on TY agar (white light).JPG).', 'licensed', 'newsroom', 'content/2026-12-14.sql', 7, 0, 'newsroom-assistant', '2026-12-14T11:00:00.000Z', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261214-mit-soil-microbe-src1', 'bd-20261214-mit-soil-microbe', 'How a soil microbe defends itself in a toxin-filled environment', 'https://news.mit.edu/2026/how-soil-microbe-defends-itself-toxin-filled-environment-1209', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-14T11:00:00.000Z', 'Opened and read on 2026-12-14. Published Dec. 9, 2026 (by Zach Winn). Research paper: "A coumarin-sensing efflux system protects rhizosphere bacteria from plant antibiotics," Current Biology. Source of all facts: researchers, species, mechanism, lab and soil experiments, implications, funding and quotes.', 'newsroom-assistant', '2026-12-14T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261214-mit-soil-microbe-ev1', 'bd-20261214-mit-soil-microbe', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from attributed reporting; single source, the MIT News article on the McRose lab study, opened and read in full.', '2026-12-14T11:00:00.000Z');
