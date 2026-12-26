// Tausendergruppen dürfen am Zeilenende nicht zerfallen („2“ / „291“): festes Leerzeichen (U+00A0) statt des gewöhnlichen.
// Gilt für den Text aller fertigen Seiten (astro.config.mjs), gleich ob er aus Markdown, Python oder Astro kommt.

const ZAHL = /(?<![\d\u00a0])\d{1,3}(?: \d{3})+(?!\d)/g;
/** Bleibt unverändert: Code, Skripte, Stile, Bilder und die Tags selbst (samt Attributen). */
const AUSGENOMMEN = /(<(pre|code|script|style|svg|textarea)\b[\s\S]*?<\/\2>|<!--[\s\S]*?-->|<[^>]*>)/;

export function festeTausender(html: string): string {
  // Wegen der zwei Klammern liefert split je Fund drei Teile: Text, Ausgenommenes, Tagname
  return html.split(AUSGENOMMEN).map((t, i) => (i % 3 === 0 ? t.replace(ZAHL, (z) => z.replaceAll(' ', '\u00a0')) : i % 3 === 1 ? t : '')).join('');
}
