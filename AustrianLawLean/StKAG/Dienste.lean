import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Krankenhaushygiene, Kinder- und Opferschutzgruppen, Blutdepot, Ethikkommission (§§ 26, 28, 32 bis 34 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000106): § 26 (`LST40025298`, seit 10. Dezember 2019), § 28 (`LST40022183`, seit 9. Jänner 2018), § 32 (`LST40001631`, seit 7. Dezember 2012), § 33 (`LST40025300`) und
§ 34 (`LST40025301`, beide seit 10. Dezember 2019). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 26 Abs 2 Satz 2:** „Diese hat ihre Tätigkeit in Krankenanstalten, deren Größe dies erfordert, jedenfalls im Landeskrankenhaus Universitätsklinikum Graz, hauptberuflich auszuüben.“
* **§ 34 Abs 1 Satz 1:** „Die Rechtsträger von Krankenanstalten mit dem Leistungsangebot der Akut- und Erstversorgung im ambulanten und stationären Bereich sind verpflichtet, Opferschutzgruppen für volljährige Betroffene häuslicher Gewalt einzurichten.“
* **§ 28 Abs 5:** „Für Krankenanstalten, die ganz oder teilweise der Forschung und Lehre der Medizinischen Universität Graz dienen, ist eine Ethikkommission nach Abs. 1 nicht zu errichten, wenn an der Medizinischen Universität Graz nach universitätsrechtlichen Vorschriften eine gleichwertige Kommission eingerichtet ist, die die Aufgaben der Ethikkommission wahrnimmt.“

## Geltungsbeginn

§§ 26, 33 und 34 ab 10. Dezember 2019, § 28 ab 9. Jänner 2018, § 32 ab 7. Dezember 2012. Die Funktionen mit Stichtag geben davor `none`.

## Rechtsprechung

Nicht abgefragt: Zu diesen Bestimmungen wurde keine Rechtsprechung gesucht.

## Annahmen und Lesarten

* § 34 Abs 1: „im ambulanten und stationären Bereich“ wird bei nur einem Bereich als `offen` gelesen.
* Ob die Größe einer Anstalt die Hauptberuflichkeit der Hygienefachkraft erfordert, ist eine Wertung.

## Nicht modelliert

* Besetzung und Aufgaben der Gruppen, der Ethikkommission (§ 28 Abs 1 bis 4, § 29) und des Hygieneteams; Technische Sicherheit (§ 27).
-/

-- Modultabelle: §§ 26, 28, 32 bis 34 StKAG (Hygiene, Ethikkommission, Blutdepot, Schutzgruppen) | `schutzgruppen_faelle`

namespace AustrianLawLean.StKAG.Dienste

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 26 Abs 2: Die Hygienefachkraft muss hauptberuflich tätig sein, wenn die Größe der Anstalt es erfordert, jedenfalls im
    Landeskrankenhaus Universitätsklinikum Graz. Eine Bettenzahl wie in Oberösterreich nennt der Text nicht. -/
def fachkraftHauptberuflichGeltend (lkhUniklinikumGraz : Bool) (groesseErfordert : Wertung) : Wertung :=
  oder (ofBool lkhUniklinikumGraz) groesseErfordert

theorem fachkraft_faelle :
    fachkraftHauptberuflichGeltend true .nein = .ja ∧ fachkraftHauptberuflichGeltend false .nein = .nein
    ∧ fachkraftHauptberuflichGeltend false .offen = .offen := by decide

/-- § 33 Abs 1: Kinderschutzgruppen in Anstalten mit Leistungsangebot in Kinder- und Jugendheilkunde, Kinderchirurgie bzw. Kinder- und
    Jugendpsychiatrie. Nach § 34 Abs 4 kann eine Gewaltschutzgruppe an die Stelle beider Gruppen treten. -/
def kinderschutzgruppePflichtGeltend (kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe : Bool) : Bool :=
  (kinderheilkunde || kinderchirurgie || kinderpsychiatrie) && !gewaltschutzgruppe

/-- § 34 Abs 1 und 4: Opferschutzgruppen für volljährige Betroffene häuslicher Gewalt in Anstalten mit dem Leistungsangebot der Akut- und
    Erstversorgung im ambulanten und stationären Bereich. Ob „im ambulanten und stationären Bereich“ beide Bereiche verlangt, lässt
    der Text nicht erkennen: Angebot in beiden `ja`, nur in einem `offen`, in keinem `nein`. -/
def opferschutzgruppePflichtGeltend (akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool) : Wertung :=
  if kinderschutzgruppeKannUebernehmen || gewaltschutzgruppe then .nein
  else if akutAmbulant && akutStationaer then .ja
  else if akutAmbulant || akutStationaer then .offen
  else .nein

theorem schutzgruppen_faelle :
    kinderschutzgruppePflichtGeltend true false false false = true ∧ kinderschutzgruppePflichtGeltend false true false false = true
    ∧ kinderschutzgruppePflichtGeltend false false true false = true ∧ kinderschutzgruppePflichtGeltend false false false false = false
    ∧ kinderschutzgruppePflichtGeltend true true true true = false
    ∧ opferschutzgruppePflichtGeltend true true false false = .ja ∧ opferschutzgruppePflichtGeltend false false false false = .nein
    ∧ opferschutzgruppePflichtGeltend true false false false = .offen ∧ opferschutzgruppePflichtGeltend false true false false = .offen
    ∧ opferschutzgruppePflichtGeltend true true true false = .nein ∧ opferschutzgruppePflichtGeltend true true false true = .nein := by decide

/-- § 32 Abs 1: Ein Blutdepot braucht jede bettenführende Anstalt mit Leistungsangeboten aus einem blutverbrauchenden Fachbereich. Eine
    Ausnahme für ein externes Depot wie in Oberösterreich und Salzburg enthält die Bestimmung nicht. -/
def eigenesBlutdepotNoetigGeltend (bettenfuehrend blutverbrauchenderFachbereich : Bool) : Bool := bettenfuehrend && blutverbrauchenderFachbereich

theorem blutdepot_faelle :
    eigenesBlutdepotNoetigGeltend true true = true ∧ eigenesBlutdepotNoetigGeltend false true = false ∧ eigenesBlutdepotNoetigGeltend true false = false := by
  decide

/-- § 28 Abs 5 (und Abs 1: auch eine gemeinsame Kommission mehrerer Anstalten ist möglich): Keine Ethikkommission, wenn die Anstalt ganz oder teilweise der Forschung und Lehre der Medizinischen Universität
    Graz dient und dort eine gleichwertige Kommission die Aufgaben wahrnimmt. -/
def ethikkommissionEinzurichtenGeltend (dientMedUniGraz gleichwertigeKommissionNimmtWahr : Bool) : Bool :=
  !(dientMedUniGraz && gleichwertigeKommissionNimmtWahr)

theorem ethik_faelle :
    ethikkommissionEinzurichtenGeltend true true = false ∧ ethikkommissionEinzurichtenGeltend false true = true
    ∧ ethikkommissionEinzurichtenGeltend true false = true := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `fachkraftHauptberuflichGeltend` ab dem 10. 12. 2019. -/
def fachkraftHauptberuflich (stichtag : Datum) (lkhUniklinikumGraz : Bool) (groesseErfordert : Wertung) : Option Wertung :=
  fassungAb ⟨2019, 12, 10⟩ stichtag (fachkraftHauptberuflichGeltend lkhUniklinikumGraz groesseErfordert)

/-- `kinderschutzgruppePflichtGeltend` ab dem 10. 12. 2019. -/
def kinderschutzgruppePflicht (stichtag : Datum) (kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe : Bool) : Option Bool :=
  fassungAb ⟨2019, 12, 10⟩ stichtag (kinderschutzgruppePflichtGeltend kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe)

/-- `opferschutzgruppePflichtGeltend` ab dem 10. 12. 2019. -/
def opferschutzgruppePflicht (stichtag : Datum) (akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool) : Option Wertung :=
  fassungAb ⟨2019, 12, 10⟩ stichtag (opferschutzgruppePflichtGeltend akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe)

/-- `eigenesBlutdepotNoetigGeltend` ab dem 7. 12. 2012. -/
def eigenesBlutdepotNoetig (stichtag : Datum) (bettenfuehrend blutverbrauchenderFachbereich : Bool) : Option Bool :=
  fassungAb ⟨2012, 12, 7⟩ stichtag (eigenesBlutdepotNoetigGeltend bettenfuehrend blutverbrauchenderFachbereich)

/-- `ethikkommissionEinzurichtenGeltend` ab dem 9. 1. 2018. -/
def ethikkommissionEinzurichten (stichtag : Datum) (dientMedUniGraz gleichwertigeKommissionNimmtWahr : Bool) : Option Bool :=
  fassungAb ⟨2018, 1, 9⟩ stichtag (ethikkommissionEinzurichtenGeltend dientMedUniGraz gleichwertigeKommissionNimmtWahr)

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (lkhUniklinikumGraz : Bool) (groesseErfordert : Wertung), fachkraftHauptberuflich ⟨2019, 12, 9⟩ lkhUniklinikumGraz groesseErfordert = none
      ∧ fachkraftHauptberuflich ⟨2019, 12, 10⟩ lkhUniklinikumGraz groesseErfordert = some (fachkraftHauptberuflichGeltend lkhUniklinikumGraz groesseErfordert)) ∧
    (∀ (kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe : Bool), kinderschutzgruppePflicht ⟨2019, 12, 9⟩ kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe = none
      ∧ kinderschutzgruppePflicht ⟨2019, 12, 10⟩ kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe = some (kinderschutzgruppePflichtGeltend kinderheilkunde kinderchirurgie kinderpsychiatrie gewaltschutzgruppe)) ∧
    (∀ (akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe : Bool), opferschutzgruppePflicht ⟨2019, 12, 9⟩ akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe = none
      ∧ opferschutzgruppePflicht ⟨2019, 12, 10⟩ akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe = some (opferschutzgruppePflichtGeltend akutAmbulant akutStationaer kinderschutzgruppeKannUebernehmen gewaltschutzgruppe)) ∧
    (∀ (bettenfuehrend blutverbrauchenderFachbereich : Bool), eigenesBlutdepotNoetig ⟨2012, 12, 6⟩ bettenfuehrend blutverbrauchenderFachbereich = none
      ∧ eigenesBlutdepotNoetig ⟨2012, 12, 7⟩ bettenfuehrend blutverbrauchenderFachbereich = some (eigenesBlutdepotNoetigGeltend bettenfuehrend blutverbrauchenderFachbereich)) ∧
    (∀ (dientMedUniGraz gleichwertigeKommissionNimmtWahr : Bool), ethikkommissionEinzurichten ⟨2018, 1, 8⟩ dientMedUniGraz gleichwertigeKommissionNimmtWahr = none
      ∧ ethikkommissionEinzurichten ⟨2018, 1, 9⟩ dientMedUniGraz gleichwertigeKommissionNimmtWahr = some (ethikkommissionEinzurichtenGeltend dientMedUniGraz gleichwertigeKommissionNimmtWahr)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.StKAG.Dienste
