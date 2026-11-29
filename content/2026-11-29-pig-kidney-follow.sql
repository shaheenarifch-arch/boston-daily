-- Newsroom draft for 2026-11-29: running story to keep following — Mass General's genetically edited pig kidney transplants.
-- The editor sent the Mass General Brigham release on the first living-recipient transplant (March 21, 2024) on 2026-11-29
-- and asked for a story to keep following. News hook: the Nov. 23, 2026 announcement that a recipient passed one year
-- without dialysis. Health & Wellness section.
-- Loads as an EDITORIAL_REVIEW draft; nothing is public until the editor approves and publishes it in /admin.
-- Facts restated in Boston Daily's own words from: the Nov. 23, 2026 eGenesis/Mass General Brigham release (BioSpace copy,
-- opened and read 2026-11-29), the March 21, 2024 MGB release (opened and read 2026-11-29), MGB's Lancet bridge-to-transplant
-- story, MGH's second-xenotransplant release, and AP/HealthDay coverage (search results read 2026-11-29).
-- sensitive = 1: patient health story, so no commercial modules beside it.
-- Hero image: a real photo new to the site, public domain per its Commons file page (checked 2026-11-29):
-- File:Mghbullfinch.jpg, InvictaHOG at English Wikipedia.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261129-pig-kidney-follow', 'mass-general-pig-kidney-transplants-one-year-without-dialysis', 'newsroom', 'news_story', 'health-wellness', 'EDITORIAL_REVIEW', 1, 'A year without dialysis: Mass General''s pig kidney program reaches a new milestone', 'A New Hampshire woman who received a gene-edited pig kidney on Nov. 22, 2025 is still off dialysis, the longest such kidney has worked in a living person. A formal trial is due to begin in early 2027. Boston Daily is following this story.', 'A genetically engineered pig kidney transplanted at Massachusetts General Hospital has now kept a patient off dialysis for more than a year, the first time a pig organ has done so, eGenesis and Mass General Brigham announced on Monday, Nov. 23, 2026.

The patient, Molly Falco, 58, has had kidney failure from a condition diagnosed in childhood and started dialysis in 2024. She received the kidney, eGenesis'' investigational organ known as EGEN-2784, on Nov. 22, 2025, under the FDA''s Expanded Access pathway, which allows experimental treatment for seriously ill patients outside a formal trial. The companies said the kidney is still working.

Leonardo V. Riella, MD, PhD, who leads the hospital''s xenotransplantation program, called the one-year mark a milestone but said it is not the finish line. Tatsuo Kawai, MD, PhD, and Nahel Elias, MD, led the surgery.

## How the story began in Boston

Mass General performed the world''s first transplant of a gene-edited pig kidney into a living person on Saturday, March 16, 2024. The recipient, Richard "Rick" Slayman, 62, of Weymouth, had end-stage kidney disease and a failing human kidney from an earlier transplant. He lived 52 days after the surgery and died of heart causes the hospital judged unrelated to the transplant.

The pig kidneys come from eGenesis of Cambridge, which uses CRISPR gene editing to switch off pig viruses, remove three sugar molecules that trigger rapid rejection and add seven human genes that help control the immune response, inflammation and clotting. The 2024 kidney carried 69 edits in all.

## The timeline so far

- **March 16, 2024:** Richard Slayman receives the first pig kidney given to a living person, at Mass General. He dies 52 days later of causes judged unrelated to the organ.
- **Jan. 25, 2025:** Mass General''s second pig kidney transplant. The recipient, Tim Andrews of New Hampshire, goes 271 days without dialysis, a record at the time, before the kidney is removed in October 2025 as its function declines.
- **June 14, 2025:** Bill Stewart, 54, an athletic trainer from Dover, N.H., receives a pig kidney at Mass General.
- **Nov. 22, 2025:** Molly Falco receives her pig kidney.
- **January 2026:** Tim Andrews receives a human donor kidney, the first reported move from a pig organ to a human one.
- **Sept. 3, 2026:** Mass General Brigham doctors publish Andrews'' case in The Lancet as evidence a pig kidney can serve as a bridge to a human transplant.
- **Nov. 23, 2026:** Falco passes one year without dialysis. Six patients have now received EGEN-2784 through Expanded Access, the companies said; they did not give updates on the others in that announcement.

## Why it matters

More than 825,000 Americans have end-stage kidney disease, but fewer than 28,000 kidney transplants were done in the United States in 2024, according to the companies. More than half of patients on dialysis die within five years. Doctors hope pig organs could ease that shortage, either as a bridge while patients wait for a human kidney or, eventually, as a lasting treatment.

The results so far come from a handful of patients treated one at a time, not a controlled trial, so they cannot yet show how safe or effective the approach is for most patients.

## What to watch next

The FDA has cleared eGenesis to run a combined Phase 1/2/3 trial, called RESTORE, in 33 patients aged 50 to 70 who have kidney failure and are waiting for a human donor kidney. The companies expect it to begin in the first quarter of 2027. Boston Daily will update this story as the trial opens and as Mass General reports on its patients.

Disclosure from the companies'' announcement: Riella reports research grants to his institution from eGenesis, and Kawai reports consulting fees from the company.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9c/Mghbullfinch.jpg/1280px-Mghbullfinch.jpg', 'The Bulfinch Building at Massachusetts General Hospital in Boston (file photo). Photo: InvictaHOG at English Wikipedia, via Wikimedia Commons, public domain', 'public_domain', 'newsroom', 'content/2026-11-29-pig-kidney-follow.sql', 8, 0, 'newsroom-assistant', '2026-11-29T17:30:00.000Z', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261129-pig-kidney-follow-src1', 'bd-20261129-pig-kidney-follow', 'eGenesis and Mass General Brigham Announce First Patient to Surpass One Year of Dialysis Independence Following Porcine Kidney Transplant', 'https://www.biospace.com/press-releases/egenesis-and-mass-general-brigham-announce-first-patient-to-surpass-one-year-of-dialysis-independence-following-porcine-kidney-transplant', 'eGenesis / Mass General Brigham (Business Wire)', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-11-29T17:30:00.000Z', 'Opened and read on 2026-11-29. Falco case, six Expanded Access patients, RESTORE trial, kidney edits, background figures and disclosures.', 'newsroom-assistant', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261129-pig-kidney-follow-src2', 'bd-20261129-pig-kidney-follow', 'World''s First Genetically-Edited Pig Kidney Transplant into Living Recipient Performed at Massachusetts General Hospital', 'https://news.massgeneralbrigham.org/en/worlds-first-genetically-edited-pig-kidney-transplant-into-living-recipient', 'Mass General Brigham', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-11-29T17:30:00.000Z', 'Sent by the editor on 2026-11-29; opened and read. Slayman surgery on March 16, 2024, 69 edits, eGenesis of Cambridge.', 'newsroom-assistant', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261129-pig-kidney-follow-src3', 'bd-20261129-pig-kidney-follow', 'How a pig-kidney xenotransplant served as a successful bridge to human transplant', 'https://news.massgeneralbrigham.org/en/pig-kidney-xenotransplant-bridge-to-human-transplant', 'Mass General Brigham', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-11-29T17:30:00.000Z', 'Read from search results on 2026-11-29: Lancet paper on Andrews; Slayman survived 52 days, death from cardiac causes unrelated to the transplant.', 'newsroom-assistant', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261129-pig-kidney-follow-src4', 'bd-20261129-pig-kidney-follow', 'MGH performs second xenotransplant of genetically edited pig kidney into living recipient', 'https://www.massgeneral.org/news/press-release/mgh-performs-second-xenotransplant-of-genetically-edited-pig-kidney-into-living-recipient', 'Massachusetts General Hospital', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-11-29T17:30:00.000Z', 'Read from search results on 2026-11-29: second transplant on Jan. 25, 2025.', 'newsroom-assistant', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261129-pig-kidney-follow-src5', 'bd-20261129-pig-kidney-follow', 'Another New Hampshire man gets a pig kidney as transplant trials are poised to start', 'https://abc7.com/post/pig-kidney-trasnplant-bill-stewart-dover-new-hampshire-is-2ns-mass-general-patient-get-surgery-clinical-trial/17779274/', 'The Associated Press (via ABC7)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-11-29T17:30:00.000Z', 'Read from search results on 2026-11-29: Bill Stewart, 54, Dover, N.H., transplanted June 14, 2025.', 'newsroom-assistant', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261129-pig-kidney-follow-src6', 'bd-20261129-pig-kidney-follow', 'Pig Kidney Kept Man Alive For A Year While Awaiting A Human Organ Donation', 'https://www.medicinenet.com/pig_kidney_kept_man_alive_while_waiting_donation/news.htm', 'HealthDay (via MedicineNet)', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-11-29T17:30:00.000Z', 'Read from search results on 2026-11-29: Andrews lived with the pig kidney January 2025 to January 2026; Lancet paper. Removal date Oct. 23 confirmed by FOX coverage.', 'newsroom-assistant', '2026-11-29T17:30:00.000Z');

INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261129-pig-kidney-follow-ev1', 'bd-20261129-pig-kidney-follow', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Running story to keep following, drafted from the eGenesis/MGB Nov. 23 release, the 2024 MGB release the editor sent, and AP/HealthDay coverage. Awaiting editor approval', '2026-11-29T17:30:00.000Z');
