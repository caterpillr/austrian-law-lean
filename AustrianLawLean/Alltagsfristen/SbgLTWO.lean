import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgLTWO.Stimmzettel

/-!
# Fristen aus der Salzburger Landtagswahlordnung 1998 für die Übersicht (§§ 22a, 28, 31, 35, 38, 96)

Die Zeilen der Fristen-Seite; Dauer und Grenzfälle kommen aus den Fachmodulen. Nach § 110 Abs 1 behindern Sonntage und
öffentliche Ruhetage den Lauf der Fristen nicht.

## Geltungsbeginn

Die Zeilen beschreiben die ab 1. Dezember 2022 geltende Fassung und die ab 1. Jänner 2027 (`abGeltungsbeginn`); für frühere
Wahlen antworten die Fachfunktionen nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburger Landtagswahl (Wahlkarte, Wahlvorschlag, Berichtigungsantrag, Beschwerde, Einspruch) | `sbg_ltwo_fristen`

namespace AustrianLawLean.Alltagsfristen.SbgLTWO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf eine Wahlkarte (§ 35 Abs 1). -/
  | wahlkarte
  /-- Einbringung eines Wahlvorschlags (§ 38 Abs 1). -/
  | wahlvorschlag
  /-- Berichtigungsantrag zum Wählerverzeichnis (§ 28 Abs 1). -/
  | berichtigung
  /-- Einspruch gegen die zahlenmäßige Ermittlung (§ 96 Abs 1). -/
  | einspruch
  /-- Beschwerde gegen die Entscheidung über einen Berichtigungsantrag (§ 31 Abs 1). -/
  | beschwerde
  /-- Berichtigungsantrag nach Streichung oder Nichteintragung in die Auslandsevidenz (§ 22a Abs 6). -/
  | auslandBerichtigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .wahlkarte => .tage 3
  | .wahlvorschlag => .tage 53
  | .berichtigung => .tage 36
  | .einspruch => .wochen 1
  | .beschwerde => .tage 2
  | .auslandBerichtigung => .wochen 2

def beginn : Zeile → Beginn
  | .wahlkarte => .rueckwaertsWahltag
  | .wahlvorschlag => .rueckwaertsWahltag
  | .berichtigung => .stichtag
  | .einspruch => .eintrittEreignis
  | .beschwerde => .zustellung
  | .auslandBerichtigung => .bekanntgabe

def frei : Zeile → Frei
  | .wahlkarte => .keine
  | .wahlvorschlag => .keine
  | .berichtigung => .keine
  | .einspruch => .keine
  | .beschwerde => .keine
  | .auslandBerichtigung => .keine

/-- Wahltag Sonntag, 11. April 2027; Stichtag 1. März 2027; Verlautbarung 12. April 2027. -/
theorem sbg_ltwo_fristen :
    dauer .wahlkarte = .tage 3 ∧ dauer .wahlvorschlag = .tage 53 ∧ dauer .berichtigung = .tage 36 ∧ dauer .einspruch = .wochen 1 ∧
    dauer .beschwerde = .tage 2 ∧ dauer .auslandBerichtigung = .wochen 2 ∧
    AustrianLawLean.SbgLTWO.Verzeichnis.beschwerdeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 4, 11⟩ = some true ∧
    AustrianLawLean.SbgLTWO.Verzeichnis.beschwerdeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 4, 12⟩ = some false ∧
    AustrianLawLean.SbgLTWO.Verzeichnis.berichtigungAuslandBis ⟨2027, 1, 25⟩ = ⟨2027, 2, 8⟩ ∧
    AustrianLawLean.SbgLTWO.Wahlkarte.antragZulaessig ⟨2027, 4, 11⟩ AustrianLawLean.SbgLTWO.Wahlkarte.musterKartenantrag = .ja ∧
    AustrianLawLean.SbgLTWO.Wahlkarte.antragZulaessig ⟨2027, 4, 11⟩
      { AustrianLawLean.SbgLTWO.Wahlkarte.musterKartenantrag with eingelangt := ⟨2027, 4, 9⟩ } = .nein ∧
    AustrianLawLean.SbgLTWO.Vorschlag.rechtzeitig ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 780 = some true ∧
    AustrianLawLean.SbgLTWO.Vorschlag.rechtzeitig ⟨2027, 4, 11⟩ ⟨2027, 2, 17⟩ 781 = some false ∧
    AustrianLawLean.SbgLTWO.Verzeichnis.antragsfolge ⟨2027, 3, 1⟩ AustrianLawLean.SbgLTWO.Verzeichnis.musterBerichtigung = .zuEntscheiden ∧
    AustrianLawLean.SbgLTWO.Verzeichnis.antragsfolge ⟨2027, 3, 1⟩
      { AustrianLawLean.SbgLTWO.Verzeichnis.musterBerichtigung with eingelangt := ⟨2027, 4, 7⟩ } = .unzulaessig ∧
    AustrianLawLean.SbgLTWO.Stimmzettel.einspruch AustrianLawLean.SbgLTWO.Stimmzettel.musterEinspruch = .richtigstellen ∧
    AustrianLawLean.SbgLTWO.Stimmzettel.einspruch
      { AustrianLawLean.SbgLTWO.Stimmzettel.musterEinspruch with eingelangt := ⟨2027, 4, 20⟩ } = .unzulaessig := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SbgLTWO
