// Regeln der Suche über alle Tabellen einer Seite, ohne DOM (web/src/scripts/tabellensuche.ts, Test: web/test/tabellensuche.test.ts).
import { flach } from '../scripts/text.ts';

export const normal = (s: string): string => flach(s).replace(/\s+/g, ' ').trim();

/** Die Suchwörter der Eingabe; „§ 49“ (auch „§49“) und „Art 5“ bleiben je ein Wort. */
export const woerter = (eingabe: string): string[] =>
  normal(eingabe).replace(/§\s*/g, '§ ').match(/(?:§|art\.?) \d+[a-z]?|[^ ,]+/g) ?? [];

/** Alle Wörter kommen vor. Ein Paragraf trifft nur die ganze Nummer: „§ 4“ nicht „§ 49“. */
export function passt(text: string, gesucht: string[]): boolean {
  const t = normal(text);
  return gesucht.every((w) => (/^(?:§|art\.?) \d/.test(w)
    ? new RegExp(`${w.replace('.', '\\.')}(?![0-9a-z])`).test(t) : t.includes(w)));
}

/** Monate je Einheit; ein Tag zählt als 1/30,4. */
const MONATE: Record<string, number> = { tag: 12 / 365, woche: 7 * 12 / 365, monat: 1, jahr: 12 };

/** Länge einer Zelle „Dauer“ in Monaten: „2 Wochen“, „3 Jahre, höchstens 30 Jahre“ (die erste Zahl), „2 Jahre + 3 Monate“ (Summe).
 *  `null`, wenn keine feste Dauer dasteht. */
export function dauerMonate(zelle: string): number | null {
  const teile = normal(zelle).split(', hochstens ')[0]!.split(' + ');
  let summe = 0;
  for (const teil of teile) {
    const m = /^(\d+) (tag|woche|monat|jahr)(?:e|en|n)?$/.exec(teil);
    if (!m) return null;
    summe += +m[1]! * MONATE[m[2]!]!;
  }
  return summe;
}

/** Die Auswahl nach Dauer: Wert im Auswahlfeld → Beschriftung und Prüfung. Vier Wochen sind „bis 1 Monat“, 26 Wochen „bis 6 Monate“. */
export const DAUERN: Record<string, [name: string, passt: (monate: number) => boolean]> = {
  '2w': ['bis 2 Wochen', (m) => m <= 14 * MONATE.tag! + 1e-9],
  '1m': ['bis 1 Monat', (m) => m <= 1],
  '6m': ['bis 6 Monate', (m) => m <= 6],
  lang: ['länger als 6 Monate', (m) => m > 6],
};
