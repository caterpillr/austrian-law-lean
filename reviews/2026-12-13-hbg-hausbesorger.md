Hinweis: Review durch Gemini 4 Neon (medium).

# Semantische Prüfung: Hausbesorgergesetz (HbG)

Geprüfte Dateien:
* `AustrianLawLean/HbG/Geltung.lean`
* `AustrianLawLean/HbG/Entgelt.lean`
* `AustrianLawLean/HbG/Beendigung.lean`
* `AustrianLawLean/Fragen/Hausbesorger.lean`

Geprüft gegen die bereitgestellten RIS-Normtexte (`NOR12096137`, `NOR12096138`, `NOR12096149`, `NOR12096153`, `NOR12096156` bis `NOR12096162`, `NOR40124800`, `NOR40124806`, `NOR40124809`, `NOR40157318`). Hinweis zu Schwerpunkt 4: Die Volltexte der zitierten OGH-Rechtssätze (RS-Nummern) liegen im Quellverzeichnis nicht als Dateien vor und konnten ohne Netzwerk nicht im Wortlaut gegen das RIS gegengeprüft werden; geprüft wurde daher die interne Konsistenz der Zuschreibungen mit dem Lean-Modell und den Normtexten.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

### 1.1 `AustrianLawLean/HbG/Entgelt.lean`, `prozent_antiton` (Zeilen 206–208)
* **Klasse:** 1
* **Behauptung im Docstring:** „Innerhalb eines Krankenstandes **sinkt** das Entgelt von Woche zu Woche **nie**: Von 100 über 50 auf 0.“
* **Tatsächliche Aussage im Lean-Code:** `theorem prozent_antiton (u : Ursache) (dj w w' : Nat) (h : w ≤ w') (hw : 1 ≤ w) : prozentInWoche u dj w' ≤ prozentInWoche u dj w` beweist die Gegenrichtung: Mit steigender Woche (`w ≤ w'`) **steigt** der Prozentsatz nie (schwach fallend / antiton).
* **Gegenbeispiel zur Docstring-Aussage:** Für `u = .krankheit`, `dj = 4`, `w = 6`, `w' = 7` gilt `prozentInWoche .krankheit 4 6 = 100` und `prozentInWoche .krankheit 4 7 = 50`. Das Entgelt sinkt also tatsächlich von Woche 6 auf Woche 7 (Korrektur: „steigt … nie“ statt „sinkt … nie“).

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/HbG/Beendigung.lean`, `eigentuemerFristZulaessig` (Zeilen 195–199)
* **Klasse:** 2
* **Gesetzeswortlaut (§ 18 Abs 5 Satz 2 HbG):** „doch darf die vom Hauseigentümer einzuhaltende Frist nicht kürzer sein als die mit dem Hausbesorger vereinbarte Kündigungsfrist.“
* **Tatsächliche Aussage im Lean-Code:** `def eigentuemerFristZulaessig (e h : Frist) : Bool := !e.sicherKuerzer h` mit `Frist.sicherKuerzer a b := decide (a.maxTage < b.minTage)`.
* **Warum ein Fund:** Zwar kennzeichnet der Docstring dies als „Lesart“ („entscheidet das Modell nicht gegen die Vereinbarung“), der Ergebnistyp `Bool` gibt aber für kalenderabhängige Überschneidungen unehrlich `true` („zulässig“) aus (Verstoß gegen das Prinzip ehrlicher Ergebnistypen).
* **Gegenbeispiele:**
  * `eigentuemerFristZulaessig (.wochen 4) (.monate 1) = true`, weil `(.wochen 4).maxTage = 28` und `(.monate 1).minTage = 28` (`28 < 28` ist `false`), obwohl vier Wochen (28 Tage) in elf von zwölf Monaten (überall außer im Februar eines Nicht-Schaltjahres) kürzer sind als ein Monat (29 bis 31 Tage).
  * `eigentuemerFristZulaessig (.wochen 13) (.monate 3) = true` (`91 < 89` ist `false`), obwohl 13 Wochen (91 Tage) kürzer sind als drei Monate z. B. von Juli bis September (92 Tage).
* **Abhilfe:** Rückgabetyp `Wertung` (`.ja` bei `h.maxTage ≤ e.minTage`, `.nein` bei `e.maxTage < h.minTage`, `.offen` im Überschneidungsbereich).

### 2.2 `AustrianLawLean/HbG/Beendigung.lean`, `ausdehnungZulaessig` (Zeilen 189–190)
* **Klasse:** 2
* **Gesetzeswortlaut (§ 18 Abs 5 Satz 1 HbG):** „Die Kündigungsfristen nach Abs. 4 können durch Vereinbarung bis zu einem halben Jahr **ausgedehnt** werden“.
* **Tatsächliche Aussage im Lean-Code:** `def ausdehnungZulaessig (monate : Nat) : Bool := decide (monate ≤ 6)`.
* **Warum ein Fund:** Die Funktion prüft nur die Obergrenze (`≤ 6`), nicht jedoch die gesetzliche Untergrenze aus § 18 Abs 4 (Ausdehnung, keine Verkürzung). Dadurch werden auch Verkürzungen unter die gesetzliche Mindestfrist als `true` („zulässig“) ausgewiesen.
* **Gegenbeispiel:** `ausdehnungZulaessig 0 = true` (null Monate sind keine zulässige Ausdehnung); ebenso `ausdehnungZulaessig 1 = true` und `ausdehnungZulaessig 2 = true` bei einem Hauseigentümer mit mindestens zehn Dienstjahren (gesetzliche Frist: drei Monate).

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/HbG/Geltung.lean`, `Dienstverhaeltnis`, `istHausbesorger` und `hausbesorger_kumulativ` (Zeilen 38–39, 100–105, 131–132, 180–191)
* **Klasse:** 3
* **Behauptung in Dateikopf und Docstring:** § 2 Z 1 HbG und OGH RS0062815 verlangen die **drei** Hausbesorgerpflichten (1. Reinhaltung, 2. Wartung, 3. Beaufsichtigung) kumulativ. Der Dateikopf (Zeilen 38–39) behauptet, das Modell „kennt nur das Ja oder Nein der drei Pflichten“, und der Docstring zu `hausbesorger_kumulativ` (Zeilen 181–182) behauptet: „Ein Vertrag vor dem Stichtag ohne Ausnahme gilt nicht, sobald eine der drei Pflichten fehlt.“
* **Tatsächlicher Lean-Code:** `Dienstverhaeltnis` fasst Wartung und Beaufsichtigung in einem einzigen Feld `wartungUndBeaufsichtigung : Bool` zusammen (und bündelt „im Auftrag des Hauseigentümers“ und „gegen Entgelt“ in `imAuftragDesEigentuemers : Bool`). Die Hypothese `h` in `hausbesorger_kumulativ` lautet `d.reinhaltung = false ∨ d.wartungUndBeaufsichtigung = false ∨ d.imAuftragDesEigentuemers = false`.
* **Warum ein Fund:** Das Modell kennt nicht das Ja oder Nein aller drei Pflichten getrennt; der Fall, dass jemand Reinhaltung und Wartung, aber nicht die Beaufsichtigung (oder umgekehrt) übernimmt, lässt sich nicht abbilden. Das dritte Disjunkt in `hausbesorger_kumulativ` betrifft keine der drei Pflichten, sondern den Auftrag gegen Entgelt.

### 3.2 `AustrianLawLean/HbG/Entgelt.lean`, `## Befunde` (Zeilen 50–53) zu `volle_wochen_nie_laenger_als_efzg` (Zeilen 239–245)
* **Klasse:** 3
* **Behauptung im Befund:** „Der Hausbesorger behält bei Krankheit das volle Entgelt nach Zahlen höchstens so lange wie ein Arbeitnehmer nach der Staffel des § 2 Abs 1 EFZG, wie sie `EFZG.Krankenstand.volleWochenKrankheit` modelliert; **in den Dienstjahren 1 bis 4 sechs statt acht Wochen**.“
* **Tatsächliche Aussage im Lean-Code:** `volle_wochen_nie_laenger_als_efzg` beweist nur `volleWochenKrankheit dj ≤ EFZG.Krankenstand.volleWochenKrankheit dj`. Der konkrete strenge Abstand („sechs statt acht Wochen“) wird weder in diesem Satz noch in einem Beispielsatz bewiesen. Zudem ist „in den Dienstjahren 1 bis 4“ neben Annahme 1 („vollendete Jahre“) missverständlich, da das 1. Dienstjahr `dienstjahre = 0` ist (und erst 1 bis 4 *vollendete* Dienstjahre, also das 2. bis 5. Dienstjahr, 6 statt 8 Wochen ergeben).

---

## Klasse 4: Kleinere Unschärfen

### 4.1 `AustrianLawLean/HbG/Beendigung.lean`, `## Nicht modelliert` (Zeile 127)
* **Klasse:** 4
* **Behauptung:** „das gerichtliche Verfahren (§ 22 Abs 1 Satz 2 und 4, Abs 3)“.
* **Tatsächlicher Gesetzeswortlaut (`NOR12096160.txt`):** § 22 Abs 1 HbG besteht aus nur **drei** Sätzen (Satz 1: gerichtliche Kündigung; Satz 2: sinngemäße Anwendung der ZPO; Satz 3: Anführung der Gründe und Ausschluss anderer Gründe). Ein Satz 4 existiert nicht.

### 4.2 `AustrianLawLean/HbG/Entgelt.lean`, `beispiel_faelligkeit` (Zeilen 143–150)
* **Klasse:** 4
* **Befund:** Für die Grenze „spätestens jedoch bis zum 30. Juni“ (§ 7 Abs 2 Satz 2) werden `⟨2026, 6, 30⟩` und `⟨2026, 7, 2⟩` geprüft, nicht aber der unmittelbare erste Tag nach der Grenze `⟨2026, 7, 1⟩`.
* **Vorschlag:** `faelligUrlaubszuschuss 2026 (some ⟨2026, 7, 1⟩) = ⟨2026, 6, 30⟩` ergänzen.

### 4.3 `AustrianLawLean/HbG/Beendigung.lean`, `antrag_grenzen` (Zeilen 428–435)
* **Klasse:** 4
* **Befund:** Für `.austritt` (§ 21 iVm § 23 Abs 2: 4 Tage Vorlauf) wird nur der letzte rechtzeitige Tag (`⟨2026, 4, 26⟩`) geprüft, nicht aber der erste verspätete Tag (`⟨2026, 4, 27⟩`), anders als bei `.entlassung` und `.kuendigung`.
* **Vorschlag:** `antragRechtzeitig .austritt ⟨2026, 4, 27⟩ ⟨2026, 4, 30⟩ = false` ergänzen.

### 4.4 `AustrianLawLean/Fragen/Hausbesorger.lean`, `frage_ersatzwohnung` (Zeilen 51–60)
* **Klasse:** 4
* **Behauptung in der Antwort (Zeile 54):** „Ob meine Wohnbedürfnisse anderweitig gedeckt sind, ändert nichts.“
* **Tatsächliche Aussage im Lean-Code:** In beiden Konjunkten von `frage_ersatzwohnung` steht `wohnbeduerfnisAnderweitigGedeckt := false`. Die Unabhängigkeit wird zwar allgemein in `HbG.Beendigung.schutz_unabhaengig_von_anderer_wohnung` bewiesen, in `frage_ersatzwohnung` selbst aber nicht vorgeführt.
* **Vorschlag:** Ein Konjunkt mit `wohnbeduerfnisAnderweitigGedeckt := true` ergänzen oder in der Antwort auf `schutz_unabhaengig_von_anderer_wohnung` verweisen.

---

## Positiv geprüfte Punkte (ohne Befund)

* **Gesetzeswortlaut und Zitate:** Alle zitierten Paragraphen (`§§ 1, 2 Z 1, 7 Abs 2, 13 Abs 5, 14 Abs 1, 3, 4, 14a, 15 Abs 1, 18 Abs 2–7, 19, 22 Abs 1–2, 23 Abs 1–3, 24 Abs 2–4, 31 Abs 5 HbG`) stimmen wörtlich mit den RIS-Dateien überein; sämtliche Schwellenwerte in `Geltung.nachStichtag`, `Entgelt.volleWochenKrankheit`, `Entgelt.volleWochenUnfall`, `Entgelt.weitereTage`, `Entgelt.weitereProzent`, `Entgelt.urlaubKalendertage`, `Beendigung.probezeitMonate`, `Beendigung.gesetzlicheFrist`, `Beendigung.raeumungsfristTage`, `Beendigung.antragVorlaufTage`, `Beendigung.hoechstverlaengerung` und `Beendigung.raeumungsfristTodMonate` treffen den Gesetzestext exakt.
* **Markierte Lesarten:** Die Rundung und Tagesbasis bei `Entgelt.anteilig`, der Vertragsschluss als Stichtag in `Geltung.nachStichtag`, der Kündigungstermin zum Monatsende in `Beendigung.fruehesterTermin` und die Tageszählung in `Beendigung.antragRechtzeitig` (inkl. Einschränkung „Daten ab 2000“) sind klar als Lesarten bzw. Annahmen ausgewiesen.
* **Ehrliche Ergebnistypen und Wertungen in `Beendigung.pruefen`:** `Kuendigung.keinBenannterGrund` wird ausdrücklich nicht als „unzulässig“ gewertet, `zulaessigW` liefert nie `.nein`, `raeumungsfristTage .kuendigung` liefert `none` statt `0`, `Kuendigungslage.ersatzwohnung` hat den Default `.offen`, und „feststehend schlägt offen“ sowie die Monotonie sind in `grund_schlaegt_offen`, `offen_gdw` und `pruefen_monoton` sauber bewiesen.
* **Rechtsprechungssatz-Ausweisung:** `schutz_unabhaengig_von_anderer_wohnung` ist korrekt als ausgewiesener Rechtsprechungssatz deklariert; die übrigen RS-Verweise sind ehrlich als Quellen ohne eigenen Rechtsprechungssatz markiert.
* **Fragen (`Fragen/Hausbesorger.lean`):** Alle sechs Antworten beginnen mit `Ja` oder `Offen` und passen (abgesehen von Fund 4.4) zu den Lean-Modellen.
* **Nicht-Leerheit:** Alle fünf Konstruktoren von `Geltung.Ergebnis` (`beispiel_geltung`) und alle fünf Konstruktoren von `Beendigung.Kuendigung` (`beispiel_kuendigung`) sowie alle drei Zweige von `raeumungsfristTage` (`raeumung_beispiele`) sind durch Beispiele belegt.

Funde: Klasse 1: 1, Klasse 2: 2, Klasse 3: 2, Klasse 4: 4

## Erledigung

Die Prüfung nennt keine Rechtssatzabweichung; ihre Funde sind gegen den Code geprüft und wie folgt erledigt.

| Fund | Erledigung |
|---|---|
| 1.1 `Entgelt.prozent_antiton` | Richtig gesehen: Der Satz beweist „steigt nie“, der Docstring sagte „sinkt nie“. Docstring korrigiert („steigt … nie, es fällt von 100 über 50 auf 0“). |
| 2.1 `Beendigung.eigentuemerFristZulaessig` | Richtig: `Bool` gab bei kalenderabhängigen Überschneidungen „zulässig“. Rückgabetyp jetzt `Wertung` (`ja` bei gleichen Fristen oder sicher nicht kürzer, `nein` bei sicher kürzer, `offen` sonst); Beispiele `ausdehnung_grenzen` um 13 Wochen gegen drei Monate und vier Wochen gegen einen Monat (beide offen) ergänzt. |
| 2.2 `Beendigung.ausdehnungZulaessig` | Richtig: Es prüfte nur die Obergrenze. Umbenannt in `obergrenzeAusdehnungEingehalten`; der Docstring sagt, dass nur die Obergrenze geprüft wird und die Untergrenze (keine Verkürzung, § 28 HbG) nicht modelliert ist. |
| 3.1 `Geltung.Dienstverhaeltnis` | Richtig: Wartung und Beaufsichtigung waren ein Feld, während Rechtssatz RS0062815 drei Pflichten nennt. Das Feld ist geteilt (`wartung`, `beaufsichtigung`); Satz `hausbesorger_kumulativ`, Beispiele und Fragen angepasst; Auftrag gegen Entgelt ist ausdrücklich als eigene Tatsache benannt. |
| 3.2 `Entgelt` Befund und `volle_wochen_nie_laenger_als_efzg` | Richtig: „sechs statt acht“ war nicht bewiesen. Neues Beispiel `krankheit_vier_jahre_sechs_statt_acht` (1 bis 4 vollendete Jahre: 6 gegen 8, ab 5 gleich); der Befund spricht von „vollendeten Dienstjahren“. |
| 4.1 `Beendigung` „Nicht modelliert“ | Richtig: § 22 Abs 1 hat drei Sätze. Korrigiert auf „§ 22 Abs 1 Satz 2, Abs 3“. |
| 4.2 `Entgelt.beispiel_faelligkeit` | Übernommen: 1. Juli 2026 ergänzt. |
| 4.3 `Beendigung.antrag_grenzen` | Übernommen: Austritt, 27. April (verspätet) ergänzt. |
| 4.4 `Fragen.Hausbesorger.frage_ersatzwohnung` | Übernommen: Konjunkt mit `wohnbeduerfnisAnderweitigGedeckt := true` ergänzt. |

Hinweis zum Prüfumfang: Die Rechtssätze (RS-Nummern) hat die Prüfung nicht im Wortlaut gegen das RIS lesen können; der Autor hat sie
am 13. Dezember 2026 im RIS gelesen und die Zitate in den Dateiköpfen wörtlich übernommen.
