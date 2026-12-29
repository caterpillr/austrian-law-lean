import AustrianLawLean.Grundlagen.Datum

open AustrianLawLean.Grundlagen (Datum)

/-!
# NÖ Wasserleitungsanschlussgesetz: Verwaltungsübertretungen und Höchststrafen (§ 12)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Wasserleitungsanschlußgesetz (Gesetzesnummer 20000582), Gesamtfassung abgerufen am 29. Dezember 2026.
Dokument: § 12 `LNO40021115` (seit 7. Dezember 2016). Frühere Fassung `LNO40004221` (1. Jänner 2015 bis 6. Dezember 2016).

## Geltungsbeginn

Die geltende Fassung gilt seit 7. Dezember 2016. Die frühere (ab 1. Jänner 2015) hat für Z 1 bis 9 dieselben Beträge und
Ersatzfreiheitsstrafen; Z 10 und 11 (WC-Spülungen) gab es nicht. `hoechstbetragAm` bildet das ab und liefert für Taten vor dem
1. Jänner 2015 `none`; die anderen Funktionen beschreiben die geltende Fassung. Günstigkeitsvergleich (§ 1 Abs 2 VStG) ist
nicht modelliert.

## Wortlaut

**§ 12 Abs 2 NÖ WLAG:** „Diese Übertretungen sind mit einer Geldstrafe in den Fällen der a) Z 3 bis zu € 730,-, b) Z 1, 4, 7 und 9 bis zu € 2.200,-, c) Z 2, 5, 6, 8, 10 und 11 bis zu € 3.600,- zu ahnden.“

**§ 12 Abs 3 NÖ WLAG:** „Das Höchstmaß der für den Fall der Uneinbringlichkeit der Geldstrafe an ihre Stelle tretenden Ersatzfreiheitsstrafe wird in den Fällen der a) Z 3 mit 10 Tagen, b) Z 1, 4, 7 und 9 mit 4 Wochen, c) Z 2, 5, 6, 8, 10 und 11 mit 6 Wochen bestimmt.“

**§ 12 Abs 4 NÖ WLAG:** „Eine Übertretung nach Abs. 1 Z 8 ist nicht zu bestrafen, wenn sie den Tatbestand einer gerichtlich strafbaren Handlung (§ 125 und § 126 Abs. 1 Z 5 StGB) erfüllt.“

## Lesarten

* „bis zu“ ist eine Obergrenze. Das Modell gibt das Höchstmaß, nicht die verhängte Strafe.
* Die Gruppenzuordnung folgt § 12 Abs 2 wörtlich. Ob ein konkreter Verstoß eine Übertretung nach Z 3 ist, ist eine Frage
  des Sachverhalts und der Eingabe.
* § 12 Abs 4 zweiter Satz: Die Zeit einer Aussetzung nach § 30 Abs 2 VStG ist für die Verjährung nach § 31 Abs 3 VStG nicht
  einzurechnen. Das Modell rechnet keine Verjährung.

## Rechtsprechung

Abfrage wie in `NOeWLAG/Anschlusszwang.lean` (Vwgh, Lvwg, Vfgh); gelesen sind die Texte der 14 Einträge im Zwischenspeicher.

* VwGH Ra 2024/07/0065, 23. Juli 2025, ECLI:AT:VWGH:2025:RA2024070065.L01 (zu § 12 Abs 1 Z 3 und Z 5, Abs 2 lit a bis c): »nach der Z 3 die nicht rechtzeitige Erstattung von Anzeigen nach der Wasserleitungsordnung« und »nach der Z 5 die Unterlassung der Herstellung, Erhaltung oder Behebung festgestellter Mängel der Hausleitung gemäß der Wasserleitungsordnung«. Stützt die Zuordnung der Z 3 zur Gruppe a und der Z 5 zur Gruppe c. Das Modell zählt die Pflichten aus der Wasserleitungsordnung nicht selbst auf.
* LVwG Niederösterreich, 4. Februar 2021, LVwG-S-2498/001-2020, ECLI:AT:LVWGNI:2021:LVwG.S.2498.001.2020 (zu § 6 Abs 1 iVm § 12 Abs 1 Z 5): »Die Strafbarkeit eines Dauerdelikts endet mit Beendigung des rechtswidrigen Zustands«. Nicht modelliert: Das Modell rechnet keinen Tatzeitraum und keine Verjährung.

## Befunde

* `hoechststrafe_gruppen`: Drei Stufen (730, 2 200, 3 600 Euro), die Gruppen sind nach Z 1 bis 11 gegliedert.
* `ersatzstrafe_wochen`: Die Ersatzfreiheitsstrafe steigt mit der Gruppe (10 Tage, 4 Wochen, 6 Wochen; in Tagen).
* `z8_entfaellt_bei_sachbeschaedigung`: Die Übertretung nach Z 8 (eigenmächtig betätigte Anlageteile) ist nicht zu bestrafen,
  wenn die Tat eine gerichtlich strafbare Handlung nach § 125 und § 126 Abs 1 Z 5 StGB erfüllt; andere gerichtliche Delikte
  nennt § 12 Abs 4 nicht. Ob der Tatbestand erfüllt ist, ist Eingabe.

## Nicht modelliert

* § 12 Abs 1 Z 1 bis 11 als Tatbestände im Einzelnen (Befunde, Anzeigen, Betreten, Einschränkungen, Anlageteile): als Aufzählung
  `Verstoss` erfasst, aber nicht je Tatbestand geprüft.
* § 12 Abs 5 (Geldstrafen fließen dem Unternehmen zu): nicht modelliert.
* VStG: Verfolgungsverjährung (§ 31 VStG, ein Jahr) und Strafbemessung (§ 19 VStG) gelten; nicht modelliert.
* Fassungen vor dem 1. Jänner 2015: nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 12 NÖ WLAG | `nur_z3_niedrigste_stufe`

namespace AustrianLawLean.NOeWLAG.Strafen

/-- Die drei Höchststufen des § 12 Abs 2 (Buchstaben a bis c). -/
inductive Gruppe where
  | a
  | b
  | c
  deriving DecidableEq, Repr

/-- Die Übertretungen des § 12 Abs 1 (Z 1 bis 11). -/
inductive Verstoss where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Gruppe a für Z 3, b für Z 1, 4, 7, 9, c für Z 2, 5, 6, 8, 10, 11. -/
def gruppe : Verstoss → Gruppe
  | .z3 => .a
  | .z1 | .z4 | .z7 | .z9 => .b
  | .z2 | .z5 | .z6 | .z8 | .z10 | .z11 => .c

/-- § 12 Abs 2: Höchstbetrag der Geldstrafe in Euro. -/
def hoechstbetrag : Gruppe → Nat
  | .a => 730
  | .b => 2200
  | .c => 3600

/-- § 12 Abs 3: Höchstmaß der Ersatzfreiheitsstrafe in Tagen (10 Tage, 4 und 6 Wochen zu 7 Tagen). -/
def ersatzstrafeTage : Gruppe → Nat
  | .a => 10
  | .b => 28
  | .c => 42

/-- § 12 Abs 4: Z 8 ist nicht zu bestrafen, wenn die Tat § 125 und § 126 Abs 1 Z 5 StGB erfüllt (`some true`);
    `none`: ungeklärt. `true` heißt nur: § 12 Abs 4 steht der Bestrafung nicht entgegen (nicht, dass alle anderen
    Voraussetzungen erfüllt sind). Die Klammer nennt „§ 125 und § 126 Abs. 1 Z 5 StGB“; Lesart: Sachbeschädigung nach
    § 125 in der qualifizierten Form, die Eingabe entscheidet das. -/
def nichtAusgeschlossen (v : Verstoss) (sachbeschaedigung : Option Bool) : Option Bool :=
  match v, sachbeschaedigung with
  | .z8, some true => some false
  | .z8, none => none
  | _, _ => some true

/-- Ausgewiesen (entfaltet die Beträge der drei Stufen). -/
theorem hoechststrafe_gruppen : hoechstbetrag .a = 730 ∧ hoechstbetrag .b = 2200 ∧ hoechstbetrag .c = 3600 := by
  decide

/-- Ausgewiesen (entfaltet die Ersatzfreiheitsstrafen der drei Stufen). -/
theorem ersatzstrafe_wochen : ersatzstrafeTage .a = 10 ∧ ersatzstrafeTage .b = 4 * 7 ∧ ersatzstrafeTage .c = 6 * 7 := by
  decide

/-- Ausgewiesen (entfaltet die Ausnahme des § 12 Abs 4 an Beispielen). -/
theorem z8_entfaellt_bei_sachbeschaedigung : nichtAusgeschlossen .z8 (some true) = some false ∧
    nichtAusgeschlossen .z8 (some false) = some true ∧ nichtAusgeschlossen .z8 none = none ∧
    nichtAusgeschlossen .z3 (some true) = some true := by
  decide

/-- Nur Z 3 (fehlende Anzeige) liegt in der niedrigsten Stufe von 730 Euro; keine andere Ziffer. -/
theorem nur_z3_niedrigste_stufe (v : Verstoss) : hoechstbetrag (gruppe v) = 730 ↔ v = .z3 := by
  cases v <;> decide

/-- Beispiel: Z 3 (Anzeige fehlt) hat den Höchstbetrag 730 Euro und 10 Tage Ersatzfreiheitsstrafe. -/
example : hoechstbetrag (gruppe .z3) = 730 ∧ ersatzstrafeTage (gruppe .z3) = 10 := by decide

/-- Beispiel: Z 10 (WC-Spülung ohne Genehmigung) hat den höchsten Betrag. -/
example : gruppe .z10 = .c ∧ hoechstbetrag (gruppe .z10) = 3600 := by decide

/-- Beispiel: Z 7 (Verstoß gegen Einschränkung) fällt in Gruppe b. -/
example : gruppe .z7 = .b := by decide

/-- Ältestes geprüftes Fassungsdatum (1. Jänner 2015). -/
def fassungAb : Datum := ⟨2015, 1, 1⟩

/-- Z 10 und 11 sind erst mit der Fassung ab 7. Dezember 2016 dazugekommen. -/
def wcTatbestandAb : Datum := ⟨2016, 12, 7⟩

/-- § 12 Abs 2 für einen Stichtag (Tag der Tat): `none` vor 2015 und für Z 10 und 11 vor dem 7. Dezember 2016. -/
def hoechstbetragAm (stichtag : Datum) (v : Verstoss) : Option Nat :=
  if !(Datum.le fassungAb stichtag) then none
  else if (v == .z10 || v == .z11) && !(Datum.le wcTatbestandAb stichtag) then none
  else some (hoechstbetrag (gruppe v))

example : hoechstbetragAm ⟨2014, 12, 31⟩ .z3 = none := by decide
example : hoechstbetragAm ⟨2016, 12, 6⟩ .z10 = none := by decide
example : hoechstbetragAm ⟨2016, 12, 6⟩ .z3 = some 730 := by decide
example : hoechstbetragAm ⟨2016, 12, 7⟩ .z10 = some 3600 := by decide

end AustrianLawLean.NOeWLAG.Strafen
