import AustrianLawLean.StmkOBG.Bewilligung

/-!
# Steiermärkisches Ortsbildgesetz 1977: Welche Zuwiderhandlung ist strafbar (§ 18)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000161, abgerufen am 16. Dezember 2026; § 18 `LST40013485`.

**Geltungsbeginn:** wie `StmkOBG.Bewilligung.geltungsbeginn` (1. Jänner 2014); davor `none`.

Zitate:
* **§ 18 Abs 1:** „Zuwiderhandlungen gegen die in § 3 Abs. 1 und 2 und den §§ 5, 6, 7 und 8 Abs. 2 enthaltenen Bestimmungen
  sowie Zuwiderhandlungen gegen auf Grund dieses Gesetzes erlassene Verordnungen, Bescheide und Erkenntnisse und in Bescheiden
  und Erkenntnissen enthaltene Anordnungen und erteilte Auflagen stellen eine Verwaltungsübertretung dar und sind von der
  Bezirksverwaltungsbehörde mit Geldstrafen bis zu 7 267 Euro zu bestrafen.“
* **§ 18 Abs 2:** „Wer den in den § 4 Abs. 2, § 11 Abs. 5 und § 12 Abs. 4 aufgestellten Geboten zuwiderhandelt, begeht eine
  Verwaltungsübertretung und ist hierfür mit Geldstrafe bis zu 727 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Modell:** `hoechststrafe` gibt je Stelle die Obergrenze in Euro; `some none`: die Stelle ist in § 18 nicht aufgezählt, `none`:
Tat vor dem Geltungsbeginn. Nicht aufgezählt heißt
nicht „straflos“: Zuwiderhandlungen gegen Bescheide und Verordnungen fallen unter Abs 1 (`bescheidOderVerordnung`).

## Rechtsprechung

Abgefragt am 22. 12. 2026 (`OrtsbildG Stmk` bei `Vwgh`, 5 Treffer, keiner zu § 18).

## Befunde

* **§ 3 Abs 3 und § 8 Abs 1 sind in § 18 nicht genannt** (ausgewiesen, `abbruch_nicht_aufgezaehlt`). Wer ein geschütztes
  Gebäude abbricht, verstößt aber gegen die Erhaltungspflicht des § 3 Abs 1, die aufgezählt ist (`hoechststrafe .p3Abs1`).
* **Bis zu 7 267 oder 727 Euro** (ausgewiesen): Die Gebote der §§ 4, 11 und 12 sind mit 727 Euro bedroht.

## Nicht modelliert

* § 18 Abs 1 zweiter Satz (Bemessung nach Schwere und Beeinträchtigung), Abs 3 (Verwendung der Geldstrafen).
* Verjährung, Verschulden, Ersatzfreiheitsstrafe (VStG); § 18 sagt nichts darüber, wann das strafbare Verhalten endet.
* § 21 Abs 2 und 3: Die Beträge gelten seit 1. Jänner 2002 bzw. 2014; vor dem Geltungsbeginn antwortet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 Steiermärkisches Ortsbildgesetz 1977 | `StmkOBG.Strafen.hoechststrafe`

namespace AustrianLawLean.StmkOBG.Strafen

open AustrianLawLean.StmkOBG.Bewilligung
open AustrianLawLean.AVG.Fristen (Datum)

/-- Die Stelle, gegen die verstoßen wird. -/
inductive Stelle where
  | p3Abs1
  | p3Abs2
  | p3Abs3
  | p4Abs2
  | p5
  | p6
  | p7
  | p8Abs1
  | p8Abs2
  | p11Abs5
  | p12Abs4
  /-- Verordnungen, Bescheide, Erkenntnisse, Anordnungen und Auflagen auf Grund dieses Gesetzes. -/
  | bescheidOderVerordnung
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 2 ohne Zeitprüfung (Hilfsdefinition): Höchstgeldstrafe in Euro, `none`: nicht aufgezählt. -/
def hoechststrafeInhalt : Stelle → Option Nat
  | .p3Abs1 | .p3Abs2 | .p5 | .p6 | .p7 | .p8Abs2 | .bescheidOderVerordnung => some 7267
  | .p4Abs2 | .p11Abs5 | .p12Abs4 => some 727
  | .p3Abs3 | .p8Abs1 => none

/-- § 18: Höchstgeldstrafe am Tag `tatTag`. `none`: vor dem Geltungsbeginn; `some none`: nicht aufgezählt. -/
def hoechststrafe (tatTag : Datum) (s : Stelle) : Option (Option Nat) := geltend tatTag (hoechststrafeInhalt s)

/-- Ausgewiesen (entfaltet die Tabelle): § 3 Abs 3 und § 8 Abs 1 stehen nicht in der Aufzählung des § 18. -/
theorem abbruch_nicht_aufgezaehlt : hoechststrafeInhalt .p3Abs3 = none ∧ hoechststrafeInhalt .p8Abs1 = none := ⟨rfl, rfl⟩

/-- Ausgewiesen (Fallunterscheidung über die Tabelle): Jede aufgezählte Stelle ist mit 7 267 oder mit 727 Euro bedroht. -/
theorem hoechststrafe_zwei_stufen (s : Stelle) (n : Nat) (h : hoechststrafeInhalt s = some n) : n = 7267 ∨ n = 727 := by
  cases s <;> simp [hoechststrafeInhalt] at h <;> omega

/-- Beispiele. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    hoechststrafe t .p5 = some (some 7267) ∧ hoechststrafe t .p4Abs2 = some (some 727) ∧
    hoechststrafe t .p3Abs3 = some none := by decide +kernel

/-- Grenztage zum Geltungsbeginn. -/
example : hoechststrafe ⟨2013, 12, 31⟩ .p5 = none ∧ hoechststrafe ⟨2014, 1, 1⟩ .p5 = some (some 7267) := by
  decide +kernel

example (n : Nat) (h : hoechststrafeInhalt .p12Abs4 = some n) : n = 7267 ∨ n = 727 := hoechststrafe_zwei_stufen _ _ h

end AustrianLawLean.StmkOBG.Strafen
