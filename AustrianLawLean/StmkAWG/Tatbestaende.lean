import AustrianLawLean.StmkAWG.Strafen

/-!
# Steiermärkisches Abfallwirtschaftsgesetz 2004: Die Tatbestände des § 18 Abs 1 und das Eigentum am Abfall (§§ 12, 18)

Fassung: RIS, Landesrecht Steiermark, abgefragt am 25. Dezember 2026, CC BY 4.0. § 12: `LST40014022`, § 18: `LST40014028`, je ab 1. November 2004
(Gesetzesnummer `20000937`).

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 18 Abs 1 Z 7 Steiermärkisches AWG 2004:** „Bescheide auf Grund dieses Gesetzes nicht erfüllt, mit Ausnahme von Gebührenbescheiden“
* **§ 12 Abs 1 bis 3 Steiermärkisches AWG 2004:** „Mit dem Verladen auf ein Fahrzeug der öffentlichen Abfuhr geht das Eigentum am Abfall auf den jeweiligen Abfallwirtschaftsverband über.“ „Abfall, der der genehmigten Behandlungsanlage zugeführt wird, geht mit der Übergabe an diese in das Eigentum des Betreibers/der Betreiberin über.“ „Der Eigentumsübergang nach den Abs. 1 und 2 erstreckt sich nicht auf Wertgegenstände.“
* **§ 12 Abs 4 Steiermärkisches AWG 2004:** „Bei Eigentumsübergang nach Abs. 1 und 2 haftet der/die bisherige Eigentümer/in bei Vorsatz und grober Fahrlässigkeit für Schäden, die dessen/deren eingebrachter Abfall verursacht.“

## Rechtsprechung

Am 25. Dezember 2026 nicht gesondert gesucht; die Suche zu § 18 vom 24. Dezember 2026 steht im Kopf von `StmkAWG.Strafen`.

## Geltungsbeginn

§§ 12 und 18 gelten seit dem 1. November 2004; davor geben die Funktionen `none` bzw. `vorFassung`.

## Befunde

* **Ein nicht bezahlter Gebührenbescheid ist kein Delikt nach Z 7 (`gebuehrenbescheid_nicht_strafbar`).**
* **Wertgegenstände im Abfall wechseln den Eigentümer nicht (`wertsache_bleibt`).**
* **Haftung des Vorbesitzers bei Vorsatz und grober Fahrlässigkeit (`haftung_grob`):** § 12 Abs 4 nennt nur diese beiden Verschuldensformen und setzt einen Eigentumsübergang und einen Schaden durch den eingebrachten Abfall voraus.

## Nicht modelliert

Die Untersagung nach § 17, die Duldungsverpflichtungen nach § 16 und die Verwendung der Strafgelder (§ 18 Abs 2); Haftung nach anderen Vorschriften (ABGB) bleibt unberührt und ist nicht gerechnet.
-/

-- Modultabelle: §§ 12 Abs 1 bis 4, 18 Abs 1 Steiermärkisches AWG 2004 | `strafbar`, `eigentumsUebergang`, `vorbesitzerHaftet`

namespace AustrianLawLean.StmkAWG.Tatbestaende

open AustrianLawLean.Grundlagen (Datum)

/-- § 18 Abs 1 Z 1 bis 8. -/
inductive Tat where
  | nichtAngedient | konzeptNichtUebermittelt | missstandsverordnungVerletzt | anschlussVerletzt
  /-- Z 5: Aufstellung nicht ermöglicht, Abholung behindert, falsche Fraktion. -/
  | behaelterAufstellungVerletzt
  | befuellvorgabenVerletzt
  /-- Z 7: Bescheid auf Grund dieses Gesetzes nicht erfüllt; `gebuehrenbescheid`: war es ein Gebührenbescheid? -/
  | bescheidNichtErfuellt (gebuehrenbescheid : Bool)
  | duldungVerletzt
  deriving DecidableEq, Repr

/-- Fällt die Tat unter Z 1 bis 8? Ein nicht erfüllter Gebührenbescheid ist ausgenommen. -/
def erfasst : Tat → Bool
  | .bescheidNichtErfuellt g => !g
  | _ => true

/-- § 18 Abs 1: Das Ergebnis für eine Tat am `stichtag` (Strafrahmen, Subsidiarität). -/
def strafbar (stichtag : Datum) (t : Tat) (strengerAnders : Bool) : Strafen.Ergebnis :=
  Strafen.ergebnisAm stichtag (erfasst t) strengerAnders

/-- Wer nach § 12 Abs 1 und 2 Eigentum erwirbt. -/
inductive Erwerber where
  | verband
  | anlagenbetreiber
  /-- Kein Übergang (Wertgegenstand oder noch nicht verladen bzw. übergeben). -/
  | keiner
  deriving DecidableEq, Repr

/-- Wo der Abfall gerade ist. -/
inductive Stand where
  | noch
  | verladen
  /-- an eine genehmigte Anlage übergeben. -/
  | anAnlageUebergeben
  deriving DecidableEq, Repr

/-- § 12 Abs 1 bis 3: Eigentumsübergang. -/
def eigentumsUebergang (tag : Datum) (s : Stand) (wertgegenstand : Bool) : Option Erwerber :=
  if !Datum.le ⟨2004, 11, 1⟩ tag then none
  else if wertgegenstand then some .keiner
  else some (match s with
    | .noch => .keiner
    | .verladen => .verband
    | .anAnlageUebergeben => .anlagenbetreiber)

/-- § 12 Abs 4: Haftet der bisherige Eigentümer nach dem Übergang für Schäden aus dem eingebrachten Abfall? Voraussetzungen: ein
    Eigentumsübergang nach Abs 1 oder 2 (nicht bei Wertgegenständen), ein Schaden, den der eingebrachte Abfall verursacht hat, und
    Vorsatz oder grobe Fahrlässigkeit. `some false` heißt nur: keine Haftung nach § 12 Abs 4; andere Anspruchsgrundlagen sind nicht
    gerechnet. `none` vor dem 1. November 2004. -/
def vorbesitzerHaftet (tag : Datum) (s : Stand) (wertgegenstand schadenDurchAbfall vorsatz grobeFahrlaessigkeit : Bool) :
    Option Bool :=
  (eigentumsUebergang tag s wertgegenstand).map fun e =>
    decide (e ≠ .keiner) && schadenDurchAbfall && (vorsatz || grobeFahrlaessigkeit)

/-! ## Sätze -/

theorem gebuehrenbescheid_nicht_strafbar (d : Datum) (s : Bool) (h : Strafen.fassungGilt d = true) :
    strafbar d (.bescheidNichtErfuellt true) s = .nichtErfasst := by
  simp [strafbar, erfasst, Strafen.ergebnisAm, h]

example : strafbar ⟨2026, 1, 1⟩ (.bescheidNichtErfuellt true) false = .nichtErfasst :=
  gebuehrenbescheid_nicht_strafbar _ _ (by decide)

theorem bescheid_beispiele :
    strafbar ⟨2026, 1, 1⟩ (.bescheidNichtErfuellt false) false = .hoechstens 30000 6 ∧
      strafbar ⟨2026, 1, 1⟩ .duldungVerletzt false = .hoechstens 30000 6 ∧
      strafbar ⟨2026, 1, 1⟩ .nichtAngedient true = .verdraengt ∧
      strafbar ⟨2004, 10, 31⟩ .nichtAngedient false = .vorFassung := by
  decide

theorem wertsache_bleibt (d : Datum) (s : Stand) (h : Datum.le ⟨2004, 11, 1⟩ d = true) : eigentumsUebergang d s true = some .keiner := by
  simp [eigentumsUebergang, h]

example : eigentumsUebergang ⟨2026, 1, 1⟩ .verladen true = some .keiner := wertsache_bleibt _ _ (by decide)

theorem stmk_uebergang_beispiele :
    eigentumsUebergang ⟨2026, 1, 1⟩ .noch false = some .keiner ∧ eigentumsUebergang ⟨2026, 1, 1⟩ .verladen false = some .verband ∧
      eigentumsUebergang ⟨2026, 1, 1⟩ .anAnlageUebergeben false = some .anlagenbetreiber ∧
      eigentumsUebergang ⟨2004, 10, 31⟩ .verladen false = none := by
  decide

theorem haftung_grob :
    vorbesitzerHaftet ⟨2026, 1, 1⟩ .verladen false true false false = some false ∧
      vorbesitzerHaftet ⟨2026, 1, 1⟩ .verladen false true true false = some true ∧
      vorbesitzerHaftet ⟨2026, 1, 1⟩ .anAnlageUebergeben false true false true = some true ∧
      vorbesitzerHaftet ⟨2026, 1, 1⟩ .noch false true true true = some false ∧
      vorbesitzerHaftet ⟨2026, 1, 1⟩ .verladen true true true true = some false ∧
      vorbesitzerHaftet ⟨2026, 1, 1⟩ .verladen false false true true = some false ∧
      vorbesitzerHaftet ⟨2004, 10, 31⟩ .verladen false true true true = none := by
  decide

end AustrianLawLean.StmkAWG.Tatbestaende
