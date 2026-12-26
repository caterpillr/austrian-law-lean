import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beginn, Ende und Insolvenz (§§ 7, 9, 13, 14, 15 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 7 (`NOR12026421`), § 9 (`NOR12026423`), § 13 (`NOR12026427`), § 14 (`NOR40119966`), § 15 (`NOR12026429`).

* **Von Mittag bis Mittag:** Eine Versicherung für Tage, Wochen, Monate oder Jahre beginnt am Mittag und endet am Mittag des letzten Tages. Das kann im Vertrag anders stehen.
* **Ein Jahr ist die übliche Versicherungsperiode,** auch wenn man in Raten zahlt.
* **Geht der Versicherer in Konkurs,** endet der Vertrag nach einem Monat. Lebensversicherungen enden sofort.
* **Geht der Kunde in Konkurs,** darf der Versicherer nur kündigen, wenn das im Vertrag steht, und nur mit einem Monat Frist. Ob das neben der Insolvenzordnung noch hält, ist seit 2010 unklar.
* **Geld für unpfändbare Dinge** bekommt nur, wer Ersatz dafür geliefert hat.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 7, 9, 13, 14, 15 (Justiz), dazu Suche in den Entscheidungstexten. Zu § 13 nichts gefunden, auch nicht im Text.

* **OGH RS0080245** (`ECLI:AT:OGH0002:1978:RS0080245`): Zahlt man die Jahresprämie in Raten, »so beträgt die Versicherungsperiode ein Jahr«. **OGH RS0080239** (`ECLI:AT:OGH0002:1966:RS0080239`): Auch ein anderer Zeitpunkt für die Abrechnung verschiebt die Periode nicht.
* **OLG Innsbruck 23 Rs 6/23p** (`ECLI:AT:OLG0819:2023:0230RS00006.23P.0425.000`) berichtet, dass nach einer Ansicht § 7 die Dauer einer Leistung regelt und keine Frist; ein Wochenende am Ende verlängert den Schutz dann nicht.
* **OGH RS0064477** (`ECLI:AT:OGH0002:1985:RS0064477`): Hat der Insolvenzverwalter noch nicht gewählt, ob er den Versicherungsvertrag erfüllt oder zurücktritt, bleibt ihm diese Wahl.
* **OGH 7 Ob 21/11f** (9. März 2011, Kreditversicherung, altes Insolvenzrecht): § 14 gilt dort wegen § 187 nicht. Eine Klausel, nach der der Vertrag mit dem Konkurs des Kunden von selbst endet, war trotzdem sittenwidrig (§ 879 ABGB).

## Befunde

* **Am ersten Vormittag gibt es noch keinen Schutz** (`versvg_mittag`), am letzten Vormittag schon.
* **Konkurs des Versicherers: ein Monat Zeit** (`versvg_konkurs_versicherer`), um sich anders zu versichern. In der Lebensversicherung gar keine.
* **Eine Kündigung von einem Tag auf den anderen kann der Vertrag nicht vorsehen** (`versvg_insolvenz_kunde`).
* **Wer dem Kunden den zerstörten Herd ersetzt, bekommt das Geld,** die Bank nicht (`versvg_unpfaendbar`).

## Auslegung

* **§ 7** gilt nur, wenn der Vertrag nichts anderes sagt; § 15a nennt ihn nicht. Nennt der Vertrag eigene Uhrzeiten oder einen eigenen ersten Tag, wie oft bei einer Reiseversicherung, gilt das (`eigeneRegel`, kein Ergebnis). Ein „mehrere Monate“ umfassender Zeitraum ist auch ein Jahr. Mittag ist 12 Uhr.
* **§ 9:** Ist die Prämie für mehr als ein Jahr berechnet, etwa als Einmalprämie, bleibt es bei einem Jahr.
* **§ 13:** Der Monat läuft von selbst ab; ein Wochenende am Ende verlängert ihn nicht. Nach § 311 VAG 2016 (`NOR40169233`) erlöschen Lebensversicherungen und verwandte Zweige (Anlage A Z 19 bis 22) schon mit der Eröffnung. Für Konkurse vor 2016 ist das Aufsichtsrecht hier nicht gelesen: dort `offen`.
* **§ 14 und § 25b Abs 2 IO:** § 25b Abs 2 IO verbietet Klauseln, die einen Vertrag wegen der Insolvenz auflösen (`IO.Vertragserfuellung`). § 14 erlaubt eine Kündigung und wurde 2010 an die neuen Begriffe angepasst, aber nicht gestrichen. Welche Regel vorgeht, hat keine gefundene Entscheidung geklärt: seit Juli 2010 `offen`. Bei der Zwangsverwaltung stellt sich die Frage nicht.
* **§ 14 mit § 15a:** Weniger als ein Monat Frist ist zum Nachteil des Kunden und hilft dem Versicherer nicht. Mehr ist erlaubt.
* **§ 15:** Schon das Gesetz macht die Forderung so unpfändbar wie die Sache selbst. Welche Sachen das sind, sagt die Exekutionsordnung.

## Zeitlicher Bereich

§§ 7, 9, 13 und 15 gelten unverändert seit dem 6. April 1959. § 14 spricht seit 1. August 2010 vom Insolvenzverfahren, davor vom Konkurs und Ausgleich (`NOR12026428`). Für ältere Fälle gibt es kein Ergebnis.

## Nicht modelliert

* § 13 Satz 1, zweiter Teil: Bis zum Ende muss auch die Konkursmasse den Vertrag gelten lassen.
* Sonstige Kündigungsrechte (§ 8, § 96: `VersVG.Beendigung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 9, 13, 14, 15 VersVG (Haftung von Mittag bis Mittag, Versicherungsperiode, Konkurs des Versicherers, Insolvenz des Kunden, unpfändbare Sachen), OGH RS0080245, 7 Ob 21/11f | `versvg_mittag`, `versvg_periode`, `versvg_konkurs_versicherer`, `versvg_insolvenz_kunde`, `versvg_unpfaendbar`

namespace AustrianLawLean.VersVG.Dauer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Mittag und Periode (§§ 7, 9) -/

/-- **§ 7:** Besteht am Tag `tag` zur Uhrzeit `stunde` (0 bis 23) Schutz? `letzter`: letzter Tag der Dauer. `none`: Der Vertrag bestimmt den Beginn oder das Ende selbst (`eigeneRegel`), etwa mit einem späteren ersten Tag oder mit Uhrzeiten, oder er ist älter als das Gesetz.
    * @key p7/t1/satz1
    * @key p7/t1/satz2 -/
def geschuetzt (eigeneRegel : Bool) (abschluss letzter tag : Datum) (stunde : Nat) : Option Bool :=
  if eigeneRegel || Datum.lt abschluss ⟨1959, 4, 6⟩ then none
  else some ((Datum.lt abschluss tag || (tag = abschluss && 12 ≤ stunde)) && (Datum.lt tag letzter || (tag = letzter && stunde < 12)))

/-- **§ 9:** Länge der Versicherungsperiode in Monaten. `praemieFuer`: Für wie viele Monate die Prämie berechnet ist. `nurRaten`: Es ist eine Jahresprämie, die in Raten gezahlt wird.
    * @key p9 -/
def periodeMonate (praemieFuer : Nat) (nurRaten : Bool) : Nat := if nurRaten then 12 else min praemieFuer 12

/-! ## Insolvenz (§§ 13, 14) -/

/-- **§ 13 mit § 311 VAG 2016:** Besteht der Vertrag am Tag `tag` noch, wenn am Tag `konkurs` der Konkurs des Versicherers eröffnet wurde? `leben`: Lebensversicherung oder verwandter Zweig (Anlage A Z 19 bis 22 VAG 2016). Vor dem 6. April 1959: kein Ergebnis.
    * @key p13/t1/satz1
    * @key p13/t1/satz2 -/
def bestehtNoch (konkurs : Datum) (leben : Bool) (tag : Datum) : Option Wertung :=
  if Datum.lt konkurs ⟨1959, 4, 6⟩ then none
  else
    let imMonat := Datum.le tag (konkurs.plusMonate 1)
    some (if Datum.lt tag konkurs then .ja
      else if !imMonat then .nein
      else if !leben then .ja
      else if Datum.lt konkurs ⟨2016, 1, 1⟩ then .offen
      else if tag = konkurs then .offen
      else .nein)

/-- Weshalb der Versicherer nach dem Vertrag kündigen darf. -/
inductive Anlass where
  /-- Insolvenzverfahren über das Vermögen des Kunden. -/
  | insolvenz
  /-- Zwangsverwaltung der versicherten Liegenschaft. -/
  | zwangsverwaltung
  deriving DecidableEq, Repr

/-- Was der Vertrag für diesen Fall vorsieht. -/
inductive Folge where
  /-- Nichts. -/
  | nichts
  /-- Kündigung mit einer Frist von so vielen Monaten; 0: sofort. -/
  | kuendigung (monate : Nat)
  /-- Der Vertrag endet von selbst. -/
  | endetVonSelbst
  deriving DecidableEq, Repr

/-- **§ 14 mit § 15a Abs 1:** Kann sich der Versicherer auf die Klausel berufen? `eroeffnet`: Tag, an dem das Verfahren eröffnet oder die Zwangsverwaltung bewilligt wurde. Vor dem 6. April 1959: kein Ergebnis. Zweige nach § 187 sind nicht gemeint.
    * @key p14/abs1
    * @key p14/abs2
    * @key p15a/abs1 -/
def klauselHilft (eroeffnet : Datum) (a : Anlass) (f : Folge) : Option Wertung :=
  if Datum.lt eroeffnet ⟨1959, 4, 6⟩ then none
  else some (match f with
    | .nichts | .endetVonSelbst => .nein
    | .kuendigung m =>
      if m = 0 then .nein
      else if a = .insolvenz && Datum.le ⟨2010, 7, 1⟩ eroeffnet then .offen
      else .ja)

/-! ## Unpfändbare Sachen (§ 15) -/

/-- Wer das Geld aus der Versicherung haben will. -/
inductive Glaeubiger where
  /-- Er hat dem Kunden Ersatz für die zerstörte oder beschädigte Sache geliefert. -/
  | ersatzlieferant
  /-- Jemand anderer, etwa eine Bank. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 15:** Verbietet es § 15, dass dieser Gläubiger die Forderung aus der Versicherung durch Abtretung oder Pfändung bekommt? `unpfaendbar`: Versichert war eine Sache, die man nicht pfänden darf. `nein` heißt nur: § 15 steht nicht im Weg; andere Schranken prüft die Funktion nicht.
    * @key p15/t1/satz1
    * @key p15/t1/satz2 -/
def sperreNach15 (unpfaendbar : Wertung) : Glaeubiger → Wertung
  | .ersatzlieferant => .nein
  | .anderer => unpfaendbar

/-! ## Sätze -/

/-- **Versicherung abgeschlossen am 3. August 2026, Dauer bis 10. August:** Schutz ab 12 Uhr am Tag des Abschlusses, bis 12 Uhr am letzten Tag. Bei einem Jahresvertrag ist es genauso. Bestimmt der Vertrag selbst einen späteren Beginn, etwa bei einer Reise, gibt es hier kein Ergebnis. -/
theorem versvg_mittag :
    let a : Datum := ⟨2026, 8, 3⟩; let e : Datum := ⟨2026, 8, 10⟩
    geschuetzt false a e a 11 = some false ∧ geschuetzt false a e a 12 = some true ∧
    geschuetzt false a e ⟨2026, 8, 6⟩ 3 = some true ∧
    geschuetzt false a e e 11 = some true ∧ geschuetzt false a e e 12 = some false ∧
    geschuetzt false a e ⟨2026, 8, 2⟩ 15 = some false ∧ geschuetzt false a e ⟨2026, 8, 11⟩ 9 = some false ∧
    geschuetzt true a e e 11 = none ∧
    geschuetzt false a ⟨2027, 8, 3⟩ ⟨2027, 8, 3⟩ 11 = some true ∧ geschuetzt false a ⟨2027, 8, 3⟩ ⟨2027, 8, 3⟩ 12 = some false ∧
    geschuetzt false ⟨1959, 4, 6⟩ ⟨1959, 5, 6⟩ ⟨1959, 4, 7⟩ 1 = some true ∧
    geschuetzt false ⟨1959, 4, 5⟩ ⟨1959, 5, 6⟩ ⟨1959, 4, 7⟩ 1 = none := by
  decide

/-- **Raten ändern nichts:** Die Periode bleibt ein Jahr. Ist die Prämie selbst nur für einen Monat berechnet, ist es ein Monat. -/
theorem versvg_periode :
    periodeMonate 1 true = 12 ∧ periodeMonate 1 false = 1 ∧ periodeMonate 12 false = 12 ∧ periodeMonate 120 false = 12 := by decide

/-- **Konkurs des Versicherers am 2. März 2026: Schutz bis 2. April.** Die Lebensversicherung ist am Tag danach zu Ende, für Konkurse vor 2016 bleibt das offen. -/
theorem versvg_konkurs_versicherer :
    let k : Datum := ⟨2026, 3, 2⟩
    bestehtNoch k false ⟨2026, 3, 1⟩ = some .ja ∧ bestehtNoch k false ⟨2026, 4, 2⟩ = some .ja ∧
    bestehtNoch k false ⟨2026, 4, 3⟩ = some .nein ∧
    bestehtNoch k true ⟨2026, 3, 1⟩ = some .ja ∧ bestehtNoch k true k = some .offen ∧ bestehtNoch k true ⟨2026, 3, 3⟩ = some .nein ∧
    bestehtNoch ⟨2016, 1, 1⟩ true ⟨2016, 1, 5⟩ = some .nein ∧ bestehtNoch ⟨2015, 12, 31⟩ true ⟨2016, 1, 5⟩ = some .offen ∧
    bestehtNoch ⟨2015, 12, 31⟩ true ⟨2016, 2, 1⟩ = some .nein ∧
    bestehtNoch ⟨1959, 4, 6⟩ false ⟨1959, 5, 6⟩ = some .ja ∧ bestehtNoch ⟨1959, 4, 5⟩ false ⟨1959, 5, 5⟩ = none := by
  decide

/-- **Ohne Klausel keine Kündigung, und nie von heute auf morgen.** Mit einem Monat Frist hielt die Klausel bis Juni 2010 sicher; seither ist es bei der Insolvenz offen, bei der Zwangsverwaltung nicht. -/
theorem versvg_insolvenz_kunde :
    let t : Datum := ⟨2026, 3, 2⟩
    klauselHilft t .insolvenz .nichts = some .nein ∧ klauselHilft t .insolvenz .endetVonSelbst = some .nein ∧
    klauselHilft t .insolvenz (.kuendigung 0) = some .nein ∧ klauselHilft t .insolvenz (.kuendigung 1) = some .offen ∧
    klauselHilft t .zwangsverwaltung (.kuendigung 1) = some .ja ∧ klauselHilft t .zwangsverwaltung (.kuendigung 0) = some .nein ∧
    klauselHilft ⟨2010, 6, 30⟩ .insolvenz (.kuendigung 1) = some .ja ∧ klauselHilft ⟨2010, 7, 1⟩ .insolvenz (.kuendigung 2) = some .offen ∧
    klauselHilft ⟨1959, 4, 6⟩ .insolvenz (.kuendigung 1) = some .ja ∧ klauselHilft ⟨1959, 4, 5⟩ .insolvenz (.kuendigung 1) = none := by
  decide

/-- **Geld für den verbrannten Herd geht nur an den, der einen neuen geliefert hat.** War die Sache pfändbar, steht § 15 niemandem im Weg. -/
theorem versvg_unpfaendbar :
    sperreNach15 .ja .anderer = .ja ∧ sperreNach15 .ja .ersatzlieferant = .nein ∧ sperreNach15 .nein .anderer = .nein ∧ sperreNach15 .offen .anderer = .offen := by decide

end AustrianLawLean.VersVG.Dauer
