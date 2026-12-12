-- Editor's request (2026-12-12): tell readers who had the same experience where to file, so the complaints add up.
-- Adds two official complaint channels to the "Has this happened to you?" section of the Milford RMV column.
-- MassDOT Title VI contact (email, phone) from mass.gov Title VI notices, checked 2026-12-12; RMV contact form from mass.gov.
UPDATE stories SET body = REPLACE(body, 'If enough families speak up, the RMV will have to listen.', 'If enough families speak up, the RMV will have to listen.

A comment here is a start, but an official complaint is what gets counted. If it happened to you, consider filing in two places:

- **The RMV itself.** Use the [RMV Customer Contact Us form](https://www.mass.gov/forms/rmv-customer-contact-us) and ask for your complaint to go to the RMV Ombudsman, the office that acts as a neutral go-between for the public.
- **MassDOT''s Office of Diversity and Civil Rights**, if you were refused language help or believe you were treated differently because of your race, color or national origin. Email MassDOT.CivilRights@state.ma.us or call 857-368-8580. Complaints should be filed within 180 days. The [Title VI rights page](https://www.mass.gov/service-details/title-vi-rights-and-protections) explains the process and has the complaint form.') WHERE slug = 'milford-rmv-two-road-tests-two-rejections-no-one-to-help' AND body NOT LIKE '%MassDOT.CivilRights@state.ma.us%';

-- Editor's request (2026-12-12): put every Milford RMV complaint on one page. Paraphrased from all 43 written 1- and 2-star Google reviews
-- (collected 2026-12-12, sorted lowest first); no reviewer names, no staff descriptions, at most one short quote. Inserted before the call for comments.
UPDATE stories SET body = REPLACE(body, '## Has this happened to you?', '## Every complaint, in one place

As of Dec. 12, 2026, the Milford RMV Service Center had 72 one- and two-star ratings on Google, 43 of them with a written review. Here is what those reviewers reported, grouped by problem and summarised in our own words. We leave out reviewers'' names and any description of individual staff. The originals are on the center''s [Google Maps listing](https://www.google.com/maps/search/?api=1&query=Massachusetts+Registry+of+Motor+Vehicles+138+South+Main+Street+Milford+MA).

### Road tests (6 reviews)

- Failed twice by the same examiner, who cut maneuvers short and marked errors the driver says did not happen; she says other young women had the same experience (3 months ago).
- An examiner yelled at a teen driver before leaving the parking lot and kept belittling her until she failed; the reviewer says nothing has changed in six years (a month ago).
- Failed twice at Milford, then passed easily at another center; the reviewer suspects applicants without a driving school are treated harder (5 months ago).
- Failed because the sponsor touched a seatbelt that was already on; the reviewer felt applicants of color are failed more readily, and passed at Braintree (a year ago).
- A parent''s daughter had to retake a permit test over a camera fault, then saw her scheduled road test pushed back weeks (6 days ago).
- An examiner was "very rude, bordering on abusive" (7 years ago).

### Paperwork runarounds and shifting rules (8 reviews)

- An out-of-state buyer gathered every document asked for over two days, then was told it could not be done (3 weeks ago).
- A customer with documents proving a system hold was an error was not allowed to explain or see another staff member (7 months ago).
- Turned away for a REAL ID despite bringing a bank statement as proof of address (3 weeks ago).
- Refused service at the window while the customer next to them got the same transaction done minutes later (a year ago).
- Four trips to register one car, each time told about a different missing form (a year ago).
- Out-of-state license and registration transfers ran into problems no one explained (4 years ago).
- Bring three forms of whatever you think you need, because staff will want more (8 years ago).
- Staff do not give you the information you need, then send you back through the line (10 years ago).

### Appointments that don''t save time (15 reviews)

- Appointment slots open once a week, so a simple title and registration took a week to book (3 months ago).
- After an hour in line with paperwork done, everyone was told at 11 a.m. to reschedule because staff were breaking for lunch (9 months ago).
- The first appointment to apply for a learner''s permit was more than a month away (a year ago).
- Told to come back the next day with only five people in the building; another branch helped the same day (a year ago).
- Customers in line for plates were turned away mid-afternoon (a year ago), and others at 5:45 p.m. (a year ago).
- A senior who had just moved from Rhode Island waited from a 1:20 p.m. appointment to 4:30 and had to come back (2 months ago).
- Told to check in 15 minutes early, then made to wait until the exact appointment time for a ticket and another 30 to 60 minutes after that (4 months ago).
- Two days in a row, one employee at check-in created a bottleneck (a year ago).
- An appointment to change an address still meant a long wait (a year ago).
- Appointments make no difference because the center is always backed up (4 years ago).
- Three visits, two hours each time (7 years ago); 2.5 hours for new plates (4 years ago); a whole day for a new car registration (9 years ago); 1.5 hours for a walk-in (4 years ago).

### How customers were treated (9 reviews)

- Staff described as rude, unprofessional, unhelpful or inflexible in several reviews (4 to 7 months ago, and a year ago).
- Every bad joke about the RMV applies here, with very long minimum waits (3 years ago).
- Customers were made to wait outside in freezing cold while the lobby stood empty (5 years ago).
- Counter staff chatted among themselves while the line waited (5 years ago).
- Outside the low ratings: a three-star review titled "A hint of discrimination!" says a counter clerk asked a non-white customer, a US citizen applying for a license, for a visa and then a green card before accepting his US passport (9 years ago).

### The building (3 reviews)

- Parking at the new location is worse than at the old one (a year ago); the lot is always full (9 years ago).
- No working photocopier, so customers were sent elsewhere to make copies (6 years ago).

### Read them yourself

Eleven of the reviews above, as they appear on Google Maps:

- [Failed twice by the same examiner](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT21ZemNqSklPR1V6TUdwdFEzQmtOblptYjNWamFGRRAB!2m1!1s0x0:0x2369572cc3035dbe) (3 months ago)
- [An examiner yelled at a teen driver](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT2prMlRIWkdiblZHU2pkUGJucFNORlpMYUZJMlRuYxAB!2m1!1s0x0:0x2369572cc3035dbe) (a month ago)
- [Failed twice in Milford, passed elsewhere](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT2xCa04xUnJaMlEwUkhoSmVta3hSVU5zU1dOQ2NtYxAB!2m1!1s0x0:0x2369572cc3035dbe) (5 months ago)
- [Applicants of color failed more readily](https://maps.app.goo.gl/23zA8N6uG9RmPFnJA) (a year ago)
- [An examiner bordering on abusive](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sChdDSUhNMG9nS0VJQ0FnSURVMElXYjJRRRAB!2m1!1s0x0:0x2369572cc3035dbe) (7 years ago)
- [A daughter''s permit and road test delays](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT2tseVkwbEtYemRaTmpGR2JWOXNjREY1WVhsb1dHYxAB!2m1!1s0x0:0x2369572cc3035dbe) (6 days ago)
- [Refused while the next customer was served](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT2s5bVkwNHRhMnhRYjNjeE1HRnFNbmxPZFRjMlNsRRAB!2m1!1s0x0:0x2369572cc3035dbe) (a year ago)
- [Not allowed to explain a hold error](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT25wS01ISnJOVTQyVFRRd2NIVk5abFJRUzBaRGVXYxAB!2m1!1s0x0:0x2369572cc3035dbe) (7 months ago)
- [The whole line sent home for lunch](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sCi9DQUlRQUNvZENodHljRjlvT2kxdlEzbHpSMk5ZTmsxT1NrcG1aR2xDWlVzd0xXYxAB!2m1!1s0x0:0x2369572cc3035dbe) (9 months ago)
- [Four trips to register one car](https://www.google.com/maps/reviews/@42.1266457,-71.5164156,969m/data=!3m1!1e3!4m6!14m5!1m4!2m3!1sChdDSUhNMG9nS0VJQ0FnTUNnMmZibmtBRRAB!2m1!1s0x0:0x2369572cc3035dbe) (a year ago)
- ["A hint of discrimination!" (three stars)](https://maps.app.goo.gl/pC1ig2nquZge6MDc7) (9 years ago)

### Fair notes

Not every low rating blames the staff. Several of these same reviewers thanked a security guard or one helpful employee, and one wrote that the employees were nice but the whole system is underfunded and overworked.

## Has this happened to you?') WHERE slug = 'milford-rmv-two-road-tests-two-rejections-no-one-to-help' AND body NOT LIKE '%## Every complaint, in one place%';
