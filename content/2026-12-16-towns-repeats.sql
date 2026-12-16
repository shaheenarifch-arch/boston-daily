-- Update to two live town stories (Dec. 16, 2026), requested by the editor: remove news already covered in stories published Dec. 13.
-- Console-style Update: version + 1, public note, version snapshot, event. Slugs, photos and publish times do not change.
-- Guarded: runs only while a story is PUBLISHED with no later revision, so it never overwrites a change made in /admin.

UPDATE stories SET headline = 'Hopkinton''s E-Waste Drop-Off at E.L. Harvey Ends Saturday, Jan. 2, 2027', dek = 'Also in town: the Board of Health is keeping its order on indoor heat at Golden Pond open.', body = 'Hopkinton residents will no longer be able to drop off old electronics at the E.L. Harvey recycling center on Wood Street as of Saturday, Jan. 2, 2027, the Hopkinton Independent reported on Tuesday, Dec. 15.

## Why it is ending

The fee charged for each item was not covering the cost of recycling, the report said. Finding staff to collect the fees was also hard. The Select Board could have raised the fees but had not supported increases.

## What to do with old electronics

- **Large items:** Residents can call E.L. Harvey and pay for a pickup at home, according to Public Works Director Kerry Reed.
- **Spring event:** The Sustainable Green Committee holds a recycling and reuse day each April.
- **Fundraisers:** Local groups, including Scout troops and St. John the Evangelist Church, have run e-waste collections.
- **Stores:** Some retailers take back an old device when you buy a new one.

## Golden Pond order stays open

The Board of Health voted unanimously on Monday, Dec. 14, to keep an order of corrections open at the Golden Pond senior living community, the Hopkinton Independent reported.

The order was issued on Oct. 14 and concerns indoor heat. Temperatures in the building went above 78 degrees on Oct. 1 and 2. Golden Pond answered in early December with a heat action plan, temperature logs and a request for a variance.

The order will remain until the Health Department does an inspection to verify the fixes. The board also wants to see temperature logs from the spring, when the weather turns warm again.', version = version + 1, status = 'UPDATED', last_updated_at = '2026-12-16T15:45:00.000Z', updated_at = '2026-12-16T15:45:00.000Z' WHERE id = 'bd-20261216-hopkinton-ewaste-golden-pond' AND status = 'PUBLISHED';
INSERT OR IGNORE INTO story_versions (id, story_id, version, change_type, headline, dek, body, note, editor, created_at) SELECT 'bd-20261216-hopkinton-ewaste-golden-pond-v-fix1', id, version, 'update', headline, dek, body, 'Removed two sections, on the school survey and the East Hopkinton grocery concept, that repeated stories published on Dec. 13.', 'newsroom-assistant', '2026-12-16T15:45:00.000Z' FROM stories WHERE id = 'bd-20261216-hopkinton-ewaste-golden-pond' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED';
INSERT OR IGNORE INTO story_notices (id, story_id, kind, note, editor, created_at) SELECT 'bd-20261216-hopkinton-ewaste-golden-pond-n-fix1', id, 'update', 'Removed two sections, on the school survey and the East Hopkinton grocery concept, that repeated stories published on Dec. 13.', 'newsroom-assistant', '2026-12-16T15:45:00.000Z' FROM stories WHERE id = 'bd-20261216-hopkinton-ewaste-golden-pond' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED';
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) SELECT 'bd-20261216-hopkinton-ewaste-golden-pond-ev-fix1', id, 'PUBLISHED', status, 'newsroom-assistant', 'Update: Removed two sections, on the school survey and the East Hopkinton grocery concept, that repeated stories published on Dec. 13.', '2026-12-16T15:45:00.000Z' FROM stories WHERE id = 'bd-20261216-hopkinton-ewaste-golden-pond' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED';
UPDATE story_sources SET public = 0 WHERE id IN ('bd-20261216-hopkinton-ewaste-golden-pond-src3', 'bd-20261216-hopkinton-ewaste-golden-pond-src4') AND EXISTS (SELECT 1 FROM stories WHERE id = 'bd-20261216-hopkinton-ewaste-golden-pond' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED');

UPDATE stories SET headline = 'Holliston Sewer Commission Approves Bylaws and a $40,248 Plant Contract', dek = 'An engineer says the main line for the downtown sewer could cost less than $1 million. Bids could be sought in March.', body = 'Holliston''s Sewer Commission approved bylaws for the town''s sewer district and a $40,248 contract for work at the wastewater plant on Thursday, Dec. 10, the Holliston Ledger reported. Both votes were unanimous.

The contract covers piping to connect new treatment units to the plant.

## Downtown sewer line

An engineer told the commission that the main line for the downtown sewer could be laid for less than $1 million. Plans are due by Friday, Jan. 15, 2027, and bidding could follow in March.

The downtown district covers about 70 properties. The state turned down a $4.8 million grant request for the collection system in October, the Ledger has reported.

## Planning Board

Also on Dec. 10, the Planning Board gave the Hidden Cove subdivision two more years. The developer must ask for a plan change within six months. A hearing on an animal hospital on Summer Street was continued to Thursday, Jan. 14, 2027, at 7:01 p.m.

## Town Meeting dates

The Select Board opened the list of articles for the next annual Town Meeting on Monday, Dec. 14. That meeting is set for Monday, May 10, 2027, and the fall session for Monday, Oct. 18, 2027.

## Property tax reminder

Third- and fourth-quarter tax bills are due to be mailed in late December, and abatement requests are due by 5 p.m. on Monday, Feb. 1, 2027. See our [earlier story on the new tax rate](https://bostondaily.us/story/holliston-s-fy2027-tax-rate-set-at-14-42-per-1-000-abatement-filings-due-feb-1).', version = version + 1, status = 'UPDATED', last_updated_at = '2026-12-16T15:45:00.000Z', updated_at = '2026-12-16T15:45:00.000Z' WHERE id = 'bd-20261216-holliston-tax-rate-sewer' AND status = 'PUBLISHED';
INSERT OR IGNORE INTO story_versions (id, story_id, version, change_type, headline, dek, body, note, editor, created_at) SELECT 'bd-20261216-holliston-tax-rate-sewer-v-fix1', id, version, 'update', headline, dek, body, 'Refocused on the sewer and planning votes. The tax rate details were already covered in a story published on Dec. 13, which is now linked.', 'newsroom-assistant', '2026-12-16T15:45:00.000Z' FROM stories WHERE id = 'bd-20261216-holliston-tax-rate-sewer' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED';
INSERT OR IGNORE INTO story_notices (id, story_id, kind, note, editor, created_at) SELECT 'bd-20261216-holliston-tax-rate-sewer-n-fix1', id, 'update', 'Refocused on the sewer and planning votes. The tax rate details were already covered in a story published on Dec. 13, which is now linked.', 'newsroom-assistant', '2026-12-16T15:45:00.000Z' FROM stories WHERE id = 'bd-20261216-holliston-tax-rate-sewer' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED';
INSERT OR IGNORE INTO story_events (id, story_id, from_status, to_status, actor, note, created_at) SELECT 'bd-20261216-holliston-tax-rate-sewer-ev-fix1', id, 'PUBLISHED', status, 'newsroom-assistant', 'Update: Refocused on the sewer and planning votes. The tax rate details were already covered in a story published on Dec. 13, which is now linked.', '2026-12-16T15:45:00.000Z' FROM stories WHERE id = 'bd-20261216-holliston-tax-rate-sewer' AND last_updated_at = '2026-12-16T15:45:00.000Z' AND status = 'UPDATED';
