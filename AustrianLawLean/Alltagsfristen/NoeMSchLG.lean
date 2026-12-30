import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeVKG.Teilzeit
import AustrianLawLean.NoeMSchLG.Teilzeit

/-!
# NÖ Elternteilzeit im Landesdienst: Meldefristen

Zwei Zeilen der Fristen-Seite (§ 11 Abs 6 NÖ VKUG, § 15f Abs 7 NÖ MSchLG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Meldefristen der Elternteilzeit (§ 11 NÖ VKUG, § 15f NÖ MSchLG) | `noe_teilzeit_meldefristen`

namespace AustrianLawLean.Alltagsfristen.NoeMSchLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieser Gesetze. -/
inductive Zeile where
  /-- Vater ohne Karenz meldet die Teilzeit. -/
  | vaterTeilzeit
  /-- Mutter meldet die Teilzeit im Anschluss. -/
  | mutterAnschluss
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vaterTeilzeit => .wochen 8
  | .mutterAnschluss => .monate 3

def beginn : Zeile → Beginn
  | .vaterTeilzeit => .entbindung
  | .mutterAnschluss => .karenzEnde

def frei : Zeile → Frei
  | .vaterTeilzeit => .offen
  | .mutterAnschluss => .offen

/-- Bei Geburt am 1. März 2027 ist die Meldung des Vaters am 26. April rechtzeitig, am Tag danach nicht; bei Ende der Karenz am
    1. Juni 2027 meldet die Mutter am 1. März rechtzeitig, am 2. März nicht. -/
theorem noe_teilzeit_meldefristen :
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ true = .nein ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NoeMSchLG
