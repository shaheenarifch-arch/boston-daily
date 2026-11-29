-- Newsroom drafts for 2026-11-28: one Science story and one Technology story from MIT News.
-- The editor sent the MIT News antibiotics article on 2026-11-28 and asked for the Science and Technology
-- pages to be updated. The antibiotics study goes to Science; for Technology the newsroom picked MIT News'
-- Nov. 23 analog-chip AI story (not yet on the site).
-- Both load as EDITORIAL_REVIEW drafts; nothing is public until the editor approves and publishes them in /admin.
-- Facts restated in Boston Daily's own words from the MIT News articles (opened and read on 2026-11-28).
-- MIT News photos are not used (both credit Getty Images). Hero images are real photos new to the site,
-- licenses checked on the Commons file pages on 2026-11-28:
--   Pseudomonas aeruginosa SEM.jpg: CDC / Janice Haney Carr, public domain.
--   AD580.jpg (Analog Devices AD580 voltage reference die): Mister rf, CC BY-SA 4.0.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261128-mit-antibiotic-antidote', 'mit-drug-antidote-strategy-could-revive-discarded-antibiotic-candidates', 'newsroom', 'news_story', 'science', 'EDITORIAL_REVIEW', 0, 'MIT pairs a toxic drug with its own antidote to fight pneumonia in mice', 'By steering a too-toxic compound to the infection and sending a protein "security guard" after any that escapes, researchers say they could rescue drug candidates that were thrown out as unsafe.', 'With more bacteria shrugging off existing antibiotics, scientists have been finding new drug candidates faster than ever, from microbe and plant genomes to AI searches. Many of those compounds kill bacteria well but also damage human cells, so they never get developed. A team at MIT says it has found a way to make some of them safe enough to use.

The study, published Nov. 27 in Nature Communications, was led by MIT research scientist Tahoura Samad, with Sangeeta Bhatia, a professor of health sciences and technology and of electrical engineering and computer science, as senior author, MIT News reported.

## Two steps to cut the damage

The researchers started with calicheamicin, a DNA-damaging compound made by a soil bacterium. It is used against some leukemias but is far too toxic to be an antibiotic.

First, they tied the drug to a small protein that grabs onto albumin, a carrier protein that is always moving through the blood. The link between the two can only be cut by an enzyme that immune cells release where an infection is, so the drug is set free mainly at the infection site.

That alone cleared infections in mice but still harmed the liver too much. So the team added an antidote. The bacterium that makes calicheamicin protects itself with enzymes that neutralize it, and the researchers engineered one of them to ride on albumin too. Circulating in the blood, it mops up any drug that leaks away from the infection before it reaches the liver. Samad compared it to a security guard waiting for anything that escapes.

## Results so far

In mice with pneumonia caused by Pseudomonas aeruginosa or Staphylococcus aureus, the drug-plus-antidote treatment cleared the infections without signs of liver damage, according to MIT News. In lab dishes, the drug also killed several other bacteria, including MRSA, E. coli and Klebsiella pneumoniae.

The work has only been tested in animals and lab cultures, not in people.

## Why it matters

Starting from drugs already used for cancer could save years, Bhatia said, because much of the early safety and regulatory work has been done. The team is now looking for antidotes to pair with other compounds, including existing antibiotics that doctors avoid because they can harm the kidneys or other organs. The same idea could also soften the side effects of cancer drugs, the researchers said.

The research was funded in part by the National Institute of Allergy and Infectious Diseases and other NIH institutes, MIT News reported.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/cf/Pseudomonas_aeruginosa_SEM.jpg/1280px-Pseudomonas_aeruginosa_SEM.jpg', 'Pseudomonas aeruginosa bacteria under a scanning electron microscope, one of the pneumonia-causing bacteria in the MIT study (file image). Photo: CDC / Janice Haney Carr, via Wikimedia Commons, public domain', 'public_domain', 'newsroom', 'content/2026-11-28-mit-science-tech.sql', 7, 0, 'newsroom-assistant', '2026-11-29T04:45:00.000Z', '2026-11-29T04:45:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261128-mit-antibiotic-antidote-src1', 'bd-20261128-mit-antibiotic-antidote', 'Engineering antibiotics could expand the pool of new drug candidates (Anne Trafton, Nov. 27, 2026)', 'https://news.mit.edu/2026/engineering-antibiotics-could-expand-new-drug-candidates-pool-1127', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-11-29T04:45:00.000Z', 'Sent by the editor on 2026-11-28; opened and read by the newsroom assistant. Study: "Expanding antimicrobial chemical space by engineering drug safety," Nature Communications.', 'newsroom-assistant', '2026-11-29T04:45:00.000Z');

INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261128-mit-antibiotic-antidote-ev1', 'bd-20261128-mit-antibiotic-antidote', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from MIT News; the editor sent the article on 2026-11-28 for the Science page. Awaiting editor approval', '2026-11-29T04:45:00.000Z');

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261128-mit-slic-analog-chips', 'mit-slic-small-ai-model-designs-analog-chips-on-a-laptop', 'newsroom', 'news_story', 'technology', 'EDITORIAL_REVIEW', 0, 'MIT trains a laptop-sized AI to design analog chips, keeping company data in-house', 'The method, called SLIC, teaches a small language model to tune circuit designs almost as well as a frontier model, without sending confidential foundry data to the cloud.', 'Analog chips are the parts of a device that deal with the messy real world: boosting a phone''s radio signal, managing power, reading a car''s engine sensors. Designing them is still largely hand work, with engineers nudging dozens of settings until a circuit meets its targets.

Big cloud AI models can help, but chipmakers are wary of sending their confidential designs and foundry data to an outside service. MIT researchers say they have a way around that, MIT News reported on Nov. 23.

## Small model, local data

Their method, Small LM Iterating on Circuits, or SLIC, trains a language model with a few billion parameters, several thousand times smaller than today''s frontier models, to do analog circuit design. It is small enough to run on a laptop, so a company can train and use it on its own data without that data leaving the building.

"With our technique, engineers can train a small, locally deployable model, using their own confidential data," said Yan Xu, an MIT graduate student in electrical engineering and computer science and the paper''s lead author.

## Learning like an engineer

The team set out to copy how people learn the job. A large model first produces worked examples of the design process. The small model studies those, then practices on new problems by itself: it guesses design values, runs a circuit simulation, checks the results and keeps refining. Even after a design meets its goals, the training keeps rewarding further gains.

Because the model explains its reasoning in plain language, engineers can follow its choices, said senior author Ruonan Han, an MIT professor of electrical engineering and computer science.

## How it did

In tests, the small SLIC model came close to the performance of OpenAI''s latest GPT model while using a fraction of the computing power, and it held up on circuit types it had not seen before and on real commercial chip processes, according to MIT News.

"We are seeing an increasing demand for analog chips, but the speed of design has not kept up," said Wenjie Lu of Analog Devices, a co-author.

The work involved researchers from MIT, IBM Research and Analog Devices, which helped fund it, and will be presented at the 2026 NeurIPS conference. The team next wants to build systems in which several small models each work on part of a complex chip.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0a/AD580.jpg/1280px-AD580.jpg', 'The silicon die of an Analog Devices AD580 voltage reference, an analog chip, seen under magnification (file image). Photo: Mister rf, via Wikimedia Commons, CC BY-SA 4.0', 'licensed', 'newsroom', 'content/2026-11-28-mit-science-tech.sql', 7, 0, 'newsroom-assistant', '2026-11-29T04:45:00.000Z', '2026-11-29T04:45:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261128-mit-slic-analog-chips-src1', 'bd-20261128-mit-slic-analog-chips', 'AI-driven technique could help engineers design analog chips faster and with less expense (Adam Zewe, Nov. 23, 2026)', 'https://news.mit.edu/2026/ai-driven-technique-could-help-engineers-design-analog-chips-faster-and-less-expensive-1123', 'MIT News', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-11-29T04:45:00.000Z', 'Opened and read by the newsroom assistant on 2026-11-28. Paper: "SLIC: Reinforcement Fine-Tuning Small LMs for Multi-Turn Analog Circuit Optimization," NeurIPS 2026.', 'newsroom-assistant', '2026-11-29T04:45:00.000Z');

INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261128-mit-slic-analog-chips-ev1', 'bd-20261128-mit-slic-analog-chips', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted from MIT News for the Technology page; the editor asked on 2026-11-28 for Science and Technology updates. Awaiting editor approval', '2026-11-29T04:45:00.000Z');
