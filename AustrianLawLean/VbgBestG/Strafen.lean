import AustrianLawLean.BgldLBG.Strafen

/-!
# Vorarlberger Bestattungsgesetz: Verwaltungsstrafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Leichen- und Bestattungswesen (Bestattungsgesetz), Vorarlberg, Gesetzesnummer 20000387, Fassung
vom 25. Dezember 2026, CC BY 4.0. **§ 65** (`LVB40033029`, in Kraft seit 1. Jänner 2018).

**§ 65 Abs 1:** „Mit einer Geldstrafe bis zu 2.000 Euro ist von der Bezirksverwaltungsbehörde zu bestrafen, wer a) den
Bestimmungen der §§ 2, 3 Abs. 1 und 3, 5 Abs. 1 bis 4, 6 Abs. 3 und 5 bis 7, 8, 12 Abs. 2, 13, 14, 16 Abs. 1 bis 3, 18 Abs. 1, 3
und 4, 19, 20 Abs. 2, 3 und 4, 22, 23 Abs. 1, 24, 25, 26 Abs. 1, 3 und 4, 37a Abs. 3, 5 und 6 (in Verbindung mit 56 Abs. 1), 53,
54, 55, 56 Abs. 1, 58, 59, 60, 61 und 62 (in Verbindung mit 56 Abs. 1)“ oder den Verordnungen nach §§ 15, 21 und 27
zuwiderhandelt; lit c: „gegen die von der Gemeindevertretung beschlossene Friedhofsordnung bzw. Krematoriumsordnung (§ 31)
gröblich verstößt“.

§ 8 Abs 1 VStG (`NOR12063090`): Der Versuch ist nur strafbar, wenn eine Verwaltungsvorschrift ihn ausdrücklich für strafbar
erklärt; § 65 tut das nicht.

§ 22 Abs 1 VStG (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als
Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
strafbaren Handlung bildet.“ § 65 bestimmt nichts anderes.

## Geltungsbeginn

Diese Fassung gilt seit 1. Jänner 2018. `strafbarkeit` sagt für frühere Taten nichts (`none`); die Fassung davor
(`LVB40005489`) hatte denselben Höchstbetrag und eine etwas andere Aufzählung.

## Lesarten

* Die Tatvarianten der lit b, d und e (Entscheidungen, Auflagen, Verfügungen gegen private Betreiber) sind als eine Eingabe
  `entscheidungOderAuflage` zusammengefasst.
* Höchstbetrag ist der Strafrahmen; Strafbemessung und Verjährung sind nicht modelliert.

## Nicht modelliert

* Verschulden und Zurechnungsfähigkeit (§§ 3 bis 6 VStG): `uebertretung` setzt voraus, dass beides vorliegt und kein
  Rechtfertigungsgrund greift.
* Die Aufzählung der Paragraphen in lit a wird nicht geprüft: ob eine Bestimmung darunter fällt, ist Eingabe (`verstossLitA`).
* § 65 Abs 2, § 22 Abs 2 VStG, Strafbemessung, Verjährung.
-/

-- Modultabelle: § 65 Vorarlberger Bestattungsgesetz, Verwaltungsstrafen | `ordnung_nur_groeblich`

namespace AustrianLawLean.VbgBestG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BgldLBG.Strafen (Strafbarkeit)

/-- Inkrafttreten der modellierten Fassung. -/
def inKraft : Datum := ⟨2018, 1, 1⟩

/-- Die Tat. -/
structure Tat where
  /-- Verstoß gegen eine in lit a genannte Bestimmung oder eine dort genannte Verordnung. -/
  verstossLitA : Bool
  /-- lit b, d oder e. -/
  entscheidungOderAuflage : Bool
  /-- Verstoß gegen die Friedhofs- oder Krematoriumsordnung. -/
  ordnungsverstoss : Bool
  groeblich : Bool
  versuch : Bool
  gerichtlich : Bool

/-- § 65 Abs 1: Höchststrafe 2 000 Euro. Eine gerichtlich strafbare Tat ist nach § 22 Abs 1 VStG keine Verwaltungsübertretung. -/
def strafbarkeit (tattag : Datum) (t : Tat) : Option Strafbarkeit :=
  if !Datum.le inKraft tattag then none else
  some <|
    if !((t.verstossLitA || t.entscheidungOderAuflage || (t.ordnungsverstoss && t.groeblich)) && !t.versuch) then .nichtErfasst
    else if t.gerichtlich then .verdraengt
    else .uebertretung 200000

/-- Ein nicht gröblicher Verstoß gegen die Friedhofsordnung ist nicht strafbar. -/
theorem ordnung_nur_groeblich (d : Datum) (h : Datum.le inKraft d = true) :
    strafbarkeit d ⟨false, false, true, false, false, false⟩ = some .nichtErfasst := by
  simp [strafbarkeit, h]

/-- Anwendung: 2026. -/
example : strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, true, false, false, false⟩ = some .nichtErfasst :=
  ordnung_nur_groeblich _ (by decide)

/-- Fälle: Grenze des Inkrafttretens, jede Variante, Versuch. -/
theorem straf_faelle_vbg :
    strafbarkeit ⟨2018, 1, 1⟩ ⟨true, false, false, false, false, false⟩ = some (.uebertretung 200000) ∧
    strafbarkeit ⟨2017, 12, 31⟩ ⟨true, false, false, false, false, false⟩ = none ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, true, false, false, false, false⟩ = some (.uebertretung 200000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, true, true, false, false⟩ = some (.uebertretung 200000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, true, false⟩ = some .nichtErfasst ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, false, false, false, false⟩ = some .nichtErfasst ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, true⟩ = some .verdraengt := by decide

end AustrianLawLean.VbgBestG.Strafen
