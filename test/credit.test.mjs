import { test } from 'node:test';
import assert from 'node:assert/strict';
import { publicCredit } from '../src/reader/credit.js';

test('editor notes are removed from public photo captions', () => {
  assert.equal(publicCredit('The Miami Heat at the Boston Celtics, April 2006 (file photo). Photo: Wikimedia Commons (File:Heat_at_Celtics_Apr_2006.jpg). Editor: confirm author and licence on the file page.'),
    'The Miami Heat at the Boston Celtics, April 2006 (file photo). Photo: Wikimedia Commons (File:Heat_at_Celtics_Apr_2006.jpg).');
  assert.equal(publicCredit('Fenway Park in Boston (file). Photo via Wikimedia Commons (editor to confirm author and license on the file page)'),
    'Fenway Park in Boston (file). Photo via Wikimedia Commons');
  assert.equal(publicCredit('Army vs. Navy, Dec. 14, 2013 (file photo). U.S. Army photo (public domain) via Wikimedia Commons; editor to confirm the rights statement on the file page'),
    'Army vs. Navy, Dec. 14, 2013 (file photo). U.S. Army photo (public domain) via Wikimedia Commons.');
  assert.equal(publicCredit('The Sherborn Library (file photo). Photo: via Wikimedia Commons (File:Sherborn_Library,_Sherborn_MA.jpg). Author and licence not yet confirmed.'),
    'The Sherborn Library (file photo). Photo: via Wikimedia Commons (File:Sherborn_Library,_Sherborn_MA.jpg).');
});

test('real credits are left alone', () => {
  for (const c of [
    'The Malecón seafront in Havana, Cuba, 2017 (file photo). Photo: Ezarate, via Wikimedia Commons (CC BY-SA 4.0).',
    'The Boston Daily masthead above the Editorial standards page. Screenshot of bostondaily.us, Nov. 21, 2026.',
    'Photo: Shaheen Arif | Editor, Boston Daily',
  ]) assert.equal(publicCredit(c), c);
  assert.equal(publicCredit(null), '');
});
