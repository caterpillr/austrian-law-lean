# Semantisches Review vom 10. Dezember 2026: PR #523 (pzauner), UIG-Wertungsfelder auf `Grundlagen.Wertung.Wertung` umgestellt (AP 177, Folgearbeit)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitte 3 und 4); Muster: `reviews/2026-12-10-ap177.md` (die eigene Umstellung) und `reviews/2026-12-10-pr490-uig-vertiefung.md` (Review der Vorlage der UIG-Module). Gegenstand: Branch `pr523` (Commit `fc6a068` von pzauner, Merge `6e11dc7` mit `main`), lokal; `git diff main...pr523` und `git diff main pr523` zeigen dieselben **sieben Dateien**: `UIG/Begriff.lean`, `UIG/Schranken.lean`, `UIG/Zugang.lean`, `UIG/Verfahren.lean`, `Fragen/Umweltinformation.lean`, `Faelle/UmweltinformationVergleich.lean`, `site/module.md` (2293 Zeilen dazu, 664 weg). Keine weitere Datei, nichts in `paket/`, kein `sorry`, kein neues Axiom, kein `native_decide` in der Bibliothek.

Die Funde sind im Arbeitsbaum behoben, soweit sie sich in der Sache klären ließen (geändert wurden nur `Schranken.lean`, `Zugang.lean` und `Faelle/UmweltinformationVergleich.lean`; keine git- oder gh-Aktion). Was offen bleibt, steht unter „Issue-Kandidaten“ und „Hinweise“.

## Gesamturteil: übernehmen mit kleinen Korrekturen

Der Verhaltenserhalt ist belegt. Für alle Eingaben mit entschiedenen Werten rechnet jede umgestellte Funktion wie auf `main`, **mit genau einer Ausnahme**, die der PR selbst ausweist (`kostenPruefung` bei 0 Cent) und die vom Wortlaut des § 5 Abs 5 UIG gedeckt ist (Prüfauftrag a). Wo die Eingabe offen ist, liefert das Modell überall einen eigenen Offen-Ausgang, nie „zulässig“, „frei“ oder „Mitteilung“. Mängel: eine Funktion (`pruefeDatenschutzNebenUIG`) hat zwei Eingaben als `Option` behalten, deren `none` still „keine Kerndaten“ und „kein Personenbezug“ heißt; ein Satzname verspricht mehr als der Satz beweist; im Fall fehlte eine entschiedene Wertung in der Prosa; die Beschreibung des PR stimmt in vier Punkten nicht.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 6 (davon 3 die PR-Beschreibung, 3 Hinweise ohne Änderung).

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen** (alle sieben), je Funktion alt (`git show main:<Datei>`) gegen neu.
* **Alt gegen neu, maschinell** (Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/e163aa53-4417-4bc8-8127-744386851da4/scratchpad/`, nichts im Repo): die vier Dateien von `main` wurden unter dem Namensraum `AustrianLawLean.Alt.UIG` (Modul `Alt.UIG.*`) übersetzt und in einer Vergleichsdatei (`cmp/Cmp.lean`, `lake env lean`, `#eval`) gegen die neuen Funktionen gelegt. Die Eingaben haben ausschließlich entschiedene Werte (`true`/`false` gegen `ja`/`nein`, `none`/`some k` gegen `.keine`/`.kern k`); verglichen wird das Ergebnis als Zeichenfolge der `Repr`-Ausgabe (neue Offen-Ausgänge würden als Abweichung erscheinen). Abdeckung:

  | Funktion | Kombinationen | Abweichungen |
  |---|---|---|
  | `Begriff.istUmweltinformation` (Form, 7 Kategorien, Wertung, Kompetenz; alle) | 56 | 0 |
  | `Begriff.informationspflichtig` (alle Stellenarten, 3456 `PrivatStelle`, beide Kompetenzen) | 3466 | 0 |
  | `Begriff.kontrolle` (3456 `PrivatStelle`) | 1728 | 0 |
  | `Begriff.bewertungVerwaltungsakt` (alle 11 Anfragen, beide Formwerte) | 22 | 0 |
  | `Abs1.erfuellt`, `Abs1.aussonderbar` (alle 16) | 32 | 0 |
  | `Geschaeftsgeheimnis.schutzwuerdig` (alle 16) | 16 | 0 |
  | `Abs2.grundVorhanden` (alle 1536 Kombinationen, mal 2 für `nurZpoUnerlangbar`) | 3072 | 0 |
  | `pruefeSchranken` (6 Kerndatenlagen, 16 Abs-1-, 1536 Abs-2-Lagen, 2 Abwägungen; **vollständig**) | 294 912 | 0 |
  | `pruefeMitAussonderung` (6 × 16 × 192 Abs-2-Lagen × 2 × 8 Teilbarkeiten) | 294 912 | 0 |
  | `pruefeInterneMitteilung` (alle Bool- und `Option`-Kombinationen; für das alte Sammelfeld alle gleichwertigen neuen Belegungen) | 480 | 0 |
  | `pruefeDatenschutzNebenUIG` (6 Kern, 5 Daten, 256 Eingriffe, 2 Abwägungen; auch nach meiner Änderung) | 15 360 | 0 |
  | `betroffenenBeteiligung`, `verfuegbar` | 4 + 4 | 0 |
  | `verlaengerungWirksam`, `geltendeFristEnde` (beide Lesarten, 6 Einlangen, beide Wertungen, Verständigung `none` und neun Tage um die Grenze) | 240 | 0 |
  | `pruefeBereitstellungsKosten` | 192 | 0 |
  | `kostenPruefung` (Betrag 0, 1, 500, 5000 × Verordnung × `angemessen`; Publikation und Bereitstellung) | 32 | **4** (siehe unten) |
  | `entscheide` (10 Stellen, 24 Gegenstände, 4 Verfügbarkeiten, 300 Schrankenlagen, 4 Formen, `unklar`, `andereStelleBekannt`; **Stichprobe**) | 4 608 000 | 0 |
  | `entscheideMitAussonderung` (Stichprobe) | 1 382 400 | 0 |
  | `pruefeVerhaeltnisUigIfg`, `ifgGesperrtNachLesart` (Stichprobe) | 5 760 | 0 |

  Zusammen rund 6,6 Millionen Vergleiche. Die vier Abweichungen sind alle dieselbe Verhaltensänderung: `kostenPruefung` bei `betragCent = 0` und `angemessen = false`, Publikation wie Bereitstellung (mit und ohne Verordnung): alt `unzulaessig`, neu `kostenlos`. Nicht vollständig erschöpft sind nur `entscheide`, `entscheideMitAussonderung` und `pruefeVerhaeltnisUigIfg` (Stichproben von Stelle, Gegenstand und Schrankenlage, die je Stufe jeden Zweig treffen; ihre Stufen rufen die vollständig geprüften Teilfunktionen auf). Die übrigen Definitionen von `Zugang` und `Verfahren` (Fristen, Rechtsschutz, Weiterleitung) stehen nicht im Diff.
* **Normtexte** (`tools/ris.py`): UIG § 5 (Abs 1 bis 6) und § 7 im Wortlaut gelesen; die Paragrafen 1 bis 9a waren Gegenstand des Reviews zu #490 und sind in diesem PR inhaltlich nicht neu gefasst. Stichprobe Rechtsprechung: VwGH Ra 2020/07/0065 (neu als Begründung im Fall zitiert) stimmt mit dem Rechtsprechungsabschnitt in `Schranken.lean`; eine Abfrage `UIG §5` (VwGH, Rechtssätze) fand kein „tunlich“ und kein „mündlich“ (Issue-Kandidat 1).
* **PR-Beschreibung** (`pull_request_read`, nur lesend): Abgleich in „(f) Beschreibung“.
* **Code-Namen** in den hinzugefügten Zeilen (384 Ausdrücke in Code-Schrift): alle Bestandteile kommen in der Bibliothek vor; `verify/check_links.sh` löst alle Verweise auf (siehe Gate).
* **Gate** (nach den Korrekturen): `lake build AustrianLawLean --wfail`, `verify/check_sources.sh`, `lake env lean verify/Axioms.lean`, `verify/check_links.sh`, `python3 verify/test_ris.py`: Ergebnisse am Ende.

## Die Prüfaufträge

### (a) Verhaltenserhalt und `kostenPruefung` bei 0 Cent

* **Erhalt:** belegt (Tabelle oben). Die Umbauten, die das Verhalten nicht ändern, sind: `Option KernKategorie` gegen `KernDatenLage` (`none` gegen `.keine`), `Option Datum` gegen `PersonenDatenLage` (`none` gegen `.keine`), `Bool` gegen `BegehrenForm` (`true` gegen `.schriftlich` oder `.muendlich .ja`, `false` gegen `.formmangel` oder `.muendlich .nein`), `Nat` gegen `Option Nat` (`o` gegen `some o`), das Sammelfeld `vorEingangOeffentlichOderBereitzustellen` gegen zwei Felder (Kleene-`oder` aus Tatsache und Wertung), die Prüfketten als verschachteltes `match` in derselben Reihenfolge der Stufen.
* **Die dokumentierte Verhaltensänderung:** `kostenPruefung` (`Zugang.lean:687`) prüft jetzt `betragCent = 0` vor der Wertung `angemessen`. Vorher: `publikation c ang` ergab bei `ang = false` immer `unzulaessig` (auch bei `c = 0`), `bereitstellung c vo ang` ebenso. Neu: bei 0 Cent immer `kostenlos`. **Gedeckt vom Wortlaut:** § 5 Abs 5 Satz 4 UIG sagt: „Kaufpreise, Schutzgebühren und Kostenersätze … dürfen jedoch eine angemessene Höhe nicht überschreiten.“ Die Schranke betrifft die **Höhe**; ein Betrag von 0 überschreitet keine Obergrenze, und Satz 1 und 2 regeln nur Entgelte. Das frühere `unzulaessig` bei 0 Cent war ein Artefakt: `angemessen` war ein vom Betrag unabhängiges `Bool`, sodass „0 Cent, nicht angemessen“ ausdrückbar war, was keine Rechtsaussage sein kann („eine Forderung von nichts ist unzulässig“). Die Änderung ist also keine neue Rechtsaussage, sondern entfernt eine unsinnige. Sie gleicht außerdem `kostenPruefung` an `pruefeBereitstellungsKosten` an (dort steht `betragCent = 0 → kostenlos` schon an erster Stelle; die Obergrenze wird danach geprüft). Docstring von `kostenPruefung` und der neue Satz `kostenPruefung_bestimmt_bleibt` halten die Änderung fest; die Beschreibung des PR nennt sie falsch (siehe (f)). Ich habe sie zusätzlich in einem Beispiel mit dem allgemeinen Satz festgehalten (Fund 2).
* **Offene Wertungen:** wo die Eingabe nicht entschieden ist, ändert sich der Ausgang bewusst (vorher stillschweigend `false`/`none`, jetzt der Offen-Ausgang). Dazu gehört, dass `{}` bei `Begehren`, `SchrankenLage`, `Abs1`, `Abs2`, `Teilbarkeit`, `SubsidiaritaetLage` und `Gegenstand` jetzt nichts entscheidet (alle Voreinstellungen `.offen` oder `none`; kein `.ja`, kein `.nein`, kein `:= true` bei einer Wertung, per `grep` geprüft).

### (b) Wertungen

* **Typen und Voreinstellungen:** jede Wertung (Gegenstand, Stelle, Schranken, Abs 1 und 2, Geschäftsgeheimnis, Teilbarkeit, Subsidiarität, Kosten, Fristen, Form) ist `Wertung`, `KernDatenLage`, `PersonenDatenLage`, `BegehrenForm` oder `Option Nat`; Voreinstellung höchstens `.offen` beziehungsweise `none`; wo keine steht (`umweltOeffentlicheAufgabe`, `uebermittlungsanspruch`, `tunlich`, `angemessen`, `umfangOderKomplexitaet`, `abs4Ueberwiegt`, `auswirkungNichtNurHypothetisch`), muss der Aufrufer wählen.
* **`Option Nat := none`** (`BereitstellungsKosten.angemesseneObergrenzeCent`): `none` heißt „keine Grenze festgelegt“ und liefert `KostenBeurteilung.offenAngemessenheit`, nie `zulaessigCent`; richtig. `verordnungTarifCent : Option Nat := none` war schon da und heißt „keine Verordnung gefunden“ (`offenOhneVerordnung`).
* **`KernDatenLage` und `PersonenDatenLage`:** drei Zustände (`offen`, `keine`, `kern k`/`betroffen d`), `.offen` ist Voreinstellung. `pruefeSchranken` rechnet dabei richtig: bei offener Kerndatenlage und einem möglichen Abs-2-Grund `offenSchranken`, nur dann `frei`, wenn Abs 2 sicher nicht greift (alle 294 912 Fälle mit entschiedener Kerndatenlage stimmen mit `main` überein; die Fälle mit `.offen` sind nach Kleene hergeleitet und durch `pruefeSchranken_mono` abgesichert). **Mangel:** `pruefeDatenschutzNebenUIG` nahm weiter `kern : Option KernKategorie` und `datum : Option Datum`, also dasselbe, was an den Feldern abgeschafft wurde: `none` hieß dort still „keine Kerndaten“ und „kein Personenbezug“ (Fund 1, behoben).
* **`BegehrenForm`:** `schriftlich`, `muendlich (tunlich : Wertung)`, `formmangel`; `BegehrenForm.zulaessig` gibt für `.muendlich .offen` `.offen`. Die Voreinstellung `Begehren.form := .schriftlich` entscheidet allerdings „Form in Ordnung“; das ist nach der Prosa eine Sachverhaltsannahme (wie `verfuegbarkeit := .vorhanden`) und wird im Modulkopf benannt; keine Beanstandung, aber Hinweis 3.
* **Offen-Ausgänge nie wie „zulässig“:** `Ausgang.offenZugang`, `AusgangMitAussonderung.offenAussonderung`, `SchrankenErgebnis.offenSchranken`, `TeilmitteilungErgebnis.offenTeilmitteilung`, `InterneMitteilungErgebnis.offenTatbestand`/`offenBeeintraechtigung`, `FristEndeErgebnis.offenUmfangOderKomplexitaet`, `KostenErgebnis.offenAngemessenheit`, `KostenBeurteilung.offenAngemessenheit`, `VerhaeltnisUigIfg.offenVerhaeltnis` (in `ifgGesperrtNachLesart` `none`), `UmweltinfoEinordnung.offen`, neu `DatenschutzErgebnis.offenDatenschutz`. Keine Bool-Funktion mit „steht fest“ und `false` bei offen im Diff; die einzigen verbliebenen Bool-Funktionen rechnen mit Tatsachen (`beherrschenderEinflussVermutet`, `vermutungBeteiligungskette`).
* **Die elf `*_bestimmt_bleibt`-Theoreme** (nicht sechs, siehe (f)): `istUmweltinformation_`, `kontrolle_`, `informationspflichtig_` (Begriff), `entscheide_`, `entscheideMitAussonderung_`, `geltendeFristEnde_`, `kostenPruefung_` (Zugang), `pruefeSchranken_`, `pruefeInterneMitteilung_`, `pruefeMitAussonderung_` (Schranken), `pruefeVerhaeltnisUigIfg_` (Verfahren). Je Satz geprüft: Voraussetzung (`Verfeinert`) und Hypothese (Ergebnis nicht offen) wie im Docstring; die Folgerung ist die Gleichheit der Ergebnisse. **Nicht leer wahr:** jeder Satz (bis auf `kostenPruefung_`) hat ein `example`, dessen Annahmen erfüllt sind und in dem die Eingabe **echt verfeinert** wird (offen gegen entschieden), das Ergebnis nicht der Offen-Ausgang ist und die Gleichheit erst durch den Satz folgt; das habe ich bei allen zehn nachgelesen. `kostenPruefung_bestimmt_bleibt` beweist, was sein Docstring sagt (Randfälle 0 Cent und positiv mit `offen`), ist aber **keine** „bleibt“-Aussage im Sinn der anderen zehn und trug trotzdem den Namen (Fund 2, behoben).
* **Monotonie** (`…_mono`): jede ist durch die Wertungsverknüpfungen von `Grundlagen/Wertung.lean` (`und_mono`, `oder_mono`, `nicht_mono`) bewiesen; `Verfeinert` auf den Strukturen enthält alle Wertungen und jeweils die Gleichheit der Tatsachenfelder; kein Feld einer Wertung fehlt (nachgelesen bei `Gegenstand`, `PrivatStelle`, `Stelle`, `Begehren`, `Abs1`, `Abs2`, `Geschaeftsgeheimnis`, `SchrankenLage`, `InterneMitteilungPruefung`, `Teilbarkeit`, `SubsidiaritaetLage`). `Begehren.Verfeinert` lässt `rechtlichesInteresseNachgewiesen` aus; das Feld wirkt nicht (`ohne_rechtsinteresse_gleicher_ausgang`).

### (c) Aufrufer: Prosa, Fiktion, Aktenzahlen

* `Fragen/Umweltinformation.lean`: jede der sechs Fragen, in der eine Wertung entschieden ist, nennt die Annahmen im Docstring (`frage_boersennotierter_versorger`, `…_grenzwertueberschreitung_gegen_geheimnis`, `…_teilmitteilung_und_schwaerzung`, `…_verspaetete_fristverlaengerung`, `…_kostenersatz_ohne_verordnung`); die Ergebnisse sind jeweils mit allen anderen Feldern `.offen` gerechnet und der Docstring sagt, welche offen bleiben.
* `Faelle/UmweltinformationVergleich.lean`: Kopf „Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte“; keine erfundene Aktenzahl, keine Namen von Privatpersonen („eine Bürgerin“); die zitierten Entscheidungen sind die schon geprüften der UIG-Module. Die Wertungsannahmen stehen in `energieAg` und `wasserGmbH50` (Docstrings) und je Satz. **Lücke:** im Satz `teil2_kerndaten_und_schranken` fehlte, dass das Betriebsgeheimnis des Beispiels mit `geschuetzt`, `rueckschlussMoeglich`, `nichtGeringfuegigerNachteil := ja` und `blossAnsehensminderung := nein` als schutzwürdig angenommen ist (das Ergebnis hängt bei Kerndaten nicht davon ab, aber die Wertungen sind entschieden und die Prosa nannte sie nicht; Fund 3, behoben). Gut: die zweite Aussage des Satzes (Ansehensminderung) prüft jetzt an einem Projektbericht **außerhalb** der Kerndaten; vorher hing sie an einem `emission`-Gegenstand ohne Kerndatenlage, sodass der Satz bei Emissionen wegen § 4 Abs 2 ohnehin `mitteilung` ergeben hätte, ohne die Ansehensminderung zu prüfen.
* Die Behauptung des Falls „alle Wertungsannahmen stehen im Satz-Docstring“ stimmt nach Fund 3 für alle Teile (Teil 4 hat keine Wertung).

### (d) Docstrings, Modulköpfe, `site/module.md`

* Die vier Modulköpfe haben je einen Abschnitt „Wertungen (AP 177)“, dessen Aufzählung ich gegen die Felder abgeglichen habe: vollständig (Schranken: alle fünf `Abs1`-Felder, vier `Geschaeftsgeheimnis`-Felder, sechs Wertungsfelder von `Abs2`, drei von `Teilbarkeit`; Zugang: alle sieben Stellen; Verfahren: zwei Felder) und passend zur Liste der `Bool`, die bewusst bleiben. Die Liste der bewiesenen Sätze im Kopf nennt Namen, die es gibt. Der Kopf von `Schranken.lean` ist jetzt um `pruefeDatenschutzNebenUIG` und `offenDatenschutz` ergänzt (Fund 1).
* `site/module.md`: die vier UIG-Zeilen haben je einen neuen Namen (`informationspflichtig_bestimmt_bleibt`, `pruefeSchranken_bestimmt_bleibt`, `pruefeMitAussonderung_bestimmt_bleibt`, `entscheide_bestimmt_bleibt`, `pruefeVerhaeltnisUigIfg_bestimmt_bleibt`); sie existieren, und `verify/check_links.sh` löst sie auf. Sonst keine Zeile geändert, keine Beanstandung.
* Normen: § 5 Abs 1 Satz 1 und 2 UIG (Form; `BegehrenForm`), § 5 Abs 5 (Kosten) und § 7 UIG (die „Lesart“ in `betroffenenBeteiligung`, Komponente 2 hänge am Grund zur Annahme nach Abs 1 **und** am Widerspruch plus Mitteilung) stimmen mit dem Wortlaut überein; § 7 Abs 2 verlangt, dass der Betroffene sich gegen die Mitteilung ausgesprochen hat, was Abs 1 voraussetzt; die Kopplung ist das alte Verhalten, jetzt dreiwertig.

### (e) Code-Schrift

Keine Beanstandung; alle Namen in Code-Schrift in den hinzugefügten Zeilen sind echte Deklarationen, Konstruktoren, Felder oder stehen in `site/code-ohne-api.txt`; `verify/check_links.sh` bestätigt es. (Zwei Ausdrücke mit Leerzeichen in Code-Schrift wie `BegehrenForm.muendlich Wertung.offen` sind Anwendungen, keine Namen; sie lösen auf.)

### (f) Beschreibung des PR

Gelesen wurde der Text des Entwurfs-PR (draft, headSha `fc6a068`).

1. **„2465 Jobs“:** stimmt für den Stand des PR vor dem Merge mit `main`; nach dem Merge (`6e11dc7`) sind es 2479 Jobs (`main` hat inzwischen mehr Module). Ebenso Axiome-Lauf: 164 987 Deklarationen im PR, 166 298 nach dem Merge und meinen Ergänzungen; `check_links` 157 631 gegen 158 557 Einträge. Kein Mangel, nur nicht mehr dieselben Zahlen.
2. **„294 912 Kombinationen, 0 Abweichungen zu `main`“:** die Zahl stimmt genau mit der vollständigen Aufzählung von `pruefeSchranken` überein (6 × 16 × 1536 × 2; das habe ich unabhängig nachgerechnet und bestätigt), nicht aber als Aussage über den ganzen PR: `kostenPruefung` weicht bei 0 Cent ab (die Abweichung steht im PR selbst), und die übrigen Funktionen sind eigene Aufzählungen (Tabelle oben). „Keine Abweichung zu `main`“ gilt nur für `pruefeSchranken`.
3. **Fehler im Absatz zu `kostenPruefung`:** er spricht von `KostenBeurteilung.kostenlos`, einer „vorherigen pauschalen Schwelle von `1000` Cent“ und einer „Rückstufung auf `offenAngemessenheit`“. `kostenPruefung` liefert `KostenErgebnis` (nicht `KostenBeurteilung`), es gab keine Schwelle von 1000 Cent in dieser Funktion (die 1000 Cent sind das Beispiel einer Obergrenze in `pruefeBereitstellungsKosten`), und `offenAngemessenheit` ist neu. Richtig ist: **vorher** ergab `angemessen = false` auch bei 0 Cent `unzulaessig`, **jetzt** `kostenlos` (der Docstring im Code stimmt).
4. **„alle sechs `*_bestimmt_bleibt`-Theoreme“:** im Diff stehen elf (siehe (b)); „sechs“ stimmt nur für die ersten Schritte des Entwurfs. Der Hinweis „Nicht-Leerheits-`example` für alle“ stimmte bei `kostenPruefung_bestimmt_bleibt` nicht (der Satz ist selbst konkret); jetzt ergänzt.
5. Die Gates im PR (`check_sources`, `Axioms`, `test_ris`, `check_links`, `zitate.py`) habe ich wiederholt (außer `zitate.py`, das nicht verlangt war und keinen Normtext ändert): alle grün.

## Funde

Schwere: **Klasse 3** (stille Festlegung, Satz stärker als Beweis, Prosa ohne Annahme), **Klasse 4** (Form, Hinweise).

### Klasse 3

1. **`Schranken.pruefeDatenschutzNebenUIG` behält `Option` für Kerndatenlage und Personenbezug; `none` entscheidet still.**
   * **Ort:** `AustrianLawLean/UIG/Schranken.lean:1177` (vor der Änderung `kern : Option KernKategorie`, `datum : Option Grundrecht.Datum`); Aufrufe nur in `Schranken.lean` (fünf Sätze und das `example` am Ende).
   * **Befund:** Dieselben Fragen, die in `SchrankenLage.kern` (`KernDatenLage`) und `Abs2.z3PersonenDaten` (`PersonenDatenLage`) dreiwertig sind, waren hier zweiwertig: `kern := none` hieß „keine Kerndaten“ (Zweig `z3AbwaegungUIG`), `datum := none` hieß `keinPersonenbezug`. Wer die Funktion mit „weiß ich nicht“ aufrufen wollte, konnte das nicht. Der Kopf des Moduls sagt, sämtliche Beurteilungen seien dreiwertig. Die Sätze rechnen mit entschiedenen Werten richtig (15 360 Kombinationen, 0 Abweichungen zu `main`).
   * **Gegenbeispiel:** `pruefeDatenschutzNebenUIG none (some d) e .offen` ergab `z3AbwaegungUIG .offen` (ein Ablehnungsgrund nach § 6 Abs 2 Z 3 mit offener Abwägung), obwohl ob Kerndaten vorliegen nicht entschieden ist; bei Kerndaten wäre der Ausgang `kerndatenFreiNachDsg` oder ein DSG-Vorbehalt.
   * **behoben:** Die Funktion nimmt jetzt `KernDatenLage` und `PersonenDatenLage`; neuer Ausgang `DatenschutzErgebnis.offenDatenschutz` (bei offenem Personenbezug, und bei schutzwürdigem Personenbezug mit offener Kerndatenlage), `keinSchutzwuerdigesInteresse` bleibt unabhängig von der Kerndatenlage; neuer Satz `datenschutz_offen_bei_offener_lage`; die fünf Sätze und das `example` angepasst (`.keine`, `.kern k`, `.betroffen d`); Modulkopf (Wertungen, Annahme 4) ergänzt. Verhalten bei entschiedenen Eingaben unverändert (maschinell nachgeprüft, 15 360 Kombinationen).

2. **`Zugang.kostenPruefung_bestimmt_bleibt` trägt den Namen der „bleibt“-Sätze, beweist aber nur zwei Randfälle.**
   * **Ort:** `AustrianLawLean/UIG/Zugang.lean:706`.
   * **Befund:** Die Familie `…_bestimmt_bleibt` hat die Form „verfeinert `w'` die Eingabe `w` und steht das Ergebnis für `w` fest, ändert es sich nicht“. Dieser Satz beweist stattdessen: bei 0 Cent `kostenlos` für jedes `w`, und bei positivem Betrag mit `.offen` `offenAngemessenheit`. Der Docstring sagt das richtig, aber wer nach dem Muster liest, erwartet die allgemeine Aussage. Die PR-Beschreibung zählt ihn zu den sechs Sätzen mit „Nicht-Leerheits-`example`“.
   * **behoben:** neuer Satz `kostenPruefung_verfeinert_bleibt` (für Publikation und Bereitstellung: verfeinert `w'` die Wertung `w` und ist das Ergebnis nicht `offenAngemessenheit`, bleibt es bei `w'` gleich), mit einem `example`, das auch die Verhaltensänderung bei 0 Cent vorführt (`publikation 0 .nein` hat dasselbe Ergebnis wie `publikation 0 .offen`); der Docstring des alten Satzes sagt, dass er nur die Randfälle zeigt. Der alte Satz bleibt (Name wird in keinem Text verlinkt, aber der Beweis ist richtig).

3. **Fall `teil2_kerndaten_und_schranken`: entschiedene Wertungen standen nicht in der Prosa.** Siehe (c); ergänzt im Docstring des Satzes.

### Klasse 4

1. **PR-Beschreibung:** siehe (f), Punkte 2 bis 4. Vorschlag für die Beschreibung: `kostenPruefung` bei 0 Cent nennt `KostenErgebnis`, vorher `unzulaessig` bei `angemessen = false`, jetzt `kostenlos`; „elf `…_bestimmt_bleibt`-Sätze“; „0 Abweichungen“ nur für die untersuchten Funktionen mit der Zahl der Kombinationen. (Ich habe den PR-Text nicht geändert; das ist Sache der Hauptsitzung.)
2. **Hinweis `entscheide` und die Stufen:** `entscheide` gibt `offenZugang`, sobald **irgendeine** Stufe offen ist, auch wenn eine spätere Stufe schon verneint ist (z. B. Stelle offen, aber Umweltkategorie `none`: das Ergebnis wäre in jedem Fall keine Mitteilung, das Modell sagt `offenZugang`). Das ist ehrlich und konservativ, aber weniger genau als die Haft- und AVG-Module, in denen der Offen-Ausgang nach allen entschiedenen Hürden steht (`reviews/2026-12-10-ap177.md`, „Gut gelöst“). `entscheide_bestimmt_bleibt` bleibt dadurch wahr, sagt aber weniger als möglich; keine Änderung nötig.
3. **Hinweis Sachverhalts-Voreinstellungen:** `Begehren.form := .schriftlich`, `verfuegbarkeit := .vorhanden`, `Gegenstand.materielleForm := true`, `bundeskompetenz := true`, `InterneMitteilungPruefung.verliessInterneSphaere := false` und `vorEingangOeffentlich := false` sind Voreinstellungen von Tatsachen und im Kopf als solche benannt (nach AGENTS.md 3.2 nur Wertungen verboten). Bei `vorEingangOeffentlich := false` und `verliessInterneSphaere := false` ist die Voreinstellung aber ausschlaggebend für den Zweig „kein Tatbestand“ in `pruefeInterneMitteilung`; ein künftiger Aufrufer, der nichts angibt, nimmt still „intern und nicht öffentlich“ an. Als Kandidat für die nächste Runde (`Option Bool` oder `Wertung`), nicht in diesem PR.
4. **Hinweis Kosten bei 0 Cent:** siehe (a); gedeckt. Hinweis für künftige Leser: in `kostenPruefung` entscheidet bei 0 Cent die Wertung `angemessen` nichts mehr (so beabsichtigt).
5. **`site/befunde.md`** (nicht Teil des PR) nennt in dem UIG-Absatz Ergebnisse (`keine_umweltinfo_oeffnet_ifg`, `uig_stelle_nicht_erfasst_oeffnet_ifg`), die jetzt nur unter ausdrücklich verneinten Wertungen gelten und sonst `offenVerhaeltnis` liefern; die Aussage war vorher an Voreinstellungen gebunden und ist nicht falscher geworden. Ein Halbsatz („bei verneinter Sonderregelung; offene Wertungen ergeben `offenVerhaeltnis`“) wäre genauer. Nicht geändert (Datei außerhalb der sieben).
6. **Hinweis Fragen:** `frage_grenzwertueberschreitung_gegen_geheimnis` lässt `oeffentlichesInteresseUeberwiegt` offen (Kerndaten, § 6 Abs 4); die Antwort „Nein, nicht verweigern“ gilt für jede Entscheidung dieser Abwägung, das steht im Docstring.

Zahlen: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3 (alle behoben), Klasse 4: 6 (keine Änderung im Code nötig).

## Gut gelöst (zur Kenntnis)

* **Tatsächlich unverändertes Verhalten bei entschiedenen Werten.** Sechs Millionen Vergleiche gegen `main`, eine Abweichung, die der PR selbst benennt und die sachlich richtig ist. Das ist die Hauptsache, die ein solcher Umbau leisten muss.
* **Kleene statt `Bool`.** Die Verknüpfungen (`Abs1.erfuellt`, `Abs2.grundVorhanden`, `Geschaeftsgeheimnis.schutzwuerdig`, `kontrolle`) sind mit `Wertung.und`/`oder`/`nicht` gebaut, sodass ein entscheidender Wert (`ja` beim `oder`, `nein` beim `und`) das Ergebnis auch bei offenem Rest festlegt; die Docstrings sagen das und die `…_bestimmt_bleibt`-Sätze beweisen es.
* **Ein Satz pro Fehlerklasse im Bestand:** `wirtschaftliche_ziele_allein_nicht_missbraeuchlich` und `zpo_unerlangbarkeit_allein_kein_z7_grund` sind jetzt Aussagen für **alle** Belegungen der übrigen Felder (`∀ a w`), nicht mehr nur für ein Beispiel; das ist stärker als vorher.
* **`InterneMitteilungPruefung`:** die Aufteilung des Sammelfelds in Tatsache (`vorEingangOeffentlich`) und Pflichtenwertung (`haetteBereitgestelltWerdenMuessen`) mit Kleene-`oder` und eigenem Ausgang `offenTatbestand` ist die richtige Antwort auf „öffentlich oder bereitzustellen“ und hält das Verhalten bei entschiedenen Werten fest.
* **Ausdrückliche Annahmen als Werte** (`Abs1.keine`, `Abs2.keine`, `Geschaeftsgeheimnis.keines`): der Aufrufer muss „keiner der Tatbestände“ benennen, die Sätze und Fälle nennen sie in der Prosa.
* **Fall und Fragen:** die Docstrings der Sätze sagen, welche Wertungen entschieden sind und welche offen bleiben.

## Issue-Kandidaten

Nur Fragen, die der Code nicht entscheiden kann.

### § 5 Abs 1 Satz 1 UIG: Wann „der Natur der Sache nach tunlich“ ein mündliches Begehren ist, und was folgt, wenn nicht
**Frage:** Wann erscheint ein mündliches Informationsbegehren „der Natur der Sache nach tunlich“, und ist ein mündliches, nicht tunliches Begehren ein Formmangel mit Ablehnung (`Ausgang.formmangel`) oder löst es eine Anleitungs- oder Verbesserungspflicht aus (§ 13 Abs 3 AVG gilt in der faktischen Phase nach VwGH 2013/07/0081 X01 nicht ohne Weiteres)? **Beispiel:** mündliche Anfrage an der Amtstafel einer Gemeinde zu Messwerten der Luftgüte; `entscheide` mit `form := .muendlich .offen` ergibt `offenZugang`. **Modellannahme:** `tunlich` ist eine Wertung ohne Voreinstellung (seit AP 177), `.muendlich .nein` führt zu `formmangel`; die Folge des Formmangels ist nicht modelliert. **Datei:** `AustrianLawLean/UIG/Zugang.lean` (`BegehrenForm`, `BegehrenForm.zulaessig`, `entscheide`). **Gesucht:** eine Entscheidung (VwGH, LVwG, BVwG) zu § 5 Abs 1 Satz 1 UIG (oder zur Parallelnorm der Länder, § 4 Abs 1 AuskunftspflichtG), die „tunlich“ oder „mündlich“ im Informationsbegehren behandelt; die Abfrage `ris.py judikatur "UIG §5" --gericht Vwgh --text` fand in diesem Review keinen Rechtssatz mit „tunlich“ oder „mündlich“.

## Rückmeldung für pzauner

Danke für den Umbau: Er ist handwerklich sauber. Das Wichtigste, nämlich dass sich bei entschiedenen Werten nichts ändert, stimmt: Ich habe die alten Fassungen unter anderem Namen neben die neuen gelegt und gegeneinander laufen lassen (rund 6,6 Millionen Eingaben, darunter alle 294 912 Fälle von `pruefeSchranken`); es gibt genau eine Abweichung, die Ihr selbst im Docstring und in der Beschreibung genannt habt und die vom Wortlaut des § 5 Abs 5 Satz 4 UIG gedeckt ist (0 Cent überschreiten keine angemessene Höhe). Die Kleene-Verknüpfungen, die eigenen Offen-Ausgänge, die dreiwertigen Lagetypen und die Monotonie- und „bleibt“-Sätze samt Beispielen mit echter Verfeinerung sind genau, was AGENTS.md 3.2 verlangt; die Fall- und Fragen-Docstrings nennen die Annahmen. Dass `wirtschaftliche_ziele_allein_nicht_missbraeuchlich` und der Z-7-Satz jetzt für alle Belegungen gelten, ist ein Gewinn.

Was ich geändert habe: (1) `pruefeDatenschutzNebenUIG` hatte die zwei Eingaben `kern` und `datum` als `Option` behalten; ich habe sie auf `KernDatenLage` und `PersonenDatenLage` umgestellt und einen Offen-Ausgang `offenDatenschutz` samt Satz ergänzt. Bitte beim nächsten Umbau alle Funktionen prüfen, die einen umgestellten Typ als Parameter nehmen, nicht nur die Strukturfelder. (2) `kostenPruefung_bestimmt_bleibt` beweist nur zwei Randfälle; der Name der Familie verspricht die allgemeine Aussage, die jetzt `kostenPruefung_verfeinert_bleibt` heißt. (3) Im Fall fehlte im Satz zu den Kerndaten die Annahme zum Betriebsgeheimnis.

Für die Beschreibung des PR: Bitte `kostenPruefung` mit den richtigen Typnamen und der richtigen früheren Schwelle (vorher `unzulaessig` bei `angemessen = false` auch bei 0 Cent) beschreiben, die Zahl der `…_bestimmt_bleibt`-Sätze (elf) und „0 Abweichungen“ nur für die Funktionen nennen, die tatsächlich erschöpft wurden. Als Aufgabe für eine nächste Runde: die Voreinstellungen von Tatsachen, die einen Zweig festlegen (`vorEingangOeffentlich`, `verliessInterneSphaere`), als `Option Bool` oder `Wertung` modellieren, und im Satz `entscheide` den Offen-Ausgang erst nach den entschiedenen Hürden setzen, wie es die Haftmodule tun.

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung (Fall-Docstring), alles grün:

* `lake build AustrianLawLean --wfail`: Build completed successfully (2479 Jobs).
* `verify/check_sources.sh`: OK: Quellen.
* `lake env lean verify/Axioms.lean`: OK, 166 298 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: Ran 6 tests, OK.
* `verify/check_links.sh`: OK, alle Verweise auflösbar (158 557 Einträge im Index).
* `grep` nach `sorry`, `native_decide`, `axiom` in den geänderten Dateien: keine Treffer.
* `git status`: geändert sind `UIG/Schranken.lean`, `UIG/Zugang.lean` und `Faelle/UmweltinformationVergleich.lean` (alle unter den sieben Dateien des PR), neu ist nur diese Review-Datei. Nichts in `paket/`; ich habe keine git- oder gh-Schreibaktion ausgeführt.
