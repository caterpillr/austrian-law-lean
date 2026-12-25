import AustrianLawLean.BgldLBG.Strafen

/-!
# NÖ Bestattungsgesetz 2007: Strafbestimmungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 25. Dezember 2026, CC BY 4.0.
**§ 40** (`LNO40046263`, in Kraft seit 11. Februar 2020).

**§ 40 Abs 2:** „Verwaltungsübertretungen 1. nach Abs. 1 Z 1 bis 11 und Z 13 bis 15 sind mit einer Geldstrafe bis zu
1000 Euro, 2. nach Abs. 1 Z 12 sind mit einer Geldstrafe bis zu 5000 Euro zu bestrafen.“ Abs 1: „sofern die Tat nicht den
Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“.

§ 8 Abs 1 VStG (`NOR12063090`): „Sofern eine Verwaltungsvorschrift den Versuch einer Verwaltungsübertretung ausdrücklich für
strafbar erklärt, unterliegt der Strafe, wer vorsätzlich eine zur wirklichen Ausübung führende Handlung unternimmt.“ § 40
erklärt den Versuch nicht für strafbar.

## Geltungsbeginn

Diese Fassung gilt seit 11. Februar 2020. Die Fassung davor (`LNO40014753`) kannte Z 4a (Bestattungspflicht) nicht und sah
für die übrigen Übertretungen höchstens 500 Euro vor. `strafbarkeit` sagt für frühere Taten nichts (`none`).

## Lesarten

* Welche Ziffer eine Tat erfüllt, ist Eingabe (`Uebertretung`); die Ziffern zählt das Modell wie das Gesetz (Z 4a eigens).
* Höchstbetrag ist der Strafrahmen; Strafbemessung und Verjährung sind nicht modelliert.

## Rechtsprechung

* LVwG Niederösterreich, 5. 9. 2023, LVwG-S-1482/001-2023 (ECLI:AT:LVWGNI:2023:LVwG.S.1482.001.2023): Verfahren zu § 40 Abs 1
  Z 12 (Bestattungsanlage ohne Bewilligung), eingestellt; die Einzelfallbeurteilung ist nicht modelliert.

## Nicht modelliert

* Verschulden und Zurechnungsfähigkeit (§§ 3 bis 6 VStG): `uebertretung` setzt voraus, dass beides vorliegt und kein
  Rechtfertigungsgrund greift.
* Die Tatbestandsmerkmale der einzelnen Ziffern, § 40 in früheren Fassungen, VStG im Übrigen.
-/

-- Modultabelle: § 40 NÖ Bestattungsgesetz 2007, Strafrahmen | `anlage_fuenffach`, `versuch_nicht_strafbar`

namespace AustrianLawLean.NOeBestG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BgldLBG.Strafen (Strafbarkeit)

/-- Inkrafttreten der Fassung des § 40. -/
def inKraft : Datum := ⟨2020, 2, 11⟩

/-- Die Ziffern des § 40 Abs 1. -/
inductive Uebertretung where
  | todesfallanzeige
  | veraenderungsverbot
  | auskunftspflicht
  | obduktion
  | bestattungspflicht
  | aufbahrung
  | einsargung
  | erdbestattungAussen
  | feuerbestattung
  | urneOhneBewilligung
  | ueberfuehrung
  | enterdigung
  | anlageOhneBewilligung
  | anzeigepflichtAnlage
  | anzeigeBestattung
  | anzeigeGrabdenkmal
  deriving DecidableEq, Repr

/-- § 40 Abs 2: Höchstbetrag in Cent. -/
def hoechstCent : Uebertretung → Nat
  | .anlageOhneBewilligung => 500000
  | _ => 100000

/-- Die Tat. -/
structure Tat where
  ziffer : Uebertretung
  versuch : Bool
  gerichtlich : Bool

/-- § 40 Abs 1 und 2 NÖ BestattungsG, § 8 Abs 1 VStG. -/
def strafbarkeit (tattag : Datum) (t : Tat) : Option Strafbarkeit :=
  if !Datum.le inKraft tattag then none else
  some <|
    if t.versuch then .nichtErfasst
    else if t.gerichtlich then .verdraengt
    else .uebertretung (hoechstCent t.ziffer)

/-- Nur der Betrieb ohne Bewilligung hat den fünffachen Rahmen. -/
theorem anlage_fuenffach (z : Uebertretung) :
    hoechstCent z = 500000 ↔ z = .anlageOhneBewilligung := by
  cases z <;> decide

/-- Anwendung: die Enterdigung ohne Bewilligung bleibt bei 1 000 Euro. -/
example : hoechstCent .enterdigung ≠ 500000 := fun h => by
  simpa using (anlage_fuenffach .enterdigung).mp h

/-- Der Versuch ist nie strafbar. -/
theorem versuch_nicht_strafbar (d : Datum) (t : Tat) (h : t.versuch = true) (n : Nat) :
    strafbarkeit d t ≠ some (.uebertretung n) := by
  unfold strafbarkeit
  simp [h]

/-- Anwendung: versuchte Enterdigung. -/
example : strafbarkeit ⟨2026, 1, 1⟩ ⟨.enterdigung, true, false⟩ ≠ some (.uebertretung 100000) :=
  versuch_nicht_strafbar _ _ rfl _

/-- Fälle: die Grenze des Inkrafttretens, Gericht und die beiden Rahmen. -/
theorem straf_faelle :
    strafbarkeit ⟨2020, 2, 11⟩ ⟨.bestattungspflicht, false, false⟩ = some (.uebertretung 100000) ∧
    strafbarkeit ⟨2020, 2, 10⟩ ⟨.bestattungspflicht, false, false⟩ = none ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨.anlageOhneBewilligung, false, false⟩ = some (.uebertretung 500000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨.anzeigeGrabdenkmal, false, false⟩ = some (.uebertretung 100000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨.enterdigung, false, true⟩ = some .verdraengt := by decide

end AustrianLawLean.NOeBestG.Strafen
