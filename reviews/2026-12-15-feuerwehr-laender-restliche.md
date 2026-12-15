# Semantische Gegenprüfung: Landes-Feuerwehrgesetze (`feuerwehr-laender-restliche`)

Geprüfte Dateien:
- `AustrianLawLean/OoeFwG/Dienstpflicht.lean`
- `AustrianLawLean/StmkFwG/Dienstpflicht.lean`
- `AustrianLawLean/NOeFwG/Dienstpflicht.lean`
- `AustrianLawLean/KtnFwG/Dienstpflicht.lean`
- `AustrianLawLean/VbgFwG/Dienstpflicht.lean`
- `AustrianLawLean/Fragen/FeuerwehrLaender.lean`

## Gesamtbild zu den fünf Prüfpunkten

1. **Ungleichungen und Grenzen (15, 16, 18, 55, 60, 65, 70):** Alle modellierten Ungleichungen stimmen in der Richtung mit dem Gesetzestext bzw. der gewählten Lesart überein (`16 ≤ alter` in Oö., `15 ≤ alter` und `alter < 70` in Stmk., `15 ≤ alter` und `alter < 65` in NÖ, `15 ≤ alter ∧ alter ≤ 60` sowie `55 ≤ alter` in Ktn., `18 ≤ alter ∧ alter ≤ 60` in Vbg.). Es gibt keine verdrehten Operatoren (Klasse 1: 0).
2. **Reserve-Regel in Oö.:** `ooeReserve` (`geburtsjahr + 65 < jahr`) und `ooeReserve_iff` drücken die Kalenderjahr-Regel des § 23 Abs 5 Oö. FWG 2015 korrekt aus; jedoch überzieht `## Befunde` die Aussage von `ooe_reserve_grenze` (Klasse 3).
3. **Lesarten in Dateikopf und Docstring:** Die Grenze 60 ist in `KtnFwG/Dienstpflicht.lean` in Dateikopf und Docstring als Lesart ausgewiesen, in `VbgFwG/Dienstpflicht.lean` dagegen nur im Dateikopf und nicht im Docstring von `vbgDienstpflicht` (Klasse 3). Die Ganzjahres-Annahme fehlt in mehreren Funktions-Docstrings sowie in den Dateiköpfen von Ktn. und Vbg. (Klasse 4).
4. **Wortlautzitate und RIS-Abgleich:** Die Hauptzitate der modellierten Normen (§ 23 Abs 3 Z 3 und Abs 5 Oö. FWG 2015, § 6 Abs 2 StFWG, § 40 Abs 3 NÖ FG 2015, §§ 6, 8 K-FWG 2021, § 15 Abs 1 Vbg. Feuerpolizeiordnung) sowie Dokumentnummern und Inkrafttretensdaten stimmen mit den RIS-Quellen überein. Dagegen enthält `KtnFwG/Dienstpflicht.lean` unter `## Nicht modelliert` ein erfundenes Wortlautzitat zu § 10 K-FWG 2021 (Klasse 2), und `NOeFwG/Dienstpflicht.lean` gibt das Erkenntnis `LVwG-AV-236/001-2017` sachlich unzutreffend wieder (Klasse 2).
5. **Fragen (`FeuerwehrLaender.lean`):** Alle sieben Antworten beginnen mit „Ja“ oder „Nein“. In `frage_ooe_reserve_erst_2027` widerspricht das Antwort-Präfix „Ja“ jedoch direkt der Fragestellung („ab 2026“) und dem bewiesenen Satz `ooeReserve 1961 2026 = false` (Klasse 2).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. Erfundenes Wortlautzitat und falsche Paragraphenzuordnung zu § 10 K-FWG 2021
- **Datei:** `AustrianLawLean/KtnFwG/Dienstpflicht.lean`, Dateikopf `## Nicht modelliert`, Z. 27–29
- **Klasse:** 2
- **Behauptung im Text:** `§ 10 K-FWG 2021 (Ende der Mitgliedschaft; Wortlaut „längstens das Erreichen des 60. Lebensjahrs“ im Zusammenhang mit Absatz 1 und 3): nicht modelliert. Dieser Wortlaut betrifft das Ende der Mitgliedschaft und ist mit der Aufnahmegrenze des § 8 nicht ohne Weiteres zusammenzuführen.`
- **Tatsächlicher RIS-Text (`L4-ktn-fwg2021-gesamt.html.txt`, Z. 355–368):** § 10 K-FWG 2021 („Ruhen und Enden der Mitgliedschaft“) enthält den zitierten Wortlaut „längstens das Erreichen des 60. Lebensjahrs“ überhaupt nicht und nennt keine Altersgrenze 60 (Abs 1 betrifft das Ruhen bei strafgerichtlichen Verfahren, Abs 2 den Ausschluss, Abs 3 Austritt/Ausschluss/Verurteilung sowie das Ende der Jugendgruppen-Mitgliedschaft mit Vollendung des 15. Lebensjahres). Das altersbedingte Ende der aktiven Mitgliedschaft ist vielmehr in **§ 9 Abs 1 K-FWG 2021** geregelt und tritt erst „mit dem Ablauf des Jahres, in dem das Mitglied das **65. Lebensjahr** vollendet“ ein (danach mit Zustimmung Reserve bis zum Ablauf des Jahres der Vollendung des 70. Lebensjahres).

### 2. Unzutreffende Darstellung von `LVwG-AV-236/001-2017` und „nicht gelesen“ trotz Volltext
- **Datei:** `AustrianLawLean/NOeFwG/Dienstpflicht.lean`, Dateikopf `## Rechtsprechung`, Z. 31–33
- **Klasse:** 2
- **Behauptung im Text:** `LVwG NÖ, AV-236/001-2017 (23. Mai 2017), wendet die Vorgängerregelung § 40 Abs 3 in der Fassung LGBl. 85/2015 als Maßstab für einen Ausschluss an; die Entscheidung betrifft den Ausschluss und nicht die Altersgrenze selbst. Das Entscheidungsergebnis ist nicht gelesen. Keine Entscheidung legt die Altersgrenzen selbst aus.`
- **Tatsächlicher Entscheidungstext (`L7-lvwg-ni-20170523-av-236-text.html.txt`, Z. 42, 62, 91, 168–186):**
  1. Maßstab für den Ausschluss war **§ 76 Abs 4 Z 2 NÖ FG 2015** (Nichtteilnahme an Aktivitäten über mindestens ein Jahr), nicht § 40 Abs 3.
  2. Das LVwG NÖ befasst sich in Punkt 3.1.6 (Z. 182–184) ausdrücklich mit der Altersgrenze des § 40 Abs 3 NÖ FG 2015 und hält fest, dass der Automatismus der Versetzung in den Reservestand nach § 20 Abs 1 lit a NÖ Feuerwehrordnung nur bei Erreichen dieser Altersgrenze (Vollendung des 65. Lebensjahres) gilt, während ein vorzeitiger Antrag nach lit b (25 Dienstjahre, Vollendung des 50. Lebensjahres) einer bescheidmäßigen Entscheidung bedarf.
  3. Zudem ist die Angabe „Das Entscheidungsergebnis ist nicht gelesen“ trotz vorliegendem Volltext nach Prüfstandard (Prüfachse 1, Punkt 6) unzulässig.

### 3. Widerspruch zwischen Antwort-Präfix „Ja“ und bewiesenem `false` in `frage_ooe_reserve_erst_2027`
- **Datei:** `AustrianLawLean/Fragen/FeuerwehrLaender.lean`, `frage_ooe_reserve_erst_2027`, Z. 27–31
- **Klasse:** 2
- **Behauptung im Docstring:** Frage: „Ich bin in Oberösterreich am 1. März 2026 65 Jahre alt geworden (Geburtsjahr 1961). Bin ich ab 2026 Reserve?“ — Antwort: „**Ja**, aber erst ab dem 1. Jänner 2027: Die Reserve gilt nach § 23 Abs 5 Oö. FWG 2015 mit Ablauf des Jahres, in dem das 65. Lebensjahr vollendet wird; im Jahr 2026 bist du noch aktiv.“
- **Tatsächliche Aussage im Lean-Code:** `ooeReserve 1961 2026 = false ∧ ooeReserve 1961 2027 = true`.
- **Warum das ein Widerspruch ist:** Die Entscheidungsfrage lautet ausdrücklich „Bin ich **ab 2026** Reserve?“. Für 2026 liefert das Modell `false` (im Jahr 2026 noch aktiv). Das Antwort-Präfix „Ja“ widerspricht sowohl dem ersten Konjunktionsglied des Theorems als auch der eigenen Begründung; korrekt ist „Nein. Im Jahr 2026 bist du noch aktiv; die Reserve gilt erst ab dem 1. Jänner 2027 …“.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 4. `## Befunde` schreibt `ooe_reserve_grenze` eine allgemeine Aussage für beliebiges `g` zu
- **Datei:** `AustrianLawLean/OoeFwG/Dienstpflicht.lean`, Dateikopf `## Befunde`, Z. 41–42 vs. `ooe_reserve_grenze`, Z. 61–63
- **Klasse:** 3
- **Behauptung im Befund:** „Für ein Geburtsjahr `g` ist die Reserve im Jahr `g + 65` noch nicht erreicht und im Jahr `g + 66` erreicht (`ooe_reserve_grenze`, beidseitig).“
- **Tatsächliche Aussage im Lean-Code:** `theorem ooe_reserve_grenze : ooeReserve 1960 2025 = false ∧ ooeReserve 1960 2026 = true` beweist nur die einzelne konkrete Instanz `g = 1960` (`2025` und `2026`), nicht die allgemeine Aussage `∀ g : Nat, ooeReserve g (g + 65) = false ∧ ooeReserve g (g + 66) = true`.

### 5. Fehlender Lesart-Hinweis im Docstring von `vbgDienstpflicht`
- **Datei:** `AustrianLawLean/VbgFwG/Dienstpflicht.lean`, `vbgDienstpflicht`, Z. 46–48
- **Klasse:** 3
- **Behauptung im Docstring:** `/-- § 15 Abs 1 Feuerpolizeiordnung: Männer, ständig in der Gemeinde wohnhaft, im Alter von 18 bis 60 Jahren. -/`
- **Tatsächliche Aussage im Lean-Code:** `decide (18 ≤ alter) && decide (alter ≤ 60)`.
- **Warum das ein Fund ist:** Die obere Grenze `alter ≤ 60` (Alter 60 noch eingeschlossen) ist zwar im Dateikopf unter `## Lesarten` (Z. 19–21) als Lesart ausgewiesen, nicht aber im Docstring von `vbgDienstpflicht` selbst; dort liest sie sich wie unmittelbarer Gesetzeswortlaut. Zudem fehlt der Hinweis auf ganze Jahre (kein Geburtstag) sowohl im Dateikopf als auch im Docstring.

---

## Klasse 4 — Kleinere Unschärfen

### 6. Falsche Hauptstück-Zuordnung im Titel von `VbgFwG/Dienstpflicht.lean`
- **Datei:** `AustrianLawLean/VbgFwG/Dienstpflicht.lean`, Dateikopf Z. 2 und Z. 7
- **Klasse:** 4
- **Problem:** Der Titel lautet „Vorarlberg, Feuerpolizeiordnung III. Hauptstück: Feuerwehr-Dienstpflicht für Männer von 18 bis 60“. Der modellierte **§ 15 Abs 1** steht jedoch im **II. Hauptstück** („Brandbekämpfung“, Abschnitt A „Pflichten des Einzelnen“; `L5-vbg-gesetzesnr-20000264.html.txt`, Z. 61–65, 206–216). Erst § 36 Abs 3 steht im III. Hauptstück („Feuerwehr“), wird aber unter `## Nicht modelliert` (Z. 28) ausgeschlossen.

### 7. Unstimmige Gleichsetzung von „bis zum vollendeten 60. Lebensjahr“ (§ 36 Abs 3) mit `alter ≤ 60`
- **Datei:** `AustrianLawLean/VbgFwG/Dienstpflicht.lean`, Dateikopf `## Lesarten`, Z. 19–21
- **Klasse:** 4
- **Problem:** Dort heißt es, der Wortlaut in § 36 („bis zum vollendeten 60. Lebensjahr“) werde „im selben Sinn“ (`18 ≤ alter ≤ 60`) gelesen. Nach österreichischem Gesetzeswortlaut und der eigenen Systematik der Nachbarmodule (`StmkFwG`: „mit Vollendung des 70.“ → `alter < 70`; `NOeFwG`: „mit Vollendung des 65.“ → `alter < 65`) endet „bis zum vollendeten 60. Lebensjahr“ mit dem 60. Geburtstag (`alter < 60`), nicht erst mit 61 (`alter ≤ 60`).

### 8. § 30 Abs 9 Oö. FWG 2015 betrifft nur Betriebsfeuerwehren, nicht Berufsfeuerwehren
- **Datei:** `AustrianLawLean/OoeFwG/Dienstpflicht.lean`, Dateikopf `## Nicht modelliert`, Z. 29
- **Klasse:** 4
- **Problem:** `§ 30 Abs 9 (Berufs- und Betriebsfeuerwehren, Übertritt in den Ruhestand)` ordnet § 30 Abs 9 auch den Berufsfeuerwehren zu. Laut RIS-Text (`L1-ooe-fwg2015-gesamt.html.txt`, Z. 752–784) regelt § 30 ausschließlich **Betriebsfeuerwehren** (5. Abschnitt); Berufsfeuerwehren stehen in § 29 (4. Abschnitt).

### 9. „Reservemitgliedschaft“ statt „Mitglieder außer Dienst“ in `StmkFwG/Dienstpflicht.lean`
- **Datei:** `AustrianLawLean/StmkFwG/Dienstpflicht.lean`, Dateikopf `## Nicht modelliert`, Z. 25
- **Klasse:** 4
- **Problem:** `§ 6 Abs 1 und die Reservemitgliedschaft nach § 6 (Übergang in die Reserve)` verwendet Begriffe, die das StFWG dort nicht kennt. § 6 Abs 1 StFWG (`L2-stmk-fwg2015-gesamt.html.txt`, Z. 288–296) nennt als dritte Mitgliedschaftsart **„Mitglieder außer Dienst“** (Überstellung geregelt in § 8 Abs 2 Z 6 StFWG).

### 10. Ungenaue Wiedergabe von § 40 Abs 3 Satz 3 NÖ FG 2015 unter `## Nicht modelliert`
- **Datei:** `AustrianLawLean/NOeFwG/Dienstpflicht.lean`, Dateikopf `## Nicht modelliert`, Z. 25
- **Klasse:** 4
- **Problem:** „Reservemitgliedschaft mit Zustimmung des Mitglieds (§ 40 Abs 3, Halbsatz nach dem Ende der aktiven Mitgliedschaft)“ ist ungenau: Im RIS-Text (`L3-noe-fwg2015-gesamt.html.txt`, Z. 851) handelt es sich um einen eigenen Satz (keinen Halbsatz), und das Zustimmungserfordernis betrifft die weitere **Heranziehung von Reservemitgliedern zu Diensten** („Feuerwehrmitglieder der Reserve können mit ihrer Zustimmung weiterhin, ihrer persönlichen Eignung entsprechend, zu Diensten herangezogen werden.“), nicht die Reservemitgliedschaft selbst.

### 11. Ganzjahres-Lesart fehlt in Funktions-Docstrings und im Dateikopf von `KtnFwG`
- **Dateien:**
  - `AustrianLawLean/OoeFwG/Dienstpflicht.lean`, `ooeMitglied` (Z. 48), `ooeReserve` (Z. 51)
  - `AustrianLawLean/StmkFwG/Dienstpflicht.lean`, `stmkAktivDienst` (Z. 41), `stmkAktiv` (Z. 44), `stmkDienstImFenster` (Z. 53)
  - `AustrianLawLean/NOeFwG/Dienstpflicht.lean`, `noeAktivDienst` (Z. 43), `noeAktiv` (Z. 46), `noeDienstImFenster` (Z. 55)
  - `AustrianLawLean/KtnFwG/Dienstpflicht.lean`, Dateikopf `## Lesarten` (Z. 17–24) und `ktnReserveAufWunsch` (Z. 49)
- **Klasse:** 4
- **Problem:** Die Lesart, dass Alter bzw. Kalenderjahre nur in ganzen Jahren ohne Geburtstag geprüft werden, steht in Oö., Stmk. und NÖ zwar im Dateikopf, aber nicht in den Docstrings der Funktionen; in `KtnFwG/Dienstpflicht.lean` fehlt der Hinweis auf ganze Jahre auch im Dateikopf unter `## Lesarten`.

### 12. Definitionsentfaltungen ohne ausweisenden Docstring
- **Dateien:**
  - `AustrianLawLean/OoeFwG/Dienstpflicht.lean`, `ooeReserve_iff` (Z. 54–56)
  - `AustrianLawLean/StmkFwG/Dienstpflicht.lean`, `stmkDienstImFenster_iff` (Z. 56–58)
  - `AustrianLawLean/NOeFwG/Dienstpflicht.lean`, `noeDienstImFenster_iff` (Z. 58–60)
- **Klasse:** 4
- **Problem:** Alle drei Theoreme entfalten lediglich die zugehörige Definition (`unfold …; simp`), tragen jedoch keinen Docstring, der sie entsprechend dem Prüfstandard (Prüfachse 1, Punkt 6) als bloße Definitionsentfaltung ausweist.

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 2, Klasse 4: 7

---

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Ktn § 10 falsches Zitat) | Zitat entfernt. Der Satz mit „60. Lebensjahrs“ steht in der Datenschutzbestimmung (Löschung von Daten), nicht in § 10. Das altersbedingte Ende ist § 9 Abs 1 K-FWG 2021, jetzt modelliert (`ktnAktiv`, `ktn_aktiv_grenze`). |
| 2 (NÖ Entscheidung) | Rechtsprechungsabschnitt neu: LVwG NÖ AV-236/001-2017, Punkt 3.1.6, nennt die Altersgrenze des § 40 Abs 3 als Voraussetzung des Reservestands. Als Quelle geführt, kein Rechtssatz. Die Ergebnis-Aussage „nicht gelesen“ entfernt. |
| 3 (Oö Frage „Ja“) | Antwort auf „Nein, noch nicht“ geändert (`frage_ooe_reserve_erst_2027`). |
| 4 (Befund Oö allgemein) | Neuer Satz `ooe_reserve_allgemein` für jedes Geburtsjahr `g`; `ooe_reserve_grenze` als Beispiel gekennzeichnet. |
| 5 (Vbg Lesart im Docstring) | Docstring von `vbgDienstpflicht` nennt die Lesart (Alter 60 eingeschlossen, ganze Jahre). |
| 6 (Vbg Hauptstück) | Titel und Quellenangabe: § 15 steht im II. Hauptstück (Brandbekämpfung), die Feuerwehr im III. |
| 7 (§ 36 Abs 3 „bis zum vollendeten 60.“) | Behauptung der Übereinstimmung gestrichen. Die Grenze 60 bleibt als offene Lesart ausgewiesen. |
| 8 (Oö § 30 Abs 9 Berufsfeuerwehren) | Korrigiert: § 30 regelt nur Betriebsfeuerwehren. |
| 9 (Stmk „Reservemitgliedschaft“) | Korrigiert: „Mitglieder außer Dienst“ nach § 6 Abs 1 StFWG. |
| 10 (NÖ Halbsatz) | Korrigiert: eigener Satz, Heranziehung von Reservemitgliedern mit Zustimmung. |
| 11 (Lesart in Funktions-Docstrings) | Lesart „ganze Jahre“ in die Docstrings von Oö, Stmk, NÖ, Ktn und Vbg übernommen. |
| 12 (`_iff`-Theoreme ohne Ausweisung) | Docstrings „Definitionsentfaltung (ausgewiesen)“ ergänzt. |
