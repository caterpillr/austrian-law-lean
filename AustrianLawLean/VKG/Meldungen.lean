import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Väter-Karenzgesetz: Meldungen rund um die Geburt (§§ 1a Abs 3, 2 Abs 5 VKG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. VKG § 1a (`NOR40216903`), § 2 (`NOR40255823`). Gesetzesnummer `10008674`.

Zitate:
* **§ 1a Abs 3 Satz 1 und 2 VKG** (`NOR40216903`): „Beabsichtigt der Arbeitnehmer, eine Freistellung nach Abs. 1 in Anspruch
  zu nehmen, hat er spätestens drei Monate vor dem errechneten Geburtstermin seinem Arbeitgeber unter Bekanntgabe des
  Geburtstermins den voraussichtlichen Beginn der Freistellung anzukündigen (Vorankündigung). Der Arbeitnehmer hat den
  Arbeitgeber unverzüglich von der Geburt seines Kindes zu verständigen und spätestens eine Woche nach der Geburt den
  Antrittszeitpunkt der Freistellung bekannt zu geben.“
* **§ 2 Abs 5 Satz 1 VKG** (`NOR40255823`): „Nimmt der Arbeitnehmer Karenz zum frühestmöglichen Zeitpunkt (Abs. 2 oder 3)
  in Anspruch, hat er seinem Arbeitgeber spätestens acht Wochen nach der Geburt des Kindes Beginn und Dauer der Karenz
  bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "VKG §1a" --gericht Justiz` und `"VKG §2"` (je ein Rechtssatz). Keiner
wurde für die hier gerechneten Fristen ausgewertet.

## Befunde

* Der Papamonat verlangt eine Vorankündigung drei Monate vor dem errechneten Termin; die Geburt ist unverzüglich, der
  Antritt binnen einer Woche zu melden (`vkg_mitteilungsfristen`).

## Nicht modelliert

* Die Meldung bei Frühgeburt ohne Vorankündigung, spätere Karenzanträge und die Folgen verspäteter Meldungen.

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p1a/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p1a/abs3/satz3: keine Meldefrist dieses Moduls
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
@nicht-modelliert p2/abs5/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs5/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs5/satz4: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs5/satz5: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs5a: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p2/abs8: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a Abs 3, 2 Abs 5 VKG | `vkg_mitteilungsfristen`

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

theorem vkg_mitteilungsfristen :
    frist .vorankuendigungPapamonat = .monate 3 ∧ frist .geburt = .unverzueglich ∧
    frist .antrittPapamonat = .wochen 1 ∧ frist .karenz = .wochen 8 := by decide

end AustrianLawLean.VKG.Meldungen
