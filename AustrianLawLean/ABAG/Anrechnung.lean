import AustrianLawLean.RAPG.Pruefung

/-!
# Ausbildungs- und Berufsprüfungs-Anrechnungsgesetz: Ergänzungsprüfungen und Anrechnung (§§ 5 bis 8, 10, 13, 14 ABAG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 10002801, CC BY 4.0. Dokumentnummern: § 5 `NOR40154406`, § 6 `NOR40094933`, § 7 `NOR40094934`, § 8 `NOR40152980`, § 10 `NOR40094937`, § 13 `NOR40114152`, § 14 `NOR40094941`.

Das Gesetz kennt zwei Ergänzungsprüfungen: die nach einer ausländischen Ausbildung (§§ 3 und 5 bis 7, zweimal wiederholbar) und die nach
einer anderen österreichischen Berufsprüfung (§§ 10 und 14, einmal wiederholbar). Sie sind hier getrennt.

## Geltungsbeginn

* **§ 8 Abs 3** (Valorisierung) wird für Verlautbarungen ab dem 1. Jänner 2014 gerechnet; davor `none` (frühere Fassungen nicht gelesen).
* **§ 13** (Befreiung mit Lehrbefugnis) gilt in dieser Fassung für Anträge auf Zulassung nach dem 30. September 2012 (BGBl. I Nr. 111/2007, Art XVII § 18); davor `none`.
* §§ 5 bis 7, 10 und 14 gelten in dieser Fassung seit 1. Jänner 2008 (§ 5: in der heutigen Fassung seit 1. 9. 2013); ältere Fälle prüft das Modul nicht.
* Der erste Abschnitt (§§ 1 bis 8, also auch §§ 5 bis 7) in der Fassung des BGBl. I Nr. 111/2007 ist auf Studienabschlüsse anzuwenden, wenn der Antrag nach dem 31. August 2009 eingebracht wird (Art XVII § 7); die Funktionen setzen einen solchen Antrag voraus.

## Rechtsprechung

Abgefragt am 29. 12. 2026: `judikatur "ABAG idF 2007/I/111"` (VwGH 1 Treffer, sonst 0). VwGH 30. 6. 2015, Ro 2015/03/0016 (ECLI:AT:VWGH:2015:RO2015030016.J02), stellt für die Fassung des § 12 auf den Antrag auf Zulassung zur Ergänzungsprüfung ab. § 12 (Prüfungsgegenstände) ist nicht modelliert.

## Befunde

* Wer die Ergänzungsprüfung nach einer anderen Berufsprüfung nicht besteht, hat nur eine Wiederholung, wer sie nach einer ausländischen Ausbildung ablegt, hat zwei (`wiederholungen_verschieden`).
* Wer die angestrebte Berufsprüfung nicht bestanden hat und nicht mehr wiederholen darf, kann sie auch nicht über die Anrechnung erreichen (§ 10 Abs 2; `ausgeschoepft_unzulaessig` entfaltet nur die Definition).

## Annahmen und Lesarten

* ‚Nicht vor Rechtskraft‘ (§ 5 Abs 1): am Tag der Rechtskraft selbst offen.
* § 7 Abs 3: die Wartefrist (zwei bis sechs Monate) hindert den Antrag auf Zulassung; Tag des Ablaufs wie bei `RAPG.Pruefung.nachAblauf`.
* § 8 Abs 3: ‚um mehr als 10vH geändert‘ in beide Richtungen; ‚übernächster Monatserster‘ ist der zweite Monatserste nach der Verlautbarung.

## Nicht modelliert

* §§ 1 bis 4 (Gleichwertigkeit ausländischer Studien), § 5 Abs 1 Satz 1 und 3, § 5 Abs 2 bis 5 (Kommissionen, Zuständigkeit nach Staaten), § 6 Abs 1 Satz 2, Abs 2 und 3 (Prüfungssenat), § 7 Abs 1 (auch Satz 2: schriftlicher Teil nur auf Antrag), Abs 2 (Beratung, Mehrheit, Stimme des Vorsitzes, Bekanntgabe, Zeugnis), § 8 Abs 1 und 2, § 9 (nur in `anrechnung` vorausgesetzt), §§ 11, 12 (Katalog der Prüfungsgegenstände), § 13 Abs 1 Satz 1 (Richteramtsprüfung) und Abs 2 (einheitliche Prüfung), § 14 Abs 1, 15 (bestandene Ergänzungsprüfung gilt als bestandene Berufsprüfung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 8, 10, 13, 14 ABAG (Ergänzungsprüfungen, Valorisierung, Anrechnung der Berufsprüfungen) | `wiederholungen_verschieden`, `valorisierung_ueber_zehn`

namespace AustrianLawLean.ABAG.Anrechnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.RAPG.Pruefung (Antritt)

/-! ## Ergänzungsprüfung nach ausländischer Ausbildung (§§ 5 bis 7 ABAG) -/

/-- § 5 Abs 1 Satz 2: der Antrag auf die Ergänzungsprüfung kann nicht vor Rechtskraft der Entscheidung gestellt werden. -/
def antragNachRechtskraft (rechtskraft antrag : Datum) : Wertung :=
  if Datum.lt antrag rechtskraft then .nein else if antrag = rechtskraft then .offen else .ja

/-- § 6 Abs 1: Verständigung mindestens vier Wochen vor Beginn der Ergänzungsprüfung. -/
def rechtzeitigVerstaendigt (verstaendigung beginn : Datum) : Wertung :=
  RAPG.Pruefung.mindestensVorher 28 verstaendigung beginn

/-- § 7 Abs 3: wenigstens zwei und höchstens sechs Monate Wartefrist. -/
def wartefristZulaessig (monate : Nat) : Bool := decide (2 ≤ monate) && decide (monate ≤ 6)

/-- § 7 Abs 3: vor Ablauf der Wartefrist kann die Zulassung nicht erneut beantragt werden. -/
def erneuterAntrag (pruefung : Datum) (monate : Nat) (antrag : Datum) : Wertung :=
  RAPG.Pruefung.nachAblauf (Datum.plusMonate pruefung monate) antrag

/-- § 7 Abs 4: zweimal wiederholbar. `none`, wenn ein Antritt nicht beurteilt wurde (Täuschung oder nicht abgeschlossen): ob er zählt,
    sagen die §§ 5 bis 7 nicht (die Regeln der §§ 10 und 16 RAPG gelten hier nicht). -/
def weitererAntritt (bisher : List Antritt) : Option Bool :=
  if bisher.all (· == .beurteilt) then some (RAPG.Pruefung.nochEinAntritt 3 bisher) else none

example : weitererAntritt [.beurteilt, .nichtAbgeschlossen] = none ∧ weitererAntritt [.taeuschung] = none := by decide

example : antragNachRechtskraft ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .nein ∧ antragNachRechtskraft ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    antragNachRechtskraft ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .ja := by decide
example : rechtzeitigVerstaendigt ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧ rechtzeitigVerstaendigt ⟨2027, 3, 3⟩ ⟨2027, 3, 30⟩ = .nein := by
  decide +kernel
example : wartefristZulaessig 2 = true ∧ wartefristZulaessig 6 = true ∧ wartefristZulaessig 1 = false ∧
    wartefristZulaessig 7 = false := by decide
example : erneuterAntrag ⟨2027, 3, 1⟩ 2 ⟨2027, 4, 30⟩ = .nein ∧ erneuterAntrag ⟨2027, 3, 1⟩ 2 ⟨2027, 6, 1⟩ = .ja := by
  decide +kernel

/-! ## Valorisierung der Gebühren und Vergütungen (§ 8 Abs 3 ABAG) -/

/-- § 8 Abs 3 Satz 1: neu festzusetzen, sobald sich der Index gegenüber der Basis um mehr als 10 vH geändert hat (Indexwerte in
    derselben Einheit, etwa Zehntel). -/
def anpassungNoetig (basis aktuell : Nat) : Bool :=
  decide (basis < 10 * (aktuell - basis)) || decide (basis < 10 * (basis - aktuell))

/-- § 8 Abs 3 Satz 2: auf volle Euro, bis einschließlich 50 Cent ab-, darüber aufgerundet. -/
def rundeEuro (cent : Nat) : Nat := if cent % 100 ≤ 50 then cent / 100 else cent / 100 + 1

/-- § 8 Abs 3 Satz 3: die neuen Beträge gelten ab dem übernächsten Monatsersten nach der Verlautbarung. -/
def giltAb (verlautbarung : Datum) : Option Datum :=
  if Datum.lt verlautbarung ⟨2014, 1, 1⟩ then none
  else some (Datum.plusMonate ⟨verlautbarung.jahr, verlautbarung.monat, 1⟩ 2)

/-- Genau 10 vH sind noch kein Anlass, erst mehr. -/
theorem valorisierung_ueber_zehn (b : Nat) :
    anpassungNoetig (10 * b) (11 * b) = false ∧ (0 < b → anpassungNoetig (10 * b) (11 * b + 1) = true) := by
  have h1 : 11 * b - 10 * b = b := by omega
  have h2 : 10 * b - 11 * b = 0 := by omega
  have h3 : 11 * b + 1 - 10 * b = b + 1 := by omega
  have h4 : 10 * b - (11 * b + 1) = 0 := by omega
  refine ⟨?_, fun _ => ?_⟩
  · simp [anpassungNoetig, h1, h2]
  · simp only [anpassungNoetig, h3, h4, Bool.or_eq_true, decide_eq_true_eq]; omega

example : anpassungNoetig 1000 1100 = false ∧ anpassungNoetig 1000 1101 = true ∧ anpassungNoetig 1000 900 = false ∧
    anpassungNoetig 1000 899 = true := by decide
example : rundeEuro 12350 = 123 ∧ rundeEuro 12351 = 124 ∧ rundeEuro 12300 = 123 := by decide
example : giltAb ⟨2027, 3, 1⟩ = some ⟨2027, 5, 1⟩ ∧ giltAb ⟨2027, 3, 31⟩ = some ⟨2027, 5, 1⟩ ∧
    giltAb ⟨2027, 12, 5⟩ = some ⟨2028, 2, 1⟩ ∧ giltAb ⟨2013, 12, 31⟩ = none := by decide

/-! ## Anrechnung einer anderen Berufsprüfung (§§ 10, 13, 14 ABAG) -/

/-- Was der Antrag auf Anrechnung bewirkt. -/
inductive Anrechnung where
  /-- Nur noch eine mündliche Ergänzungsprüfung über die Gegenstände des § 12. -/
  | muendlicheErgaenzung
  /-- Der Antrag ist unzulässig (§ 10 Abs 2). -/
  | unzulaessig
  /-- Keine Anrechnung: die Voraussetzungen des § 10 Abs 1 fehlen oder sie wurde nicht verlangt. -/
  | keine
  deriving DecidableEq, Repr

/-- § 10: `andereBestanden`: eine andere der drei Berufsprüfungen (Notariats-, Rechtsanwalts-, Richteramtsprüfung) nach den damals
    geltenden Bestimmungen bestanden; `zielNichtBestanden`: die angestrebte Prüfung oder Teilprüfungen davon nicht bestanden;
    `zielAusgeschoepft`: sie darf nicht mehr wiederholt werden. -/
def anrechnung (andereBestanden verlangt zielNichtBestanden zielAusgeschoepft : Bool) : Anrechnung :=
  if !(andereBestanden && verlangt) then .keine
  else if zielNichtBestanden && zielAusgeschoepft then .unzulaessig
  else .muendlicheErgaenzung

/-- Ausgewiesen (Entfaltung von `anrechnung`): wer die angestrebte Prüfung nicht bestanden hat und nicht mehr wiederholen darf, erreicht
    sie nicht durch Anrechnung. -/
theorem ausgeschoepft_unzulaessig : anrechnung true true true true = .unzulaessig := by decide

example : anrechnung true true true false = .muendlicheErgaenzung ∧ anrechnung true true false true = .muendlicheErgaenzung ∧
    anrechnung false true false false = .keine ∧ anrechnung true false false false = .keine := by decide

/-- § 14 Abs 2: die Ergänzungsprüfung nach der Anrechnung darf nur einmal wiederholt werden; im Übrigen gelten die Bestimmungen der
    Berufsprüfung sinngemäß. `none`, wenn ein nach § 10 Abs 3 nicht abgeschlossener Antritt angegeben ist, der Antrag aber unter die
    frühere Fassung fällt (bis 31. 7. 2026). -/
def weitererAntrittNachAnrechnung (antrag : Datum) (bisher : List Antritt) : Option Bool :=
  if !RAPG.Pruefung.neueFassung10 antrag && bisher.contains .nichtAbgeschlossen then none
  else some (RAPG.Pruefung.nochEinAntritt 2 bisher)

example : weitererAntrittNachAnrechnung ⟨2026, 7, 31⟩ [.beurteilt, .nichtAbgeschlossen] = none ∧
    weitererAntrittNachAnrechnung ⟨2026, 8, 1⟩ [.beurteilt, .nichtAbgeschlossen] = some true := by decide

/-- Nach zwei angerechneten Antritten ist die Ergänzungsprüfung nach einer anderen Berufsprüfung ausgeschöpft, die nach
    ausländischer Ausbildung noch nicht. -/
theorem wiederholungen_verschieden :
    weitererAntrittNachAnrechnung ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt] = some false ∧
      weitererAntritt [.beurteilt, .beurteilt] = some true ∧ weitererAntritt [.beurteilt, .beurteilt, .beurteilt] = some false ∧
      weitererAntrittNachAnrechnung ⟨2027, 1, 1⟩ [.beurteilt] = some true := by
  decide

/-- § 13 Abs 1 Satz 2: wer über eine Lehrbefugnis für Strafrecht und Strafprozessrecht verfügt, ist auf Antrag bei der
    Rechtsanwaltsprüfung von den Fächern des § 20 Z 3 und 4 RAPG befreit. Die Liste nennt die Ziffern. `none` für Anträge auf
    Zulassung bis 30. 9. 2012. Bei Wiederholungen zählt der Tag des ersten Antrags (Art XVII § 18). -/
def befreiteZiffern (antragAufZulassung : Datum) (lehrbefugnisStrafrechtUndStPO antragAufBefreiung : Bool) : Option (List Nat) :=
  if Datum.le antragAufZulassung ⟨2012, 9, 30⟩ then none
  else some (if lehrbefugnisStrafrechtUndStPO && antragAufBefreiung then [3, 4] else [])

example : befreiteZiffern ⟨2027, 1, 1⟩ true true = some [3, 4] ∧ befreiteZiffern ⟨2027, 1, 1⟩ true false = some [] ∧
    befreiteZiffern ⟨2027, 1, 1⟩ false true = some [] ∧ befreiteZiffern ⟨2012, 9, 30⟩ true true = none ∧
    befreiteZiffern ⟨2012, 10, 1⟩ true true = some [3, 4] := by decide

end AustrianLawLean.ABAG.Anrechnung
