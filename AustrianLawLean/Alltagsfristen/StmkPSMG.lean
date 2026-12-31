import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkPSMG.Aufzeichnungen
import AustrianLawLean.StmkPSMG.Geraete
import AustrianLawLean.StmkPSMG.Bescheinigung
import AustrianLawLean.StmkPSMG.Aufbrauchsfrist

/-!
# Fristen des Steiermärkischen Pflanzenschutzmittelgesetzes 2012 für die Übersicht (§§ 3, 5, 6, 22b)

## Geltungsbeginn

Die gebundenen Funktionen geben vor dem Beginn der modellierten Fassung `offen` (§ 3 Abs 8: 31. Dezember 2014; § 3 Abs 5:
26. November 2015; Geräte: 14. Februar 2015); § 22b gilt für Verwendungen 2027 bis 2029.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Aufzeichnung, Geräteprüfung, Verlängerung der Bescheinigung, Aufbrauchsfrist, Umwandlung (§§ 3, 5, 6, 22b) | `psm_aufzeichnung_frist`, `psm_geraet_frist`, `psm_verlaengerung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkPSMG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Aufzeichnung über eine Verwendung (§ 3 Abs 8). -/
  | aufzeichnung
  /-- Wiederkehrende Überprüfung eines Geräts ab 2020 (§ 5 Abs 1, § 3 der Überprüfungsverordnung). -/
  | geraet
  /-- Antrag auf Verlängerung der Ausbildungsbescheinigung (§ 6 Abs 9). -/
  | verlaengerung
  /-- Aufbrauchsfrist nach der Abverkaufsfrist (§ 3 Abs 5 und 6). -/
  | aufbrauch
  /-- Umwandlung von Papieraufzeichnungen der Jahre 2027 bis 2029 (§ 22b Abs 2). -/
  | umwandlung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aufzeichnung => .tage 2
  | .geraet => .jahre 3
  | .verlaengerung => .jahre 2
  | .aufbrauch => .jahre 1
  | .umwandlung => .tage 30

def beginn : Zeile → Beginn
  | .aufzeichnung => .eintrittEreignis
  | .geraet => .letztePruefung
  | .verlaengerung => .rueckwaertsGewollterBeginn
  | .aufbrauch => .ablaufBefristung
  | .umwandlung => .jahresende

def frei : Zeile → Frei
  | .aufzeichnung => .offen
  | .geraet => .offen
  | .verlaengerung => .offen
  | .aufbrauch => .offen
  | .umwandlung => .offen

/-- Verwendung am 16. Juni 2026: die Aufzeichnung am 18. Juni ist rechtzeitig, am 19. Juni nicht. -/
theorem psm_aufzeichnung_frist :
    dauer .aufzeichnung = .tage 2 ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 18⟩ = ja ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 19⟩ = nein := by
  decide +kernel

/-- Gerät, geprüft am 30. Dezember 2023 (erste Prüfung nach dem Termin): am 30. Dezember 2026 in Ordnung, am 31. Dezember nicht;
    fällig am 30. April 2024 und am 30. Dezember 2023 geprüft: bis 30. April 2027. -/
theorem psm_geraet_frist :
    dauer .geraet = .jahre 3 ∧
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 30⟩, .erste⟩, .anderes, true⟩ : AustrianLawLean.StmkPSMG.Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = ja ∧
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 30⟩, .erste⟩, .anderes, true⟩ : AustrianLawLean.StmkPSMG.Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = nein ∧
    (⟨.inGebrauch2012, some ⟨⟨2023, 12, 30⟩, .faellig ⟨2024, 4, 30⟩⟩, .anderes, true⟩ : AustrianLawLean.StmkPSMG.Geraete.Geraet).ordnungsgemaess ⟨2027, 4, 30⟩ = ja := by
  decide +kernel

/-- Bescheinigung läuft am 15. Juni 2027 ab: Antrag am 16. Juni 2025 und 14. Juni 2027 im Fenster, am 14. Juni 2025 zu früh,
    am 16. Juni 2027 zu spät. -/
theorem psm_verlaengerung_frist :
    dauer .verlaengerung = .jahre 2 ∧
    ({ AustrianLawLean.StmkPSMG.Bescheinigung.musterVerlaengerung with antragstag := ⟨2025, 6, 16⟩ } :
      AustrianLawLean.StmkPSMG.Bescheinigung.Verlaengerung).fenster = ja ∧
    ({ AustrianLawLean.StmkPSMG.Bescheinigung.musterVerlaengerung with antragstag := ⟨2025, 6, 14⟩ } :
      AustrianLawLean.StmkPSMG.Bescheinigung.Verlaengerung).fenster = nein ∧
    ({ AustrianLawLean.StmkPSMG.Bescheinigung.musterVerlaengerung with antragstag := ⟨2027, 6, 14⟩ } :
      AustrianLawLean.StmkPSMG.Bescheinigung.Verlaengerung).fenster = ja ∧
    ({ AustrianLawLean.StmkPSMG.Bescheinigung.musterVerlaengerung with antragstag := ⟨2027, 6, 16⟩ } :
      AustrianLawLean.StmkPSMG.Bescheinigung.Verlaengerung).fenster = nein := by
  decide +kernel

/-- Abverkaufsfrist bis 31. Jänner 2026: verwendbar bis 31. Jänner 2027, am 2. Februar 2027 nicht mehr (auch nicht lagern). -/
theorem psm_aufbrauch_frist :
    dauer .aufbrauch = .jahre 1 ∧
    AustrianLawLean.StmkPSMG.Aufbrauchsfrist.innerhalb ⟨2026, 1, 31⟩ .keine ⟨2027, 1, 31⟩ = ja ∧
    AustrianLawLean.StmkPSMG.Aufbrauchsfrist.innerhalb ⟨2026, 1, 31⟩ .keine ⟨2027, 2, 2⟩ = nein := by
  decide +kernel

/-- Verwendung 2027: Umwandlung bis 30. Jänner 2028, das sind 30 Tage nach dem 31. Dezember 2027. -/
theorem psm_umwandlung_frist :
    dauer .umwandlung = .tage 30 ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.umwandlungsfrist ⟨2027, 5, 1⟩ = some ⟨2028, 1, 30⟩ ∧
    AustrianLawLean.Grundlagen.Datum.plusTage ⟨2027, 12, 31⟩ 30 = ⟨2028, 1, 30⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkPSMG
