import AustrianLawLean.Energieabgaben.Gemeinsam

/-!
# Erdgasabgabe: Steuergegenstand, Befreiungen, Vergütung und Sätze 2022 bis 2027 (§§ 1 bis 6, 8 ErdgasAbgG)

Fassung: RIS, Fassung vom 7. Dezember 2026 für Vorgänge bis 2026 und Fassung vom 1. Jänner 2027 (§ 5 in der Fassung BGBl. I Nr. 129/2026, `NOR40282503`; § 8 `NOR40282504`), CC BY 4.0.
Erdgasabgabegesetz (ErdgasAbgG, BGBl. Nr. 201/1996, Art 61 des Strukturanpassungsgesetzes 1996) § 1 (`NOR40254822`), § 2
(`NOR40254823`), § 3 (`NOR40254824`), § 4 (`NOR40254825`), § 5 (bis 2026 `NOR40218273`, ab 2027 `NOR40282503`), § 6 (`NOR40258751`), § 7 (`NOR40043844`), § 8
(`NOR40282504`), zuletzt geändert durch BGBl. I Nr. 201/2023. Kundmachung BGBl. II Nr. 440/2019 (Zeitpunkt der Anwendbarkeit von
§ 2 Abs 1 und § 3 Abs 2 Z 3 des Erdgasabgabegesetzes).

## Zitate

* **§ 1 Abs 1 bis 3 ErdgasAbgG:** „Der Erdgasabgabe unterliegen 1. Die Lieferung von Erdgas im Steuergebiet, ausgenommen an
  Erdgasunternehmen im Sinne des § 7 Abs. 1 Z 16 des Gaswirtschaftsgesetzes 2011, BGBl. I Nr. 107/2011 (GWG 2011), und an sonstige
  Wiederverkäufer, soweit das Erdgas zur Weiterlieferung bestimmt ist. 2. Der Verbrauch von Erdgas durch Erdgasunternehmen sowie der
  Verbrauch von selbst hergestelltem oder in das Steuergebiet verbrachtem Erdgas im Steuergebiet.“ „Die Lieferung im Sinne des Abs. 1
  Z 1 erfolgt an dem Ort, an dem der Empfänger über das Erdgas verfügen kann.“ „Steuergebiet im Sinne dieses Bundesgesetzes ist das
  Bundesgebiet, ausgenommen das Gebiet der Ortsgemeinden Jungholz (Tirol) und Mittelberg (Vorarlberg).“
* **§ 2 Abs 1 ErdgasAbgG:** „Erdgas im Sinne dieses Bundesgesetzes sind 1. Waren der Unterposition 2711 21 00 der Kombinierten
  Nomenklatur, 2. Biogas (ausgenommen Waren der Unterposition 2711 19 00 der Kombinierten Nomenklatur), 3. Wasserstoff.“
* **§ 3 Abs 1 und 2 ErdgasAbgG:** „Von der Erdgasabgabe ist befreit 1. Erdgas, das zur Herstellung, für den Transport oder für die
  Speicherung von Erdgas verwendet wird, 2. Erdgas, das für den Transport und für die Verarbeitung von Mineralöl verbraucht wird.“
  „Eine Steuerbefreiung im Wege einer Vergütung kann in Anspruch nehmen, wer 1. nachweislich versteuertes Erdgas zu anderen Zwecken als
  zur Verwendung als Treibstoff oder zur Herstellung von Treibstoffen oder zum Verheizen oder zur Herstellung einer Ware zum Verheizen
  verwendet, 2. nachweislich versteuertes Erdgas zur Erzeugung von elektrischer Energie verwendet, 3. nachweislich versteuerten
  Wasserstoff zu anderen Zwecken als zur Verwendung als Treibstoff oder zur Herstellung von Treibstoffen verwendet.“
* **§ 4 Abs 1 und 2 ErdgasAbgG:** „Abgabenschuldner ist 1. im Falle des § 1 Abs. 1 Z 1 der Lieferer des Erdgases, 2. im Falle des
  § 1 Abs. 1 Z 2 derjenige, der das Erdgas verbraucht.“ „Wird bei der Lieferung von Erdgas im Steuergebiet (§ 1 Abs. 1 Z 1) oder der
  Verbringung von Erdgas in das Steuergebiet (§ 1 Abs. 1 Z 2) das Leitungsnetz eines oder mehrerer Netzbetreiber im Sinne des § 7
  Abs. 1 Z 43 GWG 2011 gegen Entgelt verwendet, so hat jener Netzbetreiber, aus dessen Leitungsnetz das Erdgas vom Empfänger der
  Lieferung oder vom Verbraucher entnommen wird, die auf diese Lieferung bzw. den Verbrauch entfallende Erdgasabgabe als Haftender
  für Rechnung des Abgabenschuldners zu entrichten.“
* **§ 5 Abs 2 ErdgasAbgG, ab 1. Jänner 2027** (`NOR40282503`): „für Wasserstoff 5,932 Euro je MWh,“ „sonst 5,722 Euro je MWh.“ Nach
  § 8 anzuwenden auf Erdgas und Wasserstoff, für die die Steuerschuld nach dem 31. Dezember 2026 entsteht. Bemessungsgrundlage ist die
  Menge in MWh (§ 5 Abs 1).
* **§ 5 Abs 1 bis 4 ErdgasAbgG, bis 31. Dezember 2026:** „Bemessungsgrundlage der Erdgasabgabe ist 1. im Falle des § 1 Abs. 1 Z 1 die gelieferte Menge
  Erdgas in m 3 , 2. im Falle des § 1 Abs. 1 Z 2 die verbrauchte Menge Erdgas in m 3 .“ „Die Abgabe beträgt 0,066 Euro je m 3 .“
  „Kubikmeter (m 3 ) im Sinne dieses Bundesgesetzes ist der Kubikmeter (m 3 ) bei einer Temperatur von 0 ºC und einem Druck von 1,01325
  bar.“ „Für Wasserstoff beträgt die Abgabe 0,021 Euro je m 3 .“
* **§ 6 Abs 1 Satz 1 und Abs 6 ErdgasAbgG:** „Der Abgabenschuldner gemäß § 4 Abs. 1 sowie der Netzbetreiber gemäß § 4 Abs. 2 hat bis
  zum 15. des auf den Kalendermonat zweitfolgenden Monates (Fälligkeitstag) die Abgabe für die im Kalendermonat gelieferte oder
  verbrauchte bzw. weitergeleitete Menge Erdgas selbst zu berechnen und zu entrichten.“ „Anträge auf Vergütung oder Erstattung nach
  § 3 Abs. 2 und 3 sind nur für volle Kalendermonate zulässig und bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die
  Verwendung folgenden Kalenderjahrs bei dem nach Abs. 5 zuständigen Finanzamt zu stellen.“
* **§ 7 Abs 2 und 3 ErdgasAbgG:** „Der Abgabenschuldner sowie der Netzbetreiber sind verpflichtet, im Falle der Lieferung bzw.
  Weiterleitung von Erdgas dem Empfänger spätestens in der Jahresabrechung die Erdgasabgabe offen auszuweisen.“ „Der Empfänger der
  Lieferung des Erdgases hat dem Abgabenschuldner sowie dem Netzbetreiber die weiterverrechnete Erdgasabgabe zu ersetzen.“
* **§ 8 Abs 5 ErdgasAbgG:** „§ 2 Abs. 1, § 3 Abs. 2 Z 2 bis 4 und letzter Satz sowie § 5 Abs. 4 jeweils in der Fassung des
  Bundesgesetzes BGBl. I Nr. 103/2019 sind vorbehaltlich der zeitgerechten Erfüllung allfälliger beihilferechtlicher Verpflichtungen
  auf Vorgänge nach dem 31. Dezember 2019 anzuwenden. […] Der Bundesminister für Finanzen hat eine Verschiebung dieses Zeitpunktes im
  Bundesgesetzblatt kund zu machen.“
* **§ 8 Abs 6 ErdgasAbgG:** „Abweichend von § 5 Abs. 2 und 4, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2019,
  beträgt für Vorgänge nach dem 30. April 2022 und vor dem 1. Jänner 2025 die Abgabe nach § 5 Abs. 2 0,01196 Euro anstelle von
  0,066 Euro je m 3 und nach § 5 Abs. 4 0,0038 Euro anstelle von 0,021 Euro je m 3 .“
* **§ 8 Abs 8 ErdgasAbgG:** „§ 2 Abs. 1 Z 2 bis 4, § 3 Abs. 3 und § 6 Abs. 8, jeweils in der Fassung des Bundesgesetzes
  BGBl. I Nr. 110/2023, treten am ersten Tag des zweitfolgenden Monats nach der Erfüllung EU-rechtlicher, insbesondere
  beihilfenrechtlicher Verpflichtungen in Kraft. Der Zeitpunkt des Inkrafttretens ist durch den Bundesminister für Finanzen im
  Bundesgesetzblatt kundzumachen.“
* **Anm. 1 zu § 8 ErdgasAbgG:** „Der Zeitpunkt der Anwendung von § 2 Abs. 1 und § 3 Abs. 2 Z 3 in der Fassung des
  Steuerreformgesetzes 2020, BGBl. I Nr. 103/2019, wird bis zur Erfüllung EU-rechtlicher, insbesondere beihilfenrechtlicher
  Verpflichtungen, verschoben (vgl. BGBl. II Nr. 440/2020).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ErdgasAbgG §1"`, `"ErdgasAbgG §3"` und `"ErdgasAbgG"` (Vwgh): je 0 Treffer, die Bezeichnung im RIS ist
offenbar eine andere; daher eine Volltextsuche (OGD-Schnittstelle, Rechtssätze des VwGH) nach ‚Erdgasabgabegesetz‘. Die Treffer
betreffen die Energieabgabenvergütung (siehe `EnAbgVergG.Verguetung`), keine den Steuergegenstand, die Sätze oder die Befreiungen des
ErdgasAbgG im engeren Sinn. Alles Weitere ist Wortlaut.

## Befunde

* **Biogas und Wasserstoff sind Steuergegenstand erst nach einer Kundmachung, Erdgas der Position 2711 21 00 seit jeher
  (`steuergegenstand`, `wasserstoff_ohne_kundmachung`):** § 2 Abs 1 führt in der geltenden Fassung auch Biogas und Wasserstoff als
  Erdgas an; ihre Anwendung steht aber unter dem Vorbehalt des § 8 Abs 5 und 8. Die Kundmachung BGBl. II Nr. 440/2019 hat die
  Anwendung von § 2 Abs 1 bis zur Erfüllung EU-rechtlicher, insbesondere beihilfenrechtlicher Verpflichtungen verschoben (die Anm. 1
  zu § 8 nennt als Fundstelle irrig „BGBl. II Nr. 440/2020“; Nr. 440/2020 ist eine andere Verordnung). Eine spätere Kundmachung über
  den Beginn wurde im RIS nicht gefunden. Das Modell führt daher den Parameter `kundmachung` (false = Biogas und Wasserstoff
  nicht steuerbar, so der RIS-Stand vom 7. Dezember 2026).
* **Der Satz bis 2026 ist 0,066 Euro je m³, ab 2027 5,722 Euro je MWh (`satz_ab_2025`, `haushalt_voller_satz`):** Für Vorgänge nach dem
  30. April 2022 und vor dem 1. Jänner 2025 galten 0,01196 Euro (§ 8 Abs 6), das sind rund 18 Prozent des vollen Satzes
  (`satz_2022_2024`). Für Vorgänge vor dem 1. Mai 2022 rechnet das Modell nicht (`none`). Ab 2027 ist die Menge in MWh zu messen
  (`satz` liefert dann `none`, `satzMWh` den Satz); die Umrechnung von m³ in kWh über den Brennwert rechnet das Modell nicht. Eine
  Absenkung für Haushalte gibt es nicht, anders als bei der Elektrizitätsabgabe.
* **Heizen mit Erdgas ist nie befreit und nie vergütungsfähig (`heizen_weder_befreit_noch_verguetet`):** Die Vergütung nach Abs 2
  Z 1 gilt für „andere Zwecke als“ Treibstoff und Verheizen; die Befreiungen des Abs 1 nur für Herstellung, Transport und Speicherung
  von Erdgas und für Transport und Verarbeitung von Mineralöl. Wer Erdgas zur Stromerzeugung einsetzt, erhält die Vergütung nach
  Abs 2 Z 2 unabhängig vom Zweck des Stroms; Wasserstoff ist dagegen auch beim Verheizen vergütungsfähig (Z 3 schließt nur den
  Treibstoff aus).
* **Eine Bagatellgrenze wie bei der Elektrizitätsabgabe gibt es nicht:** § 6 ErdgasAbgG enthält keine Regel entsprechend § 5 Abs 6
  und 7 ElAbgG; der Wortlaut kennt weder eine Jahresfreigrenze noch Sammelentrichtung (Beschreibung des Fehlens, daher nicht als Satz
  modelliert).

**Annahme 1 (Verweis auf § 3 Abs 3):** § 6 Abs 6 spricht von „Vergütung oder Erstattung nach § 3 Abs. 2 und 3“; § 3 Abs 3 und § 6
Abs 8 sind (7. Dezember 2026) nicht im Text der geltenden Fassung enthalten und stehen nach § 8 Abs 8 unter Kundmachungsvorbehalt. Das
Modell kennt nur die Vergütung nach Abs 2.

**Annahme 2 (Wasserstoff in § 3 Abs 2 Z 3):** Die Vergütung für Wasserstoff nach Abs 2 Z 3 setzt „nachweislich versteuerten
Wasserstoff“ voraus; solange Wasserstoff nicht Steuergegenstand ist, gibt es keinen versteuerten Wasserstoff. Das Modell bindet sie
deshalb an denselben Parameter `kundmachung`. Die „§ 3 Abs. 2 Z 3“ in Anm. 1 zu § 8 und in der Kundmachung BGBl. II Nr. 440/2019
meint die Numerierung der Fassung BGBl. I Nr. 103/2019 (dort das Biogas, das die Nachhaltigkeitskriterien erfüllt); seit
BGBl. I Nr. 110/2023 ist die Numerierung verschoben, und Z 3 der geltenden Fassung ist der Wasserstoff. Die Bindung beruht daher
auf dem Wortlaut „nachweislich versteuert“, nicht auf der Kundmachung selbst.

**Annahme 2a (Weiterlieferung):** Zur Ausnahme für Erdgas, das zur Weiterlieferung bestimmt ist, in § 1 Abs 1 Z 1 siehe
`Energieabgaben.Gemeinsam.Vorgang.zurWeiterlieferung`: Das Modell kennt nur das Ganze oder nichts (Lesart).

**Annahme 3 (Steuergebiet):** wie bei der Elektrizitätsabgabe: „im Steuergebiet“ am Ende der Z 2 wird auf beide Alternativen
bezogen.

## Nicht modelliert

* Die Kombinierte Nomenklatur im Einzelnen (Unterposition 2711 21 00, Ausschluss von 2711 19 00), die Ermächtigung nach § 2 Abs 3; der
  Brennwert und die Umrechnung in kWh (die Abgabe knüpft an m³ bei 0 °C und 1,01325 bar an, Abs 3; Rechnungen der Versorger lauten
  meist auf kWh).
* Die Erhebung (§ 6 Abs 1 Satz 2 bis Abs 5 und 7: Zwölftel-Vorauszahlung, Ausgleich zum letzten Fälligkeitstag, Veranlagung,
  Jahresabgabenerklärung bis 30. Juni, Zuständigkeit), die Aufzeichnungspflichten (§ 7 Abs 1), die Kostenersatzpflicht bei
  Wärmelieferung (§ 7 Abs 3 letzter Satz), der Netzbetreiber im Einzelnen.
* Die Zuordnung zu Erdgasunternehmen (§ 7 Abs 1 Z 16 GWG 2011) und „sonstige Wiederverkäufer“.
* Vorgänge vor dem 1. Mai 2022 und die Fassungen vor 2022.
* Die Beihilfevorbehalte als solche, soweit sie nicht in `kundmachung` stecken (§ 8 Abs 5 betrifft auch § 3 Abs 2 Z 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 8 ErdgasAbgG, BGBl. II Nr. 440/2019 | `satz_ab_2025`, `satz_2022_2024`, `haushalt_voller_satz`, `wasserstoff_ohne_kundmachung`, `heizen_weder_befreit_noch_verguetet`, `stromerzeugung_vergutet`, `ohne_nachweis_keine_verguetung`, `abgabe_monoton`, `lieferung_an_haushalt`, `eigenverbrauch_steuerbar`

namespace AustrianLawLean.ErdgasAbgG.Abgabe

open Energieabgaben.Gemeinsam

/-! ## Steuergegenstand (§ 2) -/

/-- Die Waren, die § 2 Abs 1 ErdgasAbgG als Erdgas bezeichnet. -/
inductive Energietraeger where
  /-- Z 1: Waren der Unterposition 2711 21 00 der Kombinierten Nomenklatur (Erdgas im engeren Sinn). -/
  | erdgas
  /-- Z 2: Biogas (ausgenommen Waren der Unterposition 2711 19 00). -/
  | biogas
  /-- Z 3: Wasserstoff. -/
  | wasserstoff
  deriving DecidableEq, Repr

/-- § 2 Abs 1 mit § 8 Abs 5 und 8 und der Kundmachung BGBl. II Nr. 440/2019: Erdgas der Z 1 ist immer Steuergegenstand; Biogas und
    Wasserstoff nur, wenn die Anwendung von § 2 Abs 1 Z 2 und 3 kundgemacht ist (`kundmachung`; Stand 7. Dezember 2026: nicht). -/
def steuergegenstand (kundmachung : Bool) : Energietraeger → Bool
  | .erdgas => true
  | .biogas => kundmachung
  | .wasserstoff => kundmachung

/-- § 1 Abs 1 ErdgasAbgG: die Tatbestände eines Vorgangs. Auch der Verbrauch von selbst hergestelltem Erdgas zählt
    (`selbstHergestelltZaehlt = true`). -/
def tatbestaende (v : Vorgang) : List Tatbestand := Energieabgaben.Gemeinsam.tatbestaende true v

/-- § 4 Abs 2 ErdgasAbgG: Wird das Leitungsnetz eines Netzbetreibers gegen Entgelt verwendet, entrichtet der Netzbetreiber, aus
    dessen Netz entnommen wird, die Abgabe als Haftender. -/
def haftender (netzGegenEntgelt : Bool) : Option Person := if netzGegenEntgelt then some .netzbetreiber else none

/-! ## Befreiungen und Vergütung (§ 3) -/

/-- Der Zweck, zu dem Erdgas oder Wasserstoff verwendet wird, soweit § 3 Abs 2 daran anknüpft (ein Zweck je Verwendung; es gibt keinen
    „leeren“ Zweck, damit eine nicht angegebene Verwendung keine Vergütung auslöst). -/
inductive Zweck where
  /-- Verwendung als Treibstoff oder zur Herstellung von Treibstoffen. -/
  | treibstoff
  /-- Verwendung zum Verheizen oder zur Herstellung einer Ware zum Verheizen. -/
  | verheizen
  /-- Verwendung zur Erzeugung von elektrischer Energie (Abs 2 Z 2). -/
  | stromerzeugung
  /-- Jeder andere Zweck (etwa stofflich). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Verwendung des Erdgases, soweit § 3 daran anknüpft. -/
structure Verwendung where
  /-- Abs 1 Z 1: zur Herstellung, für den Transport oder für die Speicherung von Erdgas verwendet. -/
  herstellungTransportSpeicherung : Bool
  /-- Abs 1 Z 2: für den Transport und für die Verarbeitung von Mineralöl verbraucht. -/
  transportVerarbeitungMineraloel : Bool
  /-- Das Erdgas oder der Wasserstoff wurde nachweislich versteuert (Voraussetzung jeder Vergütung nach Abs 2). -/
  nachweislichVersteuert : Bool
  /-- Der Zweck der Verwendung (Abs 2). -/
  zweck : Zweck
  deriving DecidableEq, Repr

/-- Ausgangspunkt der Beispiele: keine Befreiungsvoraussetzung, nicht nachweislich versteuert, Zweck Verheizen. -/
def Verwendung.keine : Verwendung := ⟨false, false, false, .verheizen⟩

/-- Die unmittelbaren Befreiungen des § 3 Abs 1 ErdgasAbgG (Z 1 und 2; die Abgabe wird nicht erhoben). -/
inductive Befreiung where
  /-- Z 1: Herstellung, Transport oder Speicherung von Erdgas. -/
  | herstellungTransportSpeicherung
  /-- Z 2: Transport und Verarbeitung von Mineralöl. -/
  | mineraloel
  deriving DecidableEq, Repr

/-- Die Vergütungsgründe des § 3 Abs 2 ErdgasAbgG (Steuerbefreiung im Wege der Vergütung). -/
inductive Verguetungsgrund where
  /-- Z 1: versteuertes Erdgas zu anderen Zwecken als Treibstoff oder Verheizen. -/
  | andereZwecke
  /-- Z 2: versteuertes Erdgas zur Erzeugung von elektrischer Energie. -/
  | stromerzeugung
  /-- Z 3: versteuerter Wasserstoff zu anderen Zwecken als Treibstoff. -/
  | wasserstoffAndereZwecke
  deriving DecidableEq, Repr

/-- § 3 Abs 1 ErdgasAbgG: die unmittelbaren Befreiungen, die für die Verwendung zutreffen. -/
def befreiungen (v : Verwendung) : List Befreiung :=
  (if v.herstellungTransportSpeicherung then [Befreiung.herstellungTransportSpeicherung] else []) ++
  (if v.transportVerarbeitungMineraloel then [Befreiung.mineraloel] else [])

/-- § 3 Abs 2 ErdgasAbgG: die Vergütungsgründe für nachweislich versteuertes Erdgas oder Wasserstoff `t`. Z 1 (Erdgas): weder
    Treibstoff noch Verheizen noch Stromerzeugung (diese hat Z 2); Z 2 (Erdgas): Stromerzeugung; Z 3 (Wasserstoff, nur mit
    `kundmachung`): kein Treibstoff (Verheizen ist dort nicht ausgenommen). Biogas verhält sich wie Erdgas. -/
def verguetungsgruende (kundmachung : Bool) (t : Energietraeger) (v : Verwendung) : List Verguetungsgrund :=
  if v.nachweislichVersteuert && steuergegenstand kundmachung t then
    match t, v.zweck with
    | .wasserstoff, .treibstoff => []
    | .wasserstoff, _ => [Verguetungsgrund.wasserstoffAndereZwecke]
    | _, .andere => [Verguetungsgrund.andereZwecke]
    | _, .stromerzeugung => [Verguetungsgrund.stromerzeugung]
    | _, _ => []
  else []

/-! ## Sätze (§ 5, § 8 Abs 6) -/

/-- Der Satz bis 2026 in Millicent je m³ (`0,066 Euro` sind 6 600, `0,01196 Euro` 1 196, `0,021 Euro` 2 100, `0,0038 Euro` 380 Millicent) für
    einen Vorgang im Monat `z`: nach dem 30. April 2022 und vor 2025 gilt § 8 Abs 6, sonst § 5 Abs 2 (Erdgas, Biogas) und Abs 4
    (Wasserstoff). `none`: vor dem 1. Mai 2022 (nicht modelliert) und ab 2027 (dann je MWh, `satzMWh`). -/
def satz (z : Zeitpunkt) (t : Energietraeger) : Option Nat :=
  if z.nichtVor 2027 1 then none
  else if z.nichtVor 2025 1 then
    some (match t with | .wasserstoff => 2100 | _ => 6600)
  else if z.nichtVor 2022 5 then
    some (match t with | .wasserstoff => 380 | _ => 1196)
  else none

/-- § 5 Abs 2 in der Fassung ab 2027: der Satz in Millicent je MWh (5,722 Euro sind 572 200, 5,932 Euro 593 200) für Vorgänge ab dem
    1. Jänner 2027 (§ 8: Steuerschuld nach dem 31. Dezember 2026); davor `none` (der Satz ist dann je m³, `satz`). -/
def satzMWh (z : Zeitpunkt) (t : Energietraeger) : Option Nat :=
  if z.nichtVor 2027 1 then some (match t with | .wasserstoff => 593200 | _ => 572200) else none

/-- Die Abgabe ab 2027 in Millicent für eine Menge in kWh (1 MWh sind 1 000 kWh; Bruchteile eines Millicent werden abgeschnitten). -/
def abgabeKwh (kwh satzJeMWh : Nat) : Millicent := kwh * satzJeMWh / 1000

/-- Die Abgabe in Millicent: Bemessungsgrundlage (gelieferte oder verbrauchte Menge in m³, § 5 Abs 1) mal Satz. -/
def abgabe (kubikmeter satz : Nat) : Millicent := kubikmeter * satz

/-! ## Beispiele (jeder Ausgang) -/

/-- Der Steuergegenstand: Erdgas immer; Biogas und Wasserstoff nur mit Kundmachung. -/
example :
    steuergegenstand false .erdgas = true ∧ steuergegenstand false .biogas = false ∧ steuergegenstand false .wasserstoff = false ∧
    steuergegenstand true .biogas = true ∧ steuergegenstand true .wasserstoff = true := by
  decide

/-- Die Sätze: vor Mai 2022 nicht modelliert, 2022 bis 2024 rund 18 Prozent (etwas weniger als ein Fünftel), ab 2025 voll; Wasserstoff 0,021 Euro. -/
example :
    satz ⟨2022, 4⟩ .erdgas = none ∧ satz ⟨2022, 5⟩ .erdgas = some 1196 ∧ satz ⟨2024, 12⟩ .erdgas = some 1196 ∧
    satz ⟨2025, 1⟩ .erdgas = some 6600 ∧ satz ⟨2026, 12⟩ .biogas = some 6600 ∧ satz ⟨2027, 1⟩ .wasserstoff = none ∧
    satz ⟨2023, 6⟩ .wasserstoff = some 380 := by
  decide

/-- Ab 2027 je MWh (beidseitig der Grenze); 15 000 kWh Erdgas kosten 85,83 Euro Abgabe, Wasserstoff 88,98 Euro. -/
example :
    satzMWh ⟨2026, 12⟩ .erdgas = none ∧ satzMWh ⟨2027, 1⟩ .erdgas = some 572200 ∧ satzMWh ⟨2027, 1⟩ .wasserstoff = some 593200 ∧
    inCentGerundet (abgabeKwh 15000 572200) = 8583 ∧ inCentGerundet (abgabeKwh 15000 593200) = 8898 := by
  decide

/-- 1 000 m³ Erdgas im Jahr 2026: 66,00 Euro Abgabe (6 600 Cent); 2023 wären es 11,96 Euro. -/
example : inCentGerundet (abgabe 1000 6600) = 6600 ∧ inCentGerundet (abgabe 1000 1196) = 1196 := by decide

/-- Die Befreiungen des Abs 1: jede einzeln und keine. -/
example :
    befreiungen Verwendung.keine = [] ∧
    befreiungen { Verwendung.keine with herstellungTransportSpeicherung := true } = [Befreiung.herstellungTransportSpeicherung] ∧
    befreiungen { Verwendung.keine with transportVerarbeitungMineraloel := true } = [Befreiung.mineraloel] := by
  decide

/-- Die Vergütungsgründe des Abs 2: jeder Ausgang. -/
example :
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .andere } =
      [Verguetungsgrund.andereZwecke] ∧
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .stromerzeugung } =
      [Verguetungsgrund.stromerzeugung] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } =
      [Verguetungsgrund.wasserstoffAndereZwecke] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true, zweck := .treibstoff } = [] ∧
    verguetungsgruende false .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende false .erdgas Verwendung.keine = [] := by
  decide

/-- Die Haftung: Wird das Netz eines Netzbetreibers gegen Entgelt verwendet, haftet er; sonst gibt es keinen Haftenden. -/
example : haftender true = some .netzbetreiber ∧ haftender false = none := by decide

/-! ## Sätze -/

/-- Befund: Für Vorgänge nach dem 31. Dezember 2024 und vor 2027 gilt der Satz des § 5, 0,066 Euro je m³ bei Erdgas und Biogas, 0,021 Euro
    bei Wasserstoff, für jeden Monat. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_ab_2025 (z : Zeitpunkt) (t : Energietraeger) (h : 2025 ≤ z.jahr) (hm : 1 ≤ z.monat) (h27 : z.jahr * 12 + z.monat < 2027 * 12 + 1) :
    satz z t = some (match t with | .wasserstoff => 2100 | _ => 6600) := by
  unfold satz Zeitpunkt.nichtVor Zeitpunkt.index
  have c : decide (2027 * 12 + 1 ≤ z.jahr * 12 + z.monat) = false := by simp; omega
  have : decide (2025 * 12 + 1 ≤ z.jahr * 12 + z.monat) = true := by simp; omega
  simp [c, this]

/-- Befund: Für Vorgänge nach dem 30. April 2022 und vor dem 1. Jänner 2025 gilt nach § 8 Abs 6 der abgesenkte Satz (1 196
    Millicent bei Erdgas und Biogas, 380 bei Wasserstoff): rund 18 Prozent des Satzes ab 2025, etwas weniger als ein Fünftel (5 mal 1 196 ist 5 980, unter 6 600). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_2022_2024 (z : Zeitpunkt) (t : Energietraeger) (h1 : 2022 * 12 + 5 ≤ z.jahr * 12 + z.monat)
    (h2 : z.jahr * 12 + z.monat < 2025 * 12 + 1) :
    satz z t = some (match t with | .wasserstoff => 380 | _ => 1196) := by
  unfold satz Zeitpunkt.nichtVor Zeitpunkt.index
  have c : decide (2027 * 12 + 1 ≤ z.jahr * 12 + z.monat) = false := by simp; omega
  have a : decide (2025 * 12 + 1 ≤ z.jahr * 12 + z.monat) = false := by simp; omega
  have b : decide (2022 * 12 + 5 ≤ z.jahr * 12 + z.monat) = true := by simp; omega
  simp [c, a, b]

/-- Beispiel zu `satz_2022_2024`: Der abgesenkte Satz liegt unter einem Fünftel des vollen Satzes: der volle Satz ist mehr als das
    Fünffache, aber weniger als das Sechsfache des abgesenkten (6 600 gegen 1 196). -/
example : 1196 * 5 < 6600 ∧ 6600 < 1196 * 6 := by decide

/-- Befund: Haushalte zahlen den vollen Satz. Das ErdgasAbgG kennt (anders als § 7 Abs 16 ElAbgG) keine Absenkung nach der Person des
    Abnehmers: Bis 2026 je m³, ab 2027 je MWh (5,722 Euro). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem haushalt_voller_satz :
    satz ⟨2026, 12⟩ .erdgas = some 6600 ∧ satz ⟨2027, 1⟩ .erdgas = none ∧ satzMWh ⟨2027, 1⟩ .erdgas = some 572200 ∧
    befreiungen { Verwendung.keine with nachweislichVersteuert := true, zweck := .verheizen } = [] := by
  decide

/-- Befund: Wasserstoff ist ohne Kundmachung nicht Steuergegenstand und auch nicht vergütungsfähig; mit Kundmachung ist er beides. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem wasserstoff_ohne_kundmachung :
    steuergegenstand false .wasserstoff = false ∧ steuergegenstand true .wasserstoff = true ∧
    verguetungsgruende false .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } ≠ [] := by
  decide

/-- Befund: Wer Erdgas zum Heizen verwendet (Verheizen), hat weder eine Befreiung noch einen Vergütungsgrund nach Abs 2 Z 1; wer
    Erdgas als Treibstoff verwendet, ebenfalls nicht. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem heizen_weder_befreit_noch_verguetet :
    befreiungen { Verwendung.keine with nachweislichVersteuert := true, zweck := .verheizen } = [] ∧
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .verheizen } = [] ∧
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .treibstoff } = [] := by
  decide

/-- Befund: Die Stromerzeugung aus versteuertem Erdgas ist ein Vergütungsgrund (Z 2); Z 1 greift daneben nicht (Modell: ein Zweck, ein
    Grund). Wasserstoff zum Verheizen ist nach Z 3 vergütungsfähig, Erdgas zum Verheizen nicht. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem stromerzeugung_vergutet :
    verguetungsgruende false .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .stromerzeugung } =
      [Verguetungsgrund.stromerzeugung] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true, zweck := .verheizen } =
      [Verguetungsgrund.wasserstoffAndereZwecke] ∧
    verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true, zweck := .verheizen } = [] := by
  decide

/-- Befund: Ohne Nachweis der Versteuerung gibt es keinen Vergütungsgrund, gleich wofür das Erdgas verwendet wird. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ohne_nachweis_keine_verguetung (kundmachung : Bool) (t : Energietraeger) (v : Verwendung)
    (h : v.nachweislichVersteuert = false) : verguetungsgruende kundmachung t v = [] := by
  unfold verguetungsgruende
  simp [h]

/-- Befund: Die Abgabe wächst mit der Menge (schwach monoton in den m³ bei festem Satz). -/
theorem abgabe_monoton (satz : Nat) {a b : Nat} (h : a ≤ b) : abgabe a satz ≤ abgabe b satz := by
  unfold abgabe
  exact Nat.mul_le_mul_right _ h

/-- Befund: Die Lieferung an einen Haushalt in Österreich ist steuerbar, Schuldner ist der Lieferer; der Haushalt hat ihm die
    weiterverrechnete Abgabe zu ersetzen (§ 7 Abs 3). Die Lieferung in Jungholz oder Mittelberg ist nicht steuerbar. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lieferung_an_haushalt :
    tatbestaende ⟨true, true, false, false, false, false⟩ = [Tatbestand.lieferung] ∧
    schuldner Tatbestand.lieferung = Person.lieferer ∧
    tatbestaende ⟨false, true, false, false, false, false⟩ = [] := by
  decide

/-- Befund: Wer Erdgas als Erdgasunternehmen verbraucht, schuldet die Abgabe selbst (Z 2); der Verbrauch von selbst hergestelltem
    Erdgas zählt (anders als bei der Kohle, siehe `KohleAbgG.Abgabe`). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem eigenverbrauch_steuerbar :
    tatbestaende ⟨true, false, false, false, true, false⟩ = [Tatbestand.verbrauch] ∧
    tatbestaende ⟨true, false, false, true, false, false⟩ = [Tatbestand.verbrauch] ∧
    schuldner Tatbestand.verbrauch = Person.verbraucher := by
  decide

end AustrianLawLean.ErdgasAbgG.Abgabe
