import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Bienenzuchtgesetz (OoeBZG): Verwaltungsübertretungen (§ 17)

Fassung: RIS, Landesrecht Oberösterreich, Fassung vom 25. Dezember 2026, CC BY 4.0. Oö. Bienenzuchtgesetz (Gesetzesnummer
`10000194`, LGBl.Nr. 45/1983). Dokumentnummer: § 17 `LOO40001916`.

Zitat (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 17 Abs 2:** „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafen bis zu 720
  Euro zu bestrafen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenzucht‘ und ‚Belegstelle‘; Vwgh, Lvwg, Justiz, Vfgh): zu
Oberösterreich nichts gefunden. Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: keine Entscheidung zum
Oö. Bienenzuchtgesetz gefunden.

**Annahmen (Lesarten):** (1) Die Liste des § 17 Abs 1 (lit. a bis h) ist abschließend. (2) Bei lit. e ist nur ein
wiederholter Verstoß gegen Zuchtbedingungen und Betriebsvorschriften erfasst; die Auflagen des Anerkennungsbescheides liest das
Modell ohne dieses Erfordernis (**Lesart**; nach der Gegenlesart wirkt ‚wiederholt‘ auch auf die Auflagen, wie in § 14, und ein
einmaliger Verstoß wäre straflos).

## Geltungsbeginn

§ 17 (`LOO40001916`) gilt in Euro seit 1. Jänner 2002. Für Taten davor ist das Ergebnis `none`.

## Nicht modelliert

Die Herstellung des gesetzmäßigen Zustandes (§ 18), Verjährung und Strafbemessung nach dem VStG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 17 Oö. Bienenzuchtgesetz | `ooe_strafrahmen`

namespace AustrianLawLean.OoeBZG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2002, 1, 1⟩

/-- Die Tatbestände des § 17 Abs 1. `wiederholt` bei Zuchtbedingungen und Betriebsvorschriften: ob der Verstoß wiederholt
ist. -/
inductive Tat where
  | abstandHeimstand
  | raeuberei
  | befoerderung
  | zuwanderungOhneAnzeigeOderAbstand
  | zuchtbedingungen (wiederholt : Bool)
  | auflagenAnerkennung
  | schutzgebietRaeumung
  | schutzgebietOhneZustimmung
  | herstellungsauftrag
  deriving DecidableEq, Repr

/-- § 17 Abs 2: Höchststrafe in Euro, `none`, wenn keine Übertretung vorliegt oder die Tat vor 2002 liegt. -/
def hoechststrafe (tattag : Datum) (t : Tat) : Option Nat :=
  if le geltungsbeginn tattag then
    (match t with
     | .zuchtbedingungen false => none
     | _ => some 720)
  else none

/-- § 17: Alle Tatbestände haben denselben Rahmen von 720 Euro; ein einmaliger Verstoß gegen Zuchtbedingungen ist nicht
erfasst. -/
theorem ooe_strafrahmen :
    hoechststrafe ⟨2027, 1, 1⟩ .abstandHeimstand = some 720 ∧
    hoechststrafe ⟨2027, 1, 1⟩ .zuwanderungOhneAnzeigeOderAbstand = some 720 ∧
    hoechststrafe ⟨2027, 1, 1⟩ (.zuchtbedingungen true) = some 720 ∧
    hoechststrafe ⟨2027, 1, 1⟩ (.zuchtbedingungen false) = none ∧
    hoechststrafe ⟨2002, 1, 1⟩ .raeuberei = some 720 ∧ hoechststrafe ⟨2001, 12, 31⟩ .raeuberei = none := by decide

end AustrianLawLean.OoeBZG.Strafen
