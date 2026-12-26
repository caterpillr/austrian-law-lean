import AustrianLawLean.MSchG.Schutzfristen
import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Mutterschutzgesetz 1979: Mitteilung der Schwangerschaft und der Karenz (§§ 3 Abs 4, 15 Abs 3 MSchG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. MSchG § 3 (`NOR40262510`), § 5 (`NOR40057689`), § 15 (`NOR40255811`). Gesetzesnummer `10008464`.

Zitate:
* **§ 3 Abs 4 Satz 1 MSchG** (`NOR40262510`): „Werdende Mütter haben, sobald ihnen ihre Schwangerschaft bekannt ist, dem
  Dienstgeber hievon unter Bekanntgabe des voraussichtlichen Geburtstermines Mitteilung zu machen.“
* **§ 15 Abs 3 Satz 1 MSchG** (`NOR40255811`): „Die Dienstnehmerin hat Beginn und Dauer der Karenz dem Dienstgeber bis zum
  Ende der Frist des § 5 Abs. 1 bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "MSchG 1979 §3" --gericht Justiz` und `"MSchG 1979 §15"` (je 0 Treffer in
den Rechtssätzen; die Entscheidungstexte wurden nicht durchsucht).

## Befunde

* Die Frist für die Karenzmeldung endet mit der Schutzfrist nach der Geburt; bei Früh-, Mehrlings- oder
  Kaiserschnittgeburten läuft sie länger (`karenz_beispiele`).

## Nicht modelliert

* Die Meldung eines späteren Karenzantritts oder einer Verlängerung (§ 15 Abs 3 Sätze 2 bis 5), die Folgen einer
  verspäteten Meldung und die Pflicht des Dienstgebers (§ 3 Abs 6).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p3/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs3a: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs4/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs4/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs4/satz4: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs7: keine Meldefrist dieses Moduls
@nicht-modelliert p3/abs8: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p5/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs1: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs1a: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs1b: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3/satz4: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3/satz5: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs3a: keine Meldefrist dieses Moduls
@nicht-modelliert p15/abs4: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 4, 15 Abs 3 MSchG | `schwangerschaft_sofort`, `karenz_beispiele`

namespace AustrianLawLean.MSchG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist Datum)
open AustrianLawLean.MSchG.Schutzfristen (Geburt endeSchutzfristNach)

/-- § 3 Abs 4 Satz 1: Frist für die Mitteilung der Schwangerschaft an den Dienstgeber („sobald bekannt“).
    @key p3/abs4/satz1 -/
def schwangerschaftsFrist : Meldefrist := .unverzueglich

/-- § 15 Abs 3 Satz 1: Ist die Bekanntgabe von Beginn und Dauer der Karenz am Tag `am` rechtzeitig (bis zum Ende der
    Frist des § 5 Abs 1)?
    @key p15/abs3/satz1 -/
def karenzMeldungRechtzeitig (g : Geburt) (am : Datum) : Bool :=
  decide (Datum.toTag am ≤ Datum.toTag (endeSchutzfristNach g))

theorem schwangerschaft_sofort : schwangerschaftsFrist = .unverzueglich := by decide

/-- Geburt am 10. 3. 2027 (kein Sonderfall): acht Wochen bis 5. 5. 2027; Kaiserschnitt: zwölf Wochen bis 2. 6. 2027. -/
theorem karenz_beispiele :
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 5⟩ = true ∧
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, false, 0⟩ ⟨2027, 5, 6⟩ = false ∧
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 2⟩ = true ∧
    karenzMeldungRechtzeitig ⟨⟨2027, 3, 10⟩, ⟨2027, 3, 10⟩, true, 0⟩ ⟨2027, 6, 3⟩ = false := by
  decide +kernel

end AustrianLawLean.MSchG.Meldungen
