# Semantische Prüfung: Paket Landes-Polizeistrafrecht

Geprüfte Dateien:
- `AustrianLawLean/Landespolizeistrafrecht/Rahmen.lean`
- `AustrianLawLean/WLSG/Strafrahmen.lean`
- `AustrianLawLean/StLSG/Strafrahmen.lean`
- `AustrianLawLean/OoePolStG/Strafrahmen.lean`
- `AustrianLawLean/Landespolizeistrafrecht/Vergleich.lean`
- `AustrianLawLean/Fragen/Landespolizeistrafrecht.lean`

Geprüfte Quellen: RIS-Gesamttexte Wien (`1-wien-wlsg-gesamt`), Steiermark (`2-stmk-lsg-gesamt`), Oberösterreich (`3-ooe-polizeistrafg-gesamt`) sowie § 16 VStG (`NOR12063098`), § 4 und § 4a StLSG (`LST40034594`, `LST40003196`) und §§ 1a, 10 Oö. PolStG (`LOO40015452`, `LOO40017866`).

## Zusammenfassung der sechs Prüfpunkte

1. **Tabellenwerte vs. RIS-Wortlaut:** Alle Geldstrafen-Höchstbeträge (WLSG: 700 €; StLSG: 5.000 € / 218 €; Oö. PolStG: 360 €, 720 €, 14.500 €, 1.450 €, 3.600 €), Ersatzfreiheitsstrafen (WLSG: 1 Woche; Oö. PolStG lit b: 1 Woche, lit c: 6 Wochen) und der Ausschluss in § 4a Abs 3 StLSG (`.verboten`) stimmen mit den abgerufenen RIS-Texten überein. Inhaltlich ungenau ist hingegen die Wiedergabe der Tatbestandsvoraussetzungen von § 4a Abs 3 StLSG (Vermischung mit Abs 2).
2. **Anwendung § 16 Abs 2 VStG (zwei Wochen ohne Freiheitsstrafe) & Geltung des VStG für Landesrecht:** Die Annahme ist in `Rahmen.lean` (Z. 15–17) und `StLSG/Strafrahmen.lean` (Z. 29) ehrlich als Anwendung/Annahme markiert; lediglich der Hinweis „VStG § 1 wurde nicht abgerufen“ verweist auf die falsche Rechtsgrundlage (maßgeblich ist Art. I Abs 2 EGVG).
3. **Befunde und Docstrings:** Mehrere Sätze bleiben hinter ihrer Prosa zurück (einseitige Implikationen statt Existenz + Eindeutigkeit bzw. obere Schranke statt Maximum, fehlende Land-/Tatbestandszuordnung in `alleRahmen`, nicht mitbewiesene Zweitaussagen).
4. **Grenzen und Ungleichungsrichtungen:** Alle Ungleichungen (`w ≤ 6`, `betrag ≤ geldstrafeEuro`, `720 < 14500`, `700 < 720`, `geldstrafeEuro ≤ 14500`) und alle geprüften Grenzen (6/7 Wochen; 700/701, 720/721, 5000/5001, 218/219, 14500/14501 Euro) zeigen in die richtige Richtung. Für drei Beträge in `OoePolStG/Strafrahmen.lean` (360, 1.450, 3.600 Euro) fehlen beidseitige Grenz-Sätze.
5. **Fragen:** Alle drei Antworten beginnen mit „Ja“ oder „Nein“ und treffen die Hauptfrage im Modell. In zwei Antworten stehen jedoch zusätzliche Betragsangaben, die im Theorem nicht mitbewiesen sind, und die Steiermark-Frage vermischt § 4a Abs 2 und Abs 3 StLSG zu einem in sich widersprüchlichen Sachverhalt.
6. **Fehlende Hinweise unter „Nicht modelliert“:** In `WLSG/Strafrahmen.lean` fehlen § 2 Abs 2 WLSG (Verfall) und die gerichtliche Subsidiaritätsklausel in § 3 Abs 4 WLSG sowohl im Modell als auch unter `## Nicht modelliert`.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Vermischung von § 4a Abs 2 und Abs 3 StLSG (unzutreffende Voraussetzung und widersprüchlicher Fragesachverhalt)
- **Dateien & Deklarationen:**
  - `AustrianLawLean/StLSG/Strafrahmen.lean`, Z. 30–31 (`## Befunde` zu `stmk_jugend_keine_ersatzfreiheit`) und Z. 57–58 (`Tatbestand.jugendlicherOhneLeistung`)
  - `AustrianLawLean/Fragen/Landespolizeistrafrecht.lean`, Z. 33–38 (`frage_stmk_jugend_keine_ersatzfreiheit`)
- **Behauptung in der Prosa:**
  - `StLSG/Strafrahmen.lean` Z. 30: „Wer als Jugendlicher die soziale Leistung nicht erbringt, bekommt höchstens 218 Euro und keine Ersatzfreiheitsstrafe.“
  - `StLSG/Strafrahmen.lean` Z. 57: „§ 4a Abs 3: Jugendliche, deren soziale Leistung nicht erbracht wird oder ohne Zustimmung bleibt.“
  - `Fragen/Landespolizeistrafrecht.lean` Z. 33–34: „In der Steiermark erbringt eine Jugendliche die vorgeschriebene soziale Leistung nicht, und die Eltern stimmen ihr nicht zu.“
- **Widerspruch zum Gesetzestext:** Nach § 4a Abs 1 und 2 StLSG setzt die bescheidmäßige Festsetzung einer sozialen Leistung zwingend die vorherige Zustimmung des/der Jugendlichen *und* des gesetzlichen Vertreters voraus; wird eine festgesetzte Leistung *nicht erbracht*, ordnet **Abs 2 Satz 3** an, dass „das Strafverfahren fortzusetzen“ ist. **§ 4a Abs 3 StLSG** gilt dagegen laut Wortlaut nur, wenn „die Erbringung einer sozialen Leistung **nicht wirkungsvoll** [erscheint] oder der/die Jugendliche und der gesetzliche Vertreter/die gesetzliche Vertreterin der Erbringung der sozialen Leistung **nicht zugestimmt** [haben]“. Die Prosa ordnet den Abs-2-Fall („nicht erbringt“) fälschlich Abs 3 zu, und die Frage kombiniert beides zu einem sachlich widersprüchlichen Fall (eine soziale Leistung kann ohne Zustimmung der Eltern gar nicht vorgeschrieben worden sein).

### 2.2 Unzutreffende Behauptung eines eigenen Bettelei-Strafrahmens in allen drei Ländern
- **Datei & Deklaration:** `AustrianLawLean/Landespolizeistrafrecht/Vergleich.lean`, Z. 54–57 (unbenanntes `example`)
- **Behauptung im Docstring:** „die Bettelei in allen drei Ländern hat einen eigenen Rahmen; Wien und Oberösterreich unterscheiden sich in der Höhe (700 gegen 720 Euro).“
- **Widerspruch zu Gesetzestext und Modell:** In der Steiermark hat die Bettelei (§ 3a StLSG) gerade keinen eigenen Strafrahmen und auch keinen eigenen Konstruktor in `StLSG.Strafen.Tatbestand`, sondern fällt unter den einheitlichen 5.000-Euro-Rahmen des § 4 Abs 1 und 2 StLSG (zusammen mit Lärmerregung, Anstandsverletzung und Ehrenkränkung). Auch in Wien unterscheidet sich der Strafrahmen für Bettelei (§ 2 Abs 1 WLSG) nicht von §§ 1 und 3 Abs 4 WLSG (alle 700 Euro / 1 Woche). Außerdem vergleicht das `example` im Lean-Code ausschließlich Wien und Oberösterreich (`700 < 720`) und erwähnt die Steiermark überhaupt nicht.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `veranlassen_einzige_sechs_wochen` beweist nur Eindeutigkeit, nicht Existenz
- **Datei & Deklaration:** `AustrianLawLean/OoePolStG/Strafrahmen.lean`, Z. 32–33 (`## Befunde`) und Z. 86–89 (`veranlassen_einzige_sechs_wochen`)
- **Behauptung:** „Nur das Veranlassen zum Betteln (§ 1a Abs 2) hat eine Ersatzfreiheitsstrafe von sechs Wochen.“
- **Tatsächliche Lean-Aussage:** `∀ t : Tatbestand, (strafrahmen t).ersatz = .wochen 6 → t = .betteleiVeranlassen`. Diese einseitige Implikation wäre auch wahr, wenn *kein* Tatbestand sechs Wochen hätte (Gegenbeispiel auf Modellebene: hätte `.betteleiVeranlassen` statt `.wochen 6` den Wert `.wochen 1`, wäre der Satz weiterhin beweisbar). Die Existenzaussage steht nur im unbenannten `example` (Z. 111), nicht im Befund-Theorem (nötig wäre `↔`).

### 3.2 `groesste_geldstrafe` beweist nur eine obere Schranke, kein Maximum und keine Herkunft
- **Datei & Deklaration:** `AustrianLawLean/Landespolizeistrafrecht/Vergleich.lean`, Z. 44–46 (`groesste_geldstrafe`)
- **Behauptung:** „Die höchste Geldstrafe im Modell beträgt 14 500 Euro (Oberösterreich, Veranlassen).“
- **Tatsächliche Lean-Aussage:** `∀ r ∈ alleRahmen, r.geldstrafeEuro ≤ 14500`. Der Satz beweist nur eine obere Schranke (dieselbe Aussage gälte auch für `≤ 20000`), aber nicht, dass 14.500 Euro tatsächlich in `alleRahmen` vorkommen (`∃ r ∈ alleRahmen, r.geldstrafeEuro = 14500`), und nicht, dass dieser Wert aus Oberösterreich / Veranlassen stammt.

### 3.3 `sechs_wochen_nur_veranlassen` verliert Land und Tatbestand und lässt die Existenz offen
- **Datei & Deklaration:** `AustrianLawLean/Landespolizeistrafrecht/Vergleich.lean`, Z. 48–52 (`sechs_wochen_nur_veranlassen`)
- **Behauptung:** „Sechs Wochen Ersatzfreiheitsstrafe gibt es im Modell nur beim Veranlassen zum Betteln in Oberösterreich (14 500 Euro).“
- **Tatsächliche Lean-Aussage:** `∀ r ∈ alleRahmen, r.ersatz = .wochen 6 → r.geldstrafeEuro = 14500`. Erstens fehlt erneut der Existenzteil (einseitige Implikation `→`). Zweitens enthält `alleRahmen : List Strafrahmen` nur nackte `(geldstrafeEuro, ersatz)`-Paare ohne Land oder Tatbestand; der Satz beweist daher nur, dass jede 6-Wochen-Zeile den Betrag 14.500 Euro trägt, nicht aber die Zuordnung zum Veranlassen zum Betteln in Oberösterreich (jede andere Zeile mit `⟨14500, .wochen 6⟩` erfüllte denselben Satz).

### 3.4 `stmk_ess_nur_vstg` und `stmk_jugend_keine_ersatzfreiheit`: fehlende Gegenrichtung und nicht mitbewiesene Zweitaussagen
- **Datei & Deklarationen:** `AustrianLawLean/StLSG/Strafrahmen.lean`, Z. 28–31 (`## Befunde`), Z. 73–76 (`stmk_ess_nur_vstg`) und Z. 78–80 (`stmk_jugend_keine_ersatzfreiheit`)
- **Behauptungen vs. Lean-Aussagen:**
  - `stmk_ess_nur_vstg`: Der Docstring (Z. 73) behauptet „fehlt im Landesgesetz **genau** außer beim Jugendlichen-Fall“ (Äquivalenz `↔`), der Satz beweist aber nur `t ≠ .jugendlicherOhneLeistung → (strafrahmen t).ersatz = .nichtBestimmt`. In `## Befunde` (Z. 28–29) wird zudem „dort gilt § 16 Abs 2 VStG mit zwei Wochen“ als Befund dieses Satzes genannt, während der Satz nur `.ersatz = .nichtBestimmt` (nicht `.ersatz.hoechstWochen = some 2`) zeigt.
  - `stmk_jugend_keine_ersatzfreiheit`: `## Befunde` (Z. 30–31) behauptet „bekommt höchstens 218 Euro **und** keine Ersatzfreiheitsstrafe“, der Satz beweist aber nur `(strafrahmen .jugendlicherOhneLeistung).ersatz = .verboten` und nicht die 218-Euro-Grenze.

### 3.5 Nicht deklarierte Lücken in `WLSG/Strafrahmen.lean` (§ 2 Abs 2 Verfall, § 3 Abs 4 gerichtliche Subsidiarität)
- **Datei & Abschnitt:** `AustrianLawLean/WLSG/Strafrahmen.lean`, Z. 43–48 (`## Nicht modelliert`) und Z. 72–79 (`strafrahmen`, `betteleiVerwaltungsrechtlich`)
- **Befund aus dem Gesetzestext:**
  - **§ 2 Abs 2 WLSG** sieht für Bettelei den Verfall von erworbenem Geld und geldwerten Sachen vor („können für verfallen erklärt werden“). Während die entsprechenden Verfallsbestimmungen in `StLSG/Strafrahmen.lean` (§ 4 Abs 5 und 6) und `OoePolStG/Strafrahmen.lean` (§ 10 Abs 4 und 5) ausdrücklich unter `## Nicht modelliert` genannt sind, fehlt § 2 Abs 2 WLSG sowohl im Modell als auch unter `## Nicht modelliert`.
  - **§ 3 Abs 4 WLSG** enthält eine Subsidiaritätsklausel („sofern es sich dabei nicht um eine gerichtlich strafbare Handlung handelt“). Für § 2 Abs 1 wurde die parallele Klausel des § 2 Abs 3 als `betteleiVerwaltungsrechtlich` modelliert; für `wegweisungMissachtet` (§ 3 Abs 4) fehlt sie hingegen sowohl im Modell als auch unter `## Nicht modelliert`.

### 3.6 Nicht mitbewiesene Geldstrafen-Zusätze in zwei Antworten von `Fragen/Landespolizeistrafrecht.lean`
- **Datei & Deklarationen:** `AustrianLawLean/Fragen/Landespolizeistrafrecht.lean`, Z. 25–30 (`frage_ooe_veranlassen_sechs_wochen`) und Z. 33–38 (`frage_stmk_jugend_keine_ersatzfreiheit`)
- **Behauptung in den Antworten:** Beide Antworten nennen zusätzlich zur Ersatzfreiheitsstrafe den Geldstrafenrahmen („bei einer Geldstrafe bis 14.500 Euro“ bzw. „es droht eine Geldstrafe bis zu 218 Euro“).
- **Tatsächliche Lean-Aussagen:** Beide Theoreme prüfen ausschließlich `.ersatz` (`= .wochen 6` bzw. `= .verboten`) und beweisen den jeweiligen Geldstrafenbetrag nicht mit.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Nicht existierender Satzname in `## Befunde` von `WLSG/Strafrahmen.lean`
- **Datei & Zeile:** `AustrianLawLean/WLSG/Strafrahmen.lean`, Z. 40–41 (`## Befunde`)
- **Befund:** In `## Befunde` wird der Bezeichner `` `betteleiVerwaltungsrechtlich_gerichtlich` `` angeführt. Eine Deklaration dieses Namens existiert in der Datei nicht; auf Z. 102 steht lediglich ein unbenanntes `example : betteleiVerwaltungsrechtlich true = none := rfl`.

### 4.2 Fehlende beidseitige Grenz-Sätze für drei Beträge in `OoePolStG/Strafrahmen.lean`
- **Datei & Deklarationen:** `AustrianLawLean/OoePolStG/Strafrahmen.lean`, Z. 73–80 (`strafrahmen`) und Z. 100–108
- **Befund:** Von den fünf verschiedenen Geldstrafen-Höchstbeträgen des § 10 Oö. PolStG sind nur 720/721 und 14.500/14.501 Euro beidseitig abgesichert. Für 360 Euro (`ordnungUndWeisung`, `verordnungNach4`, `bewilligungsinhaber`), 1.450 Euro (`tiereNach5`) und 3.600 Euro (`tiereNach6`) fehlen die beidseitigen Grenz-Sätze.
- **Vorschlag fehlender Sätze:**
  - `ordnung_360 : geldstrafeZulaessig .ordnungUndWeisung 360 = true` und `ordnung_361 : geldstrafeZulaessig .ordnungUndWeisung 361 = false`
  - `tiere5_1450 : geldstrafeZulaessig .tiereNach5 1450 = true` und `tiere5_1451 : geldstrafeZulaessig .tiereNach5 1451 = false`
  - `tiere6_3600 : geldstrafeZulaessig .tiereNach6 3600 = true` und `tiere6_3601 : geldstrafeZulaessig .tiereNach6 3601 = false`

### 4.3 Wortverwechslung („Geldstrafe“ statt „Ersatzfreiheitsstrafe“) und ungenauer Normverweis in `Rahmen.lean`
- **Datei & Zeilen:** `AustrianLawLean/Landespolizeistrafrecht/Rahmen.lean`, Z. 16–17 und Z. 31
- **Befund:**
  - Z. 31 (`## Nicht modelliert`): „Die **Geldstrafe** bei Uneinbringlichkeit wird nicht berechnet, nur ihre Höchstdauer.“ Gemeint ist die **Ersatzfreiheitsstrafe** (eine Geldstrafe hat keine Höchstdauer).
  - Z. 16–17: Die Begründung „(VStG § 1 wurde nicht abgerufen)“ für die unbewiesene Geltung des VStG für Landesrecht nennt eine unzutreffende Norm (§ 1 VStG regelt die allgemeinen Voraussetzungen der Strafbarkeit; der Anwendungsbereich des VStG auf Landesverwaltungsbehörden ergibt sich aus Art. I Abs 2 EGVG).

### 4.4 Ungenauer Typ-Docstring und fehlende „ausgewiesen“-Markierung in `StLSG/Strafrahmen.lean`
- **Datei & Deklarationen:** `AustrianLawLean/StLSG/Strafrahmen.lean`, Z. 49 (`Tatbestand`) und Z. 78–80 (`stmk_jugend_keine_ersatzfreiheit`)
- **Befund:**
  - Der Docstring von `Tatbestand` (Z. 49) nennt nur „Strafbestimmung in § 4“, obwohl der Konstruktor `jugendlicherOhneLeistung` aus **§ 4a Abs 3** stammt (und ein Sonderstrafrahmen für Jugendliche, keine eigenständige Verwaltungsübertretung ist).
  - `stmk_jugend_keine_ersatzfreiheit` (Z. 79–80) entfaltet nur eine Definition (`:= rfl`), ist aber anders als `Ersatz.hoechstWochen_nichtBestimmt` in `Rahmen.lean` weder im Docstring noch in `## Befunde` als „ausgewiesen“ gekennzeichnet.

### 4.5 Irreführender Konstruktorname `ordnungUndWeisung` und fehlender Hinweis auf § 1a Abs 5 in `OoePolStG/Strafrahmen.lean`
- **Datei & Deklaration:** `AustrianLawLean/OoePolStG/Strafrahmen.lean`, Z. 38–44 (`## Nicht modelliert`) und Z. 55–56 (`Tatbestand.ordnungUndWeisung`)
- **Befund:** Der Konstruktor `ordnungUndWeisung` steht für § 10 Abs 1 lit a (§§ 1 und 3: Anstand und Lärm), während die Anweisung/Wegweisung in § 2 (Strafrahmen lit b) geregelt ist. Zudem ist die Versuchsstrafbarkeit nach § 1a Abs 5 Oö. PolStG unter `## Nicht modelliert` nicht ausdrücklich erwähnt.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 6, Klasse 4: 5

---

## Erledigung

Alle Funde gegen Code und Gesetzestext (abgerufene RIS-Gesamttexte) geprüft. Wo der Bericht selbst eine
Rechtsfrage ohne Beleg stellt, ist das vermerkt und nicht übernommen.

| Fund | Erledigung |
|---|---|
| 2.1 § 4a Abs 3 StLSG: Vermischung mit Abs 2 | bestätigt, behoben: Tatbestand-Docstring nennt die Auslöser „nicht wirkungsvoll“ oder „nicht zugestimmt“; Frage nennt beide Verweigerungen; Lesart der Einzelverweigerung als ungeprüft markiert (`StLSG/Strafrahmen.lean`, `Fragen/Landespolizeistrafrecht.lean`) |
| 2.2 Bettelei „in allen drei Ländern eigener Rahmen“ | bestätigt für den Docstring: behoben, nur der Vergleich Wien/Oberösterreich steht noch im Beispiel. Die Behauptung zur Steiermark (Bettelei in § 3a, 5 000 Euro) nicht übernommen: der Bericht stützt sie auf eine Norm, die nicht abgerufen ist (`Vergleich.lean`) |
| 3.1 `veranlassen_einzige_sechs_wochen` nur Implikation | bestätigt, behoben: jetzt Äquivalenz `↔` (`OoePolStG/Strafrahmen.lean`) |
| 3.2 `groesste_geldstrafe` nur obere Schranke | bestätigt, behoben: zusätzlich Existenz des Oö-Strafrahmens in der Liste (`Vergleich.lean`) |
| 3.3 `sechs_wochen_nur_veranlassen` ohne Zuordnung | bestätigt, behoben: Aussage als Äquivalenz gegen den Oö-Strafrahmen (`Vergleich.lean`) |
| 3.4 `stmk_ess_nur_vstg` / `stmk_jugend…` | bestätigt, behoben: Äquivalenz `↔`; der Jugend-Satz beweist jetzt den ganzen Rahmen `⟨218, verboten⟩` (`StLSG/Strafrahmen.lean`) |
| 3.5 WLSG: § 2 Abs 2 (Verfall) und § 3 Abs 4 (gerichtliche Subsidiarität) | bestätigt: § 2 Abs 2 unter „Nicht modelliert“; § 3 Abs 4 als Funktion `wegweisungVerwaltungsrechtlich` mit `none` bei gerichtlicher Strafbarkeit modelliert (`WLSG/Strafrahmen.lean`) |
| 3.6 Geldstrafen-Zusatz in zwei Antworten nicht bewiesen | bestätigt, behoben: beide Fragen beweisen den ganzen Rahmen (`Fragen/Landespolizeistrafrecht.lean`) |
| 4.1 Befund nennt nicht deklarierten Namen | bestätigt, behoben: benannte Sätze `betteleiVerwaltungsrechtlich_gerichtlich` und `wegweisungVerwaltungsrechtlich_gerichtlich` (`WLSG/Strafrahmen.lean`) |
| 4.2 Grenz-Sätze für 360, 1 450, 3 600 Euro fehlen | bestätigt, behoben: beidseitige Sätze für alle fünf Oö-Beträge und die 360-Euro-Zeilen (`OoePolStG/Strafrahmen.lean`) |
| 4.3 „Geldstrafe“ statt „Ersatzfreiheitsstrafe“; VStG-Norm | Wortverwechslung bestätigt, behoben. Die Normangabe „§ 1 VStG“ als Grund der Anwendbarkeit nicht übernommen: der Bericht nennt Art. I Abs 2 EGVG, das ist nicht abgerufen. Im Modul steht jetzt nur: Anwendbarkeit nicht geprüft, § 1 VStG und die Vorschrift zur Landesverwaltung nicht abgerufen (`Rahmen.lean`) |
| 4.4 Docstring `Tatbestand` nennt nur § 4 | bestätigt, behoben: § 4a Abs 3 als Sonderstrafrahmen gekennzeichnet (`StLSG/Strafrahmen.lean`) |
| 4.5 Konstruktor `ordnungUndWeisung`; fehlender § 1a-Hinweis | Name ist irreführend, bestätigt: umbenannt in `paragraph1und3` (nur die Ziffern §§ 1 und 3 werden genannt). Die Behauptung über den Inhalt von § 2 und die Versuchsstrafbarkeit in § 1a Abs 5 nicht übernommen (ungelesen); stattdessen steht unter „Nicht modelliert“, dass die übrigen Absätze von §§ 1a und 2 nicht geprüft sind (`OoePolStG/Strafrahmen.lean`) |

Offen bleibt: die Anwendbarkeit des VStG auf Landesverwaltungsübertretungen (Art. I EGVG oder VStG § 1) ist
nicht abgerufen; die Lesart „schon eine Verweigerung genügt“ in § 4a Abs 3 StLSG ist nicht geprüft; die
Behauptungen zu Steiermark-Bettelei und zu § 1a Abs 5 Oö. PolStG sind nicht belegt.
