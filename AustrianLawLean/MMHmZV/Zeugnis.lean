import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ausbildungsbestätigungen und Zeugnisse nach der Medizinischer Masseur- und Heilmasseur-Zeugnisverordnung

Gesetzesnummer `20005139`. Geltende Fassung am 29. Dezember 2026 (Gesamttext aus dem RIS). Die Verordnung regelt Form und Inhalt der
Zeugnisse und Ausbildungsbestätigungen nach dem Medizinischer Masseur- und Heilmasseurgesetz. Sie ist eine Vordruck-Verordnung: Die
Anlagen 1 bis 17 sind Muster. Formalisiert wird hier nur, welche Bestätigung und welches Zeugnis nach welchem Paragraphen auszustellen
sind, wann sie auszufolgen sind und welche Frist dafür gilt. Der Inhalt der Muster (Angaben, Beurteilungen) ist nicht modelliert.

Fassung: RIS, Gesetzesnummer `20005139`: § 1 (`NOR40174841`), § 2 (`NOR40085119`), § 3 (`NOR40174838`), § 4 (`NOR40085121`),
§ 5 (`NOR40085122`), § 6 (`NOR40085123`), § 7 (`NOR40085124`), § 7a (`NOR40174840`), § 10 (`NOR40174839`).

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 2 Abs 1:** „Nach erfolgreich abgelegter kommissioneller Prüfung zum medizinischen Masseur/zur medizinischen Masseurin sind eine
  Ausbildungsbestätigung und ein Zeugnis gemäß dem Muster der Anlagen 1 und 2 auszustellen.“
* **§ 2 Abs 4:** „Die Ausbildungsbestätigung und das Zeugnis sind den Absolventen und Absolventinnen durch den fachspezifischen und
  organisatorischen Leiter/die fachspezifische und organisatorische Leiterin spätestens vier Wochen nach Abschluss der Ausbildung bzw.
  der erfolgreichen Absolvierung der kommissionellen Prüfung auszufolgen.“
* **§ 2 Abs 5:** „Personen, die eine Ausbildung zum medizinischen Masseur/zur medizinischen Masseurin nicht erfolgreich abgeschlossen
  haben, ist über Verlangen ... eine Bestätigung über die absolvierte theoretische und praktische Ausbildung einschließlich absolvierter
  Prüfungen auszustellen.“
* **§ 1 Abs 1:** Die Verordnung regelt sechs Ausbildungen (Z 1 bis 6: medizinischer Masseur, Heilmasseur, Lehraufgaben, Spezialqualifikation
  Elektrotherapie, Spezialqualifikation Hydro- und Balneotherapie, Spezialqualifikation Basismobilisation); die verkürzte Ausbildung nach
  § 26 MMHmG regelt § 3.
* **§ 10:** „Die § 1 Abs. 1 und § 7a in der Fassung der Verordnung BGBl. II Nr. 271/2015 treten mit 1. September 2015 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Verordnung gilt in der Fassung vom 1. 12. 2006; für frühere Abschlüsse gibt das Modell kein Ergebnis aus (`offenVorFassung`, `offen`). Die Spezialqualifikation Basismobilisation (§ 7a) und ihre Nennung in § 1 Abs 1 gelten
erst seit 1. 9. 2015 (BGBl. II Nr. 271/2015, § 10). Für eine Prüfung vor diesem Tag gibt das Modell bei der Basismobilisation `offenVorFassung`
aus, nicht ‚keine Pflicht‘.
§ 3 (verkürzte Ausbildung) wurde mit Wirkung 23. 9. 2015 geändert (Abs 4 bis 6 aufgehoben). Der Wortlaut der Abs 1 bis 3 der älteren Fassung
stimmt im Text mit der geltenden überein; das Modell bleibt vorsichtig: Für eine verkürzte Ausbildung vor dem 23. 9. 2015 gibt das Modell deshalb `offenVorFassung` aus.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Die Suche nach der Verordnung beim VwGH, bei den Landesverwaltungsgerichten und beim VfGH ergab keine
Treffer. Die Modelle beruhen allein auf dem Wortlaut.

## Lesarten

* **Welches Dokument (§§ 2 bis 7a):** Nach erfolgreicher kommissioneller Prüfung sind beide Dokumente auszustellen (Bestätigung und Zeugnis).
  Nach nicht erfolgreicher Ausbildung ist nur eine Bestätigung über die absolvierte Ausbildung auszustellen, und zwar auf Verlangen.
  Ohne Verlangen besteht keine Ausstellungspflicht (`keinePflicht`). Das Modell zählt Ausbildungsbestätigung und Zeugnis als Paar.
* **Frist für die Ausfolgung (§ 2 Abs 4, sinngemäß § 3 Abs 2 und die Abs 4 der §§ 4 bis 7a):** „spätestens vier Wochen nach“ dem
  Abschluss bzw. der erfolgreichen Prüfung. Die Verordnung nennt keine Folge für eine Überschreitung. Das Modell rechnet die vier Wochen als
  28 Tage und behandelt ein Ende am Wochenende oder Feiertag wie die Behörden-Höchstfrist: zwischen dem rechnerischen und dem verschobenen Tag
  `offen`. Ob die Verordnung eine Verschiebung meint, sagt sie nicht (Lesart).
* **Keine COVID-19-Hemmung:** Die vier Wochen sind keine Frist in einem Verfahren vor einer Behörde; die Hemmung nach dem COVID-19-VwBG
  (22. 3. bis 30. 4. 2020) gilt dafür nicht, und das Modell rechnet ohne sie.
* **Maßgeblicher Tag:** Die Verordnung nennt den „Abschluss der Ausbildung bzw. der erfolgreichen Absolvierung der kommissionellen Prüfung“. Das Modell
  nimmt den Tag, den der Aufrufer als maßgeblich angibt (Eingabe).
* **Keine Vordrucke als Ergebnis:** Die Anlagen (Muster) sind Vordrucke. Das Modell sagt, welches Muster zu verwenden ist (§§ 2 bis 7a),
  nicht was es enthält.

## Befunde

* **Die Verordnung verlangt ein Zeugnis nur nach bestandener Prüfung (`ohne_erfolg_kein_zeugnis`):** Ohne erfolgreiche Prüfung wird nie ein
  Zeugnis ausgestellt, nur eine Bestätigung auf Verlangen.
* **Die vier Wochen haben keine genannte Folge:** Das Modell gibt für die Frist nur eine Auskunft, ob sie gehalten ist (`ausfolgungW`),
  und keine Rechtsfolge.

## Nicht modelliert

@nicht-modelliert 20005139/p1/abs2: Ausstellung mit automationsunterstützter Datenverarbeitung und DVR-Nummer (Form).
@nicht-modelliert 20005139/p2/abs2: Unterschrift der Ausbildungsbestätigung durch die Leiter und das Rundsiegel (Form).
@nicht-modelliert 20005139/p2/abs3: Unterschrift des Zeugnisses durch Vorsitz, Leiter und Rundsiegel (Form).
@nicht-modelliert 20005139/p3/abs2: Unterschrift und Rundsiegel der verkürzten Ausbildung (Form; der Verweis auf § 2 Abs 4 wird im Modell gerechnet).
@nicht-modelliert 20005139/p4/abs2: Unterschrift und Rundsiegel der Heilmasseur-Bestätigung (Form).
@nicht-modelliert 20005139/p4/abs3: Unterschrift des Zeugnisses zum Heilmasseur (Form).
@nicht-modelliert 20005139/p5/abs2: Unterschrift und Rundsiegel der Bestätigung für Lehraufgaben (Form).
@nicht-modelliert 20005139/p5/abs3: Unterschrift des Zeugnisses für Lehraufgaben (Form).
@nicht-modelliert 20005139/p6/abs2: Unterschrift und Rundsiegel der Bestätigung zur Elektrotherapie (Form).
@nicht-modelliert 20005139/p6/abs3: Unterschrift des Zeugnisses zur Elektrotherapie (Form).
@nicht-modelliert 20005139/p7/abs2: Unterschrift und Rundsiegel der Bestätigung zur Hydro- und Balneotherapie (Form).
@nicht-modelliert 20005139/p7/abs3: Unterschrift des Zeugnisses zur Hydro- und Balneotherapie (Form).
@nicht-modelliert 20005139/p7a/abs2: Unterschrift und Rundsiegel der Bestätigung zur Basismobilisation (Form).
@nicht-modelliert 20005139/p7a/abs3: Unterschrift des Zeugnisses zur Basismobilisation (Form).
@nicht-modelliert 20005139/p8/abs1: Bestätigung über die Ergänzungsausbildung nach dem Nostrifikationsbescheid (Muster Anlage 15; keine Frist).
@nicht-modelliert 20005139/p8/abs2: Beurteilung und Unterschrift der Ergänzungsprüfungen (Form).
@nicht-modelliert 20005139/p9/abs1: Bestätigung über Anpassungslehrgang und Eignungsprüfung (Muster Anlagen 16 und 17; keine Frist).
@nicht-modelliert 20005139/p9/abs2: Beurteilung und Unterschrift der Anpassungslehrgänge und Eignungsprüfungen (Form).

Die Anlagen 1 bis 17 (Muster) sind Vordrucke: Inhalt und Angaben nicht modelliert. § 10 (Inkrafttreten) wirkt nur über das Datum
‚Geltungsbeginn‘. Die Abs 5 der §§ 4 bis 7a rechnet das Modell wie § 2 Abs 5 (Bestätigung auf Verlangen); ihr Inhalt ist verschieden und nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 7a, 10 Medizinischer Masseur- und Heilmasseur-Zeugnisverordnung | `ausstellung`, `ausfolgungW`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende

namespace AustrianLawLean.MMHmZV.Zeugnis

/-- @key 20005139/p1/abs1
Die Ausbildungen: die sechs nach § 1 Abs 1 und die verkürzte Ausbildung nach § 3. -/
inductive Ausbildung where
  /-- § 2: Ausbildung zum medizinischen Masseur. -/
  | medMasseur
  /-- § 3: verkürzte Ausbildung nach § 26 MMHmG (geändert 23. 9. 2015). -/
  | verkuerzt
  /-- § 4: Heilmasseur. -/
  | heilmasseur
  /-- § 5: Lehraufgaben. -/
  | lehr
  /-- § 6: Spezialqualifikation Elektrotherapie. -/
  | elektro
  /-- § 7: Spezialqualifikation Hydro- und Balneotherapie. -/
  | hydro
  /-- § 7a: Spezialqualifikation Basismobilisation (seit 1. 9. 2015). -/
  | basis
  deriving DecidableEq, Repr

/-- Das auszustellende Dokumentenpaar: Ausbildungsbestätigung und Zeugnis, oder nur die Bestätigung über die Ausbildung, oder keines. -/
inductive Ergebnis where
  /-- Ausbildungsbestätigung und Zeugnis nach erfolgreicher Prüfung. -/
  | bestaetigungUndZeugnis
  /-- Nur die Bestätigung über die absolvierte Ausbildung, auf Verlangen (ohne erfolgreichen Abschluss). -/
  | bestaetigungAufVerlangen
  /-- Keine Ausstellungspflicht (nicht erfolgreich und kein Verlangen). -/
  | keinePflicht
  /-- Vor der modellierten Fassung (1. 12. 2006; Basismobilisation 1. 9. 2015, verkürzte Ausbildung 23. 9. 2015): kein Ergebnis. -/
  | offenVorFassung
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die Verordnung in der modellierten Fassung gilt. -/
def fassungAb : Datum := ⟨2006, 12, 1⟩

/-- Der Tag, ab dem § 7a und die Nennung in § 1 Abs 1 gelten (BGBl. II Nr. 271/2015, § 10).
    @key 20005139/p10/t1 -/
def basisAb : Datum := ⟨2015, 9, 1⟩

/-- Der Tag, ab dem die Fassung des § 3 gilt (Änderung 2015; Lesart, siehe Kopf). -/
def verkuerzungAb : Datum := ⟨2015, 9, 23⟩

/-- @key 20005139/p2/abs1
@key 20005139/p2/abs5
@key 20005139/p3/abs1
@key 20005139/p3/abs3
@key 20005139/p4/abs1
@key 20005139/p4/abs5
@key 20005139/p5/abs1
@key 20005139/p5/abs5
@key 20005139/p6/abs1
@key 20005139/p6/abs5
@key 20005139/p7/abs1
@key 20005139/p7/abs5
@key 20005139/p7a/abs1
@key 20005139/p7a/abs5
Welches Dokument aus einer Ausbildung stammt: nach erfolgreicher Prüfung beide Dokumente, sonst nur auf Verlangen die Bestätigung über die
Ausbildung, ohne Verlangen keine Pflicht. Für die Basismobilisation vor dem 1. 9. 2015 und für die verkürzte Ausbildung vor dem 23. 9. 2015
`offenVorFassung` (`stichtag` ist der Tag der Prüfung bzw. des Abschlusses). -/
def ausstellung (a : Ausbildung) (stichtag : Datum) (erfolgreich verlangt : Bool) : Ergebnis :=
  if Datum.lt stichtag fassungAb
      || (decide (a = Ausbildung.basis) && Datum.lt stichtag basisAb)
      || (decide (a = Ausbildung.verkuerzt) && Datum.lt stichtag verkuerzungAb) then .offenVorFassung
  else if erfolgreich then .bestaetigungUndZeugnis
  else if verlangt then .bestaetigungAufVerlangen
  else .keinePflicht

/-- @key 20005139/p2/abs4
@key 20005139/p4/abs4
@key 20005139/p5/abs4
@key 20005139/p6/abs4
@key 20005139/p7/abs4
@key 20005139/p7a/abs4
Der Tag, bis zu dem die Ausbildungsbestätigung und das Zeugnis auszufolgen sind: vier Wochen (28 Tage) nach dem Abschluss. -/
def ausfolgungFrist (abschluss : Datum) : Datum := abschluss.plusTage 28

/-- @key 20005139/p2/abs4
Ausfolgung am `ausgefolgt`, nach Abschluss am `abschluss`: `ja` bis zum rechnerischen Tag der Frist, `nein` nach dem verschobenen Tag,
dazwischen `offen` (Lesart, siehe Kopf; keine Rechtsfolge im Text). Abschluss vor dem 1. 12. 2006: `offen`. -/
def ausfolgungW (abschluss ausgefolgt : Datum) : Wertung :=
  if Datum.lt abschluss fassungAb then offen
  else rechtzeitigMitOderOhneVerschiebung (ausfolgungFrist abschluss) ausgefolgt

/-! ## Beispiele und Sätze -/

set_option maxRecDepth 8192 in
/-- Abschluss am 1. 3. 2027: die vier Wochen enden am 29. 3. 2027 (Ostermontag); verschoben auf den 30. 3. 2027. -/
example : ausfolgungFrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

example : ausstellung .medMasseur ⟨2026, 6, 30⟩ true false = .bestaetigungUndZeugnis := by decide
example : ausstellung .medMasseur ⟨2026, 6, 30⟩ false false = .keinePflicht := by decide
example : ausstellung .medMasseur ⟨2026, 6, 30⟩ false true = .bestaetigungAufVerlangen := by decide
example : ausstellung .medMasseur ⟨2006, 11, 30⟩ true false = .offenVorFassung := by decide
example : ausstellung .medMasseur ⟨2006, 12, 1⟩ true false = .bestaetigungUndZeugnis := by decide
example : ausfolgungW ⟨2006, 11, 30⟩ ⟨2006, 12, 1⟩ = offen := by decide
example : ausstellung .basis ⟨2015, 8, 31⟩ true false = .offenVorFassung := by decide
example : ausstellung .basis ⟨2015, 9, 1⟩ true false = .bestaetigungUndZeugnis := by decide
example : ausstellung .verkuerzt ⟨2015, 9, 22⟩ true false = .offenVorFassung := by decide
example : ausstellung .verkuerzt ⟨2015, 9, 23⟩ true false = .bestaetigungUndZeugnis := by decide

set_option maxRecDepth 8192 in
/-- Ausfolgung: am 29. 3. 2027 (rechnerischer Tag) `ja`; am 30. 3. (Verschiebung auf den Dienstag) `offen`; am 31. 3. `nein`. -/
example : ausfolgungW ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = ja := by decide +kernel
example : ausfolgungW ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = offen := by decide +kernel
example : ausfolgungW ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = nein := by decide +kernel

/-- Ohne erfolgreiche Prüfung gibt es nie ein Zeugnis (Befund). -/
theorem ohne_erfolg_kein_zeugnis (a : Ausbildung) (s : Datum) (v : Bool) :
    ausstellung a s false v ≠ .bestaetigungUndZeugnis := by
  unfold ausstellung
  repeat' split
  all_goals simp_all

end AustrianLawLean.MMHmZV.Zeugnis
