import AustrianLawLean.Grundlagen.Datum

/-!
# Einvernehmliche Auflösung in der Schutzzeit (§ 10 Abs 7 MSchG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`): § 10 (`NOR40178133`).

Zitate:
* **§ 10 Abs 7 MSchG:** „Eine einvernehmliche Auflösung des Dienstverhältnisses ist nur dann rechtswirksam, wenn sie schriftlich vereinbart wurde. Bei minderjährigen Dienstnehmerinnen muß dieser Vereinbarung überdies eine Bescheinigung eines Gerichts (§ 92 ASGG) oder einer gesetzlichen Interessenvertretung der Dienstnehmer beigeschlossen sein, aus der hervorgeht, daß die Dienstnehmerin über den Kündigungsschutz nach diesem Bundesgesetz belehrt wurde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

§ 10 gilt für Dienstnehmerinnen in der Schutzzeit (Schwangerschaft bis vier Monate nach der Entbindung, Abs 1);
dass die Person in der Schutzzeit ist, setzt die Funktion voraus. Kündigung und Zustimmung des Gerichts:
`MSchG.Entlassungsschutz`, `MSchG.KarenzSchutz`. Keine Rechtsprechung abgefragt. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 7 MSchG (einvernehmliche Auflösung in der Schutzzeit nur schriftlich) | `aufloesung_ohne_schriftform_unwirksam`

/-! @nicht-modelliert 10008464/p10/abs1: Kündigungsschutz.
    @nicht-modelliert 10008464/p10/abs1a: Fehlgeburt.
    @nicht-modelliert 10008464/p10/abs2: Bekanntgabe nach der Kündigung.
    @nicht-modelliert 10008464/p10/abs3: Zustimmung des Gerichts.
    @nicht-modelliert 10008464/p10/abs4: Kündigung während Karenz und Teilzeit.
    @nicht-modelliert 10008464/p10/abs5: Wiederaufnahme nach Stilllegung.
    @nicht-modelliert 10008464/p10/abs6: Rechtsunwirksamkeit der Kündigung.
    @nicht-modelliert 10008464/p10/abs8: Freie Dienstnehmerinnen. -/

namespace AustrianLawLean.MSchG.Aufloesung

/-- § 10 Abs 7: Sind die Formvoraussetzungen erfüllt? `some false` heißt unwirksam; `none`: Die Form ist erfüllt, über
    weitere Voraussetzungen der Auflösung sagt Abs 7 nichts.
    @key 10008464/p10/abs7 -/
def einvernehmlich (schriftlich minderjaehrig bescheinigung : Bool) : Option Bool :=
  if !schriftlich || (minderjaehrig && !bescheinigung) then some false else none

/-- Mündlich ist die einvernehmliche Auflösung unwirksam, Minderjährige brauchen zusätzlich die Bescheinigung. -/
theorem aufloesung_ohne_schriftform_unwirksam :
    einvernehmlich false false true = some false ∧ einvernehmlich true false false = none ∧
    einvernehmlich true true false = some false ∧ einvernehmlich true true true = none := by decide

end AustrianLawLean.MSchG.Aufloesung
