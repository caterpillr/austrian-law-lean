import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Pruefungen.Mietvertragscheck

/-!
# Übergangsrecht des 5. MILG (§ 49k MRG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Mietrechtsgesetz (MRG, Gesetzesnummer `10002531`): § 49k (`NOR40273697`).

Zitate:
* **§ 49k MRG:** „(1) Die Änderungen der §§ 2, 16, 29 und 37 in der Fassung des 5. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, treten mit 1. Jänner 2026 in Kraft. (2) § 2 Abs. 1 in der Fassung des 5. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, ist auf Mietverträge anzuwenden, die nach dem 31. Dezember 2025 geschlossen werden. (3) § 16 Abs. 6 in der Fassung des 5. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, gilt für Valorisierungen nach der am 1. Juli 2023 mietrechtlich wirksam gewordenen Erhöhung (BGBl. II Nr. 170/2023). (4) § 29 in der Fassung des 5. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, ist auf Mietverträge anzuwenden, die nach dem 31. Dezember 2025 geschlossen oder vertraglich oder gesetzlich erneuert werden; für vor dem 1. Jänner 2026 vereinbarte Befristungen bleibt die bisherige Rechtslage weiter anwendbar. (5) § 37 Abs. 3 Z 17 in der Fassung des 5. Mietrechtlichen Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, ist auf Verfahren anzuwenden, die nach dem 31. Dezember 2025 anhängig gemacht werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu vorhandenen Modulen

`Pruefungen.Mietvertragscheck` wählt die Fassung des § 29 nach dem Abschlusstag (`Pruefungen.Mietvertragscheck.ab2026`); `neueFassung29` stimmt für den Abschluss damit überein (`abschluss_wie_mietvertragscheck`) und berücksichtigt zusätzlich die Erneuerung. `MRG.Mietvertrag` prüft die Befristung stets nach der neuen Fassung; das gilt nur für Verträge ab 2026.

## Rechtsprechung

Keine Judikaturabfrage in diesem Paket.

## Spannungen

Keine. Abs 4 nennt eine Erneuerung als Fall der neuen Fassung und zugleich vor 2026 vereinbarte Befristungen als Fall der alten; das Modell liest die Ausnahme für die vereinbarte Befristung selbst, die Regel für eine nach 2025 erfolgende Erneuerung.

## Befunde

* **§ 49k Abs 2: § 2 Abs 1 neu für nach 2025 geschlossene Mietverträge (`paragraph2_grenze`).**
* **§ 49k Abs 3: § 16 Abs 6 neu für Valorisierungen nach dem 1. Juli 2023 (`valorisierung_grenze`).**
* **§ 49k Abs 4: § 29 neu für nach 2025 geschlossene oder erneuerte Verträge; die alte Mindestdauer bleibt für die vorher vereinbarte, nicht erneuerte Befristung (`alte_befristung_bleibt`, `erneuerung_bringt_neue_fassung`, `abschluss_wie_mietvertragscheck`).**
* **§ 49k Abs 5: § 37 Abs 3 Z 17 neu für nach 2025 anhängig gemachte Verfahren (`verfahren_grenze`).**

**Annahmen:** (1) Die Eingaben sind die Tage des Abschlusses, der Erneuerung, der Valorisierung und des Anhängigmachens. (2) Eine Erneuerung ist als Tag eingegeben, ob sie vertraglich oder gesetzlich ist, macht keinen Unterschied.

## Nicht modelliert

* Der Inhalt der geänderten §§ 2, 16, 29 und 37; die Befristungsdauer nach § 29 nF steht in `MRG.Mietvertrag`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49k MRG (Übergangsrecht des 5. MILG) | `alte_befristung_bleibt`, `erneuerung_bringt_neue_fassung`, `verfahren_grenze`

namespace AustrianLawLean.MRG.Uebergang5Milg

open AustrianLawLean.Grundlagen (Datum)

/-- Der Stichtag: 1. Jänner 2026. -/
def stichtag : Datum := ⟨2026, 1, 1⟩

/-- § 49k Abs 2: Gilt § 2 Abs 1 neu für den am `abschluss` geschlossenen Mietvertrag?
    * @key 10002531/p49k/abs2
    * @nicht-modelliert 10002531/p49k/abs1: Inkrafttreten; die einzelnen Anwendungsregeln stehen in den Abs 2 bis 5. -/
def neueFassung2 (abschluss : Datum) : Bool := Datum.le stichtag abschluss

/-- § 49k Abs 3: Gilt § 16 Abs 6 neu für eine Valorisierung am Tag `tag`?
    * @key 10002531/p49k/abs3 -/
def neueFassung16 (tag : Datum) : Bool := Datum.lt ⟨2023, 7, 1⟩ tag

/-- § 49k Abs 4: Gilt § 29 neu? Bei Abschluss nach 2025 oder einer nach 2025 erfolgten Erneuerung; die vorher vereinbarte,
    nicht erneuerte Befristung bleibt nach bisheriger Rechtslage.
    * @key 10002531/p49k/abs4 -/
def neueFassung29 (abschluss : Datum) (erneuerung : Option Datum) : Bool :=
  Datum.le stichtag abschluss || erneuerung.any (Datum.le stichtag)

/-- § 49k Abs 5: Gilt § 37 Abs 3 Z 17 neu für ein am Tag `anhaengig` anhängig gemachtes Verfahren?
    * @key 10002531/p49k/abs5 -/
def neueFassung37 (anhaengig : Datum) : Bool := Datum.le stichtag anhaengig

/-- **Befund (Abs 2):** Die Grenze für § 2. -/
theorem paragraph2_grenze : neueFassung2 ⟨2025, 12, 31⟩ = false ∧ neueFassung2 ⟨2026, 1, 1⟩ = true := by decide

/-- **Befund (Abs 3):** Die Valorisierung vom 1. Juli 2023 selbst ist nicht erfasst. -/
theorem valorisierung_grenze : neueFassung16 ⟨2023, 7, 1⟩ = false ∧ neueFassung16 ⟨2023, 7, 2⟩ = true := by decide

/-- **Befund (Abs 4):** Eine 2023 vereinbarte Befristung bleibt nach alter Rechtslage. -/
theorem alte_befristung_bleibt : neueFassung29 ⟨2023, 5, 1⟩ none = false := by decide

/-- **Befund (Abs 4):** Wird der alte Vertrag 2026 erneuert, gilt die neue Fassung. -/
theorem erneuerung_bringt_neue_fassung :
    neueFassung29 ⟨2023, 5, 1⟩ (some ⟨2026, 5, 1⟩) = true ∧ neueFassung29 ⟨2022, 5, 1⟩ (some ⟨2025, 5, 1⟩) = false := by decide

/-- **Befund (Abs 4):** Ohne Erneuerung entscheidet der Abschlusstag wie in der Mietvertragsprüfung. -/
theorem abschluss_wie_mietvertragscheck (d : Datum) :
    neueFassung29 d none = AustrianLawLean.Pruefungen.Mietvertragscheck.ab2026 d := by
  simp [neueFassung29, stichtag, AustrianLawLean.Pruefungen.Mietvertragscheck.ab2026,
    AustrianLawLean.Pruefungen.Mietvertragscheck.stichtag2026]

/-- **Befund (Abs 5):** Die Grenze für das Verfahren. -/
theorem verfahren_grenze : neueFassung37 ⟨2025, 12, 31⟩ = false ∧ neueFassung37 ⟨2026, 1, 1⟩ = true := by decide

/-- **Befund (Abs 4):** Eine Erneuerung am 1. Jänner 2026 bringt die neue Fassung, am 31. Dezember 2025 noch nicht. -/
theorem erneuerung_am_stichtag :
    neueFassung29 ⟨2023, 5, 1⟩ (some ⟨2026, 1, 1⟩) = true ∧ neueFassung29 ⟨2023, 5, 1⟩ (some ⟨2025, 12, 31⟩) = false := by
  decide

end AustrianLawLean.MRG.Uebergang5Milg
