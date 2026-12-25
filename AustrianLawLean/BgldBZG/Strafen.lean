import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Bienenzuchtgesetz (BgldBZG): Strafbestimmungen (§ 19)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 25. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`10000056`, LGBl.Nr. 14/1965). Dokumentnummer: § 19 `LBG40002032`.

Zitat (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 19 Abs 1:** „Wer den Bestimmungen des § 3 Abs. 1 und 4, der §§ 5, 6, 8 und 9 Abs. 1 und 2, des § 10 Abs. 1 und 2, des
  § 11 Abs. 1, der §§ 12, 13 Abs. 1 und 2, des § 14 Abs. 1 und 2, des § 17 Abs. 2, 3 und 4 zuwider handelt, ist von der
  Bezirksverwaltungsbehörde mit Geld bis zu 220 Euro im Falle der Uneinbringlichkeit mit Arrest bis zu zwei Wochen, zu
  bestrafen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchwort ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh): zu § 19 nichts gefunden.
Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: zum Burgenländischen
Bienenzuchtgesetz nichts gefunden.

**Annahmen (Lesarten):** (1) Die Liste des § 19 ist abschließend; eine Bestimmung außerhalb davon ist nach diesem Gesetz nicht
strafbar (andere Vorschriften bleiben außer Betracht). (2) ‚Arrest‘ ist die Ersatzstrafe bei Uneinbringlichkeit, keine
Primärstrafe.

## Geltungsbeginn

§ 19 (`LBG40002032`) gilt in Euro seit 1. Jänner 2002. Für Taten davor ist das Ergebnis `none`.

## Nicht modelliert

§ 19 Abs 2 (Schadenersatz im Straferkenntnis), Verjährung und Strafbemessung nach dem VStG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 19 Bgld. Bienenzuchtgesetz | `bgld_strafrahmen`

namespace AustrianLawLean.BgldBZG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2002, 1, 1⟩

/-- Die Bestimmung, der zuwidergehandelt wird (Paragraph und Absatz; `0` für „ohne Absatz“). -/
structure Bestimmung where
  paragraph : Nat
  absatz : Nat
  deriving DecidableEq, Repr

/-- Die in § 19 Abs 1 genannten Bestimmungen. -/
def katalog : List Bestimmung :=
  [⟨3, 1⟩, ⟨3, 4⟩, ⟨5, 0⟩, ⟨6, 0⟩, ⟨8, 0⟩, ⟨9, 1⟩, ⟨9, 2⟩, ⟨10, 1⟩, ⟨10, 2⟩, ⟨11, 1⟩, ⟨12, 0⟩, ⟨13, 1⟩, ⟨13, 2⟩,
   ⟨14, 1⟩, ⟨14, 2⟩, ⟨17, 2⟩, ⟨17, 3⟩, ⟨17, 4⟩]

/-- Der Strafrahmen: Geldstrafe in Euro und Ersatzarrest in Wochen. -/
structure Rahmen where
  hoechstEuro : Nat
  arrestWochen : Nat
  deriving DecidableEq, Repr

/-- § 19 Abs 1: `none`, wenn die Tat vor 2002 liegt oder die Bestimmung dort nicht genannt ist. -/
def strafrahmen (tattag : Datum) (b : Bestimmung) : Option Rahmen :=
  if le geltungsbeginn tattag && katalog.contains b then some ⟨220, 2⟩ else none

/-- § 19 Abs 1: Abstände, Anmeldung und Schutzgebiet sind erfasst, die Ermächtigungen des § 3 Abs 2 und 3 sowie § 9 Abs 3 und 4
sind es nicht; vor 2002 antwortet das Modell nicht. -/
theorem bgld_strafrahmen :
    strafrahmen ⟨2027, 1, 1⟩ ⟨3, 1⟩ = some ⟨220, 2⟩ ∧ strafrahmen ⟨2027, 1, 1⟩ ⟨11, 1⟩ = some ⟨220, 2⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ ⟨17, 3⟩ = some ⟨220, 2⟩ ∧ strafrahmen ⟨2027, 1, 1⟩ ⟨3, 2⟩ = none ∧
    strafrahmen ⟨2027, 1, 1⟩ ⟨9, 3⟩ = none ∧ strafrahmen ⟨2027, 1, 1⟩ ⟨15, 1⟩ = none ∧
    strafrahmen ⟨2002, 1, 1⟩ ⟨5, 0⟩ = some ⟨220, 2⟩ ∧ strafrahmen ⟨2001, 12, 31⟩ ⟨5, 0⟩ = none := by decide

end AustrianLawLean.BgldBZG.Strafen
