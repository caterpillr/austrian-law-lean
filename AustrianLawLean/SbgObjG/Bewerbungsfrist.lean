import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Objektivierungsgesetz 2017: Bewerbungsfrist (§ 3 Abs 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Objektivierungsgesetz 2017, Gesetzesnummer `20001096`, § 3 (`LSB40032313`), gültig von
1. 1. 2027 bis 30. 6. 2027 (Abruf 1. Jänner 2027). Frühere und spätere Fassungen sind nicht gelesen.

§ 3 Abs 7: „Die Bewerbungsfrist darf nicht weniger als zwei Wochen ab Erscheinen der Ausschreibung betragen. Erfolgt die Ausschreibung in
mehreren Publikationsmedien, beträgt die Frist zwei Wochen ab Erscheinen der zuletzt veröffentlichten Ausschreibung.“

## Geltungsbeginn

Ausschreibungen, die zwischen 1. 1. 2027 und 30. 6. 2027 erschienen sind; außerhalb davon `offen`.

## Rechtsprechung

RIS-Suche nach dem Gesetzestitel am 1. Jänner 2027: nicht gelesen; keine Rechtssatzaussage übernommen.

## Befunde

* Eine Bewerbungsfrist von zwei Wochen ist die Untergrenze. Erscheint die Ausschreibung in mehreren Medien, beginnt die Frist mit der
  zuletzt veröffentlichten, und der Text spricht von „zwei Wochen“, nicht von „mindestens“: Ob dann auch eine längere Frist zulässig ist, ist
  offen.

## Nicht modelliert

* Ein Ende an einem Samstag, Sonntag oder Feiertag (ob sich das Fristende verschiebt): das Gesetz nennt keine Regel; verlangt wird nur, dass
  die Frist nicht vor dem Ablauf der zwei Wochen endet.
* Die übrigen Absätze des § 3 (wann intern oder öffentlich auszuschreiben ist, Anforderungsprofil, Ausnahmen) und die weiteren Paragraphen
  des Gesetzes: Folgepaket. Die Verordnung zum Gesetz steht in `SbgObjV.Auswahl`.

## Stellen

@nicht-modelliert 20001096/p3@LSB40032313/abs1-2: Pflicht zur Ausschreibung und Ausnahmen davon; Folgepaket.
@nicht-modelliert 20001096/p3@LSB40032313/abs3: öffentliche Ausschreibung für die Führungskräfte der Z 1 bis 6; Folgepaket.
@nicht-modelliert 20001096/p3@LSB40032313/abs4: interne Ausschreibung der sonstigen Führungskräfte; Folgepaket.
@nicht-modelliert 20001096/p3@LSB40032313/abs5-6: Ausschreibungstext und Anforderungsprofil; ohne Frist.
@nicht-modelliert 20001096/p3@LSB40032313/abs5a: intern vor öffentlich; die gleiche Regel steht in der Verordnung (`SbgObjV.Auswahl.externAusschreibenZulaessig`).
@nicht-modelliert 20001096/p3@LSB40032313/abs5b: zweite Ausschreibung bei weniger als drei geeigneten Bewerbungen; Folgepaket.
@nicht-modelliert 20001096/p3@LSB40032313/abs8: Fälle ohne Ausschreibung; Folgepaket.
-/

-- Modultabelle: § 3 Abs 7 Salzburger Objektivierungsgesetz 2017 (Bewerbungsfrist zwei Wochen) | `sbgobjg_bewerbungsfrist_beispiel`

namespace AustrianLawLean.SbgObjG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn und Ende der Fassung. -/
def giltAb : Datum := ⟨2027, 1, 1⟩

/-- Letzter Tag der gelesenen Fassung. -/
def giltBis : Datum := ⟨2027, 6, 30⟩

/-- Die zuletzt veröffentlichte Ausschreibung: der späteste Tag; `none` ohne Erscheinen. -/
def zuletztErschienen : List Datum → Option Datum
  | [] => none
  | d :: rest =>
    match zuletztErschienen rest with
    | none => some d
    | some e => some (if Datum.le d e then e else d)

/-- Frühestes zulässiges Fristende: zwei Wochen nach dem letzten Erscheinen; `none` ohne Erscheinen.
@key 20001096/p3@LSB40032313/abs7/satz2 -/
def fruehestesEnde (erschienen : List Datum) : Option Datum := (zuletztErschienen erschienen).map (fun d => d.plusTage 14)

/-- Genügt das in der Ausschreibung genannte Ende `ende` der Bewerbungsfrist? Vor Ablauf von zwei Wochen ab Erscheinen `nein`. Bei einem
Medium ist jedes spätere Ende zulässig („nicht weniger als zwei Wochen“); bei mehreren Medien „beträgt die Frist zwei Wochen“ ab dem
letzten Erscheinen: ein späteres Ende ist `offen`. Außerhalb der Fassung und ohne Erscheinen `offen`.
@key 20001096/p3@LSB40032313/abs7/satz1
@key 20001096/p3@LSB40032313/abs7/satz2 -/
def bewerbungsfristGenuegt (erschienen : List Datum) (ende : Datum) : Wertung :=
  match zuletztErschienen erschienen, fruehestesEnde erschienen with
  | some letztes, some min =>
    if Datum.lt letztes giltAb || Datum.lt giltBis letztes then offen
    else if Datum.lt ende min then nein
    else if 1 < erschienen.length && Datum.lt min ende then offen
    else ja
  | _, _ => offen

/-- **Beispiel:** Erscheint die Ausschreibung am 1. März 2027, genügt der 15. März, der 14. März nicht; ein späteres Ende genügt bei einem
Medium. Bei zwei Medien (1. und 5. März) zählt der 5.: frühestens der 19. März, ein späteres Ende ist offen. -/
theorem sbgobjg_bewerbungsfrist_beispiel :
    bewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 3, 15⟩ = ja ∧ bewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 3, 14⟩ = nein ∧
      bewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 4, 30⟩ = ja ∧
      bewerbungsfristGenuegt [⟨2027, 3, 5⟩, ⟨2027, 3, 1⟩] ⟨2027, 3, 19⟩ = ja ∧
      bewerbungsfristGenuegt [⟨2027, 3, 1⟩, ⟨2027, 3, 5⟩] ⟨2027, 3, 18⟩ = nein ∧
      bewerbungsfristGenuegt [⟨2027, 3, 1⟩, ⟨2027, 3, 5⟩] ⟨2027, 3, 20⟩ = offen ∧
      bewerbungsfristGenuegt [] ⟨2027, 3, 20⟩ = offen := by
  decide +kernel

/-- **Beispiel:** Die Fassung gilt für Ausschreibungen vom 1. 1. bis 30. 6. 2027. -/
theorem sbgobjg_bewerbungsfrist_fassung :
    bewerbungsfristGenuegt [⟨2026, 12, 31⟩] ⟨2027, 1, 20⟩ = offen ∧ bewerbungsfristGenuegt [⟨2027, 1, 1⟩] ⟨2027, 1, 15⟩ = ja ∧
      bewerbungsfristGenuegt [⟨2027, 6, 30⟩] ⟨2027, 7, 14⟩ = ja ∧ bewerbungsfristGenuegt [⟨2027, 7, 1⟩] ⟨2027, 7, 15⟩ = offen := by
  decide +kernel

end AustrianLawLean.SbgObjG
