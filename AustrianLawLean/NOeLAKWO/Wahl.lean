import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LWKammer.Wahlzahl

/-!
# NÖ Landarbeiterkammer-Wahlordnung: Wahlvorschläge, Fristen, Berichtigung und Mandate (§§ 17 bis 19, 28, 31 bis 33, 59 bis 61, 63, 64, 66, 69)

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026, CC BY 4.0. NÖ Landarbeiterkammer-Wahlordnung
(Gesetzesnummer `20001043`). Dokumentnummern: § 17 `LNO40061753`, § 18 `LNO40043497`, § 19 `LNO40081767`, § 28 `LNO40043507`,
§ 31 `LNO40011799`, § 32 `LNO40011800`, § 33 `LNO40011802`, § 59 `LNO40011829`, § 60 `LNO40011830`, § 61 `LNO40011831`,
§ 63 `LNO40011833`, § 64 `LNO40011834`, § 66 `LNO40043547`, § 69 `LNO40011839`.

## Geltungsbeginn

Das Modell gilt für Wahlen, deren Tage ab dem 11. November 2025 liegen (`fassungBeginn`): an diesem Tag
trat die geltende Fassung von § 19 in Kraft. Für frühere Tage antworten die Funktionen mit `none` (`inFassung`), weil die
früheren Fassungen (§ 28: seit 6. November 2019, § 17: seit 14. Juni 2022, § 18: seit 6. November 2019) nicht gelesen sind.

Zitate:
* **§ 28 Abs 1 Satz 1** (`LNO40043507`): „Wahlwerbende Parteien haben ihre Wahlvorschläge für die Wahl in die Landarbeiterkammer spätestens 60 Tage vor dem Wahltag bis 13 Uhr der Landeswahlbehörde vorzulegen.“
* **§ 28 Abs 3 Satz 1** (`LNO40043507`): „Die wahlwerbenden Parteien haben für jeden Wahlvorschlag an die NÖ Landarbeiterkammer einen Betrag für die Kosten des Wahlverfahrens in der Höhe von € 400,– zu leisten.“
* **§ 31 Satz 2** (`LNO40011799`): „Die Ergänzungsvorschläge, die der Unterschrift des zustellungsbevollmächtigten Vertreters der Partei bedürfen, sowie die Erklärung müssen spätestens am vierzigsten Tag vor dem Wahltag bei der Wahlbehörde einlangen.“
* **§ 33 Abs 1** (`LNO40011802`): „Eine wahlwerbende Partei kann ihren Wahlvorschlag durch schriftliche Erklärung zurückziehen; diese Erklärung muß spätestens am siebenunddreißigsten Tag vor dem Wahltag bei der Landeswahlbehörde einlangen.“
* **§ 32 Abs 1** (`LNO40011800`): „Frühestens am sechsunddreißigsten, spätestens am zweiunddreißigsten Tag vor dem Wahltag hat die Landeswahlbehörde die Wahlvorschläge abzuschließen …“
* **§ 18 Abs 1** (`LNO40043497`): „Am 28. Tag nach dem Stichtag ist das Wählerverzeichnis … in einem allgemein zugänglichen Amtsraum an fünf Werktagen zur öffentlichen Einsicht aufzulegen.“
* **§ 19 Abs 1** (`LNO40081767`): „Innerhalb von 14 Tagen ab Beginn der Einsichtsfrist kann jeder Kammerzugehörige … einen Berichtigungsantrag einbringen …“
* **§ 19 Abs 2** (`LNO40081767`): „Die Berichtigungsanträge müssen … noch vor Ablauf der Frist gemäß Abs. 1 einlangen; andernfalls finden sie keine Berücksichtigung.“
* **§ 23 Abs 1** (`LNO40043502`): „Gegen die Entscheidung gemäß § 21 Abs. 1 können … binnen drei Tagen nach Zustellung der Entscheidung schriftlich Beschwerde an das Landesverwaltungsgericht erheben.“
* **§ 23 Abs 3** (`LNO40043502`): „Die Bestimmungen der §§ 19 Abs. 2 und 3, 21 Abs. 2 und 22 finden sinngemäß Anwendung.“
* **§ 63 Abs 3** (`LNO40011833`): „Die Beschwerden sind innerhalb von vierzehn Tagen nach der Verlautbarung des Wahlergebnisses … einzubringen …“
* **§ 64 Abs 3 Satz 1** (`LNO40011834`): „Für die Beurteilung der Wählbarkeit ist der 1. Jänner des Jahres, in dem die schriftliche Aufforderung gemäß Abs. 1 zugestellt wurde, der Stichtag …“
* **§ 66** (`LNO40043547`): „Für die Berechnung und den Lauf der in diesem Gesetz vorgesehenen Fristen gelten die Bestimmungen des AVG … sinngemäß.“
* **§ 69 Abs 2 Sätze 1 und 2** (`LNO40011839`): „… mit Geld bis zu € 220,–, im Falle der Uneinbringlichkeit … mit Freiheitsstrafe bis zu einer Woche … Für sonstige Übertretungen beträgt das Höchstausmaß der Geldstrafen € 75,–, das der Ersatzfreiheitsstrafe bis zu zwei Tagen.“

Zählweise (Annahme, Lesart): Fristen in Tagen zählen nach § 66 sinngemäß nach AVG § 32 Abs 1: der Tag, an dem der Anlass
fällt (Wahltag, Stichtag, Verlautbarung, Zustellung, Beginn der Einsichtsfrist), wird nicht mitgerechnet. Die Frist vor dem
Wahltag ist eine Rückwärtsfrist gegenüber einer Behörde (`Fristende.Fristfunktion.rueckwaertsBehoerde`): Ob sie auf einem freien
Tag endet oder auf den vorangehenden Tag vorrückt (§ 33 Abs 2 AVG spiegelbildlich), ist eine Lesart; dazwischen ist das Ergebnis `offen`.
Nach dem rechnerischen Tag ist sie versäumt. Vorwärts gerechnete Fristen verschiebt das Modell nach `Fristende.fristendeAvg33`
(§ 33 Abs 2 AVG, sinngemäß nach § 66).

**Nicht modelliert** (Wortlaut in der Liste der Paragraphen): Wählerverzeichnis und Abschriften (§§ 17, 18 Abs 2 bis 5, 22, 23 Abs 2 bis 3),
Wahlbehörden und ihre Fristen (§§ 2 bis 16, 20, 21), Wahlwerbung und Parteibezeichnung (§§ 29, 30, 32 Abs 2 bis 6, 34: Entfall des
Wahlverfahrens, Ersatzregel), Ergänzungsvorschläge außer der Frist des § 31 (§ 64 Abs 1, 2, 4), Briefwahl (§§ 32a, 43 bis 55a),
Niederschriften und Feststellung des Wahlergebnisses (§§ 56 bis 58, 62, 63 Abs 1 und 2, Abs 4 Aufhebung), Wahlschein (§ 65),
Notmaßnahmen (§ 67), Gebührenfreiheit (§ 68), Strafen außer den Höchstbeträgen (§ 69 Abs 1, 3, 4). Eine **Sperrklausel**
gibt es in dieser Wahlordnung nicht; das Modell rechnet keine.

## Rechtsprechung

Zu den hier gerechneten Fristen und zur Mandatsverteilung führt das RIS keine Rechtssätze (Abfragen am 31. Dezember 2026).

## Frühjahr 2020

Die Hemmung und Verlängerung von Fristen durch COVID-19-VwBG (§§ 1, 2, 6) und 1. COVID-19-JuBG (§§ 1, 2) für den Zeitraum vom
22. März bis 30. April 2020 betrifft nur Fristen, die in diesem Zeitraum enden oder laufen. Das Modell rechnet nur Tage ab dem Beginn
der Fassung (2025) und gibt davor `none` aus; die Hemmung ist daher für die gerechneten Fälle ausgeschlossen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 23, 28, 31, 32, 33, 60, 61, 63, 64, 69 NÖ LAK-WO | `wahlvorschlag_frist_ja`, `berichtigung_grenze_noe_lak`, `anfechtung_ostermontag`

namespace AustrianLawLean.NOeLAKWO.Wahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag der geltenden Fassung der hier modellierten Paragraphen (§ 19 seit 11. November 2025, `LNO40081767`). -/
def fassungBeginn : Datum := ⟨2025, 11, 11⟩

/-- Gilt die geltende Fassung am Tag `t`? Davor antworten die Funktionen mit `none`. -/
def inFassung (t : Datum) : Bool := decide (2000 ≤ t.jahr) && Datum.le fassungBeginn t

/-- Zahl der zu vergebenden Mitglieder der Vollversammlung (§ 59: „der zu vergebenden vierzig Mandate“). -/
def mitglieder : Nat := 40

/-- Kostenbeitrag je Wahlvorschlag in Cent (§ 28 Abs 3 Satz 1: „€ 400,–“). Im Text steht keine Anpassungsregel; das Modell rechnet den Betrag fest. -/
def kostenbeitragCent : Nat := 40000

/-- Rückwärtsfrist: Ist die Handlung am Tag `tag` spätestens `tage` Tage vor dem Wahltag geschehen? Bis zum vorangehenden Tag, der nach
§ 33 Abs 2 AVG nicht frei ist, ‚ja‘; von da bis zum rechnerischen Tag `offen`; nach dem rechnerischen Tag ‚nein‘. -/
def rueckwaertsFrist (wahltag : Datum) (tage : Nat) (tag : Datum) : Wertung :=
  let k := Fristende.argKalender .offen
  let g := wahltag.toTag - tage
  if !inFassung wahltag || !decide (2000 ≤ tag.jahr) then .offen
  else (Fristende.Fristfunktion.rueckwaertsBehoerde.ende k g).rechtzeitig tag.toTag

/-- § 28 Abs 1 Satz 1 NÖ LAK-WO: Der Wahlvorschlag ist spätestens 60 Tage vor dem Wahltag bis 13 Uhr vorzulegen. Mit `bisDreizehnUhr`
meldet der Aufrufer, ob die Handlung bis 13 Uhr geschah (Pflichtfeld, keine Voreinstellung). Am rechnerischen Tag nach 13 Uhr ist
es ‚nein‘; ist dieser Tag frei, ist auch ein Einlangen bis 13 Uhr ‚offen‘. -/
def wahlvorschlagRechtzeitig (wahltag eingang : Datum) (bisDreizehnUhr : Bool) : Option Wertung :=
  let g := wahltag.toTag - 60
  if !inFassung wahltag || !decide (2000 ≤ eingang.jahr) then none
  else
    let vor := Fristende.vorangehenderTagAvg (Fristende.argKalender .offen) g
    if eingang.toTag = g && !bisDreizehnUhr then some .nein
    else if eingang.toTag = vor && vor < g && !bisDreizehnUhr then some .offen
    else some (rueckwaertsFrist wahltag 60 eingang)

/-- § 33 Abs 1 NÖ LAK-WO: Die Zurückziehung des Wahlvorschlags muss spätestens am 37. Tag vor dem Wahltag einlangen. -/
def zurueckziehungRechtzeitig (wahltag eingang : Datum) : Option Wertung :=
  if !inFassung wahltag then none else some (rueckwaertsFrist wahltag 37 eingang)

/-- § 31 NÖ LAK-WO: Ergänzungsvorschläge und fehlende Erklärungen müssen spätestens am 40. Tag vor dem Wahltag einlangen. Der
Landeswahlleiter kann nach § 8 Abs 4 eine Überschreitung dieses Termins bei Verkehrsstörungen oder sonstigen unabweislichen Gründen
für zulässig erklären (`ueberschreitungZugelassen`, Tatsache). -/
def ergaenzungRechtzeitig (wahltag eingang : Datum) (ueberschreitungZugelassen : Bool) : Option Wertung :=
  if !inFassung wahltag then none
  else if ueberschreitungZugelassen then some .ja
  else some (rueckwaertsFrist wahltag 40 eingang)

/-- § 32 Abs 1 NÖ LAK-WO: Die Landeswahlbehörde schließt die Wahlvorschläge frühestens am 36. und spätestens am 32. Tag vor dem Wahltag ab.
Die Grenzen zählen mit (Abstand `d` in Tagen, `32 ≤ d ≤ 36`). -/
def abschliessungZulaessig (wahltag tag : Datum) : Option Bool :=
  let d := wahltag.toTag - tag.toTag
  if !inFassung wahltag then none
  else some (decide (32 ≤ d) && decide (d ≤ 36))

/-- Beginn der Auflage des Wählerverzeichnisses (§ 18 Abs 1): der 28. Tag nach dem Stichtag. -/
def auflageBeginn (stichtag : Datum) : Datum := Datum.plusTage stichtag 28

/-- § 19 Abs 1 und 2 NÖ LAK-WO: Der Berichtigungsantrag muss innerhalb von 14 Tagen ab Beginn der Einsichtsfrist einlangen. Der Beginn
(der 28. Tag nach dem Stichtag) zählt nicht mit (§ 66 iVm § 32 Abs 1 AVG), das Ende ist der 42. Tag nach dem Stichtag; fällt es auf einen
Samstag, Sonntag oder Feiertag, endet die Frist am nächsten Werktag (§ 33 Abs 2 AVG, sinngemäß nach § 66). Ist der 28. Tag selbst
kein Werktag, kann die Einsichtsfrist (§ 18 Abs 1: fünf Werktage) später beginnen; ein Antrag nach dem gerechneten Ende ist dann `offen`.
`eingang` ist der Tag des Einlangens (§ 19 Abs 2: „einlangen“; der Postlauf zählt mit). Ein Einlangen vor dem 28. Tag nach dem Stichtag
liegt vor dem Beginn der Einsichtsfrist und ist `offen`. -/
def berichtigungRechtzeitig (stichtag eingang : Datum) : Option Wertung :=
  if !inFassung stichtag then none
  else
    let rechnerisch := Datum.plusTage (auflageBeginn stichtag) 14
    some (if !Datum.le (auflageBeginn stichtag) eingang then .offen
      else if Datum.le eingang (Fristende.fristendeAvg33 rechnerisch) then .ja
      else if Fristende.fristendeAvg33 (auflageBeginn stichtag) != auflageBeginn stichtag then .offen
      else .nein)

/-- § 23 Abs 1 NÖ LAK-WO: Die Beschwerde an das Landesverwaltungsgericht ist binnen drei Tagen nach Zustellung der Entscheidung einzubringen
(Zustellungstag nicht mitgerechnet, Verschiebung nach § 33 Abs 2 AVG). `eingang` ist der Tag des Einlangens: § 23 Abs 3 erklärt
§ 19 Abs 2 sinngemäß für anwendbar („noch vor Ablauf der Frist … einlangen“), die Postaufgabe genügt also nicht. Vor der Zustellung
ist `offen`. -/
def beschwerdeRechtzeitig (zustellung eingang : Datum) : Option Wertung :=
  if !inFassung zustellung then none
  else some (if !Datum.le zustellung eingang then .offen
    else if Datum.le eingang (Fristende.fristendeAvg33 (Datum.plusTage zustellung 3)) then .ja else .nein)

/-- § 63 Abs 3 NÖ LAK-WO: Die Anfechtung des verlautbarten Wahlergebnisses ist innerhalb von 14 Tagen nach der Verlautbarung einzubringen
(Verlautbarungstag nicht mitgerechnet, Verschiebung nach § 33 Abs 2 AVG). `eingang` ist der Tag der Postaufgabe (§ 33 Abs 3 AVG,
sinngemäß nach § 66), bei anderer Einbringung der Tag des Einlangens (§ 63 Abs 3 verlangt „einzubringen“ und verweist nicht auf § 19
Abs 2). Vor der Verlautbarung ist `offen`. -/
def anfechtungRechtzeitig (verlautbarung eingang : Datum) : Option Wertung :=
  if !inFassung verlautbarung then none
  else some (if !Datum.le verlautbarung eingang then .offen
    else if Datum.le eingang (Fristende.fristendeAvg33 (Datum.plusTage verlautbarung 14)) then .ja else .nein)

/-- § 64 Abs 3 Satz 1 NÖ LAK-WO: Stichtag für die Wählbarkeit der Ergänzungsmitglieder ist der 1. Jänner des Jahres der Zustellung der Aufforderung. -/
def ergaenzungStichtag (zustellung : Datum) : Datum := ⟨zustellung.jahr, 1, 1⟩

/-- § 60 und § 61 NÖ LAK-WO: Mandate je Wahlvorschlag bei 40 Mandaten (`LWKammer.Wahlzahl.mandate`); `none` vor der Fassung und bei
einem Gleichstand (Los). -/
def mandateAm (wahltag : Datum) (summen : List Nat) : Option (List Nat) :=
  if inFassung wahltag then LWKammer.Wahlzahl.mandate mitglieder summen else none

/-- § 69 Abs 2 NÖ LAK-WO: Höchstbetrag der Geldstrafe in Cent und der Ersatzfreiheitsstrafe in Tagen. Der Schwere-Fall (Abs 1 Z 1 und 6)
ist eine Eingabe; die Subsidiaritätsklausel („wenn darin keine strenger zu bestrafende Handlung gelegen ist“) prüft das Modell nicht. -/
def strafhoechstbetrag (schwerFall : Bool) : Nat × Nat :=
  if schwerFall then (22000, 7) else (7500, 2)

/-! ## Beispiele und Grenzfälle

Wahltag: Sonntag, 21. März 2027 (60 Tage davor Mittwoch, 20. Jänner 2027; 37 Tage davor Freitag, 12. Februar 2027). -/

/-- Beispiel § 28 (Wahltag 21. März 2027): der 60. Tag ist der 20. Jänner 2027, ein Mittwoch. Bis 13 Uhr eingelangt: ‚ja‘. -/
theorem wahlvorschlag_frist_ja : wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 1, 20⟩ true = some .ja := by decide

/-- Grenzfall § 28: am letzten Tag nach 13 Uhr (Werktag) ist der Wahlvorschlag verspätet. -/
theorem wahlvorschlag_nach_dreizehn_nein : wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 1, 20⟩ false = some .nein := by decide

/-- Grenzfall § 28: am Tag davor ist er rechtzeitig, am Tag danach verspätet, auch wenn er um 9 Uhr einlangt. -/
theorem wahlvorschlag_tag_davor_und_danach :
    wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 1, 19⟩ false = some .ja ∧
    wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 1, 21⟩ true = some .nein := by decide

/-- Grenzfall Rückwärtsfrist (Wahltag 7. März 2027): der 60. Tag davor ist der 6. Jänner 2027, ein Feiertag. Am 5. Jänner ist der
Wahlvorschlag rechtzeitig, am 6. Jänner offen, am 7. Jänner verspätet. -/
theorem wahlvorschlag_feiertag_rueckwaerts :
    wahlvorschlagRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 1, 5⟩ true = some .ja ∧
    wahlvorschlagRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 1, 6⟩ true = some .offen ∧
    wahlvorschlagRechtzeitig ⟨2027, 3, 7⟩ ⟨2027, 1, 7⟩ true = some .nein := by decide +kernel

/-- § 31 mit § 8 Abs 4: nach dem 40. Tag verspätet, außer der Landeswahlleiter hat die Überschreitung zugelassen. -/
theorem ergaenzung_ueberschreitung :
    ergaenzungRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 2, 10⟩ false = some .nein ∧
    ergaenzungRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 2, 10⟩ true = some .ja := by decide +kernel

/-- Grenzfall § 19 Abs 1 (Stichtag 1. Februar 2027, Beginn der Einsichtsfrist 1. März 2027): das Ende ist der 15. März 2027 (Montag).
Am 15. März ist der Berichtigungsantrag rechtzeitig, am 16. März nicht. -/
theorem berichtigung_grenze_noe_lak :
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide

/-- Feiertagsverschiebung § 63 Abs 3 (Anfechtung) mit § 33 Abs 2 AVG: Verlautbarung am 15. März 2027, die 14-Tage-Frist endet am
Ostermontag, 29. März 2027 (Ostern: 28. März 2027). Das Ende verschiebt sich auf Dienstag, 30. März. -/
theorem anfechtung_ostermontag :
    anfechtungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    anfechtungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ = some .nein := by decide

/-- § 23 (Zustellung am Montag, 15. März 2027): das Ende ist der 18. März; ein Einlangen am 19. März ist verspätet, ein Einlangen
vor der Zustellung offen. -/
theorem beschwerde_grenze_noe_lak :
    beschwerdeRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = some .offen ∧ beschwerdeRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    beschwerdeRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ = some .ja ∧ beschwerdeRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 19⟩ = some .nein := by
  decide

/-- Vor dem Beginn der Einsichtsfrist (1. März 2027) oder vor der Verlautbarung ist das Ergebnis offen, am ersten Tag rechtzeitig. -/
theorem vor_fristbeginn_offen_noe_lak :
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ = some .offen ∧ berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    anfechtungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = some .offen ∧ anfechtungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja := by
  decide

/-- § 64 Abs 3: der Stichtag der Wählbarkeit ist der 1. Jänner des Zustellungsjahres (Zustellung am 3. Mai 2027: 1. Jänner 2027). -/
theorem ergaenzung_stichtag_beispiel : ergaenzungStichtag ⟨2027, 5, 3⟩ = ⟨2027, 1, 1⟩ := by decide

/-- § 32 Abs 1: die Abschließung ist vom 36. bis zum 32. Tag vor dem Wahltag möglich; die Grenzen zählen mit. -/
theorem abschliessung_grenzen :
    abschliessungZulaessig ⟨2027, 3, 21⟩ ⟨2027, 2, 13⟩ = some true ∧
    abschliessungZulaessig ⟨2027, 3, 21⟩ ⟨2027, 2, 17⟩ = some true ∧
    abschliessungZulaessig ⟨2027, 3, 21⟩ ⟨2027, 2, 12⟩ = some false ∧
    abschliessungZulaessig ⟨2027, 3, 21⟩ ⟨2027, 2, 18⟩ = some false := by decide

/-- Vor der geltenden Fassung antwortet das Modell `none`, nie ‚nein‘ (§ 19 seit 11. November 2025). -/
theorem mandate_vor_fassung_noe_lak : mandateAm ⟨2025, 11, 10⟩ [100, 60, 30] = none := by decide

/-- Strafhöchstbeträge (§ 69 Abs 2): 220 Euro und eine Woche Ersatzfreiheitsstrafe im Schwere-Fall, sonst 75 Euro und zwei Tage. -/
theorem strafhoechstbetrag_beispiel :
    strafhoechstbetrag true = (22000, 7) ∧ strafhoechstbetrag false = (7500, 2) := by decide

/-- Die 14 Tage beim Berichtigungsantrag und bei der Anfechtung; beginnt die Einsichtsfrist an einem freien Tag, ist ein
Antrag nach dem gerechneten Ende offen. -/
theorem fristen_vierzehn_tage_noe_lak :
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    berichtigungRechtzeitig ⟨2027, 2, 6⟩ ⟨2027, 3, 23⟩ = some .offen ∧
    anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    berichtigungRechtzeitig ⟨2027, 2, 3⟩ ⟨2027, 3, 17⟩ = some .ja ∧
    anfechtungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = some .ja := by decide +kernel

end AustrianLawLean.NOeLAKWO.Wahl
