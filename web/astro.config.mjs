// Bau der Webseite mit Astro (konzepte/astro-umstieg.md). Die Daten schreibt `site/build.py --daten web/.daten`.
import { readdirSync, readFileSync, statSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { defineConfig } from 'astro/config';
import { festeTausender } from './src/lib/tausender.ts';

const FREMD = new Set(['docs', 'leanviz']);

/** Alle HTML-Dateien unter `ordner` umschreiben, außer der API-Dokumentation und der Deklarationskarte (eigene Werkzeuge, sehr viele Dateien). */
function seitenUmschreiben(ordner, wurzel = ordner) {
  for (const name of readdirSync(ordner)) {
    const datei = join(ordner, name);
    if (statSync(datei).isDirectory()) { if (!FREMD.has(datei.slice(wurzel.length).replace(/^\/+/, ''))) seitenUmschreiben(datei, wurzel); continue; }
    if (!name.endsWith('.html')) continue;
    const alt = readFileSync(datei, 'utf8'), neu = festeTausender(alt);
    if (neu !== alt) writeFileSync(datei, neu);
  }
}

export default defineConfig({
  site: 'https://lean-hat-recht.at',
  // Eigene Domain auf GitHub Pages, die Seite liegt in der Wurzel; Links aus Astro sind wurzelrelativ (Entscheidung 8.3).
  base: '/',
  output: 'static',
  // seite.html statt seite/index.html: Die Adressen bleiben wie beim Bau mit Python.
  build: { format: 'file' },
  trailingSlash: 'ignore',
  // Kein Verdichten: Astro 7 entfernt sonst den Leerraum zwischen Inline-Elementen (Link, Leerzeichen, Code).
  compressHTML: false,
  // Stil, Skripte und Bilder kopiert `site/build.py --daten` unverändert hierher (Schritt U1; ab U4 bündelt Vite).
  publicDir: '.daten/statisch',
  devToolbar: { enabled: false },
  // Nach dem Bau: festes Leerzeichen in Tausenderzahlen auf allen Seiten.
  integrations: [{ name: 'tausender', hooks: { 'astro:build:done': ({ dir }) => seitenUmschreiben(fileURLToPath(dir)) } }],
});
