-- Newsroom draft for 2026-11-28: Supreme Court of Canada largely upholds Quebec's secularism law (Bill 21).
-- The editor sent a Google News item on 2026-11-28 and asked for this story. World section.
-- Loads as an EDITORIAL_REVIEW draft; nothing is public until the editor approves and publishes it in /admin.
-- Facts restated in Boston Daily's own words. The court's reasons, votes and quotes come from Canadian HR Reporter's
-- summary of English Montreal School Board v. Quebec (Attorney General), 2026 SCC 41 (opened and read on 2026-11-28).
-- The ruling and its date are confirmed by CBC News, Al Jazeera and CP24 (search results read on 2026-11-28; the
-- CBC page could not be opened from the newsroom tools). Post-ruling reactions were not verified, so the story names
-- none beyond the parties' long-standing positions. sensitive = 1: religious freedom story, so no commercial modules.
-- Hero image: a real photo new to the site, licence checked on the Commons file page on 2026-11-28:
-- Jeangagnon, CC BY-SA 4.0.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261128-canada-scc-bill-21', 'supreme-court-of-canada-upholds-quebec-bill-21-secularism-law', 'newsroom', 'news_story', 'world', 'EDITORIAL_REVIEW', 1, 'Canada''s Supreme Court largely upholds Quebec''s ban on religious symbols for public workers', 'In a divided ruling on Friday, Nov. 27, the court left Bill 21 in force for teachers, police and judges, but struck the face-covering rule for members of Quebec''s legislature.', 'The Supreme Court of Canada on Friday, Nov. 27, largely upheld Quebec''s secularism law, known as Bill 21, which bars public employees in positions of authority, such as teachers, police officers and judges, from wearing religious symbols such as hijabs, turbans and kippahs at work, CBC News and Al Jazeera reported.

The court dismissed the appeals brought by the English Montreal School Board and civil liberties and religious groups, and declared the law "valid and operative" with one exception, according to Canadian HR Reporter''s summary of the decision, English Montreal School Board v. Quebec (Attorney General).

## The one part that fell

The exception is the rule requiring members of Quebec''s National Assembly to do their work with their faces uncovered. A majority found it violates the Charter''s guarantee of the right to vote and run for office, a right Quebec''s override cannot reach, and Quebec offered no justification for it. The rule no longer applies to elected members, though the religious-symbols ban still covers the justice minister and the Assembly''s president and vice-presidents, the summary said.

## Why the law survived

Quebec passed Bill 21 in 2019 and invoked the Charter''s notwithstanding clause, Section 33, in advance, shielding it from most rights challenges. Chief Justice Richard Wagner, joined by two colleagues, wrote that the clause has only formal requirements: an express declaration naming the rights being overridden, which lapses after five years unless renewed.

Wagner wrote that the law is "rooted in Quebec''s legitimate and historical commitment" to the secular state, while also acknowledging its harmful effects on those affected, "most of whom are Muslim women," according to the summary.

## A split court

The seven judges wrote four sets of reasons. Four of them said courts may still declare that an overridden law breaches Charter rights, even when the law stays in force, so voters know what they are deciding when the override comes up for renewal. Three of those judges found the religious-symbols rules unjustifiably infringe freedom of religion, freedom of expression and equality, but agreed the law stands because of the override.

The court rejected, 4-3, the argument that the law breaches the Charter''s gender-equality guarantee, which the override cannot touch, and rejected, 4-2, the argument that it violates English-speaking Quebecers'' right to run their own schools.

## What comes next

The ruling ends a legal fight that began soon after the law passed in 2019. The override must be renewed every five years to keep the law shielded, and Quebec moved to renew it for Bill 21 in 2024. Supporters say the law reflects Quebec''s secular values; opponents, including the school board and civil liberties groups that brought the case, have argued for years that it discriminates against religious minorities.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dd/Edifice_de_la_Cour_supreme_du_Canada_-_02.jpg/1280px-Edifice_de_la_Cour_supreme_du_Canada_-_02.jpg', 'The Supreme Court of Canada building on Wellington Street in Ottawa (file photo). Photo: Jeangagnon, via Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-11-28-quebec-bill-21.sql', 8, 0, 'newsroom-assistant', '2026-11-29T04:50:00.000Z', '2026-11-29T04:50:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261128-canada-scc-bill-21-src1', 'bd-20261128-canada-scc-bill-21', 'Supreme Court of Canada upholds Quebec''s secularism law (Nov. 27, 2026)', 'https://www.hrreporter.com/focus-areas/diversity/supreme-court-of-canada-upholds-quebecs-secularism-law/395217', 'Canadian HR Reporter', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-11-29T04:50:00.000Z', 'Opened and read by the newsroom assistant on 2026-11-28. Summarizes 2026 SCC 41: votes, authors of reasons and quotes.', 'newsroom-assistant', '2026-11-29T04:50:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261128-canada-scc-bill-21-src2', 'bd-20261128-canada-scc-bill-21', 'Supreme Court of Canada upholds Quebec''s controversial secularism law, with 1 exception', 'https://ici.radio-canada.ca/rci/en/news/2303455/supreme-court-of-canada-upholds-quebecs-controversial-secularism-law-with-1-exception', 'CBC News', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-11-29T04:50:00.000Z', 'Headline, date and lead confirmed from search results on 2026-11-28; the page itself could not be opened from the newsroom tools.', 'newsroom-assistant', '2026-11-29T04:50:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261128-canada-scc-bill-21-src3', 'bd-20261128-canada-scc-bill-21', 'Canada''s top court largely upholds Quebec''s religious symbols ban', 'https://www.aljazeera.com/news/2026/11/27/canadas-top-court-largely-upholds-quebecs-religious-symbols-ban', 'Al Jazeera', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-11-29T04:50:00.000Z', 'Lead and the list of covered jobs and symbols confirmed from search results on 2026-11-28.', 'newsroom-assistant', '2026-11-29T04:50:00.000Z');

INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261128-canada-scc-bill-21-ev1', 'bd-20261128-canada-scc-bill-21', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from Canadian HR Reporter, CBC News and Al Jazeera; the editor asked for it on 2026-11-28. Awaiting editor approval', '2026-11-29T04:50:00.000Z');
