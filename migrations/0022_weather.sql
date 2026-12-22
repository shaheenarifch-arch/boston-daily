-- Weather (Dec. 21, 2026): a Weather section under Local for weather news, shown in the menu next to Local
-- (its menu link opens /weather; sort 5.5 puts it right after Local, sort 5, and before the towns, sort 6+), and a small cache for National Weather Service data.
-- No ads, products or partner offers on weather pages.
INSERT OR IGNORE INTO sections (slug, name, kind, parent_slug, sort_order, in_nav, commerce_allowed, always_human, description, partner_offers) VALUES
('weather', 'Weather', 'news', 'local', 5.5, 1, 0, 0, 'Boston and Massachusetts weather: alerts, storms and the forecast from the National Weather Service', 0);

-- One row per data set (key 'boston'), refreshed about every 15 minutes by the five-minute job.
CREATE TABLE IF NOT EXISTS weather_cache (
  key        TEXT PRIMARY KEY,
  data       TEXT NOT NULL,
  fetched_at TEXT NOT NULL
);
