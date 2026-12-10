import AustrianLawLean.EStG.Altbestand
import AustrianLawLean.EStG.Kapitalertraege

/-!
# Wertpapiere: realisierte Wertsteigerungen, Derivate, Anschaffungskosten (§§ 27, 27a EStG 1988)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. EStG 1988 § 27 (`NOR40278425`), § 27a
(`NOR40263362`).

Zitate:
* **§ 27 Abs 3 EStG:** „Zu den Einkünften aus realisierten Wertsteigerungen von Kapitalvermögen gehören
  Einkünfte aus der Veräußerung, Einlösung und sonstigen Abschichtung von Wirtschaftsgütern, deren
  Erträge Einkünfte aus der Überlassung von Kapital im Sinne von Abs. 2 sind (einschließlich
  Nullkuponanleihen).“
* **§ 27 Abs 4 EStG:** „Zu den Einkünften aus Derivaten gehören 1. der Differenzausgleich, 2. die
  Stillhalterprämie, 3. Einkünfte aus der Veräußerung und 4. Einkünfte aus der sonstigen Abwicklung bei
  Termingeschäften (beispielsweise Optionen, Futures und Swaps) sowie bei sonstigen derivativen
  Finanzinstrumenten (beispielsweise Indexzertifikaten).“
* **§ 27a Abs 1 EStG** (gekürzt): „Einkünfte aus Kapitalvermögen unterliegen […] 2. in allen anderen
  Fällen einem besonderen Steuersatz von 27,5% und sind bei der Berechnung der Einkommensteuer des
  Steuerpflichtigen weder beim Gesamtbetrag der Einkünfte noch beim Einkommen (§ 2 Abs. 2) zu
  berücksichtigen, sofern nicht die Regelbesteuerung (Abs. 5) anzuwenden ist.“
* **§ 27a Abs 2 Z 2 EStG** (gekürzt): „Abs. 1 gilt nicht für […] 2. Einkünfte aus – Wertpapieren, die
  ein Forderungsrecht verbriefen, – Anteilscheinen und Anteilen an einem § 40 oder § 42 des
  Immobilien-Investmentfondsgesetzes unterliegenden Gebilde einschließlich der als ausgeschüttet
  geltenden Erträge, – der Überlassung von Kryptowährungen im Sinne des § 27b Abs. 2 Z 1, wenn diese
  bei ihrer Begebung in rechtlicher oder tatsächlicher Hinsicht keinem unbestimmten Personenkreis
  angeboten werden;“
* **§ 27a Abs 3 Z 2 lit a EStG:** „Als Einkünfte anzusetzen sind: […] 2. Bei realisierten
  Wertsteigerungen von Kapitalvermögen (§ 27 Abs. 3) a) der Unterschiedsbetrag zwischen dem
  Veräußerungserlös, dem Einlösungs- oder Abschichtungsbetrag und den Anschaffungskosten, jeweils
  inklusive anteiliger Stückzinsen;“
* **§ 27a Abs 3 Z 3 EStG:** „Bei Derivaten (§ 27 Abs. 4): a) im Falle des Differenzausgleichs – beim
  Empfänger des Differenzausgleichs der Unterschiedsbetrag zwischen diesem und den Anschaffungskosten
  des Derivats; – beim Empfänger der Stillhalterprämie oder der Einschüsse (Margins) der
  Unterschiedsbetrag zwischen der Stillhalterprämie bzw. den Einschüssen (Margins) und dem geleisteten
  Differenzausgleich; b) bei Verfall der Option die Stillhalterprämie; c) im Falle der Veräußerung oder
  sonstigen Abschichtung der Unterschiedsbetrag gemäß Abs. 3 Z 2; bei sonstiger Abwicklung
  (Glattstellen) gilt die Stillhalterprämie als Veräußerungserlös.“
* **§ 27a Abs 4 Z 1 EStG:** „Für die Anschaffungskosten gilt Folgendes: 1. Bei unentgeltlichem Erwerb
  sind die Anschaffungskosten des Rechtsvorgängers maßgeblich.“
* **§ 27a Abs 4 Z 2 EStG:** „Bei Wirtschaftsgütern und Derivaten im Sinne des § 27 Abs. 3 und 4, auf
  deren Erträge ein besonderer Steuersatz gemäß Abs. 1 anwendbar ist, sind die Anschaffungskosten ohne
  Anschaffungsnebenkosten anzusetzen. Dies gilt nicht für in einem Betriebsvermögen gehaltene
  Wirtschaftsgüter und Derivate.“
* **§ 27a Abs 4 Z 3 EStG:** „Bei allen in einem Depot befindlichen Wirtschaftsgütern und Derivaten im
  Sinne des § 27 Abs. 3 und 4 mit derselben Wertpapierkennnummer ist bei Erwerb in zeitlicher
  Aufeinanderfolge der gleitende Durchschnittspreis in Euro anzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "EStG 1988 §27 Abs3" --gericht Vwgh` (15 Treffer, 10 gezeigt) und
`ris.py judikatur "EStG 1988 §27a Abs4" --gericht Vwgh` (0 Treffer).
* **VwGH Ro 2020/15/0016 (RS J03, ECLI:AT:VWGH:2020:RO2020150016.J03)**, im Wortlaut: „Dieses
  ‚Realisieren‘ erfolgt grundsätzlich mit der Veräußerung (§ 27 Abs. 3 EStG 1988). Als
  steuerpflichtiges Realisieren der Veräußerung gleichgestellt ist die Entnahme […] oder das sonstige
  Ausscheiden der Wertpapiere aus dem Depot.“ Das Modell folgt dem: Erst die Veräußerung
  (`einkuenfte`) löst die Steuer aus, nicht der Kursanstieg (`kein_ertrag_ohne_veraeusserung`).
  (Weiteres zur Entnahme: `EStG/Wegzug`.)
* Zu § 27a Abs 4 keine Rechtsprechung des VwGH im RIS.

## Befunde

* **Besteuert wird erst der Verkauf, und zwar der Unterschied zwischen Erlös und Anschaffungskosten ohne
  Spesen (`einkuenfte`, `nebenkosten_nie_abziehbar_privat`)**: Kaufspesen und Depotgebühren
  verringern im Privatvermögen den Gewinn nicht, im Betriebsvermögen schon
  (`nebenkosten_betrieb_abziehbar`).
* **Der gleitende Durchschnittspreis ist von der Reihenfolge der Käufe unabhängig
  (`kauf_vertauschbar`)**; verkauft man alle Stücke, sind genau die gesamten Anschaffungskosten
  verbraucht (`verkauf_alles_nimmt_alle_kosten`), und bei Teilverkäufen bleibt keine Summe auf dem Weg
  verloren (`verkauf_erhaelt_kosten`). Rundung: Die Kosten des verkauften Teils werden auf volle Cent
  abgerundet, der Rest bleibt im Posten. Die Anwendung des Durchschnitts hängt am Neubestand, siehe
  unten.
* **Wer Altbestand und Neubestand derselben Aktie hält, hat kein gesetzliches Verkaufsreihenfolge-Gebot
  im Wortlaut der §§ 27, 27a**: § 27a Abs 4 Z 3 bildet den Durchschnitt nur über Wirtschaftsgüter „im
  Sinne des § 27 Abs. 3 und 4“, also über den Neubestand (**Anwendung**: der Altbestand ist nach
  § 124b Z 185 nicht erfasst); wie ein Verkauf auf Alt- und Neubestand aufgeteilt wird, regeln die
  §§ 27, 27a nicht (anders als § 3 KryptowährungsVO bei Krypto). **Verwaltungspraxis (Richtlinie, bindet
  keine Gerichte):** EStR 2000 Rz 6103e (eingefügt durch den EStR-Wartungserlass 2013, BMF-010203/0252-VI/6/2013 vom 5. Juni
  2013, Findok; in den Wartungserlässen 2018 und 2024 bis 2026 nicht geändert):
  „Werden einzelne, sukzessiv erworbene Wertpapiere verkauft, ist für Zwecke der Abgrenzung von Alt- und
  Neuvermögen grundsätzlich davon auszugehen, dass die früher erworbenen Wertpapiere zuerst veräußert
  werden (FIFO-Verfahren).“ Kann der Steuerpflichtige den Bestand am 31. 12. 2010 (Aktien, Investmentfonds)
  bzw. 31. 3. 2012 (sonstige Wirtschaftsgüter, Derivate) „anhand geeigneter Dokumente (insbesondere
  Depotauszug) dokumentieren, kann eine Zuordnung durch den Steuerpflichtigen erfolgen“. Das Modell folgt
  dem als Voreinstellung (`fifo_aus_altbestand`: zuerst der Altbestand), **gestützt nur auf eine Auslegungsquelle** (Richtlinie ohne Rang, siehe
  `Grundlagen.Auslegungsquellen`; weder Wortlaut noch Rechtsprechung); die Zuordnung bleibt Parameter
  (`verkaufteAusAltbestand` im Fall 5.12), weil der Steuerpflichtige sie belegen kann. Eine Entscheidung
  eines Gerichts dazu fand sich nicht (RIS-Volltextsuche).
* **Aktien und Investmentfonds haben 27,5 %, Anleihen und Immobilienfonds nur, wenn sie einem unbestimmten
  Personenkreis angeboten wurden (`satz_oeffentlich_27_5`)**; sonst gilt der Tarif
  (`satz_privat_platziert_tarif`, nach § 27a Abs 2 Z 2 und Abs 2a). Der Wortlaut nennt als Fondsanteile in
  Abs 2 Z 2 nur die nach § 40 und § 42 ImmoInvFG; die Bedingung „keinem unbestimmten Personenkreis angeboten“
  steht am Ende der drei Teilstriche (Forderungswertpapiere, Immobilienfonds, Krypto) und gilt für alle drei.
  Was ein unbestimmter Personenkreis ist, ist Parameter.
  **Erlässe zu Investmentfonds (Issue 84, teilweise):** Die Investmentfondsrichtlinien 2018 des BMF (InvFR
  2018, GZ BMF-010200/0019-IV/1/2018 vom 19. Juli 2018; Erlass, **keine Rechtsnorm**, bindet kein Gericht;
  https://findok.bmf.gv.at/findok/resources/pdf/0c52ac50-ce37-4f10-b952-ac7d4f71ffc6/74706.1.-1.X.pdf)
  sagen in Rz 149 zu § 27a Abs 2 Z 2 zweiter Teilstrich: „Diese Bestimmung ist für Investmentfonds
  (einschließlich AIF sowie Gebilde im Sinne des § 188 Abs. 1 Z 3 InvFG 2011) nicht anwendbar. Werden
  diese daher nicht öffentlich angeboten, unterliegen alle Kapitalerträge (Ausschüttungen und
  ausschüttungsgleiche Erträge) dem Sondersteuersatz gemäß § 27a Abs. 1 Z 2 EStG 1988. Enthält der Fonds
  allerdings nicht öffentlich angebotene Wirtschaftsgüter, muss der Fondsanteil zumindest in einer Weise
  angeboten werden, die einem öffentlichen Angebot gleichkommt.“ Für den Verkauf nennt Rz 154: „Die
  Veräußerung von nach dem 31.12.2010 entgeltlich erworbenen Anteilen an Investmentfondsvermögen führt im
  außerbetrieblichen Bereich, unabhängig von der Behaltedauer, beim Anleger zu steuerpflichtigen
  Einkünften iSd § 27 Abs. 3 EStG 1988 zum besonderen Steuersatz in Höhe von 27,5% gemäß § 27a Abs. 1 Z
  2 EStG 1988“. Zu Abs 2a der EStR-Wartungserlass 2024 (BMF-AV Nr. 40/2024, GZ 2023-0.871.819 vom 13.
  März 2024, Rz 6225a, S. 100; https://findok.bmf.gv.at/findok/resources/pdf/6d60018f-8fa6-4153-90ed-c99e2f01fe06/82676.1.1.pdf):
  Abs 2a gelte für ausgeschüttete oder als ausgeschüttet geltende Erträge aus Fonds, deren Anteile einem
  unbestimmten Personenkreis angeboten wurden; „Das ist in der Regel nicht der Fall, wenn es sich um
  einen Spezialfonds oder um einen Fonds handelt, der für einen von vornherein eingeschränkten
  Personenkreis errichtet wird.“ Das stützt die Modellannahme (InvFG-Fonds immer 27,5 %) für Verkauf und
  Ausschüttung in der Verwaltungspraxis. **Lesart:** Für Ausschüttungen aus einem Fonds mit
  eingeschränktem Personenkreis, der nicht öffentlich angebotene Forderungswertpapiere hält, ist die
  Anwendung des Abs 2 Z 2 auf die Fondseinkünfte nicht belegt (Rz 149 verlangt ein einem öffentlichen
  Angebot gleichkommendes Angebot des Fondsanteils). Eine VwGH-Entscheidung dazu wurde nicht gefunden;
  die InvFR wurden nur in der Ausgabe vom 19. Juli 2018 gelesen, spätere Änderungen sind nicht geprüft.
  Im Normtext selbst steht in § 27a Abs 1 (`NOR40263362`, vorletzter Satz, so schon in der Fassung vom
  31. 12. 2017): „Auf tatsächlich ausgeschüttete und als ausgeschüttet geltende Erträge aus Einkünften im
  Sinne des § 27 aus einem § 186 oder § 188 des Investmentfondsgesetzes 2011 oder einem § 40 oder § 42 des
  Immobilien-Investmentfondsgesetzes unterliegenden Gebilde ist Z 2 anzuwenden.“ Das nennt für Ausschüttungen
  (nicht für den Verkauf von Anteilen) den Satz von 27,5 % ohne Bedingung zum Angebot; wie sich der Satz zur
  Ausnahme in Abs 2 („Abs. 1 gilt nicht für […]“) und zu Abs 2a verhält, sagt der Wortlaut nicht, und eine
  Entscheidung dazu gibt es im RIS nicht (VwGH `EStG 1988 §27a Abs2`: 7 Rechtssätze, alle zu Ro 2019/15/0184
  und zu Derivaten nach Abs 2 Z 7, abgefragt 6. Dezember 2026).
  Abgefragt (Issue #84, Stand 9. 12. 2026): RIS-Judikatur Vwgh, Volltext „Investmentfonds unbestimmten
  Personenkreis“ seit 1. 1. 2019 (0 Treffer) und „nicht öffentlich angeboten Investmentfonds 27a“ (0 Treffer);
  eine Abfrage der Anwendung Bfg über die OGD-Judikatur-Schnittstelle (v2.6) scheiterte an deren Schema, das BFG ist also ungeprüft; Findok und ErläutRV nicht
  weiter durchsucht. Beispiel mit beiden Seiten: `beispiel_fonds_angebot`.
* **Der Verlust bei einem Derivat kommt zustande, wenn der Differenzausgleich kleiner als die
  Anschaffungskosten ist (`derivat_differenzausgleich_verlust`)**, die Prämie beim Verfall des
  Optionsrechts ist voller Ertrag des Stillhalters (`derivat_stillhalter_verfall`).
* **Ausländische Quellensteuer wird höchstens bis zu dem Betrag angerechnet, den das
  Doppelbesteuerungsabkommen als Obergrenze vorsieht (`anrechnung_hoechstens`)**; diese Obergrenze
  (oft 15 %) ist keine Norm des EStG und deshalb **Parameter** des Aufrufers, kein Wert im Modell.

**Annahmen:** Beträge in Cent, Steuer auf volle Cent abgerundet. Der Veräußerungserlös enthält
Stückzinsen nur, wenn man sie in `erloes` und `ak` einrechnet (nicht eigens modelliert). Ein
Ergebnis nach altem Recht, das das Modell nicht ausrechnet, ist `none`.

## Nicht modelliert

* Stückzinsen (§ 27 Abs 6 Z 5), Kapitalmaßnahmen (Verordnung nach § 27a Abs 4 Z 3), Kapitalerhöhung aus
  Gesellschaftsmitteln (§ 27a Abs 4 Z 4), unentgeltlicher Erwerb (Z 1: Anschaffungskosten des
  Rechtsvorgängers, hier nur als Eingabe `ak`), Tausch (§ 27 Abs 1 Satz 2, § 6 Z 14).
* Die Steuerabgeltung (§ 97), die Regelbesteuerungsoption (siehe `Kapitalertraege.optionLohnt`),
  Schwerpunkt der betrieblichen Tätigkeit (§ 27a Abs 6).
* Abgrenzung unbestimmter Personenkreis, nicht verbriefte Derivate (§ 27a Abs 2 Z 7).
* Das Doppelbesteuerungsabkommen selbst und die Anrechnung nach § 97 Abs 2 Satz 3.
* Altbestand und Wegzug: siehe `EStG/Altbestand`, `EStG/Wegzug`; Verlustausgleich:
  `EStG/Verlustausgleich`; ausschüttungsgleiche Erträge: `InvFG/Ausschuettungsgleich`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Wertpapiere

open Kapitalertraege Altbestand

/-! ## Einkünfte aus der Veräußerung -/

/-- § 27a Abs 4 Z 2: Die Anschaffungskosten für den Ansatz. Im Privatvermögen ohne
    Anschaffungsnebenkosten, im Betriebsvermögen mit ihnen. -/
def ansatzKosten (ak nebenkosten : Nat) (betrieb : Bool) : Nat :=
  if betrieb then ak + nebenkosten else ak

/-- § 27a Abs 3 Z 2 lit a: Einkünfte aus der Veräußerung (Cent) sind Erlös minus die nach Abs 4 Z 2
    anzusetzenden Anschaffungskosten. Ein negativer Wert ist ein Verlust. -/
def einkuenfte (erloes ak nebenkosten : Nat) (betrieb : Bool) : Int :=
  (erloes : Int) - ansatzKosten ak nebenkosten betrieb

/-- Einkünfte aus der Veräußerung nach dem Regime von `Altbestand.behandlung`: Neubestand
    Erlös minus Kosten, Altbestand steuerfrei (null). `none`: Das Modell rechnet es nicht aus (alte
    Spekulationsfrist mit Freigrenze, Forderungswertpapiere nach altem Recht). -/
def einkuenfteNachRegime (b : Behandlung) (erloes ak : Nat) : Option Int :=
  match b with
  | .kapitalvermoegen => some (einkuenfte erloes ak 0 false)
  | .steuerfreiAltbestand => some 0
  | .spekulationsgeschaeftAlt => none
  | .altForderungswertpapier => none

/-- EStR 2000 Rz 6103e (Richtlinie, keine Rechtsnorm): Voreinstellung für den Teilverkauf gleicher
    Wertpapiere aus Alt- und Neubestand. „Die früher erworbenen Wertpapiere“ gelten „zuerst veräußert“ (FIFO):
    Von `verkauft` Stücken kommen zuerst bis zu `alt` aus dem Altbestand, der Rest aus dem Neubestand.
    Ergebnis: (Stück aus dem Altbestand, Stück aus dem Neubestand). Gilt nicht, wenn der Steuerpflichtige
    den Bestand dokumentiert und anders zuordnet. -/
def fifoAusAltbestand (alt verkauft : Nat) : Nat × Nat := (min alt verkauft, verkauft - alt)

/-- Nach FIFO geht nichts verloren, und aus dem Neubestand wird erst verkauft, wenn der Altbestand
    aufgebraucht ist. -/
theorem fifo_aus_altbestand (alt verkauft : Nat) :
    (fifoAusAltbestand alt verkauft).1 + (fifoAusAltbestand alt verkauft).2 = verkauft ∧
      ((fifoAusAltbestand alt verkauft).2 = 0 ∨ (fifoAusAltbestand alt verkauft).1 = alt) := by
  simp only [fifoAusAltbestand]
  omega

/-- Fall 5.12: 100 von 200 Alpha-Aktien (100 davon Altbestand) verkauft: alle 100 kommen aus dem
    Altbestand, keine aus dem Neubestand. -/
example : fifoAusAltbestand 100 100 = (100, 0) := by decide

/-- Mehr als der Altbestand verkauft (150 von 200, 100 alt): 100 alt und 50 neu. -/
example : fifoAusAltbestand 100 150 = (100, 50) := by decide

/-! ## Besteuerung und Steuersatz -/

/-- § 27a Abs 1 und 2 Z 2: Satz für Einkünfte aus Wertpapieren und Fonds: 27,5 %. Bei einem
    Forderungswertpapier oder Immobilienfondsanteil, der keinem unbestimmten Personenkreis angeboten
    wurde (Parameter), gilt der besondere Satz nicht, sondern der Tarif. Anteile an Investmentfonds nach
    InvFG (§§ 186, 188) nennt Abs 2 Z 2 zweiter Teilstrich nicht (nur § 40 und § 42 ImmoInvFG), für sie
    gilt im Wortlaut immer 27,5 % (Erlasslage: InvFR 2018 Rz 149 und 154). **Lesart:** Ein nicht öffentlich
    angebotener Fonds mit eingeschränktem Personenkreis, der nicht öffentlich angebotene
    Forderungswertpapiere hält, ist für Ausschüttungen nicht belegt (Abs 2a, Erlass Rz 6225a); das Modell
    gibt auch dafür 27,5 % (Issue 84). -/
def satz (g : Gegenstand) (unbestimmterPersonenkreis : Bool) : Besteuerung :=
  match g with
  | .forderungswertpapier => if unbestimmterPersonenkreis then .besonderer 275 else .tarif
  | .fondsanteil => .besonderer 275
  | .immobilienfondsanteil => if unbestimmterPersonenkreis then .besonderer 275 else .tarif
  | .koerperschaftsanteil => .besonderer 275
  | .derivat => .besonderer 275

/-- Die Steuer mit dem besonderen Satz auf Einkünfte in Cent (abgerundet, Verlust: null), `none`
    beim Tarif. -/
def steuerBesonders (b : Besteuerung) (einkuenfte : Int) : Option Nat :=
  match b with
  | .besonderer p => some (einkuenfte.toNat * p / 1000)
  | .tarif => none

/-! ## Gleitender Durchschnittspreis (§ 27a Abs 4 Z 3) -/

/-- Die Stücke einer Wertpapierkennnummer in einem Depot samt ihren Anschaffungskosten (Cent). -/
structure Posten where
  /-- Stückzahl. -/
  stueck : Nat
  /-- Anschaffungskosten aller Stücke, ohne Nebenkosten. -/
  kosten : Nat
  deriving DecidableEq, Repr

/-- Kauf von `n` Stück für `k` Cent: Durchschnitt im Posten (§ 27a Abs 4 Z 3). -/
def kauf (p : Posten) (n k : Nat) : Posten := ⟨p.stueck + n, p.kosten + k⟩

/-- Verkauf von `n` Stück: Anschaffungskosten des verkauften Teils (abgerundet) und neuer Posten.
    `none`, wenn mehr verkauft wird, als im Depot liegt. -/
def verkauf (p : Posten) (n : Nat) : Option (Nat × Posten) :=
  if n ≤ p.stueck ∧ 0 < p.stueck then
    some (p.kosten * n / p.stueck, ⟨p.stueck - n, p.kosten - p.kosten * n / p.stueck⟩)
  else none

/-! ## Derivate (§ 27a Abs 3 Z 3) -/

/-- Z 3 lit a erster Teilstrich: Der Empfänger eines Differenzausgleichs hat Einkünfte in Höhe von
    Differenzausgleich minus Anschaffungskosten des Derivats. -/
def derivatDifferenzausgleich (ausgleich ak : Nat) : Int := (ausgleich : Int) - ak

/-- Z 3 lit a zweiter Teilstrich: Beim Stillhalter Prämie minus geleisteter Differenzausgleich. -/
def derivatStillhalter (praemie geleistet : Nat) : Int := (praemie : Int) - geleistet

/-- Z 3 lit b: Bei Verfall der Option ist die Stillhalterprämie die Einkunft. -/
def derivatVerfall (praemie : Nat) : Int := praemie

/-! ## Ausländische Dividenden (nur Parameter) -/

/-- Quellensteuer des Auslands (Cent) und Obergrenze der Anrechnung nach dem
    Doppelbesteuerungsabkommen (Cent; **Parameter**, keine Norm des EStG): angerechnet wird das
    kleinere von beiden. -/
def anrechnung (quellensteuer hoechstanrechnung : Nat) : Nat := min quellensteuer hoechstanrechnung

/-- Die österreichische Steuer (27,5 %, abgerundet) auf eine Dividende (Cent) nach Anrechnung der
    ausländischen Quellensteuer, nicht unter null. -/
def restsSteuerAuslandsdividende (dividende quellensteuer hoechstanrechnung : Nat) : Nat :=
  dividende * 275 / 1000 - anrechnung quellensteuer hoechstanrechnung

/-! ## Sätze -/

/-- Erlös minus Anschaffungskosten: 100 Stück zu 30 Euro gekauft, zu 50 Euro verkauft. -/
theorem beispiel_einkuenfte : einkuenfte 500000 300000 0 false = 200000 := by decide

/-- Ohne Verkauf kein Ertrag: Solange nichts veräußert, eingelöst oder ausgeschieden ist, gibt es keine
    Einkünfte nach § 27 Abs 3; im Modell ist die einzige Quelle `einkuenfte` mit einem Erlös. Gleichstand
    von Erlös und Kosten ergibt null, ein Kursanstieg allein nichts. -/
theorem kein_ertrag_ohne_veraeusserung (ak nk : Nat) (b : Bool) (h : b = false) :
    einkuenfte ak ak nk b = 0 := by
  subst h; simp [einkuenfte, ansatzKosten]

/-- Im Privatvermögen ändern die Anschaffungsnebenkosten die Einkünfte nie. -/
theorem nebenkosten_nie_abziehbar_privat (erloes ak nk nk' : Nat) :
    einkuenfte erloes ak nk false = einkuenfte erloes ak nk' false := by
  simp [einkuenfte, ansatzKosten]

/-- Im Betriebsvermögen verringern sie den Gewinn. -/
theorem nebenkosten_betrieb_abziehbar (erloes ak nk : Nat) :
    einkuenfte erloes ak nk true = (erloes : Int) - ak - nk := by
  simp [einkuenfte, ansatzKosten]; omega

/-- Beispiel: Nebenkosten von 50 Euro ändern im Privatvermögen nichts, im Betrieb senken sie
    den Gewinn von 2 000 auf 1 950 Euro. -/
theorem beispiel_nebenkosten :
    einkuenfte 500000 300000 5000 false = 200000 ∧ einkuenfte 500000 300000 5000 true = 195000 := by
  decide

/-- Die Reihenfolge der Käufe ändert den Posten nicht. -/
theorem kauf_vertauschbar (p : Posten) (n1 k1 n2 k2 : Nat) :
    kauf (kauf p n1 k1) n2 k2 = kauf (kauf p n2 k2) n1 k1 := by
  simp [kauf, Nat.add_comm, Nat.add_left_comm]

/-- Verkauf des gesamten Postens nimmt genau alle Anschaffungskosten mit. -/
theorem verkauf_alles_nimmt_alle_kosten (p : Posten) (h : 0 < p.stueck) :
    verkauf p p.stueck = some (p.kosten, ⟨0, 0⟩) := by
  have e : p.kosten * p.stueck / p.stueck = p.kosten := Nat.mul_div_cancel _ h
  simp [verkauf, h, e]

/-- Beim Teilverkauf bleibt nichts auf dem Weg verloren: die Kosten des verkauften Teils und die
    Kosten des Rests ergeben die ursprünglichen Kosten. -/
theorem verkauf_erhaelt_kosten (p : Posten) (n a : Nat) (q : Posten)
    (h : verkauf p n = some (a, q)) : a + q.kosten = p.kosten := by
  unfold verkauf at h
  split at h
  · rename_i hc
    have hle : p.kosten * n / p.stueck ≤ p.kosten :=
      Nat.div_le_of_le_mul (by
        have := Nat.mul_le_mul_left p.kosten hc.1
        rw [Nat.mul_comm p.stueck p.kosten]; exact this)
    injection h with h
    injection h with h1 h2
    subst h1; subst h2
    simp only
    omega
  · simp at h

/-- Beispiel ETF-Sparplan: drei Käufe zu je 10 Stück für 1 000, 800 und 1 200 Euro; 10 Stück
    verkauft: Anschaffungskosten 1 000 Euro, Rest 20 Stück zu 2 000 Euro. -/
theorem beispiel_durchschnitt :
    verkauf (kauf (kauf (kauf ⟨0, 0⟩ 10 100000) 10 80000) 10 120000) 10
      = some (100000, ⟨20, 200000⟩) := by decide

/-- 27,5 % für Aktien, Investmentfonds (auch ohne öffentliches Angebot) und öffentlich angebotene Anleihen
    und Immobilienfonds. -/
theorem satz_oeffentlich_27_5 :
    satz .koerperschaftsanteil false = .besonderer 275 ∧
    satz .fondsanteil false = .besonderer 275 ∧
    satz .forderungswertpapier true = .besonderer 275 ∧
    satz .immobilienfondsanteil true = .besonderer 275 := by
  decide

/-- Issue #84, beide Seiten: Ein Investmentfonds hat im Modell 27,5 % unabhängig vom Angebot (Erlasslage
    InvFR 2018 Rz 149 und 154), eine nicht öffentlich angebotene Anleihe dagegen den Tarif, eine öffentlich
    angebotene 27,5 %. 1 000 Euro Einkünfte bringen beim Fonds 275 Euro Steuer. -/
theorem beispiel_fonds_angebot :
    satz .fondsanteil true = .besonderer 275 ∧ satz .fondsanteil false = .besonderer 275 ∧
    satz .forderungswertpapier false = .tarif ∧ satz .forderungswertpapier true = .besonderer 275 ∧
    steuerBesonders (satz .fondsanteil false) 100000 = some 27500 ∧
    steuerBesonders (satz .forderungswertpapier false) 100000 = none := by decide

/-- Nicht öffentlich angebotene Anleihen und Immobilienfonds unterliegen dem Tarif. -/
theorem satz_privat_platziert_tarif :
    satz .forderungswertpapier false = .tarif ∧ satz .immobilienfondsanteil false = .tarif := by decide

/-- Ein Verlust ergibt keine Steuer. -/
theorem verlust_keine_steuer (e : Int) (h : e ≤ 0) :
    steuerBesonders (.besonderer 275) e = some 0 := by
  simp [steuerBesonders]
  omega

/-- Neubestand: 20 000 Euro Gewinn bringen 5 500 Euro Steuer; Altbestand ist steuerfrei. -/
theorem beispiel_regime :
    (einkuenfteNachRegime .kapitalvermoegen 5000000 3000000).bind (steuerBesonders (.besonderer 275))
      = some 550000 ∧
    einkuenfteNachRegime .steuerfreiAltbestand 5000000 200000 = some 0 ∧
    einkuenfteNachRegime .spekulationsgeschaeftAlt 5000000 200000 = none := by decide

/-- Differenzausgleich unter den Anschaffungskosten: Verlust. -/
theorem derivat_differenzausgleich_verlust :
    derivatDifferenzausgleich 30000 50000 = -20000 ∧ derivatDifferenzausgleich 80000 50000 = 30000 := by
  decide

/-- Verfall der Option: die ganze Prämie ist Einkunft des Stillhalters; bei Ausübung zählt der
    geleistete Differenzausgleich. -/
theorem derivat_stillhalter_verfall :
    derivatVerfall 12000 = 12000 ∧ derivatStillhalter 12000 20000 = -8000 := by decide

/-- Die Anrechnung übersteigt nie die Obergrenze und nie die Quellensteuer. -/
theorem anrechnung_hoechstens (q h : Nat) : anrechnung q h ≤ h ∧ anrechnung q h ≤ q := by
  exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-- Beispiel: 1 000 Euro Dividende, 15 % Quellensteuer, Obergrenze 15 % (Parameter): 275 Euro
    Steuer minus 150 Euro; bei 30 % Quellensteuer wird trotzdem nur bis 150 Euro angerechnet. -/
theorem beispiel_auslandsdividende :
    restsSteuerAuslandsdividende 100000 15000 15000 = 12500 ∧
    restsSteuerAuslandsdividende 100000 30000 15000 = 12500 := by decide

end AustrianLawLean.EStG.Wertpapiere
