import AustrianLawLean.EStG.Immobilienertragsteuer

/-!
# Unentgeltlicher Erwerb: Buchwertfortführung und Rechtsvorgänger beim Grundstück (§ 6 Z 9, § 30 Abs 1 EStG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Einkommensteuergesetz 1988 (Gesetzesnummer
10004570). § 6 (`NOR40254928`), § 30 (`NOR40279891`). Für § 6 und § 30 ist keine künftige Fassung
kundgemacht (`ris.py … --datum 2028-01-01` liefert dieselben Dokumentnummern). Zum Stichtag 31. März 2012
ist die damalige Fassung des § 30 (`NOR40124303`, Fassung vom 31. 3. 2012) abgefragt, siehe `## Annahmen`.

Zitate:
* **§ 6 Z 9 lit a EStG:** „Wird ein Betrieb, ein Teilbetrieb oder der Anteil eines Gesellschafters, der
  als Unternehmer (Mitunternehmer) eines Betriebes anzusehen ist, unentgeltlich übernommen, so hat der
  Rechtsnachfolger die Buchwerte des bisherigen Betriebsinhabers (Anteilsinhabers) zu übernehmen
  (Buchwertfortführung).“
* **§ 6 Z 9 lit b EStG:** „Werden aus betrieblichem Anlaß einzelne Wirtschaftsgüter unentgeltlich in das
  Betriebsvermögen eines anderen Steuerpflichtigen übertragen, so gilt für den Empfänger als
  Anschaffungskosten der Betrag, den er für das einzelne Wirtschaftsgut im Zeitpunkt des Empfanges hätte
  aufwenden müssen (fiktive Anschaffungskosten). Liegt ein betrieblicher Anlaß nicht vor, dann gilt dies
  als Einlage (Z 5).“
* **§ 30 Abs 1 Satz 3 EStG:** „Bei unentgeltlich erworbenen Grundstücken ist auf den
  Anschaffungszeitpunkt des Rechtsvorgängers abzustellen.“
* **§ 30 Abs 4 Eingang EStG:** „Soweit Grundstücke am 31. März 2012 ohne Berücksichtigung von
  Steuerbefreiungen nicht steuerverfangen waren, sind als Einkünfte anzusetzen: […]“ (die Ansätze der Z 1
  und 2 stehen in `EStG/Immobilienertragsteuer`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "EStG 1988 §30 Abs1"` und `"EStG 1988 §6 Z9"` beim `Vwgh`:
* **VwGH Ra 2022/13/0086 (ECLI:AT:VWGH:2024:RA2022130086.L03):** Die Altvermögenseigenschaft eines Grundstücks ist grundstücksbezogen zu sehen, weil die Beurteilung »unter Einbeziehung der Umstände des
  Rechtsvorgängers zu beurteilen ist und unentgeltliche Übertragungsvorgänge zwischen der erstmaligen
  entgeltlichen Anschaffung und der Veräußerung unbeachtlich sind. Bei unentgeltlicher Übertragung
  übernimmt der Rechtsnachfolger daher die Altvermögenseigenschaft des Grundstückes.« Das trägt
  `erbe_wie_vorgaenger` und `kette_egal`.
* **VwGH Ro 2016/15/0013 vom 18. 10. 2018 (ECLI:AT:VWGH:2018:RO2016150013.J01, Entscheidungstext
  `https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Vwgh&Dokumentnummer=JWT_2016150013_20181018J00`, Rn 18 und 20; derselbe Rechtssatz in Ra 2019/15/0146 vom 14. 9. 2020):** Rn 18: »Bis zu diesem Zeitpunkt löste die Veräußerung von im Privatvermögen gehaltenen Grundstücken nur dann eine Steuerpflicht aus, wenn der Zeitraum zwischen Anschaffung und Veräußerung nicht mehr als zehn Jahre betrug. Für Grundstücke, bei denen innerhalb von zehn Jahren nach ihrer Anschaffung Herstellungsaufwendungen in Teilbeträgen gemäß § 28 Abs. 3 EStG 1988 abgesetzt wurden, verlängerte sich die Frist auf 15 Jahre«; Rn 20: »Ein Grundstück gilt
  als „am 31. März 2012 nicht steuerverfangen“ iSd § 30 Abs. 4 EStG 1988, wenn an diesem Tag die
  Spekulationsfrist iSd § 30 Abs. 1 Z 1 lit. a EStG 1988 idF vor dem 1. StabG 2012 abgelaufen war«. Der
  VwGH setzt die Steuerverfangenheit also mit dem Ablauf der Spekulationsfrist der lit a gleich, und
  beschreibt diese Frist mit zehn und, bei verteilten Herstellungsaufwendungen, 15 Jahren
  (`steuerverfangenAltesRecht`). Entschieden war ein Grundstück von 2006 ohne Verlängerung.
* **VfGH G 3/2017 vom 3. 3. 2017 (VfSlg 20136, ECLI:AT:VFGH:2017:G3.2017, Leitsatz-Dokument
  `JFR_20170303_17G00003_01`, Entscheidungstext `JFT_20170303_17G00003_00`, Rn 4.3 des dort wiedergegebenen Prüfungsbeschlusses):** Der Fall mit der 15-Jahres-Verlängerung. »Auf Antrag des
  Beschwerdeführers wurden für die mit Kaufvertrag vom 10. Mai 2001 bzw. vom 26. Juni 2002 erworbenen
  Grundstücksteile Herstellungsaufwendungen in Teilbeträgen gemäß §28 Abs3 EStG 1988 abgesetzt, wodurch
  sich die Spekulationsfrist gemäß §30 Abs1 Z1 lita zweiter Satz EStG 1988 von zehn auf fünfzehn Jahre verlängerte. Nach der bis zum 31. März 2012 geltenden Rechtslage wäre eine steuerfreie Veräußerung der in Rede stehenden Liegenschaft daher frühestens im Jahr 2016 möglich gewesen. Da die Grundstücksteile zum Stichtag somit noch steuerverfangen waren, gelten diese […] als Neuvermögen«. Rechtssatz: Kein Verstoß gegen den Vertrauensschutz, »auch für jene Fälle, in denen der Steuerpflichtige nach Anschaffung der
  Liegenschaft Herstellungsaufwendungen getätigt hat, die gemäß §28 Abs3 EStG 1988 über seinen Antrag
  gleichmäßig auf fünfzehn Jahre verteilt worden sind«; die „verlängerte“ Steuerverfangenheit sei „nicht
  unsachlich“ (beides im Rechtssatz). Am Modell: `verlaengerung_vfgh_fall`.
* **Anknüpfung der Frist (Anschaffungstag):** VwGH Ro 2019/15/0177 vom 24. 10. 2019 (`JWR_2019150177_20191024J01`): »Für die Berechnung der Spekulationsfrist ist daher
  der Zeitpunkt des Zustandekommens dieser schuldrechtlichen Rechtsgeschäfte - insbesondere Kaufverträge -
  maßgeblich.« (ebenso VwGH Ra 2018/13/0052 vom 23. 1. 2019, `JWR_2018130052_20190123L06`; VwGH
  2010/15/0079 vom 25. 4. 2013, `JWR_2010150079_20130425X03`: »nicht das Verfügungsgeschäft, sondern das
  Verpflichtungsgeschäft maßgebend«). Maßgebend ist also der Tag des Kaufvertrags, nicht der der
  Grundbuchseintragung.
* **VwGH Ra 2019/15/0052 (ECLI:AT:VWGH:2021:RA2019150052.L03):** Ein unentgeltlicher Erwerb ist nicht nur
  bei einer reinen, sondern auch bei einer gemischten Schenkung anzunehmen (subjektives Element des
  Bereichernwollens, bei nahen Angehörigen im Zweifel vermutet). Das Modell nimmt die Unentgeltlichkeit
  als Parameter.
* **VwGH Ra 2019/15/0052 (ECLI:AT:VWGH:2021:RA2019150052.L04):** Bei unentgeltlicher Betriebsübergabe führt der Rechtsnachfolger nach § 6 Z 9 lit a die Buchwerte fort und übernimmt »mit den Buchwerten die aus
  diesen stillen Reserven resultierende Nachversteuerungslatenz«; die Behaltefrist des Rechtsvorgängers
  läuft weiter (nicht modelliert).

## Befunde

* **Der Erbe erbt die Altvermögenseigenschaft (`erbe_wie_vorgaenger`):** Wer ein Grundstück unentgeltlich
  (Erbe, Schenkung) erwirbt, wird für die Ermittlung der Einkünfte nach § 30 Abs 3 oder 4 so behandelt, als
  wäre er der Rechtsvorgänger: War das Grundstück beim Vorgänger Altvermögen, ist es das beim Erben auch,
  gleichgültig, wie oft unentgeltlich weitergegeben wurde (`kette_egal`).
* **Eine entgeltliche Anschaffung unterbricht die Kette (`beispiel_erbe`, `kette_egal`):** Kauft jemand das
  Grundstück, zählt sein eigener Anschaffungszeitpunkt, nicht der des Verkäufers (im Modell hat die
  entgeltliche Anschaffung keinen Rechtsvorgänger; `entgeltlich_neuanfang` hält nur fest, dass der
  maßgebende Zeitpunkt der eigene ist).
* **Buchwert statt Verkehrswert (`betrieb_buchwert_unabhaengig_vom_wert`):** Beim unentgeltlich
  übernommenen Betrieb zählt der Buchwert des Vorgängers, nicht der gemeine Wert; ohne betrieblichen
  Anlass ist die Übertragung einzelner Wirtschaftsgüter eine Einlage (`ohne_anlass_einlage`).

**Annahmen:** Ob ein Grundstück am 31. März 2012 steuerverfangen war, ist ein Parameter
(`steuerverfangen`, Monatszahl der Anschaffung → Bool). Die Spekulationsfrist alten Rechts, aus der sich das
ergibt, steht in § 30 Abs 1 Z 1 lit a EStG in der Fassung vom 31. März 2012 (`NOR40124303`):
Spekulationsgeschäfte sind Veräußerungen von Grundstücken, bei denen der Zeitraum zwischen Anschaffung und
Veräußerung „nicht mehr als zehn Jahre“ beträgt (Satz 1); „Für Grundstücke, bei denen innerhalb von zehn
Jahren nach ihrer Anschaffung Herstellungsaufwendungen in Teilbeträgen gemäß § 28 Abs. 3 abgesetzt wurden,
verlängert sich die Frist auf 15 Jahre.“ (Satz 2). `steuerverfangenAltesRecht` rechnet beide Fälle
(Monatsgenauigkeit: Anschaffung ab April 2002 bzw. bei verteilten Herstellungsaufwendungen ab April 1997;
März 2002 bzw. März 1997 hängen vom Tag ab und gelten hier als nicht verfangen). Issue #38, teilweise: Eine
bindende Aussage, wie der letzte Tag der Frist („nicht mehr als zehn Jahre“) zu zählen ist (Tag des Vertrags
mitgezählt, Anwendung des § 108 BAO), fand sich weder in den VwGH-Rechtssätzen zur Spekulationsfrist noch im
RIS-Erlassbestand; die Monatsgenauigkeit bleibt deshalb eine offene Lesart, und das Modell rechnet die
Grenzmonate nicht tagesgenau. Abgefragt (Stand 9. 12. 2026): Vwgh Suchworte „Spekulationsfrist“ (31 Treffer
gelesen), „Spekulationsfrist Fristberechnung“, „Steuerverfangenheit“, „steuerverfangen“; VfGH G 3/2017;
Erlässe „Spekulationsfrist Herstellungsaufwendungen“ (kein Treffer; EStR 2000 Rz 6620 ff. nicht lesbar
gefunden). Ob Herstellungsaufwendungen
verteilt abgesetzt wurden, ist Eingabe. Das Beispiel `beispielStichtag` ist der Fall ohne Verlängerung. Dass der
Erbfall (Erbanfall) eine unentgeltliche Übernahme im Sinn des § 6 Z 9 lit a ist, entspricht der
Verwaltungspraxis und der Lehre, der Wortlaut sagt nur „unentgeltlich übernommen“.

## Nicht modelliert

* Die Höhe der Anschaffungskosten beim unentgeltlich erworbenen Grundstück (der Wortlaut des § 30 Abs 3
  sagt nur „Anschaffungskosten“; auch dazu gilt nach der Lehre der Rechtsvorgänger),
  die Hauptwohnsitzbefreiung des Erben (§ 30 Abs 2 Z 1; ob und wie Zeiten des Vorgängers zählen).
* Der Wert der Einlage (§ 6 Z 5), Behaltefristen (§ 12 Abs 3), Mitunternehmeranteile im Einzelnen,
  Einkünfte aus Betriebsaufgabe, gemischte Schenkung und Teilentgelt (Aufteilung in entgeltlichen und
  unentgeltlichen Teil), Erbschaftsteuer (abgeschafft; GrESt siehe `GrEStG/Steuer`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Z 9, § 30 Abs 1 Satz 3 EStG, VwGH Ra 2022/13/0086, Ra 2019/15/0052 | `erbe_wie_vorgaenger`, `kette_egal`, `betrieb_buchwert_unabhaengig_vom_wert`

namespace AustrianLawLean.EStG.Unentgeltlich

open AustrianLawLean.EStG.Immobilienertragsteuer (Ermittlung)

/-! ## Betrieb und einzelne Wirtschaftsgüter (§ 6 Z 9) -/

/-- Wie ein Betrieb oder ein Wirtschaftsgut unentgeltlich an den Empfänger kommt (§ 6 Z 9). -/
inductive Uebernahme where
  /-- Lit a: Betrieb, Teilbetrieb oder Mitunternehmeranteil wird unentgeltlich übernommen. -/
  | betrieb
  /-- Lit b Satz 1: einzelnes Wirtschaftsgut aus betrieblichem Anlass in ein Betriebsvermögen. -/
  | einzelnesAusBetrieblichemAnlass
  /-- Lit b Satz 2: einzelnes Wirtschaftsgut ohne betrieblichen Anlass. -/
  | einzelnesOhneAnlass
  deriving DecidableEq, Repr

/-- Wertansatz beim Empfänger (Cent). -/
inductive Wertansatz where
  /-- Lit a: Buchwert des bisherigen Betriebsinhabers wird fortgeführt. -/
  | buchwert (cent : Nat)
  /-- Lit b Satz 1: fiktive Anschaffungskosten (Betrag, den der Empfänger hätte aufwenden müssen). -/
  | fiktiveAnschaffungskosten (cent : Nat)
  /-- Lit b Satz 2: gilt als Einlage (§ 6 Z 5); der Wert der Einlage ist nicht modelliert. -/
  | einlage
  deriving DecidableEq, Repr

/-- § 6 Z 9: Wertansatz beim Empfänger. `buchwertVorgaenger`: Buchwert beim bisherigen Betriebsinhaber
    (nur lit a); `aufwand`: was der Empfänger für das Wirtschaftsgut hätte aufwenden müssen (nur lit b). -/
def wertansatz (u : Uebernahme) (buchwertVorgaenger aufwand : Nat) : Wertansatz :=
  match u with
  | .betrieb => .buchwert buchwertVorgaenger
  | .einzelnesAusBetrieblichemAnlass => .fiktiveAnschaffungskosten aufwand
  | .einzelnesOhneAnlass => .einlage

/-- Befund (§ 6 Z 9 lit a): Beim Betrieb gilt der Buchwert des Vorgängers, welcher Betrag auch immer
    aufzuwenden wäre. -/
theorem betrieb_buchwert_unabhaengig_vom_wert (b a a' : Nat) :
    wertansatz .betrieb b a = wertansatz .betrieb b a' ∧ wertansatz .betrieb b a = .buchwert b := by
  simp [wertansatz]

/-- Befund (§ 6 Z 9 lit b Satz 2): Ohne betrieblichen Anlass kommt es auf Buchwert und Aufwand nicht an;
    die Übertragung gilt als Einlage. -/
theorem ohne_anlass_einlage (b a : Nat) : wertansatz .einzelnesOhneAnlass b a = .einlage := rfl

/-! ## Grundstück: der Anschaffungszeitpunkt des Rechtsvorgängers (§ 30 Abs 1) -/

/-- Wie ein Grundstück an den heutigen Eigentümer kam: entgeltlich (Monatszahl der Anschaffung) oder
    unentgeltlich vom Rechtsvorgänger (mit dessen eigenem Erwerb). -/
inductive Anschaffung where
  /-- Entgeltliche Anschaffung (Kauf), Monatszahl. -/
  | entgeltlich (monat : Nat)
  /-- Unentgeltlicher Erwerb (Erbe, Schenkung) in der Monatszahl, vom Rechtsvorgänger. -/
  | unentgeltlich (monat : Nat) (rechtsvorgaenger : Anschaffung)
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Satz 3: Maßgebender Anschaffungszeitpunkt (Monatszahl): bei unentgeltlichem Erwerb der des
    Rechtsvorgängers, über beliebig viele unentgeltliche Erwerbe hinweg bis zur letzten entgeltlichen
    Anschaffung. -/
def Anschaffung.massgebend : Anschaffung → Nat
  | .entgeltlich m => m
  | .unentgeltlich _ r => r.massgebend

/-- Ermittlungsart der Einkünfte (§ 30 Abs 3, 4): Nicht steuerverfangene Grundstücke am 31. März 2012
    (Altvermögen) mit pauschalem Ansatz, bei Veräußerung ab 2027 bei Umwidmung nach dem 31. Dezember 1987
    mit 30 Prozent, sonst mit 80 Prozent des Erlöses (bis 2026: 40 und 86 Prozent, § 124b Z 498); steuerverfangene nach Abs 3. Die Frage, ob ein Anschaffungsmonat
    „steuerverfangen“ war, beantwortet der Parameter `steuerverfangen`; maßgebend ist der
    Anschaffungszeitpunkt nach § 30 Abs 1 Satz 3. -/
def ermittlung (steuerverfangen : Nat → Bool) (umgewidmet : Bool) (a : Anschaffung) : Ermittlung :=
  if steuerverfangen a.massgebend then .tatsaechlich
  else if umgewidmet then .altUmgewidmet
  else .altPauschal

/-- Befund (§ 30 Abs 1 Satz 3, VwGH Ra 2022/13/0086): Der unentgeltliche Erwerber wird wie sein
    Rechtsvorgänger behandelt. -/
theorem erbe_wie_vorgaenger (sv : Nat → Bool) (u : Bool) (m : Nat) (a : Anschaffung) :
    ermittlung sv u (.unentgeltlich m a) = ermittlung sv u a := rfl

/-- Befund: Wie oft ein Grundstück unentgeltlich weitergegeben wurde, ändert weder den maßgebenden
    Zeitpunkt noch die Ermittlungsart. -/
theorem kette_egal (sv : Nat → Bool) (u : Bool) (m1 m2 m3 m : Nat) :
    (Anschaffung.unentgeltlich m1 (.unentgeltlich m2 (.unentgeltlich m3 (.entgeltlich m)))).massgebend = m ∧
    ermittlung sv u (.unentgeltlich m1 (.unentgeltlich m2 (.unentgeltlich m3 (.entgeltlich m))))
      = ermittlung sv u (.entgeltlich m) := by
  exact ⟨rfl, rfl⟩

/-- Befund: Eine entgeltliche Anschaffung beginnt neu; der Zeitpunkt des Vorgängers zählt dann nicht. -/
theorem entgeltlich_neuanfang (m : Nat) : (Anschaffung.entgeltlich m).massgebend = m := rfl

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Monatszahl für Jahr und Monat (Jänner = 1). -/
def monatNr (j m : Nat) : Nat := j * 12 + (m - 1)

/-- Steuerverfangenheit am 31. März 2012 nach der Spekulationsfrist alten Rechts (§ 30 Abs 1 Z 1 lit a EStG
    in der Fassung vom 31. März 2012; VwGH Ro 2016/15/0013 Rn 20): Satz 1 zehn Jahre, Satz 2 (verteilte
    Herstellungsaufwendungen innerhalb der ersten zehn Jahre, Eingabe `verteilt`) 15 Jahre. Monatsgenau:
    ab April 2002 bzw. April 1997. -/
def steuerverfangenAltesRecht (verteilt : Bool) : Nat → Bool :=
  fun m => decide (monatNr 2002 4 ≤ m) || (verteilt && decide (monatNr 1997 4 ≤ m))

/-- Beispiel nach der alten Spekulationsfrist ohne Verlängerung (§ 30 Abs 1 Z 1 lit a Satz 1 EStG in der
    Fassung vom 31. März 2012: nicht mehr als zehn Jahre): Anschaffungen ab April 2002 waren am 31. März
    2012 steuerverfangen, frühere nicht. -/
def beispielStichtag : Nat → Bool := steuerverfangenAltesRecht false

/-- Befund (Satz 2 der lit a): Ein Grundstück von Mai 2000 war am 31. März 2012 nur dann steuerverfangen,
    wenn innerhalb der ersten zehn Jahre Herstellungsaufwendungen verteilt abgesetzt wurden (15 Jahre);
    eines von Mai 1996 nie; eines von Mai 2005 immer. -/
theorem steuerverfangen_fuenfzehn_jahre :
    steuerverfangenAltesRecht false (monatNr 2000 5) = false ∧
    steuerverfangenAltesRecht true (monatNr 2000 5) = true ∧
    steuerverfangenAltesRecht true (monatNr 1996 5) = false ∧
    steuerverfangenAltesRecht false (monatNr 2005 5) = true := by
  decide

/-- Entschiedener Fall mit Verlängerung (VfGH G 3/2017, Rn 4.3): Kaufvertrag vom 10. Mai 2001 mit verteilt
    abgesetzten Herstellungsaufwendungen (15 Jahre, Ende 2016) war am 31. März 2012 steuerverfangen; ohne die
    Verteilung (zehn Jahre, Ende 2011) wäre das Grundstück Altvermögen gewesen. Der Kaufvertrag vom 26. Juni
    2002 war schon nach der Zehnjahresfrist verfangen (Ende Juni 2012). Beidseitig: Mai 1996 ist auch mit
    Verteilung nicht verfangen (Ende Mai 2011). Monatsgenau, nicht tagesgenau. -/
theorem verlaengerung_vfgh_fall :
    steuerverfangenAltesRecht true (monatNr 2001 5) = true ∧
    steuerverfangenAltesRecht false (monatNr 2001 5) = false ∧
    steuerverfangenAltesRecht false (monatNr 2002 6) = true ∧
    steuerverfangenAltesRecht true (monatNr 1996 5) = false ∧
    ermittlung (steuerverfangenAltesRecht true) false (.entgeltlich (monatNr 2001 5)) = .tatsaechlich ∧
    ermittlung (steuerverfangenAltesRecht false) false (.entgeltlich (monatNr 2001 5)) = .altPauschal := by
  decide

/-- Nicht-Leerheit: Hat der Vorgänger 1995 gekauft, ist das Grundstück beim Erben (2026) Altvermögen
    (pauschal, bei Veräußerung ab 2027 80 Prozent, bis 2026 86); bei Umwidmung 30 Prozent (bis 2026 40). Hat der Vorgänger 2010 gekauft, ermittelt der Erbe
    nach Abs 3. Kauft der Erbe selbst 2026 das Grundstück vom Vorgänger aus 1995, zählt sein eigener Kauf. -/
theorem beispiel_erbe :
    ermittlung beispielStichtag false (.unentgeltlich (monatNr 2026 3) (.entgeltlich (monatNr 1995 6)))
      = .altPauschal ∧
    ermittlung beispielStichtag true (.unentgeltlich (monatNr 2026 3) (.entgeltlich (monatNr 1995 6)))
      = .altUmgewidmet ∧
    ermittlung beispielStichtag false (.unentgeltlich (monatNr 2026 3) (.entgeltlich (monatNr 2010 6)))
      = .tatsaechlich ∧
    ermittlung beispielStichtag false (.entgeltlich (monatNr 2026 3)) = .tatsaechlich := by
  decide

/-- Nicht-Leerheit: Betrieb, einzelnes Wirtschaftsgut aus betrieblichem Anlass, ohne Anlass. -/
theorem beispiel_uebernahme :
    wertansatz .betrieb 8000000 20000000 = .buchwert 8000000 ∧
    wertansatz .einzelnesAusBetrieblichemAnlass 8000000 20000000 = .fiktiveAnschaffungskosten 20000000 ∧
    wertansatz .einzelnesOhneAnlass 8000000 20000000 = .einlage := by
  decide

end AustrianLawLean.EStG.Unentgeltlich
