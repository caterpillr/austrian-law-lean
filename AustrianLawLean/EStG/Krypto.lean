import AustrianLawLean.EStG.Kapitalertraege

/-!
# Einkünfte aus Kryptowährungen (§§ 27, 27a, 27b, 31 EStG 1988; § 124b Z 384)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. EStG 1988 § 27b (`NOR40254900`), § 27
(`NOR40282696`), § 27a (`NOR40263362`), § 31 (`NOR40137548`), § 124b (`NOR40282710`), § 20
(`NOR40248368`).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 27 `NOR40278425`, § 124b `NOR40280839`.

Zitate:
* **§ 27b Abs 1 EStG:** „Einkünfte aus Kryptowährungen (Abs. 4) sind laufende Einkünfte (Abs. 2) und
  Einkünfte aus realisierten Wertsteigerungen (Abs. 3).“
* **§ 27b Abs 2 EStG:** „Zu den laufenden Einkünften aus Kryptowährungen gehören 1. Entgelte für die
  Überlassung von Kryptowährungen und 2. der Erwerb von Kryptowährungen durch einen technischen Prozess,
  bei dem Leistungen zur Transaktionsverarbeitung zur Verfügung gestellt werden. Keine laufenden
  Einkünfte stellen die erworbenen Kryptowährungen dar, wenn – die Leistung zur Transaktionsverarbeitung
  vorwiegend im Einsatz von vorhandenen Kryptowährungen besteht (Staking) oder – die Kryptowährungen
  unentgeltlich (Airdrops) oder für lediglich unwesentliche sonstige Leistungen (Bounties) übertragen
  werden, oder – dem Steuerpflichtigen Kryptowährungen im Rahmen einer Abspaltung von der
  ursprünglichen Blockchain zugehen (Hardfork). Die in diesen Fällen erworbenen Kryptowährungen sind
  nach Maßgabe des Abs. 3 zu besteuern.“
* **§ 27b Abs 3 EStG:** „Zu den Einkünften aus realisierten Wertsteigerungen von Kryptowährungen
  gehören Einkünfte aus 1. der Veräußerung sowie 2. dem Tausch gegen andere Wirtschaftsgüter und
  Leistungen, einschließlich gesetzlich anerkannter Zahlungsmittel. Der Tausch einer Kryptowährung gegen
  eine andere Kryptowährung stellt keine Realisierung dar; damit in Zusammenhang stehende Aufwendungen
  sind steuerlich unbeachtlich. Die Überlassung einer Kryptowährung im Sinne des Abs. 2 Z 1 stellt keinen
  Tausch dar.“
* **§ 27b Abs 4 EStG:** „Eine Kryptowährung ist eine digitale Darstellung eines Werts, die von keiner
  Zentralbank oder öffentlichen Stelle emittiert wurde oder garantiert wird und nicht zwangsläufig an
  eine gesetzlich festgelegte Währung angebunden ist und die nicht den gesetzlichen Status einer Währung
  oder von Geld besitzt, aber von natürlichen oder juristischen Personen als Tauschmittel akzeptiert
  wird und die auf elektronischem Wege übertragen, gespeichert und gehandelt werden kann.“
* **§ 27a Abs 1 Z 2 EStG:** „Einkünfte aus Kapitalvermögen unterliegen […] 2. in allen anderen Fällen
  einem besonderen Steuersatz von 27,5% und sind bei der Berechnung der Einkommensteuer des
  Steuerpflichtigen weder beim Gesamtbetrag der Einkünfte noch beim Einkommen (§ 2 Abs. 2) zu
  berücksichtigen, sofern nicht die Regelbesteuerung (Abs. 5) anzuwenden ist.“
* **§ 27a Abs 3 Z 4 EStG:** „Bei Kryptowährungen (§ 27 Abs. 4a): a) Bei den laufenden Einkünften aus
  Kryptowährungen (§ 27b Abs. 2) die bezogenen Kryptowährungen bzw. sonstigen Entgelte. b) Bei den
  Einkünften aus realisierten Wertsteigerungen von Kryptowährungen (§ 27b Abs. 3) – der Unterschiedsbetrag
  zwischen dem Veräußerungserlös und den Anschaffungskosten;“
* **§ 27a Abs 4 Z 2 und Z 5 EStG:** „Bei Wirtschaftsgütern und Derivaten im Sinne des § 27 Abs. 3 und 4,
  auf deren Erträge ein besonderer Steuersatz gemäß Abs. 1 anwendbar ist, sind die Anschaffungskosten
  ohne Anschaffungsnebenkosten anzusetzen.“ und „5. Besteht die Leistung zur Transaktionsverarbeitung
  vorwiegend im Einsatz von vorhandenen Kryptowährungen (Staking), werden Kryptowährungen unentgeltlich
  (Airdrops) oder für lediglich unwesentliche sonstige Leistungen (Bounties) übertragen oder gehen
  Kryptowährungen im Rahmen einer Abspaltung von der ursprünglichen Blockchain zu (Hardfork), ist für die
  erhaltenen Kryptowährungen von Anschaffungskosten von Null auszugehen.“
* **§ 27a Abs 6 Satz 2 EStG:** „Abs. 1 gilt nicht für Einkünfte aus realisierten Wertsteigerungen von
  Kapitalvermögen, aus Derivaten und Kryptowährungen, wenn die Erzielung solcher Einkünfte einen
  Schwerpunkt der betrieblichen Tätigkeit darstellt.“
* **§ 20 Abs 2 EStG:** „Weiters dürfen bei der Ermittlung der Einkünfte Aufwendungen und Ausgaben nicht
  abgezogen werden, soweit sie in unmittelbarem wirtschaftlichen Zusammenhang stehen mit […] 3. a)
  Einkünften im Sinne des § 27 Abs. 4a, auf die der besondere Steuersatz gemäß § 27a Abs. 1 Z 2
  angewendet wird […]“
* **§ 27 Abs 8 EStG:** „Der Verlustausgleich ist nur nach Maßgabe der folgenden Vorschriften zulässig: 1.
  Verluste aus Einkünften nach Abs. 3, 4 und 4a können nicht mit Zinserträgen aus Geldeinlagen und
  sonstigen Geldforderungen bei Kreditinstituten im Sinne des § 27a Abs. 1 Z 1 sowie mit Zuwendungen
  gemäß Abs. 5 Z 7 ausgeglichen werden. 2. Verlustanteile aus der Beteiligung an einem Unternehmen als
  stiller Gesellschafter sowie aus der Beteiligung nach Art eines stillen Gesellschafters dürfen nicht
  mit anderen Einkünften ausgeglichen werden. Sie sind in Folgejahren mit Gewinnanteilen aus derselben
  Beteiligung zu verrechnen. 3. Einkünfte aus Kapitalvermögen, auf die ein besonderer Steuersatz gemäß
  § 27a Abs. 1 anwendbar ist, können nicht mit Einkünften aus Kapitalvermögen ausgeglichen werden, für
  die diese besonderen Steuersätze gemäß § 27a Abs. 2 nicht gelten. 4. Nicht ausgeglichene Verluste aus
  Kapitalvermögen dürfen nicht mit Einkünften aus anderen Einkunftsarten ausgeglichen werden. Die
  vorstehenden Regelungen über den Verlustausgleich gelten auch im Falle der Regelbesteuerung gemäß
  § 27a Abs. 5.“
* **§ 31 Abs 1 bis 4 EStG:** „(1) Spekulationsgeschäfte sind Veräußerungsgeschäfte von Wirtschaftsgütern
  des Privatvermögens, wenn die Einkünfte nicht gemäß § 27 oder § 30 steuerlich zu erfassen sind und der
  Zeitraum zwischen Anschaffung und Veräußerung nicht mehr als ein Jahr beträgt. Bei unentgeltlich
  erworbenen Wirtschaftsgütern ist auf den Anschaffungszeitpunkt des Rechtsvorgängers abzustellen. Bei
  Tauschvorgängen ist § 6 Z 14 sinngemäß anzuwenden. (2) Als Einkünfte sind der Unterschiedsbetrag
  zwischen dem Veräußerungserlös einerseits und den Anschaffungskosten und den Werbungskosten
  andererseits anzusetzen. (3) Die Einkünfte aus Spekulationsgeschäften bleiben steuerfrei, wenn sie
  insgesamt im Kalenderjahr 440 Euro nicht übersteigen. (4) Führen Spekulationsgeschäfte in einem
  Kalenderjahr insgesamt zu einem Verlust, ist dieser nicht ausgleichsfähig (§ 2 Abs. 2).“
* **§ 124b Z 384 lit a EStG** (Auszug): „[…] § 27 Abs. 1, Abs. 4a, Abs. 6 und Abs. 8, […] § 27b, […]
  jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 10/2022, treten mit 1. März 2022 in Kraft und
  sind erstmals auf Kryptowährungen anzuwenden, die nach dem 28. Februar 2021 angeschafft wurden.“
* **§ 124b Z 384 lit b EStG:** „Werden Kryptowährungen, die vor dem 1. März 2021 angeschafft wurden,
  nach dem 28. Februar 2022 zur Erzielung laufender Einkünfte aus Kryptowährungen gemäß § 27b Abs. 2
  oder zum Erwerb von Kryptowährungen gemäß § 27b Abs. 2 zweiter Satz verwendet, ist bereits § 27b Abs. 2
  anzuwenden und die erworbenen Kryptowährungen gelten als nach dem 28. Februar 2021 angeschafft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** EStR 2000 Rz 6178ab (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 20.2.3a.2.2.2, Kapitelfassung ab 21. 4. 2026; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/estr-2000/rz-6178ab`; Quelle: Bundesministerium für Finanzen, Findok):
* **EStR 2000 Rz 6178ab:** „Gemäß § 27b Abs. 3 Z 2 zweiter Satz EStG 1988 stellt der Tausch einer Kryptowährung gegen eine andere Kryptowährung keine Realisierung dar. In diesem Fall sind die Anschaffungskosten der eingetauschten Kryptowährung auf die erhaltene Kryptowährung zu übertragen; die gesamte Wertsteigerung wird dadurch erst im Rahmen einer späteren Realisierung der erhaltenen Kryptowährung erfasst. Dies gilt jedoch nur, soweit sowohl die hingegebene als auch die erhaltene Kryptowährung die Voraussetzungen des § 27b Abs. 4 EStG 1988 erfüllen.“ Verhältnis zum modellierten Gesetz (§ 27b Abs 3 Satz 2 und Abs 4 EStG 1988, `NOR40254900`): **deckt** die Steuerneutralität des Krypto-zu-Krypto-Tausches und **ergänzt** den Wortlaut um die ausdrückliche Übertragung der Anschaffungskosten sowie die Ausgrenzung von Nicht-Kryptowährungen (wie NFTs) und baren Zuzahlungen.

## Rechtsprechung

Abfragen: `ris.py judikatur "EStG 1988 §27b" --gericht Vwgh` (0 Treffer) und `"EStG 1988 §31"` (55
Treffer, zehn gesehen: Rechtssätze zu Grundstücken und Beteiligungen, keiner zu Kryptowährungen).
Keine Rechtsprechung zu dem hier Modellierten gefunden. Der Altbestand-Teil (Spekulationsfrist nach
§ 31) ist eine **Anwendung** des Wortlauts auf Kryptowährungen, die vor dem 1. März 2021 angeschafft
wurden; dass § 31 für sie gilt, folgt aus § 124b Z 384 lit a in Verbindung mit § 31 Abs 1 („nicht
gemäß § 27 … zu erfassen“), ist aber im Wortlaut nicht ausdrücklich gesagt.

## Befunde

* **Wer früh gekauft hat, zahlt nach einem Jahr nichts (`altbestand_nach_einem_jahr_steuerfrei`)**,
  wer nach dem 28. Februar 2021 gekauft hat, zahlt auf den Gewinn immer, auch nach Jahren
  (`neubestand_haltedauer_egal`). Die Haltefrist von einem Jahr gibt es nur im Altbestand.
* **Krypto gegen Krypto ist nie ein Steuerfall (`krypto_tausch_keine_realisierung`)**, auch nicht,
  wenn dabei Gewinn anfällt; Krypto gegen Euro, Waren oder Leistungen schon
  (`verkauf_und_tausch_gegen_gut_gleich`). Gebühren und andere Aufwendungen sind unbeachtlich
  (`nebenkosten_unbeachtlich`): beim Tausch Krypto gegen Krypto nach § 27b Abs 3 Satz 2, beim Verkauf
  und beim Tausch gegen Güter nach § 20 Abs 2 Z 3 lit a (nur für das Neubestandsregime; im Altbestand
  zählen nach § 31 Abs 2 Werbungskosten, die das Modell nicht abzieht).
* **Staking, Airdrop, Bounty und Hardfork lösen beim Erhalt nichts aus, aber beim Verkauf wird der
  ganze Erlös besteuert (`airdrop_voll_steuerpflichtig`)**; bei Mining und Entgelten für die
  Überlassung sind die Einkünfte der Wert beim Zufluss, derselbe Betrag ist dann Anschaffungskosten
  (`erwerb_einkuenfte_gleich_anschaffungskosten`), sofortiger Verkauf zum selben Kurs bringt null.
* **Ein Verlust aus Kryptowährungen gleicht Dividenden aus, aber keine Sparzinsen
  (`krypto_verlust_gegen_dividende`, `krypto_verlust_nicht_gegen_sparzinsen`)** und nichts aus
  anderen Einkunftsarten (`nie_gegen_andere_einkunftsart`); ein nicht ausgeglichener Verlustrest darf
  nicht mit anderen Einkunftsarten verrechnet werden (`ausgleich_summe_bleibt`,
  `ausgleich_eines_null`). Gilt im Modell mit den vier Ertragsarten aus
  `EStG/Kapitalertraege`.
* **Der Steuersatz beträgt 27,5 %, außer die Krypto-Geschäfte sind Schwerpunkt der betrieblichen
  Tätigkeit (`besteuerung_privat`, `besteuerung_schwerpunkt_betrieb`)**; die Regelbesteuerungsoption
  verwendet `Kapitalertraege.optionLohnt`.

**Annahmen:** Beträge in Cent, die Steuer wird auf volle Cent abgerundet. Die Haltedauer des
Altbestands ist in ganzen Monaten gerechnet („nicht mehr als ein Jahr“ heißt im Modell höchstens 12
Monate). Die Fortführung der Anschaffungskosten beim Tausch Krypto gegen Krypto steht nicht im
Wortlaut des § 27b; sie ist die Folge der fehlenden Realisierung und im Modell nicht eigens
ausgerechnet.

## Nicht modelliert

* Die zeitliche Anwendung der Erwerbsregeln des § 27b Abs 2: `laufend` gilt im Modell ohne
  Zeitpunkt. Nach § 124b Z 384 lit a gilt § 27b erst für nach dem 28. Februar 2021 angeschaffte
  Kryptowährungen, nach lit b wird bei der Verwendung älterer Bestände zur Erzielung laufender
  Einkünfte nach dem 28. Februar 2022 schon § 27b Abs 2 angewendet (die erworbenen Einheiten gelten dann
  als Neubestand), und nach lit c können Einkünfte aus Realisierungen vom 1. Jänner bis 28. Februar
  2022 auf Antrag schon nach § 27b behandelt werden. Weder lit b noch lit c sind modelliert; beides
  ist kein Wahlrecht über das Regime der Anschaffung, sondern Übergangsrecht für 2022.
* Die Einstufung, ob etwas eine Kryptowährung im Sinn des § 27b Abs 4 ist (Begriff, Parameter des
  Aufrufers; der Wortlaut steht oben), und die Abgrenzung Staking gegen Mining im Einzelfall
  (`Erwerb` ist die Eingabe).
* Einschränkung des Besteuerungsrechts (§ 27a Abs 3 Z 4 lit b zweiter Teilstrich), Betriebsvermögen
  jenseits des Schwerpunkts, Verlustausgleich mit Stiftungszuwendungen und stillen Beteiligungen im
  Detail (§ 27 Abs 8 Z 1, 2), Verlustausgleichsoption (§ 97 Abs 2), Alleinverdiener- und
  Kinderabsetzbetrag bei der Regelbesteuerungsoption (§ 27a Abs 5 Satz 2).
* Altbestand: Werbungskosten im Detail, Spekulationsgeschäfte mit mehreren Einheiten
  (Reihenfolge: `KryptowaehrungsVO/Anschaffungskosten`), tagesgenaue Fristberechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 27a, 27b, 31 EStG, § 124b Z 384 | `krypto_tausch_keine_realisierung`, `altbestand_nach_einem_jahr_steuerfrei`, `krypto_verlust_nicht_gegen_sparzinsen`, `airdrop_voll_steuerpflichtig`

namespace AustrianLawLean.EStG.Krypto

open Kapitalertraege

/-! ## Erwerb: laufende Einkünfte und Erwerb ohne Einkünfte -/

/-- Wie Kryptowährungen erworben werden, soweit es § 27b Abs 2 betrifft. -/
inductive Erwerb where
  /-- § 27b Abs 2 Z 1: Entgelt für die Überlassung von Kryptowährungen. -/
  | entgeltUeberlassung
  /-- § 27b Abs 2 Z 2: Erwerb durch einen technischen Prozess, bei dem Leistungen zur
      Transaktionsverarbeitung zur Verfügung gestellt werden (Mining), soweit nicht Staking. -/
  | transaktionsverarbeitung
  /-- § 27b Abs 2 Satz 2, erster Teilstrich: Staking. -/
  | staking
  /-- § 27b Abs 2 Satz 2, zweiter Teilstrich: unentgeltliche Übertragung (Airdrop). -/
  | airdrop
  /-- § 27b Abs 2 Satz 2, zweiter Teilstrich: Übertragung für unwesentliche Leistungen (Bounty). -/
  | bounty
  /-- § 27b Abs 2 Satz 2, dritter Teilstrich: Zugang bei Abspaltung der Blockchain (Hardfork). -/
  | hardfork
  deriving DecidableEq, Repr

/-- § 27b Abs 2: Sind die erworbenen Kryptowährungen laufende Einkünfte? Bei Staking, Airdrop,
    Bounty und Hardfork nicht (sie werden erst nach Abs 3 besteuert). -/
def laufend : Erwerb → Bool
  | .entgeltUeberlassung => true
  | .transaktionsverarbeitung => true
  | .staking => false
  | .airdrop => false
  | .bounty => false
  | .hardfork => false

/-- § 27a Abs 3 Z 4 lit a: laufende Einkünfte sind die bezogenen Kryptowährungen, bewertet im
    Zuflusszeitpunkt (`wert`, Cent); sonst keine Einkünfte beim Erwerb. -/
def erwerbEinkuenfte (e : Erwerb) (wert : Nat) : Nat := if laufend e then wert else 0

/-- Anschaffungskosten der erworbenen Kryptowährungen: bei laufenden Einkünften der Wert
    (`KryptowaehrungsVO` § 4 Abs 1), sonst null (§ 27a Abs 4 Z 5). -/
def erwerbAnschaffungskosten (e : Erwerb) (wert : Nat) : Nat := if laufend e then wert else 0

/-! ## Realisierung -/

/-- Vorgang, mit dem eine Kryptowährung weggegeben wird (§ 27b Abs 3). -/
inductive Vorgang where
  /-- § 27b Abs 3 Z 1: Veräußerung, auch gegen gesetzlich anerkannte Zahlungsmittel. -/
  | veraeusserung
  /-- § 27b Abs 3 Z 2: Tausch gegen andere Wirtschaftsgüter und Leistungen. -/
  | tauschGegenGutOderLeistung
  /-- § 27b Abs 3 Satz 2: Tausch gegen eine andere Kryptowährung. -/
  | tauschGegenKrypto
  /-- § 27b Abs 3 Satz 3: Überlassung nach Abs 2 Z 1 (kein Tausch). -/
  | ueberlassung
  deriving DecidableEq, Repr

/-- Ergebnis einer Weitergabe. -/
inductive Realisierung where
  /-- Keine Realisierung: keine Einkünfte jetzt (nicht dasselbe wie Gewinn null). -/
  | keineRealisierung
  /-- Einkünfte aus realisierter Wertsteigerung in Cent, auch negativ (Verlust). -/
  | einkuenfte (cent : Int)
  deriving DecidableEq, Repr

/-- § 27b Abs 3: Ist der Vorgang eine Realisierung? Nur Veräußerung und Tausch gegen Güter oder
    Leistungen; Krypto gegen Krypto und Überlassung nicht. -/
def istRealisierung : Vorgang → Bool
  | .veraeusserung => true
  | .tauschGegenGutOderLeistung => true
  | .tauschGegenKrypto => false
  | .ueberlassung => false

/-- § 27b Abs 3 und § 27a Abs 3 Z 4 lit b, Abs 4 Z 2: Einkünfte sind Erlös minus Anschaffungskosten;
    Anschaffungsnebenkosten und Aufwendungen (`nebenkosten`, Cent) bleiben unbeachtlich. -/
def realisierung (v : Vorgang) (erloes anschaffungskosten _nebenkosten : Nat) : Realisierung :=
  if istRealisierung v then .einkuenfte ((erloes : Int) - anschaffungskosten) else .keineRealisierung

/-! ## Steuersatz -/

/-- § 27a Abs 1 Z 2 und Abs 6 Satz 2: besonderer Steuersatz 27,5 %, außer die Erzielung der Einkünfte
    ist Schwerpunkt der betrieblichen Tätigkeit; dann gilt der allgemeine Tarif. -/
def besteuerungKrypto (schwerpunktBetrieb : Bool) : Besteuerung :=
  if schwerpunktBetrieb then .tarif else .besonderer 275

/-- Steuer mit dem besonderen Satz auf Einkünfte in Cent (27,5 %, abgerundet); Verluste ergeben null. -/
def steuer (einkuenfte : Int) : Nat := einkuenfte.toNat * 275 / 1000

/-! ## Altbestand: Anschaffung vor dem 1. März 2021 -/

/-- Anschaffung vor dem 1. März 2021 (§ 124b Z 384 lit a: „nach dem 28. Februar 2021“ ist neu). -/
def altbestand (jahr monat : Nat) : Bool := decide (jahr < 2021 ∨ (jahr = 2021 ∧ monat < 3))

/-- Rechtsregime einer Veräußerung. -/
inductive Regime where
  /-- Angeschafft nach dem 28. Februar 2021: § 27b, § 27a (27,5 %). -/
  | kapitalvermoegen
  /-- Altbestand: Spekulationsgeschäft nach § 31, Tarif. -/
  | spekulationsgeschaeft
  deriving DecidableEq, Repr

/-- Regime nach Anschaffungsmonat. -/
def regime (jahr monat : Nat) : Regime :=
  if altbestand jahr monat then .spekulationsgeschaeft else .kapitalvermoegen

/-- § 31 Abs 3 und 4 auf die Summe der Spekulationsgeschäfte eines Kalenderjahres (Cent):
    Freigrenze von 440 Euro (steuerfrei, wenn die Summe „nicht übersteigt“; sonst der ganze Betrag),
    ein Verlust ist nicht ausgleichsfähig (null). -/
def spekulationEinkuenfte (summe : Int) : Nat := if 44000 < summe then summe.toNat else 0

/-- Steuerpflichtige Einkünfte aus einer einzigen Veräußerung nach dem Recht, das nach dem
    Anschaffungsmonat gilt. `haltemonate`: Monate zwischen Anschaffung und Veräußerung.
    Altbestand (§ 31 Abs 1): nur bei höchstens 12 Monaten ein Spekulationsgeschäft; Ergebnis vor der
    Freigrenze des § 31 Abs 3 (die gilt je Kalenderjahr, siehe `spekulationEinkuenfte`). Neubestand:
    Erlös minus Anschaffungskosten, unabhängig von der Haltedauer. -/
def veraeusserungEinkuenfte (jahr monat haltemonate : Nat) (erloes ak : Nat) : Int :=
  match regime jahr monat with
  | .kapitalvermoegen => (erloes : Int) - ak
  | .spekulationsgeschaeft => if haltemonate ≤ 12 then (erloes : Int) - ak else 0

/-! ## Verlustausgleich (§ 27 Abs 8) -/

/-- Quelle von Einkünften aus Kapitalvermögen im Sinn von § 27 Abs 8. -/
inductive Quelle where
  /-- Einer der Erträge aus `EStG/Kapitalertraege`. -/
  | ertrag (e : Ertrag)
  /-- Einkünfte aus realisierten Wertsteigerungen, Derivaten und Kryptowährungen (§ 27 Abs 3, 4 und 4a;
      Wertpapiere und Krypto werden in § 27 Abs 8 gleich behandelt), mit besonderem Steuersatz. -/
  | realisierung
  /-- Einkünfte aus anderen Einkunftsarten. -/
  | andereEinkunftsart
  deriving DecidableEq, Repr

/-- Gilt der besondere Steuersatz des § 27a Abs 1 (Abs 8 Z 3)? -/
def besonderer : Quelle → Bool
  | .ertrag e => match besteuerung e with | .besonderer _ => true | .tarif => false
  | .realisierung => true
  | .andereEinkunftsart => false

/-- § 27 Abs 8: Darf ein Verlust aus `verlust` mit Einkünften aus `gewinn` ausgeglichen werden?
    Z 4: nie mit anderen Einkunftsarten; Z 2: Verlust aus stiller Beteiligung nicht; Z 1: Verlust aus
    Abs 3, 4 und 4a (Wertpapiere, Derivate, Krypto) nicht mit Zinsen aus Geldeinlagen bei Kreditinstituten; Z 3: besonderer Satz nur
    mit besonderem Satz. -/
def ausgleichbar (verlust gewinn : Quelle) : Bool :=
  match verlust, gewinn with
  | .andereEinkunftsart, _ => false
  | _, .andereEinkunftsart => false
  | .ertrag .stilleBeteiligung, _ => false
  | .realisierung, .ertrag .geldeinlageKreditinstitut => false
  | v, g => besonderer v == besonderer g

/-- § 27 Abs 8 Z 4: Aus Verlust und Gewinn (Cent) werden der steuerpflichtige Gewinnrest und der
    Verlustrest, der nicht mit anderen Einkunftsarten ausgeglichen werden darf. -/
def ausgleich (verlust gewinn : Nat) : Nat × Nat := (gewinn - min verlust gewinn, verlust - min verlust gewinn)

/-! ## Sätze -/

/-- Wer Krypto gegen Krypto tauscht, realisiert nichts, gleich wie hoch Erlös und Kosten sind. -/
theorem krypto_tausch_keine_realisierung (erloes ak nk : Nat) :
    realisierung .tauschGegenKrypto erloes ak nk = .keineRealisierung := rfl

/-- Verkauf gegen Euro und Tausch gegen ein Gut oder eine Leistung sind gleich zu behandeln. -/
theorem verkauf_und_tausch_gegen_gut_gleich (erloes ak nk nk' : Nat) :
    realisierung .veraeusserung erloes ak nk = realisierung .tauschGegenGutOderLeistung erloes ak nk' :=
  rfl

/-- Nebenkosten und Aufwendungen ändern nichts am Ergebnis. -/
theorem nebenkosten_unbeachtlich (v : Vorgang) (erloes ak nk nk' : Nat) :
    realisierung v erloes ak nk = realisierung v erloes ak nk' := rfl

/-- Die Überlassung einer Kryptowährung ist keine Realisierung. -/
theorem ueberlassung_keine_realisierung (erloes ak nk : Nat) :
    realisierung .ueberlassung erloes ak nk = .keineRealisierung := rfl

/-- Was beim Erwerb als laufende Einkünfte versteuert wird, sind zugleich die Anschaffungskosten;
    sonst ist beides null. So wird derselbe Wert nicht zweimal besteuert. -/
theorem erwerb_einkuenfte_gleich_anschaffungskosten (e : Erwerb) (w : Nat) :
    erwerbEinkuenfte e w = erwerbAnschaffungskosten e w := rfl

/-- Verkauft man erhaltene Kryptowährungen sofort zum Wert des Zuflusses, entsteht aus
    laufenden Einkünften kein weiterer Gewinn. -/
theorem laufend_sofortverkauf_ohne_gewinn (e : Erwerb) (h : laufend e = true) (w : Nat) :
    realisierung .veraeusserung w (erwerbAnschaffungskosten e w) 0 = .einkuenfte 0 := by
  simp [realisierung, istRealisierung, erwerbAnschaffungskosten, h]

/-- Airdrop, Staking, Bounty und Hardfork: Beim Erwerb keine Einkünfte, später wird der ganze Erlös
    besteuert (Anschaffungskosten null). -/
theorem airdrop_voll_steuerpflichtig (e : Erwerb) (h : laufend e = false) (w erloes : Nat) :
    erwerbEinkuenfte e w = 0 ∧
      realisierung .veraeusserung erloes (erwerbAnschaffungskosten e w) 0 = .einkuenfte erloes := by
  simp [erwerbEinkuenfte, erwerbAnschaffungskosten, realisierung, istRealisierung, h]

/-- Altbestand: Nach mehr als zwölf Monaten Haltedauer ist die Veräußerung steuerfrei, gleich wie
    hoch der Gewinn ist. -/
theorem altbestand_nach_einem_jahr_steuerfrei (jahr monat h erloes ak : Nat)
    (ha : altbestand jahr monat = true) (hh : 12 < h) :
    veraeusserungEinkuenfte jahr monat h erloes ak = 0 := by
  have : ¬ h ≤ 12 := by omega
  simp [veraeusserungEinkuenfte, regime, ha, this]

/-- Neubestand: Die Haltedauer spielt keine Rolle. -/
theorem neubestand_haltedauer_egal (jahr monat h h' erloes ak : Nat)
    (ha : altbestand jahr monat = false) :
    veraeusserungEinkuenfte jahr monat h erloes ak = veraeusserungEinkuenfte jahr monat h' erloes ak := by
  simp [veraeusserungEinkuenfte, regime, ha]

/-- Ein Verlust aus Kryptowährungen darf mit Dividenden (besonderer Steuersatz) ausgeglichen werden. -/
theorem krypto_verlust_gegen_dividende : ausgleichbar .realisierung (.ertrag .dividende) = true := by decide

/-- Er darf nicht mit Sparzinsen bei Kreditinstituten (§ 27 Abs 8 Z 1) und nicht mit Einkünften
    ausgeglichen werden, auf die der besondere Satz nicht anwendbar ist (Z 3). -/
theorem krypto_verlust_nicht_gegen_sparzinsen :
    ausgleichbar .realisierung (.ertrag .geldeinlageKreditinstitut) = false ∧
      ausgleichbar .realisierung (.ertrag .privatdarlehen) = false := by decide

/-- Nie mit Einkünften aus anderen Einkunftsarten, in keine Richtung. -/
theorem nie_gegen_andere_einkunftsart (q : Quelle) :
    ausgleichbar q .andereEinkunftsart = false ∧ ausgleichbar .andereEinkunftsart q = false := by
  cases q <;> simp [ausgleichbar]

/-- Der Ausgleich verliert nichts: Gewinnrest plus Verlust ist Verlustrest plus Gewinn. -/
theorem ausgleich_summe_bleibt (v g : Nat) :
    (ausgleich v g).1 + v = (ausgleich v g).2 + g := by
  simp only [ausgleich]; omega

/-- Mindestens eines von beiden ist null: Wer Gewinn und Verlust hat, hat danach nur noch eines. -/
theorem ausgleich_eines_null (v g : Nat) : (ausgleich v g).1 = 0 ∨ (ausgleich v g).2 = 0 := by
  simp only [ausgleich]; omega

/-- Der besondere Steuersatz gilt privat, nicht beim Schwerpunkt der betrieblichen Tätigkeit. -/
theorem besteuerung_privat : besteuerungKrypto false = .besonderer 275 := rfl

theorem besteuerung_schwerpunkt_betrieb : besteuerungKrypto true = .tarif := rfl

/-- Krypto-Einkünfte werden wie Dividenden mit 27,5 % besteuert (Privatperson). -/
theorem krypto_wie_dividende : besteuerungKrypto false = besteuerung .dividende := rfl

/-! ## Beispiele (Nicht-Leerheit) -/

example : laufend .entgeltUeberlassung = true ∧ laufend .transaktionsverarbeitung = true ∧
    laufend .staking = false ∧ laufend .airdrop = false ∧ laufend .bounty = false ∧
    laufend .hardfork = false := by decide

/-- Alle vier Vorgänge: Realisierung ja (Verkauf, Tausch gegen Gut) und nein (Krypto, Überlassung). -/
example : realisierung .veraeusserung 1400000 1000000 500 = .einkuenfte 400000 ∧
    realisierung .tauschGegenGutOderLeistung 100 300 0 = .einkuenfte (-200) ∧
    realisierung .tauschGegenKrypto 1400000 1000000 0 = .keineRealisierung ∧
    realisierung .ueberlassung 1 1 1 = .keineRealisierung := by decide

/-- Altbestand (Jänner 2020) nach 13 Monaten steuerfrei, nach 11 Monaten steuerpflichtig;
    Neubestand (Mai 2022) nach Jahren steuerpflichtig. Stichtag: 28. Februar 2021 ist alt, 1. März neu. -/
example : veraeusserungEinkuenfte 2020 1 13 500000 100000 = 0 ∧
    veraeusserungEinkuenfte 2020 1 11 500000 100000 = 400000 ∧
    veraeusserungEinkuenfte 2022 5 48 500000 100000 = 400000 ∧
    altbestand 2021 2 = true ∧ altbestand 2021 3 = false := by decide

example : spekulationEinkuenfte 44000 = 0 ∧ spekulationEinkuenfte 44001 = 44001 ∧
    spekulationEinkuenfte (-100000) = 0 := by decide

example : steuer 400000 = 110000 ∧ steuer (-5) = 0 := by decide

example : regime 2021 2 = .spekulationsgeschaeft ∧ regime 2021 3 = .kapitalvermoegen := by decide

/-- Die Regelbesteuerungsoption wird über `Kapitalertraege.optionLohnt` geprüft: Ohne anderes
    Einkommen lohnt sie bei 10 000 Euro Gewinn, bei 100 000 Euro sonstigem Einkommen nicht. -/
example : optionLohnt Tarif.tarif2026 0 1000000 = true ∧
    optionLohnt Tarif.tarif2026 10000000 1000000 = false := by decide

example : ausgleichbar .realisierung .realisierung = true ∧
    ausgleichbar (.ertrag .stilleBeteiligung) .realisierung = false ∧
    ausgleich 300 1000 = (700, 0) ∧ ausgleich 1000 300 = (0, 700) := by decide

end AustrianLawLean.EStG.Krypto
