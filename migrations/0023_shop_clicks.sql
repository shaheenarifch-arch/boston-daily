-- Taps on Amazon links on Shaheen's websites (Dec. 23, 2026): a daily count per site, place and product.
-- Counts only. No visitor, IP address or browser details are stored.
CREATE TABLE IF NOT EXISTS shop_clicks (
  day  TEXT NOT NULL,
  site TEXT NOT NULL,
  slot TEXT NOT NULL CHECK (slot IN ('card','best','bar')),
  item TEXT NOT NULL,
  n    INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (day, site, slot, item)
);
