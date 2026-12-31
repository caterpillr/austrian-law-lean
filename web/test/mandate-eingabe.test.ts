// Eingaben des Mandatsrechners: nie still umdeuten oder kappen.
import assert from 'node:assert/strict';
import { test } from 'node:test';
import { liesZahl } from '../src/scripts/rechner/mandate-regeln.ts';

const MAX = 100_000_000;

test('Punkt und Leerzeichen sind Tausendertrennung', () => {
  for (const [t, w] of [['420000', 420000], ['420.000', 420000], ['1.290.000', 1290000], ['420 000', 420000],
    ['420\u00a0000', 420000], [' 12 ', 12], ['', 0], ['0', 0], ['100.000.000', MAX]] as const) {
    assert.deepEqual(liesZahl(t, MAX), { wert: w }, t);
  }
});

test('Ungültiges und Übergroßes wird gemeldet', () => {
  for (const t of ['-3', '12,5', '4.2', '4.2000', '0.420', '1.000 000', '1e3', 'abc', '100.000.001', '999999999']) {
    assert.ok('fehler' in liesZahl(t, MAX), t);
  }
  assert.deepEqual(liesZahl('183', 183), { wert: 183 });
  assert.ok('fehler' in liesZahl('184', 183));
});
