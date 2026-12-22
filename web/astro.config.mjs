// Bau der Webseite mit Astro (konzepte/astro-umstieg.md). Die Daten schreibt `site/build.py --daten web/.daten`.
import { defineConfig } from 'astro/config';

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
});
