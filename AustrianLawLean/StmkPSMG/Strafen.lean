import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Strafbestimmungen (§ 20 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`).
Dokumentnummer des § 20 in der geltenden Fassung `LST40025596` (LGBl. Nr. 18/2020, in Kraft seit 26. Februar 2020,
§ 23a Abs 3). Die Novelle LGBl. Nr. 48/2026 (in Kraft seit 10. Juni 2026) hat § 20 nicht geändert; sie ändert § 3 Abs 8,
§ 19, § 22b und das Inhaltsverzeichnis (§ 23a Abs 5).

Zitate (wörtlich, Fassung LGBl. Nr. 18/2020):
* **§ 20 Abs 1, Schlussteil:** „… begeht eine Verwaltungsübertretung und ist von der Behörde im Falle der Z 2, 6, 8 und 11 mit einer
  Geldstrafe bis zu 3500 Euro, im Wiederholungsfall bis zu 7000 Euro und in den sonstigen Fällen mit einer Geldstrafe bis zu 1500 Euro,
  im Wiederholungsfall bis zu 3000 Euro zu bestrafen.“
* **§ 20 Abs 1 Z 2:** „entgegen § 3 Abs. 2 als berufliche Verwenderin/beruflicher Verwender oder Beraterin/Berater nicht über eine
  Ausbildungsbescheinigung verfügt“
* **§ 20 Abs 2:** „Die Frist für die Verfolgungsverjährung beträgt ein Jahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

In Kraft seit 26. Februar 2020 (§ 23a Abs 3). Vor diesem Tag galt § 20 in der Fassung LGBl. Nr. 87/2013 (Dokumentnummer
`LST40004713`, 1. 1. 2014 bis 25. 2. 2020; nicht modelliert). `hoechstbetragAm` gibt dafür `none` aus und nennt keinen Betrag.

Zählweise: Beträge in Cent (Euro × 100).

## Rechtsprechung

Abgefragt im RIS (Titel „Steiermärkisches Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem
Gesetz als Fundstelle. Es gibt also keine Entscheidung, die § 20 auslegt. Keine Norm-Abfrage je Punkt.

## Befunde

* **Zwei Gruppen (`Gruppe`):** Die Punkte Z 2, 6, 8 und 11 kosten bis 3.500 Euro, alle übrigen bis 1.500 Euro. Die Gruppe ist genau die
  aus dem Schlussteil (Satz `stmkpsmg_gruppe_hoch_genau`).
* **Der Wiederholungsfall verdoppelt beide Höchstbeträge (`stmkpsmg_wiederholung_doppelt`):** 3.500 auf 7.000, 1.500 auf 3.000 Euro. Der Satz
  gilt für alle Punkte, weil der Schlussteil beide Gruppen gleich behandelt.
* **Was ein Wiederholungsfall ist, sagt dieses Gesetz nicht.** Das Modell nimmt ihn als Tatsache des Aufrufers (`wiederholt`) und
  entscheidet ihn nicht.
* **Höchstbetrag ist eine Grenze, kein fester Betrag (`hoechstens_7000`):** „bis zu“ nennt die oberste Grenze. Eine Mindeststrafe
  nennt das Gesetz nicht; das Modell setzt keine.
* **Verfolgungsverjährung** (§ 20 Abs 2): ein Jahr. Die Frist wird hier nicht gerechnet (Modell ohne Datum).
* **Punkt 13 hat ein eigenes Datum im Wortlaut** („bis 26. November 2016“). Der Tatbestand ist hier als Punkt benannt, sein
  Datum ist nicht modelliert.

## Nicht modelliert

* **Die Tatbestände selbst** (Punkte 1 bis 22, Z 16a): Ob eine Tat darunter fällt, ist Sache der Prüfung der Pflichten in den
  Paragraphen davor (§§ 3, 5, 6, 12, 15, 16 ff). Hier steht nur die Zuordnung zur Gruppe.
* **Die Stufen der Strafbemessung** (§§ 19 ff VStG 1991): nicht im Gesetz; nicht modelliert.
* **Der Versuch**: das Gesetz schweigt; nicht modelliert.
* **Beschlagnahme und Verfall** (§§ 13, 14): keine Geldstrafe, nicht modelliert.
* **Verfolgungsverjährung** (§ 20 Abs 2): nur benannt, nicht gerechnet.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p20/abs2: In diesem Paket nicht aufgenommen: Verfolgungsverjährung von einem Jahr.

-/

-- Modultabelle: § 20 Abs 1 und 2 Stmk. PflSchMG 2012 (Strafen, Schlussteil, Wiederholung) | `stmkpsmg_gruppe_hoch_genau`, `stmkpsmg_wiederholung_doppelt`

namespace AustrianLawLean.StmkPSMG.Strafen

open AustrianLawLean.Grundlagen

/-- Die Punkte des § 20 Abs 1 (Z 1 bis 22, mit Z 16a). -/
inductive Tatbestand where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11
  | z12 | z13 | z14 | z15 | z16 | z16a | z17 | z18 | z19 | z20 | z21 | z22
  deriving DecidableEq, Repr

/-- Die beiden Gruppen des Schlussteils von § 20 Abs 1. -/
inductive Gruppe where
  | hoch
  | niedrig
  deriving DecidableEq, Repr

namespace Tatbestand

/-- Zuordnung nach dem Schlussteil: „im Falle der Z 2, 6, 8 und 11“ mit 3500 Euro, sonst 1500 Euro. -/
def gruppe : Tatbestand → Gruppe
  | z2 | z6 | z8 | z11 => .hoch
  | _ => .niedrig

end Tatbestand

/-- Höchstbetrag der Geldstrafe in Cent (§ 20 Abs 1, Schlussteil). `wiederholt` ist eine Tatsache des Aufrufers.

@key p20/abs1 -/
def hoechstbetrag (t : Tatbestand) (wiederholt : Bool) : Nat :=
  match t.gruppe with
  | .hoch => if wiederholt then 700000 else 350000
  | .niedrig => if wiederholt then 300000 else 150000

/-- Geltungsbeginn der geltenden Fassung des § 20 (§ 23a Abs 3: 26. Februar 2020). -/
def geltungsbeginn : Datum := ⟨2020, 2, 26⟩

/-- Höchstbetrag für eine Tat am Tag `stichtag`. Vor dem Geltungsbeginn ist nichts modelliert (`none`). -/
def hoechstbetragAm (stichtag : Datum) (t : Tatbestand) (wiederholt : Bool) : Option Nat :=
  if Datum.le geltungsbeginn stichtag then some (hoechstbetrag t wiederholt) else none

/-- Für eine Tat vor dem 26. 2. 2020 gibt das Modell keinen Betrag aus: die ältere Fassung ist nicht modelliert. -/
theorem stmkpsmg_strafe_vor_geltungsbeginn (t : Tatbestand) (w : Bool) :
    hoechstbetragAm ⟨2020, 2, 25⟩ t w = none := by
  cases t <;> cases w <;> decide

/-- Die hohe Gruppe ist genau Z 2, 6, 8 und 11 (entfaltet die Zuordnung des Schlussteils). -/
theorem stmkpsmg_gruppe_hoch_genau (t : Tatbestand) :
    t.gruppe = .hoch ↔ t ∈ [.z2, .z6, .z8, .z11] := by
  cases t <;> decide

/-- Der Wiederholungsfall verdoppelt jeden Höchstbetrag des Schlussteils. -/
theorem stmkpsmg_wiederholung_doppelt (t : Tatbestand) :
    hoechstbetrag t true = 2 * hoechstbetrag t false := by
  cases t <;> rfl

/-- Keine Übertretung nach § 20 Abs 1 kostet mehr als 7.000 Euro (in Cent 700.000). -/
theorem hoechstens_7000 (t : Tatbestand) (w : Bool) :
    hoechstbetrag t w ≤ 700000 := by
  cases t <;> cases w <;> decide

/-- Jeder Punkt der Gruppe „sonstige Fälle“ ist niedriger als jeder Punkt der hohen Gruppe (ohne Wiederholung). -/
theorem niedrig_unter_hoch (t u : Tatbestand) (ht : t.gruppe = .niedrig) (hu : u.gruppe = .hoch) :
    hoechstbetrag t false < hoechstbetrag u false := by
  cases t <;> cases u <;> first | decide | exact absurd ht (by decide) | exact absurd hu (by decide)

/-- Beispiel: Z 2 (Ausbildungsbescheinigung) ohne Wiederholung: bis 3.500 Euro. -/
example : hoechstbetrag .z2 false = 350000 := rfl

/-- Beispiel: Z 2 im Wiederholungsfall: bis 7.000 Euro. -/
example : hoechstbetrag .z2 true = 700000 := rfl

/-- Beispiel: Z 1 (Verwendung entgegen § 3 Abs 1) ohne Wiederholung: bis 1.500 Euro. -/
example : hoechstbetrag .z1 false = 150000 := rfl

/-- Beispiel: Z 1 im Wiederholungsfall: bis 3.000 Euro. -/
example : hoechstbetrag .z1 true = 300000 := rfl

/-- Beispiel: am 30. 12. 2026 (geltende Fassung) gilt für Z 11 ohne Wiederholung 3.500 Euro. -/
example : hoechstbetragAm ⟨2026, 12, 30⟩ .z11 false = some 350000 := by decide

/-- Beispiel: vor dem 26. 2. 2020 kein Betrag, auch wenn er heute 1.500 Euro wäre. -/
example : hoechstbetragAm ⟨2019, 6, 1⟩ .z1 false = none := by decide

end AustrianLawLean.StmkPSMG.Strafen
