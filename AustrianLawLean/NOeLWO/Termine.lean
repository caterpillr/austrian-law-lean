import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Landwirtschaftskammer-Wahlordnung 2018: Termine (§ 84 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026 (Gesamtfassung), CC BY 4.0.
NÖ Landwirtschaftskammer-Wahlordnung 2018 (Gesetzesnummer `20001219`): § 84 `LNO40037577`, § 89 `LNO40080561`.

Zitate (wörtlich):
* **§ 84 Abs 1:** „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Sonn- oder andere öffentliche Ruhetage nicht behindert.“
  Und: „Das gleiche gilt für Samstage und den Karfreitag.“ Und: „Fällt das Ende einer Frist auf einen solchen Tag, so haben die mit dem
  Wahlverfahren befassten Behörden entsprechend vorzusorgen, dass ihnen die befristeten Handlungen auch an diesem Tag zur Kenntnis
  gelangen können.“
* **§ 84 Abs 2:** „Die Tage des Postlaufes werden in die Frist eingerechnet.“

## Geltungsbeginn

Das Gesetz ist erstmals mit der Ausschreibung der nach seiner Kundmachung durchzuführenden Wahlen anzuwenden (§ 89 Abs 1). Die
Bestimmungen gelten seit dem 24. Oktober 2019; die §§ 18, 21, 28, 31 bis 35, 42, 44 und 56 wurden am 8. November 2022 neu gefasst. Nur ein Teil
der Funktionen nimmt einen Wahltag und sperrt frühere Tage (je Modul im Kopf genannt). Die übrigen (Zahlen, Grenzen, Tagesrechnungen)
geben für jeden Tag die hier gelesene Fassung wieder und sagen über frühere Fassungen nichts.

## Annahmen (Lesarten)

(1) Kein Fristende rückt: § 84 Abs 1 lässt Frist und Ende auch an Samstagen, Sonn- und Feiertagen und am Karfreitag bestehen und lässt
die Behörden dafür sorgen, dass die Handlung an diesem Tag bei ihnen ankommen kann (Lesart des Modells: keine Verschiebung nach
§ 33 Abs 2 AVG; auch Art 5 EuFrÜb gilt nach der Erklärung Österreichs nicht für Wahlen zu den gesetzlichen beruflichen
Interessenvertretungen). (2) Eine Frist „bis zum“ n-ten Tag vor dem Wahltag endet mit Ablauf dieses Tages (oder zur genannten Uhrzeit);
„binnen“ n Tagen ab einem Ereignis zählt den Tag des Ereignisses nicht mit (§ 32 Abs 1 AVG, § 902 Abs 1 ABGB als Lesart). (3) Die Tage des
Postlaufs zählen mit (§ 84 Abs 2): Maßgeblich ist, wann das Schriftstück einlangt.

## Nicht modelliert

§ 85 (Notmaßnahmen durch Verordnung der Landesregierung), § 87 (Anbringen außerhalb der Amtsstunden gelten als rechtzeitig, wenn der
Zeitpunkt feststellbar ist). Die Fristen der Wahl vom 1. März 2020 und die Unterbrechung im Frühjahr 2020 (COVID-19) sind nicht gerechnet.
-/

-- Modultabelle: § 84 NÖ LWO 2018: Fristen ohne Verschiebung am Wochenende | `lwo_frist_am_sonntag_nicht_verschoben`

namespace AustrianLawLean.NOeLWO

open AustrianLawLean.Grundlagen

/-- Der `n`-te Tag vor `d` (§ 84 Abs 1: auch Samstage, Sonntage und Ruhetage zählen und das Ende rückt nicht).
    @key p84/abs1 -/
def vorWahltag (d : Datum) (n : Nat) : Datum := Datum.ofTag (Datum.toTag d - n)

/-- Der `n`-te Tag nach `d`; der Tag `d` selbst zählt nicht mit (Lesart 2). -/
def nachTag (d : Datum) (n : Nat) : Datum := Datum.plusTage d n

/-- Eine Handlung ist rechtzeitig, wenn sie spätestens am letzten Tag einlangt (§ 84 Abs 2: der Postlauf zählt mit).
    @key p84/abs2 -/
def rechtzeitig (letzterTag einlangen : Datum) : Bool := Datum.le einlangen letzterTag

/-- Beginn der Neufassung der §§ 18, 21, 28, 31 bis 35, 42, 44 und 56 (8. November 2022). -/
def inkraft2022 : Datum := ⟨2022, 11, 8⟩

/-- Beginn der Geltung des Gesetzes (24. Oktober 2019). -/
def geltungsbeginn : Datum := ⟨2019, 10, 24⟩

/-- Liegt der Wahltag vor dem Geltungsbeginn, weiß das Modell die Regel nicht (`none`). -/
def abGeltungsbeginn {α : Type} (wahltag : Datum) (a : α) : Option α :=
  if Datum.lt wahltag geltungsbeginn then none else some a

/-- Liegt der Wahltag vor der Neufassung, weiß das Modell die Regel nicht (`none`). -/
def abInkraft2022 {α : Type} (wahltag : Datum) (a : α) : Option α :=
  if Datum.lt wahltag inkraft2022 then none else some a

/-- Ein Fristende am Sonntag bleibt dort: Der 3. März 2030 ist ein Sonntag, der siebente Tag davor ist wieder ein Sonntag
    (24. Februar 2030). -/
theorem lwo_frist_am_sonntag_nicht_verschoben :
    vorWahltag ⟨2030, 3, 3⟩ 7 = ⟨2030, 2, 24⟩ ∧ Datum.wochentag ⟨2030, 2, 24⟩ = 6 := by
  decide +kernel

/-- Die Frist liegt vor dem Wahltag: Das Beispiel der Wahl am 3. März 2030 mit vier Tagen. -/
theorem lwo_vorWahltag_ist_frueher :
    vorWahltag ⟨2030, 3, 3⟩ 4 = ⟨2030, 2, 27⟩ ∧ Datum.lt (vorWahltag ⟨2030, 3, 3⟩ 4) ⟨2030, 3, 3⟩ = true := by
  decide +kernel

/-- Am letzten Tag noch rechtzeitig, am Tag danach nicht. -/
theorem lwo_rechtzeitig_grenze :
    rechtzeitig ⟨2030, 2, 27⟩ ⟨2030, 2, 27⟩ = true ∧ rechtzeitig ⟨2030, 2, 27⟩ ⟨2030, 2, 28⟩ = false := by
  decide

end AustrianLawLean.NOeLWO
