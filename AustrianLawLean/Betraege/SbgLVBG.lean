import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SbgLVBG.Zulagen

/-!
# Übersicht „Beträge“: Verwaltungsdienstzulage in Salzburg

Die Zeile dieses Gesetzes auf der Seite Beträge. Jede Zeile ist der Aufruf einer Funktion eines Fachmoduls; 2027 gilt der Stichtag 1. Juli, für den noch nichts kundgemacht ist.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Verwaltungsdienstzulage der Salzburger Landes-Vertragsbediensteten (§ 56) | `zeileSbgVerwaltungsdienstzulage`

namespace AustrianLawLean.Betraege.SbgLVBG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Verwaltungsdienstzulage je Monat in Cent (§ 56 Abs 3 L-VBG), Schema II, vollbeschäftigt, Dienstverhältnis von vor 2016. -/
def sbgVerwaltungsdienstzulage : Jahr → List Nat
  | .j2026 => (SbgLVBG.Zulagen.verwaltungsdienstzulage ⟨⟨2010, 1, 1⟩, false⟩ ⟨2026, 7, 1⟩ .zwei true).toList
  | .j2027 => (SbgLVBG.Zulagen.verwaltungsdienstzulage ⟨⟨2010, 1, 1⟩, false⟩ ⟨2027, 7, 1⟩ .zwei true).toList

theorem zeileSbgVerwaltungsdienstzulage : sbgVerwaltungsdienstzulage .j2026 = [29520] ∧ sbgVerwaltungsdienstzulage .j2027 = [] := by decide

end AustrianLawLean.Betraege.SbgLVBG
