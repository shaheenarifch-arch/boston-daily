/**
 * Self-managing database setup, run once per Worker isolate:
 * 1. An empty database gets the base schema + seed data.
 * 2. Schema migrations not yet recorded in d1_migrations are applied (same table wrangler uses).
 * 3. Dated content packages (newsroom drafts) not yet in content_imports are loaded.
 * So every GitHub push that adds a migration or a content package deploys itself.
 */
import m0001 from '../migrations/0001_init.sql';
import m0002 from '../migrations/0002_comments_and_attribution.sql';
import m0003 from '../migrations/0003_fix_wikimedia_image_host.sql';
import m0004 from '../migrations/0004_opinion_subsections.sql';
import m0005 from '../migrations/0005_newsletter_subscribers.sql';
import m0006 from '../migrations/0006_analytics_and_login_guard.sql';
import m0007 from '../migrations/0007_search_console_cache.sql';
import m0009 from '../migrations/0009_story_image_checks.sql';
import m0010 from '../migrations/0010_partner_offers.sql';
import m0011 from '../migrations/0011_advertise_ai_usage.sql';
import m0012 from '../migrations/0012_site_subscribers.sql';
import m0013 from '../migrations/0013_guest_posts.sql';
import m0014 from '../migrations/0014_local_section.sql';
import m0015 from '../migrations/0015_speakers_corner.sql';
import m0016 from '../migrations/0016_corner_events.sql';
import m0017 from '../migrations/0017_local_home.sql';
import m0018 from '../migrations/0018_district_towns.sql';
import m0019 from '../migrations/0019_jane_doe_section.sql';
import m0020 from '../migrations/0020_case_videos.sql';
import m0021 from '../migrations/0021_page_comments.sql';
import m0022 from '../migrations/0022_weather.sql';
import m0023 from '../migrations/0023_shop_clicks.sql';
import seedSql from '../seed/seed.sql';
import { CONTENT_PACKAGES } from '../content/index.js';

const MIGRATIONS = [
  ['0001_init.sql', m0001],
  ['0002_comments_and_attribution.sql', m0002],
  ['0003_fix_wikimedia_image_host.sql', m0003],
  ['0004_opinion_subsections.sql', m0004],
  ['0005_newsletter_subscribers.sql', m0005],
  ['0006_analytics_and_login_guard.sql', m0006],
  ['0007_search_console_cache.sql', m0007],
  ['0009_story_image_checks.sql', m0009],
  ['0010_partner_offers.sql', m0010],
  ['0011_advertise_ai_usage.sql', m0011],
  ['0012_site_subscribers.sql', m0012],
  ['0013_guest_posts.sql', m0013],
  ['0014_local_section.sql', m0014],
  ['0015_speakers_corner.sql', m0015],
  ['0016_corner_events.sql', m0016],
  ['0017_local_home.sql', m0017],
  ['0018_district_towns.sql', m0018],
  ['0019_jane_doe_section.sql', m0019],
  ['0020_case_videos.sql', m0020],
  ['0021_page_comments.sql', m0021],
  ['0022_weather.sql', m0022],
  ['0023_shop_clicks.sql', m0023],
];

let ready = null;

export function ensureDatabase(db) {
  if (!ready) ready = setup(db).catch((err) => { ready = null; throw err; });
  return ready;
}

async function setup(db) {
  await db.prepare('CREATE TABLE IF NOT EXISTS d1_migrations (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT UNIQUE, applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL)').run();
  const hasBase = await db.prepare("SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'sections'").first();
  if (hasBase) {
    // Databases set up by hand before tracking existed: record the base migration.
    await db.prepare("INSERT OR IGNORE INTO d1_migrations (name) VALUES ('0001_init.sql')").run();
  }
  const { results } = await db.prepare('SELECT name FROM d1_migrations').all();
  const applied = new Set(results.map((r) => r.name));

  for (const [name, sql] of MIGRATIONS) {
    if (applied.has(name)) continue;
    const statements = [...splitSql(sql), `INSERT OR IGNORE INTO d1_migrations (name) VALUES ('${name}')`];
    if (name === '0001_init.sql') statements.push(...splitSql(seedSql));
    await db.batch(statements.map((s) => db.prepare(s)));
    console.log(`Boston Daily: applied ${name}`);
  }

  const { results: loaded } = await db.prepare('SELECT name FROM content_imports').all();
  const done = new Set(loaded.map((r) => r.name));
  for (const [name, sql] of CONTENT_PACKAGES) {
    if (done.has(name)) continue;
    const statements = [...splitSql(sql), `INSERT OR IGNORE INTO content_imports (name, applied_at) VALUES ('${name}', '${new Date().toISOString()}')`];
    await db.batch(statements.map((s) => db.prepare(s)));
    console.log(`Boston Daily: loaded content ${name}`);
  }
}

/** Split SQL into statements on semicolons outside quotes; drops -- comments. */
export function splitSql(sql) {
  const out = [];
  let cur = '';
  let quote = null;
  for (let i = 0; i < sql.length; i++) {
    const ch = sql[i];
    if (quote) {
      cur += ch;
      if (ch === quote) {
        if (sql[i + 1] === quote) { cur += sql[++i]; } else { quote = null; }
      }
      continue;
    }
    if (ch === '-' && sql[i + 1] === '-') {
      while (i < sql.length && sql[i] !== '\n') i++;
      cur += '\n';
      continue;
    }
    if (ch === "'" || ch === '"') { quote = ch; cur += ch; continue; }
    if (ch === ';') {
      if (cur.trim()) out.push(cur.trim());
      cur = '';
      continue;
    }
    cur += ch;
  }
  if (cur.trim()) out.push(cur.trim());
  return out;
}
