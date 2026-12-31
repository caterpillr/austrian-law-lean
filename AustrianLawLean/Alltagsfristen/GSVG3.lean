import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GSVG.KvGeld
import AustrianLawLean.GSVG.Leistungsrecht
import AustrianLawLean.GSVG.Nachentrichtung

/-!
# Fristen aus dem GSVG für die Übersicht (§§ 41, 70, 102a, 104a, 106)

Zeilen der Fristen-Seite für Selbständige, die krank sind, ein Kind erwarten oder Geld von der SVS bekommen. Dauer und Beginn
stammen aus `GSVG.KvGeld`, `GSVG.Leistungsrecht` und `GSVG.Nachentrichtung`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Krankheit, Mutterschaft und Verfall (§§ 41, 70, 102a, 104a, 106 GSVG) | `gsvg3_frist_rueckforderung`, `gsvg3_fristen_krankheit`, `gsvg3_fristen_verfall`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GSVG3

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Lange Arbeitsunfähigkeit melden (§ 104a Abs 3). -/
  | gsvgUnterstuetzungMelden
  /-- Arbeitsunfähigkeit mit Zusatzversicherung melden (§ 106 Abs 2). -/
  | gsvgKrankengeldMelden
  /-- Schwangerschaft melden (§ 102a Abs 6). -/
  | gsvgSchwangerschaftMelden
  /-- Leistungen der Krankenversicherung geltend machen (§ 70 Abs 1). -/
  | gsvgKvLeistung
  /-- Kostenersatz verlangen (§ 70 Abs 2). -/
  | gsvgKostenersatz
  /-- Fällige Pensionsrate abholen (§ 70 Abs 3). -/
  | gsvgPensionsrate
  /-- Zu Ungebühr entrichtete Beiträge zurückfordern (§ 41 Abs 1). -/
  | gsvgBeitraegeZurueck
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gsvgUnterstuetzungMelden => .wochen 6
  | .gsvgKrankengeldMelden => .wochen 1
  | .gsvgSchwangerschaftMelden => .monate 3
  | .gsvgKvLeistung => .jahre 2
  | .gsvgKostenersatz => .monate 42
  | .gsvgPensionsrate => .jahre 1
  | .gsvgBeitraegeZurueck => .jahre 5

def beginn : Zeile → Beginn
  | .gsvgUnterstuetzungMelden => .eintrittEreignis
  | .gsvgKrankengeldMelden => .eintrittEreignis
  | .gsvgSchwangerschaftMelden => .geburtstermin
  | .gsvgKvLeistung => .voraussetzungErfuellt
  | .gsvgKostenersatz => .leistungOderAufwand
  | .gsvgPensionsrate => .faelligkeit
  | .gsvgBeitraegeZurueck => .zahlungBeitraege

def frei : Zeile → Frei
  | .gsvgUnterstuetzungMelden => .offen
  | .gsvgKrankengeldMelden => .offen
  | .gsvgSchwangerschaftMelden => .offen
  | .gsvgKvLeistung => .offen
  | .gsvgKostenersatz => .offen
  | .gsvgPensionsrate => .offen
  | .gsvgBeitraegeZurueck => .offen

open AustrianLawLean.GSVG.KvGeld in
/-- Die Meldefristen: am letzten Tag rechtzeitig, danach nicht. -/
theorem gsvg3_fristen_krankheit :
    meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = .ja ∧ meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 15⟩ = .nein ∧
    krankMeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = .ja ∧ krankMeldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .nein ∧
    schwangerschaftGemeldet ⟨2026, 8, 20⟩ ⟨2026, 5, 20⟩ = .ja ∧ schwangerschaftGemeldet ⟨2026, 8, 20⟩ ⟨2026, 5, 21⟩ = .nein := by
  decide +kernel

open AustrianLawLean.GSVG.Leistungsrecht in
/-- Der Verfall: zwei Jahre, 42 Monate und ein Jahr. -/
theorem gsvg3_fristen_verfall :
    geltendKv ⟨2024, 6, 3⟩ none ⟨2026, 6, 3⟩ = .ja ∧ geltendKv ⟨2024, 6, 3⟩ none ⟨2026, 6, 4⟩ = .nein ∧
    geltendKostenersatz ⟨2023, 1, 9⟩ none ⟨2026, 7, 9⟩ = .ja ∧ geltendKostenersatz ⟨2023, 1, 9⟩ none ⟨2026, 7, 10⟩ = .nein ∧
    pensionsrateVerfallen ⟨2025, 3, 1⟩ 0 ⟨2026, 3, 1⟩ = false ∧ pensionsrateVerfallen ⟨2025, 3, 1⟩ 0 ⟨2026, 3, 2⟩ = true := by
  decide +kernel

/-- Fünf Jahre ab der Zahlung: 2021 gezahlt, 2026 am letzten Tag noch, danach nicht. -/
theorem gsvg3_frist_rueckforderung :
    GSVG.Nachentrichtung.nichtVerjaehrt ⟨2021, 6, 1⟩ none ⟨2026, 6, 1⟩ = .ja ∧
    GSVG.Nachentrichtung.nichtVerjaehrt ⟨2021, 6, 1⟩ none ⟨2026, 6, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GSVG3
