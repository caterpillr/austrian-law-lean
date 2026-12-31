import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeLWO.Waehlerverzeichnis
import AustrianLawLean.NOeLWO.Stimmabgabe

/-!
# Fristen der NÖ Landwirtschaftskammer-Wahlordnung für die Übersicht (§§ 20, 24, 44 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Landwirtschaftskammerwahl in Niederösterreich (§§ 20, 24, 44 NÖ LWO 2018) | `nlwo_fristen_berichtigung`, `nlwo_fristen_wahlkarte`

namespace AustrianLawLean.Alltagsfristen.NOeLWO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Berichtigungsantrag gegen das Wählerverzeichnis. -/
  | berichtigung
  /-- Beschwerde gegen die Entscheidung über den Antrag. -/
  | beschwerde
  /-- Schriftlicher Antrag auf eine Wahlkarte. -/
  | wahlkarte
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .berichtigung => .tage 10
  | .beschwerde => .tage 3
  | .wahlkarte => .tage 4

def beginn : Zeile → Beginn
  | .berichtigung => .eintrittEreignis
  | .beschwerde => .zustellung
  | .wahlkarte => .rueckwaertsWahltag

def frei : Zeile → Frei
  | .berichtigung => .keine
  | .beschwerde => .keine
  | .wahlkarte => .keine

/-- Einsichtsbeginn 27. Dezember 2029: der 5. Jänner reicht, der 6. (zehnter Tag) ist offen, der 7. ist zu spät. -/
theorem nlwo_fristen_berichtigung :
    dauer .berichtigung = .tage 10 ∧
    AustrianLawLean.NOeLWO.Verzeichnis.berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2030, 1, 5⟩ = .ja ∧
    AustrianLawLean.NOeLWO.Verzeichnis.berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2030, 1, 6⟩ = .offen ∧
    AustrianLawLean.NOeLWO.Verzeichnis.berichtigungRechtzeitig ⟨2029, 12, 27⟩ ⟨2030, 1, 7⟩ = .nein := by
  decide +kernel

/-- Zustellung am 3. Jänner 2030: am 6. rechtzeitig, am 7. nicht mehr. -/
theorem nlwo_fristen_beschwerde :
    dauer .beschwerde = .tage 3 ∧
    AustrianLawLean.NOeLWO.Verzeichnis.beschwerdeRechtzeitig true true ⟨2030, 1, 3⟩ ⟨2030, 1, 6⟩ = some true ∧
    AustrianLawLean.NOeLWO.Verzeichnis.beschwerdeRechtzeitig true true ⟨2030, 1, 3⟩ ⟨2030, 1, 7⟩ = some false := by
  decide +kernel

/-- Wahltag 3. März 2030: schriftlich bis 27. Februar, am 28. nur mit persönlicher Übergabe. -/
theorem nlwo_fristen_wahlkarte :
    dauer .wahlkarte = .tage 4 ∧
    AustrianLawLean.NOeLWO.Stimmabgabe.antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 27⟩ 1439 .schriftlich true false = some true ∧
    AustrianLawLean.NOeLWO.Stimmabgabe.antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 28⟩ 0 .schriftlich true false = some false ∧
    AustrianLawLean.NOeLWO.Stimmabgabe.antragZulaessig ⟨2030, 3, 3⟩ ⟨2030, 2, 28⟩ 0 .schriftlich true true = some true := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOeLWO
