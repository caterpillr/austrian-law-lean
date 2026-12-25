import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Bienenwirtschaftsgesetz 2019: Strafbestimmungen (§ 12)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026, CC BY 4.0. Tiroler Bienenwirtschaftsgesetz 2019
(Gesetzesnummer `20000801`, LGBl. Nr. 1/2020, zuletzt geändert durch LGBl. Nr. 79/2025). Dokumentnummer: § 12 `LTI40053555`;
die Fassung bis 21. November 2025 ist `LTI40043526`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 12 Abs 1:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu
  2.000,- Euro zu bestrafen“
* **§ 12 Abs 2:** „mit einer Geldstrafe bis zu 500,- Euro zu bestrafen“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh): zum TBWG 2019
nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘.
Die LVwG-Suche findet LVwG Tirol 9. 12. 2019, 2019/41/2276-4; sie betrifft § 3 Abs 1 des Tiroler Bienenzuchtgesetzes 1980, also altes Recht.

**Annahmen (Lesarten):** Die Liste des § 12 ist abschließend; ein Versuch ist nicht genannt und darum nicht modelliert.

## Geltungsbeginn

Die geltende Fassung gilt seit 22. November 2025. Bis dahin (seit 1. Februar 2020) war derselbe Rahmen vorgesehen, aber ohne die
Verbote nach § 9a Abs 1 und ohne die Pflicht nach § 9a Abs 4; für diese zwei Fälle ergibt das Modell davor `none`. Vor dem 1.
Februar 2020 ist alles `none`.

## Nicht modelliert

Verjährung und Strafbemessung nach dem VStG, die Herstellung des gesetzmäßigen Zustandes (§ 11) außer als Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 12 Tir. Bienenwirtschaftsgesetz 2019 | `tirol_strafrahmen`

namespace AustrianLawLean.TirBWG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2020, 2, 1⟩

/-- Die Tatbestände des § 12. -/
inductive Tat where
  /-- Abs 1 lit. a: Stand entgegen §§ 3, 4 oder 8 Abs 3. -/
  | standEntgegenAbstand
  /-- Abs 1 lit. b, erster Fall: Verbot aufgrund einer Verordnung nach § 9 Abs 3. -/
  | verbotVerordnung9
  /-- Abs 1 lit. b, zweiter Fall (seit 22. November 2025): Verordnung nach § 9a Abs 1. -/
  | verbotErhaltungszucht
  /-- Abs 1 lit. c: Kontrolle behindert. -/
  | kontrolleBehindert
  /-- Abs 1 lit. d: Auftrag nach § 11 nicht befolgt. -/
  | auftragNichtBefolgt
  /-- Abs 2 lit. a: Pflicht nach § 6. -/
  | pflicht6
  /-- Abs 2 lit. b: Pflicht nach § 7 oder Raubbienen getötet. -/
  | pflicht7
  /-- Abs 2 lit. c: Pflicht nach § 9 Abs 1 oder 2. -/
  | pflicht9
  /-- Abs 2 lit. d (seit 22. November 2025): Pflicht nach § 9a Abs 4. -/
  | pflicht9a
  deriving DecidableEq, Repr

/-- Gibt es den Tatbestand erst seit der Fassung LGBl. Nr. 79/2025? -/
def neu : Tat → Bool
  | .verbotErhaltungszucht | .pflicht9a => true
  | _ => false

/-- § 12: Höchststrafe in Euro, `none`, wenn der Tatbestand am Tag der Tat noch nicht bestand. -/
def hoechststrafe (tattag : Datum) (t : Tat) : Option Nat :=
  if le geltungsbeginn tattag && (!neu t || le ⟨2025, 11, 22⟩ tattag) then
    some (match t with
      | .standEntgegenAbstand | .verbotVerordnung9 | .verbotErhaltungszucht | .kontrolleBehindert | .auftragNichtBefolgt => 2000
      | .pflicht6 | .pflicht7 | .pflicht9 | .pflicht9a => 500)
  else none

/-- § 12: 2 000 Euro für Abstände, Verbote, Kontrolle und Auftrag, 500 Euro für die Pflichten; die neuen Tatbestände erst seit
22. November 2025. -/
theorem tirol_strafrahmen :
    hoechststrafe ⟨2027, 1, 1⟩ .standEntgegenAbstand = some 2000 ∧ hoechststrafe ⟨2027, 1, 1⟩ .auftragNichtBefolgt = some 2000 ∧
    hoechststrafe ⟨2027, 1, 1⟩ .pflicht6 = some 500 ∧ hoechststrafe ⟨2027, 1, 1⟩ .pflicht9a = some 500 ∧
    hoechststrafe ⟨2025, 11, 22⟩ .verbotErhaltungszucht = some 2000 ∧
    hoechststrafe ⟨2025, 11, 21⟩ .verbotErhaltungszucht = none ∧ hoechststrafe ⟨2025, 11, 21⟩ .standEntgegenAbstand = some 2000 ∧
    hoechststrafe ⟨2020, 1, 31⟩ .pflicht7 = none := by decide

end AustrianLawLean.TirBWG.Strafen
