// Regeln der Suche, ohne DOM (web/src/scripts/suche.ts, Test: web/test/suche.test.ts).
// Eine Seite hat Titel, Bereich und Stichwörter (site/suche.json). Wörter zählen vorne im Wort mehr als mittendrin: „angeln“ soll
// „Jagen und Fischen“ finden (Stichwort) und nicht zuerst „mangeln“.
import { flach } from '../scripts/text.ts';

export interface Seite { titel: string; pfad: string; bereich: string; stichworte?: string }
export interface Treffer { titel: string; pfad: string; bereich: string }
export type FragenSeite = [titel: string, pfad: string, fragen: [frage: string, anker: string][]];
export type Gesetz = [kurz: string, titel: string, seiten: [pfad: string, stellen: string][]];

const FUELL = new Set(('aber als am an auf aus bei bin bis das dass dem den der des die dies diese dieser doch du durch ein eine einem einen einer '
  + 'er es fur hat habe haben ich ihr ihre ihren im in ist kann man mein meine meinem meinen meiner mich mir mit muss nach nicht noch oder sein sich sie '
  + 'lang lange sind so soll um und uns unser von vor war was wenn wer wie wird wo zu zum zur darf durfen gibt').split(' '));
const zerlegt = (s: string) => flach(s).split(/[^a-z0-9§]+/).filter(Boolean);
// Die Texte der Verzeichnisse bleiben gleich: einmal zerlegen, dann merken (sonst über 100 ms je Tastendruck)
const speicher = new Map<string, string[]>();
const gemerkt = (s: string): string[] => {
  let w = speicher.get(s);
  if (!w) speicher.set(s, w = zerlegt(s));
  return w;
};

/** Die Wörter einer Eingabe, ohne Füllwörter (außer es gibt nur solche). */
export const worte = (eingabe: string): string[] => {
  const alle = zerlegt(eingabe), kern = alle.filter((w) => !FUELL.has(w));
  return kern.length ? kern : alle;
};
/** Stamm für den Vergleich vorne im Wort: „Kündigungen“ findet „Kündigung“, „Hunden“ findet „Hund“. */
const stamm = (w: string): string => {
  const s = w.replace(/(?:en|er|es|em|e|n|s)$/, '');
  return s.length >= 4 ? s : w;
};

/** Wie gut passt ein Wort? 0 genau, 1 vorne im Wort, 2 mit gleichem Stamm, 5 mittendrin, sonst nicht. */
const guete = (w: string, text: string[]): number => {
  if (text.includes(w)) return 0;
  if (text.some((t) => t.startsWith(w))) return 1;
  const s = stamm(w);
  if (s !== w && text.some((t) => t.startsWith(s))) return 2;
  return w.length >= 4 && text.some((t) => t.includes(w)) ? 5 : Infinity;
};
const summe = (gesucht: string[], wert: (w: string) => number) => gesucht.reduce((n, w) => n + wert(w), 0);

/** Seiten, auf die alle Wörter passen, die besten zuerst; Treffer mitten im Wort nur, wenn es wenige bessere gibt. Passen auf weniger
 *  als drei Seiten alle Wörter, kommen dahinter solche, auf die die meisten passen. */
export function seitenSuchen(seiten: Seite[], eingabe: string): Treffer[] {
  const gesucht = worte(eingabe);
  if (!gesucht.length) return [];
  const bewertet = seiten.map((s, nr) => {
    const titel = gemerkt(s.titel), stich = gemerkt(s.stichworte ?? ''), bereich = gemerkt(s.bereich);
    const werte = gesucht.map((w) => Math.min(guete(w, titel), guete(w, stich) + .5, guete(w, bereich) + 2.5)).filter((x) => x < Infinity);
    // Das Gesetz selbst (Kürzel im Titel) zuerst, dann Hauptseiten, dann Unterseiten, zuletzt die Abschnitte eines Gesetzes
    const gesetz = /^gesetze\/[^/]+\.html$/.test(s.pfad);
    const ort = gesetz ? (gesucht.some((w) => titel.includes(w)) ? -1 : .75) : /^gesetze\/(?!gruppen)[^/]+\//.test(s.pfad) ? 1.5 : s.pfad.includes('/') ? .75 : 0;
    return { s, nr, n: werte.length, wert: werte.reduce((x, y) => x + y, 0) + ort };
  }).filter((x) => x.n).sort((a, b) => b.n - a.n || a.wert - b.wert || a.nr - b.nr);
  const alle = bewertet.filter((x) => x.n === gesucht.length), gut = alle.filter((x) => x.wert < 5);
  const erste = gut.length >= 5 ? gut : alle;
  const rest = erste.length < 3 ? bewertet.filter((x) => x.n < gesucht.length && x.n * 2 >= gesucht.length && x.wert < 3).slice(0, 5) : [];
  return [...erste, ...rest].map(({ s }) => ({ titel: s.titel, pfad: s.pfad, bereich: s.bereich }));
}

/** Einzelne Fragen, auf die alle Wörter passen (auch über den Titel ihrer Seite). */
export function fragenSuchen(seiten: FragenSeite[], eingabe: string): Treffer[] {
  const gesucht = worte(eingabe);
  if (!gesucht.length) return [];
  const aus: { wert: number; t: Treffer }[] = [];
  for (const [titel, pfad, fragen] of seiten) {
    const kopf = gemerkt(titel);
    for (const [frage, anker] of fragen) {
      const text = gemerkt(frage), wert = summe(gesucht, (w) => Math.min(guete(w, text), guete(w, kopf) + 1.5));
      if (wert < Infinity) aus.push({ wert, t: { titel: frage, pfad: pfad + (anker && `#${anker}`), bereich: titel } });
    }
  }
  aus.sort((a, b) => a.wert - b.wert);
  const gut = aus.filter((x) => x.wert < 5);
  return (gut.length ? gut : aus).map((x) => x.t);
}

/** Gesetze, die ohne Kürzel in der Eingabe zuerst kommen. */
const BEKANNT = ['ABGB', 'StGB', 'B-VG', 'MRG', 'StVO 1960', 'KSchG', 'AngG', 'EStG 1988', 'ASVG', 'UGB', 'AVG', 'ZPO', 'StPO', 'WEG 2002', 'GmbHG'];

/** „§ 1319a ABGB“, „1319a“, „Art 8 EMRK“: die Nummer und die übrigen Wörter; null, wenn die Eingabe keine Nummer hat. */
export function stelleLesen(eingabe: string): { nr: string; gesetz: string[] } | null {
  const text = flach(eingabe).replace(/§+/g, ' § ').replace(/\b(abs|absatz|z|ziffer|lit|satz)\.?\s*\w+/g, ' ');
  const teile = text.split(/\s+/).filter(Boolean);
  const i = teile.findIndex((t) => /^\d+[a-z]{0,2}$/.test(t));
  if (i < 0) return null;
  let nr = teile[i]!, ende = i + 1;
  if (/^\d+$/.test(nr) && /^[a-z]$/.test(teile[ende] ?? '')) nr += teile[ende++]!;  // „§ 1319 a“
  const gesetz = [...teile.slice(0, i), ...teile.slice(ende)].filter((t) => !/^(§|art|art\.|artikel|paragra(ph|f)(en)?|par|par\.)$/.test(t) && !FUELL.has(t));
  return { nr, gesetz };
}

export interface Stelle { nr: string; pfad: string; kurz: string; titel: string }
export function stellenSuchen(gesetze: Gesetz[], eingabe: string): Stelle[] {
  const gelesen = stelleLesen(eingabe);
  if (!gelesen) return [];
  const { nr, gesetz } = gelesen, name = gesetz.join('').replace(/^emrk/, 'mrk'), aus: { wert: number; s: Stelle }[] = [];
  for (const [kurz, titel, seiten] of gesetze) {
    const k = flach(kurz).replace(/[^a-z0-9]/g, ''), n = name.replace(/[^a-z0-9]/g, ''), rang = BEKANNT.indexOf(kurz);
    let wert = rang < 0 ? 99 : rang;
    if (gesetz.length) {
      const t = gemerkt(titel);
      if (k === n || k.replace(/\d{4}$/, '') === n) wert = 0;
      else if (n && k.startsWith(n)) wert = 1;
      else if (gesetz.every((w) => w.length >= 4 && t.some((x) => x.includes(w)))) wert = 2;
      else continue;
    }
    for (const [pfad, stellen] of seiten) for (const s of stellen.split('|')) {
      if (/^(§|Art)/.test(s) && flach(s).match(/(\d+[a-z]*)$/)?.[1] === nr) aus.push({ wert, s: { nr: s, pfad, kurz, titel } });
    }
  }
  return aus.sort((a, b) => a.wert - b.wert).map((x) => x.s);
}
