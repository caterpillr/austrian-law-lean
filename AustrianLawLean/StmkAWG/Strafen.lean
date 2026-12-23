import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Abfallwirtschaftsgesetz 2004: Strafrahmen und Subsidiarität (§ 18 Abs 1 und 2)

Fassung: RIS, Landesrecht Steiermark, Fassung vom 23. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0.
Steiermärkisches Abfallwirtschaftsgesetz 2004 (`LST`, Gesetzesnummer `20000937`). Dokumentnummer von § 18: `LST40014028`, ab 1. November 2004 (Dokument der RIS-Fassung vom 23. Dezember 2026; Änderungen der Bestimmung sind in der Abfrage nicht vermerkt).

Zitate:
* **§ 18 Abs 1 Steiermärkisches AWG 2004:** „begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung, die von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 30.000 Euro oder mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen ist.“
* **§ 18 Abs 2 Steiermärkisches AWG 2004:** „Die Geldstrafen fließen der Gemeinde zu, in der die Verwaltungsübertretung begangen wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 18 Steiermärkisches AWG 2004 gefunden. Abgefragt am 23. Dezember 2026 im RIS mit dem Suchbegriff „Abfallwirtschaftsgesetz“: VwGH 0 Treffer (Rechtssätze und Entscheidungstexte); Landesverwaltungsgerichte 6 Treffer in den Rechtssätzen und 4 in den Entscheidungstexten, alle aus Burgenland oder zum Bundesgesetz (AWG 2002). Die Justiz ist für dieses Verwaltungsrecht nicht abgefragt. Die Modelle dieser Datei enthalten die ausgewiesenen Lesarten (siehe Annahmen).

## Geltungsbeginn

Gelesen: § 22 Inkrafttreten (1. November 2004, Monatserster nach der Kundmachung) und § 22a Inkrafttreten von Novellen (betrifft andere Bestimmungen, nicht § 18). Die RIS-Fassung von § 18 trägt den Beginn 1. November 2004 (Dokument `LST40014028`). Für Taten davor liefert `ergebnisAm` das Ergebnis `vorFassung`, nie eine Obergrenze. Änderungen von § 18 seit 2004 sind in der RIS-Abfrage nicht vermerkt.

## Befunde

* **Die Obergrenze ist 30 000 Euro (`Ergebnis`, `hoechstbetrag`):** Der Strafrahmen gilt, wenn § 18 Abs 1 anwendbar ist. Die Ersatzfreiheitsstrafe bis zu sechs Wochen ist nicht modelliert. Der Text nennt nur die Obergrenze; jeder Betrag bis 30 000 Euro liegt im Rahmen (`strafe_grenze`).
* **Die Subsidiarität verdrängt die Landesstrafe (`ergebnisAm`, `verdraengt_wenn_strenger`):** Ist die Tat eine gerichtlich strafbare Handlung oder steht eine andere Verwaltungsstrafbestimmung mit strengerer Strafe, ergibt das Modell `verdraengt`. Das ist kein Betrag: die Landesstrafe gilt dann nicht. Eine Tat außerhalb der Z 1 bis 8 ergibt `nichtErfasst`. Ob die andere Bestimmung strenger ist, ist eine Tatfrage, die als Eingabe kommt.
* **Der Text gilt seit dem 1. November 2004 (`ergebnisAm`):** Für frühere Taten sagt das Modell nichts (`vorFassung`). Dieser Stichtag ist das Datum der Fassung im RIS; ob die Bestimmung vorher anders lautete, ist nicht abgefragt.
* **Die Geldstrafe fließt der Gemeinde zu (§ 18 Abs 2):** Das ist keine Strafzumessung; das Modell rechnet es nicht.

**Annahmen (Lesarten):** (1) Die Tat zählt nach dem Tag der Begehung. (2) ‚Strengere Strafe‘ wird als Vergleich des Höchstbetrags mit den anderen Bestimmungen verstanden; die Entscheidung über den Vergleich ist Eingabe, nicht berechnet. (3) Die Ersatzfreiheitsstrafe ist nicht modelliert.

## Nicht modelliert

Die Tatbestände des § 18 Abs 1 Z 1 bis 8 (als Tatfrage: `erfasst` als Eingabe; Z 7 nimmt Gebührenbescheide aus, nicht modelliert), die Ersatzfreiheitsstrafe bis zu sechs Wochen, der Versuch (nicht geregelt in § 18), die Verwaltungsübertretungen anderer Gesetze die Bemessung innerhalb des Rahmens (§ 19 VStG) und der Geltungsbereich des Gesetzes (§ 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 Abs 1 und 2 Steiermärkisches AWG 2004 | `ergebnisAm`, `strafe_grenze`

namespace AustrianLawLean.StmkAWG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Das Ergebnis des Strafrahmens: eine Obergrenze in Euro, die Verdrängung durch eine strengere Bestimmung, oder die Fassung ist für die Tat nicht bekannt. -/
inductive Ergebnis where
  | hoechstens (euro : Nat)
  | verdraengt
  | nichtErfasst
  | vorFassung
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Geldstrafe bis zu 30 000 Euro (Obergrenze in Euro). -/
def hoechstbetrag : Nat := 30000

/-- Die Fassung von § 18 gilt ab dem 1. November 2004. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2004, 11, 1⟩ stichtag

/-- § 18 Abs 1 für eine Tat am `tatTag`. `erfasst`: die Tat fällt unter Z 1 bis 8. `strengerAnders`: die Tat ist gerichtlich strafbar oder nach einer anderen Verwaltungsstrafbestimmung mit strengerer Strafe bedroht (Tatfrage). -/
def ergebnisAm (stichtag : Datum) (erfasst strengerAnders : Bool) : Ergebnis :=
  if !fassungGilt stichtag then .vorFassung
  else if !erfasst then .nichtErfasst
  else if strengerAnders then .verdraengt
  else .hoechstens hoechstbetrag

/-- Ein Betrag liegt im Rahmen, wenn er die Obergrenze nicht übersteigt. -/
def imRahmen (betrag : Nat) : Bool :=
  decide (betrag ≤ hoechstbetrag)

/-! ## Grenzen -/

theorem strafe_grenze : imRahmen 30000 = true ∧ imRahmen 30001 = false := by
  decide

/-- Nicht-Leerheit: eine erfasste Tat ohne strengere Bestimmung nach dem Stichtag erreicht die Obergrenze 30 000 Euro. -/
example : ergebnisAm ⟨2010, 6, 1⟩ true false = .hoechstens 30000 := by
  decide

/-! ## Subsidiarität und Fassung -/

/-- Eine strengere Bestimmung verdrängt die Landesstrafe, auch wenn die Tat erfasst ist. -/
theorem verdraengt_wenn_strenger :
    ergebnisAm ⟨2010, 6, 1⟩ true true = .verdraengt ∧
      ergebnisAm ⟨2010, 6, 1⟩ true false = .hoechstens 30000 := by
  decide

/-- Eine Tat außerhalb der Z 1 bis 8 wird nicht nach § 18 bestraft (`nichtErfasst`, nicht `verdraengt`: die Landesstrafe ist dann gar nicht berührt). -/
theorem nicht_erfasst :
    ergebnisAm ⟨2010, 6, 1⟩ false false = .nichtErfasst := by
  decide

/-- Vor dem 1. November 2004 ist das Ergebnis unbekannt (`vorFassung`); am Stichtag gilt die Fassung. -/
theorem fassung_grenze :
    ergebnisAm ⟨2004, 10, 31⟩ true false = .vorFassung ∧
      ergebnisAm ⟨2004, 11, 1⟩ true false = .hoechstens 30000 := by
  decide

end AustrianLawLean.StmkAWG.Strafen
