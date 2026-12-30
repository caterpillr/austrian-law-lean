import AustrianLawLean.Vermoegen.Belastung
import AustrianLawLean.PSG.Privatstiftung
import AustrianLawLean.BAO.Schenkungsmeldung

/-!
# Fall 3.10: Was der Staat am Vermögen einer Familie mitnimmt

## Sachverhalt

Familie Brandstätter (frei erfunden) lebt in Salzburg. Über zehn Jahre geschieht Folgendes:

1. **Hauskauf 2016:** Sie kaufen ein Einfamilienhaus um 400 000 Euro von einem Fremden. Grundstückswert
   (§ 6 Abs 4 GrEStG) 330 000 Euro, Einheitswert 28 000 Euro. Die Bank gibt einen Kredit von 280 000
   Euro; einverleibt wird ein Pfandrecht über 350 000 Euro (Kredit plus 70 000 Euro
   Nebengebührensicherstellung).
2. **Erbe 2024:** Die Mutter stirbt (10. Mai 2024) und hinterlässt dem Sohn ein unbebautes
   Baugrundstück: gemeiner Wert 150 000 Euro, Grundstückswert 120 000 Euro, Einheitswert 18 000 Euro.
   Der Sohn lässt sich als Eigentümer einverleiben und hält das Grundstück zwei Jahre unbebaut
   (Hebesatz der Gemeinde 500 Prozent). Später verkauft er es um 200 000 Euro; die Mutter hatte es
   einst um 40 000 Euro gekauft.
3. **Schenkung 2026:** Die Eltern schenken der Tochter am 1. Dezember 2026 das Ferienhaus
   (gemeiner Wert 450 000 Euro, Grundstückswert 330 000 Euro, Einheitswert 28 000 Euro).
4. **Depot und Bitcoin:** Die Familie hält ein Aktiendepot (jährlich 2 000 Euro Dividende) und
   verkauft im November 2026 Aktien, im Juni 2019 um 10 000 Euro gekauft, um 15 000 Euro; Aktien aus 2009
   würden bei gleichem Gewinn nichts kosten. Bitcoin: im Juni 2022 um 5 000 Euro gekauft, im Oktober
   2026 um 9 000 Euro verkauft; hätten sie die Bitcoin im November 2020 gekauft, wäre der Verkauf nach
   mehr als einem Jahr steuerfrei.
5. **Familienstiftung:** Die Eltern widmen einer Privatstiftung 1 000 000 Euro (Geld und Wertpapiere)
   und, in einer Variante, das Ferienhaus statt der Tochter.

Was nimmt der Staat jeweils mit? Gibt es eine Vermögensteuer? Und was kostet ein unbebautes Grundstück
jährlich im Vergleich zu einem bebauten?

## Was der Fall zeigt

Zehn Module wirken zusammen: GrEStG, GGG (Eintragungsgebühr), GrStG, BWAG, StiftEG, ErbStG-Rest, PSG,
EStG (Immobilienertragsteuer, Wertpapiere, Altbestand, Krypto, Kapitalertrag), verbunden über
`Vermoegen/Belastung`. Beträge in Cent.

* **Kauf (`kauf_haus`):** Grunderwerbsteuer 3,5 Prozent vom Kaufpreis: 14 000 Euro; Eintragung des
  Eigentums 1,1 Prozent: 4 400 Euro; Eintragung des Pfandrechts 1,2 Prozent von 350 000 Euro: 4 200 Euro.
  Zusammen 22 600 Euro, etwas mehr als 5,6 Prozent des Kaufpreises.
* **Erbe (`erbe_baugrund`):** Erbschaftssteuer null (Steuerschuld nach dem 31. Juli 2008, ErbStG § 1 Abs 1
  Z 1 aufgehoben, `ErbStG/Rest`), aber Grunderwerbsteuer nach dem Stufentarif (0,5 Prozent von 120 000
  Euro: 600 Euro) und Eintragungsgebühr 495 Euro (dreifacher Einheitswert 54 000 Euro, begrenzt auf 30
  Prozent des Werts: 45 000 Euro). Zusammen 1 095 Euro statt 6 900 Euro beim Kauf desselben Grundstücks
  von einem Fremden (`erbe_billiger_als_kauf`).
* **Halten (`halten_pro_jahr`):** Das Einfamilienhaus kostet 216,10 Euro Grundsteuer im Jahr (Hebesatz
  500 Prozent) und keine Bodenwertabgabe; das unbebaute Baugrundstück 161,75 Euro Grundsteuer
  **und** 34 Euro Bodenwertabgabe (1 Prozent von 3 400 Euro, dem Teil des Einheitswerts von 18 000 Euro
  über 14 600 Euro, „soweit dieser 14 600 Euro übersteigt“, so rechnet auch der UFS Klagenfurt in
  RV/0049-K/09; bei der Gegenlesart „ganzer Einheitswert“ wären es 180 Euro). Vermögensteuer fällt keine an
  (`keine_vermoegensteuer_im_modell`): das Vermögensteuergesetz 1954 ist auf Sachverhalte nach dem
  31. 12. 1993 nicht mehr anzuwenden (§ 25a idF BGBl. Nr. 818/1993).
* **Verkauf nach Erbe (`verkauf_nach_erbe`):** Immobilienertragsteuer 30 Prozent des Gewinns von
  160 000 Euro: 48 000 Euro; als Neuvermögen ohne Altvermögensregel (Modell: Eingabe des Rechtsvorgängers).
* **Schenkung (`schenkung_ferienhaus`):** Erbschafts- und Schenkungssteuer null (Z 2 aufgehoben).
  Grunderwerbsteuer nach dem Stufentarif: 1 250 Euro auf die ersten 250 000 Euro und 1 600 Euro auf die
  nächsten 80 000 Euro, 2 850 Euro; Eintragung 924 Euro (dreifacher Einheitswert 84 000 Euro). Die
  Schenkungsmeldung nach § 121a BAO erfasst Grundstücke nicht (`schenkung_nicht_meldepflichtig`).
* **Depot und Bitcoin (`depot_und_bitcoin`):** 550 Euro Kapitalertragsteuer auf die Dividende,
  1 375 Euro auf 5 000 Euro Kursgewinn; Aktien von 2009 steuerfrei. Bitcoin 2022 gekauft: 1 100 Euro auf
  4 000 Euro Gewinn; aus November 2020 nach über einem Jahr nichts; Halten kostet nichts.
* **Stiftung (`stiftung_geld_und_haus`):** 3,5 Prozent Stiftungseingangssteuer auf 1 000 000 Euro:
  35 000 Euro; bei einem Mangel (etwa Stiftungsurkunde nicht offengelegt) 25 Prozent: 250 000 Euro. Das
  Ferienhaus an die Stiftung kostet keine Stiftungseingangssteuer (§ 1 Abs 6 Z 5 StiftEG), aber
  Grunderwerbsteuer mit Äquivalent (2 850 Euro plus 11 550 Euro) und Eintragung 4 950 Euro: 19 350 Euro,
  gegenüber 3 774 Euro bei der Tochter (`stiftung_teurer_als_tochter`).
* **Ehrliche Lücken (`luecken`):** Eine Grundsteuer unter 15 Cent Messbetrag und Aktien mit
  alter Forderungswertpapier-Regel ergeben `none`, nicht 0; eine Summe ist dann nicht vollständig.
* **Gesamt (`gesamt`):** Die bekannten Posten aller Vorgänge ergeben zusammen die Summe in `gesamt`; sie ist
  vollständig (kein `none`) und wird von der Immobilienertragsteuer (48 000 Euro) und der
  Stiftungseingangssteuer (35 000 Euro) dominiert.

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026. Der Wortlaut steht in den importierten Modulen:
GrEStG § 4 (`NOR40273537`), § 7 (`NOR40273538`); GGG Tarifpost 9 lit b (`NOR40280379`), § 26
(`NOR40232522`), § 26a (`NOR40243698`); GrStG § 19 (siehe `GrStG/Steuer`); BWAG §§ 1 bis 5
(`NOR12043599`, `NOR12043600`, `NOR40013786`, `NOR40013787`, `NOR12043601`); StiftEG § 1
(`NOR40195859`), § 2 (`NOR40269910`); ErbStG § 1 (`NOR40088538`), § 34 (`NOR40105860`); BewG § 1
(`NOR12042634`); EStG §§ 27, 27a, 27b, 30, 30a, § 124b Z 185, § 124b Z 384 (siehe die Module).

## Nicht modelliert

* Notar- und Anwaltshonorare, Verlassenschaftsverfahren, Maklerprovision, Kreditkosten, Umsatzsteuer.
* Die Hauptwohnsitzbefreiung beim Verkauf des Baugrundstücks (der Sohn wohnt nicht darauf), Altvermögen
  nach § 30 Abs 4 EStG, die Grundstücksveräußerung durch Betriebe.
* Wertansatz der Bitcoin bei Tausch, Verlustausgleich, Anrechnung ausländischer Quellensteuer, Wegzug.
* Die Meldung der Stiftungszuwendung (§ 3 StiftEG, Steuererklärung) und die Mindestausstattung der
  Stiftung (`PSG/Privatstiftung`: 70 000 Euro) außer dem Größenvergleich.
* Landes- und Gemeindeabgaben außer Grundsteuer und Bodenwertabgabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.10: Familie kauft, erbt, schenkt, hält Depot und Bitcoin, widmet einer Stiftung | `kauf_haus`, `erbe_baugrund`, `halten_pro_jahr`, `schenkung_ferienhaus`, `stiftung_geld_und_haus`, `gesamt`

namespace AustrianLawLean.Faelle.Vermoegensbelastung

open Vermoegen.Belastung Grundlagen

/-- Das Einfamilienhaus (Kauf 2016). -/
def haus : Grundstueck :=
  { verkehrswertCent := 40000000, grundstueckswertCent := 33000000, einheitswertCent := 2800000,
    art := .einfamilienhaus }

/-- Das geerbte Baugrundstück. -/
def baugrund : Grundstueck :=
  { verkehrswertCent := 15000000, grundstueckswertCent := 12000000, einheitswertCent := 1800000,
    art := .uebrige, unbebaut := true }

/-- Das Ferienhaus. -/
def ferienhaus : Grundstueck :=
  { verkehrswertCent := 45000000, grundstueckswertCent := 33000000, einheitswertCent := 2800000,
    art := .einfamilienhaus }

/-- Die Posten beim Hauskauf: Kaufpreis 400 000 Euro, Pfandrecht 280 000 plus 70 000 Euro. -/
def kaufHaus : List Posten :=
  Vermoegen.Belastung.haus haus (.kauf 40000000) .sonstige 0 (some (28000000, 7000000)) ⟨2016, 5, 1⟩

/-- Die Posten beim Erbe (Todestag 10. Mai 2024, Erbe von der Mutter, gerade Linie). -/
def erbeBaugrund : List Posten :=
  Vermoegen.Belastung.haus baugrund (.erbschaft ⟨2024, 5, 10⟩) .geradeLinie 0 none ⟨2024, 5, 10⟩

/-- Zum Vergleich: dasselbe Baugrundstück gekauft zum gemeinen Wert von einem Fremden. -/
def kaufBaugrund : List Posten :=
  Vermoegen.Belastung.haus baugrund (.kauf 15000000) .sonstige 0 none ⟨2024, 5, 10⟩

/-- Die Posten bei der Schenkung des Ferienhauses an die Tochter. -/
def schenkungFerienhaus : List Posten :=
  Vermoegen.Belastung.haus ferienhaus .schenkung .geradeLinie 0 none ⟨2026, 12, 1⟩

/-- Teil 1: Der Hauskauf kostet 14 000 Euro Grunderwerbsteuer, 4 400 Euro Eintragung des Eigentums und
    4 200 Euro Eintragung des Pfandrechts; zusammen 22 600 Euro, 56 Promille des Kaufpreises (abgerundet).
    Es gibt keine Erbschafts- und Schenkungssteuer in der Liste, und alle Posten sind berechnet. -/
theorem kauf_haus :
    betragVon .grunderwerbsteuer kaufHaus = some (some 1400000) ∧
    betragVon .eintragungEigentum kaufHaus = some (some 440000) ∧
    betragVon .eintragungPfandrecht kaufHaus = some (some 420000) ∧
    betragVon .erbschaftsUndSchenkungssteuer kaufHaus = none ∧
    summeBekannt kaufHaus = 2260000 ∧ vollstaendig kaufHaus = true ∧
    summeBekannt kaufHaus * 1000 / 40000000 = 56 := by
  decide

/-- Teil 2: Das Erbe kostet keine Erbschaftssteuer (`some (some 0)`), aber 600 Euro Grunderwerbsteuer
    und 495 Euro Eintragung: zusammen 1 095 Euro; der Kauf desselben Grundstücks wöge 5 250 Euro
    Grunderwerbsteuer und 1 650 Euro Eintragung, zusammen 6 900 Euro. -/
theorem erbe_baugrund :
    betragVon .erbschaftsUndSchenkungssteuer erbeBaugrund = some (some 0) ∧
    betragVon .grunderwerbsteuer erbeBaugrund = some (some 60000) ∧
    betragVon .eintragungEigentum erbeBaugrund = some (some 49500) ∧
    summeBekannt erbeBaugrund = 109500 ∧
    summeBekannt kaufBaugrund = 690000 := by
  decide

/-- Teil 2, Vergleich: Erben kostet an Grunderwerbsteuer und Eintragung weniger als Kaufen (hier
    gilt auch der allgemeine Satz `erben_nie_mehr_grest_als_kaufen`). -/
theorem erbe_billiger_als_kauf : summeBekannt erbeBaugrund < summeBekannt kaufBaugrund := by
  decide

/-- Teil 3: Halten pro Jahr (Hebesatz 500 Prozent): Einfamilienhaus 216,10 Euro Grundsteuer, keine
    Bodenwertabgabe; Baugrundstück 161,75 Euro Grundsteuer und 34 Euro Bodenwertabgabe. Das unbebaute
    Baugrundstück kostet im Jahr mit 195,75 Euro mehr als dasselbe Grundstück bebaut (161,75 Euro; in
    Cent 19 575 gegen 16 175, gleiche Art und gleicher Einheitswert); die Gegenlesart ergäbe 341,75 Euro. -/
theorem halten_pro_jahr :
    betragVon .grundsteuer (haltenJahr haus 500) = some (some 21610) ∧
    betragVon .bodenwertabgabe (haltenJahr haus 500) = some (some 0) ∧
    betragVon .grundsteuer (haltenJahr baugrund 500) = some (some 16175) ∧
    betragVon .bodenwertabgabe (haltenJahr baugrund 500) = some (some 3400) ∧
    summeBekannt (haltenJahr baugrund 500) = 19575 ∧
    summeBekannt (haltenJahr { baugrund with unbebaut := false } 500) = 16175 ∧
    16175 < 19575 ∧ BWAG.Abgabe.betragGanz 1800000 = 18000 := by
  decide

/-- Vermögensteuer fällt für das Jahr 2026 nicht an (Sachverhalt nach dem 31. 12. 1993). -/
theorem keine_vermoegensteuer_im_modell : vermoegensteuer ⟨2026, 1, 1⟩ = some 0 := by
  decide

/-- Teil 4: Der Sohn verkauft das geerbte Baugrundstück um 200 000 Euro; die Mutter zahlte 40 000
    Euro. Immobilienertragsteuer: 30 Prozent von 160 000 Euro, 48 000 Euro. -/
theorem verkauf_nach_erbe :
    betragVon .immobilienertragsteuer (verkaufNachErbe 20000000 4000000) = some (some 4800000) := by
  decide

/-- Teil 5: Die Schenkung: keine Erbschafts- und Schenkungssteuer, Grunderwerbsteuer 2 850 Euro,
    Eintragung 924 Euro. -/
theorem schenkung_ferienhaus :
    betragVon .erbschaftsUndSchenkungssteuer schenkungFerienhaus = some (some 0) ∧
    betragVon .grunderwerbsteuer schenkungFerienhaus = some (some 285000) ∧
    betragVon .eintragungEigentum schenkungFerienhaus = some (some 92400) ∧
    summeBekannt schenkungFerienhaus = 377400 := by
  decide

/-- Die Schenkung eines Grundstücks ist nach § 121a BAO nicht meldepflichtig: kein Gegenstand der
    Meldung. Eine Schenkung von 100 000 Euro Bargeld an die Tochter wird von § 121a BAO erfasst
    (ob sie anzuzeigen ist, hängt von den Betragsgrenzen ab, `BAO/Schenkungsmeldung`). -/
theorem schenkung_nicht_meldepflichtig :
    BAO.Schenkungsmeldung.erfasst
      { vorgang := .schenkungUnterLebenden, gegenstand := .grundstueck, wertCent := 45000000,
        beziehung := .verwandtGerade, inlandsbezug := true, erwerbstag := ⟨2026, 12, 1⟩ }
      = some .gegenstandNichtErfasst ∧
    BAO.Schenkungsmeldung.erfasst
      { vorgang := .schenkungUnterLebenden, gegenstand := .bargeldForderungenAnteile,
        wertCent := 10000000, beziehung := .verwandtGerade, inlandsbezug := true,
        erwerbstag := ⟨2026, 12, 1⟩ } = none := by
  decide

/-- Teil 6: Depot und Bitcoin. Dividende 2 000 Euro: 550 Euro. Aktien 2019 gekauft, 2026 verkauft mit
    5 000 Euro Gewinn: 1 375 Euro; Aktien von 2009 steuerfrei. Bitcoin 2022 gekauft (52 Monate), 4 000 Euro
    Gewinn: 1 100 Euro; im November 2020 gekauft und nach 70 Monaten verkauft: nichts; Halten: nichts. -/
theorem depot_und_bitcoin :
    betragVon .kapitalertragsteuer (depotHalten 200000) = some (some 55000) ∧
    betragVon .kapitalertragsteuer
      (depotVerkaufen .koerperschaftsanteil ⟨2019, 6, 1⟩ ⟨2026, 11, 20⟩ false 1500000 1000000)
      = some (some 137500) ∧
    betragVon .kapitalertragsteuer
      (depotVerkaufen .koerperschaftsanteil ⟨2009, 6, 1⟩ ⟨2026, 11, 20⟩ false 1500000 1000000)
      = some (some 0) ∧
    betragVon .kapitalertragsteuer (kryptoVerkaufen 2022 6 52 900000 500000) = some (some 110000) ∧
    betragVon .kapitalertragsteuer (kryptoVerkaufen 2020 11 70 900000 500000) = some (some 0) ∧
    betragVon .kapitalertragsteuer kryptoHalten = some (some 0) := by
  decide

/-- Teil 7: Zuwendung an die Familienstiftung: 1 000 000 Euro kosten 35 000 Euro Stiftungseingangssteuer,
    mit einem Mangel nach § 2 Abs 1 lit a bis e StiftEG 250 000 Euro. Die Zuwendung liegt über dem
    Mindestvermögen. Das Ferienhaus statt Geld: keine Stiftungseingangssteuer, 14 400 Euro
    Grunderwerbsteuer samt Äquivalent und 4 950 Euro Eintragung. -/
theorem stiftung_geld_und_haus :
    betragVon .stiftungseingangssteuer (stiftungGeld { vermoegenCent := 100000000 })
      = some (some 3500000) ∧
    betragVon .stiftungseingangssteuer (stiftungGeld { vermoegenCent := 100000000, mangel := true })
      = some (some 25000000) ∧
    PSG.Privatstiftung.mindestvermoegen ≤ 100000000 ∧
    betragVon .stiftungseingangssteuer (stiftungGrundstueck ferienhaus 0 ⟨2026, 12, 1⟩) = some (some 0) ∧
    betragVon .grunderwerbsteuer (stiftungGrundstueck ferienhaus 0 ⟨2026, 12, 1⟩) = some (some 1440000) ∧
    betragVon .eintragungEigentum (stiftungGrundstueck ferienhaus 0 ⟨2026, 12, 1⟩) = some (some 495000) ∧
    summeBekannt (stiftungGrundstueck ferienhaus 0 ⟨2026, 12, 1⟩) = 1935000 := by
  decide

/-- Vergleich: Das Ferienhaus an die Stiftung kostet 19 350 Euro, an die Tochter 3 774 Euro. Der
    allgemeine Satz ist `stiftung_haus_nie_billiger_als_kind`. -/
theorem stiftung_teurer_als_tochter :
    summeBekannt schenkungFerienhaus < summeBekannt (stiftungGrundstueck ferienhaus 0 ⟨2026, 12, 1⟩) := by
  decide

/-- Ehrliche Lücken: Ein Grundstück mit Einheitswert 10 Euro hat unter 15 Cent Messbetrag (nicht
    festzustellen): die Grundsteuer ist `none`, die Liste daher nicht vollständig. Forderungswertpapiere
    aus 2005 rechnet das Modell nicht (altes Recht): `none`. Ein betriebliches Grundstück ebenso. -/
theorem luecken :
    betragVon .grundsteuer
      (haltenJahr { verkehrswertCent := 1000, grundstueckswertCent := 1000, einheitswertCent := 1000,
                    art := .uebrige } 500) = some none ∧
    vollstaendig
      (haltenJahr { verkehrswertCent := 1000, grundstueckswertCent := 1000, einheitswertCent := 1000,
                    art := .uebrige } 500) = false ∧
    betragVon .kapitalertragsteuer
      (depotVerkaufen .forderungswertpapier ⟨2005, 6, 1⟩ ⟨2026, 11, 20⟩ false 1500000 1000000)
      = some none ∧
    betragVon .immobilienertragsteuer
      (verkaufen { privat := false, verkaufNach2026 := false, erloes := 1, anschaffungskosten := 1,
                   hauptwohnsitz :=
                     { eigenheimOderWohnung := false, durchgehendSeitAnschaffung := false,
                       monateSeitAnschaffung := 0, laengsterDurchgehenderInLetzten10Jahren := 0,
                       aufgegeben := false } }) = some none := by
  decide

/-- Alle Posten des Falls in einer Liste (ein Jahr Halten für Haus und Baugrundstück; die Variante
    Stiftung mit Haus nicht, wohl aber die Zuwendung von Geld). -/
def alle : List Posten :=
  kaufHaus ++ erbeBaugrund ++ schenkungFerienhaus ++ haltenJahr haus 500 ++ haltenJahr baugrund 500 ++
  verkaufNachErbe 20000000 4000000 ++ depotHalten 200000 ++
  depotVerkaufen .koerperschaftsanteil ⟨2019, 6, 1⟩ ⟨2026, 11, 20⟩ false 1500000 1000000 ++
  kryptoVerkaufen 2022 6 52 900000 500000 ++ stiftungGeld { vermoegenCent := 100000000 }

/-- Gesamtüberblick: Die Summe aller Posten ist vollständig berechnet und beträgt in Cent `11390585`. -/
theorem gesamt : vollstaendig alle = true ∧ summeBekannt alle = 11390585 := by
  decide

end AustrianLawLean.Faelle.Vermoegensbelastung
