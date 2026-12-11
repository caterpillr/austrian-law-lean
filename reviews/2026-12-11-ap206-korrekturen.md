# Semantisches Review vom 11. Dezember 2026: AP 206 Schritt 2 (Korrekturen aus der Gemini-Vorrecherche: #655 Art-Schlüssel, #606 Art 14 EMRK, #144 KMG § 12 Abs 3, #189 SchOG § 40)

Geprüft nach `AGENTS.md` (besonders 3.2 Wertungen, 4.8 Spannungen); Muster in Gliederung und Strenge: `reviews/2026-12-11-pr762-btvg.md` und `reviews/2026-12-11-ap200.md`. Gegenstand sind die **uncommitteten** Änderungen im Arbeitsbaum (elf Lean-Dateien, `site/build.py`, `site/module.md`, `site/code-ohne-api.txt`); Grundlage ist `reviews/2026-12-11-korrekturen-pruefung.md` (Prüfbericht von Schritt 1), der Bericht des Autors liegt in `paket/AP206.json`.

Die Funde sind im Arbeitsbaum behoben, soweit sie in Köpfen und Docstrings lagen (fünf Lean-Dateien, **kein Code, kein Beweis**). Keine git- oder gh-Schreibaktion; `PLAN.md` unberührt.

## Gesamturteil: committen: ja, mit den kleinen Prosa-Korrekturen und drei Entscheidungen für Harald

**Der Code ist richtig, und das Verhalten ändert sich genau so, wie beabsichtigt.** Alle neuen und geänderten Zitate stimmen mit dem RIS überein (bis auf eine verkürzte Beugung, siehe Klasse 4). Der Vergleich der alten Fassung (aus `git show HEAD:…` unter anderem Namensraum) mit der neuen ergibt für SchOG (40 488 Eingaben) und EMRK (alle 810 alten Anknüpfungen) **keine** unbeabsichtigte Änderung. Von 40 Mutationen in den neuen Funktionen überleben zwei, davon eine gleichwertig (äquivalent) und eine in einer unveränderten Nachbarzeile.

Es gibt **keinen Fund der Klassen 1 und 2.** Die Mängel sind:

1. **Klasse 3, nicht behoben (Entscheidung für Harald):** (a) Die Spannung in `SchOG/Uebertritt.lean` trägt die Art „Materialien“, obwohl die Materialien den Wortlaut bestätigen; die Abweichung liegt in der Verwaltungspraxis (Informationsblatt), Rechtsprechung gibt es keine. (b) `LMSVG/Strafrahmen` Spannung 1 trägt die Art „Ergänzung“, der Eintrag sagt aber selbst, es gebe keine Rechtsprechung. (c) `GebG/Wettgebuehr` Spannung 2 („Ergänzung“) ist grenzwertig: Der Rechtssatz bestätigt den Wortlaut weitgehend.
2. **Klasse 4, behoben:** Das Zitat „wesentlichen Inhalt“ in `GlBG/Verfassung.lean` war nicht wörtlich („ein wesentlicher Inhalt“); der Befund zur Verhaltensänderung in `EMRK/Diskriminierung.lean` nannte nur zwei von sechs geänderten Eingaben; der Docstring von `Folge.offen` sagte „weder berechtigt noch Aufnahmsprüfung“, obwohl bei nichtleerem `jedenfalls` die Aufnahmsprüfung feststeht; ein Kopfvermerk „nicht erneut gelesen“ war überholt; die VwGH-Aussage in `LMSVG/Verfolgung` ist präziser „keine ausdrückliche Rechtsgrundlage“.
3. **Klasse 4, nicht behoben (Vorschläge unten):** ein überlebender Mutant (`GlBG/Verfassung`: die drei anderen Merkmale auf `.sexuelleOrientierung` umgelenkt, kein Satz bemerkt es); die Wertung `befreitNachVO` vermischt Tat- und Rechtsfrage (Issue-Kandidat).

## Werkzeuge und Quellen

* **RIS, Gesetze:** `tools/ris.py` für SchOG § 40 Abs 2 und 3, § 55 Abs 1a, § 68 (`NOR40247631`), KMG § 12 Abs 3 (`NOR40276847`), Art 14 EMRK; Fassung 11. 12. 2026.
* **RIS, Rechtsprechung:** `ris.py judikatur "EMRK Art14" --gericht Vfgh --text --anzahl 50`: Volltext des Rechtssatzes zu VfGH G230/2021 (`JFR_20220630_21G00230_01`); G258-259/2017 (`JFR_20171204_17G00258_01`); VfGH E2977/2021 (`JFR_20220623_21E02977_01`); VwGH Ra 2017/10/0121 `.L02`; VwGH Ro 2015/16/0019 `.J02` und 2013/16/0239 `.X01` (GebG).
* **Materialien und Verwaltungspraxis:** ErläutRV 373 BlgNR XXVI. GP (PDF `https://www.parlament.gv.at/dokument/XXVI/I/373/fname_722318.pdf`, mit `pdftotext` gelesen: Zu Z 31, Zu Z 34, Zu Z 35, „Seite 4“); Informationsblatt BMBWF „AHS/ORG Aufnahmsprüfung, Oktober 2023“ (PDF, ebenso gelesen).
* **Nicht geprüft:** EUR-Lex und HUDOC sind von hier nicht abrufbar. **Alles, was Rechtsprechung des EGMR oder Unionsrecht wiedergibt** (Art-14-Lehre des EGMR zur sexuellen Orientierung, „ethnic origin“, Prospekt-VO Art 1 Abs 4), ist **nicht** gegen die Quelle geprüft, sondern höchstens gegen den Wortlaut der VfGH-Entscheidung, die es wiedergibt.
* **Alle geänderten Dateien vollständig gelesen**, dazu `git diff` (auch `-U0` für den Verhaltenserhalt der alten KMG-Funktionen).
* **Verhaltensvergleich:** alte Fassungen von `SchOG/Uebertritt` und `EMRK/Diskriminierung` aus `git show HEAD:…` unter den Namensräumen `Alt.SchOG` und `Alt.EMRK` neben die neuen gebaut und mit `#eval` über alle Eingaben verglichen (Scratchpad `r206/Vgl.lean`, `Vgl2.lean`).
* **Mutationstest** in einer Schattenkopie (Symlink-Overlay der gebauten `.olean`-Dateien im Scratchpad, die Projektdateien unberührt; Mutation per `lean --root=… -o`, danach die abhängigen Dateien): 29 Mutationen in `SchOG/Uebertritt`, 4 in `EMRK/Diskriminierung`, 3 in `GlBG/Verfassung`, 11 in `KMG/Prospektpflicht` (47 Läufe; ein früherer Lauf war wegen eines Wurzelverzeichnis-Fehlers wertlos und wurde verworfen und wiederholt).
* **Webseite:** `$S/venv/bin/python site/build.py --check-only`.
* **Gate** (`gate.sh`, `BEGRENZT_MAX=5G`) vor und nach den Korrekturen; `tools/zitate.py` auf die geänderten Dateien (die Meldungen „nicht gefunden“ betreffen Rechtssätze, Entscheidungen, Materialien und das Informationsblatt, die das Werkzeug nicht prüfen kann; die Normzitate wurden gefunden).

## Die Prüfaufträge

### (1) Wortlaut

* **SchOG § 40 Abs 2 und 3 und § 55 Abs 1a:** wörtlich wie im RIS. Die Erläuterungen (Zu Z 31) geben beide Zitate wörtlich wieder; „Seite 4“ stimmt (PDF-Seite 4). Zu Z 34 (§ 55 Abs 1a) stimmt ebenfalls wörtlich, das ist die Stelle, die der Kopf als „nicht erneut gelesen“ kennzeichnete (jetzt als gelesen vermerkt). § 68 SchOG kommt im Modell nicht vor; die Aussage im Kopf („Beurteilung … nicht schlechter als Gut“) stimmt mit dem RIS.
* **Informationsblatt BMBWF (Oktober 2023):** Die Zeile „Standard AHS“ steht dort mit „nein“ (keine Aufnahmsprüfung), „Standard“ mit Sehr gut/Gut „nein“, „schlechter als Gut“ „ja“; Grundlage „§ 40 Abs. 3 Schulorganisationsgesetz“; Fächer Deutsch, Mathematik, Lebende Fremdsprache. Alles wie im Kopf. Das Blatt nennt für „Standard AHS“ **keine Notenschwelle**.
* **KMG § 12 Abs 3:** wörtlich.
* **VfGH G230/2021 (Rechtssatz):** alle neuen Zitate wörtlich, bis auf „wesentlichen Inhalt“: Der Rechtssatz sagt „**ein** wesentlicher Inhalt der einschlägigen Diskriminierungsverbote des Art7 Abs1 Satz 2 B-VG ebenso wie des Art14 EMRK“ (Klasse 4, behoben). Das Zitat „am Geschlecht oder an der sexuellen Orientierung anknüpfende Differenzierung“ und „besonders schwerwiegende Gründe“ stimmen.
* **G258-259/2017:** „gleichgeschlechtliche Paare im Hinblick auf ihre sexuelle Orientierung“ stimmt; das Wort „schwerwiegend“ kommt dort nicht vor, der Kopf behauptet es auch nicht.
* **VwGH Ra 2017/10/0121 `.L02`:** „Das LMSVG 2006 enthält keine Rechtsgrundlage für die Verfallserklärung …“, am Ende „keine ausdrückliche Grundlage“; der neue Satz in `LMSVG/Verfolgung` ist gedeckt (jetzt mit „ausdrückliche“).
* **VwGH Ro 2015/16/0019 `.J02`** („Wetten unterliegen dem Gebührengesetz, wenn diese nicht dem Glücksspielgesetz unterliegen.“) und **2013/16/0239 `.X01`** (Sportwette „nicht vorwiegend vom Zufall“): wie im Kopf.

### (2) Verhaltenserhalt

* **SchOG:** 7 Herkünfte × erfolgreich 2 × 241 Fachlisten (3 Niveaus × 5 Noten) × 6 übrige Fächer × 2 nicht besuchte: **40 488 Eingaben**, je alle drei Wertungen. Ergebnis: `nein` weicht von alt in **0** Fällen ab; ohne Fach „Standard AHS“ mit Note 3 oder 4 weicht bei **keiner** Wertung etwas von alt ab; bei `ja` stimmt das Ergebnis mit alt überein, wenn man die betroffenen Fächer auf „Gut“ anhebt (0 Abweichungen); bei `offen` stimmt das Ergebnis mit der Spezifikation `.offen sicher names` überein (0 Abweichungen). Die Abweichung von alt ist bei `offen` und bei `ja` je **3 480** Eingaben, genau die Anzahl der erreichten Offen-Ausgänge. Die beabsichtigte Änderung stimmt exakt.
* **EMRK:** Alle 810 alten Anknüpfungen (12 genannte Merkmale plus 3 Werte von `sonstigerStatus`, je 54 Kombinationen der übrigen Eingaben) ergeben **identische** Ergebnisse (nach Entfernen der Namensraum-Präfixe). Die neue Anknüpfung `sexuelleOrientierung` weicht gegenüber dem alten `sonstigerStatus .offen` in 6 von 54 Kombinationen ab, alle bei Konventionsrecht und Differenzierung bejaht: Vergleichbarkeit ja und Rechtfertigung ja → `erlaubt .besondersSchwerwiegend` (alt `offen .status`); Vergleichbarkeit ja und Rechtfertigung nein → `verboten`; Vergleichbarkeit ja und Rechtfertigung offen → `offen .rechtfertigung`; Vergleichbarkeit offen (jede Rechtfertigung, 3 Kombinationen) → `offen .vergleichbarkeit` (alt `offen .status`). Die beiden letzten Gruppen standen nicht im Befund (Klasse 4, behoben).
* **GlBG:** Nur die Zeile `.sexuelleOrientierung` ist umgelenkt (`.sonstigerStatus .offen` → `.sexuelleOrientierung`); die übrigen Merkmale bleiben (siehe Mutant #2 unten).
* **KMG:** Die alten Funktionen sind laut `git diff -U0` unverändert (entfernt wurden nur Prosa- und Docstring-Zeilen); `prospektpflichtWertpapier` und `prospektpflichtWertpapierMitVO … .nein` verhalten sich gleich (Satz `mitVO_nein_wie_bisher`, `mitVO_sonst_wie_bisher`).
* **A (#655):** nur Prosa in Modulköpfen, kein Code.

### (3) Wertungsregel 3.2 und Spannungen 4.8

* **Voreinstellungen:** `standardAHSGenuegtJedePositive := .offen` und `befreitNachVO := .offen`: höchstens `.offen`, beide mit eigenem Offen-Ausgang (`Folge.offen jedenfalls jeNachLesart`, `Prospektpflicht.anlageDVorbehaltlichVO`). Kein Offen-Ausgang wird wie „zulässig“ oder „Pflicht“ behandelt: `mitVO_offen_nie_pflicht`, `wertpapier_nie_vorbehalt`; bei SchOG ist `Folge.offen` weder `berechtigt` noch `aufnahmspruefung…`. Ein feststehender Mangel schlägt Offen: Ein Defizitfach in „Standard“ oder ein „Nicht genügend“ ergibt `aufnahmspruefung`, auch wenn die Wertung offen ist (`jedenfalls`).
* **Art je Spannung (Auszug):**

  | Eintrag | Art | Bewertung |
  |---|---|---|
  | `VersG/Anzeige`, `StVO/Verkehrsfremd` | Einschränkung | in Ordnung; Klammerzusatz als **Modell:** |
  | `LMSVG/Verfolgung` Spannung 1 | Höchstgericht | in Ordnung (VwGH gegen Wortlaut) |
  | `LMSVG/Strafrahmen` Spannung 1 | Ergänzung | **Klasse 3**: der Eintrag nennt selbst keine Rechtsprechung |
  | `GebG/Wettgebuehr` Spannung 2 | Ergänzung | grenzwertig, Rechtsprechung vorhanden |
  | `SchOG/Uebertritt` (Standard AHS) | Materialien | **Klasse 3**: falsche Art, keine Rechtsprechung |
  | `EMRK/Diskriminierung`, `GlBG/Verfassung` (sexuelle Orientierung) | Ergänzung | in Ordnung (VfGH G230/2021) |

* **Die drei „Lesart“-Einträge** (`GSpG/Landesabgaben`, `AMPFG/Arbeitslosenversicherung`, `StVO/Strafen`) bleiben bewusst offen; die neue Warnung in `site/build.py` meldet genau diese drei.

### (4) Mutationstest

* **`SchOG/Uebertritt`** (29): 27 von 29 erkannt, 1 überlebt (äquivalent), 1 ungültig (nicht übersetzbar, nicht gewertet). Erkannt: beide Schwellen und Vergleichsrichtungen (`≤ 2` → `≤ 3`/`< 2`, `≤ 4` → `≤ 5`/`≤ 3`), `standardAHS` → `standard` oder `≠ none`, alle drei Wertungszweige (`ja`/`nein`/`offen`, je zwei Vertauschungen), `ausStand`-Argumente vertauscht und die Bedingung `offen.isEmpty` negiert, alle fünf Varianten der Randprüfung `k < 1 || 4 < k`, `faecherUeber 3` → 2/4, `nichtBesucht` weggelassen, der `faecherMit`-Filter, beide Voreinstellungen (`.nein`, `.ja`), `ahsFach` mit dem falschen Niveau.
  * **Überlebt (äquivalent):** `if offen.isEmpty then ausDefiziten sicher` → `ausDefiziten (sicher ++ offen)`: Im Zweig ist `offen` leer, das Ergebnis ist gleich; kein Fund.
  * **Ungültig:** das Weglassen von `++` vor dem Zeilenumbruch in `faecherMit … ++ faecherUeber 3 …` war nicht übersetzbar (Syntax); die gleiche Absicht deckt die Mutation „`nichtBesuchtWeiterfuehrend` weglassen“ (erkannt).
* **`EMRK/Diskriminierung`** (4): alle erkannt (`statusWertung` → `.offen`/`.nein`; `massstab` → `.ungeklaert`; `Verfeinert … => False`). Dass die letzte Mutation erkannt wird, ist wichtig, weil `pruefe_bestimmt_bleibt` sonst leer wäre.
* **`GlBG/Verfassung`** (3): 2 erkannt (`emrkAnknuepfung .sexuelleOrientierung` → `.sonstigerStatus .offen`/`.genannt .geschlecht`). **Überlebt:** `| .familienrechte | .ethnischeZugehoerigkeit | .alter => .sonstigerStatus .offen` → `… => .sexuelleOrientierung`. Die drei Merkmale werden damit strenger behandelt, ohne dass ein Satz oder Beispiel es bemerkt. Das ist **keine neue Zeile** der Änderung, aber der Satz `sexuelle_orientierung_emrk_streng` steht daneben und prüft nur die sexuelle Orientierung selbst. Klasse 4, Hinweis unten.
* **`KMG/Prospektpflicht`** (11): alle erkannt (vier Match-Zweige, beide Voreinstellungen, zwei Zusatzzweige, beide `≤`-Schwellen an 200 000 000 und 1 200 000 000 Cent beziehungsweise der Zwei-Millionen-Grenze).

### (5) Sätze, Beispiele, Satznamen

* `standardAHS_grenzen` prüft alle Noten bei beiden Niveaus und allen drei Wertungen (beide Seiten jeder Schwelle); `wertung_aendert_nur_standardAHS` ist nicht trivial (das Ergebnis ändert sich nur bei Fächern „Standard AHS“ mit Note 3 oder 4).
* Die KMG-Beispiele decken 199 999 999 / 200 000 000 / 1 200 000 000 Cent; `mitVO_vorbehalt_nur_bei_anlageD` und `mitVO_offen_nie_pflicht` sagen nicht mehr, als bewiesen ist.
* `sexuelle_orientierung_wie_genannt` sagt „wie ein genanntes Merkmal“ und beweist es (gleich wie `.genannt .geschlecht`); `sexuelle_orientierung_erlaubt_streng` deckt sieben Fälle.
* Bei den Namen gibt es **keinen** Fund.

### (6) `site/build.py`

`--check-only` läuft ohne Fehler und meldet **genau drei** Warnungen (die drei „Lesart“-Einträge, siehe oben). Die Warnung gilt nur dann, wenn die Art nicht aus `SPANNUNG_ARTEN` stammt oder nicht genau ein Schlüssel gefunden wird; keine Regression (kein Eintrag, der vorher zugeordnet war, ist jetzt unzugeordnet). Der Bau bricht nicht ab.

### (7) `site/module.md`, `site/code-ohne-api.txt`

Die neuen Satznamen (KMG `mitVO_offen_nie_pflicht`; SchOG `standardAHS_grenzen`, `wertung_aendert_nur_standardAHS`; EMRK `sexuelle_orientierung_wie_genannt`; GlBG `sexuelle_orientierung_emrk_streng`) stehen dort und sind echte API-Namen; die Zeile für `standardAHSGenuegtJedePositive` in `code-ohne-api.txt` ist plausibel (Parametername, keine Deklaration). `verify/check_links.sh`: OK (175 044 Einträge).

### (8) Sicherheit

Geändert sind nur die elf Lean-Dateien, `site/build.py`, `site/module.md`, `site/code-ohne-api.txt`; neu ist die Prüfdatei von Schritt 1. **Nichts** in `.github/`, `verify/`, `tools/` oder `lakefile.toml`. In den hinzugefügten Zeilen kein `sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `set_option`, `run_cmd`, `IO.`. Axiome laut `verify/Axioms.lean`: nur `propext`, `Classical.choice`, `Quot.sound` (190 546 Deklarationen).

## Funde

### Klasse 1: Wortlaut einer Norm falsch zitiert

Keiner.

### Klasse 2: Code falsch oder Beweis wertlos

Keiner. (Der Mutant, der überlebt, ist äquivalent oder betrifft eine unveränderte Zeile.)

### Klasse 3: Aussage falsch, unvollständig oder falsch zugeschrieben

1. **`SchOG/Uebertritt.lean`, Spannung „Genügt beim höheren Leistungsniveau „Standard AHS“ jede positive Note oder auch dort nur „Gut“?“: Art „Materialien“ ist falsch.** Nach `site/build.py` bedeutet „Materialien“: „Materialien und Rechtsprechung oder Wortlaut gehen auseinander“. Hier **bestätigen** die Materialien (ErläutRV 373 BlgNR XXVI. GP, Zu Z 31) den Wortlaut („nicht schlechter als Gut“ für beide Niveaus); die Abweichung liegt allein in der **Verwaltungspraxis** (Informationsblatt: „Standard AHS“ ohne Notenschwelle, keine Aufnahmsprüfung). Rechtsprechung dazu gibt es nicht, damit ist es nach 4.8 streng genommen keine „Spannung“, sondern eine Annahme (die Annahme 1 im selben Kopf enthält schon alles). **Nicht geändert** (die Art darf nicht außerhalb `SPANNUNG_ARTEN` gesetzt werden); Entscheidung für Harald, siehe unten.
2. **`LMSVG/Strafrahmen.lean`, Spannung 1 („Wiederholungsfall und Fahrlässigkeitsvermutung“): Art „Ergänzung“ widerspricht dem Eintrag.** Der Eintrag nennt als Rechtsprechung: „Zum Wiederholungsfall in § 90 LMSVG wurde kein Rechtssatz gefunden“, und der neue Satz spricht von einer Lücke, „eine ergänzende Rechtsprechung dazu wurde nicht gefunden“. Eine „Ergänzung“ nach 4.8 braucht ergänzende Rechtsprechung; ohne sie ist es eine Lücke im Wortlaut, die Annahme 2 desselben Kopfes bereits abdeckt. **Nicht geändert**; Entscheidung für Harald.
3. **`GebG/Wettgebuehr.lean`, Spannung 2: Art „Ergänzung“ grenzwertig.** Ro 2015/16/0019 sagt im Kern, was der Wortlaut sagt (Wetten unterliegen dem GebG, wenn sie nicht dem GSpG unterliegen), und ordnet die Sportwette zu; 2013/16/0239 nennt das Merkmal „nicht vorwiegend vom Zufall“. Das ergänzt die Zuordnung, es weicht nicht ab. Vertretbar, daher **nicht geändert**; der Autor hat den Punkt selbst gemeldet.

### Klasse 4: Kennzeichnung, Kleinigkeiten (behoben)

4. `GlBG/Verfassung.lean:33`: „wesentlichen Inhalt“ als Zitat → „ein wesentlicher Inhalt“ (der Rechtssatz sagt „ein wesentlicher Inhalt“; die Beugung ändert den Sinn: „der“ wesentliche Inhalt klingt ausschließlich).
5. `EMRK/Diskriminierung.lean`, Befund zu `sexuelle_orientierung_wie_genannt`: nannte nur zwei der sechs Eingaben, deren Ergebnis sich ändert; jetzt alle vier Gruppen (sechs Kombinationen), mit dem Hinweis, dass bei offener Rechtfertigung und offener Vergleichbarkeit nur die **Stufe** wechselt.
6. `SchOG/Uebertritt.lean`, Docstring `Folge.offen`: „Weder „berechtigt“ noch „Aufnahmsprüfung““ → präzisiert (bei nichtleerem `jedenfalls` steht die Aufnahmsprüfung als solche fest, offen ist nur ihr Umfang).
7. `SchOG/Uebertritt.lean`, Kopf: „aus dem Prüfbericht übernommen, nicht erneut gelesen“ → als im Review gelesen gekennzeichnet (Zu Z 34, wörtlich).
8. `LMSVG/Verfolgung.lean`: „keine Rechtsgrundlage“ → „keine (ausdrückliche) Rechtsgrundlage“ (der Rechtssatz schließt mit „keine ausdrückliche Grundlage“).
9. **Nicht behoben, Hinweis:** der Titel der GlBG-Spannung („… der VfGH verlangt für die sexuelle Orientierung aber „besonders schwerwiegende Gründe““) könnte „bei Art 14 EMRK“ nennen, damit er nicht für Art 7 B-VG gelesen wird; der Kopf sagt es im Text.
10. **Nicht behoben, Hinweis:** Der überlebende Mutant in `GlBG/Verfassung` (siehe Mutationstest) wäre mit einem Satz zu fangen: „Familienrechte, ethnische Zugehörigkeit und Alter bleiben `.sonstigerStatus .offen`“.
11. **Nicht behoben, Hinweis:** „Nicht genügend genügt in keiner Lesart“ ist eine Modellierungsentscheidung: Das Informationsblatt nennt für „Standard AHS“ keine Notenschwelle, die Wertung heißt aber ausdrücklich „jede positive“. Der Kopf sollte ausdrücklich sagen, dass diese Schwelle (positive Note) eine Annahme des Modells ist und nicht aus dem Blatt stammt.

## Gut gelöst

* **`Folge.offen jedenfalls jeNachLesart`:** Der Offen-Ausgang trennt, was feststeht, von dem, was von der Lesart abhängt. Ein Defizit in „Standard“ schlägt die Offenheit (3.2).
* **Die Vergleichsprüfung gegen die alte Fassung** ist exakt: Die Zahl der geänderten Ergebnisse (3 480) ist genau die Zahl der erreichten Offen-Ausgänge.
* **`prospektpflichtWertpapierMitVO`** lässt die alte Funktion unberührt und ergänzt nur einen zusätzlichen Eingang; die Sätze zeigen, dass die alte Rechtslage bei `.nein` und bei allen anderen Ausgängen erhalten bleibt.
* **Art 14 EMRK, sexuelle Orientierung:** Die Anknüpfung ist als eigener Konstruktor modelliert (statt als „genanntes Merkmal“ umgedeutet), der Rechtssatz ist wörtlich zitiert, und die Nicht-Entscheidung für Art 7 B-VG steht im Kopf (G258-259/2017 trägt es nicht).
* **Die Warnung in `site/build.py`** macht die offenen Art-Schlüssel sichtbar, ohne den Bau zu brechen.
* **`mia_uebertritt`** ist um den Fall `.ahsFach "Mathematik" .befriedigend` ergänzt; der Fall zeigt den Offen-Ausgang (`.offen ["Französisch"] ["Mathematik"]`).

## Hinweise für den Hauptagenten

* Für `#607` (Rasse/ethnische Herkunft bei Art 14 EMRK) gibt es einen VfGH-Beleg, der in der Prüfung von Schritt 1 nicht erwähnt ist: VfGH E2977/2021 (22. 6. 2022): „Ähnlich versteht der EGMR im Zusammenhang mit Art14 EMRK die ethnische Herkunft, wenn er davon ausgeht, dass „[d]iscrimination on account of, inter alia, a person's ethnic origin is a form of racial discrimination““. Es ist ein **VfGH-Beleg für die Wiedergabe des EGMR**, nicht das EGMR-Original (HUDOC ist nicht abrufbar).
* § 68 SchOG hat dieselbe Struktur wie § 40 Abs 3 und § 55 Abs 1a („Standard AHS“ oder „Standard“ nicht schlechter als „Gut“/„Befriedigend“); `Fach.niveau` ließe sich dort anschließen, falls § 68 einmal modelliert wird.
* Das Informationsblatt wurde nur für die Aussagen gelesen, die der Kopf zitiert (Zeilen zu „Standard AHS“, „Standard“, Fächer, Grundlage § 40 Abs 3); ob es zu § 40 Abs 2 etwas sagt, ist nicht geprüft.

## Issue-Kandidaten

### Vermischt die Wertung befreitNachVO die Tatfrage (liegt eine Befreiung nach Art 1 Abs 4 Prospekt-VO vor) mit der Rechtsfrage (beseitigt sie die Pflicht nach § 12 Abs 3 KMG)?

`prospektpflichtWertpapierMitVO` fragt mit einer einzigen Wertung, ob die Pflicht nach § 12 Abs 3 KMG wegen der Verordnung wegfällt. `Angebot` kennt aber schon die Tatfragen (`nurQualifizierte`, `nichtQualifizierteJeStaat`). Mit der Voreinstellung `offen` erscheint **auch ein Angebot an 1000 Kleinanleger** als `anlageDVorbehaltlichVO`, obwohl feststeht, dass keine Befreiung nach Art 1 Abs 4 in Betracht kommt. Ein feststehender Mangel schlägt aber Offen (3.2). Vorschlag: die Wertung aus den Tatfragen ableiten (oder `offen` nur, wenn eine Befreiung nach der Verordnung überhaupt in Betracht kommt) und die Rechtsfrage (Verhältnis von Abs 3 zur Verordnung) getrennt als Wertung führen.

### Soll Art 14 EMRK für „ethnische Herkunft“ die Anknüpfung auf Rasse umstellen (#607), gestützt auf VfGH E2977/2021?

Der VfGH gibt in E2977/2021 (22. 6. 2022) wieder, der EGMR verstehe die ethnische Herkunft als Form der Rassendiskriminierung. `Anknuepfung` führt die ethnische Zugehörigkeit weiterhin als `.sonstigerStatus .offen`. Vorschlag: den VfGH-Beleg als Quelle ins Kopfstück aufnehmen und prüfen, ob die Anknüpfung wie bei der sexuellen Orientierung eigenständig modelliert wird; die Wiedergabe des EGMR selbst ist über HUDOC zu prüfen (von hier nicht möglich).

### Wann genügt die sexuelle Orientierung allein dem strengen Maßstab nach Art 7 Abs 1 B-VG (nicht nur nach Art 14 EMRK)?

G230/2021 nennt für Art 7 B-VG „besonders schwerwiegende Gründe“ nur für „die nach dem Geschlecht und der sexuellen Orientierung differenzierende Regelung“, also gemeinsam; G258-259/2017 trägt es nicht. Das Modell lässt Art 7 B-VG bewusst unverändert (`bvgMerkmal = none`). Vorschlag: weiter beobachten; ein Rechtssatz, der die sexuelle Orientierung allein zu einem Merkmal des Satzes 2 macht, wäre der Anlass für eine neue Anknüpfung.

### Soll das Modell Informationsblätter und Erlässe als eigene Art von Eintrag („Erlass/Verwaltungspraxis“) führen (#189)?

Der Fall „Standard AHS“ zeigt: Eine Abweichung, die nur in der Verwaltungspraxis liegt, passt in keine der acht Arten. Siehe „Entscheidungen für Harald“.

### Soll ein Satz fangen, dass `emrkAnknuepfung` die anderen unbenannten Merkmale unverändert lässt (Mutant in `GlBG/Verfassung`)?

`emrkAnknuepfung .familienrechte | .ethnischeZugehoerigkeit | .alter => .sonstigerStatus .offen`: Die Umlenkung auf `.sexuelleOrientierung` überlebt den Mutationstest. Ein kleiner Satz (`familienrechte_alter_ethnie_unveraendert`) würde es fangen.

## Entscheidungen für Harald

1. **Art „Lesart“ für drei Einträge** (`GSpG/Landesabgaben`, `AMPFG/Arbeitslosenversicherung`, `StVO/Strafen`): Der Autor hat sie bewusst offen gelassen; `site/build.py` warnt jetzt bei jedem Bau. Du hast drei Wege: (a) eine neue Art „Lesart“ in `SPANNUNG_ARTEN` aufnehmen (die Bedeutung wäre: Das Gesetz lässt zwei Lesarten zu, Rechtsprechung dazu gibt es nicht); (b) die drei Einträge nach `## Annahmen` verschieben, wenn keine Rechtsprechung vorliegt (4.8: keine Spannung ohne Rechtsprechung); (c) die Warnung ertragen, bis Rechtsprechung gefunden ist. Empfehlung: (b) für Einträge ohne Rechtsprechung, (a) nur, wenn „Lesart“ ein eigener, dauerhafter Befundtyp sein soll. Dasselbe gilt für `LMSVG/Strafrahmen` Spannung 1 (Klasse 3 Nr. 2: „Ergänzung“ ohne Rechtsprechung).
2. **Art „Erlass/Verwaltungspraxis“** für #189 (Standard AHS): Die Abweichung liegt im Informationsblatt des BMBWF, nicht in Materialien oder Rechtsprechung. (a) eine neunte Art „Verwaltungspraxis“ in `SPANNUNG_ARTEN` (und in AGENTS.md 4.8), (b) den Eintrag nach `## Annahmen` (Annahme 1 enthält schon alles) verschieben, (c) „Materialien“ lassen (sachlich falsch). Empfehlung: (b), solange es nur diesen einen Fall gibt; (a), wenn weitere Erlass-Abweichungen kommen.
3. **Art „EGMR“** (#607, ethnische Herkunft = Rasse): Soll es eine eigene Art „EGMR“ geben (Rechtsprechung des Gerichtshofs, nicht eines nationalen Höchstgerichts)? Solange HUDOC von hier nicht abrufbar ist, bliebe jeder Eintrag mit dieser Art **ungeprüft**; Empfehlung: erst einführen, wenn ein Eintrag mit Originalbeleg vorliegt; bis dahin den VfGH-Beleg (E2977/2021) als Quelle nutzen.
4. **GebG-Eintrag** (Ergänzung bei Rechtssätzen, die den Wortlaut nur bestätigen): behalten oder auf eine „Annahme“ zurückstufen? Empfehlung: behalten, weil Ro 2015/16/0019 die Sportwette zuordnet; ändere es, wenn dir die Art „Ergänzung“ dafür zu weit gefasst ist.

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung (`$S/gate.sh`, `BEGRENZT_MAX=5G`), alles grün (**`GATE-OK`**):

* `lake build AustrianLawLean --wfail`: Build completed successfully (2 805 Jobs).
* `verify/check_sources.sh`: OK: Quellen.
* `lake env lean verify/Axioms.lean`: OK, 190 546 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK.
* `verify/check_links.sh`: OK, alle Verweise auf die API sind auflösbar (175 044 Einträge im Index).
* `site/build.py --check-only`: drei erwartete Warnungen (Art „Lesart“), kein Fehler.
* `git status`: geändert sind die elf Lean-Dateien, `site/build.py`, `site/code-ohne-api.txt`, `site/module.md` (die Review-Korrekturen betreffen nur Prosa in `EMRK/Diskriminierung.lean`, `GlBG/Verfassung.lean`, `LMSVG/Verfolgung.lean`, `SchOG/Uebertritt.lean`); neu: diese Datei, `reviews/2026-12-11-korrekturen-pruefung.md` und `paket/AP206R.json`. Nichts committet, nichts hinzugefügt (`git add`), nichts gepusht, keine Issues geschrieben.
