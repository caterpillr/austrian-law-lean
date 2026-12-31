import AustrianLawLean.Grundlagen.Datum

/-!
# Anti-Doping: Wechsel vom ADBG 2021 zum ADBG 2027 (§§ 35, 36 ADBG 2027)

Quelle: Anti-Doping-Bundesgesetz 2027, BGBl. I Nr. 132/2026, ausgegeben am 28. Dezember 2026 (Kundmachung im RIS;
das konsolidierte RIS führt den Wortlaut noch nicht, deshalb stehen die Zitate hier kursiv). CC BY 4.0.

§ 35: *Dieses Bundesgesetz tritt mit 1. Jänner 2027 in Kraft. Zugleich tritt das Anti-Doping-Bundesgesetz 2021 – ADBG 2021, BGBl. I Nr. 152/2020, außer Kraft.*

§ 36 Abs 1: *Alle mit Ablauf des 31. Dezember 2026 anhängigen Verfahren wegen eines Verstoßes gegen Anti-Doping-Regelungen richten sich nach dem zur Zeit des Verstoßes gegen Anti-Doping-Regelungen geltenden Recht, es sei denn, dass das zur Zeit der Entscheidung geltende Recht für die betroffene Person oder die betroffene Mannschaft günstiger wäre.*

§ 36 Abs 2: *Verfahren wegen Verstößen gegen das ADBG 2021, BGBl. I Nr. 152/2020, richten sich nach den zum Zeitpunkt des Verstoßes gültigen Verfahrensbestimmungen, es sei denn, dass das zur Zeit der Entscheidung geltende Recht für die betroffene Person oder die betroffene Mannschaft günstiger wäre.*

§ 36 Abs 3: *Sportorganisationen gemäß § 2 Z 32 und die BSO haben bis zum Ablauf des 30. Juni 2027 ihren Verpflichtungen gemäß § 23 nachzukommen und ihr Reglement (zB Statuten) entsprechend anzupassen. Falls Sportorganisationen Wettkämpfe oder Meisterschaften veranstalten, haben deren Teilnahmebedingungen ab dem 1. Juli 2027 § 23 Abs. 2 Z 6 zu entsprechen.*

## Wie die Module den Wechsel rechnen

Jede Funktion, deren Ergebnis sich geändert hat, nimmt den Tag des Verstoßes, des Antrags oder der Pflicht als Eingabe.
Bis 31. Dezember 2026 gilt das ADBG 2021, ab 1. Jänner 2027 das ADBG 2027. Wo für einen Verstoß vor 2027 das neue Recht
günstiger sein kann (§ 36), wird das ausgewiesen (offen oder beide Werte), nicht still entschieden. Was das ADBG 2027
nicht mehr regelt, ergibt ab 2027 offen, nie den alten Wert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 35, 36 ADBG 2027: Stichtag des neuen Anti-Doping-Rechts | `adbg_neuesRecht_stichtag`

namespace AustrianLawLean.ADBG.Uebergang

open AustrianLawLean.Grundlagen

/-- Beginn des ADBG 2027 (§ 35 ADBG 2027). -/
def inkraft2027 : Datum := ⟨2027, 1, 1⟩

/-- Ob der Tag unter das ADBG 2027 fällt. -/
def neuesRecht (tag : Datum) : Bool := Datum.le inkraft2027 tag

/-- Der 31. Dezember 2026 ist der letzte Tag des alten, der 1. Jänner 2027 der erste Tag des neuen Rechts. -/
theorem adbg_neuesRecht_stichtag : neuesRecht ⟨2026, 12, 31⟩ = false ∧ neuesRecht ⟨2027, 1, 1⟩ = true := by decide

end AustrianLawLean.ADBG.Uebergang
