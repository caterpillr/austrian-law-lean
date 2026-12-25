import AustrianLawLean.EKPG.Geltung
import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.EKPG.Datenhaltung
import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Fall: Schwangerschaft erst spät bemerkt, Frühgeburt und der Eltern-Kind-Pass (fiktiver Fall)

## Sachverhalt

Eine Frau merkt erst in der 24. Schwangerschaftswoche, dass sie
schwanger ist; die Beschwerden hat sie auf eine Erkrankung geschoben, ein Anlass zu einer Untersuchung, bei der sie von der
Schwangerschaft hätte erfahren können, bestand für sie nicht (das macht sie glaubhaft). Ihr Sohn kommt am 15. März 2027
in der 34. Schwangerschaftswoche zur Welt. Die Mutter lässt die dritte Untersuchung (Fenster 24 bis 28) und die vierte
(Fenster 30 bis 34) vornehmen, die fünfte (35 bis 38) wegen der Geburt in der 34. Woche nicht mehr; die fünf Untersuchungen des
Kindes macht sie rechtzeitig. Erste und zweite Schwangerenuntersuchung (Fenster bis zur 16. bzw. 22. Woche) hat sie nicht
gemacht. Das Kinderbetreuungsgeld bezieht sie später; zu klären ist, ob ihr die Nachweise gekürzt werden müssten.

Ist die Voraussetzung der Weitergewährung des Kinderbetreuungsgeldes in voller Höhe nach der Eltern-Kind-Pass-Untersuchungsprogramm-
Verordnung erfüllt, wann wird der elektronische Eltern-Kind-Pass des Kindes geschlossen, und ab wann kann es seine Rechte
daran selbst wahrnehmen?

## Was der Fall zeigt

* **Zwei Ausnahmen des § 9 EKPUV nebeneinander** (`fall_voraussetzung`): Die späte Feststellung (§ 9 Abs 2: erste und zweite
  Untersuchung sind nicht erforderlich, denn ihre Fenster endeten vor der Feststellung) und die Frühgeburt (§ 9 Abs 3: die
  fünfte Untersuchung ist nicht erforderlich, denn die Geburt liegt vor ihrem Fenster) schließen zusammen genau diese drei
  Untersuchungen aus; erforderlich bleibt die dritte. Die vierte ist im Modell **offen**: Die Geburt in der 34. Woche liegt im
  Fenster 30 bis 34, und ob „Untersuchungstermin“ in § 9 Abs 3 den Beginn oder das Ende des Fensters meint, sagt die Verordnung
  nicht. Weil die Mutter sie tatsächlich vornehmen lässt, bleibt die Voraussetzung trotzdem erfüllt.
* **Eine Wertung entscheidet** (`fall_ohne_entscheidung`): Ob die späte Feststellung die Voraussetzungen des § 9 Abs 2 erfüllt,
  ist eine Wertung (hier bejaht); bleibt sie offen, bleibt auch das Ergebnis offen.
* **Die Laboruntersuchung** (`fall_ohne_labor`): Die erste Schwangerenuntersuchung muss die Mutter nicht nachholen, die erste
  labormedizinische Untersuchung schon (§ 9 Abs 2 EKPUV; im Fall hat sie beide Laboruntersuchungen gemacht).
* **Der Maßstab** (`fall_massstab`): Weil das Kind nach dem 1. März 2027 geboren ist, gilt für das Kinderbetreuungsgeld die
  neue Verordnung (§ 50 Abs 38 KBGG).
* **Die Folge für das Geld** (`fall_abzug`): Nur wenn das Ergebnis `ja` ist, entfällt der Abzug von 1 300 Euro (Modul
  `KBGG.Kinderbetreuungsgeld`, § 3 Abs 4 und § 24a Abs 4 KBGG); bei `offen` sagt das Modell nichts.
* **Das Kind und sein eEKP** (`fall_ekp_kind`, `fall_rechte_kind`): Der eEKP des Kindes wird nach dem Ende des 62. Lebensmonats
  geschlossen; die Rechte nach § 8 Abs 3 EKPG kann es ab dem vollendeten 14. Lebensjahr selbst wahrnehmen (Vermutung).

Der Fall ist erfunden. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Schwangerschaft spät bemerkt, Frühgeburt, Kinderbetreuungsgeld | `fall_voraussetzung`, `fall_ohne_labor`, `fall_abzug`

namespace AustrianLawLean.Faelle.ElternKindPass

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.EKPG.Untersuchungsprogramm.Schwangerenuntersuchung
open AustrianLawLean.EKPG.Untersuchungsprogramm.Kindesuntersuchung
open AustrianLawLean.EKPG.Datenhaltung

/-- Die Tatsachen: Feststellung in der 24. Woche, Geburt in der 34. Woche; § 9 Abs 2 EKPUV ist (von der Mutter
    glaubhaft gemacht und hier bejaht) erfüllt. -/
def verlauf : Verlauf := { festgestelltInWoche := 24, geburtInWoche := 34, keinAnlassGlaubhaft := .ja }

/-- Nachweis: dritte und vierte Schwangerenuntersuchung und alle fünf Kindesuntersuchungen rechtzeitig. -/
def nachweis : Nachweis :=
  { schwangereRechtzeitig := fun u => u == dritte || u == vierte, kindRechtzeitig := fun _ => true,
    laborErsteRechtzeitig := true, laborZweiteRechtzeitig := true }

/-- Geburtsdatum des Kindes. -/
def geburtKind : Datum := ⟨2027, 3, 15⟩

/-- **Satz (§ 9 Abs 2 und 3 EKPUV):** Erforderlich ist die dritte Schwangerenuntersuchung, bei der vierten ist es offen (Geburt im Fenster); erste,
    zweite (Abs 2) und fünfte (Abs 3: die Geburt in der 34. Woche liegt vor dem Fenster 35 bis 38) sind es nicht; die Voraussetzung ist erfüllt. -/
theorem fall_voraussetzung :
    erforderlich verlauf erste = .nein ∧ erforderlich verlauf zweite = .nein ∧ erforderlich verlauf dritte = .ja ∧
    erforderlich verlauf vierte = .offen ∧ erforderlich verlauf fuenfte = .nein ∧ kbgErfuellt verlauf nachweis = .ja := by
  decide

/-- **Satz (die Wertung entscheidet):** Bleibt offen, ob die späte Feststellung § 9 Abs 2 erfüllt, ist die Voraussetzung
    offen (erste und zweite Untersuchung fehlen ja); wird sie verneint und ist die Überschreitung ausdrücklich zu vertreten,
    ist die Voraussetzung nicht erfüllt. -/
theorem fall_ohne_entscheidung :
    kbgErfuellt { verlauf with keinAnlassGlaubhaft := .offen } nachweis = .offen ∧
    kbgErfuellt { verlauf with spaetFeststellbar := .nein, keinAnlassGlaubhaft := .nein }
      { nachweis with schwangereNichtZuVertreten := fun _ => .nein } = .nein := by
  decide

/-- **Satz (die Laboruntersuchung):** Hätte die Mutter die erste labormedizinische Untersuchung nicht nachgeholt, wäre die
    Voraussetzung nicht erfüllt, wenn das zu vertreten ist, und offen, solange das nicht entschieden ist, obwohl sie die erste
    Schwangerenuntersuchung selbst nicht nachholen muss (§ 9 Abs 2 EKPUV). -/
theorem fall_ohne_labor :
    kbgErfuellt verlauf { nachweis with laborErsteRechtzeitig := false } = .offen ∧
    kbgErfuellt verlauf { nachweis with laborErsteRechtzeitig := false, laborErsteNichtZuVertreten := .nein } = .nein := by
  decide

/-- **Satz (der Maßstab, § 50 Abs 38 KBGG):** Das Kind ist am 15. März 2027 geboren, also nach dem 1. März 2027: Für das
    Kinderbetreuungsgeld entscheidet die Prüfung nach der neuen Verordnung, gleich wann die Schwangerschaft bestätigt wurde. -/
theorem fall_massstab (b : KBGG.InkrafttretenUebergangValorisierung.Bestaetigung) :
    AustrianLawLean.EKPG.Geltung.untersuchungenFuerKbg b geburtKind verlauf nachweis = kbgErfuellt verlauf nachweis :=
  AustrianLawLean.EKPG.Geltung.untersuchungenFuerKbg_ab_maerz b geburtKind verlauf nachweis (by decide)

/-- Der Abzug nach § 3 Abs 4 KBGG (Cent) als Antwort auf die Wertung; `none` heißt: offen, das Modell entscheidet nicht. -/
def abzug (w : Wertung) : Option Nat :=
  match w with
  | .ja => some (KBGG.Kinderbetreuungsgeld.ekpAbzugCent true)
  | .nein => some (KBGG.Kinderbetreuungsgeld.ekpAbzugCent false)
  | .offen => none

/-- **Satz (Folge für das Geld):** Im Fall entfällt der Abzug; ohne Entscheidung der Wertung gibt es keine Antwort; mit
    verneinter Wertung (sowohl § 9 Abs 2 als auch „nicht zu vertreten“ für die Schwangere) wären es 1 300 Euro. -/
theorem fall_abzug :
    abzug (kbgErfuellt verlauf nachweis) = some 0 ∧
    abzug (kbgErfuellt { verlauf with keinAnlassGlaubhaft := .offen } nachweis) = none ∧
    abzug (kbgErfuellt { verlauf with spaetFeststellbar := .nein, keinAnlassGlaubhaft := .nein }
      { nachweis with schwangereNichtZuVertreten := fun _ => .nein }) = some 130000 := by
  decide

/-- **Satz (der eEKP des Kindes):** Das Kind ist am 15. März 2027 geboren; der 62. Lebensmonat endet am 14. Mai 2032, der eEKP
    wird am 24. Mai 2032 geschlossen und die Daten werden am 14. Mai 2062 gelöscht; der eEKP der Schwangeren (bezogen auf
    die Geburt) wird 83 Tage nach der Geburt, am 6. Juni 2027, geschlossen. -/
theorem fall_ekp_kind :
    schliessungKind geburtKind = ⟨2032, 5, 24⟩ ∧ loeschungKind geburtKind = ⟨2062, 5, 14⟩ ∧
    schliessungSchwangere (.geburt geburtKind) = ⟨2027, 6, 6⟩ := by
  decide +kernel

/-- **Satz (Rechte des Kindes, Vermutung):** Das Kind ist am 15. März 2041 (14. Geburtstag) vermutlich entscheidungsfähig, am
    14. März 2041 noch nicht (offen); eine Wertung `nein` nach § 24 Abs 2 ABGB verdrängt die Vermutung. -/
theorem fall_rechte_kind :
    entscheidungsfaehigkeit geburtKind ⟨2041, 3, 15⟩ .offen = .vermutet ∧
    entscheidungsfaehigkeit geburtKind ⟨2041, 3, 14⟩ .offen = .offen ∧
    entscheidungsfaehigkeit geburtKind ⟨2041, 3, 15⟩ .nein = .nein := by
  decide

end AustrianLawLean.Faelle.ElternKindPass
