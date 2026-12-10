-- Front-page story for Friday, Dec. 11, 2026, at the editor's request (Dec. 10, 2026, evening): the Legislature's final passage of the
-- health care workplace violence bill, sent to Gov. Maura Healey. Local section + lead candidate + priority 10, so once approved it leads
-- the front page, directly under Live Boston TV. Loaded into EDITORIAL_REVIEW; nothing publishes without the editor's approval.
-- Photo: the editor asked for a photo of Gov. Healey; the newsroom does not use photos of public figures, so the story carries a
-- Massachusetts State House photo instead. Checked against every image URL in content/, seed/, src/ and public/: not used before.
-- Wikimedia could not be opened from the newsroom sandbox on this run; the URL is the Commons original-file URL built from the file
-- name (MD5 path). The editor must confirm it loads before approval.
-- The Klibanski quotes come from her Dec. 10, 2026 message to all Mass General Brigham employees, supplied by the editor. That source
-- is kept non-public in the source list because it is an internal message.

INSERT OR IGNORE INTO stories (id, slug, lane, type, section_slug, status, sensitive, headline, dek, body, byline, hero_image_url, hero_image_credit, hero_image_rights, source_system, source_ref, priority, is_lead_candidate, created_by, created_at, updated_at) VALUES ('bd-20261211-health-worker-violence-bill', 'massachusetts-legislature-passes-health-care-workplace-violence-bill-governor-healey-mass-general-brigham', 'newsroom', 'news_story', 'local', 'EDITORIAL_REVIEW', 0, 'Mass. lawmakers send health care workplace violence bill to Gov. Healey', 'Mass General Brigham, which pushed for the measure for years, calls it an important step forward. Someone in a Massachusetts health care facility is assaulted, abused or threatened every 38 minutes, the state hospital association says.', 'Legislation aimed at curbing violence against health care workers is headed to Gov. Maura Healey after the Massachusetts Legislature gave it final approval this week, a step hospital leaders, nurses and labor groups had sought for years.

The measure, formally titled An Act requiring health care employers to develop and implement programs to prevent workplace violence, strengthens prevention requirements, employee training and incident reporting, and increases accountability for people who intentionally assault health care workers.

## What the bill does

Under versions passed earlier by the House and Senate, health care employers would have to review and update their risk assessments and violence prevention programs every year, and report all workplace violence incidents annually to the Department of Public Health and to the district attorney in the county where the facility is located, according to the Legislature.

The House version also gave workers in high-acuity settings who are injured by workplace violence paid leave without having to use their accrued time.

## A problem measured in minutes

According to the Massachusetts Health & Hospital Association (MHA), someone in a Massachusetts health care facility, most often a clinician or employee, is assaulted, verbally abused or threatened every 38 minutes. The violence is concentrated in emergency rooms, inpatient units and psychiatric units. The Massachusetts Nurses Association says nearly seven in 10 nurses in the state have been assaulted at work.

## A long road through the State House

The House passed the bill 158-0 in November 2025. The Senate acted on its own version in July 2026, and lawmakers have now sent a final bill to the governor.

Rep. John J. Lawn Jr. (D-Watertown) was the lead House sponsor. The MHA, the Massachusetts Nurses Association and 1199SEIU backed the effort.

## Mass General Brigham: "deserves to be celebrated"

Mass General Brigham, the state''s largest health system, was among the measure''s most visible supporters. In a message to employees on Thursday, Dec. 10, President and CEO Dr. Anne Klibanski, who also chairs the MHA, said she had been personally committed to advancing the bill.

"Violence against health care workers is unacceptable, and we have a responsibility to do everything we can to prevent it," Klibanski wrote. She called the legislation an important step forward that "deserves to be celebrated," and said the health system will keep improving its prevention and response efforts.

She thanked Mass General Brigham staff, the MHA, labor organizations and policymakers for their work on the issue.

The bill becomes law once the governor signs it.', 'Boston Daily Staff', 'https://upload.wikimedia.org/wikipedia/commons/f/fa/2017_Massachusetts_State_House.jpg', 'The Massachusetts State House on Beacon Hill, Boston (file photo, Aug. 17, 2017). Photo: Beyond My Ken, via Wikimedia Commons (File:2017_Massachusetts_State_House.jpg), CC BY-SA 4.0.', 'licensed', 'newsroom', 'content/2026-12-11-health-worker-violence-bill.sql', 10, 1, 'newsroom-assistant', '2026-12-11T00:30:00.000Z', '2026-12-11T00:30:00.000Z');

INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261211-health-worker-violence-bill-src1', 'bd-20261211-health-worker-violence-bill', 'Message to all Mass General Brigham employees from President and CEO Anne Klibanski, MD (Dec. 10, 2026)', NULL, 'Mass General Brigham', 'email', 'PRIMARY_SOURCE', 1, 0, '2026-12-10T22:45:00.000Z', 'Internal all-employee message supplied by the editor on Dec. 10, 2026. Source of final passage, the bill going to the governor, what it strengthens, and the Klibanski quotes. Kept non-public because it is an internal message.', 'newsroom-assistant', '2026-12-11T00:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261211-health-worker-violence-bill-src2', 'bd-20261211-health-worker-violence-bill', 'Fact Sheet & Highlights: An Act Requiring Health Care Employers to Develop and Implement Programs to Prevent Workplace Violence (S.3171)', 'https://malegislature.gov/PressRoom/Detail?pressReleaseId=1439', 'Massachusetts Legislature', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T22:45:00.000Z', 'Source of the annual risk-assessment review and the annual incident reports to DPH and the county district attorney.', 'newsroom-assistant', '2026-12-11T00:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261211-health-worker-violence-bill-src3', 'bd-20261211-health-worker-violence-bill', 'House Passes Bill Addressing Workplace Violence in Health Care Facilities', 'https://malegislature.gov/PressRoom/Detail?pressReleaseId=291', 'Massachusetts Legislature', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T22:45:00.000Z', 'Source of the every-38-minutes MHA figure, where violence occurs, the paid-leave provision and Rep. Lawn as lead sponsor.', 'newsroom-assistant', '2026-12-11T00:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261211-health-worker-violence-bill-src4', 'bd-20261211-health-worker-violence-bill', 'Senate Passes Bill Bolstering Security Protocols, Support for Assaulted Health Care Employees', 'https://malegislature.gov/PressRoom/Detail?pressReleaseId=1448', 'Massachusetts Legislature', 'web', 'PRIMARY_SOURCE', 1, 1, '2026-12-10T22:45:00.000Z', 'Source of the July 16, 2026 Senate passage and the nearly 7-in-10 nurses figure.', 'newsroom-assistant', '2026-12-11T00:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261211-health-worker-violence-bill-src5', 'bd-20261211-health-worker-violence-bill', 'Healthcare Workplace Violence Prevention Legislation Unanimously Passes Massachusetts House of Representatives', 'https://www.mhalink.org/news/healthcare-workplace-violence-prevention-legislation-unanimously-passes-massachusetts-house-of-representatives/', 'Massachusetts Health & Hospital Association', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T22:45:00.000Z', 'Source of the 158-0 House vote.', 'newsroom-assistant', '2026-12-11T00:30:00.000Z');
INSERT OR IGNORE INTO story_sources (id, story_id, title, url, publisher, channel, rights_type, verified, public, retrieved_at, notes, added_by, created_at) VALUES ('bd-20261211-health-worker-violence-bill-src6', 'bd-20261211-health-worker-violence-bill', 'Mass. Senate approves protections for hospital workers attacked on the job', 'https://www.wbur.org/news/2026/07/16/mass-senate-approves-protections-for-hospital-workers-attacked-on-the-job', 'WBUR', 'web', 'ATTRIBUTED_REPORT', 1, 1, '2026-12-10T22:45:00.000Z', 'Source of 1199SEIU, the MNA and the MHA lobbying for the bill.', 'newsroom-assistant', '2026-12-11T00:30:00.000Z');

INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) VALUES ('bd-20261211-health-worker-violence-bill-ev1', 'bd-20261211-health-worker-violence-bill', NULL, 'EDITORIAL_REVIEW', 'newsroom-assistant', 'Drafted at editor request from the MGB CEO message and Legislature records, for the front page under Live Boston TV; awaiting editor approval', '2026-12-11T00:30:00.000Z');
