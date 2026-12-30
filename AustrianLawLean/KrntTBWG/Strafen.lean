import AustrianLawLean.Grundlagen.Datum

/-!
# Kärnten: K-TBWG, Strafen nach §§ 12 und 12e

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000213, geltende Fassung am 29. Dezember 2026.
Dokumentnummern: § 12 LKT40014420 (ab 17. Dezember 2019), § 12e LKT40014411 (ab 17. Dezember 2019). Die Fassungen davor
(§ 12 LKT40011982 von 2018, LKT40011251 von 2017) sind nicht Wortlaut-geprüft.

Zitate (wörtlich, gekürzt mit …):
* **§ 12 Abs 3** (LKT40014420): „Verwaltungsübertretungen nach den Abs. 1 und 2 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 7.260 Euro zu bestrafen. Ersatzfreiheitsstrafen werden nicht verhängt.“
* **§ 12e Abs 1** (LKT40014411): „Wer eine der Pflichten der Geldwäscheprävention gemäß § 9c Abs. 1 bis 3 verletzt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 22.000 Euro zu bestrafen.“
* **§ 12e Abs 2** (LKT40014411): „Wenn es sich bei der Verletzung der im § 9c Abs. 1 bis 3 sinngemäß für anwendbar erklärten Bestimmungen des § 5 Z 1 und 2 sowie 4 und 5, § 6 Abs. 1 Z 1 bis 5, Abs. 2 Z 1 und Abs. 3, § 7 Abs. 5 bis 7, § 9 Abs. 3, § 9a Abs. 1, § 11 Abs. 1, 3 und 4, § 16 Abs. 1, 2, 4 und 5, § 17, § 21 Abs. 1 Z 3, § 23 Abs. 4, § 24 Abs. 1 bis 4 und 6 FM-GwG um schwerwiegende, wiederholte oder systematische Verstöße oder eine Kombination davon handelt, beträgt die Geldstrafe bis zu 1.000.000 Euro oder bis zu dem zweifachen des aus der Pflichtverletzung gezogenen Nutzens, soweit sich dieser beziffern lässt.“

## Lesarten

* **§ 12 Abs 3** nennt einen einzigen Höchstbetrag für alle Verwaltungsübertretungen der Absätze 1 und 2. Das Modell
  übernimmt ihn ohne Lesart.
* **§ 12e Abs 2 „oder“.** Der Satz nennt eine Million Euro und das Zweifache des Nutzens „soweit sich dieser beziffern lässt“,
  verbunden mit „oder“. Zwei Lesarten:
  - **Lesart M (Maximum):** der höhere der beiden Beträge; bei einem bezifferten Nutzen von 100 Euro also eine Million Euro.
  - **Lesart N (wie NÖ Wettgesetz, § 28 Abs 3):** das Zweifache des bezifferten Nutzens, und nur wenn er sich nicht beziffern
    lässt, eine Million Euro; bei 100 Euro also 200 Euro.
  Das Gesetz entscheidet nicht. `schwerHoechstbetrag` gibt einen Betrag nur an, wo beide Lesarten übereinstimmen
  (ohne bezifferbaren Nutzen oder ab 500 000 Euro Nutzen, `krnt_lesarten_gleich_gdw`), sonst `none`.

* **Liste in § 12e Abs 2.** Der höhere Rahmen gilt nur für die dort aufgezählten Bestimmungen des FM-GwG. `gelistet` sagt, ob die
  verletzte Bestimmung darunter fällt; sonst bleibt es bei 22 000 Euro (Abs 1). Die Risikoanalyse nach § 4 FM-GwG (§ 9c Abs 1
  K-TBWG) steht nicht in der Liste.

## Geltungsbeginn

§ 12e (Geldwäscheprävention) gilt in der Fassung ab 17. Dezember 2019 (LKT40014411). Für die Zeit davor
hat der Zwischenspeicher keine Fassung von § 12e (die Fassungsliste zeigt keine frühere Nummer); das Modell macht daher keine Aussage
über Taten vor dem 17. Dezember 2019.

## Befunde

* **Die Höchststrafe des § 12e Abs 2 hängt von der Lesart ab, nicht von einer Zahl.** Bei einem Nutzen von 100 Euro
  sind es nach Lesart M eine Million, nach Lesart N 200 Euro. Das ist der Unterschied, nicht eine Rundung.

## Rechtsprechung

* LVwG Kärnten, 24. Jänner 2024, KLVwG-688-689/9/2023 (ECLI:AT:LVWGKA:2024:KLVwG.688.689.9.2023): § 12 Abs 1 Z 1, Z 2 und
  Abs 2 zitiert, das Straferkenntnis aufgehoben. Zum Höchstbetrag des § 12 Abs 3 keine Auslegung im Zwischenspeicher.
* Für § 12e gibt es im Zwischenspeicher keine Entscheidung (Suche nach dem Titel des Gesetzes, Stand 29. Dezember 2026).

## Nicht modelliert

* § 12 Abs 1 Z 1 bis 13 (Tatbestände der Bewilligung, Wettterminals, Wettkundenkarte, Minderjährige): Tatbestände, nicht
  in dieser Datei; der Höchstbetrag gilt für alle.
* § 12 Abs 2 (Gewerbeordnung-Verweise): nicht modelliert.
* § 12 Abs 5 (Verfall von Wettterminals nach § 17 VStG): nicht modelliert.
* § 12e Abs 1 und 2 zu den Pflichten nach § 9c (Verweise auf das FM-GwG): die Pflichten selbst nicht modelliert.
* § 12e Abs 3 (Veröffentlichung nach § 37 Abs 2 bis 6 FM-GwG): nicht modelliert.
* § 12 Abs 4 (Versuch), §§ 12f und 12h (juristische Personen, Strafbemessung). Die Verjährung nach § 12g steht in
  `KrntTBWG.Terminals`.
* § 12i (Verwendung der eingenommenen Geldstrafen): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 12e K-TBWG | `lesarten_schwer_verschieden`

namespace AustrianLawLean.KrntTBWG

open AustrianLawLean.Grundlagen

/-- Höchstbetrag der Geldstrafe nach § 12 Abs 3 in Euro (Verwaltungsübertretungen nach Abs 1 und 2). -/
def geldstrafeVerwaltung : Nat := 7260

/-- Höchstbetrag der Geldstrafe nach § 12e Abs 1 in Euro (Verletzung der Pflichten nach § 9c Abs 1 bis 3). -/
def geldstrafeGeldwaesche : Nat := 22000

/-- § 12e Abs 2, Lesart M: der höhere Betrag aus einer Million Euro und dem Zweifachen des bezifferten Nutzens;
    ohne bezifferbaren Nutzen eine Million Euro. -/
def schwerLesartM (nutzen : Option Nat) : Nat :=
  match nutzen with
  | some n => max 1000000 (2 * n)
  | none => 1000000

/-- § 12e Abs 2, Lesart N: das Zweifache des bezifferten Nutzens; ohne bezifferbaren Nutzen eine Million Euro. -/
def schwerLesartN (nutzen : Option Nat) : Nat :=
  match nutzen with
  | some n => 2 * n
  | none => 1000000

/-- Die modellierten Fassungen der §§ 12 und 12e gelten nach dem RIS-Fassungsdatum ab dem 17. Dezember 2019 (LKT40014420, LKT40014411). -/
def strafenAb : Datum := { jahr := 2019, monat := 12, tag := 17 }

/-- Höchstbetrag bei schwerwiegenden, wiederholten oder systematischen Verstößen am Tag `stichtag`. `gelistet`: Die verletzte
    Bestimmung steht in der Liste des § 12e Abs 2; sonst gilt der Rahmen des Abs 1. `none` vor dem 17. Dezember 2019 und dort,
    wo die Lesarten M und N verschiedene Beträge ergeben. -/
def schwerHoechstbetrag (stichtag : Datum) (gelistet : Bool) (nutzen : Option Nat) : Option Nat :=
  if Datum.lt stichtag strafenAb then none
  else if !gelistet then some geldstrafeGeldwaesche
  else if schwerLesartM nutzen = schwerLesartN nutzen then some (schwerLesartM nutzen) else none

/-- Bei beziffertem Nutzen stimmen die Lesarten genau ab 500 000 Euro überein. -/
theorem krnt_lesarten_gleich_gdw (n : Nat) : schwerLesartM (some n) = schwerLesartN (some n) ↔ 500000 ≤ n := by
  simp only [schwerLesartM, schwerLesartN]
  omega

/-- Höchstbetrag nach § 12 Abs 3 am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def geldstrafeVerwaltungAm (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag strafenAb then none else some geldstrafeVerwaltung

/-- Höchstbetrag nach § 12e Abs 1 am Tag `stichtag`; `none` vor dem Beginn der modellierten Fassung. -/
def geldstrafeGeldwaescheAm (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag strafenAb then none else some geldstrafeGeldwaesche

example : geldstrafeVerwaltungAm ⟨2019, 12, 16⟩ = none ∧ geldstrafeVerwaltungAm ⟨2019, 12, 17⟩ = some 7260 ∧
    geldstrafeGeldwaescheAm ⟨2019, 12, 17⟩ = some 22000 := by decide

/-! ## Sätze und Beispiele -/

/-- Beispiele: vor dem 17. Dezember 2019 keine Aussage; bei 100 Euro Nutzen offen; ab 500 000 Euro eindeutig. -/
example : schwerHoechstbetrag { jahr := 2019, monat := 12, tag := 16 } true none = none := by decide
example : schwerHoechstbetrag { jahr := 2019, monat := 12, tag := 17 } true none = some 1000000 := by decide
example : schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } true (some 100) = none := by decide
example : schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } true (some 600000) = some 1200000 := by decide

/-- Eine nicht gelistete Bestimmung bleibt auch bei schwerem Verstoß bei 22 000 Euro. -/
example : schwerHoechstbetrag { jahr := 2026, monat := 12, tag := 29 } false (some 600000) = some 22000 := by decide

/-- Beispiel: Höchstbetrag nach § 12 Abs 3 ist 7 260 Euro, nach § 12e Abs 1 22 000 Euro. -/
example : geldstrafeVerwaltung = 7260 := by decide
example : geldstrafeGeldwaesche = 22000 := by decide

/-- Befund § 12e Abs 2: bei einem Nutzen von 100 Euro entscheiden die Lesarten verschieden (1 000 000 gegen 200 Euro). -/
theorem lesarten_schwer_verschieden :
    schwerLesartM (some 100) = 1000000 ∧ schwerLesartN (some 100) = 200 ∧
      schwerLesartM (some 100) ≠ schwerLesartN (some 100) := by
  decide

/-- Beide Lesarten stimmen überein, wenn der Nutzen nicht beziffert ist (eine Million Euro). -/
theorem lesarten_ohne_nutzen : schwerLesartM none = schwerLesartN none := by
  decide

end AustrianLawLean.KrntTBWG
