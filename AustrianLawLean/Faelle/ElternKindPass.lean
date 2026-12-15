import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.EKPG.Datenhaltung
import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Fall: Schwangerschaft erst spät bemerkt, Frühgeburt und der Eltern-Kind-Pass (fiktiver Fall)

## Sachverhalt

Lena Berger merkt erst in der 24. Schwangerschaftswoche, dass sie
schwanger ist; die Beschwerden hat sie auf eine Erkrankung geschoben, ein Anlass zu einer Untersuchung, bei der sie von der
Schwangerschaft hätte erfahren können, bestand für sie nicht (das macht sie glaubhaft). Der Sohn Jonas kommt am 15. März 2027
in der 34. Schwangerschaftswoche zur Welt. Lena Berger lässt die dritte Untersuchung (Fenster 24 bis 28) und die vierte
(Fenster 30 bis 34) vornehmen, die fünfte (35 bis 38) wegen der Geburt in der 34. Woche nicht mehr; die fünf Untersuchungen des
Kindes macht sie rechtzeitig. Erste und zweite Schwangerenuntersuchung (Fenster bis zur 16. bzw. 22. Woche) hat sie nicht
gemacht. Das Kinderbetreuungsgeld bezieht sie später; zu klären ist, ob ihr die Nachweise gekürzt werden müssten.

Ist die Voraussetzung der Weitergewährung des Kinderbetreuungsgeldes in voller Höhe nach der Eltern-Kind-Pass-Untersuchungsprogramm-
Verordnung erfüllt, wann wird der elektronische Eltern-Kind-Pass von Jonas geschlossen, und ab wann kann er seine Rechte
daran selbst wahrnehmen?

## Was der Fall zeigt

* **Zwei Ausnahmen des § 9 EKPUV nebeneinander** (`fall_voraussetzung`): Die späte Feststellung (§ 9 Abs 2: erste und zweite
  Untersuchung sind nicht erforderlich, denn ihre Fenster endeten vor der Feststellung) und die Frühgeburt (§ 9 Abs 3: die
  fünfte Untersuchung ist nicht erforderlich, denn die Geburt liegt vor ihrem Fenster) schließen zusammen genau diese drei
  Untersuchungen aus; erforderlich bleibt die dritte. Die vierte ist im Modell **offen**: Die Geburt in der 34. Woche liegt im
  Fenster 30 bis 34, und ob „Untersuchungstermin“ in § 9 Abs 3 den Beginn oder das Ende des Fensters meint, sagt die Verordnung
  nicht. Weil Lena Berger sie tatsächlich vornehmen lässt, bleibt die Voraussetzung trotzdem erfüllt.
* **Eine Wertung entscheidet** (`fall_ohne_entscheidung`): Ob die späte Feststellung die Voraussetzungen des § 9 Abs 2 erfüllt,
  ist eine Wertung (hier bejaht); bleibt sie offen, bleibt auch das Ergebnis offen.
* **Die Folge für das Geld** (`fall_abzug`): Nur wenn das Ergebnis `ja` ist, entfällt der Abzug von 1 300 Euro (Modul
  `KBGG.Kinderbetreuungsgeld`, § 3 Abs 4 und § 24a Abs 4 KBGG); bei `offen` sagt das Modell nichts.
* **Das Kind und sein eEKP** (`fall_ekp_kind`, `fall_rechte_kind`): Der eEKP von Jonas wird nach dem Ende des 62. Lebensmonats
  geschlossen; die Rechte nach § 8 Abs 3 EKPG kann er ab dem vollendeten 14. Lebensjahr selbst wahrnehmen (Vermutung).

Die Namen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.ElternKindPass

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.EKPG.Untersuchungsprogramm.Schwangerenuntersuchung
open AustrianLawLean.EKPG.Untersuchungsprogramm.Kindesuntersuchung
open AustrianLawLean.EKPG.Datenhaltung

/-- Die Tatsachen: Feststellung in der 24. Woche, Geburt in der 34. Woche; § 9 Abs 2 EKPUV ist (von Lena Berger
    glaubhaft gemacht und hier bejaht) erfüllt. -/
def verlauf : Verlauf := { festgestelltInWoche := 24, geburtInWoche := 34, abs2 := .ja }

/-- Nachweis: dritte und vierte Schwangerenuntersuchung und alle fünf Kindesuntersuchungen rechtzeitig. -/
def nachweis : Nachweis :=
  { schwangereRechtzeitig := fun u => u == dritte || u == vierte, kindRechtzeitig := fun _ => true }

/-- Geburtsdatum des Kindes. -/
def geburtJonas : Datum := ⟨2027, 3, 15⟩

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
    kbgErfuellt { verlauf with abs2 := .offen } nachweis = .offen ∧
    kbgErfuellt { verlauf with abs2 := .nein }
      { nachweis with schwangereNichtZuVertreten := fun _ => .nein } = .nein := by
  decide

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
    abzug (kbgErfuellt { verlauf with abs2 := .offen } nachweis) = none ∧
    abzug (kbgErfuellt { verlauf with abs2 := .nein }
      { nachweis with schwangereNichtZuVertreten := fun _ => .nein }) = some 130000 := by
  decide

/-- **Satz (der eEKP des Kindes):** Jonas ist am 15. März 2027 geboren; der 62. Lebensmonat endet am 14. Mai 2032, der eEKP
    wird am 24. Mai 2032 geschlossen und die Daten werden am 14. Mai 2062 gelöscht; die Schwangere (eEKP bezogen auf die
    Geburt) wird 83 Tage nach der Geburt, am 6. Juni 2027, geschlossen. -/
theorem fall_ekp_kind :
    schliessungKind geburtJonas = ⟨2032, 5, 24⟩ ∧ loeschungKind geburtJonas = ⟨2062, 5, 14⟩ ∧
    schliessungSchwangere (.geburt geburtJonas) = ⟨2027, 6, 6⟩ := by
  decide +kernel

/-- **Satz (Rechte des Kindes, Vermutung):** Jonas ist am 15. März 2041 (14. Geburtstag) vermutlich entscheidungsfähig, am
    14. März 2041 noch nicht (offen); eine Wertung `nein` nach § 24 Abs 2 ABGB verdrängt die Vermutung. -/
theorem fall_rechte_kind :
    entscheidungsfaehigkeit geburtJonas ⟨2041, 3, 15⟩ .offen = .vermutet ∧
    entscheidungsfaehigkeit geburtJonas ⟨2041, 3, 14⟩ .offen = .offen ∧
    entscheidungsfaehigkeit geburtJonas ⟨2041, 3, 15⟩ .nein = .nein := by
  decide

end AustrianLawLean.Faelle.ElternKindPass
