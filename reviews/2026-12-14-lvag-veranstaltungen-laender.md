# Semantische Prüfung: Landes-Veranstaltungsgesetze (NÖ, Stmk., Ktn.)

Geprüfte Dateien:
- `AustrianLawLean/NOeVAG/Anzeige.lean` (NÖ Veranstaltungsgesetz §§ 4, 12, 14)
- `AustrianLawLean/StmkVAG/Anzeige.lean` (Stmk. Veranstaltungsgesetz 2012 §§ 2, 7, 8, 9, 29)
- `AustrianLawLean/KtnVAG/Anzeige.lean` (Kärntner Veranstaltungsgesetz 2010 §§ 6, 15, 30)
- `AustrianLawLean/Fragen/LandesVeranstaltungen.lean`

Geprüfte RIS-Quellen: `sources/1-noe-p4.html.txt`, `sources/1-noe-p12.html.txt`, `sources/1-noe-p14.html.txt`, `sources/1-noevag-gesamt.html.txt`, `sources/2-stmk-p2.html.txt`, `sources/2-stmk-p7.html.txt`, `sources/2-stmk-p8.html.txt`, `sources/2-stmk-p9.html.txt`, `sources/2-stmk-p29.html.txt`, `sources/2-stmvag-gesamt.html.txt`, `sources/3-ktn-p6.html.txt`, `sources/3-ktn-p15.html.txt`, `sources/3-ktn-p30.html.txt`, `sources/3-ktnvag-gesamt.html.txt`.

## Überblick der Prüfpunkte

1. **Dokumentnummern und Wortlautzitate:** Alle Dokumentnummern (`LNO40082633`, `LNO40005254`, `LNO40082646`; `LST40013095`, `LST40004493`, `LST40013085`, `LST40013086`, `LST40013093`; `LKT40011783`, `LKT40011790`, `LKT40020973`) sowie die Gesetzesnummern und Inkrafttretensdaten stimmen mit den RIS-Einzelansichten überein. Bei den Paragraphen-/Ziffernangaben und Zitaten gibt es jedoch zwei Fehler in `StmkVAG/Anzeige.lean` (Klasse 2 und Klasse 3) sowie eine falsche Ziffer im Feld-Docstring in `NOeVAG/Anzeige.lean` (Klasse 4).
2. **Ungleichungen und Fristen:** Alle Ungleichungen (`3000 <`, `50000 <`, `≤ 300`, `20000 <`, `8 ≤`, `≤ 23`, `≤ 3`, `anmeldefristTage ≤ tage`, `nachreichungsfristTage < anmeldefristTage`, `tageMindest (versagungsfrist k) < tageMindest (antragsfrist k)`) sowie die Fristumrechnungen (1 Woche = 7 Tage, 1 Monat = 28 Tage als konservative Untergrenze) sind korrekt gerichtet (keine Klasse-1-Funde). Bei den beidseitigen Grenzabsicherungen fehlen einzelne Ränder (Klasse 4).
3. **„Oder“-Lesarten:** Sowohl die Behördenhierarchie in `NOeVAG/Anzeige.lean` als auch die „oder“-Lesarten in `StmkVAG/Anzeige.lean` (§ 2 Z 8 und Z 9) sind ausdrücklich als Lesart gekennzeichnet. Die gewählte strengere Lesart für steirische Kleinveranstaltungen (beide Personenzahlen `≤ 300`) ist sachlich vertretbar (sie vermeidet u. a. eine Überschneidung mit Großveranstaltungen bei `gesamtPersonen > 20000` und `gleichzeitig ≤ 300`), und die Alternative ist im Dateikopf von `StmkVAG/Anzeige.lean` sowie in `Fragen/LandesVeranstaltungen.lean` (`frage_stmk_fest_anzeigen`) offen benannt.
4. **Strafhöhen:** Alle drei Strafrahmen stimmen mit dem RIS-Wortlaut überein: NÖ § 14 Abs 1 (`7000` Euro, `6` Wochen Ersatzfreiheitsstrafe), Stmk. § 29 Abs 2 (`15000` Euro), Ktn. § 30 Abs 2 (`7260` Euro).
5. **Docstrings und Befunde:** Es gibt sachliche Widersprüche und nicht mitbewiesene Verweise in `NOeVAG/Anzeige.lean` sowie unausgewiesene Definitionsentfaltungen in `StmkVAG/Anzeige.lean` und `KtnVAG/Anzeige.lean`.
6. **Fragen:** Alle sechs Antworten in `Fragen/LandesVeranstaltungen.lean` beginnen mit `Ja:` oder `Nein:` und stimmen im Ergebnis mit dem Modell überein; in `frage_stmk_kinderfest_melden` weicht jedoch die Dauer im Lean-Term (`2`) vom Fragetext („einen Tag“) ab.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. Falsche Ziffernangaben zu § 7 Abs 1 StVAG (Kleinveranstaltungen sind Z 4, nicht Z 3)
- **Datei & Stellen:** `AustrianLawLean/StmkVAG/Anzeige.lean`, Zeilen 21 (Dateikopf), 60 (`## Nicht modelliert`), 105 (`verfahren`), 119 (`klein_nicht_gross`).
- **Behauptung im Code/Docstring:**
  - Zeile 21: `(§ 7 Abs 1 Z 3: Kleinveranstaltungen sind meldepflichtig.)`
  - Zeile 60: `§ 7 Abs 1 Z 1 und Z 2 (Gastgewerbebetrieb, Veranstaltung in einer bewilligten Veranstaltungsstätte)`
  - Zeile 105: `Kleinveranstaltung melden (§ 7 Abs 1 Z 3)`
  - Zeile 119: `§ 2 Z 9 und § 7 Abs 1 Z 3: eine Kleinveranstaltung ist nie zugleich Großveranstaltung.`
- **Tatsächlicher Gesetzestext (`sources/2-stmk-p7.html.txt`, Zeilen 54–62):**
  - § 7 Abs 1 Z 1: Veranstaltungen in Gastgewerbebetrieben …
  - § 7 Abs 1 Z 2: mobile Veranstaltungen und mobile Veranstaltungsbetriebe, die von einer Bewilligung nach § 10 umfasst sind;
  - § 7 Abs 1 Z 3: Veranstaltungen, die von einer Veranstaltungsstättenbewilligung umfasst sind;
  - § 7 Abs 1 Z 4: **Kleinveranstaltungen.**
- **Warum Klasse 2:** Direkter sachlicher Widerspruch zur Gliederung des § 7 Abs 1 StVAG. In Zeile 60 wird zudem Z 2 fälschlich als „Veranstaltung in einer bewilligten Veranstaltungsstätte“ beschrieben (das ist Z 3; mobile Veranstaltungen nach Z 2 fehlen dort ganz).

### 2. „ein Bezirk“ statt „mehrere Bezirke“ in `## Befunde`
- **Datei & Stelle:** `AustrianLawLean/NOeVAG/Anzeige.lean`, Zeilen 33–35 (`## Befunde`, erster Spiegelstrich).
- **Behauptung im Befund:** „Die Landesregierung ist zuständig, sobald **ein Bezirk**, ein Motorsport außerhalb der StVO, ein Freizeitpark oder ein Musikfestival über 50 000 Besucher hinzukommt (`besucher_grenze`, `musikfestival_grenze`).“
- **Tatsächlicher Gesetzestext & Lean-Code:** Nach § 4 Abs 1 Z 3 lit a NÖ Veranstaltungsgesetz (`sources/1-noe-p4.html.txt`, Zeile 66) ist die Landesregierung zuständig, wenn sich die Veranstaltung „über **mehrere Bezirke** erstreckt“. Entsprechend prüft `landesregierungZustaendig` (Zeile 92) das Feld `v.mehrereBezirke = true`.
- **Gegenbeispiel:** Jede reguläre Veranstaltung in einem einzelnen Bezirk (`beispielBasis`) fällt unter `.gemeinde`, nicht `.landesregierung` (`zustaendigkeit beispielBasis = .gemeinde`).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. § 2 Z 9 lit a StVAG ohne Auslassungszeichen aus Zitat gestrichen und im Modell nicht deklariert
- **Datei & Stellen:** `AustrianLawLean/StmkVAG/Anzeige.lean`, Zeilen 15–18 (Wortlautzitat § 2 Z 9) und Zeilen 96–97 (`kleinveranstaltung`).
- **Behauptung / Zitat:** Das Wortlautzitat zu § 2 Z 9 lautet `„… und bei denen die Veranstaltungszeit zwischen 8 und 23 Uhr […] liegt und die Veranstaltungsdauer nicht mehr als drei Veranstaltungstage beträgt“`. `kleinveranstaltung` prüft nur `gesamtPersonen ≤ 300`, `gleichzeitig ≤ 300`, `8 ≤ beginnStunde`, `endeStunde ≤ 23` und `dauerTage ≤ 3`.
- **Tatsächlicher Gesetzestext (`sources/2-stmk-p2.html.txt`, Zeilen 84–90):** Nach `und bei denen` folgt zunächst **lit a**: `keine Gefährdung im Sinn des § 4 Abs. 2 Z 1 zu erwarten ist,`. Diese Tatbestandsvoraussetzung wurde im Zitat ohne `[…]` ausgelassen, in `kleinveranstaltung` nicht modelliert und weder unter `## Annahmen und Lesarten` noch unter `## Nicht modelliert` offengelegt.
- **Gegenbeispiel:** Eine Veranstaltung mit 100 Gästen, 10–20 Uhr, 1 Tag, bei der jedoch eine Gefährdung iSd § 4 Abs 2 Z 1 zu erwarten ist, ist gesetzlich keine Kleinveranstaltung, wird im Modell aber über `verfahren` als `.melden` eingestuft.

### 2. Befund zur Landesregierung verweist auf unpassende Sätze und behauptet nicht mitbewiesene Fälle
- **Datei & Stelle:** `AustrianLawLean/NOeVAG/Anzeige.lean`, Zeilen 33–35 (`## Befunde`, erster Spiegelstrich).
- **Behauptung im Befund:** „Die Landesregierung ist zuständig, sobald ein Bezirk [recte: mehrere Bezirke], ein Motorsport außerhalb der StVO, ein Freizeitpark oder ein Musikfestival über 50 000 Besucher hinzukommt (`besucher_grenze`, `musikfestival_grenze`).“
- **Tatsächliche Aussage im Lean-Code:**
  - `besucher_grenze` (Zeilen 158–162) beweist nur den Übergang `.gemeinde` (3 000) → `.bezirksverwaltungsbehoerde` (3 001) und betrifft die Landesregierung überhaupt nicht.
  - `musikfestival_grenze` (Zeilen 165–170) beweist ausschließlich den Fall des Musikfestivals (50 000 vs. 50 001).
  - Für `motorsportAusserhalbStvo` und `freizeitparkOderGefaehrlicheTiere` existiert kein Theorem (für `mehrereBezirke` nur ein unbenanntes `example` in Zeile 178).

---

## Klasse 4 — Kleinere Unschärfen

### 1. Off-by-one im Beispielterm von `frage_stmk_kinderfest_melden` („einen Tag“ vs. `2`)
- **Datei & Stelle:** `AustrianLawLean/Fragen/LandesVeranstaltungen.lean`, Zeilen 34–40 (`frage_stmk_kinderfest_melden`).
- **Prosa vs. Lean:** Die Frage beschreibt ein Kinderfest, das „**einen Tag**“ dauert; der Lean-Term übergibt im fünften Feld (`dauerTage`) jedoch `2`: `StmkVAG.Anzeige.verfahren ⟨250, 250, 10, 20, 2⟩ = StmkVAG.Anzeige.Verfahren.melden`. Das Ergebnis `.melden` stimmt zwar für 1 wie für 2 Tage, der Beispielterm bildet aber nicht die im Text genannte Dauer ab (sollte `⟨250, 250, 10, 20, 1⟩` sein).

### 2. Unvollständige beidseitige Grenzabsicherung in `StmkVAG/Anzeige.lean`
- **Datei & Stellen:** `AustrianLawLean/StmkVAG/Anzeige.lean`, Zeilen 131–152 (`klein_grenze_300`, `gross_grenze_20000`, `klein_zeit_grenze`).
- **Befund:** Für `kleinveranstaltung` fehlt die beidseitige Absicherung der oberen Zeitgrenze `endeStunde ≤ 23` (23 vs. 24 Uhr) vollständig; außerdem sind die jeweils zweiten Personen-Schwellen (`gesamtPersonen` bei 300/301 und `gleichzeitig` bei 20 000/20 001) nicht beidseitig abgesichert.
- **Vorschlag für fehlende Sätze:**
  ```lean
  theorem klein_ende_grenze :
      kleinveranstaltung { beispielKlein with endeStunde := 23 } ∧
        ¬ kleinveranstaltung { beispielKlein with endeStunde := 24 } := by decide

  theorem klein_gesamt_grenze_300 :
      kleinveranstaltung { beispielKlein with gesamtPersonen := 300 } ∧
        ¬ kleinveranstaltung { beispielKlein with gesamtPersonen := 301 } := by decide

  theorem gross_gleichzeitig_grenze_20000 :
      ¬ grossveranstaltung { beispielKlein with gleichzeitig := 20000 } ∧
        grossveranstaltung { beispielKlein with gleichzeitig := 20001 } := by decide
  ```

### 3. `bezirk_frist_grenze` deckt die Landesregierung nicht mit ab
- **Datei & Stellen:** `AustrianLawLean/NOeVAG/Anzeige.lean`, Zeilen 38–39 (`## Befunde`) und Zeilen 134–137 (`bezirk_frist_grenze`).
- **Befund:** `## Befunde` spricht von „56 Tage bei den übrigen Stellen (`gemeinde_frist_grenze`, `bezirk_frist_grenze`)“, der Satz `bezirk_frist_grenze` prüft aber nur `.bezirksverwaltungsbehoerde`, nicht `.landesregierung`.
- **Vorschlag:** Ergänzung um `.landesregierung` im selben oder einem eigenen Satz:
  ```lean
  theorem landesregierung_frist_grenze :
      anmeldungRechtzeitig .landesregierung 56 = true ∧
        anmeldungRechtzeitig .landesregierung 55 = false := by decide
  ```

### 4. Unausgewiesene Definitionsentfaltungen und fehlende beidseitige Fristprüfung in `KtnVAG/Anzeige.lean`
- **Datei & Stellen:**
  - `AustrianLawLean/StmkVAG/Anzeige.lean`, Zeilen 154–157 (`fristen_stufen`): entfaltet nur `frist` auf den drei Konstruktoren (`some 14`, `some 42`, `none`), ohne dies im Docstring des Satzes auszuweisen (die Kennzeichnung `ausgewiesen` steht nur in `## Befunde`, Zeile 43); der Satz beweist im Typ auch nicht `14 < 42`.
  - `AustrianLawLean/KtnVAG/Anzeige.lean`, Zeilen 99–101 (`abc_fristen`) und Zeilen 109–114 (`antragsfrist_grenzen`): beide Sätze entfalten nur `tageMindest` auf `antragsfrist` bzw. `versagungsfrist`, ohne dies im Docstring auszuweisen. Zudem prüft `antragsfrist_grenzen` trotz des Namens keine beidseitigen Fristgrenzen (z. B. rechtzeitig bei 14/28/56 Tagen, verspätet bei 13/27/55 Tagen).
- **Vorschlag:** Entweder im Docstring ausdrücklich als Definitionsentfaltung ausweisen oder für `KtnVAG/Anzeige.lean` ein Prädikat `antragRechtzeitigMindest (k : Kategorie) (tage : Nat) : Bool := decide (tageMindest (antragsfrist k) ≤ tage)` samt beidseitigen Grenzsätzen (`14`/`13`, `28`/`27`, `56`/`55`) ergänzen.

### 5. Falsche Ziffer im Feld-Docstring `Veranstaltung.mehrereGemeinden`
- **Datei & Stelle:** `AustrianLawLean/NOeVAG/Anzeige.lean`, Zeile 75 (`Veranstaltung.mehrereGemeinden`).
- **Prosa vs. Gesetz:** Der Docstring nennt `§ 4 Abs 1 Z 1: Erstreckt sich die Veranstaltung über mehrere Gemeinden?`. Tatsächlich steht „nur in einer Gemeinde“ in § 4 Abs 1 Z 1; das Merkmal „sich die Veranstaltung über mehrere Gemeinden erstreckt“ steht in **§ 4 Abs 1 Z 2 lit a** (`sources/1-noe-p4.html.txt`, Zeilen 56–58).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 5

---

## Erledigung

Alle Funde wurden gegen Code und Gesetzestext (gespeicherte RIS-Einzelansichten) nachgeprüft. Die Befunde
2.1 und 3.1 (§ 7 Abs 1 Z 4; Gefährdungsausschluss in § 2 Z 9 lit a) sind bestätigt und behoben, ebenso die übrigen.

| Fund | Erledigung |
| --- | --- |
| Klasse 2.1: Kleinveranstaltung ist § 7 Abs 1 Z 4, nicht Z 3 | Behoben in `StmkVAG/Anzeige.lean` (Dateikopf, `## Nicht modelliert`, `verfahren`, `klein_nicht_gross`); Z 1 bis Z 3 als nicht eingeordnet genannt |
| Klasse 2.2: „ein Bezirk“ statt „mehrere Bezirke“ im Befund | Behoben in `NOeVAG/Anzeige.lean` (`## Befunde`), zusätzlich Satz `landesregierung_bedingungen` (drei Bedingungen je für sich) |
| Klasse 3.1: § 2 Z 9 lit a (keine Gefährdung) fehlte | Behoben: Pflichtfeld `gefaehrdungZuErwarten`, Bedingung in `kleinveranstaltung`, Satz `klein_gefaehrdung`; die Gastgewerbe-Alternative der Zeitbedingung steht unter `## Nicht modelliert` |
| Klasse 3.2: Befund zur Landesregierung ohne passende Sätze | Behoben: Befund neu formuliert, Sätze `landesregierung_bedingungen` und `musikfestival_grenze` |
| Klasse 4.1: Kinderfest-Beispiel mit zwei Tagen statt einem | Behoben in `Fragen/LandesVeranstaltungen.lean` (`dauerTage` = 1) |
| Klasse 4.2: fehlende beidseitige Grenzen in Stmk. | Behoben: `klein_gesamt_grenze_300`, `klein_ende_grenze`, `gross_gleichzeitig_grenze_20000` |
| Klasse 4.3: `bezirk_frist_grenze` ohne Landesregierung | Behoben: Satz `landesregierung_frist_grenze`, Befund ergänzt |
| Klasse 4.4: Entfaltungen ohne Kennzeichnung; `antragsfrist_grenzen` ohne Grenzen | Behoben in Ktn.: Satz umbenannt in `antragsfrist_werte` und als Entfaltung ausgewiesen; neu Prädikat `antragRechtzeitigMindest` mit beidseitigen Grenzen (`antrag_grenzen`); `abc_fristen` ausgewiesen. Stmk. `fristen_stufen` ausgewiesen |
| Klasse 4.5: Docstring von `mehrereGemeinden` nennt Z 1 | Behoben: jetzt § 4 Abs 1 Z 2 lit a, mit Hinweis auf Z 1 |

Nicht übernommen: keine. Offen bleibt die Frage, ob die Gesamtzahl allein eine Kleinveranstaltung nach Stmk. § 2 Z 9
begründen kann (Lesart, im Dateikopf und in der Frage `frage_stmk_fest_anzeigen` genannt).
