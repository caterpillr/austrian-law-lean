import AustrianLawLean.FLAG.Auszahlung
import AustrianLawLean.FLAG.DiagrammFamilienbeihilfe
import AustrianLawLean.FLAG.ErhoehteBeihilfe

/-!
# Fall 7.49: Drei Kinder, zwei Haushalte und das Finanzamt (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Sabine und Markus leben seit 2024 getrennt, beide in Graz. Ihre Kinder Lea, 19, und Jonas, 15, leben bei Sabine. Markus zahlt für beide Unterhalt und meint, die Familienbeihilfe stehe deshalb ihm zu.
Lea hat im Oktober 2026 zu studieren begonnen. Sie wohnt unter der Woche in einer WG in Wien und kommt an den Wochenenden heim. Sie möchte die Beihilfe auf ihr eigenes Konto. Sabine ist einverstanden.
Jonas hat seit seinem zwölften Lebensjahr eine Krankheit, die nicht ausheilt. Das Sozialministeriumservice bescheinigt im Jänner 2027 einen Grad der Behinderung von 60 Prozent, eine spätere Besserung ist möglich. Den Zuschlag hat Sabine nie beantragt.
Markus lebt inzwischen mit Amina zusammen. Sie hat seit März 2025 einen Aufenthaltstitel. Ihr Baby Elif, 2026 in Graz geboren, hat noch keinen.

## Was der Fall zeigt

* **Sabine bekommt die Beihilfe, nicht Markus,** weil die Kinder zu ihrem Haushalt gehören (`sabine_statt_markus`).
* **Lea bekommt das Geld auf ihr Konto,** solange Sabine zustimmt. Für schon ausgezahlte Monate geht das nicht (`lea_eigenes_konto`).
* **Für Jonas muss Sabine den Zuschlag eigens beantragen.** Dann gibt es ihn. Spätestens nach fünf Jahren wird neu geprüft (`jonas_zuschlag`).
* **Für Elif gibt es noch nichts.** Bekommt sie einen Aufenthaltstitel, zahlt das Finanzamt rückwirkend, weil sie nach der Erteilung von Aminas Titel geboren ist (`elif_rueckwirkend`).

## Verwendete Normen

RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`): § 2 (`NOR40280887`), § 3 (`NOR40280893`), § 8 (`NOR40269646`), § 14 (`NOR40246367`). Wortlaut und Auslegung stehen in den importierten Modulen.

## Annahmen und Grenzen

* Leas WG gilt als vorübergehender Aufenthalt außerhalb der gemeinsamen Wohnung (§ 2 Abs 5 lit a).
* Ob Markus der Vater von Elif ist, bleibt offen. Wäre er es und österreichischer Staatsbürger, könnte Elif schon Österreicherin sein.
* Wie weit der Zuschlag für Jonas zurückreicht, hängt davon ab, ab wann das Gutachten den Grad von 50 Prozent bestätigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.49: §§ 2, 3, 8, 14 FLAG 1967 | `sabine_statt_markus`, `lea_eigenes_konto`, `jonas_zuschlag`, `elif_rueckwirkend`

namespace AustrianLawLean.Faelle.FamilienbeihilfeZweiHaushalte

open Grundlagen.Wertung.Wertung
open FLAG
open DiagrammFamilienbeihilfe (Fall mutterMitKind)

/-- Sabine beantragt für Jonas. -/
def sabineJonas : Fall := { mutterMitKind with kind := ⟨15, true⟩ }

/-- Sabine beantragt für Lea im ersten Studienjahr; ein Leistungsnachweis ist noch nicht nötig. -/
def sabineLea : Fall := { mutterMitKind with kind := ⟨19, false⟩, studiumOderLehre := some ⟨true, 0, true, false⟩ }

/-- Markus zahlt, aber die Kinder leben bei Sabine. -/
def beiMarkus (f : Fall) : Fall := { f with imHaushalt := false, traegtUnterhalt := true, beiAndererPerson := true }

/-- Amina beantragt für ihr Baby Elif. -/
def aminaElif : Fall := { mutterMitKind with person := .aufenthaltstitel, kindStatus := .sonst, kind := ⟨0, false⟩ }

/-- Es zählt der Haushalt, nicht der Unterhalt. -/
theorem sabine_statt_markus :
    sabineJonas.anspruch = ja ∧ sabineLea.anspruch = ja ∧ (beiMarkus sabineJonas).anspruch = nein ∧ (beiMarkus sabineLea).anspruch = nein := by
  decide

/-- Lea ist 19, Sabine stimmt zu. Ohne Zustimmung und für schon ausgezahlte Monate geht es nicht. -/
theorem lea_eigenes_konto :
    Auszahlung.aufKontoDesKindes (.kind 19 true) false = true ∧ Auszahlung.aufKontoDesKindes (.kind 19 false) false = false ∧ Auszahlung.aufKontoDesKindes (.kind 19 true) true = false := by
  decide

/-- Ohne Antrag kein Zuschlag, mit Antrag schon. Die nächste Prüfung ist bis 18. Jänner 2032 fällig. -/
theorem jonas_zuschlag :
    ErhoehteBeihilfe.zuschlag ⟨2027, 1, 18⟩ true false ja 48 60 nein (.bescheinigung ja) = some nein ∧ ErhoehteBeihilfe.zuschlag ⟨2027, 1, 18⟩ true true ja 48 60 nein (.bescheinigung ja) = some ja ∧ ErhoehteBeihilfe.neuePruefungBis ⟨2027, 1, 18⟩ true false = some ⟨2032, 1, 18⟩ := by
  decide

/-- Heute gibt es für Elif nichts, mit einem Aufenthaltstitel aber rückwirkend. -/
theorem elif_rueckwirkend :
    aminaElif.anspruch = nein ∧ { aminaElif with kindStatus := .aufenthaltstitel }.anspruch = ja ∧ Staatsbuergerschaft.rueckwirkendFuerNachgeborene .aufenthaltstitel .aufenthaltstitel ⟨2025, 3, 10⟩ ⟨2026, 8, 5⟩ = ja := by
  decide

end AustrianLawLean.Faelle.FamilienbeihilfeZweiHaushalte
