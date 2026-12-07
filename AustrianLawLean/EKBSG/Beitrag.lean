import AustrianLawLean.Energieabgaben.Gemeinsam

/-!
# Energiekrisenbeitrag-Strom: Überschusserlöse, Beitrag, Absetzbetrag und Erhebungszeiträume (EKBSG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (Energiekrisenbeitrag-Strom, EKBSG, BGBl. I Nr. 220/2022, Art 1; zuletzt geändert
durch BGBl. I Nr. 25/2025; tritt mit Ablauf des 31. März 2030 außer Kraft), CC BY 4.0. § 1 (`NOR40268819`), § 2 (`NOR40269945`),
§ 3 (`NOR40268821`), § 4 (`NOR40269946`), § 5 (`NOR40268823`), § 6 (`NOR40268824`), § 12 (`NOR40269949`).

Stand: Das Gesetz **gilt** (Stichtag 7. Dezember 2026); der Erhebungszeitraum 3 (1. April 2025 bis 31. März 2026) ist abgelaufen,
der Beitragsanspruch dafür ist entstanden, der Erhebungszeitraum 4 (1. April 2026 bis 31. März 2027) läuft. Das Modell rechnet die
Erhebungszeiträume 3 bis 7 für Strom nach § 1 Abs 1; für die Erhebungszeiträume 1 und 2 sind nur Sätze, Obergrenzen und
Absetzbeträge als Zahlen enthalten (der Kreis der Energiequellen dort verweist auf § 1 Abs 3 in einer inzwischen nicht mehr
enthaltenen Fassung und ist nicht modelliert).

## Zitate

* **§ 1 Abs 1 und 2 EKBSG:** „Dem Energiekrisenbeitrag-Strom (im Folgenden EKB-S) unterliegt die Veräußerung von im Inland erzeugtem
  Strom aus Windenergie, Solarenergie (Solarthermie und Fotovoltaik), Erdwärme, Wasserkraft, Abfall, Braunkohle, Steinkohle,
  Erdölerzeugnissen, Torf und Biomasse-Brennstoffen ausgenommen Biomethan, durch den Stromerzeuger einschließlich der Realisierung von
  Veräußerungsrechten auf Strom.“ „Der EKB-S ist eine ausschließliche Bundesabgabe.“
* **§ 2 EKBSG** (Auszug): „Vom EKB-S sind befreit 1. die Veräußerung von Strom aus Demonstrationsprojekten gemäß § 7 Abs. 1 Z 7a des
  Elektrizitätswirtschafts- und -organisationsgesetzes 2010 – ElWOG 2010, BGBl. I Nr. 110/2010; 2. die Veräußerung von Strom durch
  einen Erzeuger, dessen Erlöse pro MWh erzeugten Strom bereits aufgrund von staatlichen oder öffentlichen Maßnahmen begrenzt sind;
  […] 3. die Veräußerung von Strom, der als Regelarbeit im Sinne von Art. 2 Z 4 der VO (EU) 2017/2195 […] eingesetzt wird; 4. die
  Veräußerung von Strom, der für Zwecke des Engpassmanagements gemäß § 7 Abs. 1 Z 13a ElWOG 2010 eingesetzt wird; 5. die Veräußerung
  von Strom, der in inländischen Pumpspeicherkraftwerken erzeugt wird.“
* **§ 3 Abs 1 Z 2 und Abs 2 Z 1 und 3 EKBSG:** „die Summe der monatlichen Überschusserlöse aus der Veräußerung von Strom gemäß § 1 Abs. 1,
  die a) nach dem 31. März 2025 und vor dem 1. April 2026 (Erhebungszeitraum 3); b) nach dem 31. März 2026 und vor dem 1. April 2027
  (Erhebungszeitraum 4); c) nach dem 31. März 2027 und vor dem 1. April 2028 (Erhebungszeitraum 5); d) nach dem 31. März 2028 und vor
  dem 1. April 2029 (Erhebungszeitraum 6); e) nach dem 31. März 2029 und vor dem 1. April 2030 (Erhebungszeitraum 7) erzielt wurden.“
  „Überschusserlöse: eine positive Differenz zwischen den Markterlösen des Beitragsschuldners je MWh Strom und der jeweiligen
  Obergrenze für Markterlöse gemäß Z 3.“ „für Überschusserlöse, die nach dem 31. März 2025 erzielt wurden, beträgt die Obergrenze – 90
  Euro je MWh Strom, der in Stromerzeugungsanlagen (§ 5 Abs. 1 Z 1) erzeugt wurde, die vor dem 1. April 2025 in Betrieb genommen
  wurden; – 100 Euro je MWh Strom, der in Stromerzeugungsanlagen (§ 5 Abs. 1 Z 1), erzeugt wurde, die ab dem 1. April 2025 in
  Betrieb genommen werden.“
* **§ 3 Abs 2 Z 3 lit a und b EKBSG:** „für Überschusserlöse, die von 1. Dezember 2022 bis 31. Mai 2023 erzielt wurden, beträgt die
  Obergrenze 140 Euro je MWh Strom;“ „für Überschusserlöse, die nach dem 31. Mai 2023 erzielt wurden, beträgt die Obergrenze 120 Euro
  je MWh Strom;“
* **§ 3 Abs 3 und 5 und Abs 6 EKBSG:** „Liegen die notwendigen direkten Investitions- und Betriebskosten der Energieerzeugung über der
  Obergrenze für Markterlöse, können diese Kosten zuzüglich eines Aufschlags von 20 % der notwendigen, direkten Investitions- und
  Betriebskosten als Obergrenze für Markterlöse angesetzt werden, sofern der Beitragspflichtige die Voraussetzungen nachweist.“ „Der
  EKB-S beträgt 1. für Erhebungszeitraum 1 und 2 90 % der Überschusserlöse 2. für Erhebungszeitraum 3 bis 7 95 % der
  Überschusserlöse.“ „Der EKB-S stellt eine abzugsfähige Betriebsausgabe dar (§ 4 Abs. 4 Einkommensteuergesetz 1988 – EStG 1988, BGBl.
  Nr. 400/1988).“
* **§ 4 Abs 2, 2a, 2b EKBSG:** „Begünstigte Investitionen sind im Erhebungszeitraum 1 im Ausmaß von 50 % der tatsächlichen
  Anschaffungs- und Herstellungskosten als Absetzbetrag zu berücksichtigen. Der Absetzbetrag für begünstigte Investitionen beträgt
  höchstens 36 Euro je MWh Strom bezogen auf die den Markterlösen gemäß § 3 Abs. 2 Z 2 zugrundeliegende gelieferte Menge.“
  „Begünstigte Investitionen sind im Erhebungszeitraum 2 im Ausmaß von 75 % der tatsächlichen Anschaffungs- und Herstellungskosten als
  Absetzbetrag zu berücksichtigen. Dieser Absetzbetrag beträgt höchstens 72 Euro je MWh Strom bezogen auf die den Markterlösen gemäß
  § 3 Abs. 2 Z 2 zugrundeliegende gelieferte Menge.“ „Begünstigte Investitionen sind im Erhebungszeitraum 3 bis 7 im Ausmaß von 75 % der
  tatsächlichen Anschaffungs- und Herstellungskosten als Absetzbetrag zu berücksichtigen. Dieser Absetzbetrag beträgt höchstens 25
  Euro je MWh Strom bezogen auf die den Markterlösen gemäß § 3 Abs. 2 Z 2 zugrundeliegende gelieferte Menge.“
* **§ 5 Abs 1 bis 3 EKBSG** (Auszug): „Beitragsschuldner ist 1. der Betreiber einer Anlage (§ 7 Abs. 1 Z 20 ElWOG 2010) zur Erzeugung von
  Strom gemäß § 1 Abs. 1 mit einer installierten Kapazität von mehr als 1 MW;“ „Der Beitragsanspruch entsteht mit Ablauf des
  Erhebungszeitraumes.“ „5. am 15. Juni 2026 für Erhebungszeitraum 3; 6. am 15. Juni 2027 für Erhebungszeitraum 4; 7. am 15. Juni 2028
  für Erhebungszeitraum 5; 8. am 15. Juni 2029 für Erhebungszeitraum 6; 9. am 15. Juni 2030 für Erhebungszeitraum 7.“
* **§ 6 Abs 2 EKBSG:** „Der Beitragsschuldner hat jeweils bis zum Ablauf des 15. Dezember für die Erhebungszeiträume 3 bis 7 eine
  Vorauszahlung für den gesamten Erhebungszeitraum zu leisten. Die Vorauszahlung beruht für die Monate April bis November des
  jeweiligen Erhebungszeitraums auf den tatsächlichen monatlichen Überschusserlösen und ist für die Monate Dezember bis März jeweils
  aufgrund des durchschnittlichen für die Monate Oktober und November maßgeblichen Werts zu berechnen.“
* **§ 12 EKBSG:** „Dieses Bundesgesetz tritt mit Ablauf des 31. März 2030 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EKBSG" --gericht Vwgh --text`: 5 Treffer (Rechtssätze aus einem Erkenntnis). VfGH: 0 Treffer zur Norm
„EKBSG“ (das Erkenntnis VfGH 11. Dezember 2024, E 1757/2024 wird im VwGH zitiert und wurde nicht im Volltext gelesen).

* **VwGH Ro 2025/16/0009, 15. Dezember 2025** (`ECLI:AT:VWGH:2025:RO2025160009.J01`, Serie, Ro 2025/16/0010 und 0012, Ra 2025/16/0047
  und weitere am 18. Dezember 2025 im gleichen Sinn): »Nach der Systematik der EU-NotfallmaßnahmenVO hat die Anwendung der Obergrenze
  für Markterlöse nicht für einen - wie auch immer festgelegten - Durchrechnungszeitraum, sondern transaktionsbezogen zu erfolgen
  […]. Die Bestimmungen des § 3 Abs. 1 und 2 EKBSG sehen vor, dass die Bemessungsgrundlage für den EKB-S die Summe der monatlichen
  Überschusserlöse ist […]. Dabei ist nicht erkennbar, warum diese Art der Ermittlung vor dem Hintergrund der Vorgaben der
  EU-NotfallmaßnahmenVO unsachlich sein soll.« Weitere Rechtssätze: Das EKBSG setzt die Verordnung unionsrechtskonform um (`J15`); die
  Belastungsentscheidung ist sachlich gerechtfertigt (`J08`, dort unter Berufung auf VfGH 11. Dezember 2024, E 1757/2024).

## Befunde

* **Die Überschusserlöse werden monatlich ermittelt, nicht über einen Zeitraum (`monatsweise_ge_jahr`):** Ein Monat mit Markterlösen unter der
  Obergrenze gleicht einen Monat darüber nicht aus. Die monatsweise Summe ist nie kleiner als der Überschuss über den ganzen Zeitraum;
  der VwGH hält diese Ermittlung für sachlich (Ro 2025/16/0009). Ein Beispiel mit zwei Monaten zeigt den Unterschied
  (`beispiel_zwei_monate`).
* **Die Beitragshöhe liegt bei 95 % der Überschusserlöse, die Obergrenze bei 90 Euro je MWh für Altanlagen (`satz_ez3`,
  `obergrenzen_je_zeitraum`):** Der Beitrag ist damit fast die gesamte Überschusserlöse; der Absetzbetrag für Investitionen mindert
  ihn höchstens um 75 % der Kosten und um 25 Euro je MWh der gelieferten Menge (`absetzbetrag_hoechstens`).
* **Im ersten Quartal 2025 gibt es keinen Erhebungszeitraum (`ez_luecke_2025`):** Der Erhebungszeitraum 2 endet am 31. Dezember 2024, der
  Erhebungszeitraum 3 beginnt am 1. April 2025; Erlöse von Jänner bis März 2025 gehören zu keinem.
* **Wer im Erhebungszeitraum eine Anlage über 1 MW betreibt, schuldet den Beitrag, auch wenn er nichts über der Obergrenze erlöst
  (`beitragsschuldner`):** Der Beitrag beträgt dann null; ob dann Pflichten (etwa die Vorauszahlung nach § 6 Abs 2) bestehen, ist nicht modelliert
  (Wortlaut: Schuldner ist der Betreiber; die Höhe richtet sich nach den Überschusserlösen).
* **Der Beitrag ist abzugsfähig, der Energiekrisenbeitrag für fossile Energieträger nicht:** § 3 Abs 6 EKBSG (abzugsfähige
  Betriebsausgabe) gegen § 3 Abs 2 EKBFG (nicht abzugsfähig), siehe `EKBFG.Beitrag.abzugsfaehig`.

**Annahme 1 (Kosten-Obergrenze):** Die Obergrenze nach § 3 Abs 3 (Kosten zuzüglich 20 %) wird in Cent je MWh angesetzt und auf ganze Cent
abgerundet; das Gesetz sagt zur Rundung nichts (Abweichung höchstens ein Cent je MWh).

**Annahme 2 (Absetzbetrag):** Der Absetzbetrag wird vom Beitrag abgezogen, soweit dieser reicht; ein Überhang verfällt (das Gesetz sieht keine
Gutschrift vor: „kann abgezogen werden“ vom „fälligen Betrag“).

**Annahme 3 (Befreiung nach § 2 Z 2):** Die Befreiung erfasst nur das Ausmaß, in dem die Erlöse begrenzt sind (Wortlaut „im Ausmaß“); das
Modell behandelt sie als Ja/Nein für die ganze Veräußerung.

## Nicht modelliert

* Die Energiequellen im Einzelnen (Biomethan, Anlagen mit Inbetriebnahme, Anlagenbegriff nach § 7 Abs 1 Z 20 ElWOG 2010); die Markterlöse
  (Derivate, verbundene Unternehmen nach § 3 Abs 4); Strombezugsrechte (§ 5 Abs 1 Z 2).
* Die Zurechnung begünstigter Investitionen bei verbundenen Unternehmen (§ 4 Abs 1); die Erhebung im Einzelnen (Plausibilitätsprüfung nach
  § 7, Aufzeichnungen nach § 8, Verordnungen nach § 9); die Fälligkeiten der Erhebungszeiträume 1 und 2.
* Die Erhebungszeiträume 1 und 2 im Übrigen (Kreis der Energiequellen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EKBSG.Beitrag

open Energieabgaben.Gemeinsam

/-! ## Gegenstand, Schuldner, Befreiungen -/

/-- Die Energiequellen nach § 1 Abs 1 EKBSG (Erhebungszeiträume 3 bis 7) und alle anderen. -/
inductive Energiequelle where
  | wind
  | solar
  | erdwaerme
  | wasserkraft
  | abfall
  | braunkohle
  | steinkohle
  | erdoelerzeugnisse
  | torf
  /-- Biomasse-Brennstoffe ausgenommen Biomethan. -/
  | biomasseOhneBiomethan
  /-- Jede andere Quelle (etwa Erdgas, Kernenergie, Biomethan). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Die Veräußerung von im Inland erzeugtem Strom aus den genannten Quellen unterliegt dem Beitrag. -/
def unterliegt : Energiequelle → Bool
  | .sonstige => false
  | _ => true

/-- § 5 Abs 1 Z 1: Beitragsschuldner ist der Betreiber einer Anlage mit einer installierten Kapazität von mehr als 1 MW
    (`kapazitaetKw` in Kilowatt, 1 MW sind 1 000 kW). -/
def beitragsschuldner (kapazitaetKw : Nat) : Bool := decide (1000 < kapazitaetKw)

/-- Die Befreiungsgründe des § 2 (Z 1 bis 5) als Merkmale einer Veräußerung. -/
structure Veraeusserung where
  /-- Z 1: Strom aus Demonstrationsprojekten. -/
  demonstrationsprojekt : Bool
  /-- Z 2: Die Erlöse pro MWh sind bereits durch staatliche oder öffentliche Maßnahmen begrenzt (Annahme 3). -/
  erloeseBegrenzt : Bool
  /-- Z 3: Als Regelarbeit eingesetzt. -/
  regelarbeit : Bool
  /-- Z 4: Für Zwecke des Engpassmanagements eingesetzt. -/
  engpassmanagement : Bool
  /-- Z 5: In inländischen Pumpspeicherkraftwerken erzeugt. -/
  pumpspeicher : Bool
  deriving DecidableEq, Repr

/-- Keiner der Befreiungsgründe. -/
def Veraeusserung.keine : Veraeusserung := ⟨false, false, false, false, false⟩

/-- § 2: Die Veräußerung ist befreit, wenn einer der fünf Gründe vorliegt. -/
def befreit (v : Veraeusserung) : Bool :=
  v.demonstrationsprojekt || v.erloeseBegrenzt || v.regelarbeit || v.engpassmanagement || v.pumpspeicher

/-! ## Erhebungszeiträume, Obergrenzen, Sätze -/

/-- Der Erhebungszeitraum (1 bis 7) eines Monats `z`, in dem Überschusserlöse erzielt wurden: 1: Dezember 2022 bis Dezember 2023, 2: Jahr
    2024, 3 bis 7: je 1. April bis 31. März ab 2025 (EZ 3 April 2025 bis März 2026 … EZ 7 April 2029 bis März 2030). Jänner bis März
    2025 und alles ab April 2030 oder vor Dezember 2022: keiner. -/
def erhebungszeitraum (z : Zeitpunkt) : Option Nat :=
  if z.nichtVor 2030 4 then none
  else if z.nichtVor 2029 4 then some 7
  else if z.nichtVor 2028 4 then some 6
  else if z.nichtVor 2027 4 then some 5
  else if z.nichtVor 2026 4 then some 4
  else if z.nichtVor 2025 4 then some 3
  else if z.nichtVor 2025 1 then none
  else if z.nichtVor 2024 1 then some 2
  else if z.nichtVor 2022 12 then some 1
  else none

/-- § 3 Abs 2 Z 3: die Obergrenze für Markterlöse in Euro je MWh für Erlöse des Monats `z`: ab April 2025 90 Euro (Anlagen vor dem 1. April
    2025 in Betrieb) oder 100 Euro (`neueAnlage`), von Juni 2023 an 120, von Dezember 2022 bis Mai 2023 140; sonst `none`. -/
def obergrenzeEuro (z : Zeitpunkt) (neueAnlage : Bool) : Option Nat :=
  if z.nichtVor 2025 4 then some (if neueAnlage then 100 else 90)
  else if z.nichtVor 2023 6 then some 120
  else if z.nichtVor 2022 12 then some 140
  else none

/-- § 3 Abs 3: Liegen die notwendigen direkten Kosten (`kostenCentJeMwh`) über der Obergrenze (`grundCentJeMwh`), gilt Kosten plus 20 % als
    Obergrenze (Annahme 1: auf ganze Cent abgerundet), sonst die Obergrenze. -/
def obergrenzeMitKosten (grundCentJeMwh kostenCentJeMwh : Nat) : Nat :=
  if grundCentJeMwh < kostenCentJeMwh then kostenCentJeMwh + kostenCentJeMwh / 5 else grundCentJeMwh

/-- § 3 Abs 5: der Satz in Prozent der Überschusserlöse: Erhebungszeitraum 1 und 2 90 %, 3 bis 7 95 %. -/
def satzProzent (ez : Nat) : Nat := if ez ≤ 2 then 90 else 95

/-! ## Überschusserlöse und Beitrag -/

/-- Die Überschusserlöse eines Monats in Cent: positive Differenz zwischen den Markterlösen (`erloesCent`) und der Obergrenze mal gelieferte
    Menge (`mwh`; `obergrenzeCentJeMwh` in Cent). Ist die Differenz negativ, gibt es keine Überschusserlöse (0). -/
def ueberschuss (erloesCent mwh obergrenzeCentJeMwh : Nat) : Nat := erloesCent - obergrenzeCentJeMwh * mwh

/-- Die Summe der monatlichen Überschusserlöse (jeder Monat für sich, § 3 Abs 1): Liste von (Markterlöse in Cent, MWh). -/
def summeUeberschuss (obergrenzeCentJeMwh : Nat) (monate : List (Nat × Nat)) : Nat :=
  (monate.map (fun p => ueberschuss p.1 p.2 obergrenzeCentJeMwh)).foldr (· + ·) 0

/-- Der Überschuss über den ganzen Zeitraum zusammen (Durchrechnung), nur zum Vergleich: nicht das Gesetz. -/
def ueberschussDurchgerechnet (obergrenzeCentJeMwh : Nat) (monate : List (Nat × Nat)) : Nat :=
  ueberschuss ((monate.map (·.1)).foldr (· + ·) 0) ((monate.map (·.2)).foldr (· + ·) 0) obergrenzeCentJeMwh

/-- Der Beitrag in Millicent: Satz (§ 3 Abs 5) mal Summe der Überschusserlöse in Cent. Ein Cent hat 1 000 Millicent; 95 % von `c` Cent sind
    `c * 950` Millicent, ohne Rundung. -/
def beitragMilli (ez : Nat) (summeUeberschussCent : Nat) : Nat := summeUeberschussCent * 10 * satzProzent ez

/-- Die Höchstgrenze des Absetzbetrags in Euro je MWh (§ 4 Abs 2, 2a, 2b): EZ 1 36, EZ 2 72, EZ 3 bis 7 25. -/
def absetzHoechstEuroJeMwh (ez : Nat) : Nat := if ez = 1 then 36 else if ez = 2 then 72 else 25

/-- Der Anteil der begünstigten Investitionen in Prozent der tatsächlichen Kosten (§ 4 Abs 2, 2a, 2b): EZ 1 50 %, sonst 75 %. -/
def absetzAnteilProzent (ez : Nat) : Nat := if ez = 1 then 50 else 75

/-- Der Absetzbetrag in Millicent: 50 oder 75 % der Investitionskosten (`investitionCent`), höchstens der Höchstbetrag je MWh mal
    gelieferte Menge (`mwh`; 1 Euro je MWh sind 100 000 Millicent). -/
def absetzbetragMilli (ez investitionCent mwh : Nat) : Nat :=
  min (investitionCent * 10 * absetzAnteilProzent ez) (absetzHoechstEuroJeMwh ez * 100000 * mwh)

/-- Der Beitrag nach Absetzbetrag in Millicent (Annahme 2: Überhang verfällt). -/
def beitragNachAbsetzMilli (ez summeUeberschussCent investitionCent mwh : Nat) : Nat :=
  beitragMilli ez summeUeberschussCent - absetzbetragMilli ez investitionCent mwh

/-- Der zu zahlende Beitrag in Cent, gerundet nach § 204 BAO. -/
def beitragCent (ez summeUeberschussCent investitionCent mwh : Nat) : Nat :=
  inCentGerundet (beitragNachAbsetzMilli ez summeUeberschussCent investitionCent mwh)

/-- § 5 Abs 3 Z 5 bis 9: die Fälligkeit des Beitrags (Monat; der Tag ist der 15.) für den Erhebungszeitraum 3 bis 7: Juni 2026 bis Juni 2030. -/
def faelligkeitEz (ez : Nat) : Option Zeitpunkt := if 3 ≤ ez ∧ ez ≤ 7 then some ⟨2023 + ez, 6⟩ else none

/-- § 6 Abs 2: die Berechnungsgrundlage der Vorauszahlung (in Cent): die tatsächlichen Überschusserlöse der Monate April bis November und
    für Dezember bis März je der Durchschnitt der Monate Oktober und November (vier Monate, zusammen `2 * (okt + nov)`). -/
def vorauszahlungBasis (aprilBisSeptember : List Nat) (oktober november : Nat) : Nat :=
  aprilBisSeptember.foldr (· + ·) 0 + oktober + november + 2 * (oktober + november)

/-! ## Beispiele (jeder Ausgang) -/

/-- Die Erhebungszeiträume: Dezember 2022 gehört zu 1, 2024 zu 2, Jänner bis März 2025 zu keinem, ab April 2025 zu 3 bis 7. -/
example :
    erhebungszeitraum ⟨2022, 11⟩ = none ∧ erhebungszeitraum ⟨2022, 12⟩ = some 1 ∧ erhebungszeitraum ⟨2023, 12⟩ = some 1 ∧
    erhebungszeitraum ⟨2024, 6⟩ = some 2 ∧ erhebungszeitraum ⟨2025, 2⟩ = none ∧ erhebungszeitraum ⟨2025, 4⟩ = some 3 ∧
    erhebungszeitraum ⟨2026, 3⟩ = some 3 ∧ erhebungszeitraum ⟨2026, 12⟩ = some 4 ∧ erhebungszeitraum ⟨2027, 4⟩ = some 5 ∧
    erhebungszeitraum ⟨2028, 4⟩ = some 6 ∧ erhebungszeitraum ⟨2029, 4⟩ = some 7 ∧ erhebungszeitraum ⟨2030, 4⟩ = none := by
  decide

/-- Die Obergrenzen je Monat. -/
example :
    obergrenzeEuro ⟨2022, 11⟩ false = none ∧ obergrenzeEuro ⟨2022, 12⟩ false = some 140 ∧ obergrenzeEuro ⟨2023, 5⟩ false = some 140 ∧
    obergrenzeEuro ⟨2023, 6⟩ false = some 120 ∧ obergrenzeEuro ⟨2025, 4⟩ false = some 90 ∧ obergrenzeEuro ⟨2025, 4⟩ true = some 100 := by
  decide

/-- Die Kosten-Obergrenze: liegen die Kosten unter der Obergrenze, gilt diese; sonst Kosten plus 20 % (9 500 Cent gegen 11 400). -/
example : obergrenzeMitKosten 9000 8000 = 9000 ∧ obergrenzeMitKosten 9000 9500 = 11400 := by decide

/-- Die Schuldner: ab mehr als 1 MW. -/
example : beitragsschuldner 1000 = false ∧ beitragsschuldner 1001 = true := by decide

/-- Gegenstand und Befreiungen: jede Quelle und jeder Grund. -/
example :
    unterliegt .wind = true ∧ unterliegt .wasserkraft = true ∧ unterliegt .sonstige = false ∧
    befreit Veraeusserung.keine = false ∧ befreit { Veraeusserung.keine with demonstrationsprojekt := true } = true ∧
    befreit { Veraeusserung.keine with erloeseBegrenzt := true } = true ∧ befreit { Veraeusserung.keine with regelarbeit := true } = true ∧
    befreit { Veraeusserung.keine with engpassmanagement := true } = true ∧ befreit { Veraeusserung.keine with pumpspeicher := true } = true := by
  decide

/-- Zwei Monate (fiktiv): 1 000 MWh zu 120 Euro je MWh (12 000 000 Cent) und 1 000 MWh zu 60 Euro (6 000 000 Cent) bei der Obergrenze 90 Euro
    (9 000 Cent je MWh): Überschuss 3 000 000 Cent im ersten Monat, im zweiten keiner; die Durchrechnung ergäbe 0 (18 000 000 − 18 000 000). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem beispiel_zwei_monate :
    summeUeberschuss 9000 [(12000000, 1000), (6000000, 1000)] = 3000000 ∧
    ueberschussDurchgerechnet 9000 [(12000000, 1000), (6000000, 1000)] = 0 := by
  decide

/-- Der Beitrag im Erhebungszeitraum 3 bei 3 000 000 Cent Überschusserlösen: 95 % sind 2 850 000 Cent; mit Investitionen von 1 000 000 Cent
    (75 % = 750 000 Cent Absetzbetrag, Höchstgrenze bei 2 000 MWh 50 000 Euro = 5 000 000 Cent) sind es 2 100 000 Cent. -/
example :
    beitragCent 3 3000000 0 2000 = 2850000 ∧ beitragCent 3 3000000 1000000 2000 = 2100000 := by
  decide

/-- Die Vorauszahlung und die Fälligkeit: gleichbleibende 1 000 Cent im Monat ergeben für das ganze Jahr 12 000 Cent. -/
example :
    vorauszahlungBasis (List.replicate 6 1000) 1000 1000 = 12000 ∧ faelligkeitEz 3 = some ⟨2026, 6⟩ ∧
    faelligkeitEz 7 = some ⟨2030, 6⟩ ∧ faelligkeitEz 2 = none := by
  decide

/-! ## Sätze -/

/-- Befund: Ab April 2025 beträgt der Satz 95 % der Überschusserlöse; davor 90 %. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_ez3 : satzProzent 3 = 95 ∧ satzProzent 7 = 95 ∧ satzProzent 1 = 90 ∧ satzProzent 2 = 90 := by decide

/-- Befund: Im ersten Quartal 2025 gibt es keinen Erhebungszeitraum. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ez_luecke_2025 :
    erhebungszeitraum ⟨2025, 1⟩ = none ∧ erhebungszeitraum ⟨2025, 2⟩ = none ∧ erhebungszeitraum ⟨2025, 3⟩ = none ∧
    erhebungszeitraum ⟨2024, 12⟩ = some 2 ∧ erhebungszeitraum ⟨2025, 4⟩ = some 3 := by
  decide

/-- Befund: Die monatsweise Summe der Überschusserlöse ist nie kleiner als der Überschuss, der sich über alle Monate zusammen ergäbe. -/
theorem monatsweise_ge_jahr (o : Nat) (monate : List (Nat × Nat)) :
    ueberschussDurchgerechnet o monate ≤ summeUeberschuss o monate := by
  induction monate with
  | nil => simp [ueberschussDurchgerechnet, summeUeberschuss, ueberschuss]
  | cons p ps ih =>
    simp only [ueberschussDurchgerechnet, summeUeberschuss, ueberschuss, List.map_cons, List.foldr_cons] at ih ⊢
    rw [Nat.mul_add]
    omega

/-- Befund: Der Absetzbetrag übersteigt weder den Anteil der Investitionskosten (50 oder 75 %) noch die Höchstgrenze je MWh der
    gelieferten Menge. -/
theorem absetzbetrag_hoechstens (ez investitionCent mwh : Nat) :
    absetzbetragMilli ez investitionCent mwh ≤ investitionCent * 10 * absetzAnteilProzent ez ∧
    absetzbetragMilli ez investitionCent mwh ≤ absetzHoechstEuroJeMwh ez * 100000 * mwh := by
  unfold absetzbetragMilli
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Befund: Die Obergrenzen für Markterlöse (Euro je MWh): 140 von Dezember 2022 bis Mai 2023, 120 danach bis März 2025, ab April 2025 90
    (Anlage vor dem 1. April 2025) oder 100 (spätere Anlage); Dezember 2026 gehört zum Erhebungszeitraum 4. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem obergrenzen_je_zeitraum :
    obergrenzeEuro ⟨2022, 12⟩ false = some 140 ∧ obergrenzeEuro ⟨2023, 5⟩ false = some 140 ∧
    obergrenzeEuro ⟨2023, 6⟩ false = some 120 ∧ obergrenzeEuro ⟨2025, 3⟩ false = some 120 ∧
    obergrenzeEuro ⟨2026, 12⟩ false = some 90 ∧ obergrenzeEuro ⟨2026, 12⟩ true = some 100 ∧
    erhebungszeitraum ⟨2026, 12⟩ = some 4 := by
  decide

/-- Befund: Der Absetzbetrag macht den Beitrag nie negativ und nie höher als ohne Absetzbetrag. (Definitionssatz, ausgewiesen: Die
    Aussage folgt aus der Definition der abgeschnittenen Subtraktion; Annahme 2 im Kopf legt fest, dass ein Überhang verfällt.) -/
theorem beitrag_nach_absetz_le (ez s i mwh : Nat) : beitragNachAbsetzMilli ez s i mwh ≤ beitragMilli ez s := by
  unfold beitragNachAbsetzMilli
  omega

/-- Befund: Ohne Überschusserlöse ist der Beitrag null (auch wenn der Betreiber Beitragsschuldner ist). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ohne_ueberschuss_kein_beitrag (ez i mwh : Nat) : beitragCent ez 0 i mwh = 0 := by
  unfold beitragCent beitragNachAbsetzMilli beitragMilli inCentGerundet
  simp

/-- Befund: Wer nur 1 MW installiert hat, ist kein Beitragsschuldner. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem beitragsschuldner_ab_ueber_1mw (kw : Nat) : beitragsschuldner kw = true ↔ 1000 < kw := by
  unfold beitragsschuldner
  simp

end AustrianLawLean.EKBSG.Beitrag
