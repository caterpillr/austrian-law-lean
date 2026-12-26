// Zahlen, Anteile und Anker wie in Python (tools/gesetze_seite.py, tools/umfang_karte.py, Python-Markdown), damit beide Bauten
// denselben Text erzeugen (Daten aus Python, Text aus Astro). Python rundet bei genau x,5 auf die gerade Zahl, JavaScript nach oben.

/** Rundet wie Pythons `round(x)`: bei genau ,5 zur geraden Zahl. */
export function rundeGerade(x: number): number {
  const r = Math.round(x);
  return Math.abs(x - Math.trunc(x)) === 0.5 && r % 2 !== 0 ? r - 1 : r;
}

/** Eine Nachkommastelle wie Pythons `f"{x:.1f}"` (auch bei genau x,x5). */
function eineStelle(x: number): string {
  return Number.isInteger(x * 20) && !Number.isInteger(x * 10) ? (rundeGerade(x * 10) / 10).toFixed(1) : x.toFixed(1);
}

/** 12345 → „12 345“ (`zahl` in tools/gesetze_seite.py). */
export function zahl(n: number): string {
  return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, '\u00a0');
}

/** Anteil x von y in Prozent: ganze Zahl ab 10 %, sonst eine Stelle mit Komma (`prozent` in tools/gesetze_seite.py). „100 %“ steht nur bei
 *  x = y; fehlt etwas, zeigt die Zahl höchstens „99,9 %“ (abgerundet, nie aufgerundet). */
export function prozent(x: number, y: number): string {
  if (y <= 0 || x <= 0) return '0 %';
  const p = (100 * x) / y;
  if (x < y && rundeGerade(p) >= 100) return `${Math.min(Math.floor(p * 10) / 10, 99.9).toFixed(1).replace('.', ',')} %`;
  if (p >= 10 || Math.abs(p - rundeGerade(p)) < 0.05) return `${rundeGerade(p)} %`;
  return `${eineStelle(p).replace('.', ',')} %`;
}

/** Anteil 0..1 → Grün, sichtbar schon bei kleinen Anteilen (`farbe` in tools/umfang_karte.py). */
export function farbe(anteil: number): string {
  const t = Math.min(1, Math.sqrt(anteil));
  const hex = (v: number) => rundeGerade(v).toString(16).padStart(2, '0');
  return `#${hex(165 - 125 * t)}${hex(214 - 94 * t)}${hex(167 - 110 * t)}`;
}

/** Breite und Farbe des Anteilsbalkens (`balken` in tools/gesetze_seite.py). */
export function balkenStil(x: number, y: number): string {
  const breite = y ? (100 * x) / y : 0;
  return `width:${eineStelle(breite)}%;background:${y && x ? farbe(x / y) : '#ccc'}`;
}

/** Anker einer Überschrift wie Python-Markdown (`toc`-Erweiterung, `slugify`). */
export function anker(text: string): string {
  return text.normalize('NFKD').replace(/[^\x00-\x7f]/g, '').replace(/[^\w\s-]/g, '').trim().toLowerCase().replace(/[-\s]+/g, '-');
}

export { eineStelle };
