import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { DAUERN, dauerMonate, passt, woerter } from '../src/lib/tabellensuche.ts';

test('Wörter: alle müssen vorkommen, Umlaute und Groß-/Kleinschreibung egal', () => {
  const zeile = 'Kündigung des Mieters | 2 Wochen | § 49 VStG';
  assert.equal(passt(zeile, woerter('kundigung MIETER')), true);
  assert.equal(passt(zeile, woerter('Kündigung Pacht')), false);
  assert.equal(passt(zeile, woerter('')), true);
  assert.equal(passt(zeile, woerter('2 wochen')), true);
});
test('Ein Paragraf trifft nur die ganze Nummer', () => {
  assert.deepEqual(woerter('§49 VStG'), ['§ 49', 'vstg']);
  assert.equal(passt('§ 49 VStG', woerter('§ 4')), false);
  assert.equal(passt('§ 49a VStG', woerter('§ 49')), false);
  assert.equal(passt('§\u00a049 VStG', woerter('§49')), true);
});
test('Dauer in Monaten und die Auswahl', () => {
  const in_ = (zelle: string) => Object.keys(DAUERN).filter((k) => DAUERN[k]![1](dauerMonate(zelle)!));
  assert.deepEqual(in_('14 Tage'), ['2w', '1m', '6m']);
  assert.deepEqual(in_('4 Wochen'), ['1m', '6m']);
  assert.deepEqual(in_('1 Monat'), ['1m', '6m']);
  assert.deepEqual(in_('26 Wochen'), ['6m']);
  assert.deepEqual(in_('1 Jahr, höchstens 3 Jahre'), ['lang']);
  assert.deepEqual(in_('2 Jahre + 3 Monate'), ['lang']);
  assert.equal(dauerMonate('bis Ende Juni'), null);
});
test('Jede Zelle „Dauer“ der Fristen-Seite ist lesbar, und die Seite hat das Suchfeld', () => {
  const seite = readFileSync(new URL('../../site/fristen.md', import.meta.url), 'utf8');
  assert.match(seite, /<div class="tabellensuche" [^>]*data-dauer="Dauer"><\/div>/);
  let tabelle = false, n = 0;
  for (const zeile of seite.split('\n')) {
    if (!zeile.startsWith('|')) tabelle = false;
    else if (zeile.startsWith('| Anlass | Dauer |')) tabelle = true;
    else if (tabelle && !zeile.startsWith('|---')) {
      const zelle = zeile.split('|')[2]!.trim();
      assert.notEqual(dauerMonate(zelle), null, zelle);
      n++;
    }
  }
  assert.ok(n > 200);
});
