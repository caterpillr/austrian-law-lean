import AustrianLawLean.VBG.Vertragsdozenten
import AustrianLawLean.VBG.Entlohnung

/-!
# Vertragsprofessorinnen und Vertragsprofessoren an Universitäten: Aufnahme, Entgelt, Abfertigung (§§ 57 bis 58c VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 57 (`NOR40103769`), § 57a (`NOR40047747`), § 58 (`NOR40047748`), § 58a (`NOR40047749`), § 58c (`NOR40047750`).

Ergänzend gelesen: § 84 Abs 1 bis 3 VBG, §§ 155 bis 167 BDG (über `BDG.UniversitaetsLehrer`).

Personenkreis: Vertragsprofessorinnen und Vertragsprofessoren nach Abschnitt IV des VBG (Bund), nicht die Professuren nach Abschnitt IIc (§§ 49f bis
49k), nicht Beamtinnen und Beamte, nicht Professorinnen und Professoren mit Arbeitsvertrag nach dem UG, nicht Landes- und Gemeindebedienstete.

Zitate:
* **§ 57 Abs 1 Satz 3 VBG:** „Das zeitlich befristete Dienstverhältnis ist mit längstens fünf Jahren zu begrenzen, eine einmalige Verlängerung um
  höchstens fünf Jahre ist zulässig.“
* **§ 57 Abs 8 VBG:** „Aufnahmen gemäß Abs. 2 mit Wirksamkeit nach dem 30. September 2001 sind unzulässig.“
* **§ 58 Abs 1 VBG:** „… mit einem Jahresbruttobetrag in einem Rahmen von 43 589,1 € bis 87 178,2 € zu vereinbaren.“
* **§ 58c Abs 1 Satz 1 VBG:** „Abweichend von § 84 Abs. 2 Z 1 gebührt dem Vertragsprofessor eine Abfertigung nach einer ununterbrochenen
  fünfjährigen tatsächlichen Verwendung in dieser Funktion.“
* **§ 58c Abs 2 VBG:** „Keine Abfertigung gebührt, wenn der Vertragsprofessor gleichzeitig in einem anderen Dienstverhältnis mit mindestens halbem
  Beschäftigungsausmaß zu einer inländischen Gebietskörperschaft oder in einem Arbeitsverhältnis mit mindestens halbem Beschäftigungsausmaß zu
  einer Universität steht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, „VBG §57“ am 2. Jänner 2027: 1 Rechtssatz, zum aufgehobenen Abs 4 (OGH RS0120419). „§58“ und „§58c“: je 0. §§ 57a und 58a nicht
abgefragt. VwGH und VfGH nicht abgefragt, Entscheidungstexte nicht durchsucht.

## Spannungen

* Keine aus Rechtsprechung oder Materialien erhoben.

## Befunde

* Befristete Aufnahmen als Vertragsprofessorin oder Vertragsprofessor sind seit dem 1. Oktober 2001 unzulässig
  (`vbg_vprof_keine_neuen_befristeten`).

## Annahmen und Lesarten

* § 57 Abs 1: Die Befristung wird in Monaten gezählt.
* § 57 Abs 7: „5a bis 6c“ erfasst die §§ 5a bis 5d, 6, 6a bis 6c; „10 bis 15“ die §§ 10 bis 15 samt Buchstaben bis 14; ob § 15a dazugehört, ist offen.
* § 58 Abs 5: Der Prozentsatz, um den sich das Gehalt eines Universitätsprofessors seit dem 1. Jänner 2002 erhöht hat, ist Eingabe (in
  Hundertsteln Prozent). Ohne ihn bleibt offen, ob ein Betrag im Rahmen liegt.
* § 58c: Unter fünf Jahren gilt § 84 Abs 2 Z 1 unverändert, auch seine Ausnahme für die Vertretung. Gegenlesart: § 58c Abs 1 verdrängt sie.
* Rundung nennt das Gesetz nicht: die Funktionen geben den abgerundeten und den aufgerundeten Cent.

## Nicht modelliert

* @nicht-modelliert p57/abs1/satz1: Funktionsbeschreibung (Aufgabe eines Universitätsprofessors nach § 97 UG) ohne eigene Rechtsfolge.
* @nicht-modelliert p57/abs4, p58/abs6: Aufgehoben (BGBl. I Nr. 119/2002).
* @nicht-modelliert p58a/t1: Kollegiengeldabgeltung nach §§ 51, 51a GehG wie § 56c; gerechnet in `Vertragsdozenten.kollegiengeld`.

## Mutation

277 von 279 Mutanten getötet; die Überlebenden vertauschen die zwei Angaben des § 57a (symmetrisch) oder ändern den Musterwert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57 bis 58c VBG (Vertragsprofessoren: Aufnahme, Entgelt, Abfertigung) | `vbg_vprof_keine_neuen_befristeten`, `vbg_vprof_abfertigung_fuenf_jahre`

namespace AustrianLawLean.VBG.Vertragsprofessoren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Vertragsassistenten (Stelle)
open AustrianLawLean.VBG.VertragsassistentenEntgelt (abUndAuf)

/-! ## Aufnahme (§ 57) -/

/-- § 57 Abs 1 Satz 3: Befristung höchstens 60 Monate, höchstens eine Verlängerung um höchstens 60 Monate. `verlaengerungen`: Dauer jeder
    Verlängerung in Monaten. @key p57/abs1/satz2 @key p57/abs1/satz3 -/
def befristungZulaessig (ersteMonate : Nat) (verlaengerungen : List Nat) : Bool :=
  decide (ersteMonate ≤ 60) && decide (verlaengerungen.length ≤ 1) && verlaengerungen.all (fun m => decide (m ≤ 60))

example : befristungZulaessig 60 [] = true ∧ befristungZulaessig 61 [] = false ∧ befristungZulaessig 60 [60] = true ∧
    befristungZulaessig 60 [61] = false ∧ befristungZulaessig 12 [12, 12] = false := by decide

/-- Fälle des § 57 Abs 2 für ein befristetes Dienstverhältnis. -/
inductive Befristungsfall
  /-- Z 1: Ersatzkraft für einen unter Entfall der Bezüge beurlaubten oder freigestellten Universitätsprofessor. -/
  | ersatzkraft
  /-- Z 2: teilbeschäftigt. -/
  | teilbeschaeftigt
  /-- Z 3: nur vorübergehende Verwendung geboten. -/
  | voruebergehend
  /-- Z 4: Personalkosten aus Mitteln der Teilrechtsfähigkeit ersetzt. -/
  | drittmittel
  /-- Z 5: Fälle des § 76 Abs 2 Z 4 KUOG. -/
  | kuog
  deriving DecidableEq, Repr

/-- § 57 Abs 2 und 8: Ist eine befristete Aufnahme zulässig? Nach dem 30. September 2001 nie, ohne Fall des Abs 2 nicht; sonst offen („darf“).
    @key p57/abs2/satz1 @key p57/abs2/z1 @key p57/abs2/z2 @key p57/abs2/z3 @key p57/abs2/z4 @key p57/abs2/z5 @key p57/abs8 -/
def befristeteAufnahme (wirksamkeit : Datum) (fall : Option Befristungsfall) : Wertung :=
  if Datum.lt ⟨2001, 9, 30⟩ wirksamkeit then .nein
  else match fall with
    | none => .nein
    | some .ersatzkraft | some .teilbeschaeftigt | some .voruebergehend | some .drittmittel | some .kuog => .offen

/-- § 57 Abs 8: Keine neue befristete Aufnahme seit dem 1. Oktober 2001, in keinem der Fälle. -/
theorem vbg_vprof_keine_neuen_befristeten (w : Datum) (f : Option Befristungsfall) (h : Datum.lt ⟨2001, 9, 30⟩ w = true) :
    befristeteAufnahme w f = .nein := by
  simp [befristeteAufnahme, h]

example : befristeteAufnahme ⟨2001, 9, 30⟩ (some .ersatzkraft) = .offen ∧ befristeteAufnahme ⟨2001, 9, 30⟩ (some .kuog) = .offen ∧
    befristeteAufnahme ⟨2001, 9, 30⟩ (some .teilbeschaeftigt) = .offen ∧ befristeteAufnahme ⟨2001, 9, 30⟩ (some .voruebergehend) = .offen ∧
    befristeteAufnahme ⟨2001, 9, 30⟩ (some .drittmittel) = .offen ∧ befristeteAufnahme ⟨2001, 9, 30⟩ none = .nein ∧
    befristeteAufnahme ⟨2001, 10, 1⟩ (some .ersatzkraft) = .nein := by decide

/-- § 57 Abs 3: Unbefristet ist das Dienstverhältnis in den Fällen des § 76 Abs 2 Z 4 KUOG, wenn die Bestellung zum Gastprofessor ohne zeitliche
    Begrenzung erfolgte; sonst sagt der Absatz nichts. @key p57/abs3 -/
def unbefristetKraftGesetzes (fall76Abs2Z4 bestellungOhneBegrenzung : Bool) : Wertung :=
  if fall76Abs2Z4 && bestellungOhneBegrenzung then .ja else .offen

/-- § 57 Abs 5: Aufnahme ohne österreichische oder gleichgestellte (§ 3 Abs 1 Z 1 lit b) Staatsangehörigkeit nur mit Zustimmung der
    Bundesministerin oder des Bundesministers. @key p57/abs5 -/
def aufnahmeStaatsangehoerigkeit (passendeStaatsangehoerigkeit zustimmung : Bool) : Wertung :=
  if passendeStaatsangehoerigkeit || zustimmung then .offen else .nein

example : unbefristetKraftGesetzes true true = .ja ∧ unbefristetKraftGesetzes true false = .offen ∧ unbefristetKraftGesetzes false true = .offen ∧
    aufnahmeStaatsangehoerigkeit true false = .offen ∧ aufnahmeStaatsangehoerigkeit false true = .offen ∧
    aufnahmeStaatsangehoerigkeit false false = .nein := by decide

/-! ## Anwendbares Recht (§ 57 Abs 6 und 7) -/

/-- § 57 Abs 6: Gilt die Bestimmung des BDG für Vertragsprofessoren? Ja: §§ 155 bis 160a, 165, 167. Sonst offen. @key p57/abs6 -/
def bdgProfessor (s : Stelle) : Wertung :=
  if (155 ≤ s.paragraf && s.paragraf ≤ 160) || ((s.paragraf == 165 || s.paragraf == 167) && s.buchstabe == 0) then .ja else .offen

example : bdgProfessor ⟨155, 0, 0, 0⟩ = .ja ∧ bdgProfessor ⟨160, 1, 0, 0⟩ = .ja ∧ bdgProfessor ⟨165, 0, 0, 0⟩ = .ja ∧
    bdgProfessor ⟨167, 0, 0, 0⟩ = .ja ∧ bdgProfessor ⟨165, 1, 0, 0⟩ = .offen ∧ bdgProfessor ⟨166, 0, 0, 0⟩ = .offen ∧
    bdgProfessor ⟨154, 0, 0, 0⟩ = .offen ∧ bdgProfessor ⟨161, 0, 0, 0⟩ = .offen := by decide

/-- § 57 Abs 7: Bestimmungen des Abschnitts I VBG, die für Vertragsprofessoren nicht gelten: §§ 3 Abs 2 und 3, 3b, 4 Abs 4, 4a, 5a bis 6c, 10 bis
    15, 19, 20, 22 Abs 2 bis 4, 22a, 26, 27a Abs 1 und 4 bis 8, 27c, 28b, 30 Abs 5 und 6, 36. `.offen` für § 15a. @key p57/abs7 -/
def ausgenommenProfessor (s : Stelle) : Wertung :=
  let n := s.paragraf
  let b := s.buchstabe
  let a := s.absatz
  if n == 15 && 1 ≤ b then .offen
  else Wertung.ofBool (
    (n == 3 && b == 0 && (a == 2 || a == 3)) || (n == 3 && b == 2) || (n == 4 && b == 0 && a == 4) || (n == 4 && b == 1) ||
    (n == 5 && 1 ≤ b) || (n == 6 && b ≤ 3) || (10 ≤ n && n ≤ 15) || ((n == 19 || n == 20 || n == 26 || n == 36) && b == 0) ||
    (n == 22 && b == 0 && 2 ≤ a && a ≤ 4) || (n == 22 && b == 1) ||
    (n == 27 && b == 1 && (a == 1 || (4 ≤ a && a ≤ 8))) || (n == 27 && b == 3) || (n == 28 && b == 2) ||
    (n == 30 && b == 0 && (a == 5 || a == 6)))

example : ausgenommenProfessor ⟨3, 0, 2, 0⟩ = .ja ∧ ausgenommenProfessor ⟨3, 0, 3, 0⟩ = .ja ∧ ausgenommenProfessor ⟨3, 0, 1, 0⟩ = .nein ∧
    ausgenommenProfessor ⟨3, 2, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨4, 0, 4, 0⟩ = .ja ∧ ausgenommenProfessor ⟨4, 1, 0, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨4, 0, 3, 0⟩ = .nein ∧ ausgenommenProfessor ⟨5, 0, 0, 0⟩ = .nein ∧ ausgenommenProfessor ⟨5, 1, 0, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨5, 4, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨6, 0, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨6, 3, 0, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨6, 4, 0, 0⟩ = .nein ∧ ausgenommenProfessor ⟨7, 0, 0, 0⟩ = .nein ∧ ausgenommenProfessor ⟨9, 0, 0, 0⟩ = .nein ∧
    ausgenommenProfessor ⟨10, 0, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨15, 0, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨15, 1, 0, 0⟩ = .offen ∧
    ausgenommenProfessor ⟨16, 0, 0, 0⟩ = .nein ∧ ausgenommenProfessor ⟨19, 0, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨20, 0, 0, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨22, 0, 1, 0⟩ = .nein ∧ ausgenommenProfessor ⟨22, 0, 2, 0⟩ = .ja ∧ ausgenommenProfessor ⟨22, 0, 4, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨22, 0, 5, 0⟩ = .nein ∧ ausgenommenProfessor ⟨22, 1, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨26, 0, 0, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨27, 1, 1, 0⟩ = .ja ∧ ausgenommenProfessor ⟨27, 1, 3, 0⟩ = .nein ∧ ausgenommenProfessor ⟨27, 1, 8, 0⟩ = .ja ∧ ausgenommenProfessor ⟨27, 1, 4, 0⟩ = .ja ∧ ausgenommenProfessor ⟨30, 0, 6, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨27, 1, 9, 0⟩ = .nein ∧ ausgenommenProfessor ⟨27, 3, 0, 0⟩ = .ja ∧ ausgenommenProfessor ⟨28, 2, 0, 0⟩ = .ja ∧
    ausgenommenProfessor ⟨28, 0, 0, 0⟩ = .nein ∧ ausgenommenProfessor ⟨30, 0, 5, 0⟩ = .ja ∧ ausgenommenProfessor ⟨30, 0, 4, 0⟩ = .nein ∧
    ausgenommenProfessor ⟨36, 0, 0, 0⟩ = .ja := by decide

/-! ## Dienstvertrag (§ 57a) -/

/-- § 57a Abs 1: Sind Fachbezeichnung und Universität angeführt? @key p57a/abs1 -/
def angabenVollstaendig (fachbezeichnung universitaet : Bool) : Bool :=
  AustrianLawLean.VBG.Vertragsdozenten.angabenVollstaendig fachbezeichnung universitaet

/-- § 57a Abs 2: Funktionsbezeichnung. @key p57a/abs2 -/
def funktionsbezeichnung : String := "Universitätsprofessor"

example : angabenVollstaendig true true = true ∧ angabenVollstaendig true false = false ∧ funktionsbezeichnung = "Universitätsprofessor" := by decide

/-! ## Entgelt (§ 58) -/

/-- § 58 Abs 1 und 5: Liegt ein Jahresbruttobetrag (Cent) im Rahmen? `erhoehung`: Erhöhung seit dem 1. Jänner 2002 in Hundertsteln Prozent
    (`none`: nicht bekannt). @key p58/abs1 @key p58/abs5 -/
def imRahmen (betragCent : Nat) (erhoehung : Option Nat) : Wertung :=
  match erhoehung with
  | none => .offen
  | some p => Wertung.ofBool (4358910 * (10000 + p) ≤ betragCent * 10000 && betragCent * 10000 ≤ 8717820 * (10000 + p))

/-- § 58 Abs 5: Der vereinbarte Jahresbruttobetrag nach der Erhöhung in Cent (abgerundet, aufgerundet). @key p58/abs5 -/
def jahresbetragErhoeht (betragCent erhoehung : Nat) : Nat × Nat := abUndAuf (betragCent * (10000 + erhoehung)) 10000

/-- § 58 Abs 2 (mit § 21): Anteil bei Teilbeschäftigung in Cent, `teil` von `voll` (gleiche Einheit), kaufmännisch gerundet. @key p58/abs2 -/
def teilentgelt (jahresCent teil voll : Nat) : Nat := AustrianLawLean.VBG.Entlohnung.teilentgelt jahresCent teil voll

/-- § 58 Abs 3: Nur während eines Teiles des Jahres verwendet: anteilig, `teil` von `ganz` (etwa Tage oder Monate). @key p58/abs3 -/
def anteilig (jahresCent teil ganz : Nat) : Nat × Nat := abUndAuf (jahresCent * teil) ganz

/-- § 58 Abs 4: Das Jahresentgelt in 14 gleiche Teile: zwölf Monatsentgelte und zwei Sonderzahlungen (Cent, abgerundet und aufgerundet).
    @key p58/abs4 -/
def vierzehntel (jahresCent : Nat) : Nat × Nat := abUndAuf jahresCent 14

example : imRahmen 4358910 (some 0) = .ja ∧ imRahmen 4358909 (some 0) = .nein ∧ imRahmen 8717820 (some 0) = .ja ∧
    imRahmen 8717821 (some 0) = .nein ∧ imRahmen 8717821 (some 1) = .ja ∧ imRahmen 4358910 (some 1) = .nein ∧
    imRahmen 5000000 none = .offen ∧ jahresbetragErhoeht 5000000 1000 = (5500000, 5500000) ∧ jahresbetragErhoeht 5000001 1000 = (5500001, 5500002) ∧
    teilentgelt 6000000 20 40 = 3000000 ∧ anteilig 6000000 3 12 = (1500000, 1500000) ∧ anteilig 1000000 1 3 = (333333, 333334) ∧
    vierzehntel 5600000 = (400000, 400000) ∧ vierzehntel 5600001 = (400000, 400001) := by decide

/-! ## Abfertigung (§ 58c) -/

/-- Das Dienstverhältnis einer Vertragsprofessur, das durch Zeitablauf endet. -/
structure Professurzeit where
  /-- ununterbrochene tatsächliche Verwendung in dieser Funktion in Monaten, ohne die einzurechnenden Zeiten. -/
  verwendungMonate : Nat
  /-- Freistellung nach § 160 BDG, Beschäftigungsverbot nach dem MSchG und Karenz nach MSchG oder VKG in Monaten. -/
  einzurechnendeMonate : Nat
  /-- zugleich in einem Dienstverhältnis zu einer inländischen Gebietskörperschaft oder Arbeitsverhältnis zu einer Universität mit mindestens
      halbem Ausmaß. -/
  zweitesDienstverhaeltnisHalb : Bool
  /-- Das Dienstverhältnis diente zu Vertretungszwecken. -/
  vertretung : Bool

/-- § 58c Abs 1 und 2 mit § 84 Abs 2 Z 1: Was folgt beim Zeitablauf? -/
inductive Abfertigung
  /-- Keine Abfertigung (Abs 2 oder Zeitablauf ohne die fünf Jahre). -/
  | keine
  /-- Der Zeitablauf schließt die Abfertigung nicht aus; die übrigen Voraussetzungen des § 84 sind nicht geprüft. -/
  | zeitablaufUnschaedlich
  deriving DecidableEq, Repr

/-- § 58c Abs 1 und 2: Zählen die fünf Jahre (60 Monate, samt Freistellung, Beschäftigungsverbot und Karenz) oder dient das Dienstverhältnis der
    Vertretung, schadet der Zeitablauf nicht; ein zweites Dienstverhältnis ab halbem Ausmaß schließt jede Abfertigung aus.
    @key p58c/abs1/satz1 @key p58c/abs1/satz2 @key p58c/abs2 -/
def abfertigungZeitablauf (p : Professurzeit) : Abfertigung :=
  if p.zweitesDienstverhaeltnisHalb then .keine
  else if 60 ≤ p.verwendungMonate + p.einzurechnendeMonate || p.vertretung then .zeitablaufUnschaedlich
  else .keine

def professurMuster : Professurzeit :=
  { verwendungMonate := 60, einzurechnendeMonate := 0, zweitesDienstverhaeltnisHalb := false, vertretung := false }

/-- § 58c Abs 1: Nach 60 Monaten ohne zweites Dienstverhältnis schadet der Zeitablauf nie. -/
theorem vbg_vprof_abfertigung_fuenf_jahre (v e : Nat) (vertr : Bool) (h : 60 ≤ v + e) :
    abfertigungZeitablauf ⟨v, e, false, vertr⟩ = .zeitablaufUnschaedlich := by
  have h1 : decide (60 ≤ v + e) = true := decide_eq_true h
  simp [abfertigungZeitablauf, h1]

example : abfertigungZeitablauf professurMuster = .zeitablaufUnschaedlich ∧
    abfertigungZeitablauf { professurMuster with verwendungMonate := 59 } = .keine ∧
    abfertigungZeitablauf { professurMuster with verwendungMonate := 50, einzurechnendeMonate := 10 } = .zeitablaufUnschaedlich ∧
    abfertigungZeitablauf { professurMuster with verwendungMonate := 49, einzurechnendeMonate := 10 } = .keine ∧
    abfertigungZeitablauf { professurMuster with verwendungMonate := 12, vertretung := true } = .zeitablaufUnschaedlich ∧
    abfertigungZeitablauf { professurMuster with zweitesDienstverhaeltnisHalb := true } = .keine ∧
    abfertigungZeitablauf { professurMuster with vertretung := true, zweitesDienstverhaeltnisHalb := true } = .keine ∧
    abfertigungZeitablauf ⟨60, 0, false, false⟩ = .zeitablaufUnschaedlich := by decide

/-- § 58c Abs 3: Vereinbarung über die Abfertigung bei einverständlicher Lösung: nicht bei Abs 2; sonst nur nach den Voraussetzungen des § 84
    Abs 3 und bei wenigstens drei Jahren Dienstverhältnis. Sind sie erfüllt, folgt noch keine Vereinbarung (offen). @key p58c/abs3 -/
def vereinbarungZulaessig (abs2 voraussetzungenNach84Abs3 : Bool) (dienstverhaeltnisMonate : Nat) : Wertung :=
  if !abs2 && voraussetzungenNach84Abs3 && decide (36 ≤ dienstverhaeltnisMonate) then .offen else .nein

example : vereinbarungZulaessig false true 36 = .offen ∧ vereinbarungZulaessig false true 35 = .nein ∧ vereinbarungZulaessig false false 40 = .nein ∧
    vereinbarungZulaessig true true 40 = .nein := by decide

end AustrianLawLean.VBG.Vertragsprofessoren
