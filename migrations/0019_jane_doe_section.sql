-- I Am Jane Doe page: running coverage of the Cornell Jane Doe case and future cases like it,
-- shown in the nav right after the 1st Amendment Page (Opinion, sort 120). No ads, products or partner offers.
INSERT OR IGNORE INTO sections (slug, name, kind, parent_slug, sort_order, in_nav, commerce_allowed, always_human, description, partner_offers) VALUES
('i-am-jane-doe', 'I Am Jane Doe', 'news', NULL, 125, 1, 0, 1, 'Running coverage of the I Am Jane Doe case and future cases of survivors seeking justice', 0);

-- The Dec. 19 updates story moves from US to this page.
UPDATE stories SET section_slug = 'i-am-jane-doe' WHERE id = 'bd-20261219-jane-doe-updates';
