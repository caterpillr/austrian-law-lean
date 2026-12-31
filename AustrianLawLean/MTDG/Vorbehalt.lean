import AustrianLawLean.MTDG.Ausuebung
import AustrianLawLean.MTDG.Kompetenzen

/-!
# Tätigkeitsvorbehalt und Zusatzbezeichnungen (§ 2 Abs 2 bis 4, § 3 Abs 3 und 4 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummern: § 2 (`NOR40264007`),
§ 3 (`NOR40264008`), § 57 (`NOR40264062`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 2 Abs 2 MTD-Gesetz 2024:** „Tätigkeiten der MTD-Berufe dürfen für den Bereich der Humanmedizin nur von Personen ausgeübt werden, die nach den Bestimmungen dieses Bundesgesetzes hiezu berechtigt sind (Tätigkeitsvorbehalt).“
* **§ 2 Abs 3 MTD-Gesetz 2024:** „Dem Tätigkeitsvorbehalt gemäß Abs. 2 unterliegen nicht Tätigkeiten gemäß folgenden gesetzlichen Regelungen:“
* **§ 3 Abs 4 MTD-Gesetz 2024:** „dürfen neben der Berufsbezeichnung gemäß § 1 Abs. 1 eine Zusatzbezeichnung, die auf die absolvierte Sonderausbildung oder Spezialisierung hinweist, führen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die §§ 2 und 3 gelten seit 1. September 2024 (§ 60 Abs 1). Funktionen mit einem Tag geben für frühere Tage `none`.

## Rechtsprechung

* RS0118088 (OGH, ab 4Ob166/03w vom 23. 9. 2003, ECLI:AT:OGH0002:2003:RS0118088, zum Ärztevorbehalt und zum MTD-Gesetz 1992; T7 4Ob121/07h): »Wer gehobenen medizinisch-technischen Dienste (MTD-Gesetz) unterliegende Tätigkeiten ohne eine entsprechende Befugnis vornimmt, handelt sittenwidrig nach § 1 UWG.« Er erging zum alten Gesetz; das Lauterkeitsrecht ist hier nicht modelliert.

## Befunde

* **§ 2 behält die Tätigkeiten den Berechtigten nur in der Humanmedizin vor:** In der Tiermedizin greift der Vorbehalt nach seinem
  Wortlaut nicht.

## Annahmen

‚Tätigkeit eines MTD-Berufs‘ ist eine Eingabe. Andere Gesundheitsberufe und das Gewerbe lässt § 2 Abs 4 unberührt: Ob sie zur Tätigkeit
berechtigen, ist die Eingabe `berechtigtFuerTaetigkeit` in `MTDG.Ausuebung.uebertretungZ1`.

## Nicht modelliert

* @nicht-modelliert 20012653/p2/abs1: Programmsatz: Ausübung nach Maßgabe des Gesetzes.
* @nicht-modelliert 20012653/p2/abs4: Unberührt bleibende Gesetze und Gewerbe: Eingabe `berechtigtFuerTaetigkeit` in `MTDG.Ausuebung.uebertretungZ1`.
* @nicht-modelliert 20012653/p2/abs5: Nichtanwendung der Gewerbeordnung, ohne eigene Rechnung.
* @nicht-modelliert 20012653/p3/abs1: Pflicht zur Berufsbezeichnung; das Verbot der unberechtigten Führung steht in `MTDG/Berechtigung.lean`.
* @nicht-modelliert 20012653/p3/abs2: Bezeichnung beim partiellen Zugang: Verweis auf § 49 Abs 3.
* @nicht-modelliert 20012653/p3/abs5: Verbot der unberechtigten Führung: `MTDG/Berechtigung.lean`.
* § 2 Abs 1 (Ausübung nur nach Maßgabe des Gesetzes) und Abs 5 (GewO 1994 nicht anwendbar).
* Die §§ 25 und 26 selbst: die allgemeinen Kompetenzen (Katalog) und die Notfallkompetenz (`MTDG/Notfall.lean`); § 57 Abs 1 Z 1 nimmt
  beide von der Strafe aus (`Ausuebung.uebertretungZ1`, Eingabe `unter25oder26`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 2 Abs 2 und 3, § 3 Abs 3 und 4 MTD-Gesetz 2024 | Tiermedizin außerhalb des Vorbehalts; Gegenbeispiele je Voraussetzung der weiteren Bezeichnungen

namespace AustrianLawLean.MTDG.Vorbehalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)
open AustrianLawLean.MTDG.Kompetenzen (inkrafttreten)

/-- Ein Gesetz, dessen Tätigkeiten dem Vorbehalt nicht unterliegen (§ 2 Abs 3). -/
inductive AusgenommenesGesetz where
  | gentechnikgesetz
  | gewebesicherheitsgesetz
  | strahlenschutzgesetz2020
  deriving DecidableEq, Repr

/-- § 2 Abs 2 und 3 (die unberührten Gesetze des Abs 4 prüft diese Funktion nicht): Ist eine Tätigkeit eines MTD-Berufs den nach diesem Gesetz Berechtigten **vorbehalten**? Nur im Bereich der
Humanmedizin und nicht, soweit sie eine Tätigkeit nach einem der drei Gesetze des Abs 3 ist. `none` vor dem 1. September 2024.
@key 20012653/p2/abs2
@key 20012653/p2/abs3 -/
def vorbehalten (stichtag : Datum) (humanmedizin : Bool) (nachAbs3 : Option AusgenommenesGesetz) : Option Bool :=
  abStichtag inkrafttreten stichtag (humanmedizin && nachAbs3.isNone)

/-- Ausgewiesen: Außerhalb der Humanmedizin ist nichts vorbehalten. -/
theorem nur_humanmedizin (g : Option AusgenommenesGesetz) :
    vorbehalten ⟨2026, 12, 28⟩ false g = some false := by
  cases g with
  | none => decide +kernel
  | some x => cases x <;> decide +kernel

/-- Ausgewiesen: Vorbehalten nach Abs 2 und 3 genau in der Humanmedizin außerhalb der Gesetze des Abs 3. -/
theorem vorbehalt_gdw (tag : Datum) (h : Datum.lt tag inkrafttreten = false) (hm : Bool) (g : Option AusgenommenesGesetz) :
    vorbehalten tag hm g = some true ↔ hm = true ∧ g = none := by
  cases hm <;> cases g <;> simp [vorbehalten, abStichtag, h]

example : vorbehalten ⟨2024, 8, 31⟩ true none = none ∧ vorbehalten ⟨2024, 9, 1⟩ true none = some true ∧
    vorbehalten ⟨2026, 1, 1⟩ true (some .strahlenschutzgesetz2020) = some false := by decide +kernel

/-! ## § 3 Abs 3 und 4: weitere Bezeichnungen -/

/-- § 3 Abs 3: Ausbildungsbezeichnung aus dem Heimat- oder Herkunftsstaat (EWR, Schweiz) nach Anerkennung gemäß § 44. -/
structure Ausbildungsbezeichnung where
  /-- Staatsangehörigkeit eines EWR-Vertragsstaates oder der Schweiz. -/
  ewrOderSchweizStaatsangehoerig : Bool
  anerkanntNach44 : Bool
  inHeimatstaatRechtmaessig : Bool
  /-- Geführt wird die Bezeichnung in der Sprache dieses Staates. -/
  inSpracheDesStaates : Bool
  /-- Z 1: nicht ident mit einer Berufsbezeichnung nach § 1 Abs 1. -/
  nichtIdent : Bool
  /-- Z 1: nicht verwechselbar mit einer Bezeichnung, die in Österreich eine zusätzliche Ausbildung voraussetzt. -/
  nichtVerwechselbar : Bool
  /-- Z 2: Name und Ort der verleihenden Stelle werden daneben angeführt. -/
  stelleAngefuehrt : Bool

/-- § 3 Abs 3: darf die Ausbildungsbezeichnung geführt werden? `nein` heißt: nicht nach Abs 3.
@key 20012653/p3/abs3 -/
def ausbildungsbezeichnungNachAbs3 (a : Ausbildungsbezeichnung) : Bool :=
  a.ewrOderSchweizStaatsangehoerig && a.anerkanntNach44 && a.inHeimatstaatRechtmaessig && a.inSpracheDesStaates && a.nichtIdent && a.nichtVerwechselbar && a.stelleAngefuehrt

/-- § 3 Abs 4: Eine Zusatzbezeichnung neben der Berufsbezeichnung darf führen, wer eine Sonderausbildung für Spezialaufgaben (§ 32
MTD-Gesetz 1992) oder eine Spezialisierung (§ 43) absolviert hat; sie muss darauf hinweisen. `false` heißt: nicht nach Abs 4.
@key 20012653/p3/abs4 -/
def zusatzbezeichnungNachAbs4 (sonderausbildungAbsolviert spezialisierungAbsolviert hinweisend : Bool) : Bool :=
  (sonderausbildungAbsolviert || spezialisierungAbsolviert) && hinweisend

example : ausbildungsbezeichnungNachAbs3 ⟨true, true, true, true, true, true, true⟩ = true ∧
    ausbildungsbezeichnungNachAbs3 ⟨true, true, true, true, true, true, false⟩ = false ∧
    ausbildungsbezeichnungNachAbs3 ⟨true, true, true, true, false, true, true⟩ = false ∧
    ausbildungsbezeichnungNachAbs3 ⟨true, true, true, true, true, false, true⟩ = false ∧
    ausbildungsbezeichnungNachAbs3 ⟨true, false, true, true, true, true, true⟩ = false ∧
    ausbildungsbezeichnungNachAbs3 ⟨true, true, true, false, true, true, true⟩ = false ∧
    ausbildungsbezeichnungNachAbs3 ⟨true, true, false, true, true, true, true⟩ = false ∧
    ausbildungsbezeichnungNachAbs3 ⟨false, true, true, true, true, true, true⟩ = false ∧
    zusatzbezeichnungNachAbs4 false true true = true ∧ zusatzbezeichnungNachAbs4 true false true = true ∧
    zusatzbezeichnungNachAbs4 false false true = false ∧ zusatzbezeichnungNachAbs4 true true false = false := by decide

end AustrianLawLean.MTDG.Vorbehalt
