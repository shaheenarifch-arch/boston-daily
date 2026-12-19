-- Reader comments on section pages (first: I Am Jane Doe). Same rules as story comments:
-- pre-moderated, nothing shows until an editor approves it in the admin "Reader comments" queue.
CREATE TABLE IF NOT EXISTS page_comments (
  id            TEXT PRIMARY KEY,
  page_slug     TEXT NOT NULL,
  name          TEXT NOT NULL,
  body          TEXT NOT NULL,
  status        TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected')),
  ip_hash       TEXT,
  moderated_by  TEXT,
  moderated_at  TEXT,
  created_at    TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_page_comments_page ON page_comments(page_slug, status, created_at);
CREATE INDEX IF NOT EXISTS idx_page_comments_status ON page_comments(status, created_at);
