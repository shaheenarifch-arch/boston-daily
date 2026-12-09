-- Local becomes the home page (Dec 8, 2026): Local moves to the front of the news menu,
-- and four Local sub-sections hold the evergreen Boston/Massachusetts content.
UPDATE sections SET sort_order = 5, description = 'Boston and Massachusetts news: the State House, City Hall, the MBTA and your neighborhood' WHERE slug = 'local';

INSERT OR IGNORE INTO sections (slug, name, kind, parent_slug, sort_order, in_nav, commerce_allowed, always_human, description) VALUES
('boston-events', 'Boston Events', 'news', 'local', 6, 0, 1, 0, 'What is on in Boston this week: festivals, concerts, games, markets and free events'),
('ma-laws', 'MA Laws Explained', 'news', 'local', 7, 0, 0, 0, 'New Massachusetts laws and rules in plain English: what changes, when, and who is affected'),
('boston-how-to', 'Boston How-To', 'news', 'local', 8, 0, 1, 0, 'Practical guides for living in Boston: permits, parking, the T, schools, taxes and city services'),
('neighborhoods', 'Neighborhoods', 'news', 'local', 9, 0, 1, 0, 'News from Boston neighborhoods and nearby towns, one street at a time');
