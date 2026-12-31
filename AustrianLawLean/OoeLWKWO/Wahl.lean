import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LWKammer.Wahlzahl

/-!
# Oö. Landwirtschaftskammerwahlordnung 1973: Wahlrecht, Wählbarkeit, Fristen, Berichtigung und Mandate (§§ 2, 3, 13, 15, 17, 18, 39, 40, 43)

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026, CC BY 4.0. Oö. Landwirtschaftskammerwahlordnung 1973
(Gesetzesnummer `10000102`). Dokumentnummern: § 2 `LOO40015378`, § 3 `LOO12001204`, § 13 `LOO40015385`, § 15 `LOO40015386`,
§ 17 `LOO40015388`, § 18 `LOO40026399`, § 39 `LOO12001241`, § 40 `LOO40015406`, § 43 `LOO12001245`.

## Geltungsbeginn

Das Modell gilt für Wahlen, deren Tage ab dem 1. September 2025 liegen (`fassungBeginn`): an diesem Tag trat die
geltende Fassung von § 18 in Kraft. Die Fristfunktionen (Wahlvorschlag, Abschluss, Berichtigung, Einwendungen, Beschwerde, § 40) antworten davor mit `none`; die übrigen Regeln (§§ 2, 3, 39)
nehmen keinen solchen Schnitt vor; sie und § 43 gelten seit 1973 bzw. 2014 unverändert, die früheren Fassungen der § 2 und § 13 bis 17 sind nicht gelesen.

Zitate:
* **§ 2 Abs 2 lit a** (`LOO40015378`): „… dass sie spätestens am Tag der Wahl das 16. Lebensjahr vollenden;“
* **§ 2 Abs 4** (`LOO40015378`): „Ob die Voraussetzungen nach Abs. 1 bis 3 zutreffen, ist, abgesehen vom Wahlalter, nach dem Tag der Wahlausschreibung zu beurteilen.“
* **§ 2 Abs 5 Satz 1** (`LOO40015378`): „… die spätestens am Tag der Wahl das 18. Lebensjahr vollenden.“
* **§ 3 Abs 3** (`LOO12001204`): „Wahltag muß ein Sonn- oder gesetzlicher Feiertag sein. Zwischen Stichtag und Wahltag müssen mindestens zehn Wochen liegen.“
* **§ 13 Abs 1** (`LOO40015385`): „Wählergruppen, die sich an der Wahlwerbung beteiligen, haben ihre Wahlvorschläge spätestens am 35. Tag vor dem Wahltag der Hauptwahlbehörde vorzulegen.“
* **§ 13 Abs 2 und Abs 3 lit b** (`LOO40015385`): „Der Wahlvorschlag muß von wenigstens hundert Wahlberechtigten eigenhändig unterschrieben sein …“ „… eine Liste von höchstens 93 Wahlwerbern …“
* **§ 15 Abs 1** (`LOO40015386`): „Am 23. Tag vor dem Wahltag hat die Hauptwahlbehörde die Wahlvorschläge abzuschließen …“
* **§ 17 Abs 1** (`LOO40015388`): „Das Wählerverzeichnis ist am 28. Tag nach dem Stichtag von der Gemeinde durch 14 Tage in einem allgemein zugänglichen Amtsraum … zur öffentlichen Einsichtnahme aufzulegen.“
* **§ 18 Abs 1** (`LOO40026399`): „… innerhalb der Auflagefrist (§ 17 Abs. 1) … bei der Gemeinde einen Berichtigungsantrag stellen.“
* **§ 18 Abs 4 Satz 2** (`LOO40026399`): „In der Verständigung ist darauf hinzuweisen, dass binnen drei Tagen schriftlich oder mündlich bei der Gemeinde Einwendungen vorgebracht werden können.“
* **§ 18 Abs 6 Satz 1** (`LOO40026399`): „… binnen drei Tagen nach Zustellung der Entscheidung begründete Beschwerde bei der Gemeinde, bei der die Sprengelwahlbehörde eingerichtet ist, einbringen.“
* **§ 39 Abs 2 bis 5** (`LOO12001241`): siehe `LWKammer.Wahlzahl`; „Als Wahlzahl gilt die Zahl, welche der Größenordnung nach die fünfunddreißigste ist.“ (Abs 3).
* **§ 40 Abs 1 und 2** (`LOO40015406`): „… innerhalb von zwei Wochen nach Kundmachung des Wahlergebnisses (§ 38 Abs. 3) …“ „… innerhalb von drei Tagen nach Kundmachung des Wahlergebnisses …“
* **§ 43 Abs 1 bis 3** (`LOO12001245`): „Der Beginn und Lauf einer Frist wird durch Sonn- oder gesetzliche Feiertage nicht behindert.“ „Fällt das Ende einer Frist auf einen Sonn- oder gesetzlichen Feiertag, so ist dieser als letzter Tag der Frist anzusehen.“ „Die Tage des Postenlaufes werden in die Frist eingerechnet.“

**Zählweise (Annahmen).** Die Verordnung enthält für Fristen keine Verschiebung nach Werktagen: § 43 Abs 2 setzt das Ende
auf einen Sonn- oder Feiertag fest und verschiebt es nicht. Bei Fristen ab einem Ereignis (Kundmachung, Zustellung) zählt dessen Tag nicht mit (Lesart, wie § 32 Abs 1 AVG); die
Auflagefrist des § 17 ist dagegen die Zeit der Auflage selbst, ihr erster Tag zählt mit. Die „zehn Wochen“ des § 3 Abs 3 rechnet das
Modell als 70 volle Tage zwischen Stichtag und Wahltag (Abstand ab 71 Tagen `ja`); ein Abstand von genau 70 Tagen ist `offen`. Das Lebensalter „am Tag der Wahl
vollendet“ rechnet das Modell als Geburtstag bis zum Wahltag (`Datum.vollendetAmAnfang`, Beginn des Geburtstags nach § 903 Satz 1 ABGB):
bei einem Geburtstag am Tag nach der Wahl ist das Ergebnis `offen`, ab zwei Tagen danach `nein`. Postlaufzeiten (§ 43 Abs 3) und der Einlangenstempel liegen nicht im Modell:
Das Modell prüft das Datum des Einlangens, das der Aufrufer eingibt.

**Nicht modelliert:** Ausschluss und Verurteilungsfolgen (§ 2 Abs 2 lit a, Abs 5 Satz 1 zum Landtagswahlrecht: Eingabe), Mitgliedschaft
einer juristischen Person und die Vertreterin oder der Vertreter (§ 2 Abs 2 lit b, Abs 5 Satz 2: Personen, nicht Gesellschaften),
Wählerverzeichnis und Zuständigkeit der Gemeinden (§§ 16, 17 Abs 2 bis 4, 18 Abs 2 und 3, 4 Satz 1, 5 und 7 bis 9, 19; die
Entscheidungsfristen der Behörden und des Landesverwaltungsgerichts sind keine Fristen der Betroffenen), Wahlbehörden (§§ 4 bis 12), Koppelung
(§ 13 Abs 4), Wahlwerbung und Anordnung der Liste (§§ 14, 15 Abs 2 bis 5), Wahlkarte und Briefwahl (§§ 22, 28a, 30), Stimmabgabe
und Ungültigkeit (§§ 21 bis 37), Wahlergebnis und Kundmachung in den Fristen des § 38 (außer § 40), Wiederholungswahl (§ 42).

## Rechtsprechung

Zu den hier gerechneten Fristen und zur Mandatsverteilung führt das RIS keine Rechtssätze (Abfragen am 31. Dezember 2026).

## Frühjahr 2020

Die Hemmung und Verlängerung von Fristen durch COVID-19-VwBG (§§ 1, 2, 6) und 1. COVID-19-JuBG (§§ 1, 2) für den Zeitraum vom
22. März bis 30. April 2020 betrifft nur Fristen, die in diesem Zeitraum enden oder laufen. Die Fristfunktionen rechnen nur Tage ab
dem Beginn der Fassung (2025) und geben davor `none` aus; die Hemmung ist daher für die gerechneten Fristen ausgeschlossen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 13, 15, 17, 18 (Berichtigung, Einwendungen, Beschwerde), 39, 40, 43 Oö LWKWO 1973 | `wahlberechtigt_grenze`, `wahlvorschlag_frist_grenze`, `anfechtung_frist_grenze`, `berichtigung_grenze_ooe_lwk`

namespace AustrianLawLean.OoeLWKWO.Wahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag der geltenden Fassung von § 18 (seit 1. September 2025, `LOO40026399`). -/
def fassungBeginn : Datum := ⟨2025, 9, 1⟩

/-- Gilt die geltende Fassung von § 18 am Tag `t`? -/
def inFassung (t : Datum) : Bool := decide (2000 ≤ t.jahr) && Datum.le fassungBeginn t

/-- Zahl der zu wählenden Mitglieder der Vollversammlung (§ 1, Überschrift: ‚Wahl von 35 Mitgliedern der Vollversammlung‘). -/
def mitglieder : Nat := 35

/-- Das `n`-te Lebensjahr ist am Wahltag vollendet: `ja`, wenn der Geburtstag bis zum Wahltag liegt (Beginn des Geburtstags);
`offen`, wenn der Geburtstag auf den Tag nach der Wahl fällt (die Lesart ‚vollendet mit Ablauf des Vortags des Geburtstags‘,
VwGH 95/08/0240, ergäbe am Wahltag „vollendet“); sonst `nein`. -/
def alterErreicht (geburt wahltag : Datum) (n : Nat) : Wertung :=
  if Datum.vollendetAmAnfang geburt wahltag n then .ja
  else if Datum.vollendetBisAblauf geburt wahltag n then .offen
  else .nein

/-- Wahlberechtigt (§ 2 Abs 2 lit a und Abs 4) für eine natürliche Person: Sie ist am Tag der Wahlausschreibung Kammermitglied
(`mitgliedAmAusschreibung`, Tatsache), hat keinen Wahlausschließungsgrund (`ausgeschlossen`, Tatsache) und hat spätestens am Tag der
Wahl (`wahltag`) das 16. Lebensjahr vollendet (`alterErreicht`). -/
def wahlberechtigt (geburt wahltag : Datum) (mitgliedAmAusschreibung ausgeschlossen : Bool) : Wertung :=
  if !mitgliedAmAusschreibung || ausgeschlossen then .nein else alterErreicht geburt wahltag 16

/-- Wählbar (§ 2 Abs 5 Satz 1) für eine natürliche Person: Kammermitglied am Tag der Wahlausschreibung, Staatsbürgerschaft oder
Staatsangehörigkeit eines EU- oder EWR-Staats, kein Ausschlussgrund und das 18. Lebensjahr spätestens am Tag der Wahl vollendet. -/
def waehlbar (geburt wahltag : Datum) (mitgliedAmAusschreibung staatsbuergerOderEu ausgeschlossen : Bool) : Wertung :=
  if !mitgliedAmAusschreibung || !staatsbuergerOderEu || ausgeschlossen then .nein
  else alterErreicht geburt wahltag 18

/-- § 3 Abs 3 Satz 2: zwischen Stichtag und Wahltag liegen mindestens zehn Wochen. Ab 71 Tagen Abstand (70 volle Tage dazwischen) `ja`,
bei genau 70 Tagen `offen` (Zählweise nicht geregelt), darunter `nein`. -/
def stichtagZulaessig (stichtag wahltag : Datum) : Wertung :=
  if !decide (2000 ≤ stichtag.jahr) then .offen
  else if decide (stichtag.toTag + 71 ≤ wahltag.toTag) then .ja
  else if decide (stichtag.toTag + 70 = wahltag.toTag) then .offen
  else .nein

/-- § 3 Abs 3 Satz 1: der Wahltag ist ein Sonntag oder gesetzlicher Feiertag (`feiertag`, Tatsache: Pflichtfeld, keine Voreinstellung). -/
def wahltagZulaessig (wahltag : Datum) (feiertag : Bool) : Bool := decide (Datum.wochentag wahltag = 6) || feiertag

/-- § 13 Abs 2: mindestens 100 eigenhändige Unterschriften. Die Obergrenze von 93 Wahlwerbern (§ 13 Abs 3 lit b) ist keine
Voraussetzung der Einreichung: überzählige Wahlwerber werden nach § 14 Abs 6 gestrichen; das Modell rechnet das nicht. -/
def wahlvorschlagFormal (unterschriften : Nat) : Bool := decide (100 ≤ unterschriften)

/-- § 13 Abs 1: der Wahlvorschlag muss spätestens am 35. Tag vor dem Wahltag einlangen. Tage ohne Werktag-Verschiebung (§ 43 Abs 2). -/
def wahlvorschlagRechtzeitig (wahltag eingang : Datum) : Option Bool :=
  if !inFassung wahltag then none
  else some (Datum.le eingang (Datum.ofTag (wahltag.toTag - 35)))

/-- § 15 Abs 1: am 23. Tag vor dem Wahltag schließt die Hauptwahlbehörde die Wahlvorschläge ab. -/
def abschlussTag (wahltag : Datum) : Option Datum :=
  if !inFassung wahltag then none else some (Datum.ofTag (wahltag.toTag - 23))

/-- § 17 Abs 1 und § 18 Abs 1: Die Auflagefrist von 14 Tagen beginnt am 28. Tag nach dem Stichtag und endet am 41. Tag danach
(der Beginn zählt mit, weil „am 28. Tag … durch 14 Tage“ die Auflagefrist selbst ist). Ein Berichtigungsantrag ist rechtzeitig, wenn er
bis dahin einlangt (§ 43 Abs 2: kein Verschieben). Ein Einlangen vor Beginn der Auflage ist `offen`. `none` vor der Fassung von § 18. -/
def berichtigungRechtzeitig (stichtag eingang : Datum) : Option Wertung :=
  if !inFassung stichtag then none
  else some (if !Datum.le (Datum.plusTage stichtag 28) eingang then .offen
    else if Datum.le eingang (Datum.plusTage stichtag 41) then .ja else .nein)

/-- § 18 Abs 4 Satz 2: Wer verständigt wird, dass gegen seine Aufnahme oder Nichtaufnahme ein Berichtigungsantrag gestellt wurde, kann
„binnen drei Tagen“ Einwendungen bei der Gemeinde vorbringen (Lesart: ab der Verständigung, deren Tag nicht mitzählt; der Text nennt den
Fristbeginn nicht ausdrücklich). Ein Ende auf einem Sonn- oder Feiertag bleibt (§ 43 Abs 2). Vor der Verständigung ist `offen`. -/
def einwendungRechtzeitig (verstaendigung eingang : Datum) : Option Wertung :=
  if !inFassung verstaendigung then none
  else some (if !Datum.le verstaendigung eingang then .offen
    else if Datum.le eingang (Datum.plusTage verstaendigung 3) then .ja else .nein)

/-- § 18 Abs 6 Satz 1: Die begründete Beschwerde bei der Gemeinde ist „binnen drei Tagen nach Zustellung der Entscheidung“ einzubringen
(Zustellungstag nicht mitgerechnet, § 43 Abs 2 und 3: kein Verschieben, der Postlauf zählt mit). `begruendet`: die Beschwerde enthält
eine Begründung. Vor der Zustellung ist `offen`. -/
def beschwerdeZulaessig (zustellung eingang : Datum) (begruendet : Bool) : Option Wertung :=
  if !inFassung zustellung then none
  else some (if !begruendet then .nein else if !Datum.le zustellung eingang then .offen
    else if Datum.le eingang (Datum.plusTage zustellung 3) then .ja else .nein)

/-- § 40 Abs 2 (Einspruch der Zustellungsbevollmächtigten gegen die ziffernmäßige Ermittlung): innerhalb von drei Tagen nach der Kundmachung
(Lesart: der Tag der Kundmachung zählt nicht mit). Vor der Kundmachung ist `offen`. `none` vor `fassungBeginn`. -/
def anfechtungDreiTage (kundmachung eingang : Datum) : Option Wertung :=
  if !inFassung kundmachung then none
  else some (if !Datum.le kundmachung eingang then .offen
    else if Datum.le eingang (Datum.plusTage kundmachung 3) then .ja else .nein)

/-- § 40 Abs 1: die Gültigkeit der Wahl in einzelnen Sprengeln ist innerhalb von zwei Wochen nach der Kundmachung anzufechten
(Lesart wie oben: Kundmachungstag nicht mitgerechnet). Vor der Kundmachung ist `offen`. `none` vor `fassungBeginn`. -/
def gueltigkeitZweiWochen (kundmachung eingang : Datum) : Option Wertung :=
  if !inFassung kundmachung then none
  else some (if !Datum.le kundmachung eingang then .offen
    else if Datum.le eingang (Datum.plusTage kundmachung 14) then .ja else .nein)

/-- § 39 Abs 2 bis 5: Mandate je Wählergruppe bei 35 Mandaten (`LWKammer.Wahlzahl.mandate`); `none` bei einem Gleichstand (das Los der
jüngsten Mitglieder der Hauptwahlbehörde, § 39 Abs 5). -/
def mandateAm (summen : List Nat) : Option (List Nat) := LWKammer.Wahlzahl.mandate mitglieder summen

/-! ## Beispiele und Grenzfälle -/

/-- Grenze des Wahlalters (§ 2 Abs 2 lit a), Wahltag Sonntag 14. Juni 2026: Wer an diesem Tag 16 wird, ist wahlberechtigt (`ja`); wer
am Tag danach Geburtstag hat, `offen` (Vollendung mit Ablauf des Vortags); zwei Tage danach `nein`. -/
theorem wahlberechtigt_grenze :
    wahlberechtigt ⟨2010, 6, 14⟩ ⟨2026, 6, 14⟩ true false = .ja ∧
    wahlberechtigt ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true false = .offen ∧
    wahlberechtigt ⟨2010, 6, 16⟩ ⟨2026, 6, 14⟩ true false = .nein := by decide

/-- Ausschluss und Nichtmitgliedschaft am Tag der Ausschreibung ergeben ‚nein‘, auch mit richtigem Alter. -/
theorem wahlberechtigt_ausgeschlossen :
    wahlberechtigt ⟨2000, 1, 1⟩ ⟨2026, 6, 15⟩ false false = .nein ∧
    wahlberechtigt ⟨2000, 1, 1⟩ ⟨2026, 6, 15⟩ true true = .nein := by decide

/-- Wählbarkeit mit 18 (§ 2 Abs 5 Satz 1), Wahltag 14. Juni 2026: Geburtstag am Wahltag `ja`, am Tag danach `offen`, zwei Tage danach
`nein`. -/
theorem waehlbar_grenze :
    waehlbar ⟨2008, 6, 14⟩ ⟨2026, 6, 14⟩ true true false = .ja ∧
    waehlbar ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ true true false = .offen ∧
    waehlbar ⟨2008, 6, 16⟩ ⟨2026, 6, 14⟩ true true false = .nein := by decide

/-- Grenze Stichtag (§ 3 Abs 3), Wahltag 21. März 2027: 9. Jänner (71 Tage Abstand) `ja`, 10. Jänner (70 Tage) `offen`, 11. Jänner `nein`. -/
theorem stichtag_grenze_ooe_lwk :
    stichtagZulaessig ⟨2027, 1, 9⟩ ⟨2027, 3, 21⟩ = .ja ∧
    stichtagZulaessig ⟨2027, 1, 10⟩ ⟨2027, 3, 21⟩ = .offen ∧
    stichtagZulaessig ⟨2027, 1, 11⟩ ⟨2027, 3, 21⟩ = .nein := by decide +kernel

/-- Wahltag (§ 3 Abs 3 Satz 1): der 21. März 2027 ist ein Sonntag; der 20. März 2027 nicht. Ein Feiertag ist eine Eingabe. -/
theorem wahltag_beispiel :
    wahltagZulaessig ⟨2027, 3, 21⟩ false = true ∧
    wahltagZulaessig ⟨2027, 3, 20⟩ false = false ∧
    wahltagZulaessig ⟨2027, 3, 20⟩ true = true := by decide

/-- Grenze des Wahlvorschlags (§ 13 Abs 1): 35 Tage vor dem Wahltag 21. März 2027 ist der 14. Februar 2027 (Sonntag, kein Verschieben nach
§ 43 Abs 2). Am 14. Februar ist der Vorschlag rechtzeitig, am 15. Februar nicht. -/
theorem wahlvorschlag_frist_grenze :
    wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 2, 14⟩ = some true ∧
    wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 2, 15⟩ = some false := by decide

/-- Formalien (§ 13 Abs 2): 100 Unterschriften sind genug, 99 nicht. -/
theorem wahlvorschlag_formal_grenze :
    wahlvorschlagFormal 100 = true ∧ wahlvorschlagFormal 99 = false := by decide

/-- Abschluss (§ 15 Abs 1): 23 Tage vor dem Wahltag 21. März 2027 ist der 26. Februar 2027. -/
theorem abschluss_beispiel : abschlussTag ⟨2027, 3, 21⟩ = some ⟨2027, 2, 26⟩ := by decide +kernel

/-- Auflagefrist (§ 17 Abs 1, § 18 Abs 1): Stichtag 1. Februar 2027. Die Auflage beginnt am 1. März 2027 (28. Tag) und dauert 14 Tage
bis einschließlich 14. März 2027. Am 14. März ist der Berichtigungsantrag rechtzeitig, am 15. März nicht. -/
theorem berichtigung_grenze_ooe_lwk :
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 14⟩ = some .ja ∧
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .nein := by decide

/-- Vor der Fassung von § 18 (vor 1. September 2025) antwortet das Modell `none`, nie ‚nein‘. -/
theorem berichtigung_vor_fassung : berichtigungRechtzeitig ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = none := by decide

/-- Anfechtung (§ 40 Abs 2, Lesart: Kundmachung nicht mitgerechnet): Kundmachung am 15. März 2027 ergibt den 18. März 2027 als letzten Tag
der Drei-Tage-Frist. Am 18. März ist der Einspruch rechtzeitig, am 19. März nicht. -/
theorem anfechtung_frist_grenze :
    anfechtungDreiTage ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ = some .ja ∧
    anfechtungDreiTage ⟨2027, 3, 15⟩ ⟨2027, 3, 19⟩ = some .nein ∧
    anfechtungDreiTage ⟨2020, 3, 20⟩ ⟨2020, 4, 1⟩ = none := by decide

/-- Zwei Wochen (§ 40 Abs 1): Kundmachung 15. März 2027, letzter Tag 29. März. -/
theorem gueltigkeit_frist_grenze :
    gueltigkeitZweiWochen ⟨2027, 3, 15⟩ ⟨2027, 3, 29⟩ = some .ja ∧ gueltigkeitZweiWochen ⟨2027, 3, 15⟩ ⟨2027, 3, 30⟩ = some .nein ∧
    gueltigkeitZweiWochen ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = some .offen ∧ gueltigkeitZweiWochen ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    gueltigkeitZweiWochen ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = none := by decide

/-- § 18 Abs 4 und 6: je drei Tage (Verständigung oder Zustellung am 15. März 2027, letzter Tag 18. März); eine Beschwerde ohne
Begründung ist nicht zulässig. -/
theorem drei_tage_berichtigungsverfahren :
    einwendungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = some .offen ∧ einwendungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    einwendungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ = some .ja ∧ einwendungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 19⟩ = some .nein ∧
    einwendungRechtzeitig ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = none ∧
    beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ true = some .offen ∧ beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ true = some .ja ∧
    beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ true = some .ja ∧ beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 19⟩ true = some .nein ∧
    beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ false = some .nein ∧ beschwerdeZulaessig ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ true = none := by
  decide

/-- Vor dem Beginn der Auflage (1. März 2027) oder vor der Kundmachung ist das Ergebnis offen. -/
theorem vor_fristbeginn_offen_ooe_lwk :
    berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 28⟩ = some .offen ∧ berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    anfechtungDreiTage ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = some .offen ∧ anfechtungDreiTage ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ = some .ja := by
  decide

/-- Mandate (§ 39 Abs 2 bis 5): 35 Mandate bei zwei Gruppen mit 35 und 35 Stimmen ist ein Gleichstand an der Wahlzahl: das Modell gibt `none`. -/
theorem mandate_gleichstand : mandateAm [35, 35] = none := by decide

end AustrianLawLean.OoeLWKWO.Wahl
