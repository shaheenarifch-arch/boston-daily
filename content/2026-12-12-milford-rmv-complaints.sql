-- Editor's request (2026-12-12): tell readers who had the same experience where to file, so the complaints add up.
-- Adds two official complaint channels to the "Has this happened to you?" section of the Milford RMV column.
-- MassDOT Title VI contact (email, phone) from mass.gov Title VI notices, checked 2026-12-12; RMV contact form from mass.gov.
UPDATE stories SET body = REPLACE(body, 'If enough families speak up, the RMV will have to listen.', 'If enough families speak up, the RMV will have to listen.

A comment here is a start, but an official complaint is what gets counted. If it happened to you, consider filing in two places:

- **The RMV itself.** Use the [RMV Customer Contact Us form](https://www.mass.gov/forms/rmv-customer-contact-us) and ask for your complaint to go to the RMV Ombudsman, the office that acts as a neutral go-between for the public.
- **MassDOT''s Office of Diversity and Civil Rights**, if you were refused language help or believe you were treated differently because of your race, color or national origin. Email MassDOT.CivilRights@state.ma.us or call 857-368-8580. Complaints should be filed within 180 days. The [Title VI rights page](https://www.mass.gov/service-details/title-vi-rights-and-protections) explains the process and has the complaint form.') WHERE slug = 'milford-rmv-two-road-tests-two-rejections-no-one-to-help' AND body NOT LIKE '%MassDOT.CivilRights@state.ma.us%';

-- Editor's request (2026-12-12): add a newcomer senior's review (paraphrased, no name) to the "We aren't the only ones" section.
UPDATE stories SET body = REPLACE(body, 'staff still asked for documents that did not match the law (a year ago).', 'staff still asked for documents that did not match the law (a year ago). A senior who had just moved from Rhode Island booked a 1:20 p.m. appointment, was still there at 4:30, left without getting the transaction done and had to come back another day (two months ago).') WHERE slug = 'milford-rmv-two-road-tests-two-rejections-no-one-to-help' AND body NOT LIKE '%just moved from Rhode Island%';
