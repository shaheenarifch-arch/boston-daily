-- Opinion column by Shaheen Arif, Editor (2026-12-29): "How Hackers Are Using AI to Attack, and What We Can Do to Stop Them".
-- He asked for this piece in bullets with no paragraphs in the main chat on 2026-12-29 (4:45 PM ET), then asked for it on
-- Boston Daily. Kept as headed bullet lists with a one-line intro. Opinion, so no reported facts were added.
-- Hero photo: Wikimedia Commons, File:Cybercrime - keyboard and handcuffs.jpg, Westpress Kaliningrad archive (Klops.ru),
-- CC BY-SA 4.0 (licence read on the file page on 2026-12-29). No event name or year in the photo. Not used on any other story.
-- Loads as an EDITORIAL_REVIEW draft in Columns (under Opinion); the editor approves it in /admin to publish.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261229-op-ai-hacking', 'how-hackers-are-using-ai-to-attack-and-what-we-can-do-to-stop-them', 'newsroom', 'opinion', 'columns', 'EDITORIAL_REVIEW', 0, 'How Hackers Are Using AI to Attack, and What We Can Do to Stop Them', 'AI makes attacks faster and more convincing. Simple habits and the right tools can still stop most of them.', 'Attackers now use AI at every step. Here is how, and how to fight back.

## How Hackers Use AI

- **Phishing:** flawless, personalised scam emails written in seconds.
- **Deepfakes:** cloned voices and videos of bosses asking for wire transfers.
- **Malware:** AI writes and reshapes code to dodge antivirus.
- **Recon:** scrapes LinkedIn and social media to profile targets.
- **Password cracking:** smarter guessing from leaked data patterns.
- **Fake chatbots and sites:** convincing clones that steal logins.

## How to Stop Them

- **MFA everywhere:** passkeys or app codes, not SMS.
- **Verify by call-back:** confirm any money or access request on a known number.
- **AI-based defence:** email filters and endpoint tools that spot odd behaviour.
- **Train staff:** regular phishing and deepfake drills.
- **Zero trust:** least access, segment networks, log everything.
- **Patch fast:** update systems and remove unused accounts.
- **Incident plan:** know who does what when an attack hits.

*Shaheen Arif is the Editor of Boston Daily and an AI implementer. This article represents his opinion.*', 'Shaheen Arif | Editor, Boston Daily', 'https://upload.wikimedia.org/wikipedia/commons/e/e4/Cybercrime_-_keyboard_and_handcuffs.jpg', 'Handcuffs on a computer keyboard (file photo). Photo: Westpress Kaliningrad archive (Klops.ru) / Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-12-29-ai-hacking-column.sql', 7, 0, 'newsroom-assistant', '2026-12-29T22:00:00.000Z', '2026-12-29T22:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src1', 'bd-20261229-op-ai-hacking', 'Column requested by the author', NULL, 'Shaheen Arif, Editor, Boston Daily', 'editor', 'ORIGINAL', 1, 0, '2026-12-29T22:00:00.000Z', 'Bullet piece the editor asked for on 2026-12-29 and chose to run on Boston Daily. Bullets only, at his request.', 'newsroom-assistant', '2026-12-29T22:00:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261229-op-ai-hacking-src2', 'bd-20261229-op-ai-hacking', 'File:Cybercrime - keyboard and handcuffs.jpg', 'https://commons.wikimedia.org/wiki/File:Cybercrime_-_keyboard_and_handcuffs.jpg', 'Wikimedia Commons (Westpress Kaliningrad)', 'web', 'LICENSED_REPUBLISH', 1, 0, '2026-12-29T22:00:00.000Z', 'Hero photo licence: CC BY-SA 4.0, not altered. Checked 2026-12-29.', 'newsroom-assistant', '2026-12-29T22:00:00.000Z');
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261229-op-ai-hacking-ev1', 'bd-20261229-op-ai-hacking', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Opinion column by Shaheen Arif on AI-powered attacks and defences; awaiting his approval', '2026-12-29T22:00:00.000Z');
