-- Editor's request (2026-12-26): add his Dec. 26 evening navigation screenshot on I-90 eastbound to the Mass Pike column.
-- New image is his own screenshot, phone status bar cropped off, used nowhere else. Applies only while the column is still a draft in review.
UPDATE stories SET body = REPLACE(body, '

## The state''s side', '

It is not only the morning rush. On the evening after Christmas, heading east toward Logan Airport, my navigation app still showed a 7-minute traffic delay on I-90, with 1.4 miles to go before the airport exit.

![Navigation app on the eastbound Mass Pike showing a 7-minute traffic delay before the Logan Airport exit](https://bostondaily.us/img/columns/mass-pike-evening-logan-delay.jpg "On the Pike the evening after Christmas: a 7-minute delay on I-90 eastbound, 1.4 miles before the Logan Airport exit. Screenshot: Shaheen Arif / Boston Daily")

## The state''s side'), updated_at = '2026-12-27T00:40:00.000Z' WHERE slug = 'mass-pike-tests-our-nerves-every-morning-and-we-pay-tolls-for-it' AND status = 'EDITORIAL_REVIEW' AND body NOT LIKE '%mass-pike-evening-logan-delay%';
