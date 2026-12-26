import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Väter-Karenzgesetz: Meldungen rund um die Geburt (§§ 1a Abs 3, 2 Abs 5, 3 Abs 3 VKG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. VKG § 1a (`NOR40216903`), § 2 (`NOR40255823`), § 3 (`NOR40255824`). Gesetzesnummer `10008674`.

Zitate:
* **§ 1a Abs 3 Satz 1 und 2 VKG** (`NOR40216903`): „Beabsichtigt der Arbeitnehmer, eine Freistellung nach Abs. 1 in Anspruch
  zu nehmen, hat er spätestens drei Monate vor dem errechneten Geburtstermin seinem Arbeitgeber unter Bekanntgabe des
  Geburtstermins den voraussichtlichen Beginn der Freistellung anzukündigen (Vorankündigung). Der Arbeitnehmer hat den
  Arbeitgeber unverzüglich von der Geburt seines Kindes zu verständigen und spätestens eine Woche nach der Geburt den
  Antrittszeitpunkt der Freistellung bekannt zu geben.“
* **§ 2 Abs 5 Satz 1 VKG** (`NOR40255823`): „Nimmt der Arbeitnehmer Karenz zum frühestmöglichen Zeitpunkt (Abs. 2 oder 3)
  in Anspruch, hat er seinem Arbeitgeber spätestens acht Wochen nach der Geburt des Kindes Beginn und Dauer der Karenz
  bekannt zu geben.“
* **§ 1a Abs 3 Satz 3 VKG** (`NOR40216903`): „Kann die Vorankündigung der Freistellungsabsicht auf Grund einer Frühgeburt
  nicht erfolgen, hat er dem Arbeitgeber die Geburt unverzüglich anzuzeigen und den Antrittszeitpunkt der Freistellung nach
  Abs. 1 spätestens eine Woche nach der Geburt bekannt zu geben.“
* **§ 2 Abs 5 Sätze 2 bis 4 VKG** (`NOR40255823`): „Der Arbeitnehmer kann seinem Arbeitgeber spätestens drei Monate, dauert
  die Karenz jedoch weniger als drei Monate, spätestens zwei Monate vor dem Ende seiner Karenz, bekannt geben, dass er die
  Karenz verlängert und bis wann. Hat die Mutter keinen Anspruch auf Karenz, kann der Arbeitnehmer Karenz auch zu einem
  späteren Zeitpunkt in Anspruch nehmen. In diesem Fall hat er seinem Arbeitgeber Beginn und Dauer der Karenz spätestens drei
  Monate vor dem Antritt der Karenz bekannt zu geben.“
* **§ 3 Abs 3 Sätze 1 und 2 VKG** (`NOR40255824`): „Nimmt der Arbeitnehmer Karenz im Anschluss an eine Karenz der Mutter in
  Anspruch, hat er spätestens drei Monate vor Ende der Karenz der Mutter seinem Arbeitgeber Beginn und Dauer seiner Karenz
  bekannt zu geben. Beträgt die Karenz der Mutter im Anschluss an das Beschäftigungsverbot gemäß § 5 Abs. 1 des
  Mutterschutzgesetzes 1979, BGBl. Nr. 221, gleichartiger österreichischer Rechtsvorschriften oder gleichartiger
  Rechtvorschriften der Mitgliedstaaten des Europäischen Wirtschaftsraumes jedoch weniger als drei Monate, so hat der
  Arbeitnehmer Beginn und Dauer seiner Karenz spätestens zum Ende der Frist gemäß § 2 Abs. 2 zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "VKG §1a" --gericht Justiz` und `"VKG §2"` (je ein Rechtssatz). Keiner
wurde für die hier gerechneten Fristen ausgewertet.

## Befunde

* **Befund:** Kommt das Kind so früh, dass die Vorankündigung nicht mehr möglich war, ist der Anspruch nicht verloren:
  Geburt sofort melden, Antritt binnen einer Woche (`fruehgeburt_beispiele`).
* Der Papamonat verlangt eine Vorankündigung drei Monate vor dem errechneten Termin; die Geburt ist unverzüglich, der
  Antritt binnen einer Woche zu melden (`vkg_mitteilungsfristen`).

## Nicht modelliert

* Die Vereinbarung nach Ablauf der Fristen und die Folgen verspäteter Meldungen.

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p1a/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs3/satz4: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs5/satz5: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs5a: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs8: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs3/satz3: keine Frist (Vereinbarung nach Fristablauf)
@nicht-modelliert p3/abs4: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a Abs 3, 2 Abs 5, 3 Abs 3 VKG | `vkg_mitteilungsfristen`, `fruehgeburt_beispiele`, `karenz_teilung_vater`

namespace AustrianLawLean.VKG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- Was der Vater dem Arbeitgeber mitzuteilen hat. -/
inductive Mitteilung where
  /-- Vorankündigung des Papamonats, vor dem errechneten Geburtstermin. -/
  | vorankuendigungPapamonat
  /-- Verständigung von der Geburt (Papamonat). -/
  | geburt
  /-- Antrittszeitpunkt des Papamonats, nach der Geburt. -/
  | antrittPapamonat
  /-- Beginn und Dauer der Karenz zum frühestmöglichen Zeitpunkt, nach der Geburt. -/
  | karenz
  deriving DecidableEq, Repr

/-- §§ 1a Abs 3, 2 Abs 5: Die Frist der Mitteilung (bei der Vorankündigung: Abstand vor dem errechneten Termin).
    @key p1a/abs3/satz1, p1a/abs3/satz2, p2/abs5/satz1 -/
def frist : Mitteilung → Meldefrist
  | .vorankuendigungPapamonat => .monate 3
  | .geburt => .unverzueglich
  | .antrittPapamonat => .wochen 1
  | .karenz => .wochen 8

/-- § 1a Abs 3 Sätze 1 bis 3: Welche Mitteilungen schuldet der Arbeitnehmer für den Papamonat? `vorankuendigungUnmoeglich`:
    Die Vorankündigung konnte wegen einer Frühgeburt nicht erfolgen.
    @key p1a/abs3/satz3 -/
def papamonatMitteilungen (vorankuendigungUnmoeglich : Bool) : List Mitteilung :=
  if vorankuendigungUnmoeglich then [.geburt, .antrittPapamonat]
  else [.vorankuendigungPapamonat, .geburt, .antrittPapamonat]

/-- Bis wann ist eine Karenz im Anschluss an die Karenz der Mutter bekannt zu geben? -/
inductive Anschlussfrist where
  /-- Spätestens `n` Monate vor dem Ende der Karenz der Mutter. -/
  | monateVorEnde (n : Nat)
  /-- Spätestens zum Ende der Frist des § 2 Abs 2 (Beschäftigungsverbot der Mutter nach der Geburt). -/
  | bisEndeSchutzfrist
  deriving DecidableEq, Repr

/-- § 3 Abs 3: `nachSchutzfrist`: die Karenz der Mutter schließt an das Beschäftigungsverbot an; `monate`: ihre Dauer.
    @key p3/abs3/satz1, p3/abs3/satz2 -/
def teilungsFrist (nachSchutzfrist : Bool) (monate : Nat) : Anschlussfrist :=
  if nachSchutzfrist && decide (monate < 3) then .bisEndeSchutzfrist else .monateVorEnde 3

/-- § 2 Abs 5 Satz 2: Vorlauf der Verlängerung in Monaten vor dem Ende der eigenen Karenz.
    @key p2/abs5/satz2 -/
def verlaengerungVorlaufMonate (karenzMonate : Nat) : Nat := if karenzMonate < 3 then 2 else 3

/-- § 2 Abs 5 Sätze 3 und 4: Vorlauf in Monaten für einen späteren Antritt, wenn die Mutter keinen Anspruch hat; sonst
    `none` (diese Sätze regeln den Fall nicht).
    @key p2/abs5/satz3, p2/abs5/satz4 -/
def spaeterAntrittVorlaufMonate (mutterHatAnspruch : Bool) : Option Nat :=
  if mutterHatAnspruch then none else some 3

theorem fruehgeburt_beispiele :
    papamonatMitteilungen true = [.geburt, .antrittPapamonat] ∧
    papamonatMitteilungen false = [.vorankuendigungPapamonat, .geburt, .antrittPapamonat] := by decide

theorem karenz_teilung_vater :
    teilungsFrist true 2 = .bisEndeSchutzfrist ∧ teilungsFrist true 3 = .monateVorEnde 3 ∧
    teilungsFrist false 2 = .monateVorEnde 3 ∧ verlaengerungVorlaufMonate 2 = 2 ∧ verlaengerungVorlaufMonate 3 = 3 ∧
    spaeterAntrittVorlaufMonate false = some 3 ∧ spaeterAntrittVorlaufMonate true = none := by decide

theorem vkg_mitteilungsfristen :
    frist .vorankuendigungPapamonat = .monate 3 ∧ frist .geburt = .unverzueglich ∧
    frist .antrittPapamonat = .wochen 1 ∧ frist .karenz = .wochen 8 := by decide

end AustrianLawLean.VKG.Meldungen
