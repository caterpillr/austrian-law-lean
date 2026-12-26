import test from 'node:test';
import assert from 'node:assert/strict';
import { festeTausender } from '../src/lib/tausender.ts';
import { zahl } from '../src/lib/zahlen.ts';

test('Tausendergruppen brechen nicht um', () => {
  assert.equal(festeTausender('<td>mindestens 2 291</td>'), '<td>mindestens 2\u00a0291</td>');
  assert.equal(festeTausender('1 234 567,50 Euro'), '1\u00a0234\u00a0567,50 Euro');
  assert.equal(zahl(12345), '12\u00a0345');
});
test('Anderes bleibt gleich', () => {
  for (const s of ['<code>f 2 291</code>', '<pre><code>1 000</code>\n1 000</pre>', '<a title="2 291">x</a>', '1. 1. 2026 100 Euro', '§ 5 12 Tage', '<!-- 1 000 -->']) {
    assert.equal(festeTausender(s), s);
  }
});
