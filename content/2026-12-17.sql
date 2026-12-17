-- Newsroom drafts for 2026-12-17 (Thursday), prepared the morning of Dec. 17 for editor approval.
-- Proposed front-page lead: bd-20261217-epstein-veto (alternate: bd-20261217-ndaa-third-defeat).
-- Loaded once into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Facts restated in Boston Daily's own words with attribution. Weekdays and dates are written out. This package adds no product images or ads.
-- PHOTOS: every photo comes from a DVIDS page opened on 2026-12-17 and marked PUBLIC DOMAIN; captions, dates and photographers come from those pages. Image URLs were copied from the pages. The images themselves were not viewed from the newsroom sandbox.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-epstein-veto', 'trump-vetoes-epstein-files-transparency-act-ii-december-16-2026-house-override-vote', 'newsroom', 'news_story', 'white-house', 'EDITORIAL_REVIEW', 0, 'Trump Vetoes Second Epstein Files Bill Minutes Before Deadline, and the House Plans an Override Vote', 'The bill passed the House 419-4 and the Senate without objection. An override needs two-thirds of those voting in each chamber.', 'President Donald Trump vetoed the Epstein Files Transparency Act II late on Wednesday, Dec. 16, shortly before it would have become law without his signature at midnight.

Trump called the bill "patently unconstitutional," Al Jazeera and Reuters reported. He said it would undo the Justice Department''s work to protect the identities of victims.

The House is set to debate an override at 9 a.m. on Thursday, Dec. 17, and vote right afterward, according to a post by Rep. Thomas Massie, the Kentucky Republican who sponsored the bill with Rep. Ro Khanna, a California Democrat.

## What the bill would do

The first Epstein law, which Trump signed in November 2025, required the Justice Department to release its records on Jeffrey Epstein. The second is meant to enforce it.

It would let state attorneys general, survivors and members of Congress sue the department in federal court over records they say were wrongly withheld or blacked out. The Washington Sun reported that it also sets criminal penalties for officials who interfere with a release.

## The votes so far

- **House:** passed 419 to 4 on Tuesday, Dec. 1. The four no votes came from Republicans Clay Higgins of Louisiana, Tom McClintock of California, John Rutherford of Florida and Pete Sessions of Texas.
- **Senate:** passed by unanimous consent on Wednesday, Dec. 2, with no recorded tally.

Trump formally received the bill on Friday, Dec. 4, which started a 10-day clock that does not count Sundays.

## What it takes to override

Two-thirds of the members voting in each chamber must agree. If everyone who voted on Dec. 1 voted again, the House would need 282 votes, far fewer than the 419 the bill received. Members can change their votes, and the Senate would also have to act.

## The arguments

Before the House vote, the Justice Department called the bill "deeply flawed" and said it would force the department to violate court orders and expose victims'' names.

Supporters say the department has not fully complied with the first law. Massie and Khanna collected the 218 signatures needed to force the bill toward the House floor by Nov. 11, ABC News reported.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/1812/4944214/2000w_q95.jpg', 'The White House during a helicopter test flight over the South Lawn in September 2018 (file photo). Photo: Sgt. Hunter Helis, U.S. Marine Corps, public domain (US government work), via DVIDS (image 4944214).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 9, 1, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-epstein-veto-src1', 'bd-20261217-epstein-veto', 'Trump vetoes Epstein Bill minutes before midnight deadline', 'https://www.aljazeera.com/news/2026/12/17/trump-vetos-epstein-bill', 'Al Jazeera and Reuters', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 17, 2026. Source of the veto quotes and the House override schedule.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-epstein-veto-src2', 'bd-20261217-epstein-veto', 'Trump Vetoes Epstein Bill as Congress Readies an Override Vote', 'https://www.washingtonsun.com/congress/trump-veto-epstein-files-transparency', 'The Washington Sun', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026, 11:31 p.m. Source of the timeline, Senate passage and penalties.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-epstein-veto-src3', 'bd-20261217-epstein-veto', 'Senate passes 2nd Epstein files transparency bill, sends it to Trump', 'https://abcnews.com/US/house-vote-2nd-epstein-files-transparency-bill-seeking/story?id=138559138', 'ABC News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Source of the 419-4 vote, the four no votes, the sponsors and the discharge petition.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-epstein-veto-src4', 'bd-20261217-epstein-veto', 'Trump vetoes Epstein files bill, calls legislation unconstitutional', 'https://www.foxnews.com/politics/trump-vetoes-epstein-files-bill-calls-legislation-unconstitutional', 'Fox News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 17, 2026, 12:25 a.m. Corroborates the veto and what the bill does.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-epstein-veto-ev1', 'bd-20261217-epstein-veto', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Proposed lead. THE HOUSE OVERRIDE VOTE IS SCHEDULED FOR 9 A.M. ON THURSDAY, DEC. 17: check the result and update the headline and third paragraph before approving. The 282 figure is two-thirds of the 423 members who voted on Dec. 1.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-ndaa-third-defeat', 'house-rejects-ndaa-205-216-third-time-december-16-2026-section-702-extension-passes', 'newsroom', 'news_story', 'congress', 'EDITORIAL_REVIEW', 0, 'House Rejects the Defense Bill a Third Time, 205-216, but Passes a Short Surveillance Extension', 'Fifteen Republicans voted no on Wednesday, Dec. 16. The Senate is now the last path for the $1.15 trillion measure this year.', 'The House voted 205 to 216 on Wednesday, Dec. 16, against the annual defense bill, the third time it has failed to move the measure in about a week, Stars and Stripes reported.

Republican leaders brought the $1.15 trillion bill up under a fast-track process that needs two-thirds support. It did not reach a simple majority. Fifteen Republicans voted no and four Democrats voted yes.

The defeat came a day after four Republicans joined Democrats to block debate on the same bill, 212 to 216. See our [earlier story on that vote](https://bostondaily.us/story/house-rejects-ndaa-rule-212-216-december-15-2026-defense-bill-iran-war-fisa-702).

## What is new: a surveillance deal

The House did pass a short renewal of Section 702 of the Foreign Intelligence Surveillance Act, 333 to 88. It would extend the law to June 17. Leaders had pulled a vote on a longer renewal on Tuesday, Dec. 15.

Democratic leader Hakeem Jeffries and Reps. Jamie Raskin and Jim Himes backed the shorter version, Stars and Stripes said.

## Why the defense bill keeps failing

House Democrats want limits on the war with Iran, which began on Feb. 28, and say they will not support a bill without them. Trump has threatened to veto one that includes them.

Some Republicans object to the size of the bill and the time they were given to read it. "The 4,110-page bill you give us 12 hours to read it," Rep. Tim Burchett of Tennessee said in a video.

Rep. Mike Rogers of Alabama, chairman of the House Armed Services Committee, defended it. "We have a year''s worth of bipartisan good policy in this legislation that needs to be passed," he said.

## What happens next

The bill''s fate now rests with the Senate. It is unclear whether senators can pass a version this year, Stars and Stripes reported. Otherwise, the work moves to the new Congress in January, when Democrats take control of the House.

Congress has passed a defense policy bill for 65 straight years. Sen. Jack Reed of Rhode Island has warned that authority for more than 30 kinds of military bonuses and special pay runs out at the end of the year, the Washington Sun reported.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2305/7801987/2000w_q95.jpg', 'An aerial view of the Pentagon on May 15, 2023 (file photo). Photo: Staff Sgt. John Wright, U.S. Air Force, public domain (US government work), via DVIDS (image 7801987).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 9, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-ndaa-third-defeat-src1', 'bd-20261217-ndaa-third-defeat', 'House sinks defense spending bill for the 3rd time', 'https://www.stripes.com/theaters/us/2026-12-17/ndaa-iran-war-epstein-congress-house-23782938.html', 'Stars and Stripes', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 17, 2026. Source of the vote breakdown, the Section 702 vote, the quotes and the Senate outlook.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-ndaa-third-defeat-src2', 'bd-20261217-ndaa-third-defeat', 'GOP revolt sinks annual defense bill for third time', 'https://www.washingtonexaminer.com/news/house/4837167/gop-revolt-sinks-ndaa-annual-defense-bill/', 'Washington Examiner', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Corroborates the 205-216 vote; the rest of the page is behind a paywall.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-ndaa-third-defeat-src3', 'bd-20261217-ndaa-third-defeat', 'The NDAA Isn''t Dead Yet', 'https://www.washingtonsun.com/congress/the-ndaa-isnt-dead-yet', 'The Washington Sun', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the expiring pay authorities.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-ndaa-third-defeat-src4', 'bd-20261217-ndaa-third-defeat', 'House rejects $1.15 trillion defense bill 205-216 for a third time', 'https://political.org/2026/12/16/house-rejects-1-15-trillion-defense-bill-205-216-for-a-third-time-putting-65-year-ndaa-streak-at-risk/', 'Political.org', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Corroborates the tally and the 333-88 vote.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-ndaa-third-defeat-ev1', 'bd-20261217-ndaa-third-defeat', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'A real new development since the live Dec. 16 story (212-216 rule vote), which is linked. The three failures are Dec. 10, 15 and 16. Check for Senate action on either bill before approving.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-scotus-magazines', 'supreme-court-large-capacity-magazine-ban-new-jersey-massachusetts-december-16-2026', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Supreme Court Will Decide Whether States Can Ban Large-Capacity Gun Magazines, as Massachusetts Does', 'The New Jersey case, accepted on Wednesday, Dec. 16, could affect about 15 states with similar limits.', 'The Supreme Court agreed on Wednesday, Dec. 16, to decide whether states can ban large-capacity gun magazines. The outcome could reach Massachusetts, which has such a limit.

The case comes from New Jersey, where state law bars magazines that hold more than 10 rounds. A federal appeals court ruled that the limit violates the Second Amendment. The state''s attorney general, Jennifer Davenport, asked the justices to step in.

## Why it matters here

Massachusetts restricts both large-capacity magazines and AR-15-style rifles, The Boston Globe noted. About 15 states limit magazines and about a dozen ban AR-15-style weapons, according to counts by the gun-control group Everytown cited by the Globe.

The order does not change Massachusetts law. Current state rules stay in force unless a court says otherwise.

## Two gun cases in one term

The court heard arguments on Dec. 2 in a separate case over bans on AR-15-style rifles. The two sides in the New Jersey case had agreed the justices could wait for that ruling first, so taking it so soon came as a surprise, the Globe reported.

The court limited its review to the magazine question. MS NOW reported that argument is expected in the new year and that decisions in both cases are likely by July. The court did not say how the justices voted on taking the case.

## What each side says

John Commerford of the National Rifle Association''s lobbying arm said the grant shows the court is ready to address a "growing patchwork of magazine bans."

Adam Skaggs, interim executive director of the gun-safety group Giffords, described the limits as "critical public safety safeguards."

## What happens in the meantime

The appeals court put its own ruling on hold in August. News2A, a New Jersey outlet that supports gun rights, reported that the hold lasts until the Supreme Court decides. New Jersey''s limit stays in place for now.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/1706/3443275/2000w_q95.jpg', 'A soldier loads rifle magazines at a range at Joint Base Elmendorf-Richardson, Alaska, in May 2017 (illustrative). Photo: Justin Connaher, Joint Base Elmendorf-Richardson, public domain (US government work), via DVIDS (image 3443275).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 8, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-magazines-src1', 'bd-20261217-scotus-magazines', 'Supreme Court will weigh state bans on large-capacity magazines in the latest major gun case', 'https://www.bostonglobe.com/2026/12/16/nation/supreme-court-will-weigh-state-bans-large-capacity-magazines-latest-major-gun-case/', 'The Boston Globe', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the Massachusetts reference, the state counts, the timing and the Skaggs quote.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-magazines-src2', 'bd-20261217-scotus-magazines', 'Supreme Court agrees to review bans on large-capacity firearm magazines', 'https://www.yahoo.com/news/politics/articles/supreme-court-agrees-review-bans-181059977.html', 'MS NOW (via Yahoo News)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the expected schedule.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-magazines-src3', 'bd-20261217-scotus-magazines', 'Supreme Court Grants Review of Second Amendment Challenge to Ammo Magazine Bans', 'https://thereload.com/supreme-court-grants-review-of-second-amendment-challenge-to-ammo-magazine-bans/', 'The Reload', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the case parties and the limited question.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-magazines-src4', 'bd-20261217-scotus-magazines', 'Supreme Court Agrees to Hear Magazine Capacity Ban Case Arising Out of New Jersey', 'https://www.news2a.com/new-jersey/supreme-court-agrees-to-hear-magazine-capacity-ban-case-arising-out-of-new-jersey/', 'News2A', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. A pro-gun-rights outlet. Source of the Commerford quote and the stay.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-scotus-magazines-ev1', 'bd-20261217-scotus-magazines', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Case: Davenport v. Association of New Jersey Rifle & Pistol Clubs, No. 26-452. The hold on the appeals ruling rests on News2A alone, and the story says so. The Massachusetts statute itself was not opened.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-scotus-carroll', 'supreme-court-takes-trump-e-jean-carroll-83-3-million-defamation-case-westfall-act-december-16-2026', 'newsroom', 'news_story', 'courts', 'EDITORIAL_REVIEW', 0, 'Supreme Court Will Hear Bid to Replace Trump as Defendant in $83.3 Million Carroll Case', 'If the Justice Department wins, the defamation suit would be dismissed, because the government cannot be sued for defamation.', 'The Supreme Court said on Wednesday, Dec. 16, that it will hear the Justice Department''s appeal in the defamation case that writer E. Jean Carroll won against President Donald Trump.

A federal jury in Manhattan awarded Carroll $83.3 million in January 2024. The case concerned statements Trump made in 2019, during his first term, when he denied her accusation that he had assaulted her in the 1990s. Trump denies wrongdoing.

## The legal question

The Justice Department argues that Trump was acting within the scope of his office when he made the comments. Under a 1988 law called the Westfall Act, the government can take the place of a federal employee who is sued over official duties.

That would end the case, TheWrap reported, because the federal government is immune from defamation suits.

Carroll''s lawyers have said the department made its request too late. It renewed the request in April 2025, more than a year after the verdict.

## What lower courts did

Lower courts have rejected Trump''s appeals, the Associated Press reported. The New York-based appeals court split over whether to rehear the case. It agreed to delay the payout until the Supreme Court weighs in.

The justices did not take up a separate appeal from Trump''s personal lawyers, who argued that the court''s 2024 ruling on presidential immunity protects him.

"The Department of Justice is pleased that the Supreme Court has granted its request for review," a department spokesperson said in a statement to Axios and TheWrap.

## The other Carroll verdict

A separate $5 million verdict is not part of this case. The Supreme Court turned down Trump''s appeal of that one over the summer, and Axios describes it as final.

## What happens next

The court has not set a date for argument. The AP reported that it is expected to hear the case in the coming months. The justices gave no reason for taking it and did not release a vote count.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2603/9581077/2000w_q95.jpg', 'Members of the District of Columbia National Guard''s legal office outside the Supreme Court on March 23, 2026 (file photo; they are not connected to this case). Photo: Master Sgt. Arthur Wright, District of Columbia National Guard, public domain (US government work), via DVIDS (image 9581077).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 8, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-carroll-src1', 'bd-20261217-scotus-carroll', 'Supreme Court will hear appeal of $83 million verdict won by writer E. Jean Carroll against Trump', 'https://www.yahoo.com/news/us/articles/supreme-court-hear-appeal-83-144141683.html', 'Associated Press (via Yahoo News)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Updated Dec. 16, 2026. Source of the lower-court history, the delayed payout and the separate appeal.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-carroll-src2', 'bd-20261217-scotus-carroll', 'Supreme Court to Hear Appeal of Trump''s $83.3 Million E. Jean Carroll Verdict', 'https://www.yahoo.com/news/politics/articles/supreme-court-hear-appeal-trump-151617603.html', 'TheWrap (via Yahoo News)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the Westfall Act argument, the effect of a win and the timing dispute.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-scotus-carroll-src3', 'bd-20261217-scotus-carroll', 'SCOTUS takes up Trump''s bid to overturn E. Jean Carroll defamation judgment', 'https://www.axios.com/2026/12/16/supreme-court-trump-e-jean-carroll-appeal', 'Axios', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the order list details and the status of the $5 million verdict.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-scotus-carroll-ev1', 'bd-20261217-scotus-carroll', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'AP rounds the award to $83 million; TheWrap and Axios give $83.3 million. Sources differ on how many times the court turned away the $5 million appeal, so the story says only "over the summer."', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-head-start-rule', 'trump-head-start-final-rule-class-size-ratios-immigration-proposal-healey-massachusetts-december-2026', 'newsroom', 'news_story', 'policy', 'EDITORIAL_REVIEW', 0, 'Trump Administration Drops Head Start Class-Size Rules, and Healey Objects', 'A second proposal would add immigration checks for new families. The public can comment through Monday, Jan. 11, 2027.', 'The Trump administration has ended federal limits on class sizes and teacher-child ratios in Head Start, the preschool program for low-income families. Gov. Maura Healey criticized the change on Tuesday, Dec. 15.

Head Start serves more than 10,000 children in Massachusetts, the governor''s office said.

## What changed

The final rule leaves class sizes and ratios to state and local standards. According to the governor''s office, it also:

- Changes the qualifications required of educators
- Changes health and safety rules
- Shortens the required length of the program day and year
- Weakens services for children with disabilities and for pregnant women

Most of the changes took effect on Friday, Dec. 11, the governor''s office said. EdSource, an education news site, reported that some provisions have a 60-day window.

## A second rule is still a proposal

The administration has also proposed that children, along with at least one parent or guardian, show citizenship or a qualifying immigration status. It would apply to newly enrolling families.

The U.S. Department of Health and Human Services estimates that about $124.7 million in yearly spending would shift as a result, EdSource reported. About half of that is tied to eligible children whose parents could not document their status.

That rule is not in effect. Public comments are open through Monday, Jan. 11, 2027.

## What Massachusetts officials say

"No child should be denied the opportunity to learn because of their parents'' immigration status," Healey said.

State Education Secretary Steve Zrike called the final rule "a step backward for early education." Michelle Haimowitz of the Massachusetts Head Start Association described it as "massive deregulation."

## What was left out

After public comments, the administration dropped several earlier ideas, according to the governor''s office. They included English-only instruction and a cut in the share of grants that programs can spend on administration.

## State money

Massachusetts is one of about 14 states that add their own funding to Head Start. The state''s fiscal 2027 budget includes $20 million, up $3.5 million.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2406/8453174/2000w_q95.jpg', 'An early-childhood classroom at a child development center at Fort Wainwright, Alaska, in June 2024 (illustrative). Photo: Eve Baker, Fort Wainwright Public Affairs Office, public domain (US government work), via DVIDS (image 8453174).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 7, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-head-start-rule-src1', 'bd-20261217-head-start-rule', 'Governor Healey Denounces President Trump''s Final Rule Gutting Head Start', 'https://www.mass.gov/news/governor-healey-denounces-president-trumps-final-rule-gutting-head-start', 'Office of the Governor of Massachusetts', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Dated Dec. 15, 2026. Source of the rule changes, effective date, comment deadline, state figures and quotes.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-head-start-rule-src2', 'bd-20261217-head-start-rule', 'Trump administration proposes Head Start eligibility based on immigration status; finalizes cuts to standards', 'https://edsource.org/2026/trump-administration-proposes-head-start-eligibility-based-on-immigration-status-finalizes-cuts-to-standards/772134', 'EdSource', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 10, 2026. Source of the proposal details, the $124.7 million estimate and the 60-day window.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-head-start-rule-src3', 'bd-20261217-head-start-rule', 'Healey condemns Trump''s Head Start overhaul, warning of weaker protections for Mass. children', 'https://www.yahoo.com/news/politics/articles/healey-condemns-trump-head-start-182038471.html', 'MassLive (via Yahoo News)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 15, 2026. Corroborates the rule and the reaction.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-head-start-rule-ev1', 'bd-20261217-head-start-rule', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'The list of changes is the governor''s office''s description, and the story says so; the Federal Register text was not opened. Wage rules are left out because reports conflict. No reply from the administration was found in the sources opened.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-celtics-wizards', 'celtics-beat-wizards-119-114-td-garden-december-16-2026-tatum-36-queta-double-double', 'newsroom', 'news_story', 'nba', 'EDITORIAL_REVIEW', 0, 'Tatum Scores 36 as Celtics Hold Off Wizards 119-114 at TD Garden', 'Boston went 33 for 40 at the free-throw line and improved to 19-8. Anthony Davis had 31 points and 19 rebounds for Washington.', 'Jayson Tatum scored 36 points and the Boston Celtics held off the Washington Wizards 119-114 at TD Garden on Wednesday, Dec. 16.

It was much closer than the teams'' last meeting. Boston had beaten Washington 134-103 two days earlier, on Monday, Dec. 14, without Tatum.

## How it happened

Boston led 35-32 after one quarter and 68-62 at halftime. Washington won the third quarter 28-23, cutting the lead to 91-90. The lead changed hands 18 times, NerdSports reported.

The Celtics took the fourth quarter 28-24. Their free throws were the difference: Boston made 33 of 40, and Washington made 19 of 24.

## Top performers

**Boston**
- **Tatum:** 36 points, 7 rebounds and 6 assists, on 12-for-27 shooting
- **Neemias Queta:** 18 points, 11 rebounds, 6 assists and 4 blocks
- **Mike Conley:** 12 points and 8 assists off the bench

**Washington**
- **Anthony Davis:** 31 points and 19 rebounds
- **AJ Dybantsa:** 19 points
- **Trae Young:** 17 points and 12 assists

## By the numbers

- Washington made seven more baskets than Boston, 44 to 37.
- Boston hit 12 three-pointers to Washington''s seven.
- Boston turned the ball over 21 times, including six by Tatum.
- The Wizards outscored the Celtics 58-44 in the paint.

Boston guard Derrick White was listed as out for rest before the game, according to ESPN.

## What''s next

Boston improved to 19-8, and Washington fell to 9-18. The Celtics host the Utah Jazz on Friday, Dec. 18, at 7:30 p.m. They play the Wizards again on Monday, Jan. 18, 2027, in Washington.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/1002/255021/2000w_q95.jpg', 'Sgt. Kevin Maloney receives a "Heroes Among Us" award during a Celtics game at TD Garden in February 2010 (file photo). Photo: Sgt. 1st Class James Lally, public domain (US government work), via DVIDS (image 255021).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 8, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-celtics-wizards-src1', 'bd-20261217-celtics-wizards', 'Celtics 119, Wizards 114: Tatum Scores 36 in Boston Win', 'https://nerdsports.com/2026/12/16/celtics-wizards-tatum-36-game-recap/', 'NerdSports', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of quarter scores, lead changes, player lines, team totals and records.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-celtics-wizards-src2', 'bd-20261217-celtics-wizards', 'Celtics hold off Wizards 119-114 behind Tatum''s 36 and a 33-for-40 night at the line', 'https://hoopsnightly.com/games/2026-12-16-was-at-bos/story', 'Hoops Nightly', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Corroborates the score, the Tatum and Davis lines and the free throws.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-celtics-wizards-src3', 'bd-20261217-celtics-wizards', 'Wizards at Celtics game page', 'https://www.espn.com/nba/game/_/gameId/401910117/wizards-celtics', 'ESPN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. The copy opened was a pregame version. Source of the White status and the Jan. 18 rematch.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-celtics-wizards-src4', 'bd-20261217-celtics-wizards', 'Celtics events', 'https://www.tdgarden.com/events/category/celtics', 'TD Garden', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read by the desk on 2026-12-16; could not be reopened on 2026-12-17. Source of the Dec. 18 start time.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-celtics-wizards-ev1', 'bd-20261217-celtics-wizards', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Total rebounds are left out because the two recaps disagree (56-53 Washington vs. 47-44 Boston). No postgame quotes were found in the sources opened.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-patriots-maye-travel', 'drake-maye-travel-kansas-city-tommy-devito-practices-ribs-patriots-chiefs-december-16-2026', 'newsroom', 'news_story', 'nfl', 'EDITORIAL_REVIEW', 0, 'Drake Maye Will Join the Patriots on the Sideline in Kansas City, but DeVito Is Set to Start', 'Tommy DeVito practiced on Wednesday, Dec. 16, after missing Tuesday with sore ribs. New England is 7-6 and one game out of a playoff spot.', 'Drake Maye will travel with the Patriots to Kansas City for the game against the Chiefs on Monday, Dec. 21, coach Mike Vrabel said on Wednesday, Dec. 16. He will watch, not play.

It will be the quarterback''s first game on the sideline since he broke his right fibula against the Lions on Nov. 15.

"I think he''s moving around better, and his spirits are good," Vrabel said.

## When could Maye return?

There is no date. Vrabel has ruled him out for Monday. ESPN reported that the injury was expected to keep him out deep into the regular season, if he returns this year at all. He did not need surgery.

The Patriots never put Maye on injured reserve, so he can return at any time once he is cleared, The Boston Globe reported.

Vrabel had kept him away from games because he could not move well enough to stay safe on the sideline, NESN said.

## DeVito is back at practice

Tommy DeVito practiced on Wednesday after sitting out on Tuesday. He hurt his ribs in the 10-9 loss to the Vikings on Thursday, Dec. 10, a game in which he was hit 10 times, MassLive reported.

"There''s no doubt that I was going to be out there," DeVito said.

New England is 2-1 in his three starts. If he could not play, Behren Morton would be next. Morton has never thrown a pass in a regular-season game, NESN said.

## The playoff picture

The Patriots are 7-6, one game behind the Steelers and Browns, who are both 8-5 and hold the last two AFC playoff spots. The Chiefs are 9-4.

After Kansas City, New England plays at the Jets (4-9), then hosts the Broncos (10-3) and the Dolphins (1-12), ESPN said.

The team''s first official injury report of the week is due on the evening of Thursday, Dec. 17.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2609/9938414/2000w_q95.jpg', 'A B-2 flyover at Arrowhead Stadium in Kansas City, Missouri, before the Chiefs'' home opener on Sept. 14, 2026 (file photo). Photo: Senior Airman Bryce Moore, 509th Bomb Wing, public domain (US government work), via DVIDS (image 9938414).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 8, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-patriots-maye-travel-src1', 'bd-20261217-patriots-maye-travel', 'Drake Maye to join Patriots on Kansas City trip', 'https://www.espn.com/nfl/story/_/id/50801803/drake-maye-join-patriots-upcoming-kansas-city-trip', 'ESPN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the recovery outlook, the standings, the schedule and DeVito practicing.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-patriots-maye-travel-src2', 'bd-20261217-patriots-maye-travel', 'Mike Vrabel Shares Positive Drake Maye Injury Update Ahead of Patriots vs. Chiefs', 'https://nesn.com/new-england-patriots/news/mike-vrabel-drake-maye-injury-update-patriots-vs-chiefs/f309edfd21d41ee2044e06fa', 'NESN', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the Vrabel quote, the sideline safety point and the Morton note.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-patriots-maye-travel-src3', 'bd-20261217-patriots-maye-travel', 'Patriots takeaways: Drake Maye to travel with team for Monday night game in Kansas City', 'https://sports.yahoo.com/nfl/articles/patriots-takeaways-drake-maye-travel-213322226.html', 'MassLive (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the DeVito quote and the injury report timing.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-patriots-maye-travel-src4', 'bd-20261217-patriots-maye-travel', 'With Drake Maye on the Patriots sideline, Tommy DeVito set to start Monday night against the Chiefs', 'https://www.bostonglobe.com/2026/12/16/sports/patriots-drake-maye-tommy-devito/', 'The Boston Globe', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the injured reserve point.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-patriots-maye-travel-ev1', 'bd-20261217-patriots-maye-travel', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'New since the live Dec. 16 story on Henderson and Brown. Not a game preview: the Chiefs game is on Monday, Dec. 21.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-red-sox-lockout', 'red-sox-garrett-whitlock-mlb-lockout-cooler-heads-salary-cap-offseason-plans-december-16-2026', 'newsroom', 'news_story', 'mlb', 'EDITORIAL_REVIEW', 0, 'Red Sox Player Rep Garrett Whitlock Expects ''Cooler Heads'' to End the Lockout', 'He opposes the salary cap that owners want. Boston''s coaches gave players their winter plans before contact was cut off on Dec. 2.', 'Red Sox pitcher Garrett Whitlock, who represents his teammates in the players'' union, says he is hopeful that baseball''s lockout will end without lost games.

"I believe cooler heads will prevail, in all honesty," Whitlock said on MassLive''s Fenway Rundown podcast on Wednesday, Dec. 16.

The lockout began just after midnight on Dec. 2. Teams cannot sign or trade major league players, and coaches cannot talk with them about baseball.

## The main sticking point

Owners want a salary cap, and MassLive described that as the biggest obstacle to a deal. Whitlock is against it. "A salary cap goes against everything in capitalism," he said.

Asked about the worst case, in which regular-season games are missed, he said he "would hate that" and allowed that he might be too optimistic.

Whitlock follows Matt Barnes and Nick Pivetta as the team''s player representative. He joked that he was "voluntold" to take the job.

## How the Red Sox prepared

Coaches knew a lockout was likely, so they handed out winter assignments early, The Boston Globe reported.

Pitching coach Andrew Bailey connected with all of the major league pitchers by the middle of October. Most had started throwing programs by the end of that month.

"I don''t need to be a babysitter," Bailey said. He told the Globe the staff has no concerns.

Hitting coach John Soteropulos said in November that the situation was "definitely not ideal" but that he would not call it unnerving.

## New faces to reach

Two newcomers joined shortly before the shutdown. Jake Bauers, a first baseman and designated hitter, signed a four-year, $58 million contract in mid-November. Catcher Nick Fortes came in a trade with the Rays.

No talks or settlement date were reported in either story.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2306/7863160/2000w_q95.jpg', 'Massachusetts National Guard members hold a flag along the outfield wall at Fenway Park before a Red Sox game on June 14, 2023 (file photo). Photo: Sgt. 1st Class Steven Eaton, Massachusetts National Guard Public Affairs, public domain (US government work), via DVIDS (image 7863160).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 6, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-red-sox-lockout-src1', 'bd-20261217-red-sox-lockout', 'Red Sox'' Garrett Whitlock hopeful ''cooler heads will prevail'' in MLB lockout', 'https://sports.yahoo.com/mlb/articles/red-sox-garrett-whitlock-hopeful-215231803.html', 'MassLive (via Yahoo Sports)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the Whitlock remarks and the salary cap dispute.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-red-sox-lockout-src2', 'bd-20261217-red-sox-lockout', 'Red Sox coaches had to give players their offseason homework early', 'https://www.bostonglobe.com/2026/12/16/sports/red-sox-offseason-work-mlb-lockout/', 'The Boston Globe', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. Source of the lockout rules, the coaches and the roster additions.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-red-sox-lockout-ev1', 'bd-20261217-red-sox-lockout', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'No settlement talks were reported in the two stories opened.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-mit-pompeii', 'mit-pompeii-course-roman-concrete-masic-broadhead-global-classroom-december-2026', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT Turns Pompeii Into a Classroom to Study Why Roman Concrete Lasts', 'Students spent 12 days at the buried city, working with ancient recipes for concrete, plaster and pigment.', 'MIT students have been studying ancient Roman materials in one of the best places to find them: Pompeii, the city buried when Mount Vesuvius erupted in the year 79.

The course, "The Making of Roman Pompeii," ran for the first time during MIT''s January term in 2026, MIT News reported on Wednesday, Dec. 16. It pairs materials science with history.

This is a teaching program, and the article reports no new research findings.

## What the students did

The class spent three days in Rome and 12 at Pompeii. It also visited Herculaneum, another buried town, and the national archaeological museum in Naples.

Students worked hands-on with the materials Roman builders used:

- **Concrete,** including a method called hot mixing that uses quicklime
- **Gypsum** and **cocciopesto,** a Roman mix made with crushed ceramics
- **Egyptian blue,** an early manufactured pigment
- **Mosaics** made from cut stone, with mosaic artist Franco Vitelli

## Why Roman concrete interests scientists

Some Roman structures have lasted about 2,000 years. Admir Masic, an associate professor of civil and environmental engineering who helps lead the course, studies why.

"This material can heal itself over thousands of years," Masic told MIT News.

He also has a business interest in the subject. Masic co-founded a company that works to bring Roman-style concrete to market, MIT News said.

## Two fields, one site

Will Broadhead, an associate professor of history, teaches the course with Masic, senior lecturer Linda Rabieh and senior lecturer Mike Tarkanian.

Broadhead said the first archaeologists at Pompeii were nearly all historians or classicists. Bringing in engineers opens different questions, such as how materials were made, moved and reused.

The group works with Italy''s culture ministry and the scientific staff of the Archaeological Park of Pompeii.

## What comes next

MIT has a five-year agreement with the park. Broadhead hopes the course will grow into a research program that could last 10 years.

Money for the course came from the MIT Human Insight Collaborative and a fund for MIT classes taught abroad.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/1208/639579/2000w_q95.jpg', 'Visitors at the ruins of Pompeii, Italy, in July 2012, during a stop by Marine Corps Gen. James F. Amos (file photo; not the MIT group). Photo: Sgt. Mallory VanderSchans, U.S. Marine Corps, public domain (US government work), via DVIDS (image 639579).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 7, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-mit-pompeii-src1', 'bd-20261217-mit-pompeii', 'Learning from Roman Pompeii', 'https://news.mit.edu/2026/learning-from-roman-pompeii-1216', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 16, 2026. No research paper is cited; this is an article about a course (1.059/3.079/21H.079). MIT photos were not used.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-mit-pompeii-ev1', 'bd-20261217-mit-pompeii', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'A course feature, not a research result; the story says so. Every MIT research article dated Dec. 10 or later that the desk could open was already covered. Two general lines come from background knowledge rather than the article: that cocciopesto uses crushed ceramics and that some Roman structures have lasted about 2,000 years.', '2026-12-17T11:00:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261217-mit-computing-dean', 'mit-schwarzman-college-of-computing-dean-dan-huttenlocher-stepping-down-june-2027', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT''s First Computing Dean, Dan Huttenlocher, Will Step Down in June 2027', 'He has led the Schwarzman College of Computing since 2019. MIT''s newer AI major is now its second largest.', 'The first dean of MIT''s Schwarzman College of Computing will step down at the end of June 2027, MIT News reported on Monday, Dec. 14.

Dan Huttenlocher has led the college since it opened its doors in 2019. He will stay at MIT as a professor of electrical engineering and computer science, with a joint appointment at the business school, MIT Sloan.

## What the college does

MIT created the college in 2019 with a $350 million gift from Stephen A. Schwarzman. Its job is to strengthen computer science and to connect computing with every other field on campus.

Some results so far, according to MIT News:

- **Hiring:** plans for 50 new faculty positions, half in computer science and AI and half shared with other departments
- **Classes:** more than 1,700 students took courses in the 2025-26 school year through Common Ground, a program that blends computing with other subjects
- **AI major:** launched in 2022, it is now the second-largest undergraduate major at MIT
- **Research fellows:** a $20 million gift supports five new postdoctoral fellows each year

The college also runs a program on the social and ethical responsibilities of computing.

## How fast the field moved

The college opened three years before ChatGPT made AI a household topic. Huttenlocher said the speed of the change surprised him.

"The pace at which advances in AI have made the college''s objectives so broadly relevant is shocking," he said.

## His next job

Huttenlocher will help direct a new hub on AI and creativity, run with MIT''s design academy and Germany''s Hasso Plattner Institute.

He earned two graduate degrees at MIT in the 1980s. He later taught at Cornell University and was the founding dean of Cornell Tech in New York City.

## Who takes over

No successor has been named. Provost Anantha Chandrakasan will set up a committee to advise on the search. MIT News did not say when a choice is expected.', 'Boston Daily Staff', 'https://d1ldvf68ux039x.cloudfront.net/thumbs/photos/2508/9267495/2000w_q95.jpg', 'A Marine Corps fellow outside MIT''s Beaver Works lab in Cambridge after an artificial intelligence program in August 2025 (file photo; not Dan Huttenlocher). Photo: Tech. Sgt. Shaei Rodriguez, Department of the Air Force AI Accelerator, public domain (US government work), via DVIDS (image 9267495).', 'public_domain', 'newsroom', 'content/2026-12-17.sql', 7, 0, 'newsroom-assistant', '2026-12-17T11:00:00.000Z', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261217-mit-computing-dean-src1', 'bd-20261217-mit-computing-dean', 'Dan Huttenlocher to step down as dean of the MIT Schwarzman College of Computing', 'https://news.mit.edu/2026/dan-huttenlocher-steps-down-dean-mit-schwarzman-college-computing-1214', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-17T11:00:00.000Z', 'Opened and read on 2026-12-17. Published Dec. 14, 2026. No research paper; this is a leadership announcement. MIT photos were not used.', 'newsroom-assistant', '2026-12-17T11:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261217-mit-computing-dean-ev1', 'bd-20261217-mit-computing-dean', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'A leadership story, not a research result. The photo shows a Marine Corps fellow at MIT, and the caption says it is not Huttenlocher; consider swapping in a campus photo. The ChatGPT timing (November 2022) is background knowledge.', '2026-12-17T11:00:00.000Z');
