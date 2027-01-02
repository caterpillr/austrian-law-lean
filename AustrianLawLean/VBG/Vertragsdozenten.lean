import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.VBG.Vertragsassistenten
import AustrianLawLean.VBG.VertragsassistentenEntgelt

/-!
# Vertragsdozentinnen und Vertragsdozenten an Universitäten (§§ 55 bis 56e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 55 (`NOR40103766`), § 55a (`NOR40047738`), § 56 (`NOR40274549`), § 56a (`NOR40172485`), § 56b (`NOR40172486`), § 56c (`NOR40047740`),
§ 56e (`NOR40274550`). Die Beträge der §§ 56 und 56e gelten seit 1. Juli 2026; für frühere Tage geben die Betragsfunktionen keine Antwort.

Ergänzend gelesen: § 54e Abs 2 bis 4 VBG, §§ 155 bis 173 BDG (über `BDG.UniversitaetsLehrer`).

Personenkreis: Vertragsdozentinnen und Vertragsdozenten an Universitäten (Bund) und jene, die dazu überstellt werden (§ 55 Abs 1 und 1a). Nicht
Beamtinnen und Beamte, nicht Angestellte der Universitäten nach dem Kollektivvertrag, nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 55 Abs 1 Satz 1 VBG:** „Ein Vertragsassistent mit der Lehrbefugnis als Universitätsdozent ist auf Ansuchen und unter Bindung der bisher
  innegehabten Planstelle mit Beginn des auf die Verleihung der Lehrbefugnis als Universitätsdozent folgenden Semesters in die Entlohnungsgruppe
  der Vertragsdozenten zu überstellen, wenn die Lehrbefugnis für seine Verwendung als Vertragsassistent in Betracht kommt.“
* **§ 55 Abs 2 VBG:** „Ein vor der Überstellung allenfalls noch gemäß den §§ 52 oder 52a zeitlich befristetes Dienstverhältnis wird mit dem
  Zeitpunkt der Überstellung zum Vertragsdozenten auf unbestimmte Zeit verlängert.“
* **§ 55 Abs 3 VBG:** „Auf Vertragsdozenten sind die §§ 155 bis 160a, 172, 172a und 172c sowie die Anlage 1 Z 20 des BDG 1979 anzuwenden.“
* **§ 56a Abs 2 VBG:** „Die Dienstzulage (Forschungszulage) gemäß Abs. 1 beträgt 17,45% des Referenzbetrages gemäß § 3 Abs. 4 GehG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, „VBG §55“ am 2. Jänner 2027: 1 Rechtssatz. §§ 55a bis 56e nicht abgefragt. VwGH und VfGH nicht abgefragt, Entscheidungstexte nicht
durchsucht.
* **OGH RS0107192** (9 ObA 85/97h): »Vertragsbedienstete, deren tatsächliche Verwendung als Vertragsassistent ununterbrochen wenigstens vier Jahre
  gedauert hat, haben grundsätzlich Anspruch auf eine Abfertigung.« Alte Rechtslage (§ 52 in der Fassung vor 1996, § 35 alt); die Regel steht
  heute in § 54f (`VertragsassistentenEntgelt`). Nicht gerechnet.

## Spannungen

* Keine aus Rechtsprechung oder Materialien erhoben.

## Befunde

* Die Dienstzulage der Vertragsdozenten hängt am Referenzbetrag, nicht mehr am Gehalt der Dienstklasse V wie bei den Vertragsassistenten (ausgewiesen).

## Annahmen und Lesarten

* § 55 Abs 1: Ein Semester beginnt am 1. Oktober oder am 1. März (§ 52 Abs 1 UG), wie beim Beamtendozenten.
* § 55 Abs 4: „10 bis 14“ erfasst auch die Buchstabenparagrafen dazwischen; ob § 14a noch dazugehört, ist offen.
* § 56a Abs 3 Satz 2: Bei höherem Teilbeschäftigungsausmaß steigt die Zulage im Verhältnis zum halben Ausmaß.
* Der Referenzbetrag ist Eingabe (`GehG.Gehaltsschema` führt ihn bis Juni 2026 und seit 1. Juli 2026). Rundung nennt das Gesetz nicht: die
  Funktionen geben den abgerundeten und den aufgerundeten Cent.
* § 56c: Die Kollegiengeldabgeltung richtet sich nach §§ 51, 51a GehG, die nicht formalisiert sind; ob sie gebührt, ist bei abgehaltenen
  Lehrveranstaltungen offen.

## Nicht modelliert

* @nicht-modelliert p55/abs1/satz2: Die organisationsrechtliche Gruppenzugehörigkeit ändert sich nicht; ohne eigene Rechnung.
* @nicht-modelliert p55/abs5/satz2: Pflicht des Rektors, schriftlich zu verständigen; Verfahrensschritt.

## Mutation

269 von 272 gültigen Mutanten getötet; die Überlebenden vertauschen zwei symmetrische Bedingungen oder ändern das Musterdatum. `vbg_vdoz_monatsentgelt_steigt` ist eine Eigenschaft der Tabelle, die kein Mutant um einen Cent bricht; die Beträge sichert die Spaltensumme.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55 bis 56e VBG (Vertragsdozenten: Überstellung, Entgelt, Zulagen, Vergütung), §§ 170, 172 BDG, OGH RS0107192 | `vbg_vdoz_ueberstellung_beginnt_nie_frueher`, `vbg_vdoz_monatsentgelt_steigt`

namespace AustrianLawLean.VBG.Vertragsdozenten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Vertragsassistenten (Stelle)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf stand2026 Ausmass)

/-! ## Überstellung (§ 55 Abs 1 bis 2 und 5) -/

/-- Wer überstellt werden kann (§ 55 Abs 1 und 1a). -/
inductive Ausgang
  | vertragsassistent
  /-- Vertragslehrer an Universitäten (§ 50). -/
  | vertragslehrerUni
  /-- Vertragsbediensteter des höheren Dienstes in wissenschaftlicher Verwendung. -/
  | wissenschaftlicherDienst
  | andere
  deriving DecidableEq, Repr

/-- Die Lage bei der Überstellung. -/
structure Lage where
  ausgang : Ausgang
  /-- Für Abs 1a: wissenschaftliches und künstlerisches Universitätspersonal (§ 94 Abs 1 Z 4 UG) oder Verwendung wie ein Vertragsassistent. -/
  wissenschaftlichesPersonalOderWieAssistent : Bool
  ansuchen : Bool
  /-- Lehrbefugnis als Universitätsdozent, die für die Verwendung in Betracht kommt. -/
  lehrbefugnisPasst : Bool
  verleihung : Datum
  /-- Das Dienstverhältnis ist noch nach §§ 52 oder 52a befristet. -/
  befristet : Bool

/-- Ergebnis der Überstellung: Beginn und ob das befristete Dienstverhältnis mit ihr unbefristet wird. -/
structure Ueberstellung where
  beginn : Datum
  verlaengertAufUnbestimmteZeit : Bool
  deriving DecidableEq, Repr

/-- § 55 Abs 1, 1a und 2: Überstellung zum Vertragsdozenten. `none`: § 55 ordnet keine an. Beginn mit dem Semester nach der Verleihung.
    @key p55/abs1/satz1 @key p55/abs1a @key p55/abs2 -/
def ueberstellung (l : Lage) : Option Ueberstellung :=
  if l.ausgang = .andere ∨ (l.ausgang ≠ .vertragsassistent ∧ l.wissenschaftlichesPersonalOderWieAssistent = false) then none
  else (AustrianLawLean.BDG.UniversitaetsLehrer.ueberstellungDozentBeginn l.verleihung l.ansuchen l.lehrbefugnisPasst).map
    (fun b => { beginn := b, verlaengertAufUnbestimmteZeit := l.befristet })

def lageMuster : Lage :=
  { ausgang := .vertragsassistent, wissenschaftlichesPersonalOderWieAssistent := false, ansuchen := true, lehrbefugnisPasst := true,
    verleihung := ⟨2027, 5, 10⟩, befristet := true }

example : ueberstellung lageMuster = some { beginn := ⟨2027, 10, 1⟩, verlaengertAufUnbestimmteZeit := true } ∧
    ueberstellung { lageMuster with befristet := false } = some { beginn := ⟨2027, 10, 1⟩, verlaengertAufUnbestimmteZeit := false } ∧
    ueberstellung { lageMuster with ansuchen := false } = none ∧ ueberstellung { lageMuster with lehrbefugnisPasst := false } = none ∧
    ueberstellung { lageMuster with ausgang := .andere, wissenschaftlichesPersonalOderWieAssistent := true } = none ∧
    ueberstellung { lageMuster with ausgang := .vertragslehrerUni } = none ∧
    ueberstellung { lageMuster with ausgang := .vertragslehrerUni, wissenschaftlichesPersonalOderWieAssistent := true } =
      some { beginn := ⟨2027, 10, 1⟩, verlaengertAufUnbestimmteZeit := true } ∧
    ueberstellung { lageMuster with ausgang := .wissenschaftlicherDienst, wissenschaftlichesPersonalOderWieAssistent := true } =
      some { beginn := ⟨2027, 10, 1⟩, verlaengertAufUnbestimmteZeit := true } ∧
    ueberstellung { lageMuster with ausgang := .wissenschaftlicherDienst } = none := by decide +kernel

/-- § 55 Abs 1: Bei Verleihung im Sommer oder Herbst beginnt die Überstellung mit dem 1. Oktober, nie früher als die Verleihung. -/
theorem vbg_vdoz_ueberstellung_beginnt_nie_frueher :
    (ueberstellung { lageMuster with verleihung := ⟨2027, 2, 28⟩ }).map (·.beginn) = some ⟨2027, 3, 1⟩ ∧
    (ueberstellung { lageMuster with verleihung := ⟨2027, 3, 1⟩ }).map (·.beginn) = some ⟨2027, 10, 1⟩ ∧
    (ueberstellung { lageMuster with verleihung := ⟨2027, 10, 1⟩ }).map (·.beginn) = some ⟨2028, 3, 1⟩ := by decide +kernel

/-- § 55 Abs 5: Gilt eine Vertragsassistentin oder ein Vertragsassistent vom 1. Oktober 1997 an als Vertragsdozent? `ablehnung`: Tag, an dem dem
    Rektor schriftlich mitgeteilt wurde, dass die Überleitung nicht gewünscht wird (`none`: nicht mitgeteilt).
    @key p55/abs5/satz1 @key p55/abs5/satz3 -/
def ueberleitung1997 (assistentAm1Oktober1997 lehrbefugnisPasst : Bool) (ablehnung : Option Datum) : Bool :=
  assistentAm1Oktober1997 && lehrbefugnisPasst &&
    (match ablehnung with
     | some d => Datum.lt ⟨1997, 9, 30⟩ d
     | none => true)

example : ueberleitung1997 true true none = true ∧ ueberleitung1997 false true none = false ∧ ueberleitung1997 true false none = false ∧
    ueberleitung1997 true true (some ⟨1997, 9, 30⟩) = false ∧ ueberleitung1997 true true (some ⟨1997, 10, 1⟩) = true := by decide +kernel

/-! ## Anwendbares Recht (§ 55 Abs 3 und 4) -/

/-- § 55 Abs 3: Gilt die Bestimmung des BDG für Vertragsdozenten? Ja: §§ 155 bis 160a, 172, 172a, 172c. Sonst offen. @key p55/abs3 -/
def bdgDozent (s : Stelle) : Wertung :=
  if (155 ≤ s.paragraf && s.paragraf ≤ 160) || (s.paragraf == 172 && (s.buchstabe == 0 || s.buchstabe == 1 || s.buchstabe == 3))
  then .ja else .offen

example : bdgDozent ⟨155, 0, 0, 0⟩ = .ja ∧ bdgDozent ⟨160, 1, 0, 0⟩ = .ja ∧ bdgDozent ⟨172, 0, 0, 0⟩ = .ja ∧ bdgDozent ⟨172, 1, 0, 0⟩ = .ja ∧
    bdgDozent ⟨172, 3, 0, 0⟩ = .ja ∧ bdgDozent ⟨172, 2, 0, 0⟩ = .offen ∧ bdgDozent ⟨154, 0, 0, 0⟩ = .offen ∧
    bdgDozent ⟨165, 0, 0, 0⟩ = .offen ∧ bdgDozent ⟨161, 0, 0, 0⟩ = .offen := by decide

/-- § 55 Abs 4: Bestimmungen des Abschnitts I VBG, die für Vertragsdozenten nicht gelten: §§ 3 Abs 2 und 3, 3b, 4 Abs 4, 4a, 10 bis 14, 20, 22
    Abs 2 bis 4, 27a Abs 1 und 4 bis 8, 27c, 30 Abs 5 und 6, 36. `.offen` für § 14a und weiter (siehe Lesarten).
    @key p55/abs4 -/
def ausgenommenDozent (s : Stelle) : Wertung :=
  let n := s.paragraf
  let b := s.buchstabe
  let a := s.absatz
  if n == 14 && 1 ≤ b then .offen
  else Wertung.ofBool (
    (n == 3 && b == 0 && (a == 2 || a == 3)) || (n == 3 && b == 2) || (n == 4 && b == 0 && a == 4) || (n == 4 && b == 1) ||
    (10 ≤ n && n ≤ 14) || (n == 20 && b == 0) || (n == 22 && b == 0 && 2 ≤ a && a ≤ 4) ||
    (n == 27 && b == 1 && (a == 1 || (4 ≤ a && a ≤ 8))) || (n == 27 && b == 3) ||
    (n == 30 && b == 0 && (a == 5 || a == 6)) || (n == 36 && b == 0))

example : ausgenommenDozent ⟨3, 0, 2, 0⟩ = .ja ∧ ausgenommenDozent ⟨3, 0, 3, 0⟩ = .ja ∧ ausgenommenDozent ⟨3, 0, 1, 0⟩ = .nein ∧
    ausgenommenDozent ⟨3, 2, 0, 0⟩ = .ja ∧ ausgenommenDozent ⟨3, 1, 0, 0⟩ = .nein ∧ ausgenommenDozent ⟨4, 0, 4, 0⟩ = .ja ∧
    ausgenommenDozent ⟨4, 0, 3, 0⟩ = .nein ∧ ausgenommenDozent ⟨4, 1, 0, 0⟩ = .ja ∧ ausgenommenDozent ⟨9, 0, 0, 0⟩ = .nein ∧
    ausgenommenDozent ⟨10, 0, 0, 0⟩ = .ja ∧ ausgenommenDozent ⟨14, 0, 0, 0⟩ = .ja ∧ ausgenommenDozent ⟨14, 1, 0, 0⟩ = .offen ∧
    ausgenommenDozent ⟨15, 0, 0, 0⟩ = .nein ∧ ausgenommenDozent ⟨20, 0, 0, 0⟩ = .ja ∧ ausgenommenDozent ⟨20, 1, 0, 0⟩ = .nein ∧
    ausgenommenDozent ⟨22, 0, 1, 0⟩ = .nein ∧ ausgenommenDozent ⟨22, 0, 2, 0⟩ = .ja ∧ ausgenommenDozent ⟨22, 0, 4, 0⟩ = .ja ∧
    ausgenommenDozent ⟨22, 0, 5, 0⟩ = .nein ∧ ausgenommenDozent ⟨27, 1, 1, 0⟩ = .ja ∧ ausgenommenDozent ⟨27, 1, 2, 0⟩ = .nein ∧
    ausgenommenDozent ⟨27, 1, 3, 0⟩ = .nein ∧ ausgenommenDozent ⟨27, 1, 4, 0⟩ = .ja ∧ ausgenommenDozent ⟨27, 1, 8, 0⟩ = .ja ∧ ausgenommenDozent ⟨27, 1, 9, 0⟩ = .nein ∧
    ausgenommenDozent ⟨27, 3, 0, 0⟩ = .ja ∧ ausgenommenDozent ⟨27, 2, 0, 0⟩ = .nein ∧ ausgenommenDozent ⟨30, 0, 5, 0⟩ = .ja ∧
    ausgenommenDozent ⟨30, 0, 6, 0⟩ = .ja ∧ ausgenommenDozent ⟨30, 0, 4, 0⟩ = .nein ∧ ausgenommenDozent ⟨36, 0, 0, 0⟩ = .ja ∧
    ausgenommenDozent ⟨36, 1, 0, 0⟩ = .nein := by decide

/-! ## Dienstvertrag (§ 55a) -/

/-- § 55a Abs 1: Sind Fachbezeichnung und Universität angeführt? @key p55a/abs1 -/
def angabenVollstaendig (fachbezeichnung universitaet : Bool) : Bool := fachbezeichnung && universitaet

/-- § 55a Abs 2: Funktionsbezeichnung. @key p55a/abs2 -/
def funktionsbezeichnung : String := "Außerordentlicher Universitätsprofessor"

example : angabenVollstaendig true true = true ∧ angabenVollstaendig true false = false ∧ angabenVollstaendig false true = false ∧
    funktionsbezeichnung = "Außerordentlicher Universitätsprofessor" := by decide

/-! ## Monatsentgelt (§ 56) -/

/-- § 56: Monatsentgelt in Cent je Entlohnungsstufe 1 bis 18. -/
def tabelle : List Nat :=
  [375840, 402910, 467140, 493360, 519730, 546550, 572500, 598150, 624860, 651360, 677730, 704950, 737790, 781800, 832100, 869950,
   882440, 920280]

/-- § 56: Monatsentgelt der oder des vollbeschäftigten Vertragsdozenten am Tag `tag`. `none`: andere Stufe, nicht vollbeschäftigt oder vor dem
    1. Juli 2026. @key p56/t1 -/
def monatsentgelt (tag : Datum) (stufe : Nat) (vollbeschaeftigt : Bool) : Option Nat :=
  if Datum.lt tag stand2026 || stufe == 0 || !vollbeschaeftigt then none else tabelle[stufe - 1]?

/-- § 56: Jede Stufe zahlt mehr als die vorige. -/
theorem vbg_vdoz_monatsentgelt_steigt :
    (tabelle.zip tabelle.tail).all (fun p => decide (p.1 < p.2)) = true ∧ tabelle.length = 18 := by decide

/-- Summe der 18 Beträge (aus der Kundmachung nachgerechnet). -/
example : tabelle.sum = 11659440 := by decide

example : monatsentgelt ⟨2027, 1, 1⟩ 1 true = some 375840 ∧ monatsentgelt ⟨2027, 1, 1⟩ 18 true = some 920280 ∧
    monatsentgelt ⟨2027, 1, 1⟩ 19 true = none ∧ monatsentgelt ⟨2027, 1, 1⟩ 0 true = none ∧ monatsentgelt ⟨2027, 1, 1⟩ 5 false = none ∧
    monatsentgelt ⟨2026, 6, 30⟩ 1 true = none ∧ monatsentgelt ⟨2026, 7, 1⟩ 1 true = some 375840 := by decide +kernel

/-! ## Forschungszulage und Aufwandsentschädigung (§§ 56a, 56b) -/

/-- § 56a: Forschungszulage in Cent (abgerundet, aufgerundet) aus dem Referenzbetrag nach § 3 Abs 4 GehG (Eingabe): voll 17,45 %, halb 2,50 %,
    bei höherem Teilausmaß im Verhältnis dazu; unter der Hälfte keine Angabe. @key p56a/abs1/satz1 @key p56a/abs2 @key p56a/abs3/satz1
    @key p56a/abs3/satz2 -/
def forschungszulage (referenzCent : Nat) : Ausmass → Option (Nat × Nat)
  | .voll => some (abUndAuf (referenzCent * 1745) 10000)
  | .teil p => if 50 ≤ p && p < 100 then some (abUndAuf (referenzCent * 250 * p) (10000 * 50)) else none

/-- § 56a Abs 1 und Abs 3 Satz 3: Abgeltung der Mehrleistungen wie bei § 54a. @key p56a/abs1/satz1 @key p56a/abs3/satz3 -/
def abgegolten (voll : Bool) (m : AustrianLawLean.VBG.VertragsassistentenEntgelt.Mehrleistung) : Wertung :=
  AustrianLawLean.VBG.VertragsassistentenEntgelt.abgegolten voll m

example : abgegolten true .zeitlich = .ja ∧ abgegolten false .zeitlich = .offen ∧ abgegolten true .journalOderBereitschaft = .nein ∧
    abgegolten false .mengenmaessig = .ja := by decide

/-- § 56a Abs 1 Satz 2: 71,35 % gelten als Abgeltung für zeitliche Mehrleistungen. @key p56a/abs1/satz2 -/
def zeitlicherAnteil (zulageCent : Nat) : Nat × Nat := AustrianLawLean.VBG.VertragsassistentenEntgelt.zeitlicherAnteil zulageCent

/-- § 56b: Aufwandsentschädigung in Cent (abgerundet, aufgerundet) aus dem Referenzbetrag: 4 % (voll), 2 % (teil).
    @key p56b/t1/satz1 @key p56b/t1/satz2 @key p56b/t1/satz3 -/
def aufwandsentschaedigung (referenzCent : Nat) (voll : Bool) : Nat × Nat :=
  abUndAuf (referenzCent * (if voll then 400 else 200)) 10000

example : forschungszulage 352235 .voll = some (61465, 61466) ∧ forschungszulage 1000000 .voll = some (174500, 174500) ∧
    forschungszulage 1000000 (.teil 50) = some (25000, 25000) ∧ forschungszulage 1000000 (.teil 75) = some (37500, 37500) ∧
    forschungszulage 100001 (.teil 60) = some (3000, 3001) ∧ forschungszulage 1000000 (.teil 49) = none ∧
    forschungszulage 1000000 (.teil 100) = none ∧ forschungszulage 1000000 (.teil 99) = some (49500, 49500) ∧ zeitlicherAnteil 10000 = (7135, 7135) ∧
    aufwandsentschaedigung 1000000 true = (40000, 40000) ∧ aufwandsentschaedigung 1000000 false = (20000, 20000) ∧
    aufwandsentschaedigung 352235 true = (14089, 14090) := by decide

/-! ## Lehrabgeltung (§ 56c) -/

/-- § 56c: Kollegiengeldabgeltung für ein Semester. Ohne Lehrveranstaltungen nicht; mit ihnen nach §§ 51, 51a GehG (nicht formalisiert: offen).
    @key p56c/t1 -/
def kollegiengeld (lehrveranstaltungenImSemester : Bool) : Wertung := if lehrveranstaltungenImSemester then .offen else .nein

example : kollegiengeld true = .offen ∧ kollegiengeld false = .nein := by decide

/-! ## Ärztliche Vergütung (§ 56e) -/

/-- § 56e Abs 1 und 2: Vergütung wie § 54e für Vertragsdozenten an der Medizinischen Universität in ärztlicher oder zahnärztlicher Verwendung;
    `v.aerztlichOderZahnaerztlich` und die übrigen Bedingungen wie dort. @key p56e/abs1/satz1 @key p56e/abs1/satz2 @key p56e/abs1/satz3
    @key p56e/abs2 -/
def verguetung (medizinischeUniversitaet : Bool) (v : AustrianLawLean.VBG.VertragsassistentenEntgelt.Verguetungsfall) : Option (Nat × Nat) :=
  if medizinischeUniversitaet then AustrianLawLean.VBG.VertragsassistentenEntgelt.verguetung v
  else if Datum.lt v.tag stand2026 then none else some (0, 0)

example : verguetung true AustrianLawLean.VBG.VertragsassistentenEntgelt.verguetungsfallMuster = some (55770, 55770) ∧
    verguetung false AustrianLawLean.VBG.VertragsassistentenEntgelt.verguetungsfallMuster = some (0, 0) ∧
    verguetung false { AustrianLawLean.VBG.VertragsassistentenEntgelt.verguetungsfallMuster with tag := ⟨2026, 6, 30⟩ } = none ∧
    verguetung false { AustrianLawLean.VBG.VertragsassistentenEntgelt.verguetungsfallMuster with tag := ⟨2026, 7, 1⟩ } = some (0, 0) := by
  decide +kernel

end AustrianLawLean.VBG.Vertragsdozenten
