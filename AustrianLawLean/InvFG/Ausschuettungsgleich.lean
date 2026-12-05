import AustrianLawLean.EStG.Wertpapiere

/-!
# Ausschüttungsgleiche Erträge von Investmentfonds (§ 186 InvFG 2011)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. InvFG 2011 § 186 (`NOR40263477`,
Gesetzesnummer 20007389); EStG 1988 § 27a (`NOR40263362`), § 97 (`NOR40254919`).

Zitate:
* **§ 186 Abs 1 Satz 1 InvFG 2011** (gekürzt): „Die ausgeschütteten Erträge aus Einkünften im Sinne des
  § 27 des Einkommensteuergesetzes 1988 abzüglich der damit in Zusammenhang stehenden Aufwendungen eines
  1. Kapitalanlagefonds, einschließlich eines Gebildes, das eine Bewilligung gemäß § 50 benötigt, […]
  sind beim Anteilinhaber steuerpflichtige Einnahmen.“
* **§ 186 Abs 2 Z 1 lit a Satz 1 InvFG 2011** (gekürzt): „Erfolgt keine tatsächliche Ausschüttung im Sinne
  des Abs. 1 oder werden nicht sämtliche Erträge im Sinne des Abs. 1 ausgeschüttet, gelten die nicht
  ausgeschütteten Erträge aus der Überlassung von Kapital im Sinne des § 27 Abs. 2 sowie laufende
  Einkünfte aus Kryptowährungen gemäß § 27b Abs. 2 des Einkommensteuergesetzes 1988 sowie 60 vH des
  positiven Saldos aus Einkünften im Sinne des § 27 Abs. 3 und 4 sowie des § 27b Abs. 3 Einkommensteuergesetz
  1988 abzüglich der damit in Zusammenhang stehenden Aufwendungen eines Kapitalanlagefonds an die
  Anteilinhaber in dem aus dem Anteilrecht sich ergebenden Ausmaß nach Maßgabe der lit. b als ausgeschüttet
  (ausschüttungsgleiche Erträge).“
* **§ 186 Abs 2 Z 1 lit a Satz 2 und 3 InvFG 2011:** „Bei in einem Betriebsvermögen gehaltenen
  Anteilscheinen gilt der gesamte positive Saldo aus Einkünften im Sinne des § 27 Abs. 3 und 4 sowie des
  § 27b Abs. 3 des Einkommensteuergesetzes 1988 abzüglich der damit im Zusammenhang stehenden Aufwendungen
  als ausgeschüttet. Werden die als ausgeschüttet geltenden Erträge später tatsächlich ausgeschüttet, sind
  sie steuerfrei.“
* **§ 186 Abs 2 Z 1 lit b InvFG 2011:** „Die ausschüttungsgleichen Erträge gelten beim Anteilinhaber
  unabhängig von der Art der Einkünfteermittlung zu folgenden Zeitpunkten als steuerpflichtige Einnahmen:
  aa) bei Auszahlung der Kapitalertragsteuer (§ 58 Abs. 2) am Auszahlungstag; bb) ansonsten zum Zeitpunkt
  der Veröffentlichung der für die ertragsteuerliche Behandlung relevanten Daten durch die Meldestelle auf
  Grund einer fristgerechten Meldung; cc) in allen anderen Fällen zu dem in Z 3 genannten Zeitpunkt.“
* **§ 186 Abs 2 Z 3 Satz 1 und 2 InvFG 2011:** „Erfolgt keine Meldung gemäß Z 2 betreffend der
  Ausschüttung, ist die Ausschüttung zur Gänze steuerpflichtig. Erfolgt keine Meldung gemäß Z 2
  betreffend der ausschüttungsgleichen Erträge im Sinne der Z 1, sind diese in Höhe von 90 vH des
  Unterschiedsbetrages zwischen dem ersten und letzten im Kalenderjahr festgesetzten Rücknahmepreis,
  mindestens jedoch in Höhe von 10 vH des am Ende des Kalenderjahres festgesetzten Rücknahmepreises zu
  schätzen.“
* **§ 186 Abs 2 Z 3 Satz 3 InvFG 2011:** „Die auf diese Weise ermittelten ausschüttungsgleichen Erträge
  gelten jeweils als zum 31. Dezember eines jeden Jahres zugeflossen.“
* **§ 186 Abs 3 Satz 1 und 2 InvFG 2011:** „Die realisierte Wertsteigerung bei Veräußerung des
  Anteilscheines oder des Anteils an einem AIF oder einem WKF unterliegt unabhängig von der Art der
  laufend erzielten Einkünfte der Besteuerung gemäß § 27 Abs. 3 des Einkommensteuergesetzes 1988.
  Ausschüttungsgleiche Erträge erhöhen, steuerfreie Ausschüttungen (insbesondere jene gemäß Abs. 2 Z 1 lit.
  a letzter Satz) und Ausschüttungen, die keine Einkünfte im Sinne des Einkommensteuergesetzes 1988 sind,
  vermindern beim Anteilinhaber die Anschaffungskosten (§ 27a Abs. 3 Z 2 des Einkommensteuergesetzes 1988)
  des Anteilscheines oder des Anteils an einem AIF oder einem WKF.“
* **§ 27a Abs 1 Satz 2 EStG:** „Auf tatsächlich ausgeschüttete und als ausgeschüttet geltende Erträge aus
  Einkünften im Sinne des § 27 aus einem § 186 oder § 188 des Investmentfondsgesetzes 2011 oder einem § 40
  oder § 42 des Immobilien-Investmentfondsgesetzes unterliegenden Gebilde ist Z 2 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "InvFG 2011 §186" --gericht Vwgh` (12 Treffer, 10 gezeigt).
* **VwGH Ra 2021/15/0085 (RS L01, ECLI:AT:VWGH:2023:RA2021150085.L01)**, im Wortlaut: „Der Anteilinhaber
  hat im Zuge des Selbstnachweises demnach dieselben steuerrelevanten Daten zu berechnen und
  nachzuweisen, wie ein steuerlicher Vertreter; eine vereinfachte Berechnung ist nicht vorgesehen.“
  Das betrifft den Nachweis nach Abs 2 Z 3 (im Modell nicht abgebildet, siehe „Nicht modelliert“).
* VwGH Ro 2022/13/0014 und Ra 2021/13/0162 (§ 188 InvFG 2011, ausländische Fonds und
  Kapitalverkehrsfreiheit) betreffen nicht § 186 und werden nicht verwendet.

## Befunde

* **Wer einen Fonds hält, der nichts ausschüttet, hat trotzdem Einnahmen: die ausschüttungsgleichen
  Erträge (`ausschuettungsgleich`)**. Sie bestehen im Privatvermögen aus den nicht ausgeschütteten
  Zinsen und Dividenden und 60 % des positiven Saldos der Fonds-Wertsteigerungen, im Betriebsvermögen aus
  dem ganzen Saldo (`privat_hoechstens_betrieb`, `beispiel_ausschuettungsgleich`).
* **Die Steuer auf ausschüttungsgleiche Erträge wird beim Verkauf nicht noch einmal fällig
  (`doppelbesteuerung_vermieden`)**: Sie erhöhen die Anschaffungskosten, und die später tatsächlich
  ausgeschüttete steuerfreie Ausschüttung vermindert sie um denselben Betrag. Ohne die Erhöhung
  würde der Gewinn beim Verkauf zu hoch (`beispiel_ohne_erhoehung_zu_hoch`).
* **Ohne Meldung schätzt das Gesetz hoch (`schaetzung_mindestens_zehntel`)**: mindestens 10 % des
  Rücknahmepreises am Jahresende, sonst 90 % des Kurszuwachses im Jahr; die Ausschüttung ist zur Gänze
  steuerpflichtig (`ohne_meldung_ganz_steuerpflichtig`). Der Anteilinhaber kann das durch Nachweis
  entkräften (Nachweis nicht modelliert).
* **Zuflusszeitpunkt: Auszahlung der Kapitalertragsteuer, sonst Veröffentlichung der Daten, sonst
  31. Dezember (`zufluss_vorrang`)**.
* **Der Verkauf des Fondsanteils unterliegt § 27 Abs 3, gleich wie die laufenden Erträge besteuert
  wurden (`veraeusserung_einkuenfte`)**; der Satz ist 27,5 % (siehe `Wertpapiere.satz`).

**Annahmen:** Die Beträge der Parameter sind schon der Anteil des Anteilinhabers am Fonds. Die Fonds
in der Datei sind die des § 186 Abs 1 Z 1 bis 3; dessen Begriffe „Meldung“ und „Meldestelle“ stehen im
Wortlaut, Bezeichnungen wie „Meldefonds“ werden nicht verwendet.

## Nicht modelliert

* Verlustverrechnung im Fonds (Abs 1 Satz 2), Abspaltung, Verschmelzung (Abs 4), Auszahlung des
  Anteilscheins (Abs 3 letzter Satz), ausländische Fonds (§ 188), Immobilienfonds (ImmoInvFG).
* Die Meldung selbst (Abs 2 Z 2): steuerlicher Vertreter, Meldestelle, Frist.
* Der Nachweis des Anteilinhabers (Z 3 Satz 4, Z 4) und die Korrektur der Kapitalertragsteuer.
* Aufwendungen des Fonds (Parameter, schon abgezogen), Stückzahl und Anteil je Anteilschein.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.InvFG.Ausschuettungsgleich

open Grundlagen

/-- § 186 Abs 2 Z 1 lit a: ausschüttungsgleiche Erträge (Cent) des Anteilinhabers.
    `laufend`: nicht ausgeschüttete Erträge aus der Überlassung von Kapital (Zinsen, Dividenden),
    `saldo`: positiver Saldo der Fonds-Einkünfte aus Wertsteigerungen und Derivaten (negativ zählt
    null), `betrieb`: Anteile im Betriebsvermögen (dann der ganze Saldo, sonst 60 %, abgerundet). -/
def ausschuettungsgleich (laufend : Nat) (saldo : Int) (betrieb : Bool) : Nat :=
  laufend + (if betrieb then saldo.toNat else saldo.toNat * 60 / 100)

/-- § 186 Abs 2 Z 1 lit b: Zeitpunkt, zu dem die ausschüttungsgleichen Erträge als zugeflossen gelten
    (`kestAuszahlung`: Auszahlungstag der Kapitalertragsteuer, `meldung`: Zeitpunkt der
    Veröffentlichung; sonst Z 3: 31. Dezember des Jahres `jahr`). -/
def zufluss (kestAuszahlung meldung : Option Datum) (jahr : Nat) : Datum :=
  match kestAuszahlung, meldung with
  | some d, _ => d
  | none, some m => m
  | none, none => ⟨jahr, 12, 31⟩

/-- § 186 Abs 2 Z 3 Satz 2: Schätzung ohne Meldung, je Anteil (Cent): 90 % des Unterschieds zwischen
    erstem und letztem Rücknahmepreis des Jahres, mindestens 10 % des Rücknahmepreises am Ende. -/
def schaetzung (erster letzter : Nat) : Nat := max ((letzter - erster) * 90 / 100) (letzter / 10)

/-- § 186 Abs 2 Z 3 Satz 1: Steuerpflichtiger Teil einer Ausschüttung (Cent). Mit Meldung der
    Teil ohne den steuerfreien Teil früherer ausschüttungsgleicher Erträge; ohne Meldung die ganze. -/
def steuerpflichtigeAusschuettung (meldung : Bool) (ausschuettung steuerfrei : Nat) : Nat :=
  if meldung then ausschuettung - steuerfrei else ausschuettung

/-- § 186 Abs 3 Satz 2: Anschaffungskosten (Cent) nach ausschüttungsgleichen Erträgen `ag`
    (erhöhen) und steuerfreien Ausschüttungen `frei` (vermindern); `Int`, weil die Verminderung
    unter null gehen könnte. -/
def anschaffungskostenNach (ak ag frei : Nat) : Int := (ak : Int) + ag - frei

/-- § 186 Abs 3 Satz 1 mit § 27a Abs 3 Z 2 lit a EStG: Einkünfte aus der Veräußerung des Anteilscheins
    (Cent) sind Erlös minus die angepassten Anschaffungskosten. -/
def veraeusserungEinkuenfte (erloes : Nat) (ak : Int) : Int := (erloes : Int) - ak

/-! ## Sätze -/

/-- Im Privatvermögen sind die ausschüttungsgleichen Erträge nie höher als im Betriebsvermögen. -/
theorem privat_hoechstens_betrieb (l : Nat) (s : Int) :
    ausschuettungsgleich l s false ≤ ausschuettungsgleich l s true := by
  simp only [ausschuettungsgleich]
  have : s.toNat * 60 / 100 ≤ s.toNat := Nat.div_le_of_le_mul (by omega)
  simp
  omega

/-- Beispiel: 100 Euro nicht ausgeschüttete Zinsen und Dividenden und 500 Euro Saldo der
    Wertsteigerungen ergeben im Privatvermögen 100 + 300 Euro, im Betrieb 100 + 500 Euro; ein
    negativer Saldo bringt nichts. -/
theorem beispiel_ausschuettungsgleich :
    ausschuettungsgleich 10000 50000 false = 40000 ∧ ausschuettungsgleich 10000 50000 true = 60000 ∧
    ausschuettungsgleich 10000 (-20000) false = 10000 := by decide

/-- Versteuerte ausschüttungsgleiche Erträge, später als steuerfreie Ausschüttung ausgezahlt, lassen die
    Anschaffungskosten unverändert: keine Doppelbesteuerung. -/
theorem doppelbesteuerung_vermieden (ak ag : Nat) :
    anschaffungskostenNach (anschaffungskostenNach ak ag 0).toNat 0 ag = ak := by
  simp [anschaffungskostenNach]
  omega

/-- Beispiel: 50 Anteile zu 5 000 Euro, ausschüttungsgleiche Erträge 600 Euro: 5 600 Euro Anschaffungskosten;
    Verkauf von 20 Anteilen für 2 800 Euro bei Kosten von 2 240 Euro: Einkünfte 560 Euro. -/
theorem beispiel_anteilig :
    anschaffungskostenNach 500000 60000 0 = 560000 ∧
    veraeusserungEinkuenfte 280000 (560000 * 20 / 50) = 56000 := by decide

/-- Ohne die Erhöhung der Anschaffungskosten wären es 800 Euro statt 560 Euro, die Erträge also zweimal
    besteuert. -/
theorem beispiel_ohne_erhoehung_zu_hoch :
    veraeusserungEinkuenfte 280000 (500000 * 20 / 50) = 80000 := by decide

/-- Die Schätzung beträgt mindestens 10 % des Rücknahmepreises am Ende des Jahres. -/
theorem schaetzung_mindestens_zehntel (erster letzter : Nat) : letzter / 10 ≤ schaetzung erster letzter :=
  Nat.le_max_right _ _

/-- Beispiel: Rücknahmepreis von 100 auf 120 Euro (je Anteil): 90 % von 20 Euro, also 18 Euro; bleibt
    der Preis gleich oder fällt er, gilt die Untergrenze von 10 % (12 Euro bei 120 Euro Endpreis). -/
theorem beispiel_schaetzung :
    schaetzung 10000 12000 = 1800 ∧ schaetzung 12000 12000 = 1200 ∧ schaetzung 15000 12000 = 1200 := by
  decide

/-- Ohne Meldung ist die Ausschüttung ganz steuerpflichtig, mit Meldung ohne den steuerfreien Teil. -/
theorem ohne_meldung_ganz_steuerpflichtig (a f : Nat) :
    steuerpflichtigeAusschuettung false a f = a ∧ steuerpflichtigeAusschuettung true a f ≤ a := by
  simp [steuerpflichtigeAusschuettung]

/-- Die Auszahlung der Kapitalertragsteuer geht vor der Veröffentlichung, diese vor dem 31. Dezember. -/
theorem zufluss_vorrang :
    zufluss (some ⟨2026, 3, 1⟩) (some ⟨2026, 5, 1⟩) 2026 = ⟨2026, 3, 1⟩ ∧
    zufluss none (some ⟨2026, 5, 1⟩) 2026 = ⟨2026, 5, 1⟩ ∧
    zufluss none none 2026 = ⟨2026, 12, 31⟩ := by decide

/-- Der Verkauf wird nach § 27 Abs 3 besteuert: Mit den angepassten Kosten sind die Einkünfte Erlös
    minus Kosten, gleich wie hoch die laufenden Erträge waren. -/
theorem veraeusserung_einkuenfte (erloes ak ag : Nat) :
    veraeusserungEinkuenfte erloes (anschaffungskostenNach ak ag 0) = (erloes : Int) - ak - ag := by
  simp [veraeusserungEinkuenfte, anschaffungskostenNach]
  omega

end AustrianLawLean.InvFG.Ausschuettungsgleich
