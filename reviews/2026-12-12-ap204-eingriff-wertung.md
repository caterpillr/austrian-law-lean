# Semantisches Review vom 12. Dezember 2026: AP 204 (Issue #572): `EMRK.Eingriff.Sachverhalt.eingriff` von `Bool` auf `Wertung`

Geprüft nach `AGENTS.md` (3.2, Kernlogik-Regeln, Unterpunkt „Schnittstelle für Offen-Ausgänge“) und `.agents/skills/semantische-pruefung/SKILL.md`; Maßstab in Gliederung und Strenge: `reviews/2026-12-11-ap209c8-wertungen.md`. Gegenstand sind die **uncommitteten** Änderungen auf `da19acd` (34 Dateien): `EMRK/Eingriff` (Feld `Sachverhalt.eingriff : Wertung`, Pflichtfeld ohne Voreinstellung; neue Stufe `Stufe.eingriff`, Ausgang `Ergebnis.offen .eingriff`; `pruefe`, `nichtGerechtfertigtFeststehend`, `Sachverhalt.Verfeinert`; neue Sätze `pruefeMitBool`, `pruefe_wie_bisher`, `eingriff_nein_keinEingriff`, `pruefe_eingriff_offen`, `eingriff_offen_schutzbereich_nein`, `eingriff_offen_nie_verletzt_nie_gerechtfertigt`, `eingriff_offen_entscheidet`, `pruefe_offen_exakt`, Hilfen `fuelleWertung`, `Sachverhalt.fuelle`), `EMRK/EingriffAblauf` samt `site/dot/emrk-eingriff.{dot,svg}`, 26 Aufruferdateien (Literale `.ja`, Adapter `Wertung.ofBool`), `site/befunde.md` (neuer Befund), `site/dot.md`, `site/module.md`. Bericht des Autors: `paket/AP204.md` (gitignoriert).

Im Arbeitsbaum geändert habe ich: `AustrianLawLean/EMRK/Eingriff.lean` (ein neues Beispiel für `nichtGerechtfertigtFeststehend` bei Schutzbereich `nein`; zwei Prosastellen bei G26/2025 und E2102/2025), `AustrianLawLean/EMRK/Freiheit.lean` (ein neues Beispiel), `AustrianLawLean/StPO/Durchsuchung.lean` und `AustrianLawLean/StPO/Sicherstellung.lean` (je ein Docstring), `site/befunde.md` (ein Satz im neuen Befund). **Keine Definition und kein Satz des Autors ist geändert.** Keine git- oder gh-Schreibaktion, kein Issue; `PLAN.md`, `AGENTS.md`, `CORRECTIONS.md`, `paket/`, `tools/` unberührt.

## Gesamturteil: committen: ja

**Das Verhalten bleibt bei `ja`/`nein` an jedem Aufrufer gleich, bei `offen` ist das Ergebnis die exakte Supervaluation der alten Fassung, und die Entscheidung des Autors (Schutzbereich `ja` und Eingriff `offen` ist `offen .eingriff`, auch bei feststehendem Mangel) ist rechtlich und formal richtig.** Es gibt **keinen Fund der Klasse 1 und keinen der Klasse 2.** Der Mutationstest (vom Autor nicht gemacht) tötet 68 von 69 nicht äquivalenten Mutationen sofort; die eine Überlebende (N05) war eine Lücke in den Beispielen, im Arbeitsbaum geschlossen. Nach der Ergänzung: **69 von 69 nicht äquivalenten getötet** (70 gültige Mutationen, eine äquivalent).

1. **Rechtslage (Klasse 1): kein Fund.** Siehe Prüfauftrag 1. Offen-Ausgänge heißen nie verletzt, gerechtfertigt oder zulässig; Feststehendes schlägt Offenes dort, wo es auch ohne den offenen Punkt feststeht.
2. **Verhalten (Klasse 2): kein Fund.** 10 935 Eingaben, 0 Abweichungen (siehe unten).
3. **Sätze (Klasse 3): kein Fund.** Alle neuen Sätze sagen, was ihre Namen und Docstrings sagen; keiner ist leer. Eine Lücke bei den Beispielen (nicht bei den Sätzen) ist behoben (Klasse 4 b).
4. **Klasse 4, im Arbeitsbaum behoben:** (a) Der Rechtssatz VfGH G26/2025 wurde im Modulkopf von `EMRK/Eingriff` als „Beleg dafür“ genannt, dass die Einordnung als Eingriff eine Rechtsfrage sei; das ist ein Schluss des Modells, nicht Inhalt des Rechtssatzes (der Eingriff folgt dort aus der Reichweite des Rechts auf Zugang zu Informationen; es geht um den Eingriff durch ein Gesetz). Jetzt als Schluss gekennzeichnet, im Kopf und im neuen Befund in `site/befunde.md`. (b) Lücke (vom Mutationstest gezeigt, N05): Kein Beispiel setzte bei `nichtGerechtfertigtFeststehend` den Schutzbereich auf `nein`; das Streichen des Terms `decide (s.schutzbereich = .nein)` überlebte (und hätte schon in der alten Fassung überlebt). Geschlossen durch ein Beispiel in `EMRK/Eingriff`. (c) Das Beispiel in `EMRK/Freiheit` („Anhaltung als Landstreicher“) ist durch `und` mit `nein` des PersFrBVG von der EMRK-Seite unabhängig; eine Mutation `eingriff := .nein` überlebt (äquivalent). Ein neues Beispiel zeigt die EMRK-Seite getrennt (`gerechtfertigt`, mit `.nein` `keinEingriff`). (d) Zwei Docstrings (`StPO/Durchsuchung.art8Sachverhalt`, `StPO/Sicherstellung.art8Sachverhalt`) nannten den Eingriff noch „Tatsache“; jetzt als Annahme `ja` ausgewiesen. (e) Der Rechtssatz E2102/2025 zeigt einen Eingriff, der an einer Tatfrage hängt (waren die Behältnisse auch für Privates bestimmt?) und an der Rechtsfrage der „legitimen Erwartungen der Privatheit“; die Prosa sagt das jetzt.
5. **Klasse 4, nicht behoben (Notiz, Issue-Kandidaten):** Die Bool-Brücken (acht Module) können keinen offenen Eingriff ausdrücken (a); `DSG.Beschraenkung.offenBeschraenkung` ist derselbe Ausgang wie `offen .eingriff` (b); die Begründung, `Monoton`/`Exakt` ließen sich nicht anschließen, ist nur zum Teil richtig (siehe Prüfauftrag 2; c). `PLAN.md` (AP 204) nennt noch „Voreinstellung `offen`“, entschieden wurde ein Pflichtfeld (Aufgabe des Hauptagenten).
6. **Mutationstest:** 70 gültige Mutationen an `pruefe`, `mangel?`, `erstOffen`, `nichtGerechtfertigtFeststehend`, `Sachverhalt.Verfeinert`, `fuelleWertung`, `Sachverhalt.fuelle`, `EingriffAblauf` und an allen 33 Aufruferstellen: **69 getötet, 1 äquivalent** (L04), nach meinen zwei Beispielen.

## Werkzeuge und Quellen

* **RIS:** Die API (`data.bka.gv.at`) lief bei der Prüfung in Zeitüberschreitungen (`tools/ris.py judikatur`, drei Versuche, ein Aufruf mit `curl` ebenso); die beiden Rechtssätze habe ich deshalb je einmal als HTML über die Dokumentseite (`https://www.ris.bka.gv.at/Dokument.wxe?Abfrage=Vfgh&Dokumentnummer=JFR_20251007_25G00026_01` und `…JFR_20260616_25E02102_01`) abgerufen und gegen den Text der Zitate geprüft. Keine weiteren Abfragen. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
* **Gelesen:** `AGENTS.md`, Referenzreview ap209c8, der volle Diff aller 34 Dateien (Aufrufer Zeile für Zeile, `git diff -U0`), `EMRK/Eingriff.lean` und `EMRK/EingriffAblauf.lean` ganz, `git show HEAD:AustrianLawLean/EMRK/Eingriff.lean`, `paket/AP204.md`.
* **Verhaltensvergleich:** eigener Lean-Treiber im Scratchpad (`scratchpad/ap204/Drv.lean`, **unabhängig vom Treiber des Autors**; die alte Datei aus `git show HEAD:` unter dem Namensraum `AustrianLawLean.AltEingriff`, das alte `Ziel` durch das neue ersetzt, damit dieselben Ziele verglichen werden).
* **Mutationstest:** Schattenkopien außerhalb des Arbeitsbaums (`scratchpad/m204/work_<id>`, Symlink-Overlay auf die gebauten `.olean`-Dateien; je Mutant das Modul und alle Abnehmer in Importreihenfolge mit `lean -M 3072 -o`, Arbeitsverzeichnis je Mutant gelöscht). Eine Ersetzung je Mutation (das Skript prüft die Eindeutigkeit der `old`-Zeichenfolge bzw. die Nummer des Vorkommens). Kontrolle: Die Identitätsmutation K00 baut ohne Fehler.
* **DOT:** `tools/dot_export.sh --pruefen`.
* **Gate:** siehe unten.

## Die Prüfaufträge

### (1) Verhaltenserhalt und Entscheidung des Autors

**Aufrufer, Zeile für Zeile (`git diff -U0`, 26 Dateien außerhalb von `Eingriff`/`EingriffAblauf`).** Alle 22 Literale `eingriff := true` sind `.ja`, kein `.nein` ist hinzugekommen und keines entfallen; die drei `with eingriff := false`-Beispiele (`EMRK/Religionsfreiheit`, die zwei in `EMRK/Eingriff`/`EingriffAblauf`) sind `.nein`; der Satz `StGG/Grundrechte.ohne_gesetz_verletzt` hat `h2 : s.eingriff = .ja` (vorher `= true`). Die neun Adapter nennen `Wertung.ofBool x` mit demselben Bool `x` wie vorher (`Wertung.ofBool true = ja`, `false = nein`, Definition in `Grundlagen/Wertung.lean`, Zeile 143); keiner ist vertauscht (`D01` bis `D09` im Mutationstest zeigen, dass die Umkehr bricht). Neue Beweisschritte in `BVG/Kinderrechte` und `DSG/Beschraenkung` (`Wertung.ofBool`, `eingriff_offen_entscheidet`) beweisen dieselben Aussagen wie vorher; kein Satz wurde schwächer. Kein Beispiel wurde durch eine leere oder triviale Aussage ersetzt: Im alten `Eingriff.lean` entfallen nur die Literale `true`/`false`, jedes Beispiel steht mit `.ja`/`.nein` wieder da (`git diff -U0`, nur die Zeilen mit `eingriff :=`); dazu kommen neue Beispiele. Weitere Eingriffsfelder (`Eingriffsfall.eingriff`, `Massnahme.beeintraechtigt`, `ImmanentSachverhalt.eingriff`, `BFAVG.Abwaegung.eingriff`) sind eigene `Bool`-Felder und unverändert.

**Treiber (`scratchpad/ap204/Drv.lean`).** Je Schema Art 8, Art 10, Art 11: alle 3^5 Wertungen (Schutzbereich, Eingriff, Grundlage, Zielverfolgung, Verhältnismäßigkeit) × 15 Ziele (keines und alle 14) = 10 935 Sachverhalte.

| Vergleich | Eingaben | Abweichungen |
| --- | --- | --- |
| Eingriff `ja`/`nein` gegen alt `true`/`false` (gleiche Ergebnisse, mit dem Grund einer Verletzung) | 7 290 | **0** |
| Eingriff `offen` gegen die Regel „alt `true` = alt `false` ⇒ dieses Ergebnis, sonst `offen .eingriff`“ | 3 645 | **0** (davon 1 215 mit `offen .eingriff`, je Schema 405, alle bei Schutzbereich `ja`) |
| **Volle Supervaluation:** das Ergebnis ist `offen` genau dann, wenn die alte Funktion über alle Vervollständigungen (jede offene Wertung `ja`/`nein`, der Eingriff `true`/`false`) mindestens zwei nach Absehen vom Grund verschiedene Ergebnisse liefert; sonst gleich dem einen Ergebnis | 10 935 | **0** (nie falsch, nie gröber als nötig) |

Die dritte Prüfung ist unabhängig von der Regel des Autors und prüft zugleich Monotonie, Bestimmtheit und Exaktheit des neuen `pruefe` gegen die alte Funktion. Der Grund einer Verletzung wird in der Supervaluation nicht verglichen (er kann bei Verfeinerung wechseln; dokumentiert).

**Entscheidung des Autors.** (i) Schutzbereich `nein` ⇒ `nichtBetroffen`, auch bei offenem Eingriff: richtig, denn bei `nein` gibt jede Verfeinerung `nichtBetroffen`; ein offener Eingriff ist dann kein Thema (`eingriff_offen_schutzbereich_nein`). (ii) Schutzbereich `offen` ⇒ `offen .schutzbereich` auch bei Eingriff `nein`: richtig, denn mit Schutzbereich `nein` ist es `nichtBetroffen`, mit `ja` `keinEingriff`; zwei verschiedene Ergebnisse. (iii) **Schutzbereich `ja` und Eingriff `offen` ⇒ `offen .eingriff`, auch bei feststehendem Mangel: richtig.** Ohne Eingriff ist das Ergebnis `keinEingriff` (die gesetzliche Grundlage fehlt nicht „für sich“, sie zählt nur beim Eingriff), mit Eingriff `verletzt` (bei feststehendem Mangel) oder gerechtfertigt bzw. offen an einer späteren Stufe; `keinEingriff` ist von jedem anderen Ausgang verschieden (`eingriff_offen_entscheidet`). Die Regel „feststehender Mangel schlägt Offenes“ (AGENTS 3.2) gilt dort, wo der Mangel unabhängig vom offenen Punkt feststeht; hier hängt der Mangel am Eingriff. Die Entscheidung ist dieselbe wie im DSG-Modul (AP 208, `offenBeschraenkung` auch bei fehlendem Gesetz). Das bestätigt der Treiber: In 1 215 Fällen mit Schutzbereich `ja` und Eingriff `offen` (davon 405 je Schema mit feststehendem Mangel oder ohne) gibt es immer zwei verschiedene Vervollständigungen. **Kein Fund.**

### (2) Schnittstelle

* **`pruefe_offen_exakt`:** Die Aussage ist nicht leer: Für jedes Ergebnis `offen st` gibt es zwei Verfeinerungen mit entschiedenen (`∀ st, … ≠ .offen st`), nicht nur im Grund verschiedenen Ergebnissen. Zusammen mit `pruefe_bestimmt_bleibt` gilt wirklich „offen genau dann, wenn zwei Verfeinerungen verschieden ausgehen (bis auf den Grund)“, wie der Docstring sagt. Der Treiber bestätigt das (dritte Zeile oben). Die Beweisgliederung (Schutzbereich offen / Eingriff offen / Rest) entspricht der festen Reihenfolge der Stufen.
* **`fuelleWertung`, `Sachverhalt.fuelle`:** Hilfsfunktionen für `pruefe_offen_exakt`; die Docstrings nennen das so. `fuelle_verfeinert` und `fuelleWertung_ne_offen` sind echte Hilfssätze (F01 bis F05 töten alle Verfälschungen: F01, F02 den Zweig `.offen`, F03 bis F05 das Streichen oder Ersetzen eines Feldes).
* **`Sachverhalt.Verfeinert`:** verlangt für den Eingriff `Wertung.Verfeinert` statt Gleichheit; V01 bis V04 (Gleichheit, `True`, Umkehr der Richtung, Ziel nicht gleich) brechen.
* **`pruefe_entschieden_nie_offen`:** neue Hypothese `eingriff ≠ offen` ist nötig (sonst falsch) und im Docstring genannt („auch der Eingriff“).
* **`pruefe_bestimmt_bleibt`:** Der Eingriff ist jetzt Teil von `Verfeinert`; der Docstring sagt „Das gilt auch für den Eingriff“. Ein Beispiel am Ende des Moduls zeigt den Satz an der Zielverfolgung.
* **Begründung, `Monoton`/`Exakt` ließen sich nicht anschließen (Ergebnis nicht flach):** **Zum Teil richtig.** Mit `Verfeinerbar.flach` geht es nicht: `Ergebnis` hat mehrere `offen`-Konstruktoren (`offen (stufe)`), und `verletzt (grund)` wechselt bei Verfeinerung. Man könnte aber eine eigene `Verfeinerbar`-Instanz für `Ergebnis` angeben (`Verfeinert a b := a ist offen ∨ GleichBisAufGrund a b`, `Entschieden := nicht offen`), mit der `Monoton` und `Exakt` gelten; verloren ginge nur `EntschiedenMaximal` und damit `WertungSchnittstelle.offen_gdw` (Verletzungen mit anderem Grund sind keine Gleichheit). Die direkten Sätze `pruefe_bestimmt_bleibt` und `pruefe_offen_exakt` sagen genau das aus und sind für die Rechtslage gleichwertig. Das Vorgehen entspricht `VGG.Mangel` und `UIG`; kein Fehler, Notiz (Kandidat c).
* **Leere oder triviale Sätze:** keine gefunden. `pruefe_wie_bisher` ist nicht tautologisch (P01 bis P13 töten jede Verdrehung von `pruefe`, die Aufrufer-Mutationen jede Verdrehung von ja/nein).

### (3) Rechtliche Aussagen

* **VfGH G26/2025** (Art 10, 7. 10. 2025): RIS-Dokumentnummer `JFR_20251007_25G00026_01`, Entscheidungsdatum 07.10.2025, ECLI `ECLI:AT:VFGH:2025:G26.2025`, Dokumenttyp Rechtssatz (Sammlungsnummer 20755): **stimmt**. Das Zitat „§21 Abs5 BilDokG 2020 greift in Art10 Abs1 EMRK ein, weil die Anordnung, dass eine Auskunft auf Grund eines Verbotes wie in §21 Abs5 BilDokG 2020 nicht zu erteilen ist, auch auf Fälle zur Anwendung kommt, in denen nach Art10 Abs1 EMRK ein Recht auf Zugang zu Informationen besteht.“ ist wörtlich im Rechtssatz enthalten. Die Folgerung des Autors („Beleg dafür, dass die Einordnung als Eingriff eine Rechtsfrage sei“) war zu stark und ist jetzt als Schluss des Modells gekennzeichnet (Klasse 4 a); der Rechtssatz betrifft einen Eingriff durch ein Gesetz (Art 140 B-VG), nicht das Handeln einer Behörde im Einzelfall.
* **VfGH E2102/2025** (Art 8, 16. 6. 2026): RIS-Dokumentnummer `JFR_20260616_25E02102_01`, Entscheidungsdatum 16.06.2026, ECLI `ECLI:AT:VFGH:2026:E2102.2025`, Rechtssatz: **stimmt**. Die Zitate „legitime Erwartungen der Privatheit haben können“, „(durchaus) einen Eingriff in das durch Art8 Abs1 EMRK gewährleistete Recht auf Achtung des Privatlebens darstellen“ und „inwieweit der Waffenschrank und der Spind der Revisionswerberin tatsächlich auch zur Aufbewahrung privater Gegenstände vorgesehen gewesen seien“ stehen wörtlich im Rechtssatz, in der Wiedergabe der Aussage des VwGH. **Nicht überinterpretiert:** Der Autor nennt die Stelle ausdrücklich eine Wiedergabe der Aussage des VwGH, ohne eigene Aussage des VfGH zum Eingriffsbegriff; der Rechtssatz selbst betrifft die Willkür beim Fristenlauf (Gleichheitsrecht, Leitsatz). Als Beleg für einen **noch offenen** Eingriff taugt die Stelle (der VwGH sagt „könnten“ und verweist die Klärung ans Verwaltungsgericht). Ich habe ergänzt, dass die offene Frage dort eine Tatfrage ist (Bestimmung der Behältnisse) und die Rechtsfrage die „legitimen Erwartungen der Privatheit“ (Klasse 4 e).
* **VfGH E3165/2025** (vorher im Kopf, unverändert): Wortlaut und ECLI stimmen mit dem Bestand überein (nicht neu abgefragt).
* **`site/befunde.md` (neuer Befund):** Die Aussagen folgen den Sätzen: offener Eingriff bei Schutzbereich `ja` ⇒ `offen` am Eingriff, auch bei fehlender Grundlage (`pruefe_eingriff_offen`, `eingriff_offen_nie_verletzt_nie_gerechtfertigt`, `eingriff_offen_entscheidet`); Schutzbereich `nein` ⇒ nicht betroffen; `ja`/`nein` wie früher (`pruefe_wie_bisher`). Der Satz zu G26/2025 ist berichtigt (Schluss gekennzeichnet). Die Annahme „kein allgemeiner Rechtssatz zum Eingriffsbegriff gefunden“ ist ehrlich und trifft für die zwei geprüften Dokumente zu; der Autor nennt die Abfragen (`ris.py judikatur "EMRK Art8"` und `"EMRK Art10" --gericht Vfgh --anzahl 20 --text`), ich konnte sie wegen der Zeitüberschreitung der API nicht wiederholen.
* **`site/module.md`:** Zeile `EMRK/Eingriff.lean` nennt die neuen Hauptsätze und die drei Rechtssätze; Zeile `EMRK/EingriffAblauf.lean` „elf Endknoten“. Beides stimmt mit dem Code überein (`diagramm_zaehlen`: 15 Knoten, 11 Endknoten, 14 Kanten, 35 Zeilen).
* **`site/dot.md`:** „elf Endknoten“, Bildbeschreibung geändert; stimmt.

### (4) Mutationstest

**70 gültige Mutationen** (eine Ersetzung je Mutation; K00 ist die Identitätsmutation als Kontrolle).

| Gruppe | Mutationen | getötet | überlebt |
| --- | --- | --- | --- |
| `pruefe`: `nein`/`offen` vertauscht (P01), `offen` als `.offen .schutzbereich` (P02), als `keinEingriff` (P03), wie `ja` (P04), `nein`/`offen` beide `keinEingriff` (P05), `nein` als `nichtBetroffen` (P06); Schutzbereich `nein` als `keinEingriff` (P07), `offen` als `nichtBetroffen` (P08); Reihenfolge Eingriff vor Schutzbereich (P09, P10); offener Eingriff mit Mangel `verletzt` (P11); `ja`-Zweig ohne Mangel und ohne offene Stufe `keinEingriff` (P12), Mangel als `offen .eingriff` (P13) | P01 bis P13 | 13 | 0 |
| `mangel?`, `erstOffen` (Bedingungen verschoben, Reihenfolge, Stufe gestrichen) | M01 bis M06 | 6 | 0 |
| `nichtGerechtfertigtFeststehend` (Eingriff `offen` statt `nein`, Term gestrichen, `≠ .ja`, Verknüpfung, Schutzbereich gestrichen) | N01 bis N05 | 5 | 0 (N05 überlebte auf der Fassung des Autors; nach meinem Beispiel getötet) |
| `Sachverhalt.Verfeinert` (Eingriff Gleichheit, `True`, Richtung umgekehrt; Ziel nicht gleich) | V01 bis V04 | 4 | 0 |
| `fuelleWertung`, `Sachverhalt.fuelle` | F01 bis F05 | 5 | 0 |
| `EingriffAblauf` (Knoten, `pfad`, `belege`) | A01 bis A04 | 4 | 0 |
| Aufrufer mit `eingriff := .ja` zu `.nein` (alle 22 Stellen in 18 Dateien), das Beispiel in `EMRK/Religionsfreiheit` (`.nein` zu `.ja`), mein neues Beispiel in `EMRK/Freiheit` | L01 bis L22, R01, L04b | 23 | 1 (L04, äquivalent) |
| Aufrufer mit `Wertung.ofBool` umgekehrt (acht Dateien, neun Stellen) | D01 bis D09 | 9 | 0 |
| **Summe** | | **69** | **1** |

* **N05 (Lücke, behoben):** `nichtGerechtfertigtFeststehend` ohne den Term `decide (s.schutzbereich = .nein)` überlebte, weil kein Beispiel und kein Satz einen Sachverhalt mit Schutzbereich `nein` und sonst lauter `ja` für diese Funktion hatte (`feststehend_nie_gerechtfertigt` verlangt nur die Richtung „wahr ⇒ nicht gerechtfertigt“, die ein kleineres `true` nicht verletzt). Neues Beispiel in `EMRK/Eingriff` (Schutzbereich `nein`, auch mit offenem Eingriff: `true`; offener Eingriff ohne Mangel: `false`). Nach der Ergänzung getötet.
* **L04 (äquivalent):** `EMRK/Freiheit`, Beispiel „Anhaltung als Landstreicher“: `beideMassstaebe (.unzulaessig .grund) X = .nein` gilt für jedes `X` (`und` mit `nein`); die Mutation kann das Beispiel nicht brechen. Die Lücke (die EMRK-Seite des Beispiels wird nicht geprüft) ist durch ein neues Beispiel geschlossen, dessen Mutation `L04b` getötet ist (`gerechtfertigt` bei `.ja`, `keinEingriff` bei `.nein`).
* **Technischer Hinweis:** Die meisten Mutationen in `EMRK/Eingriff` scheitern an den Beweisen (`unsolved goals`, `split failed`), nicht an `decide`-Beispielen; das ist ein Kill durch einen Satz, der die Aussage trägt. A04 (ein Sachverhalt aus `belege` gestrichen) wird durch `endknoten_erreichbar` getötet, A01 bis A03 durch `pfad_endet_im_ergebnis`.
* **Axiome:** `verify/Axioms.lean` ganz (siehe Gate); keine Aufrufe von `native_decide`.

### (5) DOT

`tools/dot_export.sh --pruefen`: OK. Der Knoten `offenEingriff` (gelb, Endknoten „offen: Eingriff“) hängt mit der Kante „offen“ am Entscheidungsknoten `eingriff` neben „nein“ (`keinEingriff`) und „ja“ (`mangel`); das gibt den Fallunterschied von `pruefe` und `pfad` wieder, und es gibt keine Kante von `offenStufe` dorthin (`erstOffen_ne_frueh`). Das SVG enthält den Knoten (`grep` 4 Treffer, 30 Titel). Plausibel.

## Offen, ohne Folgen für den Commit

* **`PLAN.md`:** Der Eintrag zu AP 204 nennt noch „Voreinstellung `offen`“; entschieden wurde ein Pflichtfeld ohne Voreinstellung (Auftrag, Docstring des Feldes). Der Hauptagent hakt AP 204 ab und korrigiert das.
* **Beispiele der Fälle (Punkt 3 des Autors):** Ich habe keinen Fall gefunden, in dem `.ja` streitig wäre. `Faelle/Versammlung` modelliert die **förmliche Untersagung** („Die Untersagung ist der Eingriff“), die nach VfGH E3165/2025 jedenfalls ein Eingriff ist; das „intentionale Verunmöglichen“ ist dort nicht der Fall. Bei den übrigen Aufrufern (Bannmeile: Bestrafung, Plakatierungsverbot: Verbot, Durchsuchung, Sicherstellung, Rückkehrentscheidung, Vereinsauflösung, Strafurteil) ist der Eingriff unstreitig. Kein Issue; ein `offen` würde nur ein Beispiel auf einen anderen Fall verlagern.
* **PLAN und CORRECTIONS:** nicht nachgezogen (Aufgabe des Hauptagenten).

## Issue-Kandidaten

### Sollen die Bool-Brücken auf `EMRK.Eingriff.Sachverhalt` den Eingriff als `Wertung` führen?

**Frage.** Acht Module reichen den Eingriff als `Bool` über `Wertung.ofBool` weiter: `EMRK/Schutzgueter` (`Lebensbereich.sachverhalt`), `EMRK/Religionsfreiheit` (`sachverhalt`), `StGG/Glaube` (`sachverhaltStGG`), `StGG/Eigentum` (`Eingriffsfall.eingriff`), `StGG/Erwerbsfreiheit` (`Fall.eingriff`), `StGG/Freizuegigkeit` (`Fall.eingriff`), `BVG/Kinderrechte` (`Massnahme.beeintraechtigt`) und `DSG/Beschraenkung` (`sachverhalt l eingriff`). Über diese Brücken ist ein offener Eingriff nicht sagbar; die Schablone kann ihn seit AP 204. Sollen die Felder zu `Wertung` werden (mit Aufrufern in Fragen, Fällen und Praxisfällen)? Für `Massnahme.beeintraechtigt` (Kinderrechte) und `Eingriffsfall.eingriff` (Eigentum: „Eingriff“ ist dort Rechtsbegriff, etwa Eigentumsbeschränkung gegen Enteignung) liegt die Einordnung als Rechtsfrage am nächsten; schon `reviews/2026-12-11-ap195b.md` (Fund 16) hat das für `beeintraechtigt` notiert.

**Beispiel.** Ob eine Betretungsverbotsverordnung in das Eigentum eingreift, ist nach der Rechtsprechung des VfGH Rechtsfrage; `Eingriffsfall.eingriff := true` oder `false` ist die einzige Wahl, ein `offen` ist nicht ausdrückbar (der Aufrufer hat gleichwohl nie ein stilles `ja`).

**Datei und Deklaration.** `AustrianLawLean/StGG/Eigentum.lean` (`Eingriffsfall.eingriff`, `Eingriffsfall.sachverhalt`) und die sieben weiteren genannten Stellen.

**Was das Modell annimmt.** Dass der Aufrufer `ja` oder `nein` weiß (Annahme des Aufrufers, an den Beispielen genannt). Im RIS: keine Abfrage nötig (Modellfrage).

### Soll `DSG.Beschraenkung.Ergebnis.offenBeschraenkung` im Ausgang `offen .eingriff` der Schablone aufgehen?

**Frage.** `offenBeschraenkung` ist genau der Ausgang `offen .eingriff` bei bejahtem Schutzbereich (`offenBeschraenkung_gdw`); die Schablone hat seit AP 204 die Stufe `eingriff`. Das DSG-Modul könnte `l.istBeschraenkung` unmittelbar als `Wertung` an `sachverhalt` geben und das Sonderergebnis (mit `Ergebnis`, `ofSchablone` und Aufrufern in UIG, LFG und Faelle) abschaffen. Soll es das tun, oder behält es den eigenen Ausgang (lesbarer: „offene Beschränkung“ statt „offener Eingriff“)?

**Beispiel.** `beschraenkung { zustimmung := .offen, schutzwuerdigesInteresse := .ja, … }` ist `offenBeschraenkung`; über die Schablone wäre es `offen .eingriff`. In beiden Fällen weder verletzt noch gerechtfertigt.

**Datei und Deklaration.** `AustrianLawLean/DSG/Beschraenkung.lean` (`Ergebnis.offenBeschraenkung`, `beschraenkung`, `offenBeschraenkung_gdw`, `beschraenkung_exakt`); `Ergebnis.offen .eingriff` ist dort heute unerreichbar (die Schablone bekommt nur `ja` oder `nein`).

**Was das Modell annimmt.** Dass eine offene Zustimmung die Frage nach der Beschränkung offen lässt (AP 208). Im RIS: keine Abfrage nötig (Modellfrage).

### Soll für `EMRK.Eingriff.pruefe` eine `Verfeinerbar`-Instanz auf `Ergebnis` die Sätze `Monoton` und `Exakt` der Schnittstelle liefern?

**Frage.** `pruefe_bestimmt_bleibt` und `pruefe_offen_exakt` sagen unmittelbar das aus, was `Monoton` und `Exakt` aus `Grundlagen.WertungSchnittstelle` sagen; angeschlossen sind sie nicht, weil `Ergebnis` nicht flach ist (mehrere Offen-Ausgänge, wechselnder Grund einer Verletzung). Eine eigene Instanz (`Verfeinert a b := a ist offen ∨ GleichBisAufGrund a b`) würde beide Sätze liefern; verloren ginge `offen_gdw`, weil verschiedene Gründe keine Gleichheit sind. Lohnt das? Dasselbe Muster haben `VGG.Mangel` und `UIG`.

**Beispiel.** `Monoton (pruefe art8)` für `s.Verfeinert s'` und `Exakt (pruefe art8)` statt der zwei Einzelsätze, damit `Exakt.entscheide`-Kombinatoren auf `pruefe` anwendbar werden.

**Datei und Deklaration.** `AustrianLawLean/EMRK/Eingriff.lean` (`pruefe_bestimmt_bleibt`, `pruefe_offen_exakt`, `Sachverhalt.Verfeinert`, `Ergebnis.GleichBisAufGrund`).

**Was das Modell annimmt.** Dass die direkten Sätze genügen (Docstrings). Im RIS: keine Abfrage nötig (Modellfrage, Nutzen gering).

## CORRECTIONS.md-Kandidat

Zeile für die Tabelle „Korrigierte Modellfehler und geschärfte Lesarten“ (inhaltliche Änderung an einem veröffentlichten Modell: ein offener Eingriff war nicht sagbar, die Stufe fehlte):

| 12. 12. 2026 | Grundrechtsschablone `EMRK/Eingriff` (Art 8, 10, 11 EMRK; AP 204, Issue #572) mit Aufrufern in StGG, DSG, BVG, VersG, AsylG, StPO, Fällen und Praxisfällen | `Sachverhalt.eingriff : Bool` (Pflichtfeld): Ob ein Verhalten der Behörde als Eingriff zählt, konnte nur `true` oder `false` heißen, obwohl die Einordnung (VfGH E3165/2025: auch das intentionale Verunmöglichen einer Versammlung; VfGH G26/2025, E2102/2025: der Eingriff hängt an der Reichweite des Schutzbereichs und an noch festzustellenden Umständen) eine Rechtsfrage sein kann; jeder Aufrufer musste still entscheiden. | `eingriff : Wertung` (Pflichtfeld ohne Voreinstellung), neue Stufe und Ausgang `Ergebnis.offen .eingriff`: Schutzbereich `ja` und Eingriff `offen` ist `offen .eingriff`, auch bei feststehendem Mangel (ohne Eingriff `keinEingriff`, mit Eingriff `verletzt`); Schutzbereich `nein` ist `nichtBetroffen`, gleich wie es um den Eingriff steht. Bei `ja` und `nein` beim Eingriff unverändert (`pruefe_wie_bisher`; 7 290 verglichene Sachverhalte aus Art 8, 10, 11, 0 Abweichungen), bei `offen` die Supervaluation der alten Fassung (10 935 Sachverhalte, 0 Abweichungen); Monotonie (`pruefe_bestimmt_bleibt`) und Exaktheit (`pruefe_offen_exakt`) bewiesen. Aufrufer setzen `.ja` statt `true` (Bool-Brücken über `Wertung.ofBool`). | AP 204 (Commit nach dem Merge), `reviews/2026-12-12-ap204-eingriff-wertung.md` |

## Gate

Von mir gelaufen, nach allen meinen Änderungen, im echten Baum:

* `tools/begrenzt.sh lake build AustrianLawLean --wfail` (`BEGRENZT_MAX=5G`): **grün** (2863 Jobs).
* `verify/check_sources.sh`: **OK: Quellen** (Kernlogik: 1477 Bool-Voreinstellungen in 270 Dateien, Bestand 1477, 0 harte Verstöße, 1 Warnung in `KMG/Prospektverfahren`, nicht aus diesem Paket).
* `lake env lean verify/Axioms.lean` (über `tools/begrenzt.sh`): **OK**, 197 006 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: **OK** (19 Tests).
* `verify/check_links.sh`: **OK**, alle Verweise auf die API auflösbar (178 847 Einträge).
* `python3 verify/kernlogik.py`: 1477 (Bestand 1477), 0 harte Verstöße, 1 Warnung (alt).
* `tools/dot_export.sh --pruefen`: **OK**.
* Die Arbeitsverzeichnisse der Mutanten sind gelöscht; keine eigenen Prozesse übrig.
