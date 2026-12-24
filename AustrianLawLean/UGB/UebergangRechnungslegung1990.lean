import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.GmbHG.Uebergang1990

/-!
# Übergang zum Rechnungslegungsgesetz 1990 (Art. 10 UGB): Rückstellungen und Größenmerkmale

Art. 10 des Rechnungslegungsgesetzes (BGBl. Nr. 475/1990) regelte den Übergang zum neuen Bilanzrecht. Er steht wortgleich beim GmbHG; die meisten Regeln rechnet `GmbHG.Uebergang1990`. Dieses Modul ergänzt, was dort fehlt: den Plan der Jahresbeträge in Cent, mit dem Fehlbeträge bei Abfertigungs- und Pensionsrückstellungen nachgeholt werden, und die Prüfung der Größenmerkmale in beiden Vorjahren. Die Regeln betrafen Abschlüsse der Übergangszeit ab 1992; längstens zwanzig Jahre.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): Art. 10 (`NOR12160159`).

Zitate:
* **Art. 10 UGB (BGBl. Nr. 475/1990):**
  * Art 10 Abs 1 Satz 1: „Das für Abfertigungsverpflichtungen gemäß § 211 Abs. 2 HGB vorgeschriebene Ausmaß ist gleichmäßig verteilt über fünf Jahre nach dem Inkrafttreten zu erreichen; eine vorzeitige Anpassung an das vorgeschriebene Ausmaß ist zulässig.“
  * Art 10 Abs 1 Satz 2: „Dies ist sinngemäß auf Rückstellungen für ähnliche Verpflichtungen anzuwenden, die bei Inkrafttreten dies es Bundesgesetzes nachzuholen sind.“
  * Art 10 Abs 2 Satz 1: „Die gemäß § 211 Abs. 2 HGB gebotene Rückstellung für laufende Pensionen und Anwartschaften auf Pensionen ist ab dem ersten Jahr der Anwendung dieses Bundesgesetzes zu ermitteln.“
  * Art 10 Abs 2 Satz 2: „Kann dieser Betrag nur mit Unverhältnismäßigem Aufwand ermittelt werden, so ist er unter Beachtung des Grundsatzes der Vorsicht (§ 201 Abs. 1 Z 4 HGB) durch Schätzung zu bestimmen.“
  * Art 10 Abs 3 Satz 1: „Der Fehlbetrag, der sich bei der erstmaligen Anwendung des § 211 Abs. 2 HGB zu Beginn des Geschäftsjahres gegenüber der im vorausgehenden Jahresabschluß ausgewiesenen Rückstellung ergibt, ist über längstens zwanzig Jahre gleichmäßig verteilt nachzuholen.“
  * Art 10 Abs 3 Satz 2: „In jedem Jahresabschluß ist unter der Bilanz der Fehlbetrag auf die gebotene Rückstellung gesondert anzugeben und im Anhang zu erläutern.“
  * Art 10 Abs 4 Satz 1: „Es ist zulässig, die gemäß § 211 Abs. 2 HGB gebotene Rückstellung für laufende Pensionen und Anwartschaften vor Ablauf der Übergangsfrist voll in die Bilanz einzustellen.“
  * Art 10 Abs 4 Satz 2: „In diesem Fall kann in der Bilanz unter den aktiven Rechnungsabgrenzungsposten der sich gegenüber der nach Abs. 3 gebotenen Rückstellung in den einzelnen Jahren ergebende Unterschiedsbetrag gesondert ausgewiesen werden.“
  * Art 10 Abs 4 Satz 3: „Dieser Betrag ist im Anhang zu erläutern.“
  * Art 10 Abs 5 Satz 1: „Rücklagen, die bei Inkrafttreten des Gesetzes nicht zweifelsfrei den Gewinn- oder Kapitalrücklagen zuzuordnen sind, sind im Rahmen der Kapitalrücklagen auszuweisen.“
  * Art 10 Abs 5 Satz 2: „Bei der Zuordnung von Rücklagenauflösungsbeträgen ist vom Grundsatz auszugehen, daß diese aus den Rücklagenbeständen, die am frühesten gebildet wurden, stammen.“
  * Art 10 Abs 6 Satz 1: „Der Stand der unversteuerten Rücklagen gemäß § 205 HGB ist von Kapitalgesellschaften im Zeitpunkt der erstmaligen Anwendung dieses Bundesgesetzes für die Anlagenzugänge der letzten sieben Geschäftsjahre genau und für die Zugänge der vorher liegenden Jahre näherungsweise zu bestimmen.“
  * Art 10 Abs 6 Satz 2: „Die übrigen Kaufleute brauchen die unversteuerten Rücklagen gemäß § 205 HGB erst für die ab der erstmaligen Anwendung dieses Bundesgesetzes getätigten Anlagenzugänge auszuweisen.“
  * Art 10 Abs 7: „Die Vorjahreszahlen brauchen bei der erstmaligen Anwendung nicht angegeben zu werden.“
  * Art 10 Abs 8 Satz 1: „Für das nach dem 31. Dezember 1993 beginnende Geschäftsjahr sind als Kennzahlen im Sinne des § 246 Abs. 1 HGB die folgenden Größenordnungen wirksam, wenn die für die beiden vorhergehenden Jahre erstellten Jahresabschlüsse zumindest zwei der drei in § 246 HGB angeführten Merkmale enthalten:“
  * Art 10 Abs 8 Z 1: „gemäß Z 1500 Millionen Schilling Bilanzsummen, 1 Milliarde Schilling Umsatzerlöse, 1000 Arbeitnehmer,“
  * Art 10 Abs 8 Z 2: „gemäß Z 2420 Millionen Schilling Bilanzsummen, 840 Millionen Schilling Umsatzerlöse, 1 000 Arbeitnehmer.“
  * Art 10 Abs 9: „Die Kennzahlen des § 246 Abs. 1 HGB sind erstmalig auf das nach dem 31.12.1995 beginnende Geschäftsjahr anzuwenden, wenn die für die beiden vorhergehenden Jahre erstellten Jahresabschlüsse zumindest zwei der drei in § 246 HGB angeführten Merkmale enthalten.“
  * Art 10 Abs 10 Satz 1: „Gesellschaften mit beschränkter Haftung, deren Jahresabschluß vor Inkrafttreten dieses Bundesgesetzes gemäß § 23 GmbHG und den §§ 134 ff. AktG 1965 prüfungspflichtig war, haben die Vorschriften über die Prüfung des Jahresabschlusses und dessen Offenlegung erstmals auf das nach dem 31. Dezember 1991 beginnende Geschäftsjahr anzuwenden, wenn sie in den beiden vorhergehenden Jahren auf der Grundlage der gemäß §§ 129 ff. AktG 1965 erstellten Jahresabschlüsse zumindest zwei der drei im § 221 HGB angeführten Merkmale überschritten haben.“
  * Art 10 Abs 10 Satz 2: „Unter den gleichen Voraussetzungen ist § 278 HGB bei kleinen Aktiengesellschaften bereits bei erstmaliger Anwendung dieser Vorschriften gültig.“
  * Art 10 Abs 11: „Die neuen Vorschriften können auch schon auf ein früheres Geschäftsjahr angewendet werden, jedoch nur insgesamt.“
  * Art 10 Abs 12 Satz 1: „Sind bei der erstmaligen Anwendung des § 226 Abs. 1 HGB über die Darstellung der Entwicklung des Anlagevermögens die Anschaffungs- oder Herstellungskosten eines Vermögensgegenstands des Anlagevermögens nicht ohne unverhältnismäßige Kosten oder Verzögerungen feststellbar, so dürfen die Buchwerte dieser Vermögensgegenstände aus dem Jahresabschluß des vorhergehenden Geschäftsjahrs als ursprüngliche Anschaffungs- oder Herstellungskosten übernommen und fortgeführt werden.“
  * Art 10 Abs 12 Satz 2: „Der erste Satz darf entsprechend auf die Darstellung des Postens … Aufwendungen für das Ingangsetzen Erweitern und Umstellen eines Betriebes … angewendet werden.“
  * Art 10 Abs 12 Satz 3: „Kapitalgesellschaften müssen die Anwendung des ersten und zweiten Satzes im Anhang angeben.“
  * Art 10 Abs 13: „Der bisherige Wertansatz darf für die am Übergangsstichtag bestehenden Vermögensgegenstände und Schulden beibehalten werden.“
  * Art 10 Abs 14: „Widersprechen Bestimmungen von Satzungen und Gesellschaftsverträgen zwingenden Bestimmungen dieses Bundesgesetzes, so gelten ab Inkrafttreten dieses Bundesgesetzes die gesetzlichen Bestimmungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz und VwGH: ‚UGB Art10‘ und ‚HGB Art10‘ (Rechtssätze) 0 Treffer; die Suchworte ‚RLG Art X‘ und ‚Rechnungslegungsgesetz Übergangsbestimmung Pensionsrückstellung § 211 HGB‘ (Justiz) 0; ‚Pensionsrückstellung Übergang § 211 HGB‘ in Entscheidungstexten (Justiz) und in Rechtssätzen (VwGH) 0; ‚Rechnungslegungsgesetz Übergangsbestimmungen Abfertigungsrückstellung‘ (VwGH) 0. Das heißt nur, dass unter diesen Abfragen nichts verzeichnet ist.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚gleichmäßig verteilt‘ (Abs 1 und 3):** Eine Rundung nennt der Text nicht; das Modell liest jeden Betrag als den abgerundeten oder aufgerundeten Teil.
* **‚Merkmale enthalten‘ (Abs 8 und 9):** Ob das ‚nicht überschreiten‘ oder ‚überschreiten‘ heißt, sagt der Text nicht; beide Lesarten werden gerechnet.
* **‚gemäß Z 1500 Millionen‘ und ‚gemäß Z 2420 Millionen‘ (Abs 8):** Das RIS hat die Ziffer und den Betrag zusammengezogen. Gelesen wird ‚gemäß Z 1: 500 Millionen‘ und ‚gemäß Z 2: 420 Millionen‘ (die Ziffern des § 246 Abs 1 HGB, wie `GmbHG.Uebergang1990.z1_8_10_90`). Ein Beleg dafür ist die Fassung des § 246 HGB vom 1. Juni 1994 (`NOR12021966`) mit 300 Millionen Bilanzsumme und 500 Millionen Umsatz in Z 1 sowie 210 und 420 Millionen in Z 2: Das Verhältnis passt zur gelesenen Lesart.

## Befunde

* **Plan in Cent (`plan_summe`, `plan_anteile`, `mindestensNach_beispiele`):** Die Jahresbeträge ergeben genau den Fehlbetrag; jeder ist der abgerundete oder aufgerundete Teil. Pensionen über höchstens zwanzig Jahre.
* **Vorzeitige Anpassung:** zulässig (Abs 1 Satz 1 und Abs 4 Satz 1); der Plan ist nur der gleichmäßige Weg.
* **Größenmerkmale (`beideVorjahre_grenzen`):** Beide Vorjahre müssen zwei der drei Merkmale haben; ist eine Lesart von ‚enthalten‘ erfüllt, bleibt das Ergebnis offen (die andere ist es dann nicht, `lesarten_schliessen_aus`); ist keine erfüllt, `nein`.

**Annahmen:**

* Beträge in ganzen Cent (Rückstellungen) bzw. Schilling und Köpfen (Größenmerkmale). Keine Umrechnung.
* Das Jahr `k` des Plans wird bei Abfertigungen ab Inkrafttreten gezählt (`GmbHG.Uebergang1990.jahre10_90`), bei Pensionen in Jahresabschlüssen ab der ersten Anwendung.

## Nicht modelliert

Die übrigen Absätze sind wortgleich mit Art. 10 GmbHG und werden nicht wiederholt.

* @nicht-modelliert art10/abs1/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.fuenfJahre10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs2/satz1: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.ermittlung10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs2/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.schaetzung10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs3/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.angabe10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs4/satz1: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.vollEinstellen10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs4/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.unterschied10_90` und `GmbHG.Uebergang1990.rap10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs4/satz3: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.rapAnhang10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs5/satz1: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.kapitalruecklage10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs5/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.aufloesung10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs6/satz1: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.stand6_10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs6/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.ausweis6_10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs7: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.vorjahreszahlen10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs10/satz1: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.pruefung10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs10/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.p278_10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs11: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.frueher11_10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs12/satz1: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.buchwert10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs12/satz2: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.buchwert10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs12/satz3: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.anhang12_10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs13: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.wertansatz10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.
* @nicht-modelliert art10/abs14: Wortgleich mit Art. 10 GmbHG (BGBl. Nr. 475/1990) und dort gerechnet (`GmbHG.Uebergang1990.satzung10_90`); betrifft Abschlüsse der Übergangszeit ab 1992 und wird hier nicht wiederholt.

## Mutationstest

46 gültige Mutanten, alle getötet. `plan` hat keinen gültigen Werkzeug-Mutanten; ein Handmutant (ein Jahr weniger) wird von den Sätzen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 UGB (Rechnungslegungsgesetz 1990) | `plan_summe`, `plan_anteile`, `beideVorjahre_grenzen`

namespace AustrianLawLean.UGB.UebergangRechnungslegung1990

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.GmbHG.Uebergang1990 (Groessen10_90 zutreffen8_10_90)

/-! ## Nachzuholende Rückstellungen (Art 10 Abs 1 und 3) -/

/-- Für welche Rückstellung der Fehlbetrag nachzuholen ist. -/
inductive Rueckstellung where
  /-- Abfertigungen (Abs 1 Satz 1): über fünf Jahre. -/
  | abfertigung
  /-- Pensionen (Abs 3 Satz 1): über längstens zwanzig Jahre; die Zahl der Jahre wählt das Unternehmen. -/
  | pension (jahre : Nat)
  deriving DecidableEq, Repr

/-- **Art 10 Abs 1 Satz 1 und Abs 3 Satz 1:** Über wie viele Jahre ist der Fehlbetrag zu verteilen? Abfertigungen fünf; Pensionen die gewählte Zahl, wenn sie mindestens 1 und höchstens 20 ist; sonst `none` (null Jahre unmöglich, mehr als zwanzig unzulässig).
    * @key art10/abs1/satz1
    * @key art10/abs3/satz1 -/
def jahre : Rueckstellung → Option Nat
  | .abfertigung => some 5
  | .pension n => if 0 < n ∧ n ≤ 20 then some n else none

/-- Die ersten `m` Jahresbeträge eines Plans, mit dem der Fehlbetrag `f` über `n` Jahre gleichmäßig nachgeholt wird: nach `k` Jahren sind ⌊f·k/n⌋ Cent nachgeholt.
    * Keine Stelle des Gesetzes; Baustein. -/
def anteile (f n : Nat) : Nat → List Nat
  | 0 => []
  | m + 1 => anteile f n m ++ [f * (m + 1) / n - f * m / n]

/-- **Art 10 Abs 1 Satz 1 und Abs 3 Satz 1:** Ein Plan der Jahresbeträge in Cent. Der Text sagt ‚gleichmäßig verteilt‘ und nennt keine Rundung; die Lesart, dass jeder Betrag der abgerundete oder aufgerundete Teil ist und die Summe genau der Fehlbetrag, erfüllt dieser Plan (`plan_summe`, `plan_anteile`). Eine schnellere Anpassung ist bei Abfertigungen (Abs 1 Satz 1, zweiter Halbsatz) und bei Pensionen (Abs 4 Satz 1, volle Einstellung) zulässig; dazu `GmbHG.Uebergang1990.gleichmaessig10_90`.
    * @key art10/abs1/satz1
    * @key art10/abs3/satz1 -/
def plan (r : Rueckstellung) (fehlbetragCent : Nat) : Option (List Nat) :=
  (jahre r).map (fun n => anteile fehlbetragCent n n)

/-- **Art 10 Abs 1 Satz 1 und Abs 3 Satz 1:** Wie viel muss bis zum Ende des Jahres `k` mindestens nachgeholt sein? Der abgerundete gleichmäßige Teil (`GmbHG.Uebergang1990.teil10_90`), nach den vorgeschriebenen Jahren der volle Betrag. Unzulässige Verteilung: `none`.
    * @key art10/abs1/satz1
    * @key art10/abs3/satz1 -/
def mindestensNach (r : Rueckstellung) (fehlbetragCent k : Nat) : Option Nat :=
  match jahre r with
  | none => none
  | some n => (GmbHG.Uebergang1990.teil10_90 fehlbetragCent n k).map Prod.fst

/-! ## Größenmerkmale (Abs 8 und 9) -/

/-- Die Merkmale eines Jahresabschlusses in ganzen Schilling und Köpfen. -/
structure Jahr where
  bilanzsumme : Nat
  umsatz : Nat
  arbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- Was ‚enthalten‘ in Abs 8 und 9 meint. Der Text sagt es nicht. -/
inductive Lesart where
  /-- Die Größenordnung wird nicht überschritten (wie bei den Befreiungen des § 246 HGB). -/
  | nichtUeberschritten
  /-- Die Größenordnung wird überschritten. -/
  | ueberschritten
  deriving DecidableEq, Repr

/-- **Art 10 Abs 8 und 9 (eine Lesart):** ‚zumindest zwei der drei … Merkmale‘ im Jahresabschluss eines Jahres, gemessen an `g`: zählt die nicht überschrittenen (`GmbHG.Uebergang1990.zutreffen8_10_90`) oder die überschrittenen.
    * @key art10/abs8/satz1
    * @key art10/abs8/z1
    * @key art10/abs8/z2
    * @key art10/abs9 -/
def zweiVonDrei (l : Lesart) (g : Groessen10_90) (j : Jahr) : Bool :=
  match l with
  | .nichtUeberschritten => zutreffen8_10_90 g j.bilanzsumme j.umsatz j.arbeitnehmer
  | .ueberschritten =>
    decide (2 ≤ (if g.bilanzsumme < j.bilanzsumme then 1 else 0) + (if g.umsatz < j.umsatz then 1 else 0) +
      (if g.arbeitnehmer < j.arbeitnehmer then 1 else 0))

/-- **Art 10 Abs 8 und 9:** ‚wenn die für die beiden vorhergehenden Jahre erstellten Jahresabschlüsse zumindest zwei der drei … Merkmale enthalten‘: beide Jahre müssen zwei der drei Merkmale haben. Keine Lesart erfüllt: `nein`; sonst `offen`. Ein `ja` gibt es nicht, weil beide Lesarten einander ausschließen (ein Jahr kann nicht zwei Merkmale einhalten und zwei überschreiten, `lesarten_schliessen_aus`): wo die eine erfüllt ist, ist es die andere nicht. `g` sind für Abs 8 die Größenordnungen des Textes (`GmbHG.Uebergang1990.z1_8_10_90` für Z 1, `z2_8_10_90` für Z 2), für Abs 9 die Kennzahlen des § 246 Abs 1 HGB (Eingabe, der Text nennt sie nicht).
    * @key art10/abs8/satz1
    * @key art10/abs8/z1
    * @key art10/abs8/z2
    * @key art10/abs9 -/
def beideVorjahre (g : Groessen10_90) (vorletztes letztes : Jahr) : Wertung :=
  let a := zweiVonDrei .nichtUeberschritten g vorletztes && zweiVonDrei .nichtUeberschritten g letztes
  let b := zweiVonDrei .ueberschritten g vorletztes && zweiVonDrei .ueberschritten g letztes
  if a || b then .offen else .nein

/-! ## Sätze -/

/-- Die Summe der ersten `m` Beträge ist der abgerundete Teil nach `m` Jahren. -/
theorem anteile_summe (f n m : Nat) : (anteile f n m).sum = f * m / n := by
  induction m with
  | zero => simp [anteile]
  | succ k ih =>
    have h : f * k / n ≤ f * (k + 1) / n := Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_succ _))
    simp [anteile, ih]
    omega

/-- **Der Plan deckt den Fehlbetrag genau:** Nach den vorgeschriebenen Jahren ist der volle Betrag nachgeholt. -/
theorem plan_summe (r : Rueckstellung) (f n : Nat) (hn : jahre r = some n) (l : List Nat) (h : plan r f = some l) :
    l.sum = f := by
  have hpos : 0 < n := by
    cases r with
    | abfertigung =>
      have h5 : (5 : Nat) = n := Option.some.inj hn
      omega
    | pension j =>
      simp only [jahre] at hn
      split at hn
      · rename_i hj
        have := Option.some.inj hn
        omega
      · cases hn
  have hl : l = anteile f n n := by
    simp only [plan, hn, Option.map_some] at h
    exact (Option.some.inj h).symm
  rw [hl, anteile_summe, Nat.mul_div_cancel _ hpos]

/-- **Gleichmäßig in Cent:** 100 000,01 Euro Abfertigungsfehlbetrag sind fünf Beträge zu 20 000,00 bzw. 20 000,01 Euro; 100 Cent Pensionsfehlbetrag über drei Jahre 33, 33 und 34 Cent; über 21 Jahre oder null Jahre gibt es keinen Plan. -/
theorem plan_anteile :
    plan .abfertigung 10000001 = some [2000000, 2000000, 2000000, 2000000, 2000001] ∧
    plan (.pension 3) 100 = some [33, 33, 34] ∧ plan (.pension 20) 0 = some (List.replicate 20 0) ∧
    plan (.pension 21) 100 = none ∧ plan (.pension 0) 100 = none ∧
    jahre (.pension 20) = some 20 ∧ jahre (.pension 1) = some 1 ∧ jahre .abfertigung = some 5 := by decide

/-- **Mindestbestand je Jahr:** Abfertigung 300 000,00 Euro: nach einem Jahr 60 000,00, nach fünf und nach sechs der volle Betrag; Pension über 20 Jahre nach 19 Jahren 95 Prozent; unzulässige Verteilung `none`. -/
theorem mindestensNach_beispiele :
    mindestensNach .abfertigung 30000000 0 = some 0 ∧ mindestensNach .abfertigung 30000000 1 = some 6000000 ∧
    mindestensNach .abfertigung 30000000 5 = some 30000000 ∧ mindestensNach .abfertigung 30000000 6 = some 30000000 ∧
    mindestensNach (.pension 20) 2000000 19 = some 1900000 ∧ mindestensNach (.pension 3) 100 2 = some 66 ∧
    mindestensNach (.pension 25) 100 2 = none := by decide

/-- Muster: ein Jahresabschluss mit 500 Millionen Schilling Bilanzsumme, 1 Milliarde Schilling Umsatz und 1 000 Arbeitnehmern (genau die Größenordnungen der Z 1). -/
def musterJahrGrenze : Jahr := ⟨500000000, 1000000000, 1000⟩

/-- **Jede Lesart zählt jedes Merkmal einmal:** Nur die Bilanzsumme über dem Wert und Umsatz und Arbeitnehmer darunter ist ‚nicht überschritten‘ erfüllt; je nur ein überschrittenes Merkmal genügt für ‚überschritten‘ nicht. -/
theorem zweiVonDrei_zaehlung :
    zweiVonDrei .nichtUeberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨600000000, 500000000, 500⟩ = true ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨1, 1000000001, 1⟩ = false ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨500000001, 1, 1⟩ = false ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨1, 1, 1001⟩ = false ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨500000000, 1000000001, 1⟩ = false ∧
    beideVorjahre GmbHG.Uebergang1990.z1_8_10_90 ⟨500000001, 1000000001, 1001⟩ ⟨1, 1, 1⟩ = .nein := by decide

/-- **Die Lesarten schließen einander aus:** Kein Jahresabschluss hält zwei der drei Merkmale ein und überschreitet zugleich zwei. Deshalb ergibt `beideVorjahre` nie `ja`: wo die eine Lesart erfüllt ist, ist es die andere nicht. -/
theorem lesarten_schliessen_aus (g : Groessen10_90) (j : Jahr) :
    ¬(zweiVonDrei .nichtUeberschritten g j = true ∧ zweiVonDrei .ueberschritten g j = true) := by
  simp only [zweiVonDrei, zutreffen8_10_90, decide_eq_true_eq]
  split <;> split <;> split <;> split <;> split <;> split <;> omega

/-- **Abs 8, Grenzwerte und Lesarten:** Liegen beide Jahre genau auf den Werten der Z 1, sind sie unter der Lesart ‚nicht überschritten‘ erfüllt, unter ‚überschritten‘ nicht: `offen`. Ein Jahr, das alle drei um eins übersteigt, und ein zweites dazu: ebenfalls `offen`; liegt nur ein Jahr unter und eines darüber, ist keine Lesart erfüllt: `nein`. -/
theorem beideVorjahre_grenzen :
    zweiVonDrei .nichtUeberschritten GmbHG.Uebergang1990.z1_8_10_90 musterJahrGrenze = true ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 musterJahrGrenze = false ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨500000001, 1000000001, 1000⟩ = true ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨500000001, 1000000000, 1000⟩ = false ∧
    zweiVonDrei .ueberschritten GmbHG.Uebergang1990.z1_8_10_90 ⟨500000001, 1000000000, 1001⟩ = true ∧
    beideVorjahre GmbHG.Uebergang1990.z1_8_10_90 musterJahrGrenze musterJahrGrenze = .offen ∧
    beideVorjahre GmbHG.Uebergang1990.z1_8_10_90 ⟨1, 1, 1⟩ ⟨500000001, 1000000001, 1001⟩ = .nein ∧
    beideVorjahre GmbHG.Uebergang1990.z2_8_10_90 ⟨420000000, 840000000, 1000⟩ ⟨420000000, 840000001, 1000⟩ = .offen := by
  decide

end AustrianLawLean.UGB.UebergangRechnungslegung1990
