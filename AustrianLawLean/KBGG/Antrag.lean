/-!
# Kinderbetreuungsgeld: später Antrag (§ 4 KBGG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. KBGG § 4 (`NOR40182276`). Gesetzesnummer `20001474`.

Zitate:
* **§ 4 KBGG** (`NOR40182276`): „(1) Das Kinderbetreuungsgeld gebührt auf Antrag, frühestens ab dem Tag der Geburt des
  Kindes, bei Adoptiv- und Pflegekindern frühestens ab dem Tag, ab dem das Kind in Pflege genommen wird. (2) Wird der Antrag
  erst später gestellt, so gebührt das Kinderbetreuungsgeld rückwirkend bis zum Höchstausmaß von 182 Tagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "KBGG §4" --gericht Justiz` (0 Treffer in den Rechtssätzen; die
Entscheidungstexte wurden nicht durchsucht).

## Befunde

* Wer den Antrag später als 182 Tage nach der Geburt stellt, verliert die früheren Tage (`kbgg_rueckwirkung_beispiele`).

## Nicht modelliert

* Die Zählung der Tage am Rand (Annahme: Tage vor dem Antragstag), die Anspruchsdauer (§§ 3 und 5) und die Höhe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 KBGG | `kbgg_rueckwirkung_beispiele`

namespace AustrianLawLean.KBGG.Antrag

/-- § 4 Abs 1 und 2: Der erste Tag, für den das Kinderbetreuungsgeld gebührt, als Tage seit der Geburt, wenn der Antrag
    `antragTag` Tage nach der Geburt gestellt wird: frühestens der Geburtstag, rückwirkend höchstens 182 Tage.
    @key p4/abs1, p4/abs2 -/
def ersterTag (antragTag : Nat) : Nat := antragTag - 182

theorem kbgg_rueckwirkung_beispiele :
    ersterTag 0 = 0 ∧ ersterTag 100 = 0 ∧ ersterTag 182 = 0 ∧ ersterTag 183 = 1 ∧ ersterTag 400 = 218 := by decide

end AustrianLawLean.KBGG.Antrag
