-- Case TV: news-channel YouTube clips shown in a TV at the top of a case page (first: I Am Jane Doe).
-- Rows are curated: major news channels only, nothing that shows or names a survivor or an accused person.
-- Newest clips get the highest sort_order. A daily content package can add rows with INSERT OR IGNORE.
CREATE TABLE IF NOT EXISTS case_videos (
  video_id TEXT PRIMARY KEY,
  section_slug TEXT NOT NULL,
  title TEXT NOT NULL,
  channel TEXT NOT NULL,
  added_at TEXT NOT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0,
  active INTEGER NOT NULL DEFAULT 1
);
CREATE INDEX IF NOT EXISTS idx_case_videos_section ON case_videos (section_slug, active, sort_order);

-- First set, checked Dec 19, 2026: each is embeddable (YouTube oEmbed answered) and from a news channel.
INSERT OR IGNORE INTO case_videos (video_id, section_slug, title, channel, added_at, sort_order) VALUES
('ZboEf7HJ9Rg', 'i-am-jane-doe', 'Cornell releases result of no-confidence vote as defendants push to remove AG James', 'WHAS11 (TEGNA)', '2026-12-19T15:00:00.000Z', 100),
('mbIWUV97TEI', 'i-am-jane-doe', 'New York AG appoints veteran prosecutor for Cornell sexual assault probe', 'WNYT NewsChannel 13 Albany', '2026-12-19T15:00:00.000Z', 95),
('JS1eUMYu-EA', 'i-am-jane-doe', 'Cornell rape investigation raises questions about New York''s laws on consent, intoxication', 'CBS News', '2026-12-19T15:00:00.000Z', 90),
('O1KkyhWmEwg', 'i-am-jane-doe', 'Cornell case putting NY consent law under scrutiny', 'FOX 5 New York', '2026-12-19T15:00:00.000Z', 85),
('_OYeugB647c', 'i-am-jane-doe', 'Cornell agrees to independent review of how it handled alleged sexual assault', 'WHAS11 (TEGNA)', '2026-12-19T15:00:00.000Z', 80),
('6nlMJEzkjhM', 'i-am-jane-doe', '''I am Jane Doe'': Women unite online in support of Cornell rape accuser', 'MS NOW', '2026-12-19T15:00:00.000Z', 75),
('5-ffUqtIoGk', 'i-am-jane-doe', '''Everybody is here for her'': Cornell students stage sit-in for Jane Doe', 'NBC News', '2026-12-19T15:00:00.000Z', 70),
('6O0XUJOudQo', 'i-am-jane-doe', 'N.Y. AG Letitia James says Cornell rape allegation is now an active criminal investigation', 'CBS New York', '2026-12-19T15:00:00.000Z', 65),
('kMNA8Afd3I4', 'i-am-jane-doe', 'Latest on investigation into alleged rape at Cornell as Letitia James appointed as prosecutor', 'CBS News', '2026-12-19T15:00:00.000Z', 60),
('rvvCiepA_t4', 'i-am-jane-doe', 'Hochul appoints Letitia James as special prosecutor in Cornell sexual assault case', 'NBC News', '2026-12-19T15:00:00.000Z', 55);
