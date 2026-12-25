import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Bienenzuchtgesetz (VbgBZG): Strafbestimmungen und Herstellung (§ 8, § 9)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 25. Dezember 2026, CC BY 4.0. Gesetz über das Halten und die Zucht von Bienen
(Gesetzesnummer `20000562`, LGBl.Nr. 20/1990). Dokumentnummern: § 8 `LVB40035287`, § 9 `LVB40035288`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 8 Abs 1:** „Mit einer Geldstrafe bis zu 2.000 Euro ist von der Bezirkshauptmannschaft zu bestrafen, wer a) einen
  Bienenstand entgegen den Bestimmungen der §§ 2, 3 oder 6 aufstellt, b) einen Bienenstand nicht gemäß § 2 Abs. 6 bezeichnet,
  c) einen Bienenstand nicht gemäß § 2 Abs. 7 regelmäßig beaufsichtigt oder beaufsichtigen lässt, d) die Bienen nicht gemäß § 4
  befördert, e) die im § 5 vorgesehenen Maßnahmen gegen Raubbienen nicht ergreift, f) den aufgrund dieses Gesetzes in
  Verordnungen und Entscheidungen erlassenen Verboten und Geboten zuwiderhandelt.“
* **§ 8 Abs 2:** „Der Versuch ist strafbar.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchwort ‚Bienenzucht‘; Vwgh, Lvwg, Justiz, Vfgh): zu § 8 in der geltenden Fassung
nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: eine Entscheidung zu § 6 (siehe
`VbgBZG/Zucht.lean`), keine zu § 8.

**Annahmen (Lesarten):** Die Liste des § 8 Abs 1 ist abschließend.

## Geltungsbeginn

§§ 8 und 9 in der geltenden Fassung seit 15. Juni 2018. Für Taten davor ist das Ergebnis `none` (die Strafbestimmungen hatten eine
andere Gliederung und sind nicht modelliert). `herstellungsauftrag` hat keinen Tag als Eingabe und beschreibt die Fassung vom
25. Dezember 2026.

## Nicht modelliert

Verjährung und Strafbemessung nach dem VStG; die Frist im Herstellungsauftrag (§ 9, ‚angemessen‘).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8, 9 Vbg. Bienenzuchtgesetz | `vbg_strafrahmen`

namespace AustrianLawLean.VbgBZG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2018, 6, 15⟩

/-- Die Tatbestände des § 8 Abs 1 lit. a bis f. -/
inductive Tat where
  | aufstellung
  | kennzeichnung
  | aufsicht
  | befoerderung
  | raubbienen
  | verordnungOderEntscheidung
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2: Höchststrafe in Euro; Versuch wie die vollendete Tat. `none` vor dem 15. Juni 2018. -/
def hoechststrafe (tattag : Datum) (_t : Tat) (_versuch : Bool) : Option Nat :=
  if le geltungsbeginn tattag then some 2000 else none

/-- § 9: Die Bezirkshauptmannschaft hat die Herstellung aufzutragen, wenn die Aufstellung die Abstände der §§ 2 und 3 verletzt
oder ein Stand entgegen § 6 im Schutzgebiet steht. -/
def herstellungsauftrag (abstandVerletzt imSchutzgebietEntgegen : Bool) : Bool := abstandVerletzt || imSchutzgebietEntgegen

/-- § 8: 2 000 Euro für jeden Tatbestand, auch im Versuch; § 9: jeder der beiden Verstöße löst den Auftrag aus. -/
theorem vbg_strafrahmen :
    hoechststrafe ⟨2027, 1, 1⟩ .aufstellung false = some 2000 ∧ hoechststrafe ⟨2027, 1, 1⟩ .befoerderung true = some 2000 ∧
    hoechststrafe ⟨2018, 6, 14⟩ .aufstellung false = none ∧ herstellungsauftrag true false = true ∧
    herstellungsauftrag false true = true ∧ herstellungsauftrag false false = false := by decide

/-- § 8 Abs 2: Für jeden Tag und Tatbestand hat der Versuch denselben Rahmen (ausgewiesen: folgt aus der Definition). -/
theorem vbg_versuch_gleich (d : Datum) (t : Tat) : hoechststrafe d t true = hoechststrafe d t false := rfl

example : hoechststrafe ⟨2027, 1, 1⟩ .raubbienen true = hoechststrafe ⟨2027, 1, 1⟩ .raubbienen false := vbg_versuch_gleich _ _

end AustrianLawLean.VbgBZG.Strafen
