# Semantische Prüfung: FSVG-Paket

Geprüfte Dateien:
* `AustrianLawLean/FSVG/Pflichtversicherung.lean` (§§ 2, 5, 5b FSVG)
* `AustrianLawLean/FSVG/Beitrag.lean` (§§ 6, 7, 8 FSVG in beiden Fassungen bis 31. 12. 2026 und ab 1. 1. 2027; § 38 FSVG; § 33 Abs 9 GSVG)
* `AustrianLawLean/FSVG/Einkauf.lean` (§ 20 FSVG)
* `AustrianLawLean/Fragen/Freiberufler.lean`
* `AustrianLawLean/Faelle/Wahlarztpraxis.lean`

Geprüft gegen die Gesetzestexte in `sources/` (`NOR40254613`, `NOR40146605`, `NOR12098441`, `NOR40146606`, `NOR12098443`, `NOR40060190`, `NOR40280819`, `NOR40280820`, `NOR40210494`, `NOR40248159`). Hinweis zu den Rechtssätzen: Die Volltexte der zitierten VwGH-Entscheidungen liegen nicht in `sources/` vor; geprüft wurde daher die Stimmigkeit zwischen den in den Modulen wörtlich wiedergegebenen Rechtssätzen (VwGH Ro 2014/08/0060, 2000/08/0140, Ra 2022/08/0069, Ro 2015/08/0021, 2013/08/0264) und ihrer Zuschreibung im Modell.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`< 15`, `≤ hoechst`, `viertel g ≤ b ∧ b ≤ monatsbetrag g`, `1 ≤ n ∧ n ≤ 60`, `2 < verzugRaten`, `Datum.le`, sowie die Vergleichssätze `selbst_hoeher_als_gsvg`, `bund_niedriger_als_gsvg`, `teile_nie_mehr_als_ganzes`, `abs6_2027_hoeher_als_gsvg`, `bglPv_hoechstens_hoechst`, `anteile_summe_hoechstens_hoechst`, `frauen_billiger`) und Rundungsrichtungen (Cent-Abrundung in `Beitrag.lean`, Cent-Aufrundung `(monatsbetrag g + 3) / 4` in `Einkauf.lean`) haben die richtige Richtung.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Verwechslung von § 6 Abs 2 Z 1 und Z 2 in Docstring, Namen und `## Befunde`
* **Datei:** `AustrianLawLean/FSVG/Beitrag.lean`, Zeilen 72–74 und 306–307
* **Bezeichner:** `ende_z2_beispiele` (und Verweis in `## Befunde`)
* **Behauptung in Prosa:**
  * Docstring (Z. 306): „§ 6 Abs 2 **Z 2** im Beispiel: **Wegfall des Sachverhalts** am 1. oder am 28. Februar 2027 endet am 28. Februar.“
  * `## Befunde` (Z. 73–74): „bei Eintritt der Ausnahme nach Z 1 oder Z 4 dagegen bis zum Letzten des Eintrittsmonats (`ende_z2_beispiele`).“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem ende_z2_beispiele : endeZ1 ⟨2027, 2, 1⟩ = ⟨2027, 2, 28⟩ ∧ endeZ1 ⟨2027, 2, 28⟩ = ⟨2027, 2, 28⟩ := by decide
  ```
* **Warum Fund (Klasse 2):** Der Wegfall des für die Versicherung maßgeblichen Sachverhalts ist **§ 6 Abs 2 Z 1** FSVG (`endeZ1`), nicht Z 2 (Z 2 betrifft den Eintritt des Ausnahmegrundes nach § 5 Z 1 oder 4, `endeZ2`). Der Docstring ordnet den Wegfall des Sachverhalts fälschlich Z 2 zu, während der Beweis `endeZ1` prüft; umgekehrt zitiert `## Befunde` `ende_z2_beispiele` als Beleg für `endeZ2` (das tatsächlich in `ende_z3_beispiele`, Z. 302–304, geprüft wird).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `beginn_ist_monatserster` beweist den Z-3-Fall nur unter der Voraussetzung `d.tag = 1`
* **Datei:** `AustrianLawLean/FSVG/Beitrag.lean`, Zeilen 309–312
* **Bezeichner:** `beginn_ist_monatserster`
* **Behauptung in Prosa:** „§ 6 Abs 1: Der Beginn nach Z 1 und Z 3 ist **immer** ein Monatserster.“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem beginn_ist_monatserster (d : Datum) : (beginnZ1 d).tag = 1 ∧ (d.tag = 1 → (beginnZ3 d).tag = 1)
  ```
* **Warum Fund (Klasse 3):** Der zweite Teil trägt die Zusatzhypothese `d.tag = 1 →` und beweist damit nur den trivialen Fall, in dem der Wegfall ohnehin auf einen Monatsersten fällt (`beginnZ3 d = d`). Der nicht-triviale Fall `d.tag ≠ 1` (Zweig `folgemonatserster`, z. B. `d = ⟨2027, 5, 15⟩`) ist nicht mitbewiesen, obwohl `(beginnZ3 d).tag = 1` für alle `d : Datum` gilt.

### 3.2 Untergrenze „höchstens einen Cent weniger“ in `## Befunde` nicht bewiesen (und für Dreiteilung 2027 falsch)
* **Datei:** `AustrianLawLean/FSVG/Beitrag.lean`, Zeilen 63–64 und 165–169
* **Bezeichner:** `teile_nie_mehr_als_ganzes` (und `## Befunde`)
* **Behauptung in Prosa:** `## Befunde` (Z. 63–64): „Zahlen die Teile mehr als das Ganze? Nie (`teile_nie_mehr_als_ganzes`): Auf Cent abgerundet können die Teile **höchstens einen Cent weniger** ergeben als 22,8 Prozent (Annahme 2).“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem teile_nie_mehr_als_ganzes (bgl : Nat) :
      (teile2026 false bgl).versicherte + (teile2026 false bgl).bund ≤ beitrag bgl pvGesamt
  ```
* **Warum Fund (Klasse 3):** Das Theorem beweist nur die Obergrenze (`versicherte + bund ≤ gesamt`), nicht aber die in `## Befunde` zusätzlich behauptete Untergrenze (`beitrag bgl pvGesamt - 1 ≤ versicherte + bund`). Zudem gilt diese 1-Cent-Schranke nur für die Zweiteilung in `teile2026`; bei der Dreiteilung in `teile2027 false true` (§ 27 Abs 6 GSVG ab 2027: 11,01 % + 8,99 % + 2,8 %) können die drei abgerundeten Teile **2 Cent** weniger ergeben als 22,8 %:
  * **Gegenbeispiel:** `bgl = 71` (Cent) → `beitrag 71 2280 = 16`, aber `teile2027 false true 71 = ⟨7, 6, 1⟩`, Summe `14` (Differenz 2 Cent).

### 3.3 `frage_wohnsitzarzt` und `frage_gruppenpraxis` lassen die Unfallversicherung unbewiesen
* **Datei:** `AustrianLawLean/Fragen/Freiberufler.lean`, Zeilen 37–53
* **Bezeichner:** `frage_wohnsitzarzt`, `frage_gruppenpraxis`
* **Behauptung in Prosa:**
  * `frage_wohnsitzarzt` (Z. 37–40): „Ich bin Wohnsitzarzt […]. Bin ich nach dem FSVG pflichtversichert? **Antwort:** Nein. Wohnsitzärzte sind aus der Pflichtversicherung nach dem FSVG ausgenommen (§ 2 Abs 2 Z 1 FSVG, VwGH Ra 2022/08/0069) […].“
  * `frage_gruppenpraxis` (Z. 46–49): „Ich bin Gesellschafterin einer Gruppenpraxis; ob meine Tätigkeit ‚freiberuflich‘ ist, ist für mich unklar. Bin ich pflichtversichert? **Antwort:** Ja. Eine Tätigkeit im Rahmen einer Gruppenpraxis ist nach § 2 Abs 2a Z 1 FSVG ausdrücklich eine freiberufliche Tätigkeit nach Abs 2; ohne diese Tätigkeit bliebe die Frage offen.“
* **Tatsächliche Aussage im Lean-Code:** Beide Theoreme prüfen ausschließlich `pv`, nicht `uv`.
* **Warum Fund (Klasse 3):** § 2 Abs 2 FSVG begründet für Ärztinnen und Ärzte sowohl die **Unfall-** als auch die **Pensionsversicherung**. Frage und Antwort sprechen allgemein von der Pflichtversicherung nach dem FSVG bzw. nach Abs 2 (anders als `wohnsitzarzt_nicht_fsvg` in `FSVG/Pflichtversicherung.lean`, Z. 270–272, das sowohl `pv` als auch `uv` beweist). Die Unfallversicherung bleibt in beiden Fragesätzen unbewiesen.

### 3.4 `frage_beitrag_hoechst` beweist weder die erfragte Differenz noch den in der Antwort genannten Bundesanteil
* **Datei:** `AustrianLawLean/Fragen/Freiberufler.lean`, Zeilen 58–65
* **Bezeichner:** `frage_beitrag_hoechst`
* **Behauptung in Prosa:** Frage: „Was zahle ich als Ärztin im Monat an Pensionsversicherungsbeitrag, wenn meine Beitragsgrundlage 2026 die Höchstbeitragsgrundlage von 8 085 Euro erreicht, **und wie viel mehr als ein gewerblich Selbständiger?**“ Antwort: „1 617,00 Euro (20 Prozent); ein gewerblich Selbständiger zahlt auf derselben Grundlage 1 495,72 Euro (18,5 Prozent), **der Bund trägt nach dem FSVG nur 2,8 statt 4,3 Prozent** (§ 8 FSVG, § 27 Abs 2 GSVG).“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem frage_beitrag_hoechst :
      (teile2026 false GSVG.Beitragsgrundlage.hbgMonat2026).versicherte = 161700 ∧
      (GSVG.Beitrag.pvPerson2026 false GSVG.Beitragsgrundlage.hbgMonat2026).selbst = 149572
  ```
* **Warum Fund (Klasse 3):** Der zweite Teil der Doppelfrage („wie viel mehr“, nämlich `121,28` Euro / `12128` Cent) wird weder im Antworttext noch im Theorem ausgewiesen, und der in der Antwort zusätzlich genannte Bundesanteil (`2,8 %` statt `4,3 %`) ist im Theorem nicht mitbewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `antragRechtzeitig` prüft keine Untergrenze („nach dem Zeitpunkt der Einbeziehung“)
* **Datei:** `AustrianLawLean/FSVG/Einkauf.lean`, Zeilen 195–197
* **Bezeichner:** `antragRechtzeitig`
* **Behauptung / Gesetzestext:** § 20 Abs 3 FSVG: „längstens innerhalb von zwei Jahren **nach** dem Zeitpunkt der Einbeziehung“. Der Docstring formuliert die Funktion ehrlich als Obergrenze („spätestens am gleichnamigen Tag des zweiten Folgejahres der Einbeziehung (Lesart, Annahme 3)“).
* **Tatsächliche Aussage im Lean-Code:** `Datum.le antrag (Datum.plusJahre einbeziehung 2)`.
* **Warum Fund (Klasse 4):** Da `Datum.le einbeziehung antrag` nicht geprüft wird, liefert die Funktion auch für Anträge *vor* der Einbeziehung `true` (Gegenbeispiel: `antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = true`).

### 4.2 Verkürzte Beschreibung von § 20 Abs 1 Z 1 und Z 3 im Docstring von `ausgeschlossen`
* **Datei:** `AustrianLawLean/FSVG/Einkauf.lean`, Zeilen 20–22 und 203–206
* **Bezeichner:** `ausgeschlossen`
* **Behauptung in Prosa:** „§ 20 Abs 1 Z 1 bis 3: Ausgeschlossen ist, wer im Zeitpunkt der Antragstellung eine Pension (Z 1), ein Dienstverhältnis mit Pensionsanwartschaft zu einer öffentlich-rechtlichen Körperschaft (Z 2) oder zu einer internationalen Organisation (Z 3) hat.“
* **Warum Fund (Klasse 4):** Im Gesetzestext (`NOR40210494`) umfasst Z 1 zusätzlich Ansprüche „nach einem Landessozialhilfegesetz“ (und nimmt Knappschaftspension sowie Knappschaftssold aus), und Z 3 umfasst neben dem aufrechten Dienstverhältnis mit Anwartschaft auch Personen, „wenn sie auf Grund eines solchen Dienstverhältnisses solche Ruhestandsleistungen beziehen“ (im Kopfzitat Z. 22 mit `[…]` gekürzt). Da `pension` und `intOrg` reine `Bool`-Eingaben sind, ist die Logik korrekt, die Beschreibung der Eingabefelder aber gegenüber dem Wortlaut verengt.

### 4.3 Unausgewiesene Definitionsentfaltungen und fehlende Rand-/Rechenbeispiele
* **Dateien:** `AustrianLawLean/FSVG/Einkauf.lean` (Zeilen 62–65, 128–136, 156–158) und `AustrianLawLean/FSVG/Beitrag.lean` (Zeilen 181–185)
* **Bezeichner:** `haerte_zulaessig_gdw`, `zahlungsweise_ja`, `zahlungsweise_nein`, `zahlungsweise_offen`, `haerte_grenze`, `pflege_bund_traegt_alles`
* **Warum Fund (Klasse 4):**
  * Nach `SKILL.md` (Abschnitt 2.6) müssen Sätze, die nur eine Definition entfalten, im Docstring als solche *ausgewiesen* sein (wie bei `saetze_summe` und `abs6_2027_summe` in `Beitrag.lean`). Bei `haerte_zulaessig_gdw` (`simp [haerteZulaessig]`), `zahlungsweise_ja`/`zahlungsweise_nein`/`zahlungsweise_offen` (`rfl`) und `pflege_bund_traegt_alles` (`simp [teile2026]`) fehlt diese Ausweisung.
  * In `Beitrag.lean` fehlt ein konkretes Rechenbeispiel für den Pflegefall (`teile2026 true ...`), in dem der Gesamtsatz `22,8 %` das Ergebnis bestimmt (Vorschlag: `example : teile2026 true GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨0, 0, 184338⟩ := by decide`).
  * In `Einkauf.lean` (`haerte_grenze`, Z. 128–131) fehlt die beidseitige Prüfung der Obergrenze für Frauen (Vorschlag: `haerteZulaessig .frau 5988 = true ∧ haerteZulaessig .frau 5989 = false`).

---

## Geprüfte Punkte ohne Beanstandung

* **Definitionen gegen Wortlaut:** `tatbestandPv`, `tatbestandUv`, `ausnahmePv`, `pvBei`, `uv` (`FSVG/Pflichtversicherung.lean`), `teile2026`, `teile2027`, `bglPv`, `beginnZ1` bis `endeZ3` (`FSVG/Beitrag.lean`) sowie `monatsbetrag`, `viertel`, `haerteZulaessig`, `ratenZahlZulaessig`, `rateFaellig`, `bewilligungErloschen`, `neufeststellungAb` (`FSVG/Einkauf.lean`) entsprechen dem jeweiligen Gesetzestext einschließlich aller Zahlen und Grenzen.
* **Rechenbeispiele:** Alle numerischen Beispiele in `Beitrag.lean` (`161700`, `22638`, `149572`, `11022`, `10195`, `89015`, `72684`, `485100`, `600000`, `599999`), `Einkauf.lean` (`1026480`, `718560`, `2138`/`2139`, `1496`/`1497`) und `Wahlarztpraxis.lean` (`120000`, `16800`) wurden nachgerechnet und stimmen.
* **Lesarten, Voreinstellungen und Wertungen:** Alle vier Lesarten (Cent-Abrundung in `Beitrag.lean`, Einkünfte-Quotient in `Beitrag.lean`, aufgerundetes Viertel in `Einkauf.lean`, Antragsfrist `plusJahre` in `Einkauf.lean`) sind als solche gekennzeichnet. Tatsachenfelder haben keine verdeckten Defaults; Wertungen (`freiberuflich`, `zumutbar`) stehen standardmäßig auf `.offen` und werden nicht zu `Bool` gepresst. Die Rangfolge „feststehend schlägt offen“ ist in `pvBei` und `uv` korrekt umgesetzt.
* **Rechtssatz-Zuschreibungen:** Die Zuschreibungen zu VwGH Ro 2014/08/0060, 2000/08/0140, Ra 2022/08/0069, Ro 2015/08/0021 und 2013/08/0264 decken sich mit den in den Dateiköpfen zitierten Rechtssatz-Wortlauten.
* **Nicht modellierte Teile:** Ausgelassene Bestimmungen (u. a. § 20 Abs 8 und Abs 11 FSVG, § 27 Abs 6 GSVG vor 2027, GSVG-Pflicht der Wohnsitzärzte, Krankenversicherung, Übergangsrecht) sind ehrlich unter `## Nicht modelliert` ausgewiesen; `AustrianLawLean/Faelle/Wahlarztpraxis.lean` ist ohne Befund.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 4, Klasse 4: 3

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 `ende_z2_beispiele` | Umbenannt in `ende_z1_beispiele`, Docstring nennt § 6 Abs 2 Z 1; `## Befunde` verweist für Z 2 und Z 3 auf `ende_z3_beispiele` und für Z 1 auf `ende_z1_beispiele`. |
| 3.1 `beginn_ist_monatserster` | Satz gilt jetzt für jeden Tag: `(beginnZ1 d).tag = 1 ∧ (beginnZ3 d).tag = 1` (ohne Zusatzhypothese), bewiesen über beide Zweige von `beginnZ3`. |
| 3.2 Untergrenze „ein Cent“ | Neuer Satz `teile_hoechstens_ein_cent_weniger` für die Zweiteilung; `## Befunde` benennt die Grenze nur dafür und nennt das Gegenbeispiel `dreiteilung_zwei_cent` (0,71 Euro: 16 gegen 14 Cent) für die Dreiteilung ab 2027. |
| 3.3 Fragen Wohnsitzarzt, Gruppenpraxis | Beide Sätze beweisen jetzt auch `uv`, die Antworten nennen die Unfallversicherung. |
| 3.4 `frage_beitrag_hoechst` | Der Satz beweist jetzt auch die Differenz (12 128 Cent) und die Bundesanteile (22 638 und 34 765 Cent), die Antwort nennt sie. |
| 4.1 `antragRechtzeitig` | Umbenannt in `antragNichtVerspaetet`; Docstring sagt, dass nur die Obergrenze geprüft wird und der Wortlaut zum Antrag vor der Einbeziehung nichts regelt. |
| 4.2 `ausgeschlossen` | Docstring gibt Z 1 bis 3 vollständig wieder (Landessozialhilfegesetz, Knappschaft, Bezug von Ruhestandsleistungen). |
| 4.3 Ausweisung, Beispiele | `haerte_zulaessig_gdw`, `zahlungsweise_*` und `pflege_bund_traegt_alles` als Entfaltungen ausgewiesen; Beispiel für den Pflegefall (1 843,38 Euro) und die Obergrenze der Härteregel für Frauen (59,88 / 59,89 Euro) ergänzt. |
