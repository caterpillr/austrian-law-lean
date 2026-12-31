import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StPO.BeitragKostenAngeklagter

/-!
# Fristen aus der Strafprozeßordnung für die Übersicht (§§ 196a Abs 4, 393a Abs 4 StPO)

Die Zeilen der Fristen-Seite zum Antrag auf einen Beitrag zu den Kosten der Verteidigung nach einem Freispruch oder einer Einstellung. Das Ende
rechnet `StPO.BeitragKostenVerteidigung.antragsfristEnde`; ob § 84 Abs 1 Z 5 StPO das Ende an freien Tagen verschiebt, sagt der Text nicht.

## Geltungsbeginn

Die Zeilen gelten für die Fassung der §§ 196a und 393a am 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Beitrag zu den Verteidigungskosten (§§ 196a, 393a StPO) | `stpo_verteidigerbeitrag_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.StPO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag nach einem Freispruch oder einer Einstellung in der Hauptverhandlung (§ 393a Abs 4). -/
  | stpoBeitragNachFreispruch
  /-- Antrag nach der Einstellung eines Ermittlungsverfahrens (§ 196a Abs 4). -/
  | stpoBeitragNachEinstellung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .stpoBeitragNachFreispruch => .jahre 3
  | .stpoBeitragNachEinstellung => .jahre 3

def beginn : Zeile → Beginn
  | .stpoBeitragNachFreispruch => .verstaendigungEntscheidung
  | .stpoBeitragNachEinstellung => .verstaendigungEntscheidung

def frei : Zeile → Frei
  | .stpoBeitragNachFreispruch => .offen
  | .stpoBeitragNachEinstellung => .offen

/-- Verständigung am Donnerstag, 10. Dezember 2026: Der 10. Dezember 2029 (ein Werktag) ist noch rechtzeitig, der 11. nicht; nach der
Einstellung des Ermittlungsverfahrens geht der Antrag an die Staatsanwaltschaft. -/
theorem stpo_verteidigerbeitrag_drei_jahre :
    AustrianLawLean.StPO.BeitragKostenAngeklagter.antragRechtzeitig (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩)
      ((dauer .stpoBeitragNachFreispruch).ab ⟨2026, 12, 10⟩).toTag = .nichtGeregelt ∧
    AustrianLawLean.StPO.BeitragKostenAngeklagter.antragRechtzeitig (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩)
      (Datum.toTag ⟨2029, 12, 11⟩) = .ausgeschlossen ∧
    AustrianLawLean.StPO.BeitragKostenVerteidigung.antragEingebracht (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) .staatsanwaltschaft
      ((dauer .stpoBeitragNachEinstellung).ab ⟨2026, 12, 10⟩).toTag = .besteht ∧
    AustrianLawLean.StPO.BeitragKostenVerteidigung.antragEingebracht (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) .staatsanwaltschaft
      (Datum.toTag ⟨2029, 12, 11⟩) = .ausgeschlossen := by decide +kernel

end AustrianLawLean.Alltagsfristen.StPO
