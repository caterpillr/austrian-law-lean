# Webseite mit Astro: Konzept für den Umstieg

> **Stand der Entscheidungen (15. Dezember 2026):** Entschieden (Harald): Die Webseite wird auf **Astro** umgestellt, statisch gebaut,
> mit einer **pnpm**-Umgebung für JavaScript und TypeScript. **Python liefert die Daten**, Astro baut daraus HTML und bündelt Skripte und
> Daten mit Lazy Loading. Zuerst dieses Konzept, dann die Umstellung in Schritten. Die sieben Fragen aus Abschnitt 8 sind am selben Tag nach den
> Vorschlägen entschieden.
> **Stand der Umsetzung (15. 12. 2026):** U0 (dieses Konzept) und U1 sind umgesetzt; U1 hat den Kern von U2 gleich mit erledigt:
> Alle Seiten entstehen auch mit Astro, und die Gleichstand-Prüfung ist sauber (Bericht in Abschnitt 10). U3 ist fertig:
> Gesetze, Steuern, Grundrechte, Richtlinien, Übersichtskarten, die Modultabellen unter `inhalt/` und die Tabellen und Blöcke der
> Platzhalter kommen aus Daten (Abschnitte 11 bis 16). U4 ist umgesetzt: Die Skripte sind Module mit Lazy Loading, die Rechner sind gegen Lean getestet, die Umfangskarte lädt ihre
> Daten nach (Abschnitte 17 bis 19). U5 (Umschalten von `docs.yml`) ist umgesetzt (Abschnitt 20): Veröffentlicht wird der Bau mit Astro.
> **U6 ist erledigt (Abschnitt 21):** Der alte Bau mit HTML aus Python ist entfernt (Entscheidung Harald: „astro only“, kein Zurück;
> Fehler der Astro-Seite werden einzeln behoben). Links, Anker und Seitengröße werden am Bau mit Astro (`web/dist`) geprüft.
> **Eigene Domain:** Die Seite liegt unter <https://lean-hat-recht.at/> in der Wurzel (`base: '/'`). Wo unten der Pfad
> `/austrian-law-lean/` oder die Adresse `dev.harald.schil.ly` steht, ist der Stand vor dem Umzug beschrieben.

## 0. Kurzfassung

* **Was bleibt:** statische Seiten auf GitHub Pages, dieselben URLs (`gesetze/abgb.html` und so weiter), nichts von fremden Servern,
  jede Seite ohne JavaScript lesbar, deutsch, die Farben und Regeln aus AGENTS.md 3c. Lean, doc-gen4 und LeanViz bleiben unberührt.
* **Was sich ändert:** `site/build.py` schreibt kein HTML mehr, sondern **JSON-Dateien** (eine je Seitenart). Ein Astro-Projekt unter
  `web/` liest sie, prüft sie gegen ein Schema und baut die Seiten. Kopf, Menü, Fuß, Tabellen, Karten und Rechner werden
  **Astro-Komponenten**; das JavaScript (heute 33 KB `seite.js` auf jeder Seite) wird in TypeScript-Module zerlegt, die nur auf den
  Seiten geladen werden, die sie brauchen.
* **Lazy Loading konkret:** die Umfangskarte (heute 1,75 MB Daten in `karte.html`) lädt ihre Daten als eigene JSON-Datei erst, wenn sie
  sichtbar wird; der Tabellenfilter nur auf Seiten mit sortierbarer Tabelle; die Rechner der Startseite erst beim Hinsehen; das
  Suchverzeichnis wie heute erst beim ersten Tippen.
* **Was Python behält:** alles, was am Lean-Code und an den Quellen hängt (API-Index, Auflösung der Namen in Code-Schrift mit Fehlerliste,
  Pygments für Lean, RIS-Links, Zählungen aus `stand.json`, Ausgaben der Prüfungen). Textseiten kommen im ersten Durchgang als fertiges
  HTML-Fragment im JSON; Tabellen, Listen und Karten als strukturierte Daten.
* **Weg:** sieben Schritte (U0 bis U6, Abschnitt 6). Ab U2 baut CI beide Fassungen und vergleicht sie (**Gleichstand-Prüfung**: gleiche
  URLs, gleicher sichtbarer Text). Umgeschaltet wird erst, wenn der Vergleich sauber ist; danach fällt der alte HTML-Teil von `build.py` weg.

## 1. Ausgangslage (gemessen am 15. 12. 2026, Bau von `c7382da0`)

| Was | Heute |
|---|---|
| Seiten (ohne `docs/`, `leanviz/`) | 1676 HTML-Dateien, zusammen 16,8 MB |
| Größte Gruppen | `inhalt/` 358, `spannungen/` 341, `fragen/` 262, `befunde/` 259, `faelle/` 193, `gesetze/` 133 Seiten |
| Bauwerkzeug | `site/build.py` (1909 Zeilen), dazu `tools/gesetze_seite.py`, `tools/richtlinien_seite.py`, `tools/grundrechte_karte.py`, `tools/umfang_karte.py`; Python-Markdown 3.7, Pygments 2.21 |
| HTML-Gerüst | Zeichenketten in `seite()` (`site/build.py`), Platzhalter `<!-- … -->` in den Markdown-Quellen |
| JavaScript | `site/seite.js` (447 Zeilen, 33 KB: Menü, Hell/Dunkel, Suche, Stapeltabellen, Bildansicht, sortierbare Tabellen, drei Rechner der Startseite), `site/modus.js`; auf **jeder** Seite geladen |
| CSS | `site/style.css` (34 KB), eine Datei für alles |
| Große Einzelstücke | `karte.html` 1,75 MB (Daten der Treemap eingebettet), `suche.json` 226 KB (schon nachgeladen), `gesetze/alle.html` 222 KB |
| Prüfungen am Bau | API-Auflösung (`verify/check_links.sh` = `build.py --check-only`), Größenwächter (`verify/check_seitengroesse.sh`), `verify/test_gesetze.py`, `verify/test_richtlinien.py`, `tools/grundrechte_karte.py --pruefen`, Schnappschüsse der Prüfungsausgaben |
| Veröffentlichung | `.github/workflows/docs.yml`: Lean bauen, doc-gen4, LeanViz (.NET), `build.py`, Größenwächter, GitHub Pages |

Was daran stört: Jede neue Seitenart ist Zeichenkettenbau in Python (Beispiel: die sortierbaren Tabellen, #1078 und #1079, brauchten
Änderungen in vier Generatoren); jede Seite lädt alles JavaScript; Daten und Darstellung sind vermischt, sodass die Umfangskarte ihre
Daten ins HTML schreiben muss; es gibt keine Typprüfung für das Skript im Browser.

## 2. Ziel und Grenzen

**Ziele:**

1. Python liefert Daten, Astro baut die Seiten: eine klare, geprüfte Schnittstelle (JSON mit Schema) statt HTML-Zeichenketten.
2. Wiederverwendbare Komponenten (Seitengerüst, Menü, sortierbare Tabelle, Übersichtskarten, Status-Abzeichen, Lean-Codeblock).
3. Skript und Daten nur dort laden, wo sie gebraucht werden (Abschnitt 3e), TypeScript mit Typprüfung im Gate.
4. Der Bau bleibt in CI und lokal mit einem Befehl aufrufbar.

**Grenzen (gelten unverändert, AGENTS.md 3c):**

* **Statisch.** Kein Server, keine Funktionen am Rand, kein SSR. Ausgabe: ein Verzeichnis für GitHub Pages.
* **Nichts von fremden Servern** beim Besuch der Seite: keine CDNs, Schriften, Skripte, Cookies, keine Analyse. Pakete von npm werden
  beim **Bau** geholt und ins Bündel geschrieben; im Browser kommt alles von der eigenen Seite. Neu dazu kommt eine Prüfung der Ausgabe
  (Abschnitt 5). Astro sammelt beim Bau Telemetrie; sie wird abgeschaltet (`ASTRO_TELEMETRY_DISABLED=1` in CI und in den Skripten von
  `package.json`). Der Datenschutzabschnitt in `site/impressum.md` bleibt gültig und wird nicht geändert, solange das gilt.
* **Ohne JavaScript benutzbar.** Jede Seite steht vollständig im HTML (Tabellen in der Reihenfolge aus dem Bau, Rechner zeigen ein
  vorgerechnetes Beispiel). Skripte verbessern, sie tragen keinen Inhalt. Ausnahme wie heute: die Treemap der Umfangskarte (daneben bleibt
  das Bild `umfang.svg`).
* **URLs bleiben.** Jede heutige Adresse liefert dieselbe Seite (Abschnitt 3f).
* **Keine UI-Bibliothek** (React, Vue, Svelte) im ersten Durchgang: Astro-Komponenten und schlichtes TypeScript reichen für Menü,
  Tabellen, Suche und Rechner. Eine kleine Bibliothek (etwa Preact) kommt nur dazu, wenn eine Insel wirklich Zustand im Browser braucht,
  und dann als eigene Entscheidung.

## 3. Zielarchitektur

```
Lean-Quellen ──lake──▶ API-Index, Prüfungsausgaben ─┐
site/*.md, site/*.json, stand.json, quellen/ ───────┤
                                                    ▼
                        Python: site/daten.py (heute build.py)
                        prüft (API-Namen, Zählungen, Zitate) und schreibt
                                                    ▼
                        web/.daten/*.json   (erzeugt, nicht eingecheckt)
                                                    ▼
                        Astro: web/  (Schema prüfen, Seiten bauen, Vite bündelt TS/CSS)
                                                    ▼
                        web/dist/  + docs/ (doc-gen4, wie bisher lokalisiert) + leanviz/
                                                    ▼
                        Gate auf dist/ (Links, Größe, fremde Server, Gleichstand)  ──▶  GitHub Pages
```

### 3a. Wer macht was

| Aufgabe | Heute | Danach |
|---|---|---|
| Namen in Code-Schrift gegen die API auflösen, Fehlerliste | `build.py` | **Python** (unverändert, bricht vor Astro ab) |
| Lean-Code hervorheben, Namen im Code verlinken | Pygments in `build.py` | **Python**, als HTML-Fragment im JSON |
| Markdown der Textseiten (`site/*.md`, Dateiköpfe der Fälle, Fragen, Befunde …) | Python-Markdown | **Python** im ersten Durchgang (HTML-Fragment); Umzug nach Astro nur, wenn es sich lohnt (Entscheidung 8.4) |
| Zählungen, Status je Paragraph, Abdeckung, Themenzuordnung | Python | **Python**, als Zahlen und Felder im JSON |
| Seitengerüst, Menü, Inhaltsverzeichnis, Fuß | `seite()`, `menue()` | **Astro** (`Seite.astro`, `Menue.astro`); `MENUE` kommt als `menue.json` aus Python (Entscheidung 8.5) |
| Tabellen (Gesetze, Paragraphen, Steuern, Grundrechte, Richtlinien, Module) | HTML-Zeichenketten in vier Dateien | **Astro**: eine Komponente `Tabelle.astro` mit Spaltenbeschreibung (Sortierart, Filter, Einheit) |
| Übersichtskarten (Themen, Fälle, Fragen, Spannungen, Fehler) | `uebersicht_karten_html` | **Astro** (`Karten.astro`) aus Daten |
| Umfangskarte (Treemap) | `tools/umfang_karte.py` schreibt HTML, JS und Daten in eine Seite | Rechnen (Squarify, Abdeckung) in **Python** → `umfang.json`; Zeichnen und Zoomen als **TS-Insel**, Daten nachgeladen |
| Suchverzeichnis | `SUCHE` in `build.py` → `suche.json` | **Astro**-Endpunkt `suche.json.ts` aus denselben Seitendaten |
| Prüfungsseiten (Ausprobieren) | `build.py` liest Lean-Datei und Ausgabe | **Python** liefert Eingabe, Befehl und Ausgabe als Felder |
| doc-gen4 lokalisieren (`docs_lokal`) | `build.py` | **Python**, unverändert, als eigener Schritt nach dem Astro-Bau |

Faustregel: Was etwas über das Recht, die Quellen oder den Lean-Code **weiß oder prüft**, bleibt in Python und ist mit den bestehenden
Tests abgedeckt. Was nur **darstellt**, kommt nach Astro.

### 3b. Die Schnittstelle: JSON mit Schema

* Python schreibt nach `web/.daten/` (in `.gitignore`): `seiten.json` (Textseiten: Pfad, Titel, Menüpunkt, Inhaltsverzeichnis,
  HTML-Fragment), `gesetze/<kurz>.json` (Gliederung mit Status je Paragraph), `gesetze.json` (Liste aller Gesetze mit Anteil und Zahl im
  Modell), `steuern.json`, `grundrechte.json`, `richtlinien.json`, `umfang.json`, `menue.json`, `kennzahlen.json`, `stand.json`.
  Die genaue Aufteilung ergibt sich in U1/U3; Regel: eine Datei je Seitenart, große Sammlungen (Gesetze) eine Datei je Einheit.
* Astro liest sie über Content Collections (`file()`- und `glob()`-Lader in `web/src/content.config.ts`) mit einem **Zod-Schema** je
  Datei. Weicht Python vom Schema ab (Feld fehlt, falscher Typ, unbekannter Status), bricht der Bau ab. Das Schema ist damit die
  Dokumentation der Schnittstelle. Ob ein Schemafehler in Astro 7 den Bau wirklich mit Ausgang ≠ 0 beendet, prüft U1 ausdrücklich
  (die Doku sagt nur „hilfreiche Fehlermeldung“).
* HTML-Fragmente aus Python werden mit `set:html` eingesetzt. Sie stammen nur aus dem Repository (Markdown, Lean), nie aus Eingaben
  von außen; Python maskiert wie heute.
* Versionsfeld `"format": 1` in jeder Datei, damit eine Änderung der Schnittstelle auf beiden Seiten sichtbar wird.

### 3c. Verzeichnisse

```
web/                         Astro-Projekt (eigenes package.json, getrennt von Lean)
  package.json  pnpm-lock.yaml  astro.config.mjs  tsconfig.json  .npmrc
  src/content.config.ts      Schemas der JSON-Dateien aus Python
  src/layouts/Seite.astro    Kopf, Menü, Suche, Hell/Dunkel, Fuß (heute seite() in build.py)
  src/components/            Tabelle, Karten, Status, LeanCode, Inhaltsverzeichnis, Umfangskarte …
  src/pages/                 Routen; [...pfad].astro für Textseiten, gesetze/[kurz].astro usw. mit getStaticPaths
  src/scripts/               aus seite.js: menue.ts, modus.ts, suche.ts, tabelle.ts, bild.ts, rechner/*.ts, karte.ts
  src/styles/style.css       heute site/style.css (später je Komponente geteilt, wo es sich lohnt)
  public/                    favicon.svg, logo.svg, schriften/, umfang.svg, dot/
  .daten/                    erzeugt von Python, nicht eingecheckt
site/                        bleibt die Quelle der Texte und Daten (*.md, *.json, fehler/, pruefungen/ …)
site/daten.py                heute site/build.py, schreibt JSON statt HTML
```

Warum ein Unterordner und nicht die Wurzel: Das Repository ist zuerst ein Lean-Projekt. `web/` hält `node_modules`, Lockfile und
Konfiguration zusammen, und die Lean-Arbeit (Gate ohne Webseite) braucht kein Node.

### 3d. Komponenten und Skripte

* **`Seite.astro`** ersetzt `seite()`: Titel, Kopf, `<nav id="menue" popover>`, Suche, Modus-Schalter, Inhaltsverzeichnis, Fuß. `modus.js`
  bleibt ein kleines Skript im `<head>` **vor** dem ersten Zeichnen (als `is:inline`), damit nichts hell aufblitzt; der Schlüssel `theme`
  bleibt derselbe wie in doc-gen4.
* **`Tabelle.astro`** bekommt Zeilen und eine Spaltenbeschreibung (`{titel, art: "text"|"zahl", filter: "text"|"wahl"|"zahl"|null,
  einheit?, wert?, wahl?}`) und erzeugt dasselbe Markup wie heute (`table.sortierbar`, `data-filter`, `data-wert`, `aria-sort`,
  Gruppenzeilen mit `data-tiefe`). Das Skript `tabelle.ts` hängt an der Komponente, Vite bündelt es also nur auf Seiten mit einer solchen
  Tabelle. Die Regel „Sortierbare Tabellen“ in AGENTS.md 3c wird auf die Komponente umgeschrieben.
* **Rechner der Startseite** (Wohnhaus, Einkommensteuer, Nationalrat): je eine Komponente, das Skript wird erst geladen, wenn der Rechner
  sichtbar wird (Abschnitt 3e). Die Regeln bleiben aus den Lean-Dateien abgeschrieben wie heute; ein Test vergleicht die TS-Rechnung mit
  den Lean-Werten aus einer kleinen Tabelle (wie `verify/golden/`), damit beide nicht auseinanderlaufen.
* **Keine Hydrierung ohne Grund:** Astro-Komponenten erzeugen reines HTML. Skripte sind schlichte Module (`<script>` in der Komponente,
  von Vite gebündelt und je Seite nur einmal eingebunden).

### 3e. Lazy Loading: was wann geladen wird

| Teil | Heute | Danach |
|---|---|---|
| Menü, Hell/Dunkel, Stapeltabellen | in `seite.js`, jede Seite | kleines Grundmodul je Seite (Ziel: unter 5 KB) |
| Sortieren und Filtern | in `seite.js`, jede Seite | `tabelle.ts`, nur auf Seiten mit `Tabelle.astro` |
| Suche | Verzeichnis beim ersten Tippen, Code immer | Code und Verzeichnis beim ersten Fokus auf das Suchfeld (`import()`) |
| Bildansicht | in `seite.js`, jede Seite | nur auf Seiten mit Bildern im Text |
| Rechner der Startseite | in `seite.js`, jede Seite | je Rechner ein Modul, geladen bei Sichtbarkeit (`IntersectionObserver` + `import()`) |
| Umfangskarte | 1,75 MB Daten im HTML | HTML klein, `umfang.json` und `karte.ts` bei Sichtbarkeit; ohne JS das Bild `umfang.svg` |
| Lange Tabellen (`gesetze/alle.html`) | vollständig im HTML | bleibt vollständig im HTML (Suchmaschinen, ohne JS lesbar); nur das Skript wird nachgeladen |

Vite teilt den Code selbst in Stücke (`import()` erzeugt eigene Dateien mit Hash im Namen); die Stücke kommen von der eigenen Seite.
Zahlen zum Vergleich misst U2 (Bytes JS je Seite vorher und nachher).

### 3f. URLs und Links

* `build.format: 'file'` erzeugt `seite.html` statt `seite/index.html`; damit bleiben alle Adressen gleich (für verschachtelte Pfade wie
  `gesetze/abgb/zwoelftes-hauptstueck-….html` prüft U1 das ausdrücklich).
* Heute sind alle Links **relativ** (`basis = "../"`), die Seite läuft unter jedem Pfad. Astro baut wurzelrelative Links mit `base`
  (`/austrian-law-lean/`). Das passt zu GitHub Pages; lokal heißt es `pnpm preview` statt Dateien direkt zu öffnen. Ob relative
  Links mit vertretbarem Aufwand gehen (eigener Helfer `href()`), klärt U1 (Entscheidung 8.3).
* Die Weiterleitung `dot.html` → `diagramme/ablaeufe.html` bleibt (Astro `redirects` oder eine kleine Seite).
* `docs/` und `leanviz/` werden nach dem Astro-Bau in `dist/` kopiert (nicht über `public/`, das wäre bei Tausenden Dateien langsam);
  `docs_lokal` läuft danach wie heute.
* **Leerraum:** Astro 7 verdichtet HTML standardmäßig (`compressHTML: 'jsx'`), dabei verschwindet der Leerraum zwischen Inline-Elementen
  (`<a>…</a> <code>…</code>` würde zusammengeschrieben). Für deutsche Fließtexte mit vielen Links und Code ist das falsch; U1 setzt die
  Einstellung so, dass Leerraum erhalten bleibt, und die Gleichstand-Prüfung fängt Abweichungen.

## 4. Werkzeuge und Abhängigkeiten

* **Node.js 24** (aktuelle LTS; Astro 7 braucht mindestens 22.23.4), festgehalten in `web/.nvmrc` und `engines`. **pnpm** über Corepack,
  Version im Feld `packageManager` von `web/package.json`.
* **Astro 7** (heute 7.5.1), **TypeScript**, `@astrojs/check` für die Typprüfung. Sonst nichts im ersten Durchgang. Versionen exakt
  festgelegt (`save-exact`), `pnpm-lock.yaml` eingecheckt, in CI `pnpm install --frozen-lockfile`.
* **Lieferkette klein halten:** pnpm führt Installationsskripte von Paketen nur für ausdrücklich erlaubte Pakete aus
  (`onlyBuiltDependencies`, etwa `esbuild`); neue Paketversionen erst nach einer Wartezeit (`minimumReleaseAge`, Entscheidung 8.6).
  Jede neue Abhängigkeit braucht eine Zeile Begründung im PR.
* **Bilder:** Die Seite optimiert keine Bilder. Astro nimmt dafür standardmäßig `sharp`; U1 prüft, ob der Durchreich-Dienst ohne `sharp`
  genügt, damit keine native Bibliothek installiert werden muss.
* **Python** bleibt wie heute (Markdown 3.7, Pygments 2.21, Aufruf über `uv run --no-project --with …` wo nicht installiert).
* **Ein Befehl für alles:** `web/package.json` bekommt `pnpm bau` (Python-Export, Astro-Bau, docs/leanviz kopieren) und `pnpm vorschau`;
  die Shellskripte unter `verify/` rufen ihn auf, damit AGENTS.md 3 nur einen Weg kennt.

## 5. Gate und CI

| Prüfung | Heute | Danach |
|---|---|---|
| API-Auflösung (`verify/check_links.sh`) | `build.py --check-only` | `site/daten.py --pruefen` (dieselbe Logik, braucht kein Node; bleibt im Lean-Workflow schnell) |
| Schnittstelle | – | Zod-Schemas beim Astro-Bau, `astro check` für Typen |
| Links in der Ausgabe | nur API-Namen | **neu:** jeder interne Link und Anker in `dist/` zeigt auf etwas, das es gibt (kleines Skript über `dist/`) |
| Nichts von fremden Servern | `docs_lokal` für doc-gen4 | **neu:** Prüfung über `dist/`: kein `src`/`href` von Skript, Stil, Schrift, Bild auf eine fremde Adresse; Verweise (`<a>`) sind erlaubt |
| Seitengröße (`verify/check_seitengroesse.sh`) | misst `_site/` | misst `dist/`, Regeln aus AGENTS.md 3b unverändert; zusätzlich ein Hinweis, wenn eine Seite mehr als einen festen Betrag JS lädt (Hinweis, kein Fehler) |
| `verify/test_gesetze.py`, `test_richtlinien.py`, `grundrechte_karte.py --pruefen` | prüfen Python und HTML | prüfen das JSON (Zahlen gegen `stand.json`); was am HTML hing, übernimmt die Gleichstand-Prüfung bzw. ein Test über `dist/` |
| Schnappschüsse der Prüfungsausgaben | unabhängig von der Seite | unverändert |
| Gleichstand (nur während der Umstellung) | – | **neu:** beide Bauten vergleichen: gleiche URL-Menge, gleicher sichtbarer Text je Seite (normalisiert), Liste der Unterschiede; fällt nach U5 weg |

**CI:** `docs.yml` und `lean.yml` bekommen `actions/setup-node` (Node aus `web/.nvmrc`), Corepack und einen Cache für den pnpm-Speicher.
Der Lean-Workflow braucht Node nur für die Schritte, die die Seite bauen (Größenwächter, Links in der Ausgabe); die API-Auflösung läuft
ohne. Bauzeit: Astro für rund 1700 Seiten liegt erfahrungsgemäß im Bereich von Sekunden bis wenigen Minuten, klein gegen doc-gen4 und
LeanViz; U2 misst es.

## 6. Reihenfolge der Umstellung

Jeder Schritt ist ein eigener PR mit grünem Gate. Bis U5 veröffentlicht weiter der alte Bau.

* **U0 – dieses Konzept** (PR nur mit dieser Datei und einem Eintrag in DEVELOPMENT.md).
* **U1 – Gerüst und Spike.** `web/` mit Astro, pnpm, TypeScript, `Seite.astro`, Schema für `seiten.json`; `build.py` schreibt zusätzlich
  `web/.daten/seiten.json` (Textseiten als Fragment). Ziel: drei Seiten (Startseite, `impressum.html`, eine Fallseite) sehen gleich aus.
  Dabei klären: `build.format: 'file'` mit verschachtelten Pfaden, relative Links (8.3), Leerraum (`compressHTML`), Schemafehler bricht
  den Bau ab, `sharp` vermeidbar, Telemetrie aus. Ergebnis als kurzer Bericht unten in dieser Datei.
* **U2 – alle Textseiten über Astro** (Seiten aus `SEITEN`, Fälle, Fragen, Praxisfälle, Befunde, Spannungen, Fehler, Prüfungen, Diagramme,
  Leserseiten): rund 1500 der 1676 Seiten, alle noch mit Python-Fragment. Gleichstand-Prüfung in CI (nicht blockierend: sie listet
  Unterschiede, bis sie sauber ist). Messung: Bauzeit, Bytes JS je Seite.
* **U3 – Tabellen und Listen als Daten.** `Tabelle.astro`, `Karten.astro`; Gesetze (`gesetze/*.json`, `alle.html`, Paragraphentabellen),
  Steuern, Grundrechte, Richtlinien, Modultabellen unter `inhalt/`. Python liefert Zeilen statt HTML; die HTML-Teile von
  `tools/gesetze_seite.py`, `tools/richtlinien_seite.py`, `tools/grundrechte_karte.py` und die Steuertabellen in `build.py` entfallen.
  Reihenfolge: zuerst Gesetze (größter Gewinn, klarste Daten), dann Steuern, Grundrechte, Richtlinien, Module.
* **U4 – Skripte und Lazy Loading.** `seite.js` in Module zerlegen (Abschnitt 3e), Umfangskarte mit nachgeladenen Daten, Suche als
  Endpunkt und nachgeladen, Rechner als Inseln samt Test gegen Lean-Werte.
* **U5 – Umschalten.** Gleichstand sauber (oder jede Abweichung begründet), `docs.yml` veröffentlicht `web/dist/`, Gate-Skripte zeigen auf
  `dist/`, AGENTS.md 3, 3b, 3c, CONTRIBUTING.md und DEVELOPMENT.md auf den neuen Weg umgeschrieben. Der HTML-Teil von `build.py` fällt weg,
  die Datei heißt danach `site/daten.py`.
* **U6 – Nacharbeiten nach Bedarf** (eigene Entscheidungen, nicht Teil der Umstellung): Markdown der Textseiten nach Astro (8.4),
  Volltextsuche, Zustand von Sortierung und Filter in der URL, Sortieren auch in der gestapelten Telefonansicht, Aufteilung von
  `style.css` je Komponente.

## 7. Risiken

* **Zwei Sprachen im Bau.** Wer an der Seite arbeitet, braucht Python und Node. Gemildert durch einen Befehl (`pnpm bau`), klare
  Faustregel (3a) und dadurch, dass die Lean-Arbeit ohne Node auskommt.
* **Lieferkette von npm.** Astro zieht viele Pakete nach sich. Gemildert durch Lockfile, exakte Versionen, erlaubte Installationsskripte,
  Wartezeit für neue Versionen und keine weiteren Abhängigkeiten ohne Begründung. Im Browser landet nur, was Vite bündelt.
* **Schnelle Hauptversionen von Astro** (6 und 7 kurz hintereinander, jeweils mit Brüchen wie neuer Markdown-Verarbeitung, Vite-Wechsel,
  Verdichtung des HTML). Gemildert dadurch, dass Astro hier wenig tut (kein Markdown, keine Bilder, keine Inseln mit Bibliothek); ein
  Wechsel der Hauptversion ist ein eigener PR mit Gleichstand-Prüfung gegen den letzten Bau.
* **Stille Unterschiede beim Umbau** (fehlende Seite, verlorener Abschnitt, anderer Leerraum). Gemildert durch die Gleichstand-Prüfung und
  den Linkprüfer über `dist/`.
* **Wurzelrelative Links** binden die Seite an den Pfad `/austrian-law-lean/`. Ein Umzug auf eine eigene Domain ist eine Zeile in
  `astro.config.mjs`, das Öffnen einzelner Dateien ohne Server geht aber nicht mehr (8.3).

## 8. Entscheidungen (15. 12. 2026, Harald: alle sieben nach Vorschlag)

1. **Node-Version:** Node 24 LTS (lokal schon da, in CI über `setup-node`).
2. **Ort des Astro-Projekts:** `web/` (Abschnitt 3c), nicht die Wurzel des Repositorys.
3. **Links:** wurzelrelativ mit `base`, wie Astro es vorsieht; relative Links nur, wenn U1 zeigt, dass ein kleiner Helfer genügt.
   Einzelne Dateien lassen sich dann ohne Server nicht mehr öffnen (`pnpm vorschau`).
4. **Markdown der Textseiten:** im ersten Durchgang in Python (API-Auflösung, Pygments, RIS-Links hängen daran, und Astro 7 hat die
   Markdown-Verarbeitung gerade gewechselt); später neu entscheiden.
5. **Menü (`MENUE`):** bleibt in Python (der Bau prüft dort, dass jede Hauptseite genau einmal darin steht) und kommt als `menue.json`,
   mindestens bis U5.
6. **Wartezeit für neue npm-Versionen** (`minimumReleaseAge`): sieben Tage.
7. **Gleichstand-Prüfung:** ab U3 blockierend für Seiten, die schon sauber sind; davor listet sie nur.

## 9. Was in DEVELOPMENT.md und AGENTS.md geändert wird

* **Jetzt (U0):** DEVELOPMENT.md bekommt den Abschnitt „Webseite: Umstieg auf Astro“ mit der Entscheidung und dem Verweis hierher; der
  Absatz „Webseite aus dem Repository“ sagt, dass `site/build.py` bis zum Abschluss baut.
* **Mit U1:** DEVELOPMENT.md hält die Werkzeuge fest (Node 24, pnpm, Astro, TypeScript, keine UI-Bibliothek) und den lokalen Aufruf.
* **Mit U5:** AGENTS.md 3 (Gate-Befehle), 3b (Größenwächter auf `dist/`), 3c (Menü, sortierbare Tabellen als Komponente, Prüfung auf
  fremde Server), CONTRIBUTING.md (lokaler Bau) und die Kopfkommentare der Werkzeuge werden umgeschrieben.

## 10. Bericht U1 (15. 12. 2026)

**Umgesetzt:**

* `web/` mit Astro 7.4.14 (7.5.1 ist jünger als sieben Tage, pnpm nahm wegen `minimumReleaseAge` die letzte ältere Version),
  TypeScript 6.0.3 und `@astrojs/check` 0.9.12, sonst keine Abhängigkeit. TypeScript 7 wurde zuerst gezogen, passt aber nicht zu
  `@astrojs/check` (Peer-Abhängigkeit `<7`).
* `site/build.py --daten web/.daten` schreibt `seiten.json` (jede Seite mit Nummer, Pfad, Titel, Menüpunkt, Bereich, HTML-Fragment)
  und `allgemein.json` (Titel, Repository, Rechtsstand, Menü) und kopiert Stil, Skripte, Bilder, Schriften, `stand.json`, die
  Weiterleitung `dot.html` und `.nojekyll` nach `web/.daten/statisch` (in Astro `publicDir`). Der Bau mit Python bleibt unverändert.
* `web/src/content.config.ts` (Schemas), `web/src/layouts/Seite.astro` (Gerüst wie `seite()`), `web/src/pages/[...pfad].astro` (alle
  Seiten), `web/src/pages/suche.json.ts` (Suchverzeichnis).
* `verify/gleichstand.py` vergleicht zwei Bauten (Dateien, sichtbarer Text, Titel, aufgelöste Linkziele); `verify/check_astro.sh` baut
  beide und vergleicht, auch in `lean.yml`.

**Ergebnisse der Prüfpunkte:**

| Prüfpunkt | Ergebnis |
|---|---|
| `build.format: 'file'` mit verschachtelten Pfaden | geht: alle Adressen gleich, auch `gesetze/abgb/….html` neben `gesetze/abgb.html` |
| Gleichstand | **1693 von 1693 Seiten gleich** (Text, Titel, Linkziele), keine Datei fehlt oder ist zu viel, `suche.json` gleich |
| Reihenfolge | `getCollection` liefert nach `id` sortiert, nicht in der Reihenfolge des Baus; die Suche braucht diese aber, deshalb das Feld `nr` |
| Leerraum (`compressHTML`) | mit dem Standard `'jsx'` waren 1692 Seiten anders (der Zeilenumbruch zwischen Gerüst und Text fiel weg, „Haftungsausschluss“ klebte an der Überschrift); Fragmente über `set:html` bleiben unberührt. Eingestellt: `compressHTML: false` |
| Schemafehler | bricht den Bau ab (Ausgang 1, `InvalidContentEntryDataError` mit Seite und Feld) |
| `sharp` | optionale Abhängigkeit von Astro; mit `ignoredOptionalDependencies` nicht installiert, der Bau braucht es nicht |
| Links | im Gerüst wurzelrelativ mit `base` (`/austrian-law-lean/`, die Seite liegt unter `dev.harald.schil.ly`); in den Fragmenten bleiben die relativen Links aus Python, sie stimmen, weil jede Seite unter demselben Pfad liegt |
| Fremde Server | keine `src`/`href` von Skript, Stil oder Bild auf fremde Adressen in `web/dist` |
| Telemetrie | aus über `ASTRO_TELEMETRY_DISABLED=1` in den Skripten von `package.json`, in `verify/check_astro.sh` und in CI |
| Typprüfung | `astro check`: 0 Fehler, 0 Warnungen |
| Bauzeit | Astro 1692 Seiten in rund 2 Sekunden; der Python-Teil (Markdown, Pygments, API-Auflösung) braucht wie bisher rund 50 Sekunden |

**Folgen für die nächsten Schritte:** U2 ist bis auf die Messung der JS-Bytes je Seite erledigt, weil alle Seiten schon über Astro
laufen. Weiter geht es mit U3 (Tabellen und Listen als Daten, zuerst die Gesetze). Die Komponenten sollen dabei denselben Text und dieselben
Links erzeugen wie heute, die Gleichstand-Prüfung bleibt also streng; eine gewollte Abweichung wird im PR einzeln begründet.
`verify/check_astro.sh` blockiert in CI schon jetzt (Entscheidung 8.7: sauber ist hier jede Seite).

## 11. U3, erster Teil: Seiten „Gesetze“ aus Daten (15. 12. 2026)

* **Python:** `tools/gesetze_seite.py` liefert zusätzlich zum HTML dieselben Seiten als Daten (je Gesetz Gliederung, Seiten der
  Einheiten mit allen Zeilen, Bestimmungen außerhalb der geltenden Fassung; dazu die Liste aller Gesetze). Beide Ausgaben kommen aus
  derselben Rechnung (`tabelle_reihen`, `gliederung`), die Aufteilung in Seiten richtet sich weiter nach der Länge des alten HTML.
  `site/build.py --daten` schreibt `web/.daten/gesetze/<kürzel>.json` und `web/.daten/gesetze-alle.json`; im Seitenregister
  (`seiten.json`) stehen diese Seiten mit ihrer `art` und ohne HTML.
* **Astro:** `web/src/pages/gesetze/[kurz].astro` (Gliederung), `gesetze/[kurz]/[einheit].astro` (Paragraphen),
  `gesetze/alle.astro`; Komponenten `Balken.astro` und `Module.astro`; `web/src/lib/zahlen.ts` rechnet Zahlen, Prozent, Farbe und
  Anker wie Python (Runden bei genau ,5 auf die gerade Zahl wie Pythons `round`, Anker wie Python-Markdown).
* **Gleichstand:** alle Seiten gleich, jetzt auch mit Vergleich der Anker (`id`). Einziger gewollter Unterschied im Markup: Die
  Tabellen der Gesetzesseiten steckten im alten Bau doppelt in `<div class="table-wrap">` (`md_zu_html` packte schon eingepackte
  Tabellen noch einmal ein); in Astro ist es ein Rahmen.
* **Noch offen in U3:** `gesetze.html` selbst (Karten und die ersten 40 Gesetze stehen noch als Fragment aus Python), Richtlinien, Modultabellen, Übersichtskarten. Mit U5 entfallen die HTML-Teile von `tools/gesetze_seite.py`; die
  Aufteilung in Seiten braucht dann ein Maß ohne HTML-Länge (etwa Zeilen und Zeichen der Überschriften).

## 12. U3, zweiter Teil: Seiten „Steuern“ aus Daten (15. 12. 2026)

* **Python:** `steuern_daten` in `site/build.py` liefert die zehn Seiten `steuern/<gruppe>.html` als Daten (Abschnitte je Land, Zeilen
  mit Name, Rechtsgrundlage, Satz in Vorschau und Rest, Erhebung, Module). Satz teilen (`satz_teilen`) ist dieselbe Rechnung wie im HTML.
  Zwei Dinge bleiben bewusst in Python: Freitext mit Dokumentnummern kommt als maskiertes HTML mit den Links von `ris_links`
  (`ris_text`), und das Ziel von „Definition oder Satz“ löst `api_links` über dieselbe Zeile auf (bei mehrdeutigen Namen entscheiden
  die Module der Zeile).
* **Astro:** `web/src/pages/steuern/[gruppe].astro`, Schema `steuern` in `web/src/content.config.ts`.
* **Nachgeholt:** Die Steuertabellen sind jetzt sortier- und filterbar (Spalte „Im Modell“ als Auswahl), im alten wie im neuen Bau. Die
  Änderung war für #1079 gedacht und ging dort beim Zurückbauen wegen der damaligen Ratsche verloren.
* **Gleichstand:** 1708 von 1708 Seiten gleich.

## 13. U3, dritter Teil: Grundrechtskataloge mit `Tabelle.astro` (15. 12. 2026)

* **Allgemeine Komponente** `web/src/components/Tabelle.astro`: sortier- und filterbare Tabelle aus Spalten (Titel, Filter) und Zeilen
  (Id, Wert für den Auswahlfilter, Zellen als HTML); auf Wunsch `data-label` je Zelle für die gestapelte Ansicht.
* **Grundrechte:** Die sechs Seiten `grundrechte/<katalog>.html` baut Astro aus Daten (Gerüst, Spalten, Navigation). Einleitung und Zellen
  sind Fließtext mit Links auf Module, das RIS und die API; sie kommen als HTML aus Python, aufgelöst mit `fragment_aufloesen` (die
  Schritte nach Markdown aus `md_zu_html`) zeilenweise, damit mehrdeutige Namen denselben Zusammenhang haben wie im HTML.
  `tools/grundrechte_karte.py`: `eintrag_zellen` liefert die Zellen, `eintrag_zeile` und die Daten nutzen sie beide.
* **Gleichstand:** 1714 von 1714 Seiten gleich.
* **Nächster Schritt:** Einschübe in Textseiten (Platzhalter wie `<!-- RICHTLINIEN bmf-findok -->`, `<!-- INHALT -->`, `<!-- STEUERN_… -->`,
  `<!-- GRUNDRECHTE_… -->`, `<!-- GESETZE_… -->`): Python liefert den Text in Teilen, dazwischen Daten für Astro-Komponenten.

## 14. U3, vierter Teil: Einschübe in Textseiten, Richtlinien und Übersichtskarten (15. 12. 2026)

* **Weg:** Ein Platzhalter, der eine Tabelle in eine Textseite setzt, schreibt für den Bau mit Astro eine Marke
  `<div data-einschub="N"></div>` und legt die Tabelle als Daten ab (Spalten, Zeilen mit Zellen). `einschub_teile` in `site/build.py`
  setzt den Text mit Marken durch Markdown und zerlegt ihn an den Marken in `teile` (HTML-Teile, dazwischen Tabellen; Zellen mit
  `zeilen_aufloesen` wie bei den Grundrechten). Die Textroute `web/src/pages/[...pfad].astro` zeichnet `teile` mit `Tabelle.astro`.
* **Übersichtskarten:** `uebersicht_karten_html` setzt über `einschub` eine Marke, solange `EINSCHUEBE` sammelt (zweiter Durchgang
  einer Hauptseite in `site/build.py`, nur mit `--daten`); `web/src/components/Karten.astro` zeichnet sie. Damit kommen `inhalt.html`,
  `befunde.html`, `spannungen.html`, `fehler.html`, `fragen.html`, `faelle.html`, `praxisfaelle.html` und `pruefungen.html` aus Text
  und Daten. Der zweite Durchgang erzeugt die Übersichten neu; der erste schreibt das HTML wie bisher.
* **Richtlinien:** `<!-- RICHTLINIEN <gruppe> -->` (`tools/richtlinien_seite.py`: `gruppe_tabelle_spalten`, `gruppe_tabelle_zellen`
  für HTML und Daten); `richtlinien/bmf.html` kommt so aus Text und Daten. Die Unterseiten je Richtlinie sind Textseiten und bleiben es.
* **Gleichstand:** 1714 von 1714 Seiten gleich.
* **Noch offen in U3:** die Modultabellen der Seiten `inhalt/<gesetz>.html` (Markdown-Tabellen aus `site/module.md`), die übrigen
  Platzhalter (`<!-- STEUERN_… -->`, `<!-- GESETZE_… -->`, `<!-- GRUNDRECHTE_… -->`, `<!-- AUSPROBIEREN_BEISPIELE -->`), dann ist U3 fertig.

## 15. U3, fünfter Teil: Modultabellen unter `inhalt/` aus Daten (15. 12. 2026)

* **Python:** `inhalt_seiten` in `site/build.py` gibt je Seite `inhalt/<gesetz>.html` zusätzlich den Text mit einer Marke statt der
  Tabelle (`md_einschub`) und die Tabelle als Einschub (`einschuebe`). `md_tabelle_daten` macht aus den Markdown-Zeilen aus
  `site/module.md` Spalten (Filter aus `SORTIERBARE_MD_TABELLEN`) und Zellen (HTML aus Python-Markdown); `einschub_teile` löst die
  Links zeilenweise auf wie bei den Richtlinien. Die Quelle bleibt `site/module.md` (`tools/integrieren.py` schreibt dort weiter Zeilen).
* **Astro:** keine neue Route; die Textroute zeichnet die Tabelle mit `Tabelle.astro`. `klasse` darf dort jetzt leer sein (die
  Modultabellen hatten nur `sortierbar`).
* **Gleichstand:** 1728 von 1728 Seiten gleich.
* **Noch offen in U3:** die übrigen Platzhalter (`<!-- STEUERN_… -->`, `<!-- GESETZE_… -->`, `<!-- GRUNDRECHTE_… -->`,
  `<!-- AUSPROBIEREN_BEISPIELE -->`).

## 16. U3, sechster Teil: die übrigen Platzhalter als Einschübe (15. 12. 2026)

* **Weg:** Jeder Platzhalter wird nur noch erzeugt, wo er steht (`platzhalter` in `seite_text`), damit im zweiten Durchgang genau
  seine Einschübe entstehen. Markdown-Tabellen eines Platzhalters gehen über `md_tabelle_einschub` / `md_tabelle_daten` als Tabelle
  (sortierbar nur, wenn der Kopf in `SORTIERBARE_MD_TABELLEN` steht; ein Kopf mit Links kommt als `html` der Spalte).
* **`gesetze.html`:** (die Karten `<!-- GESETZE_KARTEN -->` gibt es seit 17. 12. 2026 nicht mehr) `<!-- GESETZE_TABELLE -->` ist nur noch die Zahl `top`,
  `GesetzeUebersicht.astro` nimmt die Zeilen aus `gesetze-alle.json`. Die Tabelle selbst steckt jetzt in `GesetzeTabelle.astro`,
  die auch `gesetze/alle.html` nutzt (dort sortierbar).
* **`steuern.html`:** `<!-- STEUERN_KENNZAHL -->` als Zahlen für `SteuernKennzahl.astro`; Übersicht und Länder als Tabellen.
* **`grundrechte.html`:** `tools/grundrechte_karte.py` baut die Tabellen der Übersicht über `tabelle(…, einschub)` (Zählung, Lücken,
  Schablonen, Hinweise) und die Kartenliste der Kataloge über `einschub`; `site/build.py` gibt dafür seine Funktion `einschub` mit.
  Der Fließtext dazwischen (Sätze mit Zahlen, Liste „Ohne Geltung im RIS“) bleibt HTML aus Python.
* **`ausprobieren.html`, `pruefungen.html`:** `<!-- AUSPROBIEREN_BEISPIELE -->` als Tabelle.
* **Komponenten:** `Tabelle.astro` kann jetzt auch schlicht (`sortierbar: false`) und mit Köpfen als HTML; `Karten.astro` nimmt eine
  `klasse` für die Karten (`entry-card`).
* **Gleichstand:** 1728 von 1728 Seiten gleich.
* **Bleibt als HTML aus Python:** Text ohne Tabellen aus Daten (`<!-- EINSTIEG -->`, `<!-- KENNZAHLEN -->`, `<!-- STAND -->`,
  `<!-- ABSTIMMUNG -->` mit Lean-Code, `<!-- RICHTLINIEN_GRUPPEN -->`, `<!-- DOT:… -->`, `<!-- LEAN:… -->`) und die Tabelle
  `<!-- WAS_LEAN_BEWEIST_ZAHLEN -->` der Leserseite `was-lean-beweist.html` (rechtsbündige Spalte, die `Tabelle.astro` noch nicht
  kennt; Leserseiten haben keinen zweiten Durchgang). `<!-- UMFANG_KARTE -->` zieht mit U4 um (Daten nachgeladen).

## 17. U4, erster Teil: Skripte als Module mit Lazy Loading (15. 12. 2026)

* **Module** unter `web/src/scripts/` (TypeScript, aus `site/seite.js` übernommen, Verhalten gleich):
  `grund.ts` (jede Seite: Inhaltsverzeichnis, Menü, Hell/Dunkel, Suchfeld, gestapelte Tabellen), `suche.ts`, `tabelle.ts`,
  `bild.ts`, `beispiele.ts` (Reiter der Startseite) und `rechner/nationalrat.ts`, `rechner/wohnhaus.ts`,
  `rechner/einkommensteuer.ts`; die Regeln der Rechner ohne DOM in `rechner/regeln.ts` (für den Test gegen Lean, nächster Teil).
  `modus.js` bleibt ein kleines Skript im `<head>` vor dem ersten Zeichnen.
* **Was wann lädt** (`import()`, Vite legt je Modul eine Datei mit Hash unter `_astro/` an): das Grundmodul auf jeder Seite
  (5,1 KB statt 33 KB `seite.js`); den Code der Suche beim ersten Fokus oder Tippen ins Suchfeld (das Verzeichnis wie bisher dann);
  Sortieren und Filtern nur, wenn die Seite eine Tabelle `sortierbar` hat (4,7 KB); die Bildansicht nur bei Bildern im Text;
  auf der Startseite jeden Rechner erst, wenn er sichtbar wird (`IntersectionObserver`; ein verborgener Reiter lädt beim Wählen).
  Ob eine Seite Tabellen oder Bilder hat, prüft das Grundmodul im Dokument, weil viele davon im HTML aus Python stehen.
* **Gleichstand:** Text, Titel, Anker und Links aller 1728 Seiten gleich. Gewollte Abweichungen stehen mit Grund in `ERWARTET` in
  `verify/gleichstand.py` und werden gezählt: `seite.js` gibt es in NEU nicht mehr (Datei und Skript auf 1727 Seiten), dafür das
  Grundmodul aus `_astro/`. `site/build.py --daten` kopiert `seite.js` nicht mehr nach `web/.daten/statisch`.
* **Geprüft im Browser** (Vorschau): Suche, Hell/Dunkel, Sortieren und Filtern auf `gesetze/alle.html`, Bildansicht auf
  `diagramme/ablaeufe.html`, die drei Rechner und ihre Reiter; nachgeladen wurden jeweils nur die nötigen Module.
* **Noch offen in U4:** Test der Rechner gegen Lean-Werte (Abschnitt 18); Umfangskarte mit nachgeladenen Daten (Abschnitt 19).

## 18. U4, zweiter Teil: Rechner der Startseite gegen Lean getestet (15. 12. 2026)

* **Lean-Seite:** `verify/RechnerWerte.lean` rechnet mit den Lean-Definitionen dieselben Fälle wie die Rechner und gibt sie als JSON
  aus (wie `verify/ApiIndex.lean` mit `lake env lean --run`, kein eingecheckter Schnappschuss, also immer der Stand des Codes):
  Nationalrat jede Abstimmung mit höchstens 183 Stimmen (`BVG.Verfassungsgesetz.beschlossen`), Wohnhaus jede Verteilung der
  1680 Anteile in Schritten von 5 (`WEG.Beschluss.ergebnis`), Tarif und Verkehrsabsetzbetrag für jedes Einkommen von 0 bis 120 000 Euro,
  AVAB, Familienbonus Plus und `steuerNachAbsetzbetraegen` für alle Schalter des Rechners in Schritten von 100 Euro.
* **TypeScript-Seite:** `web/test/rechner.test.ts` vergleicht `web/src/scripts/rechner/regeln.ts` damit, mit `node --test` (Node 24
  liest TypeScript selbst; keine neue Abhängigkeit). `pnpm test` mit `RECHNER_WERTE=<json>`; `verify/check_astro.sh` ruft beides auf,
  also auch in CI.
* **Mutanten** (von Hand): `≥` statt `>` bei den zwei Dritteln, `<` statt `≤` beim Drittel aller Anteile, eine verschobene Tarifgrenze
  fallen auf; `>` statt `≥` an der oberen Grenze des Zuschlags ist gleichwertig (der Zuschlag ist dort ohnehin null).
* **Gleichstand:** unverändert (alle Seiten gleich, Abweichungen nur die aus Abschnitt 17).

## 19. U4, dritter Teil: Umfangskarte mit nachgeladenen Daten (15. 12. 2026)

* **Python:** `karte_daten` in `tools/umfang_karte.py` liefert die Daten der Treemap (bisher nur ins HTML geschrieben).
  `umfang_karte_block(astro=True)` setzt im zweiten Durchgang einen Einschub `umfangKarte` (Pfad der Daten und die Rangliste als
  HTML) und legt die Daten in `DATEN_UMFANG`; `daten_schreiben` schreibt sie als `web/.daten/statisch/umfang-karte.json`.
* **Astro:** `web/src/components/Umfangskarte.astro` (Gerüst, Stil und Legende wie bisher, ohne eingebettete Daten);
  `web/src/scripts/umfangkarte.ts` (das Skript aus `SEITE_HTML`, als Modul). `grund.ts` lädt Skript und Daten, wenn die Karte
  sichtbar wird (`IntersectionObserver`).
* **Größe:** `karte.html` 11 KB statt 1,75 MB; die Daten (1,7 MB, auf dem Server meist komprimiert ausgeliefert) kommen nur, wenn
  jemand die Karte ansieht. Ohne JavaScript steht wie bisher das Bild `umfang.svg` auf der Seite.
* **Gleichstand:** alle Seiten gleich; neue gewollte Abweichungen in `ERWARTET`: `umfang-karte.json` nur in NEU, der Anker
  `uk-daten` (das Skript mit den eingebetteten Daten) nur in ALT.
* **Geprüft im Browser:** Karte zeichnet (rund 19 000 Kästen), Suche („abgb“: 3 Treffer), Klick auf ein Gesetz zeigt Einzelheiten
  mit Link ins RIS und auf die Seite des Gesetzes, die Summe unter der Legende stimmt.

## 20. U5, erster Teil: Umschalten der Veröffentlichung (15. 12. 2026, umgesetzt mit PR #1092)

* **`docs.yml`:** `site/build.py` läuft wie bisher (API-Dokumentation lokalisieren, Deklarationskarte, Prüfungsseiten), zusätzlich mit
  `--daten web/.daten`; dann Node aus `web/.nvmrc`, `pnpm install --frozen-lockfile`, `pnpm pruefen`, `pnpm bau`; die Gleichstand-Prüfung
  zwischen `_site` und `web/dist` blockiert vor dem Veröffentlichen; `docs/` und `leanviz/` werden nach `web/dist` verschoben;
  Größenwächter auf `web/dist`; veröffentlicht wird `web/dist`.
* **`lean.yml`:** Der Größenwächter misst den Bau mit Astro (`verify/check_seitengroesse.sh web/dist` nach `verify/check_astro.sh`).
  Ohne Verzeichnis baut `verify/check_seitengroesse.sh` weiter mit `site/build.py` (Lean-Arbeit ohne Node).
* **Texte:** AGENTS.md 3, 3b, 3c, CONTRIBUTING.md und DEVELOPMENT.md nennen den neuen Weg.
* **Danach (eigene PRs, erst nach dem Umschalten):** den HTML-Teil von `site/build.py` und der Generatoren entfernen (dann auch die
  Gleichstand-Prüfung, `site/seite.js`, das eingebettete Skript in `tools/umfang_karte.py`), `build.py` → `site/daten.py`, die Aufteilung
  der Gesetzesseiten nach einem Maß ohne HTML-Länge, eine Prüfung „nichts von fremden Servern“ und „jeder interne Link zeigt auf etwas“
  über `web/dist` (Abschnitt 5).

## 21. U6: der alte Bau ist entfernt (15. 12. 2026)

Entscheidung (Harald): „wir machen astro, und astro only. der alte code für die vorherige webseite wo html mit strings in python
zusammengebaut wurden, soll komplett raus. wenn es fehler in der neuen astro seite gibt, dann fixen wir die fehler für fehler, kein
zurück mehr“.

* **`site/build.py` liefert nur noch Daten.** Aufruf `--daten web/.daten` (das Verzeichnis wird neu angelegt) oder `--check-only`
  (nur prüfen, ohne Pygments, für `verify/check_negative.sh`); das Ausgabeverzeichnis des alten Baus gibt es nicht mehr. Entfernt:
  `seite()` (Kopf, Menü, Fuß als Zeichenkette), das Suchverzeichnis aus Python (`SUCHE`; Astro baut `suche.json`), der erste Durchgang
  mit HTML für Übersichten, Karten und Tabellen (`einschub` kennt kein `html_alt` mehr; jede Hauptseite entsteht in einem Durchgang mit
  Einschüben), `steuern_seiten` (Markdown der Steuerseiten), die HTML-Fassung der Umfangskarte. `--api-docs` und `--leanviz` legen
  die lokalisierte API-Dokumentation und die Deklarationskarte nach `web/.daten/statisch`, Astro übernimmt sie nach `web/dist`.
  Der Name `site/build.py` bleibt: Lean-Module verweisen auf ihn (`STEUER_GRUPPEN`), und die dürfen hier nicht geändert werden.
* **Werkzeuge:** `tools/umfang_karte.py` ohne `SEITE_HTML` und `interaktiv` (das Skript lebt in `web/src/scripts/umfangkarte.ts`);
  `tools/grundrechte_karte.py` liefert die Blöcke und Katalogseiten nur als Daten (`tabelle` und `seite_kataloge` ohne HTML, ohne
  `eintrag_zeile`, ohne `--html`); die Prüfung der Links der Übersicht auf Fragen, Fälle und Katalogseiten läuft über die Daten
  (`verweise` in `site/build.py`). `tools/gesetze_seite.py` liefert den Titel jeder Seite mit.
* **Entfernt:** `site/seite.js`, `verify/gleichstand.py`, der Bau `_site` in `docs.yml`.
* **Gleich geblieben:** `web/.daten` ist Byte für Byte derselbe wie vor U6 (lokal verglichen), `web/dist` ebenso; der Bau der Daten
  dauert etwa halb so lang (kein zweiter Durchgang).
* **Prüfungen am Bau mit Astro:** `verify/bau_webseite.sh` baut API-Index, Daten und Seite (`web/dist`). Darauf
  `verify/check_links.sh` (ohne Argument: bauen; der Bau löst jeden Namen im Text gegen die API auf, dann prüft
  `verify/check_links.py` jedes Linkziel jeder Seite: Datei, Anker, wurzelrelative Ziele unter `/austrian-law-lean/`, Ziele in der
  API gegen den Index oder, in `docs.yml`, gegen die gebaute `docs/` samt Anker, und nichts wird von fremden Servern geladen) und
  `verify/check_seitengroesse.sh` (ohne Argument: bauen und messen; mit Verzeichnis: nur messen). Die eigene Grenze von 4 MB für
  `karte.html` ist entfallen (die Seite lädt ihre Daten nach); es gilt 1 MB wie für jede Seite. `verify/check_astro.sh`: Bau,
  `astro check`, Test der Rechner. `lean.yml`: `check_astro.sh`, dann `check_links.sh web/dist` und `check_seitengroesse.sh web/dist`;
  `docs.yml`: Daten mit API-Dokumentation und Deklarationskarte, Bau, `check_links.sh web/dist`, `check_seitengroesse.sh web/dist`.
  Die Prüfungen der Webseite brauchen damit auch lokal Node 24 und pnpm.
* **Gefunden:** Die neue Linkprüfung fand am Bau keinen Fehler (rund 58 000 Ziele auf der Seite, davon rund 5 300 mit Anker, und
  45 000 Ziele in die API).
* **Offen (eigene PRs):** `tools/gesetze_seite.py` teilt die Gesetzesseiten weiter nach der Länge des HTML einer Zeile auf und wählt
  die Tiefe der Gliederung nach der Länge ihres HTML; dieses HTML und das Markdown der Seiten (`md`, von `verify/test_gesetze.py`
  geprüft) bleiben, bis die Aufteilung ein Maß ohne HTML-Länge hat (sonst ändern sich die Seiten). `tools/richtlinien_seite.py` setzt
  die Stellentabelle der Übersicht `richtlinien.md` und leerer Gruppen weiter als HTML in das Fragment (das nutzt Astro).
