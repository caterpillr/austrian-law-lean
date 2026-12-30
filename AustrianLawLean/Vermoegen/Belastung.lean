import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GGG.Eintragungsgebuehr
import AustrianLawLean.GrStG.Steuer
import AustrianLawLean.BWAG.Abgabe
import AustrianLawLean.StiftEG.Eingangssteuer
import AustrianLawLean.ErbStG.Rest
import AustrianLawLean.PSG.Grunderwerb
import AustrianLawLean.EStG.Immobilienertragsteuer
import AustrianLawLean.EStG.Wertpapiere
import AustrianLawLean.EStG.Altbestand
import AustrianLawLean.EStG.Krypto

/-!
# Was der Staat am Vermögen mitnimmt: Belastung je Vorgang (Querschnitt)

Dieses Modul bringt nichts Neues aus dem Gesetz, sondern stellt je **Vorgang** (kaufen, geschenkt
bekommen, erben, halten pro Jahr, verkaufen, einer Stiftung zuwenden) und je **Gegenstand** (Haus oder
Grundstück, Wertpapierdepot, Bitcoin, Zuwendung an eine Privatstiftung) die Abgaben zusammen, die die
vorhandenen Module berechnen. Der Wortlaut steht in den importierten Modulen: `GrEStG/Steuer`
(§§ 1, 3 bis 7), `GGG/Eintragungsgebuehr` (Tarifpost 9 lit b, §§ 26, 26a), `GrStG/Steuer` (§§ 9, 18,
19, 27), `BWAG/Abgabe`, `StiftEG/Eingangssteuer`, `ErbStG/Rest`, `PSG/Grunderwerb`,
`EStG/Immobilienertragsteuer` (§§ 30, 30a), `EStG/Wertpapiere`, `EStG/Altbestand`, `EStG/Krypto`
(§§ 27, 27a, 27b EStG).

Zitat (Rest der Vermögensteuer im RIS, wörtlich):
* **§ 1 Abs 2 BewG 1955** (`NOR12042634`): „Die Bestimmungen des zweiten Teiles dieses Bundesgesetzes
  (§§ 18 bis 79) gelten für die Vermögensteuer und für die Stempel- und Rechtsgebühren;“. Das
  Bewertungsgesetz nennt die Vermögensteuer also noch, ein Vermögensteuergesetz ist aber im RIS
  nicht zu finden (nicht mehr konsolidiert).

Zitat (Außerkrafttreten der Vermögensteuer, wörtlich aus dem Bundesgesetzblatt im RIS):
* **Art. XII Steuerreformgesetz 1993, BGBl. Nr. 818/1993** (ausgegeben am 30. November 1993,
  https://www.ris.bka.gv.at/Dokumente/BgblPdf/1993_818_0/1993_818_0.pdf, S. 6935): „Das
  Vermögensteuergesetz 1954, zuletzt geändert durch BGBl. Nr. 253/1993, wird wie folgt geändert: Nach
  § 25 wird als § 25 a eingefügt: „Außerkrafttreten § 25 a. Dieses Gesetz ist auf Sachverhalte nicht mehr
  anzuwenden, die nach dem 31. Dezember 1993 liegen.““ Art. XIII fügt in das
  Erbschaftssteueräquivalentgesetz (§ 12 Abs 2) dieselbe Regel ein.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0, Fassung vom 5. Dezember 2026.

## Rechtsprechung

Keine eigene. Zur Vermögensteuer: `ris.py "Vermögensteuergesetz"` und `ris.py gesetz "Vermögensteuergesetz"`
fanden kein Gesetz (Meldung „Nichts gefunden“ beziehungsweise keine passenden Gesetze), weil das Gesetz im
RIS nicht mehr konsolidiert geführt wird; die VfGH-Abfrage nach „VStG 1954“ 0 Treffer. Die Fundstelle des
Außerkrafttretens (BGBl. Nr. 818/1993, Art. XII) fand eine Websuche (Hinweis von Harald, 5. 12. 2026);
der Text oben ist aus dem PDF des Bundesgesetzblatts im RIS gelesen. Die Rechtsprechung zu den
einzelnen Abgaben steht in den Modulen (VwGH 2012/17/0055 in `StiftEG/Eingangssteuer`, VfGH G54/06 und
G23/07 in `ErbStG/Rest`).

## Befunde

* **Erben kostet nie mehr Grunderwerbsteuer als Kaufen (`erben_nie_mehr_grest_als_kaufen`):** Zahlt ein
  Fremder für ein Grundstück einen entgeltlichen Kaufpreis (über 70 Prozent des Grundstückswerts), kostet
  der unentgeltliche Erwerb desselben Grundstücks (Erbe oder Schenkung, mit beliebigen Vorerwerben) nie mehr
  Grunderwerbsteuer.
* **Familie zahlt weniger Eintragungsgebühr (`familie_nie_mehr_eintragung`):** Die Bemessung ist bei
  begünstigtem Erwerb nie höher.
* **Erbschaften sind steuerfrei, aber nicht abgabenfrei (`erbe_haus_posten`):** Beim Erben eines Hauses
  steht in der Liste die Erbschaftssteuer mit `some 0` (nach `ErbStG/Rest`, Steuerschuld nach dem 31. Juli
  2008), daneben Grunderwerbsteuer (Stufentarif vom Grundstückswert) und Eintragungsgebühr (1,1 Prozent).
* **Unbebaut kostet jährlich mehr (`unbebaut_kostet_mehr`):** Bei gleichem Einheitswert ist die
  Bodenwertabgabe des unbebauten Grundstücks (ohne Befreiung, Einheitswert mindestens 14 601 Euro, also
  mindestens ein Euro über der Grenze, Lesart „nur der Überschuss“ nach `BWAG/Abgabe`) positiv, die
  des bebauten null; die Grundsteuer-Zeile ist in beiden Fällen dieselbe (im Modell hängt sie nicht vom
  Merkmal `unbebaut` ab, nur von Art, Einheitswert und Hebesatz).
* **Stiftung nie billiger als Kind (`stiftung_haus_nie_billiger_als_kind`):** Dasselbe Haus unentgeltlich
  an die Stiftung statt an die Tochter kostet nie weniger Grunderwerbsteuer und nie weniger Eintragungsgebühr.
* **Verkauf höchstens 30 Prozent (`verkauf_hoechstens_30_prozent`):** Die Immobilienertragsteuer ist bei
  Ermittlung nach den tatsächlichen Anschaffungskosten (nicht bei pauschaler Ermittlung) und mit
  Absetzungen bis zu den Anschaffungs- und Herstellungskosten nie höher als 30 Prozent des Erlöses.
* **Erbe wie Schenkung (`erbe_wie_schenkung`):** Der Erbanfall gilt als unentgeltlich (§ 7 Abs 1 Z 1
  lit b GrEStG, Gegenleistung 0); Grunderwerbsteuer und Eintragungsgebühr sind bei gleichem Verhältnis
  dieselben wie bei der Schenkung.
* **Ehrliche Lücken (`vollstaendig_iff`):** Ein Posten ist `none`, wenn das Modul den Betrag nicht
  berechnet (Grundsteuer unter 15 Cent Messbetrag, Altbestand mit alter Spekulationsfrist,
  betriebliche Grundstücksveräußerung, Tarifbesteuerung). Eine Summe ist nur vollständig, wenn kein Posten
  `none` ist. Die Summe der bekannten Posten (`summeBekannt`) zählt `none` nicht als 0.
* **Keine Vermögensteuer seit 1994 (`keine_vermoegensteuer_ab_1994`):** Das Vermögensteuergesetz 1954 ist
  nach seinem § 25a (eingefügt durch Art. XII Steuerreformgesetz 1993) auf Sachverhalte nach dem
  31. Dezember 1993 nicht mehr anzuwenden. `vermoegensteuer d` ist für jeden Stichtag `d` nach dem
  31. 12. 1993 `some 0`; für frühere Stichtage `none` (altes Recht, Betrag nicht gerechnet, nicht 0). Sie steht
  nicht in den Posten-Listen, weil sie heute für keinen Vorgang anfällt.

**Annahmen:** Alle Eingaben (Werte, Hebesatz, Kaufpreis, Anschaffungskosten) sind Cent und Parameter; der
Gemeine Wert, der Grundstückswert (§ 6 Abs 4 GrEStG) und der Einheitswert werden nicht berechnet.
Eintragungsgebühr beim Erwerb von Todes wegen folgt `GGG/Eintragungsgebuehr` mit dem Verhältnis des
Erwerbers zum Verstorbenen (Review 5. 12. 2026: § 26a Abs 1 spricht von „Erwerbsvorgängen“ und
„Übertragung einer Liegenschaft“, beschränkt sie anders als § 7 Abs 1 Z 1 lit c GrEStG nicht auf Erwerbe
„unter Lebenden“ und stellt auf das Verhältnis zwischen dem eingetragenen Vorberechtigten und dem
Erwerber ab; § 4 Abs 2 Z 2 GrEStG wendet den Personenkreis des § 26a Abs 1 Z 1 GGG ausdrücklich auf den
Erbanfall an. Die Anwendung auf Erbfälle ist vom Wortlaut getragen und von der Rechtsprechung bestätigt:
VwGH Ro 2015/16/0036 und Ro 2018/16/0019 behandeln den Erwerb durch Einantwortung ohne Dazwischentreten
der Verlassenschaft als begünstigt, siehe `GGG/Eintragungsgebuehr`. Den überlebenden Ehegatten nimmt das
Modell nach der Überlegung der GGG-Richtlinie TP 9, Rz 30 (Erwerb „unmittelbar durch den Tod“ noch im
Familienverband) als begünstigt an; überträgt die Verlassenschaft vor der Einantwortung selbst, ist der
Erwerb nicht begünstigt, das bildet das Modell nicht ab). Ob die Ermäßigung nach § 26a GGG rechtzeitig verlangt wurde (Vorstellung als spätester Zeitpunkt ab 1. 5. 2022, `GGG/ErwerbVonTodesWegen`), ist hier nicht abgebildet: die Ermäßigung gilt als verlangt. Der Erbanfall gilt nach § 7 Abs 1 Z 1 lit b
GrEStG als unentgeltlich; das Modell bildet das über die Gegenleistung 0 ab. Die Anschaffungskosten beim Verkauf nach einem Erbe sind eine Eingabe.

## Nicht modelliert

* Notar- und Anwaltshonorare, Verlassenschaftsverfahren (Gerichts- und Notargebühren, Gebühren des
  Gerichtskommissärs), Maklerprovision (siehe Fall 3.1), Kreditkosten, Grundbuchsgebühren außer
  Eintragung (Eingabengebühr, Anmerkung der Rangordnung), Umsatzsteuer, Wohnbauförderung.
* Einkommensteuer auf laufende Erträge außer der Kapitalertragsteuer auf Dividenden; Verlustausgleich
  (`EStG/Verlustausgleich`), Regelbesteuerungsoption, Wegzug (`EStG/Wegzug`), ausschüttungsgleiche Erträge.
* Die Schenkungsmeldung nach § 121a BAO (`BAO/Schenkungsmeldung`: Grundstücke nicht erfasst, bewegliches
  Vermögen und Anteile ab Betragsgrenzen): keine Abgabe, nur Pflicht, hier nicht als Posten geführt.
* Umsatzsteuer auf Bauland, Normverbrauchsabgabe und andere Verkehrsteuern; Landesabgaben und
  Gemeindeabgaben außer der Grundsteuer (Leerstandsabgaben, Aufschließungsabgaben, Baulandmobilisierung).
* Land- und forstwirtschaftliche Grundstücke (Einheitswert als Bemessung, 2 Prozent, § 4 Abs 2 und
  § 7 Abs 1 Z 2 lit d GrEStG), Betriebsübergabe (§ 3 Abs 1 Z 2 GrEStG), Ehegattenbefreiung (§ 3 Abs 1
  Z 7 GrEStG, nur Erwerbe unter Lebenden), Übernahme von Schulden beim Erbe oder bei der Schenkung
  (Gegenleistung ist hier 0).
* Hebesatz je Gemeinde (Parameter), Stiftungseingangssteuer-Äquivalent bei Teilentgelt (`PSG/Grunderwerb`
  rechnet es, hier nur über `steuerStiftung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Querschnitt GrEStG, GGG TP 9, GrStG, BWAG, StiftEG, ErbStG-Rest, ImmoESt, Wertpapiere, Krypto; je Vorgang die Posten (`none` = nicht berechnet) | `erben_nie_mehr_grest_als_kaufen`, `familie_nie_mehr_eintragung`, `unbebaut_kostet_mehr`, `stiftung_haus_nie_billiger_als_kind`, `verkauf_hoechstens_30_prozent`, `vollstaendig_iff`

namespace AustrianLawLean.Vermoegen.Belastung

open Grundlagen

/-- Die Abgaben, die in den Listen vorkommen. -/
inductive Abgabe where
  | grunderwerbsteuer
  | eintragungEigentum
  | eintragungPfandrecht
  | grundsteuer
  | bodenwertabgabe
  | immobilienertragsteuer
  | kapitalertragsteuer
  | stiftungseingangssteuer
  | erbschaftsUndSchenkungssteuer
  deriving DecidableEq, Repr

/-- Ein Posten: die Abgabe und ihr Betrag in Cent. `none` heißt: das Modell berechnet ihn nicht (nicht
    dasselbe wie 0). -/
structure Posten where
  abgabe : Abgabe
  betrag : Option Nat
  deriving DecidableEq, Repr

/-- Summe der bekannten Posten (Cent). `none` zählt nicht als 0, sondern gar nicht; ob etwas fehlt, zeigt
    `vollstaendig`. -/
def summeBekannt (ps : List Posten) : Nat := (ps.map fun p => p.betrag.getD 0).foldl (· + ·) 0

/-- Alle Posten haben einen berechneten Betrag. -/
def vollstaendig (ps : List Posten) : Bool := ps.all fun p => p.betrag.isSome

/-- Der Betrag einer Abgabe in der Liste: `none`, wenn die Abgabe nicht in der Liste steht; `some none`,
    wenn sie dasteht, aber nicht berechnet ist. -/
def betragVon (a : Abgabe) (ps : List Posten) : Option (Option Nat) :=
  (ps.find? fun p => p.abgabe == a).map (·.betrag)

/-- Letzter Tag, auf dessen Sachverhalte das Vermögensteuergesetz 1954 noch anzuwenden ist
    (§ 25a VStG 1954 idF Art. XII Steuerreformgesetz 1993, BGBl. Nr. 818/1993): 31. Dezember 1993. -/
def vermoegensteuerLetzterTag : Datum := ⟨1993, 12, 31⟩

/-- Die Vermögensteuer für einen Sachverhalt (Stichtag) `d`: nach dem 31. Dezember 1993 null, weil das
    Gesetz nicht mehr anzuwenden ist (§ 25a VStG 1954); davor `none` (altes Recht, vom Modell nicht
    gerechnet; nicht „null“). -/
def vermoegensteuer (d : Datum) : Option Nat :=
  if Datum.lt vermoegensteuerLetzterTag d then some 0 else none

/-- Für jeden Sachverhalt nach dem 31. Dezember 1993 ist die Vermögensteuer null. -/
theorem keine_vermoegensteuer_ab_1994 (d : Datum) (h : Datum.lt vermoegensteuerLetzterTag d = true) :
    vermoegensteuer d = some 0 := by
  simp [vermoegensteuer, h]

/-- Für Sachverhalte bis zum 31. Dezember 1993 rechnet das Modell nicht (altes Recht). -/
theorem vermoegensteuer_altrecht (d : Datum) (h : Datum.lt vermoegensteuerLetzterTag d = false) :
    vermoegensteuer d = none := by
  simp [vermoegensteuer, h]

/-! ## Haus und Grundstück -/

/-- Ein Haus oder Grundstück, soweit es die Abgaben betrifft (Beträge in Cent, alle Eingaben). -/
structure Grundstueck where
  /-- Gemeiner Wert (§ 26 Abs 1 GGG, Preis im gewöhnlichen Geschäftsverkehr). -/
  verkehrswertCent : Nat
  /-- Grundstückswert (§ 6 Abs 1 Z 2, Abs 4 GrEStG). -/
  grundstueckswertCent : Nat
  /-- Einheitswert (BewG), für Eintragungsgebühr (dreifacher), Grundsteuer, Bodenwertabgabe. -/
  einheitswertCent : Nat
  /-- Grundstücksart für die Steuermesszahl (§ 19 GrStG). -/
  art : GrStG.Steuer.Grundstuecksart
  /-- Unbebautes Grundstück im Sinn von § 55 BewG (für die Bodenwertabgabe). -/
  unbebaut : Bool := false
  /-- Keine Grundsteuer zu entrichten (§ 3 Abs 1 BWAG, Befreiung nach `GrStG/Befreiung`). -/
  befreitVonGrundsteuer : Bool := false
  /-- Ein Befreiungsgrund des § 3 Abs 2 Z 2 BWAG. -/
  bwagBefreiung : Option BWAG.Abgabe.Befreiungsgrund := none
  deriving DecidableEq, Repr

/-- Wie das Grundstück erworben wird. -/
inductive Erwerbsart where
  /-- Kauf zum Preis (Cent). -/
  | kauf (preisCent : Nat)
  /-- Schenkung unter Lebenden. -/
  | schenkung
  /-- Erwerb von Todes wegen (Erbe, Vermächtnis), mit dem Tag der Steuerschuld (Todestag). -/
  | erbschaft (todestag : Datum)
  deriving DecidableEq, Repr

/-- Gegenleistung für die Grunderwerbsteuer (§ 5 GrEStG): beim Kauf der Preis, sonst 0. -/
def gegenleistung : Erwerbsart → Nat
  | .kauf p => p
  | .schenkung => 0
  | .erbschaft _ => 0

/-- Der Grunderwerb (§ 7 GrEStG) für `GrEStG/Steuer`. Erbschaft und Schenkung haben Gegenleistung 0
    (Erbanfall: unentgeltlich nach § 7 Abs 1 Z 1 lit b; Schenkung: höchstens 30 Prozent Gegenleistung,
    lit a). -/
def erwerb (g : Grundstueck) (a : Erwerbsart) (v : GGG.Eintragungsgebuehr.Verhaeltnis)
    (vorerwerbe : Nat) : GrEStG.Steuer.Erwerb :=
  { gegenleistung := gegenleistung a, grundstueckswert := g.grundstueckswertCent, verhaeltnis := v,
    vorerwerbe := vorerwerbe }

/-- Wert des Rechts für die Eintragungsgebühr (§ 26 GGG): beim Kauf der Kaufpreis (Abs 3 Z 1), sonst der
    gemeine Wert (Abs 1). -/
def eintragungsWert (g : Grundstueck) : Erwerbsart → Nat
  | .kauf p => GGG.Eintragungsgebuehr.wertKauf p 0 0
  | .schenkung => g.verkehrswertCent
  | .erbschaft _ => g.verkehrswertCent

/-- Eintragungsgebühr für das Eigentum (Tarifpost 9 lit b Z 1; Bemessung nach § 26, § 26a). -/
def eintragungEigentum (g : Grundstueck) (a : Erwerbsart) (v : GGG.Eintragungsgebuehr.Verhaeltnis) :
    Nat :=
  GGG.Eintragungsgebuehr.eigentum
    (GGG.Eintragungsgebuehr.bemessung (eintragungsWert g a) (3 * g.einheitswertCent)
      (GGG.Eintragungsgebuehr.beguenstigt v))

/-- Die Posten beim Erwerb eines Grundstücks: Grunderwerbsteuer, Eintragung des Eigentums, bei
    Pfandrecht die Eintragung des Pfandrechts (Tarifpost 9 lit b Z 4, Wert: Nennbetrag samt
    Nebengebührensicherstellung), und bei Erbe und Schenkung die Erbschafts- und Schenkungssteuer (nach
    `ErbStG/Rest`; beim Kauf kein Posten, weil kein Vorgang des ErbStG). `todestagOderSchenkung` ist der
    Tag, an dem die Steuerschuld entstünde. -/
def haus (g : Grundstueck) (a : Erwerbsart) (v : GGG.Eintragungsgebuehr.Verhaeltnis)
    (vorerwerbe : Nat) (pfand : Option (Nat × Nat)) (schenkungstag : Datum) : List Posten :=
  [⟨.grunderwerbsteuer, GrEStG.Steuer.steuer (erwerb g a v vorerwerbe) (match a with | .erbschaft t => t | _ => schenkungstag)⟩,
   ⟨.eintragungEigentum, some (eintragungEigentum g a v)⟩] ++
  (match pfand with
   | none => []
   | some (n, nb) =>
     [⟨.eintragungPfandrecht,
       some (GGG.Eintragungsgebuehr.pfandrecht (GGG.Eintragungsgebuehr.wertPfandrecht n nb))⟩]) ++
  (match a with
   | .kauf _ => []
   | .schenkung =>
     [⟨.erbschaftsUndSchenkungssteuer,
       ErbStG.Rest.betragNachNeuemRecht .schenkungUnterLebenden schenkungstag⟩]
   | .erbschaft t =>
     [⟨.erbschaftsUndSchenkungssteuer, ErbStG.Rest.betragNachNeuemRecht .erwerbVonTodesWegen t⟩])

/-- Halten eines Grundstücks pro Kalenderjahr: Grundsteuer (Jahresbetrag nach Hebesatz; `none` bei
    nicht festgestelltem Messbetrag) und Bodenwertabgabe (0, wenn kein Gegenstand oder befreit). -/
def haltenJahr (g : Grundstueck) (hebesatzProzent : Nat) : List Posten :=
  [⟨.grundsteuer,
    if g.befreitVonGrundsteuer then some 0
    else GrStG.Steuer.grundsteuer g.art g.einheitswertCent hebesatzProzent⟩,
   ⟨.bodenwertabgabe,
    some (BWAG.Abgabe.betrag
      { unbebaut := g.unbebaut, einheitswertCent := g.einheitswertCent,
        ohneGrundsteuer := g.befreitVonGrundsteuer, befreiungsgrund := g.bwagBefreiung })⟩]

/-- Betrag der Immobilienertragsteuer aus dem Ergebnis von `EStG.Immobilienertragsteuer.beurteile`:
    `none` bei betrieblichem Grundstück (nicht modelliert), `some 0` bei Befreiung oder Verlust. -/
def immoPosten : EStG.Immobilienertragsteuer.Ergebnis → Option Nat
  | .keinePrivateVeraeusserung => none
  | .befreit => some 0
  | .steuerpflichtig _ s => some s
  | .verlust _ => some 0

/-- Verkauf eines Grundstücks: Immobilienertragsteuer. `none`, wenn das Grundstück zu einem
    Betriebsvermögen gehört (nicht modelliert); `some 0` bei Befreiung oder Verlust. Die Grunderwerbsteuer
    des Käufers gehört dem Käufer (siehe `haus`). -/
def verkaufen (v : EStG.Immobilienertragsteuer.Veraeusserung) : List Posten :=
  [⟨.immobilienertragsteuer, immoPosten (EStG.Immobilienertragsteuer.beurteile v)⟩]

/-- Ein Verkauf nach einem Erbe: Anschaffungskosten sind die des Rechtsvorgängers (Eingabe), ohne
    Hauptwohnsitzbefreiung. -/
def verkaufNachErbe (erloesCent akRechtsvorgaengerCent : Nat) : List Posten :=
  verkaufen
    { privat := true, verkaufNach2026 := false, erloes := erloesCent, anschaffungskosten := akRechtsvorgaengerCent,
      hauptwohnsitz :=
        { eigenheimOderWohnung := true, durchgehendSeitAnschaffung := false, monateSeitAnschaffung := 0,
          laengsterDurchgehenderInLetzten10Jahren := 0, aufgegeben := true } }

/-! ## Wertpapierdepot -/

/-- Halten eines Depots pro Jahr: nur die Kapitalertragsteuer auf Dividenden (27,5 Prozent), nichts auf
    bloße Kurssteigerung. `none`, wenn die Dividende nicht dem besonderen Satz unterliegt (hier nie, die
    Dividende ist es immer). -/
def depotHalten (dividendeCent : Nat) : List Posten :=
  [⟨.kapitalertragsteuer, EStG.Kapitalertraege.kest .dividende dividendeCent⟩]

/-- Verkauf von Wertpapieren: Kapitalertragsteuer nach dem Regime des Anschaffungstags
    (`Altbestand.behandlung`). `none` bei altem Recht, das das Modell nicht rechnet. -/
def depotVerkaufen (g : EStG.Altbestand.Gegenstand) (kauf verkauf : Datum) (wesentlich : Bool)
    (erloesCent akCent : Nat) : List Posten :=
  [⟨.kapitalertragsteuer,
    (EStG.Wertpapiere.einkuenfteNachRegime (EStG.Altbestand.behandlung g kauf verkauf wesentlich)
      erloesCent akCent).bind (EStG.Wertpapiere.steuerBesonders (EStG.Wertpapiere.satz g true))⟩]

/-! ## Bitcoin und andere Kryptowährungen -/

/-- Halten von Kryptowährung: keine Abgabe, solange nichts veräußert oder gegen Güter getauscht wird
    (§ 27b Abs 3 EStG: nur Veräußerung und Tausch gegen Güter oder Leistungen sind Realisierungen, siehe
    `Krypto.istRealisierung`). -/
def kryptoHalten : List Posten := [⟨.kapitalertragsteuer, some 0⟩]

/-- Verkauf von Kryptowährung nach Anschaffungsmonat. Neubestand (ab 1. März 2021): 27,5 Prozent der
    Einkünfte. Altbestand: nur innerhalb eines Jahres Spekulationsgeschäft, dann mit Freigrenze von 440
    Euro je Kalenderjahr (hier nur für diese eine Veräußerung) steuerfrei, darüber Tarif, den das Modell
    hier nicht rechnet (`none`). -/
def kryptoVerkaufen (jahr monat haltemonate erloesCent akCent : Nat) : List Posten :=
  [⟨.kapitalertragsteuer,
    match EStG.Krypto.regime jahr monat with
    | .kapitalvermoegen =>
        some (EStG.Krypto.steuer (EStG.Krypto.veraeusserungEinkuenfte jahr monat haltemonate erloesCent akCent))
    | .spekulationsgeschaeft =>
        if 12 < haltemonate then some 0
        else if EStG.Krypto.spekulationEinkuenfte
            (EStG.Krypto.veraeusserungEinkuenfte jahr monat haltemonate erloesCent akCent) = 0
          then some 0
          else none⟩]

/-! ## Zuwendung an eine Privatstiftung -/

/-- Zuwendung von Geld oder beweglichem Vermögen an eine Privatstiftung: Stiftungseingangssteuer. -/
def stiftungGeld (z : StiftEG.Eingangssteuer.Zuwendung) : List Posten :=
  [⟨.stiftungseingangssteuer, some (StiftEG.Eingangssteuer.betrag z)⟩]

/-- Zuwendung eines Grundstücks an eine Privatstiftung (unentgeltlich): keine Stiftungseingangssteuer
    (§ 1 Abs 6 Z 5 StiftEG), aber Grunderwerbsteuer samt Äquivalent (`PSG/Grunderwerb`) und
    Eintragungsgebühr für das Eigentum ohne Begünstigung (die Stiftung gehört nicht zum Personenkreis
    des § 26a Abs 1 Z 1 GGG). -/
def stiftungGrundstueck (g : Grundstueck) (vorerwerbe : Nat) (tag : Datum) : List Posten :=
  [⟨.stiftungseingangssteuer,
    some (StiftEG.Eingangssteuer.betrag
      { vermoegenCent := g.verkehrswertCent, grundstuecke := true })⟩,
   ⟨.grunderwerbsteuer,
    PSG.Grunderwerb.steuerStiftung
      { gegenleistung := 0, grundstueckswert := g.grundstueckswertCent, verhaeltnis := .sonstige,
        vorerwerbe := vorerwerbe } false tag tag⟩,
   ⟨.eintragungEigentum,
    some (eintragungEigentum g .schenkung .sonstige)⟩]

/-! ## Sätze -/

/-- Befund: Ein Vergleich aller Posten ist nur dann vollständig, wenn kein Posten `none` ist. -/
theorem vollstaendig_iff (ps : List Posten) :
    vollstaendig ps = true ↔ ∀ p ∈ ps, p.betrag.isSome = true := by
  simp [vollstaendig, List.all_eq_true]

/-- Befund (Grunderwerbsteuer, § 7 Abs 1 Z 2 gegen Z 3 GrEStG): Erben oder Geschenkt-Bekommen eines
    Grundstücks kostet nie mehr Grunderwerbsteuer als ein Kauf zu einem entgeltlichen Preis (über
    70 Prozent des Grundstückswerts) durch einen Fremden, mit beliebigen Vorerwerben. -/
theorem erben_nie_mehr_grest_als_kaufen (w g v : Nat) (vh : GGG.Eintragungsgebuehr.Verhaeltnis)
    (h : 70 * w < g * 100) :
    GrEStG.Steuer.betrag { gegenleistung := 0, grundstueckswert := w, verhaeltnis := vh,
                           vorerwerbe := v } ≤
    GrEStG.Steuer.betrag { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige,
                           vorerwerbe := v } := by
  open GrEStG.Steuer in
  have hg : 0 < g := by omega
  have e1 : einstufung { gegenleistung := 0, grundstueckswert := w, verhaeltnis := vh,
                         vorerwerbe := v } = .unentgeltlich := by
    cases vh <;> simp [einstufung, entgeltlichkeit, GGG.Eintragungsgebuehr.beguenstigt] <;>
      first | rfl | skip
  have h3 : ¬ g * 100 ≤ 30 * w := by omega
  have h4 : ¬ g * 100 ≤ 70 * w := by omega
  have e2 : einstufung { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige,
                         vorerwerbe := v } = .entgeltlich := by
    simp [einstufung, GGG.Eintragungsgebuehr.beguenstigt, entgeltlichkeit, h3, h4]
  have h6 := Nat.le_max_right g w
  have s1 := stufentarif_nie_ueber_regeltarif v w
  have r0 : runden 0 = 0 := by decide
  by_cases hw : w ≤ 110000
  · have : betrag { gegenleistung := 0, grundstueckswert := w, verhaeltnis := vh, vorerwerbe := v } = 0 := by
      simp [betrag, milli, grundlage, e1, hw, r0]
    omega
  · have e3 : betrag { gegenleistung := 0, grundstueckswert := w, verhaeltnis := vh,
                       vorerwerbe := v } = stufenSteuer v w := by
      simp [betrag, milli, stufenSteuer, grundlage, e1, hw]
    have hm : ¬ max g w ≤ 110000 := by omega
    have e4 : betrag { gegenleistung := g, grundstueckswert := w, verhaeltnis := .sonstige,
                       vorerwerbe := v } = regelSteuer (max g w) := by
      simp [betrag, milli, regelSteuer, grundlage, e2, hm]
    rw [e3, e4]
    simp only [regelSteuer, runden, EStG.Abzugsteuer.rundeKaufm] at s1 ⊢
    omega

/-- Befund (§ 26a Abs 1 GGG): Die Bemessungsgrundlage der Eintragungsgebühr ist bei begünstigtem Erwerb
    (Familie) nie höher als ohne Begünstigung, und daher auch die Gebühr. -/
theorem familie_nie_mehr_eintragung (wert ew : Nat) :
    GGG.Eintragungsgebuehr.eigentum (GGG.Eintragungsgebuehr.bemessung wert ew true) ≤
      GGG.Eintragungsgebuehr.eigentum (GGG.Eintragungsgebuehr.bemessung wert ew false) := by
  have h : GGG.Eintragungsgebuehr.bemessung wert ew true ≤ GGG.Eintragungsgebuehr.bemessung wert ew false :=
    (GGG.Eintragungsgebuehr.beguenstigt_nie_teurer wert ew true).1
  unfold GGG.Eintragungsgebuehr.eigentum GGG.TarifBetraege.anteil
  exact Nat.mul_le_mul_right _ (Nat.div_le_div_right (Nat.add_le_add_right
    (Nat.mul_le_mul_right _ (Nat.div_le_div_right (Nat.add_le_add_right h _))) _))

/-- Befund (§ 1 BWAG): Bei gleichem Einheitswert von mindestens 14 601 Euro und ohne Befreiungen ist die
    Bodenwertabgabe des unbebauten Grundstücks positiv und die des bebauten null; die Zeile der
    Grundsteuer ist dieselbe. -/
theorem unbebaut_kostet_mehr (g : Grundstueck) (hs : Nat)
    (h : BWAG.Abgabe.grenze + 100 ≤ g.einheitswertCent) (hb : g.befreitVonGrundsteuer = false)
    (hbw : g.bwagBefreiung = none) :
    betragVon .bodenwertabgabe (haltenJahr { g with unbebaut := false } hs) = some (some 0) ∧
    (∃ c, 0 < c ∧ betragVon .bodenwertabgabe (haltenJahr { g with unbebaut := true } hs) =
      some (some c)) ∧
    betragVon .grundsteuer (haltenJahr { g with unbebaut := true } hs) =
      betragVon .grundsteuer (haltenJahr { g with unbebaut := false } hs) := by
  have hn : ¬ g.einheitswertCent ≤ BWAG.Abgabe.grenze := by omega
  refine ⟨?_, ⟨(g.einheitswertCent - BWAG.Abgabe.grenze) / 100, by omega, ?_⟩, ?_⟩
  · simp [betragVon, haltenJahr, BWAG.Abgabe.betrag, BWAG.Abgabe.beurteile]
  · simp [betragVon, haltenJahr, BWAG.Abgabe.betrag, BWAG.Abgabe.beurteile, hb, hbw, hn,
      BWAG.Abgabe.betragNurUeberschuss]
  · simp [betragVon, haltenJahr]

/-- Befund (§ 7 Abs 1 GrEStG, § 26a GGG): Dasselbe Haus unentgeltlich an die Stiftung statt an die Tochter
    kostet nie weniger Grunderwerbsteuer und nie weniger Eintragungsgebühr. -/
theorem stiftung_haus_nie_billiger_als_kind (g : Grundstueck) (v : Nat) (t : Datum) (x y : Nat)
    (hx : GrEStG.Steuer.steuer (erwerb g .schenkung .geradeLinie v) t = some x)
    (hy : PSG.Grunderwerb.steuerStiftung (erwerb g .schenkung .sonstige v) false t t = some y) :
    x ≤ y ∧ eintragungEigentum g .schenkung .geradeLinie ≤ eintragungEigentum g .schenkung .sonstige := by
  constructor
  · have e : GrEStG.Steuer.milli (erwerb g .schenkung .geradeLinie v) =
        GrEStG.Steuer.milli (erwerb g .schenkung .sonstige v) := by
      simp [GrEStG.Steuer.milli, GrEStG.Steuer.grundlage, GrEStG.Steuer.einstufung,
        GrEStG.Steuer.entgeltlichkeit, erwerb, gegenleistung, GGG.Eintragungsgebuehr.beguenstigt]
    unfold PSG.Grunderwerb.steuerStiftung at hy
    unfold GrEStG.Steuer.steuer at hx hy
    split at hx
    · simp at hx
    rename_i hd
    rw [ite_eq_right hd] at hy
    simp only [Option.bind_some, Option.map_eq_some_iff] at hy
    obtain ⟨z, _, hz⟩ := hy
    simp only [Option.some.injEq, GrEStG.Steuer.betrag] at hx
    rw [← hx, ← hz, e]
    simp only [GrEStG.Steuer.runden, EStG.Abzugsteuer.rundeKaufm]
    omega
  · simp only [eintragungEigentum, eintragungsWert]
    have := familie_nie_mehr_eintragung g.verkehrswertCent (3 * g.einheitswertCent)
    simpa [GGG.Eintragungsgebuehr.beguenstigt] using this

/-- Befund (§ 7 Abs 1 Z 1 lit b GrEStG, § 26a GGG): Erbe und Schenkung desselben Grundstücks an
    dieselbe Person kosten gleich viel Grunderwerbsteuer und Eintragungsgebühr. Das stützt die Anwendung
    der Begünstigung des § 26a GGG auch auf den Erbfall (siehe Annahmen). -/
theorem erbe_wie_schenkung (g : Grundstueck) (t : Datum) (v : GGG.Eintragungsgebuehr.Verhaeltnis)
    (vor : Nat) :
    GrEStG.Steuer.betrag (erwerb g (.erbschaft t) v vor) = GrEStG.Steuer.betrag (erwerb g .schenkung v vor) ∧
    eintragungEigentum g (.erbschaft t) v = eintragungEigentum g .schenkung v := by
  constructor <;> rfl

/-- Befund (§ 30a Abs 1 EStG): Die Immobilienertragsteuer eines Verkaufs bei Ermittlung nach den
    tatsächlichen Anschaffungskosten ist nie höher als 30 Prozent des Erlöses. -/
theorem verkauf_hoechstens_30_prozent (v : EStG.Immobilienertragsteuer.Veraeusserung)
    (h : v.ermittlung = .tatsaechlich) (hab : v.absetzungen ≤ v.anschaffungskosten + v.herstellung)
    (s : Nat) (hs : immoPosten (EStG.Immobilienertragsteuer.beurteile v) = some s) :
    s ≤ v.erloes * 30 / 100 := by
  have h30 := EStG.Immobilienertragsteuer.steuer_hoechstens_dreissig_prozent_des_erloeses v h hab
  unfold EStG.Immobilienertragsteuer.beurteile at hs
  by_cases hp : v.privat = true
  · by_cases hb : (EStG.Immobilienertragsteuer.hauptwohnsitzBefreit v.hauptwohnsitz || v.sonstigeBefreiung) = true
    · simp [hp, hb, immoPosten] at hs
      omega
    · by_cases he : EStG.Immobilienertragsteuer.einkuenfte v < 0
      · simp [hp, hb, he, immoPosten] at hs
        omega
      · simp [hp, hb, he, immoPosten] at hs
        omega
  · simp [hp, immoPosten] at hs

end AustrianLawLean.Vermoegen.Belastung
