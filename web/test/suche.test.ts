// Regeln der Suche (src/lib/suchkern.ts), mit den echten Stichwörtern aus site/suche.json.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';
import { fragenSuchen, seitenSuchen, stelleLesen, stellenSuchen, type Gesetz } from '../src/lib/suchkern.ts';
import { ankerVergeber, stelleAnker } from '../src/lib/stelle.ts';

const { stichworte } = JSON.parse(readFileSync(new URL('../../site/suche.json', import.meta.url), 'utf-8')) as { stichworte: Record<string, string> };
const seiten = [...Object.entries(stichworte).map(([pfad, s]) => ({ titel: pfad.replace(/\.html.*/, ''), pfad, bereich: '', stichworte: s })),
  { titel: 'Anspruch bei Mängeln', pfad: 'spannungen/mangeln.html', bereich: 'Gesetz und Gerichte' }];
const erste = (q: string) => seitenSuchen(seiten, q)[0]?.pfad;

test('Stichwörter führen zur richtigen Seite', () => {
  for (const [q, ziel] of [['Angeln', 'fischen.html'], ['Jagdschein', 'jagen.html'], ['Radfahren', 'auto-und-verkehr.html'], ['Familienbeihilfe', 'betraege.html'],
    ['Section Control', 'gesetze/gruppen/section-control.html'], ['Rottweiler', 'hunde.html'], ['Urne', 'bestattung.html'],
    ['wie lange muss ich Rechnungen aufheben', 'aufbewahrung.html'], ['Schwammerl', 'schutzgebiete.html'], ['Umzug', 'meldepflichten.html'],
    ['Hunden', 'hunde.html'], ['Kosten Dackel Graz', 'hunde.html'], ['wer betreibt die Seite', 'impressum.html'], ['Impressum', 'impressum.html']] as const) assert.equal(erste(q), ziel, q);
});

test('ein Kürzel führt zuerst zum Gesetz', () => {
  const s = [{ titel: 'Prüfung 2: Mietvertrag (MRG)', pfad: 'pruefungen/a.html', bereich: '' }, { titel: 'MRG', pfad: 'inhalt/mrg.html', bereich: '' },
    { titel: 'MRG: I. Hauptstück', pfad: 'gesetze/mrg/i.html', bereich: '' }, { titel: 'MRG: Mietrechtsgesetz', pfad: 'gesetze/mrg.html', bereich: '' }];
  assert.equal(seitenSuchen(s, 'mrg')[0]?.pfad, 'gesetze/mrg.html');
  assert.equal(seitenSuchen(s, 'mrg').at(-1)?.pfad, 'gesetze/mrg/i.html');
});

test('leere und unbekannte Eingaben', () => {
  assert.deepEqual(seitenSuchen(seiten, '  '), []);
  assert.deepEqual(seitenSuchen(seiten, 'xyzzy'), []);
});

test('Paragraphen lesen', () => {
  assert.deepEqual(stelleLesen('§ 1319a ABGB'), { nr: '1319a', gesetz: ['abgb'] });
  assert.deepEqual(stelleLesen('1319 a abgb'), { nr: '1319a', gesetz: ['abgb'] });
  assert.deepEqual(stelleLesen('§1319a Abs 2 ABGB'), { nr: '1319a', gesetz: ['abgb'] });
  assert.deepEqual(stelleLesen('Art 8 EMRK'), { nr: '8', gesetz: ['emrk'] });
  assert.equal(stelleLesen('Miete'), null);
});

const gesetze: Gesetz[] = [
  ['XG', 'Anderes Gesetz', [['gesetze/xg.html', '§ 0|§ 5|Anl. 5']]],
  ['ABGB', 'Allgemeines bürgerliches Gesetzbuch', [['gesetze/abgb/a.html', '§ 5|§ 6'], ['gesetze/abgb/b.html', '§ 1319|§ 1319a']]],
  ['FinStrG', 'Finanzstrafgesetz', [['gesetze/finstrg/a.html', 'Art. 1 § 5']]],
  ['StVO 1960', 'Straßenverkehrsordnung 1960', [['gesetze/stvo-1960/a.html', '§ 5']]],
];
test('Paragraphen finden', () => {
  const s = (q: string) => stellenSuchen(gesetze, q).map((x) => `${x.kurz} ${x.nr}`);
  assert.deepEqual(s('1319a'), ['ABGB § 1319a']);
  assert.deepEqual(s('§ 5 stvo'), ['StVO 1960 § 5']);
  assert.deepEqual(s('§ 5 finstrg'), ['FinStrG Art. 1 § 5']);
  assert.deepEqual(s('§ 5 Straßenverkehrsordnung'), ['StVO 1960 § 5']);
  assert.deepEqual(s('§ 5'), ['ABGB § 5', 'StVO 1960 § 5', 'XG § 5', 'FinStrG Art. 1 § 5']);
  assert.equal(stelleAnker('§ 1319a'), 'p-1319a');
  const vergeben = ankerVergeber();
  assert.deepEqual([vergeben('§ 5'), vergeben('§ 5')], ['p-5', undefined]);
  assert.equal(stelleAnker('Art. 1 § 5'), 'art-1-p-5');
});

test('Fragen finden', () => {
  const f = fragenSuchen([['Zu schnell gefahren', 'fragen/a.html', [['Darf man mit dem Fahrrad durch die Fußgängerzone fahren?', 'frage_x'], ['Was kostet das?', '']]]], 'Fahrrad Fußgängerzone');
  assert.deepEqual(f, [{ titel: 'Darf man mit dem Fahrrad durch die Fußgängerzone fahren?', pfad: 'fragen/a.html#frage_x', bereich: 'Zu schnell gefahren' }]);
});
