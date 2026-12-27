-- Editor's requests (2026-12-26 and 27) for the Mass Pike column, applied to the live story.
-- The column went live before the draft-only fixes (2026-12-27-mass-pike-evening-photo, -no-duplicate-photo) ran, so they never applied.
-- Its body photos also used full https:// addresses, which the story renderer drops (only /img/... paths show), so no body photo appeared.
-- 1. Drop the body copy of the travel-time board photo; the top photo keeps it.
UPDATE stories SET body = REPLACE(body, '

![Travel-time board on the eastbound Mass Pike showing Newton Corner 27 minutes, Allston-Brighton 32 minutes and I-93 Boston 41 minutes](https://bostondaily.us/img/columns/mass-pike-travel-times.jpg "A MassDOT travel-time board on the eastbound Pike: 14 miles to I-93 in 41 minutes, an average of about 20 mph. License plates are blurred. Photo: Shaheen Arif / Boston Daily")', '') WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it';

-- 2. Show the other three photos, with site paths and no caption text.
UPDATE stories SET body = REPLACE(body, '![Morning traffic, including two school buses, under a Mass Pike toll gantry near Weston](https://bostondaily.us/img/columns/mass-pike-toll-gantry.jpg "Morning traffic under a toll gantry near Weston. Every car in this picture pays to sit in the line. License plates are blurred. Photo: Shaheen Arif / Boston Daily")', '![Morning traffic, including two school buses, under a Mass Pike toll gantry near Weston](/img/columns/mass-pike-toll-gantry.jpg)') WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it';
UPDATE stories SET body = REPLACE(body, '![Mass Pike toll sign: E-ZPass MA $0.25, E-ZPass other $0.30, Pay By Plate $0.60](https://bostondaily.us/img/columns/mass-pike-toll-sign.jpg "A sign for one gantry: 25 cents with a Massachusetts E-ZPass, 30 cents with another state''s E-ZPass, 60 cents by Pay By Plate. The charges add up along the way. Photo: Shaheen Arif / Boston Daily")', '![Mass Pike toll sign: E-ZPass MA $0.25, E-ZPass other $0.30, Pay By Plate $0.60](/img/columns/mass-pike-toll-sign.jpg)') WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it';
UPDATE stories SET body = REPLACE(body, '![A car''s map screen showing 20 mph in a 65 mph zone on the Mass Pike near Weston](https://bostondaily.us/img/columns/mass-pike-20mph-dashboard.jpg "20 mph in a 65 zone before the Route 30 and Weston exit, with the clock at 8:00. License plates are blurred. Photo: Shaheen Arif / Boston Daily")', '![A car''s map screen showing 20 mph in a 65 mph zone on the Mass Pike near Weston](/img/columns/mass-pike-20mph-dashboard.jpg)') WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it';

-- 3. Add his Dec. 26 evening screenshot (once).
UPDATE stories SET body = REPLACE(body, '

## The state''s side', '

It is not only the morning rush. On the evening after Christmas, heading east toward Logan Airport, my navigation app still showed a 7-minute traffic delay on I-90, with 1.4 miles to go before the airport exit.

![Navigation app on the eastbound Mass Pike showing a 7-minute traffic delay before the Logan Airport exit](/img/columns/mass-pike-evening-logan-delay.jpg)

## The state''s side') WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it' AND body NOT LIKE '%mass-pike-evening-logan-delay%';

-- 4. No caption under the top photo.
UPDATE stories SET hero_image_credit = NULL, updated_at = '2026-12-27T13:20:00.000Z' WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it';
