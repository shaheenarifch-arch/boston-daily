-- Newsroom drafts for 2026-12-21 (Monday), prepared by the 6 AM run on Monday, Dec. 21.
-- Proposed front-page lead: bd-20261221-eisenkot-iran.
-- Loaded once into EDITORIAL_REVIEW; each story is still published from the console by the editor. Nothing here publishes on its own.
-- Adds to the evening package (content/2026-12-21-evening.sql) and does not repeat it: Celtics-Pistons and Lions-Vikings were still open when that was written.
-- No Patriots story: the Monday, Dec. 21 game at Kansas City (8:15 p.m. ET) belongs in the Dec. 22 package as a result.
-- LIVE-SITE CHECK: the home page was read (stored copy, Updated 8:27 AM ET on Dec. 20); the five section pages could not be opened. The repeat check also used every file in content/.
-- PHOTOS: loc.gov, tile.loc.gov, commons.wikimedia.org and upload.wikimedia.org could not be opened from this run, so no photo was viewed. Library of Congress, CDC and NOAA photos are government or no-known-restrictions files; Wikimedia Commons photos (Celtics and Lions) need the editor to confirm author and licence on the file page. None appears in any earlier content or seed file.
-- This package adds no product images or ads.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-eisenkot-iran', 'trump-eisenkot-mar-a-lago-december-22-2026-rubio-iran-war-not-close-hormuz', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump Hosts Israel''s New Prime Minister on Tuesday, Dec. 22, as Rubio Says the Iran War Is Not Close to Ending', 'Gadi Eisenkot is due at Mar-a-Lago at 5 p.m. ET. Trump has said he will decide his next steps on Iran after the new year.', 'President Donald Trump is scheduled to meet Israel''s new prime minister, Gadi Eisenkot, at Mar-a-Lago in Palm Beach, Fla., at 5 p.m. ET on Tuesday, Dec. 22, according to a White House schedule cited by i24NEWS. The meeting is closed to the press.

It comes days after Secretary of State Marco Rubio said the United States is not close to ending its war with Iran. Asked in a Fox News interview that aired on Saturday, Dec. 19, whether a resolution was any closer, Rubio answered "no," CNBC reported.

## What Trump and Eisenkot bring

Trump has said a new Israeli government must be in place before he would resume major combat operations against Iran, Axios reported on Dec. 13. He has also said he intends to decide his next steps after the new year. Any new offensive would probably be a joint U.S.-Israeli operation, according to Axios.

Eisenkot is expected to argue that a new offensive should aim for a lasting solution to the threats from Iran. He believes Israel should focus on Iran''s nuclear program and other strategic threats rather than on changing its government, Axios reported.

The meeting would be Trump''s first with an Israeli prime minister other than Benjamin Netanyahu.

## The arms sale

The Israeli business outlet Globes reported that a weapons sale worth about $7 billion is also on the agenda, according to Israel.com. Neither government has confirmed an agenda. Our earlier story covered [the arms package the State Department sent to Congress](https://bostondaily.us/story/state-department-notifies-congress-7-775-billion-arms-sales-israel-uae-shaheen-meeks-object-december-2026).

## In the Strait of Hormuz

Iran''s Revolutionary Guard Corps said two tankers struck naval mines over the weekend, CNBC reported. That is Iran''s claim.

The U.K. Maritime Trade Operations center said on Sunday, Dec. 20, that there had been more than 100 U.S.-assisted transits of the strait in 72 hours. The historical average is about 138 vessels a day.

Brent crude was trading at $90.60 a barrel on Monday, Dec. 21, up 0.64%, CNBC reported.

## A short visit

Eisenkot is expected to fly overnight from Monday into Tuesday and to spend less than a day in the United States, according to Israel.com, which cited The Times of Israel. His office first gave a start time an hour earlier than the White House schedule.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/habshaer/fl/fl0100/fl0181/photos/053241pv.jpg', 'The east side of Mar-a-Lago in Palm Beach, Fla., in April 1967 (historic file photo). Photo: Jack E. Boucher, Historic American Buildings Survey, Library of Congress (HABS FL-195), no known restrictions on images made by the U.S. Government.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 10, 1, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-eisenkot-iran-src1', 'bd-20261221-eisenkot-iran', 'Trump-Eisenkot meeting set for 5pm on Tuesday in Mar-a-Lago', 'https://www.i24news.tv/en/news/israel/diplomacy/artc-trump-eisenkot-meeting-set-for-5pm-pn-tuesday-in-mar-a-lago', 'i24NEWS', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Published Dec. 21, 2026. Source of the date, 5 p.m. EST time, closed-press note and the earlier time from Eisenkot''s office.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-eisenkot-iran-src2', 'bd-20261221-eisenkot-iran', 'Rubio confirms U.S. is not close to resolving Iran war as attacks in Hormuz continue', 'https://www.cnbcafrica.com/2026/rubio-confirms-u-s-is-not-close-to-resolving-iran-war-as-attacks-in-hormuz-continue', 'CNBC (via CNBC Africa)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Lim Hui Jie, published Dec. 21, 2026. Source of the Rubio answer, the tanker claim, the UKMTO figures and the Brent price.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-eisenkot-iran-src3', 'bd-20261221-eisenkot-iran', 'Trump plans to meet Israel''s Eisenkot next week in Mar-a-Lago', 'https://www.axios.com/2026/12/13/trump-eisenkot-israel-mar-a-lago-iran', 'Axios', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Barak Ravid, published Dec. 13, 2026. Source of the Iran strike background and both leaders'' positions.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-eisenkot-iran-src4', 'bd-20261221-eisenkot-iran', 'Eisenkot to meet Trump at Mar-a-Lago, with a $7b arms deal reportedly on the agenda', 'https://www.israel.com/news/eisenkot-to-meet-trump-at-mar-a-lago-with-a-7b-arms-deal-reportedly-on-the-agend', 'Israel.com', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Published Dec. 21, 2026. Relays Globes on the arms sale and The Times of Israel on the length of the trip.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-eisenkot-iran-ev1', 'bd-20261221-eisenkot-iran', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Proposed front-page lead. Some listings say Wednesday; that is the date in Israel (midnight). Photo: HABS photo 6 of the Mar-a-Lago survey; rights line read on loc.gov/item/fl0181 on Dec. 21. The image file number is worked out from the survey''s numbering and was not opened. Editor: confirm it loads and shows the east elevation. Not used in any earlier content or seed file. Update after the Tuesday meeting.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-chip-export-vote', 'house-vote-ai-chip-export-controls-china-december-21-2026-overwatch-chip-security-match-act', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'House Set to Vote Monday, Dec. 21, on Stricter Rules for Selling AI Chips to China', 'The Senate passed the bills early Sunday, Dec. 20. The House needs a two-thirds majority to send them to President Trump.', 'The House is scheduled to vote on Monday, Dec. 21, on a package of bills that would tighten control of advanced artificial intelligence chips sold to China and other countries of concern. Votes are expected at about 4 p.m. ET, Political.org reported.

The Senate passed the package without a recorded vote early on Sunday, Dec. 20. If the House agrees, it goes to President Donald Trump.

## What the bills would do

- **AI OVERWATCH Act:** requires a license to export advanced AI chips to China and other countries of concern, and gives Congress 15 days'' notice before a sale is approved.
- **Chip Security Act:** requires a security mechanism on exported data center chips within a year. Startup Fortune reported that it is meant to verify where chips are and that exporters would have to report suspected diversion.
- **MATCH Act:** pushes allies to match U.S. limits on chipmaking tools.
- **Penalties:** raises the top civil fine for export violations from $300,000 to $1.2 million.
- **BLADE Act:** is aimed at the theft of American AI models.

## Why the bar is high

House leaders are using a fast-track process, called suspension of the rules, that bars amendments and needs two-thirds of the members voting.

The chip measures were first folded into the annual defense policy bill. The House rejected that bill three times in December, and the Senate failed to advance it on Dec. 20, 56-42, four votes short.

## Who is for it

House Foreign Affairs Chairman Brian Mast, a Florida Republican, planned to bring the bills up. Sen. Jim Banks, an Indiana Republican who sponsored the OVERWATCH bill, called the package "the strongest package of export controls of all time." Sen. Andy Kim, a New Jersey Democrat, also urged quick action.

News outlets disagree on whether Trump supports the package, Startup Fortune reported.

## If it fails

The current Congress ends on Sunday, Jan. 3, 2027. Bills that have not become law by then would have to be introduced again.

The debate follows a Senate inquiry into how Nvidia chips reached China. Chief Executive Jensen Huang told senators on Dec. 3 that [the chips got there through other buyers, not Nvidia](https://bostondaily.us/story/jensen-huang-senate-banking-hearing-december-3-2026-nvidia-chips-diverted-china-megaspeed).', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/55000/55097v.jpg', 'A worker in a cleanroom suit at Intel''s chip factory in Chandler, Ariz. (file photo). Photo: Carol M. Highsmith Archive, Library of Congress (highsm.55097), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 9, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-chip-export-vote-src1', 'bd-20261221-chip-export-vote', 'House Returns Monday for Final Votes of 2026, Taking Up AI Chip Export Controls Package', 'https://political.org/2026/12/20/house-returns-monday-for-final-votes-of-2026-taking-up-ai-chip-export-controls-package/', 'Political.org', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Andrew Mercer, published Dec. 20, 2026. Source of the vote time, two-thirds rule, bill descriptions, fines, Mast and the Banks quote.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-chip-export-vote-src2', 'bd-20261221-chip-export-vote', 'Senate passes AI OVERWATCH, Chip Security and MATCH Acts before Monday House vote', 'https://startupfortune.com/senate-passes-ai-overwatch-chip-security-and-match-acts-before-monday-house-vote/', 'Startup Fortune', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Ron Patel, published Dec. 20-21, 2026. Source of the 56-42 defense vote, chip-location detail and the note that outlets differ on Trump''s position.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-chip-export-vote-ev1', 'bd-20261221-chip-export-vote', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'TIME-SENSITIVE: the House vote is expected at about 4 p.m. ET on Monday, Dec. 21. If this is approved after the vote, put the result first. Outlets differ on whether the Senate acted by voice vote or unanimous consent; the story says no recorded vote. The rights line is the collection-wide one; the item page and image could not be opened from this run. Editor: confirm the photo loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-jeffries-100-hours', 'jeffries-first-100-hours-agenda-house-democrats-medicaid-tariffs-iran-war-january-2027', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'Jeffries Sets Out a First-100-Hours Agenda: Medicaid, Tariffs and an End to the Iran War', 'House Democrats take the majority on Sunday, Jan. 3, 2027. Their plan also covers health insurance tax credits, stock trading by lawmakers and AI.', 'House Democratic Leader Hakeem Jeffries gave his members an agenda on Friday, Dec. 18, for the first 100 hours of the new Congress, which begins on Sunday, Jan. 3, 2027, The Associated Press reported.

The plan, presented on a private call, includes reversing Republican cuts to Medicaid, ending the war in Iran and repealing President Donald Trump''s tariffs.

## First 100 hours

Other items on the early list include:

- Bringing back Affordable Care Act tax credits that lower insurance premiums.
- Banning stock trading by members of Congress.
- Moving forward on a "bill of rights" for artificial intelligence.

"It''s not an all-inclusive list," Jeffries told members.

## First 100 days

A longer list for the first 100 days includes full repeal of cuts to SNAP food benefits, a $35 cap on insulin costs, a higher federal minimum wage, a larger child tax credit and the PRO Act, a union organizing bill. It also includes steps on abortion access, the Dream and Promise Act for immigrants brought to the country as children, and campaign finance.

Goals for later in 2027 include expanding Medicare, taking back some immigration enforcement money and passing the John R. Lewis Voting Rights Advancement Act.

## New House rules

Democrats also plan a rules package. It would end floor access for expelled members, a change aimed at former Rep. George Santos of New York. It would bar members and staff from prediction markets and ban relationships between members and staff.

## What stands in the way

Democrats won control of both chambers on Nov. 3, and AP put their House majority at 260 seats. Bills still need Trump''s signature or a two-thirds vote in each chamber to override a veto.

Senate Democratic Leader Chuck Schumer said Democrats would "open the Congress with simple, impactful bills that can pass both chambers quickly."

Jeffries described some of these goals in November, when he [named ending the war, lower costs and a stock trading ban as priorities](https://bostondaily.us/story/jeffries-face-the-nation-democratic-agenda-iran-war-health-care-stock-trading-ban).', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/12500/12503v.jpg', 'The dome of the U.S. Capitol in Washington (file photo). Photo: Carol M. Highsmith Archive, Library of Congress (highsm.12503), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 8, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-jeffries-100-hours-src1', 'bd-20261221-jeffries-100-hours', 'Democratic Leader Jeffries unveils agenda for the first 100 hours of the new Congress', 'https://www.ksat.com/news/politics/2026/12/18/democratic-leader-jeffries-unveils-agenda-for-the-first-100-hours-of-the-new-congress/', 'The Associated Press (via KSAT)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Lisa Mascaro, published Dec. 18, 2026. Source of the agenda, rules package, quotes and the 260-seat figure.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-jeffries-100-hours-ev1', 'bd-20261221-jeffries-100-hours', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'New development on the Nov. 23 story about Jeffries'' first goals: this is the agenda given to members on Dec. 18. The rights line is the collection-wide one; the item page and image could not be opened from this run. Editor: confirm the photo loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-moss-deportation-appeals', 'judge-moss-blocks-10-day-deportation-appeal-deadline-board-of-immigration-appeals-december-16-2026', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Judge Blocks Rule Cutting the Deadline to Appeal a Deportation Order From 30 Days to 10', 'The order came on Wednesday, Dec. 16, one day before the rule was due to take effect. Other parts of the rule still apply.', 'A federal judge in Washington has blocked key parts of a Trump administration rule that would have given immigrants 10 days instead of 30 to appeal most immigration court decisions, including deportation orders.

U.S. District Judge Randolph Moss issued the 77-page opinion on Wednesday, Dec. 16, a day before the rule was scheduled to take effect, according to immigration lawyer Matthew Hoppock, who published an analysis of the ruling.

## What is on hold

- **The 10-day deadline.** The usual 30-day limit to appeal an immigration judge''s decision stays in place.
- **Automatic dismissal.** The Board of Immigration Appeals would have thrown out appeals unless a majority of its permanent members voted within 10 days to hear them.
- **Waived arguments.** Issues not raised in the first filing would have been treated as given up.
- **Lawyer discipline cases.** Appeals in those cases also keep their 30-day limit.

Moss wrote that the rule was "at war with itself," Just The News reported.

## What still changes

The judge did not block the whole rule. Hoppock wrote that these parts are not on hold:

- Both sides file their briefs at the same time, on a 20-day schedule.
- Extensions are limited.
- Reply briefs are eliminated.
- The board has faster internal deadlines.

## The case

The lawsuit is Amica Center for Immigrant Rights v. Executive Office for Immigration Review, in U.S. District Court for the District of Columbia. The review office is the part of the Justice Department that runs the immigration courts. It had described the rule as a way to streamline appeals.

The order pauses those parts of the rule while the case continues. It is not a final decision on whether the rule is legal, and the government can appeal.

## If you have a case

This story is general information, not legal advice. Anyone with an immigration court decision should ask a lawyer or an accredited representative about the exact deadline that applies.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/42400/42419v.jpg', 'Sculpture at the E. Barrett Prettyman Federal Courthouse in Washington, home of the U.S. District Court for D.C. (file photo). Photo: Carol M. Highsmith Archive, Library of Congress (highsm.42419), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 8, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-moss-deportation-appeals-src1', 'bd-20261221-moss-deportation-appeals', 'Federal Court Blocks EOIR''s 10-Day Appeal Deadline and Mandatory Dismissal of BIA Appeals', 'https://www.hoppocklawfirm.com/federal-court-blocks-eoirs-10-day-appeal-deadline-and-mandatory-dismissal-of-bia-appeals/', 'Hoppock Law Firm', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Matthew Hoppock, published Dec. 17, 2026. Cites No. 26-cv-696 (RDM), ECF No. 68 (D.D.C. Dec. 16, 2026). Source of what is and is not blocked.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-moss-deportation-appeals-src2', 'bd-20261221-moss-deportation-appeals', 'Judge blocks rules making it harder for immigrants to appeal orders, including deportation', 'https://justthenews.com/government/courts-law/judge-blocks-rules-making-it-harder-immigrants-appeal-orders-including', 'Just The News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Kevin Killough, published Dec. 18, 2026. Source of the short quote from the opinion and the streamlining purpose.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-moss-deportation-appeals-ev1', 'bd-20261221-moss-deportation-appeals', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'The opinion itself was not opened; the details come from a law firm analysis that cites the docket and from Just The News. Check for a government appeal before publishing. The rights line is the collection-wide one; the item page and image could not be opened from this run. Editor: confirm the photo loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-venezuela-tps', 'supreme-court-venezuela-tps-challengers-response-december-18-2026-kagan-stay-national-tps-alliance', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Venezuelans Ask Supreme Court to Keep Their Protected Status Alive While the Justices Weigh Trump''s Appeal', 'Lawyers filed their answer on Friday, Dec. 18. A temporary order from Justice Elena Kagan keeps the protections on hold for now.', 'Lawyers for Venezuelans with Temporary Protected Status asked the Supreme Court on Friday, Dec. 18, to reject the Trump administration''s bid to keep a lower-court ruling in their favor on hold.

The justices had not ruled as of Saturday, Dec. 19, the Tampa Free Press reported. A temporary order that Justice Elena Kagan issued on Dec. 11 remains in effect, so the protections have not been restored.

## How the case got here

Temporary Protected Status, or TPS, lets people from countries in crisis live and work in the United States for a set time. Venezuela was first designated in 2021. The Trump administration moved to end it.

- **September 2025:** U.S. District Judge Edward Chen in San Francisco ruled against the administration.
- **Oct. 5, 2026:** The Supreme Court sent an earlier appeals ruling back for another look.
- **Dec. 8:** The 9th U.S. Circuit Court of Appeals again upheld Chen.
- **Dec. 10:** The administration asked the Supreme Court to overturn or pause that decision, SCOTUSblog reported.
- **Dec. 11:** Kagan paused the ruling, days before it was to take effect, and asked for a response by Dec. 18.

## The arguments

Solicitor General D. John Sauer wrote that the lower-court ruling is "so obviously wrong that it cries out for summary reversal." He pointed to a 6-3 Supreme Court decision in June that courts generally cannot review the Homeland Security secretary''s choice to name or end a country''s protection.

The challengers, led by the National TPS Alliance, argue that "vacatur is not termination," meaning that canceling an earlier decision is not the same as ending a country''s status.

## Who is affected

Government court filings say about 2,000 Venezuelans are in federal custody and more than 300 face final removal orders, the Tampa Free Press reported. Sauer told the court that reviving the program would affect hundreds of thousands of Venezuelans.

## What comes next

The court can leave Kagan''s pause in place, lift it, or decide the appeal itself. It has not set a public date for a decision.

This story is general information, not legal advice.', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/14700/14781v.jpg', 'The U.S. Supreme Court building in Washington (file photo). Photo: Carol M. Highsmith Archive, Library of Congress (highsm.14781), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 8, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-venezuela-tps-src1', 'bd-20261221-venezuela-tps', 'Supreme Court temporarily pauses lower court ruling preventing Trump administration from ending protections for Venezuelan nationals', 'https://www.scotusblog.com/2026/12/trump-administration-asks-justices-to-overturn-or-pause-lower-court-ruling-allowing-protections-/', 'SCOTUSblog', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Amy Howe, updated Dec. 11, 2026. Source of the case history, Sauer quote and the June 6-3 decision. Case: Mullin v. National TPS Alliance, No. 26A841.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-venezuela-tps-src2', 'bd-20261221-venezuela-tps', 'Supreme Court Battle Over Venezuelan Deportations Intensifies With 2,000 In Custody', 'https://www.tampafp.com/supreme-court-battle-over-venezuelan-deportations-intensifies-with-2000-in-custody/', 'Tampa Free Press', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Wendy Vasquez, published Dec. 19, 2026. Source of the Dec. 18 filing, custody figures and status.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-venezuela-tps-ev1', 'bd-20261221-venezuela-tps', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Check supremecourt.gov for an order before publishing; the court could act at any time. The rights line is the collection-wide one; the item page and image could not be opened from this run. Editor: confirm the photo loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-celtics-pistons', 'celtics-beat-pistons-118-115-december-20-2026-tatum-35-ninth-straight-win', 'newsroom', 'news_story', 'nba', 'EDITORIAL_REVIEW', 0, 'Tatum Scores 35 and Takes Over Late as Celtics Beat Pistons 118-115 for a Ninth Straight Win', 'Paul George added 30 at TD Garden on Sunday, Dec. 20. Tatum scored 14 of Boston''s final 16 points.', 'Jayson Tatum scored 35 points, including 14 of Boston''s final 16, and the Celtics held off the Detroit Pistons 118-115 at TD Garden on Sunday, Dec. 20, for their ninth straight win.

Boston is 21-8. Detroit, playing without Cade Cunningham and Jalen Duren, fell to 16-12.

## How it finished

The Pistons led 99-94 with nine minutes left, The Boston Globe reported. Boston moved ahead 108-101 with 3:54 to go, but Kevin Huerter''s 3-pointer tied the game at 110 with 1:44 remaining.

Detroit''s Ausar Thompson then missed two free throws with 1:24 left. Tatum answered with a 3-pointer from the top of the key and made another with 12.6 seconds to go. The Pistons were out of timeouts for their last heave.

The game was close throughout. Detroit led 37-33 after the first quarter and 92-91 after the third. Boston was up 65-63 at halftime.

## Tatum''s streak

Tatum added nine rebounds and four assists. He is the fourth Celtic to score at least 35 points in four straight games, after John Havlicek, Paul Pierce and Isaiah Thomas, ClutchPoints reported.

## Help from George and Robinson

- **Paul George** scored 30 on 12-of-18 shooting and made 6 of 11 3-pointers.
- **Mitchell Robinson** had 12 points, a double-digit rebound total and five blocks off the bench, MassLive reported.
- **Luka Garza** started for Neemias Queta, who was out with a bruised right knee.

Daniss Jenkins led Detroit with 23 points. John Collins had 16 points and 10 rebounds.

## Next

The Celtics host the Portland Trail Blazers on Wednesday, Dec. 23, at 7:30 p.m. Our earlier story covered [the Dec. 18 win over Utah, when Boston made 28 3-pointers](https://bostondaily.us/story/celtics-beat-jazz-144-129-december-18-2026-tatum-35-points-28-threes-eighth-straight-win).', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/1/1e/Jayson_Tatum_%2851839569977%29_%28cropped%29.jpg', 'Celtics forward Jayson Tatum (file photo). Photo: Wikimedia Commons (File:Jayson_Tatum_(51839569977)_(cropped).jpg); author and licence to be confirmed by the editor on the file page.', 'licensed', 'newsroom', 'content/2026-12-21.sql', 9, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-celtics-pistons-src1', 'bd-20261221-celtics-pistons', 'Fourth-quarter fire: Jayson Tatum''s late flurry lifts Celtics over Pistons to ninth straight win', 'https://www.bostonglobe.com/2026/12/20/sports/celtics-pistons/', 'The Boston Globe', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Published Dec. 20, 2026. Source of the score, quarter leads and late plays.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-celtics-pistons-src2', 'bd-20261221-celtics-pistons', '4 takeaways as Celtics down Pistons for 9th straight win', 'https://sports.yahoo.com/nba/articles/4-takeaways-celtics-down-pistons-034938699.html', 'MassLive (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Souichi Terada, published Dec. 20-21, 2026. Source of the George, Robinson, Jenkins and Collins lines, Queta injury and next game.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-celtics-pistons-src3', 'bd-20261221-celtics-pistons', 'Jayson Tatum ties Celtics record in big win over Pistons', 'https://sports.yahoo.com/nba/articles/jayson-tatum-ties-celtics-record-061637152.html', 'ClutchPoints (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Shabiha Akter, published Dec. 21, 2026. Source of the four-game streak, assists and both records.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-celtics-pistons-src4', 'bd-20261221-celtics-pistons', 'Jayson Tatum''s heroics takes down scrappy Pistons, Celtics win 118-115', 'https://sports.yahoo.com/nba/articles/jayson-tatum-heroics-takes-down-034118595.html', 'SB Nation (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Stephen Hooper, published Dec. 20-21, 2026. Source of the halftime score, Garza start and next game date.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-celtics-pistons-ev1', 'bd-20261221-celtics-pistons', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Boston teams first. The Globe has Robinson with 10 rebounds and MassLive 11, so the story says double-digit. Photo URL is a Wikimedia Commons original-file URL built from a file name found in web search (MD5 path). Commons could not be opened from this run, so the editor must confirm the image loads and check author and licence on the file page, or swap the photo, before approval. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-lions-vikings', 'lions-beat-vikings-27-24-december-20-2026-gibbs-reed-pick-six-nfc-north-tie', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'Lions Beat Vikings 27-24 on Sunday Night to Pull Even With the Bears in the NFC North', 'Jahmyr Gibbs ran for 133 yards, D.J. Reed returned an interception for a touchdown, and Andre Cisco sealed it with 33 seconds left.', 'The Detroit Lions beat the Minnesota Vikings 27-24 at U.S. Bank Stadium in Minneapolis on Sunday, Dec. 20, moving into a tie with the Chicago Bears atop the NFC North.

Detroit and Chicago are both 11-3. The Bears hold the head-to-head tiebreaker, NBC reported. Minnesota is 10-4.

## Defense decides it

The game was tied 17-17 early in the fourth quarter when D.J. Reed intercepted Kirk Cousins and ran 32 yards for a touchdown with 14:08 left, the Detroit Free Press reported. Jake Bates followed with a 53-yard field goal to make it 27-17.

Minnesota cut the lead to three and had the ball late. Andre Cisco intercepted Cousins with 33 seconds left to end it.

The Lions sacked Cousins seven times.

## Gibbs returns

Jahmyr Gibbs, who missed the previous game with an ankle injury, ran 26 times for 133 yards. He scored on a 14-yard run in the second quarter and a 57-yard run to open the second half. He has 21 touchdowns for the season, a team record, according to the Free Press.

Jared Goff completed 19 of 26 passes for 167 yards.

Cousins was 35 of 44 for 262 yards with three touchdown passes, to Jordan Addison, Justin Jefferson and T.J. Hockenson, and two interceptions.

## Injury to watch

Lions receiver Amon-Ra St. Brown left in the first half with a rib injury and did not return.

## What''s next

- **Lions:** They host the New York Giants on "Monday Night Football," then play at Chicago on Sunday, Jan. 3.
- **Bears:** They host Green Bay on Friday, Dec. 25.
- **Vikings:** They still have Washington, the New York Jets and Chicago on the schedule.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/c/c5/U.S._Bank_Stadium_2021-09-23.jpg', 'U.S. Bank Stadium in Minneapolis, home of the Vikings (file photo). Photo: Wikimedia Commons (File:U.S._Bank_Stadium_2021-09-23.jpg); author and licence to be confirmed by the editor on the file page.', 'licensed', 'newsroom', 'content/2026-12-21.sql', 7, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-lions-vikings-src1', 'bd-20261221-lions-vikings', 'Detroit Lions recapture NFC North lead with gutty win to sweep Vikings', 'https://sports.yahoo.com/nfl/articles/detroit-lions-recapture-nfc-north-041844228.html', 'Detroit Free Press (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Dave Birkett, published Dec. 20-21, 2026. Source of the scoring plays, Gibbs and Goff lines, records and schedule.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-lions-vikings-src2', 'bd-20261221-lions-vikings', 'Takeaways as Lions outlast Vikings 27-24 on Sunday Night Football', 'https://www.nbcchicago.com/news/sports/nfl/lions-vikings-score-cousins-goff/4031505/', 'NBC Chicago', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Sanjesh Singh, published Dec. 20-21, 2026. Source of the Cousins line, tiebreaker and St. Brown injury.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-lions-vikings-ev1', 'bd-20261221-lions-vikings', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'The other Sunday results are in the evening package (bd-20261221-nfl-sunday-week-15); this game was still being played when that was written. NBC credits Gibbs with one rushing touchdown and the Free Press with two; ESPN''s quarter scores (3-7-7) fit two. Photo URL is a Wikimedia Commons original-file URL built from a file name found in web search (MD5 path). Commons could not be opened from this run, so the editor must confirm the image loads and check author and licence on the file page, or swap the photo, before approval. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-bc-new-haven', 'boston-college-beats-new-haven-82-46-december-20-2026-shelton-18-benjamin-double-double', 'newsroom', 'news_story', 'college-basketball', 'EDITORIAL_REVIEW', 0, 'Boston College Men Rout New Haven 82-46 Behind Shelton''s 18 Second-Half Points', 'The Eagles'' 36-point margin on Sunday, Dec. 20, was their largest of the season. They host Stonehill on Tuesday, Dec. 22.', 'Boston College beat New Haven 82-46 in men''s basketball at Conte Forum on Sunday, Dec. 20, its largest margin of the season.

The Eagles are 10-3. They were coming off a 77-74 loss to George Washington on Dec. 12, a game in which they had led by 13. New Haven is 6-8.

## Early control

BC led 42-24 at halftime and outscored New Haven 40-22 after the break. The Eagles shot 53.4% and held New Haven to 36.6%, according to BC''s athletics website. Eleven BC players scored.

## Shelton heats up

Ernest Shelton did not score in the first half. He finished with 18 points, his season high, and made 4 of 9 3-pointers, BC and The Heights, the student-run news outlet, reported.

Other leaders:

- **Brandon Benjamin:** 10 points and 10 rebounds.
- **Luke Hunger:** 10 points on 3-of-3 shooting, plus four free throws, in 15 minutes.
- **Zak Smrekar:** nine points and five assists.
- **Armoni Zeigler:** seven points and a career-high eight assists.

## Next

The men host Stonehill on Tuesday, Dec. 22, at 7 p.m. on ACC Network Extra. The BC women play at Miami the same day at noon.

Our earlier story covered [the loss to George Washington and the women''s win at Quinnipiac](https://bostondaily.us/story/boston-college-basketball-weekend-december-12-13-2026-george-washington-77-74-grier-30-quinnipiac-87-60).', 'Boston Daily Staff', 'https://tile.loc.gov/storage-services/service/pnp/highsm/57300/57301v.jpg', 'An aerial view of the Boston College campus in Chestnut Hill, with Alumni Stadium (file photo). Photo: Carol M. Highsmith Archive, Library of Congress (highsm.57301), no known restrictions on publication.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 6, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-bc-new-haven-src1', 'bd-20261221-bc-new-haven', 'Boston College Cruises Past New Haven, 82-46', 'https://bceagles.com/news/2026/12/20/mens-basketball-boston-college-cruises-past-new-haven-82-46', 'Boston College Athletics', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. Published Dec. 20, 2026. Source of the score, statistics, records and schedule.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-bc-new-haven-src2', 'bd-20261221-bc-new-haven', 'BC Bounces Back With Dominant 82-46 Win Over New Haven', 'https://bcheights.com/235610/sports/bc-bounces-back-with-dominant-82-46-win-over-new-haven/', 'The Heights', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Leela Cohen, published Dec. 20, 2026. Confirms the score and that Shelton was scoreless in the first half.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-bc-new-haven-ev1', 'bd-20261221-bc-new-haven', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'The rights line is the collection-wide one; the item page and image could not be opened from this run. Editor: confirm the photo loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-mit-concerto-microbes', 'mit-spinout-concerto-biosciences-kchip-microbes-75-million-combinations-eczema', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT Spinout Tests How Microbes Work Together, With 75 Million Combinations Measured So Far', 'Concerto Biosciences uses a phone-sized chip to watch bacteria interact. Its first target is eczema.', 'A company started by former MIT researchers has measured more than 75 million combinations of microbes in search of groups that work well together, MIT News reported on Friday, Dec. 18.

Concerto Biosciences wants to use those results to design mixtures of microbes for skin care, food and health products. It began with eczema, which affects about 31 million Americans, according to co-founder Jared Kehe.

## Why combinations matter

Microbes rarely live alone. On skin, in soil and in food, they compete with and help one another. Testing every possible group by hand would take far too long, so scientists have often studied one microbe at a time.

## How the chip works

The company''s tool, called the kChip, is about the size of a smartphone.

- Each microbe is sealed in a tiny droplet with a color code that identifies it.
- The droplets are poured over the chip, and random sets settle into its 100,000 small wells.
- An electric field merges the droplets in each well.
- Fluorescent tags show how the microbes affect one another.

The results also train machine-learning models that predict how untested combinations might behave.

## Where it came from

Kehe started the work as a doctoral student in the lab of MIT professor Paul Blainey. He founded the company with Cheri Ackerman, then an MIT postdoctoral researcher and now chief executive, and Bernardo Cervantes, who earned his doctorate in 2020. Concerto was formally set up that year.

## What is known, and what is not

The founders told MIT News that an eczema product did well in phase one clinical trials, and that they then chose to sell directly to consumers. Phase one trials are small and mainly test safety. The article gives no trial numbers and cites no published paper, so it does not show how well the product works.

This is a profile of a company by its founders'' university, not an independent test of its products. Anyone with eczema should talk to a doctor before changing treatment.

## What comes next

Concerto is working with companies in food science, skin health, women''s health and nutrition. A recent agreement with the biotech group Sacco covers cultures used in food.', 'Boston Daily Staff', 'https://phil.cdc.gov/PHIL_Images/23063/23063_lores.jpg', 'Three bacterial colonies on a nutrient agar plate, 1965 (illustrative file photo, not from Concerto). Photo: CDC/Dr. W.H. Ewing, Public Health Image Library (ID 23063), public domain.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 7, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-mit-concerto-microbes-src1', 'bd-20261221-mit-concerto-microbes', 'Concerto Biosciences is tapping into the power of microbial communities', 'https://news.mit.edu/2026/concerto-biosciences-tapping-into-power-microbial-communities-1218', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By Zach Winn, published Dec. 18, 2026. Company profile; the article cites no paper.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-mit-concerto-microbes-ev1', 'bd-20261221-mit-concerto-microbes', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'MIT News photos were not used. The CDC page for image 23063 was opened on Dec. 21 and lists it as public domain with credit to CDC; it shows Vibrio cholerae and E. coli colonies, so the caption says it is illustrative. The file URL follows CDC''s usual pattern and was not loaded. Editor: confirm it loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261221-mit-seaweed-pavilion', 'mit-media-lab-electrospun-architecture-seaweed-alginate-pavilion-farahi', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT Team Spins a Building Skin From Seaweed Using a Robot and an Electric Field', 'The 3.25-meter dome uses about 2 grams of material per square meter. It dissolves in water, so it is suited to indoor use for now.', 'Researchers at the MIT Media Lab have built a small dome covered in a thin membrane spun from a substance found in seaweed, MIT News reported on Thursday, Dec. 17.

The project, called Electrospun Architecture, is led by Behnaz Farahi, an assistant professor who directs the lab''s Critical Matter group. The dome, the Electrospun Pavilion, is 3.25 meters across, or a little under 11 feet.

## How it is made

The raw material is alginate, which comes from brown algae. A robotic arm gives the liquid a high-voltage charge, and electric fields pull it into extremely fine fibers across a reusable aluminum frame.

There is no digital blueprint for the final surface. The shape forms as the fibers land.

## How little it uses

- The membrane weighs about 2 grams per square meter.
- That is about 175 times less material than ETFE foil, a plastic film often used for lightweight roofs, according to the article.
- The power supply for the process draws less than 1 watt.

When the structure is no longer needed, the membrane can be dissolved in water and the frame used again.

## Why it matters

Buildings and construction produce 37% of global emissions, according to a United Nations Environment Programme report cited by MIT News. They also account for nearly half of the materials taken from the earth. Lighter materials that can be reused or safely broken down are one way to cut both.

## The limits

This is an experimental structure, not a product. The membrane is still fragile, and the same property that makes it easy to dispose of means it cannot stand up to water. The researchers say it is best suited to interiors and exhibitions at present.

The article does not give a cost, a fire rating or a date for wider use.

## What comes next

The team is working on making the membrane more durable and the tools faster. It presented the work in late October at the 2026 conference of the Association for Computer Aided Design in Architecture.', 'Boston Daily Staff', 'https://sanctuaries.noaa.gov/pgallery/pgolympic/habitats/kelp_100.jpg', 'Giant kelp, a brown alga, at the surface in Olympic Coast National Marine Sanctuary (file photo). Photo: Olympic Coast NMS/NOAA.', 'public_domain', 'newsroom', 'content/2026-12-21.sql', 7, 0, 'newsroom-assistant', '2026-12-21T11:00:00.000Z', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261221-mit-seaweed-pavilion-src1', 'bd-20261221-mit-seaweed-pavilion', 'From waste to walls: Growing buildings out of seaweed', 'https://news.mit.edu/2026/waste-walls-growing-buildings-out-seaweed-1217', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-21T11:00:00.000Z', 'Opened and read on 2026-12-21. By David Sweeney, MIT Media Lab, published Dec. 17, 2026. Paper: "Electrospun Architecture: Upscaling Algae-Derived Nanofibers into Tensile Membranes," ACADIA 2026 proceedings.', 'newsroom-assistant', '2026-12-21T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261221-mit-seaweed-pavilion-ev1', 'bd-20261221-mit-seaweed-pavilion', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'MIT News photos were not used. The NOAA page for this photo was opened on Dec. 21 and credits Olympic Coast NMS; NOAA staff photos are U.S. government works, but the page has no separate rights line. The image file itself was not loaded. Editor: confirm it loads. Not used in any earlier content or seed file.', '2026-12-21T11:00:00.000Z');
