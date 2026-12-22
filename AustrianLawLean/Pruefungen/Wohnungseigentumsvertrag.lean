import AustrianLawLean.ABGB.Nachbarrecht
import AustrianLawLean.ElWG.Eigenerzeugung
import AustrianLawLean.WEG.Aenderung
import AustrianLawLean.WEG.Begruendung
import AustrianLawLean.WEG.Benuetzungsregelung
import AustrianLawLean.WEG.UnwirksameVereinbarungen
import AustrianLawLean.WEG.Verwaltervertrag
import AustrianLawLean.WEG.Verwaltung
import AustrianLawLean.WrBO.KurzfristigeVermietung

/-!
# Prüfung 13: Wohnungseigentumsvertrag (WEG §§ 3, 5, 16, 17, 19, 21, 32, 38; BO für Wien §§ 7a, 119, 129)

Frei erfundener Entwurf eines Wohnungseigentumsvertrags (§ 3 Abs 1 Z 1 WEG) für ein kleines, saniertes
Haus in Wien mit drei Wohnungen, einem Geschäftslokal und zwei Kfz-Stellplätzen. Der Bauträger (die
erfundene Muster-Bauträger GmbH, Wohnungseigentumsorganisator) behält eine Wohnung, hat die
Hausverwaltung (die erfundene Beispiel Hausverwaltung GmbH) ausgesucht, und die Käufer bestätigen sie
im Vertrag. `pruefe` liest den Entwurf und meldet je Mangel die Norm und die Rechtsfolge; `bericht`
sagt zu den vier Zusatzklauseln, was sie bewirken und was trotzdem nötig bleibt. Keine echten Personen
und Adressen.

## Verwendete Normen

RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. WEG 2002: §§ 2 (`NOR40080349`), 3
(`NOR40138439`), 5 (`NOR40167131`), 16 (`NOR40263403`), 17 (`NOR40029901`), 19 (`NOR40080379`), 20
(`NOR40240624`), 21 (`NOR40080382`), 32 (`NOR40240620`), 38 (`NOR40029923`). ABGB § 364
(`NOR40045307`). BO für Wien §§ 7a, 119, 129 (`WrBO.KurzfristigeVermietung`), §§ 60, 62, 62a
(`WrBO.Querschnitt`). ElWG, Grenze der Kleinsterzeugung (`ElWG.Eigenerzeugung`).

## Rechtsprechung

* **Kurzzeitvermietung als Widmungsänderung** (OGH 30.4.2025, 5 Ob 2/25t,
  ECLI:AT:OGH0002:2025:0050OB00002.25T.0430.000): »die kurzzeitige Vermietung eines als Wohnung gewidmeten Wohnungseigentumsobjekts zu Fremdenverkehrszwecken grundsätzlich als eine nach § 16 Abs 2 WEG genehmigungspflichtige Widmungsänderung zu werten.«
  Ebenso OGH 5 Ob 43/19p, ECLI:AT:OGH0002:2020:E125097.
* **Zustimmung vorweg** (OGH 30.1.2025, 5 Ob 15/24b, ECLI:AT:OGH0002:2025:0050OB00015.24B.0130.000):
  Die Zustimmung zu einer Änderung kann vorweg erteilt werden, auch im Wohnungseigentumsvertrag; ob sie
  bestimmt genug ist, entscheidet der Einzelfall. Ein Einzelrechtsnachfolger ist jedenfalls gebunden,
  wenn ihm die Zustimmung vertraglich überbunden wurde.
* **Klimagerät** (OGH 15.4.2008, 5 Ob 24/08b, ECLI:AT:OGH0002:2008:0050OB00024.08B.0415.000): Ein
  Außengerät kann einem wichtigen Interesse dienen; abzuwägen ist gegen Alternativen und die
  Inanspruchnahme allgemeiner Teile.
* **Nachbarrecht im Haus** (OGH 16.12.2015, 3 Ob 201/15b, ECLI:AT:OGH0002:2015:0030OB00201.15B.1216.000):
  § 364 Abs 2 ABGB gilt auch zwischen Wohnungseigentümern, wenn einer bei Ausübung eines
  ausschließlichen Benützungsrechts stört.
* **Bestellung des Verwalters** (`WEG.Verwaltervertrag`, RS0013769, RS0123757).
* **Gewährleistung** (RS0082907, ECLI:AT:OGH0002:1980:RS0082907): »Auch einzelne Wohnungseigentümer können Gewährleistungsansprüche an gemeinschaftlichen Anlagen geltend machen, ohne dass diesbezüglich die übrigen Wohnungseigentümer ihre Zustimmung erteilen oder selbst als Kläger auftreten müssen.«
  Ergänzend RS0108157 (ECLI:AT:OGH0002:1997:RS0108157): Rührt der Anspruch aus dem Vertrag des Erwerbers
  mit dem Bauträger her, ist nur der Erwerber forderungsberechtigt.
* **Zustimmung nach § 129 Abs 1a BO** (VwGH Ra 2025/05/0007): `WrBO.KurzfristigeVermietung`.

## Offen gelassen

* Ob eine Bestellung der Verwaltung, die nur der Bauträger vornimmt, oder eine vor dem ersten Verkauf
  gegenüber den Käufern wirkt: In der Rechtssatz- und Entscheidungstextsuche nichts gefunden.
* Ob die Bindung an die Verwaltung selbst unter § 38 Abs 1 WEG fällt: nichts gefunden.
* Ob die kurzfristige Vermietung nach § 119 Abs 2a lit b in einer Wohnzone erlaubt ist
  (`WrBO.KurzfristigeVermietung`).
* Ob die Verwaltung Anzeigen nach § 16 Abs 5 WEG für die übrigen Eigentümer entgegennehmen kann: Der
  Entwurf kann es vorsehen; es ersetzt die Zustimmung der Eigentümer nicht (Lesart).
* KSchG für die Käufer als Verbraucher: nicht geprüft.

## Nicht modelliert

Grundbuch und Nutzwertgutachten (§ 9 WEG), Ortstaxe, Gewerberecht, Anzeigen an die Verwaltung,
Aufgaben der Verwaltung nach § 20, Vorläufiges Wohnungseigentum (§§ 45 ff), Haftrücklass und
Gewährleistung des Bauträgers, Versicherung, Rücklage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 16, 17, 19, 21, 32, 38 WEG 2002, OGH 5 Ob 15/24b, 5 Ob 2/25t | `muster_ohne_mangel`, `gegenbeispiel_zehn_jahre`, `gegenbeispiel_nur_bautraeger`

set_option autoImplicit false

namespace AustrianLawLean.Pruefungen.Wohnungseigentumsvertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WEG
open AustrianLawLean.WrBO.KurzfristigeVermietung (Vermietung Erlaubnis erlaubnis)

/-- Art eines Wohnungseigentumsobjekts im Entwurf. -/
inductive ObjektArt where
  | wohnung
  | geschaeftslokal
  | stellplatz
  deriving DecidableEq, Repr

/-- Ein Objekt des Entwurfs mit Nutzwert und Anteil (Zähler über dem Nenner des Vertrags). -/
structure Objekt where
  name : String
  art : ObjektArt
  nutzwert : Nat
  anteil : Nat
  eigentuemer : String
  /-- § 2 Abs 2: wohnungseigentumstauglich (Wertung). -/
  tauglich : Wertung
  deriving DecidableEq, Repr

/-- Was eine Klausel zu baulichen Änderungen an allgemeinen Teilen regelt. -/
structure Folgen where
  erhaltung : Bool
  mehrkosten : Bool
  rueckbau : Bool
  deriving DecidableEq, Repr

/-- Die Klausel zur kurzfristigen Vermietung. -/
structure VermietungsKlausel where
  /-- Die Zustimmung ist den Rechtsnachfolgern zu überbinden. -/
  ueberbindung : Bool
  /-- Ob die vorweg erteilte Zustimmung bestimmt genug ist (Einzelfall, 5 Ob 15/24b). -/
  bestimmtGenug : Wertung
  /-- Die geplante Nutzung für die Prüfung nach der Bauordnung. -/
  nutzung : Vermietung
  deriving DecidableEq, Repr

/-- Die Klausel zu Satellitenantennen. -/
structure AntennenKlausel where
  /-- Der Anschluss an eine bestehende Einrichtung ist technisch nicht möglich. -/
  anschlussUnmoeglich : Bool
  anschlussUnzumutbar : Wertung
  /-- Allgemeine Teile (Fassade, Dach) werden in Anspruch genommen. -/
  allgemeineTeile : Bool
  folgen : Folgen
  deriving DecidableEq, Repr

/-- Die Klausel zum steckerfertigen Balkonkraftwerk. -/
structure BalkonKlausel where
  /-- Höchste Leistung in Watt, die die Klausel zulässt. -/
  leistungWatt : Nat
  allgemeineTeile : Bool
  folgen : Folgen
  deriving DecidableEq, Repr

/-- Die Klausel zum Außengerät einer Klimaanlage. -/
structure KlimaKlausel where
  /-- Vereinbarter Höchstwert in Dezibel (Vertragswert, keine Grenze des Gesetzes); `none`: kein Maßstab. -/
  laermHoechstwertDB : Option Nat
  allgemeineTeile : Bool
  /-- Das Haus liegt in einer Schutzzone. -/
  schutzzone : Option Bool
  /-- Die Anlage beeinflusst die äußere Gestaltung des Gebäudes (§ 60 Abs 1 lit e). -/
  aussenWirkung : Wertung
  folgen : Folgen
  deriving DecidableEq, Repr

/-- Wer die Verwaltung bestellt. -/
inductive Bestellweg where
  /-- Alle Miteigentümer bestellen oder bestätigen sie im Vertrag. -/
  | vertragAllerMiteigentuemer
  /-- Nur der Bauträger bestellt, die Käufer bestätigen nicht. -/
  | nurBautraeger
  /-- Bestellung vor dem ersten Verkauf durch den Alleineigentümer. -/
  | vorErstemVerkauf
  deriving DecidableEq, Repr

/-- Die Klauseln zur Verwaltung. -/
structure VerwalterKlausel where
  name : String
  bestelltDurch : Bestellweg
  laufzeit : Verwaltervertrag.Laufzeit
  /-- Vereinbarter Verzicht auf die ordentliche Kündigung in Monaten (`0`: keiner). -/
  verzichtMonate : Nat
  /-- Die Klausel schließt auch die Kündigung aus wichtigem Grund aus. -/
  wichtigerGrundAusgeschlossen : Bool
  /-- Unterschrift eines Wohnungseigentümers öffentlich beglaubigt. -/
  unterschriftEigentuemerBeglaubigt : Bool
  /-- Unterschrift der Verwaltung öffentlich beglaubigt. -/
  unterschriftVerwalterBeglaubigt : Bool
  /-- Vereinbartes Honorar je Jahr in Euro (keine gesetzliche Höhe). -/
  honorarEuroImJahr : Option Nat
  /-- Die Verwaltung steht dem Bauträger nahe. -/
  naheZumBautraeger : Bool
  deriving DecidableEq, Repr

/-- Der Entwurf. -/
structure Entwurf where
  titel : String
  schriftlich : Bool
  /-- Miteigentümer laut Grundbuch. -/
  miteigentuemer : List String
  /-- Wer unterschrieben hat. -/
  unterzeichnet : List String
  /-- Der Bauträger (Wohnungseigentumsorganisator, § 2 Abs 6). -/
  bautraeger : String
  /-- Der Bauträger ist als Hauptverantwortlicher für Begründung und Abverkauf bezeichnet (§ 5 Abs 2). -/
  hauptverantwortlich : Bool
  /-- Alle als Wohnungseigentumsobjekte gewidmeten tauglichen Teile. -/
  gewidmet : List String
  objekte : List Objekt
  /-- Nenner der Miteigentumsanteile. -/
  nenner : Nat
  /-- An allgemeinen Teilen soll Wohnungseigentum begründet werden. -/
  anAllgemeinenTeilen : Bool
  /-- § 32: der Grund des Aufteilungsschlüssels, den der Vertrag behauptet. -/
  kostenGrundlage : Verwaltung.Grundlage
  /-- § 17: der Gegenstand einer Benützungsregelung, falls der Vertrag eine enthält. -/
  benuetzung : Option Benuetzungsregelung.Gegenstand17
  /-- § 38: Sonderklauseln mit Bezeichnung und Klauselart. -/
  sonderklauseln : List (String × UnwirksameVereinbarungen.Klauselart38)
  vermietung : Option VermietungsKlausel
  antenne : Option AntennenKlausel
  balkon : Option BalkonKlausel
  klima : Option KlimaKlausel
  verwaltung : VerwalterKlausel

/-- Ein Mangel des Entwurfs. -/
inductive Mangel where
  | begruendung (m : Begruendung.Mangel)
  | nichtTauglich (objekt : String)
  | mindestanteil (objekt : String)
  | stellplatz (eigentuemer : String)
  | kostenschluessel
  | benuetzungsregelung
  | klausel38 (klausel : String)
  | zustimmungFehlt (klausel : String)
  | rechtsnachfolger
  | bauordnungVerbietet
  | balkonUeberGrenze (watt : Nat)
  | klimaOhneMassstab
  | erhaltungFehlt (klausel : String)
  | mehrkostenFehlt (klausel : String)
  | rueckbauFehlt (klausel : String)
  | verwalterNichtVonAllen
  | verwalterLaufzeit (monate : Nat)
  | verzichtBeiUnbefristet (monate : Nat)
  | wichtigerGrundAusgeschlossen
  | ersichtlichmachungNicht
  deriving DecidableEq, Repr

/-- Alle Miteigentümer haben unterschrieben. -/
def alleUnterzeichnet (e : Entwurf) : Bool := e.miteigentuemer.all (e.unterzeichnet.contains ·)

/-- Die schriftliche Zustimmung aller Miteigentümer, die eine Klausel vorweg trägt. -/
def zustimmungAller (e : Entwurf) : Bool := e.schriftlich && alleUnterzeichnet e

/-- § 3 Abs 1 Z 1, Abs 2 und 3 über `Begruendung.maengel`. -/
def vorhaben (e : Entwurf) : Begruendung.Vorhaben :=
  { titel := .wohnungseigentumsvertrag, schriftlich := e.schriftlich, alleMiteigentuemer := alleUnterzeichnet e,
    alleObjekte := e.gewidmet.all ((e.objekte.map (·.name)).contains ·),
    anAllgemeinenTeilen := e.anAllgemeinenTeilen }

/-- Summe der Nutzwerte. -/
def nutzwertSumme (e : Entwurf) : Nat := e.objekte.foldl (fun s o => s + o.nutzwert) 0

/-- Zahl der Objekte eines Eigentümers mit der Art, für die `p` gilt. -/
def anzahl (e : Entwurf) (p : ObjektArt → Bool) (wer : String) : Nat :=
  (e.objekte.filter (fun o => o.eigentuemer == wer && p o.art)).length

/-- Überzählige Stellplätze: gewidmete Stellplätze minus Bedarfsobjekte. -/
def ueberzaehlig (e : Entwurf) : Nat :=
  (e.objekte.filter (·.art == .stellplatz)).length - (e.objekte.filter (·.art != .stellplatz)).length

/-- § 5 Abs 2 über `Begruendung.darfAbstellplatzErwerben` (der Erwerb liegt bei der Begründung innerhalb der
    drei Jahre). -/
def stellplatzZulaessig (e : Entwurf) (wer : String) : Bool :=
  match anzahl e (· == .stellplatz) wer with
  | 0 => true
  | n + 1 => Begruendung.darfAbstellplatzErwerben true (anzahl e (· != .stellplatz) wer) n (ueberzaehlig e)
      (e.hauptverantwortlich && wer == e.bautraeger)

/-- Mängel an Objekten: Tauglichkeit, Mindestanteil (§ 2 Abs 9), Stellplätze. -/
def objektMaengel (e : Entwurf) : List Mangel :=
  e.objekte.filterMap (fun o => if o.tauglich = .nein then some (.nichtTauglich o.name) else none) ++
  e.objekte.filterMap (fun o => if Begruendung.istMindestanteil o.anteil e.nenner o.nutzwert (nutzwertSumme e)
    then none else some (.mindestanteil o.name)) ++
  (e.miteigentuemer.filter (!stellplatzZulaessig e ·)).map .stellplatz

/-- Mängel an Verteilungsschlüssel, Benützungsregelung und Sonderklauseln. -/
def klauselMaengel (e : Entwurf) : List Mangel :=
  (if e.kostenGrundlage = .alleVereinbart && !zustimmungAller e then [.kostenschluessel] else []) ++
  (match e.benuetzung with
    | some g => if Benuetzungsregelung.vereinbarungWirksam (alleUnterzeichnet e) e.schriftlich g then []
        else [.benuetzungsregelung]
    | none => []) ++
  e.sonderklauseln.filterMap (fun k =>
    if UnwirksameVereinbarungen.klausel38 k.2 false = .unwirksam then some (.klausel38 k.1) else none)

/-- Fehlende Klauselpunkte bei einer Anlage an allgemeinen Teilen. -/
def folgenMaengel (klausel : String) (allgemeineTeile : Bool) (f : Folgen) : List Mangel :=
  if allgemeineTeile then
    (if f.erhaltung then [] else [.erhaltungFehlt klausel]) ++
    (if f.mehrkosten then [] else [.mehrkostenFehlt klausel]) ++
    (if f.rueckbau then [] else [.rueckbauFehlt klausel])
  else []

/-- Mängel der Klausel zur Vermietung. -/
def vermietungMaengel (e : Entwurf) : List Mangel :=
  match e.vermietung with
  | none => []
  | some k =>
    (if zustimmungAller e then [] else [.zustimmungFehlt "Kurzzeitvermietung"]) ++
    (if k.ueberbindung then [] else [.rechtsnachfolger]) ++
    (if erlaubnis k.nutzung = .ausnahmeNichtMoeglich then [.bauordnungVerbietet] else [])

/-- Mängel der Antennenklausel. -/
def antennenMaengel (e : Entwurf) : List Mangel :=
  match e.antenne with
  | none => []
  | some k =>
    (if zustimmungAller e then [] else [.zustimmungFehlt "Satellitenantenne"]) ++
    folgenMaengel "Satellitenantenne" k.allgemeineTeile k.folgen

/-- Mängel der Balkonkraftwerksklausel; die Grenze ist die der Kleinsterzeugungsanlage (ElWG). -/
def balkonMaengel (e : Entwurf) : List Mangel :=
  match e.balkon with
  | none => []
  | some k =>
    (if zustimmungAller e then [] else [.zustimmungFehlt "Balkonkraftwerk"]) ++
    (if ElWG.Eigenerzeugung.istKleinsterzeugung k.leistungWatt then [] else [.balkonUeberGrenze k.leistungWatt]) ++
    folgenMaengel "Balkonkraftwerk" k.allgemeineTeile k.folgen

/-- Mängel der Klimaklausel. -/
def klimaMaengel (e : Entwurf) : List Mangel :=
  match e.klima with
  | none => []
  | some k =>
    (if zustimmungAller e then [] else [.zustimmungFehlt "Klimagerät"]) ++
    (if k.laermHoechstwertDB.isSome then [] else [.klimaOhneMassstab]) ++
    folgenMaengel "Klimagerät" k.allgemeineTeile k.folgen

/-- Die Bestellung für die Ersichtlichmachung (§ 19 Satz 2). Die Urkunde ist der Vertrag selbst. -/
def bestellung (e : Entwurf) : Verwaltervertrag.Bestellung19 :=
  { Verwaltervertrag.musterBestellung with
    urkunde := e.schriftlich,
    unterschriftEigentuemerBeglaubigt := e.verwaltung.unterschriftEigentuemerBeglaubigt,
    unterschriftVerwalterBeglaubigt := e.verwaltung.unterschriftVerwalterBeglaubigt }

/-- Mängel der Verwalterklauseln (§§ 19, 21). -/
def verwalterMaengel (e : Entwurf) : List Mangel :=
  let v := e.verwaltung
  (if v.bestelltDurch = .vertragAllerMiteigentuemer && alleUnterzeichnet e then [] else [.verwalterNichtVonAllen]) ++
  (match v.laufzeit with
    | .bestimmt _ monate => if 36 < monate then [.verwalterLaufzeit monate] else []
    | .unbestimmt => if 0 < v.verzichtMonate then [.verzichtBeiUnbefristet v.verzichtMonate] else []) ++
  (if v.wichtigerGrundAusgeschlossen then [.wichtigerGrundAusgeschlossen] else []) ++
  (if Verwaltervertrag.ersichtlichmachung (bestellung e) = .aufAntrag then [] else [.ersichtlichmachungNicht])

/-- Alle Mängel des Entwurfs, in der Reihenfolge der Abschnitte. -/
def pruefe (e : Entwurf) : List Mangel :=
  (Begruendung.maengel (vorhaben e)).map .begruendung ++ objektMaengel e ++ klauselMaengel e ++
    vermietungMaengel e ++ antennenMaengel e ++ balkonMaengel e ++ klimaMaengel e ++ verwalterMaengel e

/-- Das erste Ende der Verwaltung durch ordentliche Kündigung: das erste Ende einer Abrechnungsperiode
    (Kalenderjahr), an dem die drei Jahre um sind, bei fristgerechtem Zugang bis zum letzten Tag der Frist. -/
def fruehestesEnde (b : Verwaltervertrag.Dreijahresbezug) (beginn : Datum) : Option Nat :=
  (List.range 6).map (beginn.jahr + ·) |>.find? (fun j =>
    Verwaltervertrag.dreiJahreUm b beginn (Verwaltervertrag.letzterZugang ⟨j, 12, 31⟩) ⟨j, 12, 31⟩ == .ja)

/-- Die Klimabewilligung nach § 60 Abs 1 lit e BO für Wien: nur für Änderungen in Schutzzonen, die die
    äußere Gestaltung beeinflussen. -/
def klimaBewilligung (k : KlimaKlausel) : Wertung :=
  (match k.schutzzone with | some b => Wertung.ofBool b | none => .offen).und k.aussenWirkung

/-! ## Muster und Gegenbeispiele -/

/-- Alle Folgenpunkte geregelt. -/
def alleFolgen : Folgen := ⟨true, true, true⟩

/-- Muster: Die geplante Vermietung (60 Tage, außerhalb der Wohnzone). -/
def musterNutzung : Vermietung := AustrianLawLean.WrBO.KurzfristigeVermietung.beispiel

/-- Muster: Vermietungsklausel. -/
def musterVermietung : VermietungsKlausel := ⟨true, .offen, musterNutzung⟩

/-- Muster: Antennenklausel (kein Anschluss möglich, Fassade). -/
def musterAntenne : AntennenKlausel := ⟨true, .offen, true, alleFolgen⟩

/-- Muster: Balkonkraftwerk bis 800 W. -/
def musterBalkon : BalkonKlausel := ⟨800, true, alleFolgen⟩

/-- Muster: Klimagerät mit Vertragswert 45 dB, keine Schutzzone. -/
def musterKlima : KlimaKlausel := ⟨some 45, true, some false, .offen, alleFolgen⟩

/-- Muster: Verwaltung genau drei Jahre ab 1. Jänner 2027, von allen bestätigt. -/
def musterVerwaltung : VerwalterKlausel :=
  { name := "Beispiel Hausverwaltung GmbH", bestelltDurch := .vertragAllerMiteigentuemer,
    laufzeit := .bestimmt ⟨2027, 1, 1⟩ 36, verzichtMonate := 0, wichtigerGrundAusgeschlossen := false,
    unterschriftEigentuemerBeglaubigt := true, unterschriftVerwalterBeglaubigt := true,
    honorarEuroImJahr := some 2400, naheZumBautraeger := true }

/-- Ein Objekt, tauglich. -/
def objekt (name : String) (art : ObjektArt) (nutzwert : Nat) (eigentuemer : String) : Objekt :=
  ⟨name, art, nutzwert, nutzwert, eigentuemer, .ja⟩

/-- Die Miteigentümer des Musters: der Bauträger und drei Käufer. -/
def musterPersonen : List String :=
  ["Muster-Bauträger GmbH", "Anna Muster", "Ben Beispiel", "Clara Probe"]

/-- Das Muster: ohne Mangel. -/
def muster : Entwurf :=
  { titel := "Wohnungseigentumsvertrag Musterstraße 1, Wien (Muster)", schriftlich := true,
    miteigentuemer := musterPersonen, unterzeichnet := musterPersonen,
    bautraeger := "Muster-Bauträger GmbH", hauptverantwortlich := true,
    gewidmet := ["Top 1", "Top 2", "Top 3", "Top 4", "Stellplatz 1", "Stellplatz 2"],
    objekte := [objekt "Top 1" .geschaeftslokal 60 "Clara Probe", objekt "Top 2" .wohnung 80 "Anna Muster",
      objekt "Top 3" .wohnung 70 "Ben Beispiel", objekt "Top 4" .wohnung 50 "Muster-Bauträger GmbH",
      objekt "Stellplatz 1" .stellplatz 10 "Anna Muster", objekt "Stellplatz 2" .stellplatz 10 "Ben Beispiel"],
    nenner := 280, anAllgemeinenTeilen := false, kostenGrundlage := .gesetzlich,
    benuetzung := some .verfuegbarerAllgemeinerTeil, sonderklauseln := [],
    vermietung := some musterVermietung, antenne := some musterAntenne, balkon := some musterBalkon,
    klima := some musterKlima, verwaltung := musterVerwaltung }

/-- Das Muster hat keinen Mangel. -/
theorem muster_ohne_mangel : pruefe muster = [] := by decide

/-- Muster: Die Verwaltung kann frühestens zum 31. Dezember 2029 gekündigt werden, wenn die drei Jahre am
    Ende der Periode um sein müssen; muss schon die Erklärung danach liegen, zum 31. Dezember 2030. -/
theorem fruehestes_ende :
    fruehestesEnde .wirkung ⟨2027, 1, 1⟩ = some 2029 ∧
    fruehestesEnde .erklaerung ⟨2027, 1, 1⟩ = some 2030 := by decide

/-- Zehn Jahre fest: Die Gemeinschaft kann trotzdem nach drei Jahren kündigen (§ 21 Abs 2, Abs 5). -/
theorem gegenbeispiel_zehn_jahre :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .bestimmt ⟨2027, 1, 1⟩ 120 } }
      = [.verwalterLaufzeit 120] := by decide

/-- Grenze: 36 Monate sind kein Mangel, 37 sind einer. -/
theorem laufzeit_grenze :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .bestimmt ⟨2027, 1, 1⟩ 37 } }
      = [.verwalterLaufzeit 37] := by decide

/-- Unbefristet, aber fünf Jahre Kündigungsverzicht: weicht von § 21 Abs 1 ab. -/
theorem gegenbeispiel_verzicht :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .unbestimmt, verzichtMonate := 60 } }
      = [.verzichtBeiUnbefristet 60] ∧
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .unbestimmt } } = [] := by decide

/-- Auch nicht aus wichtigem Grund kündbar. -/
theorem gegenbeispiel_wichtiger_grund :
    pruefe { muster with verwaltung := { musterVerwaltung with wichtigerGrundAusgeschlossen := true } }
      = [.wichtigerGrundAusgeschlossen] := by decide

/-- Bestellung nur durch den Bauträger oder vor dem ersten Verkauf. -/
theorem gegenbeispiel_nur_bautraeger :
    pruefe { muster with verwaltung := { musterVerwaltung with bestelltDurch := .nurBautraeger } }
      = [.verwalterNichtVonAllen] ∧
    pruefe { muster with verwaltung := { musterVerwaltung with bestelltDurch := .vorErstemVerkauf } }
      = [.verwalterNichtVonAllen] := by decide

/-- Ohne beglaubigte Unterschriften wird die Verwaltung nicht ersichtlich gemacht. -/
theorem gegenbeispiel_beglaubigung :
    pruefe { muster with verwaltung := { musterVerwaltung with unterschriftVerwalterBeglaubigt := false } }
      = [.ersichtlichmachungNicht] ∧
    pruefe { muster with verwaltung := { musterVerwaltung with unterschriftEigentuemerBeglaubigt := false } }
      = [.ersichtlichmachungNicht] := by decide

/-- Die Klausel „Reparaturen macht immer die Baufirma des Bauträgers“ ist unwirksam (§ 38 Abs 1 Z 2). -/
theorem gegenbeispiel_baufirma :
    pruefe { muster with sonderklauseln := [("Reparaturen nur durch die Baufirma des Bauträgers",
      .arbeitenOderVermittlung)] } = [.klausel38 "Reparaturen nur durch die Baufirma des Bauträgers"] := by decide

/-- Ein fehlender Käufer: Vertrag unvollständig, alle vorweg erteilten Zustimmungen und die Bestellung
    fehlen. -/
theorem gegenbeispiel_ohne_zustimmung_aller :
    pruefe { muster with unterzeichnet := ["Muster-Bauträger GmbH", "Anna Muster", "Clara Probe"] }
      = [.begruendung .vertragUnvollstaendig, .benuetzungsregelung, .zustimmungFehlt "Kurzzeitvermietung",
         .zustimmungFehlt "Satellitenantenne", .zustimmungFehlt "Balkonkraftwerk",
         .zustimmungFehlt "Klimagerät", .verwalterNichtVonAllen] := by decide

/-- Nicht schriftlich: Vertrag, Benützungsregelung, Zustimmungen und Ersichtlichmachung fehlen. -/
theorem gegenbeispiel_nicht_schriftlich :
    pruefe { muster with schriftlich := false }
      = [.begruendung .vertragUnvollstaendig, .benuetzungsregelung, .zustimmungFehlt "Kurzzeitvermietung",
         .zustimmungFehlt "Satellitenantenne", .zustimmungFehlt "Balkonkraftwerk",
         .zustimmungFehlt "Klimagerät", .ersichtlichmachungNicht] := by decide

/-- Ein gewidmetes Objekt fehlt; Wohnungseigentum an allgemeinen Teilen. -/
theorem gegenbeispiel_objekte :
    pruefe { muster with gewidmet := "Top 5" :: muster.gewidmet } = [.begruendung .nichtAlleObjekte] ∧
    pruefe { muster with anAllgemeinenTeilen := true } = [.begruendung .allgemeineTeile] := by decide

/-- Top 2 ist untauglich. -/
theorem gegenbeispiel_untauglich :
    pruefe { muster with objekte := muster.objekte.map (fun o =>
      if o.name = "Top 2" then { o with tauglich := .nein } else o) } = [.nichtTauglich "Top 2"] := by decide

/-- Ein Anteil, der nicht dem Nutzwert entspricht. -/
theorem gegenbeispiel_mindestanteil :
    pruefe { muster with objekte := muster.objekte.map (fun o =>
      if o.name = "Top 2" then { o with anteil := 81 } else o) } = [.mindestanteil "Top 2"] := by decide

/-- Beide Stellplätze für die Eigentümerin einer Wohnung: unzulässig, außer für den Hauptverantwortlichen
    Bauträger (§ 5 Abs 2). -/
theorem gegenbeispiel_stellplatz :
    pruefe { muster with objekte := muster.objekte.map (fun o =>
      if o.name = "Stellplatz 2" then { o with eigentuemer := "Anna Muster" } else o) }
      = [.stellplatz "Anna Muster"] ∧
    pruefe { muster with objekte := muster.objekte.map (fun o =>
      if o.art = .stellplatz then { o with eigentuemer := "Muster-Bauträger GmbH" } else o) } = [] ∧
    pruefe { muster with hauptverantwortlich := false, objekte := muster.objekte.map (fun o =>
      if o.art = .stellplatz then { o with eigentuemer := "Muster-Bauträger GmbH" } else o) }
      = [.stellplatz "Muster-Bauträger GmbH"] := by decide

/-- Ein vereinbarter Schlüssel ohne die Unterschrift aller. -/
theorem gegenbeispiel_schluessel :
    pruefe { muster with kostenGrundlage := .alleVereinbart } = [] ∧
    (pruefe { muster with kostenGrundlage := .alleVereinbart, unterzeichnet := ["Anna Muster"] }).contains
      .kostenschluessel = true := by decide

/-- Eine Benützungsregelung an zwingend allgemeinen Teilen. -/
theorem gegenbeispiel_benuetzung :
    pruefe { muster with benuetzung := some .zwingendAllgemein } = [.benuetzungsregelung] := by decide

/-- Vermietungsklausel ohne Überbindung. -/
theorem gegenbeispiel_ueberbindung :
    pruefe { muster with vermietung := some { musterVermietung with ueberbindung := false } }
      = [.rechtsnachfolger] := by decide

/-- Klausel in einer Wohnzone: über 90 Tage verbietet die Bauordnung die Nutzung; bei 60 Tagen ist offen,
    ob lit b dort gilt, und der Prüfer meldet keinen Mangel. -/
theorem gegenbeispiel_wohnzone :
    pruefe { muster with vermietung := some { musterVermietung with
      nutzung := { musterNutzung with wohnzone := some true, tageImJahr := some 120 } } }
      = [.bauordnungVerbietet] ∧
    pruefe { muster with vermietung := some { musterVermietung with
      nutzung := { musterNutzung with wohnzone := some true } } } = [] := by decide

/-- Balkonkraftwerk mit 1 200 W; Grenze 800 W und 801 W. -/
theorem gegenbeispiel_balkon :
    pruefe { muster with balkon := some { musterBalkon with leistungWatt := 1200 } }
      = [.balkonUeberGrenze 1200] ∧
    pruefe { muster with balkon := some { musterBalkon with leistungWatt := 801 } }
      = [.balkonUeberGrenze 801] := by decide

/-- Klimagerät ohne Lärmmaßstab. -/
theorem gegenbeispiel_laermmassstab :
    pruefe { muster with klima := some { musterKlima with laermHoechstwertDB := none } }
      = [.klimaOhneMassstab] := by decide

/-- Erhaltung, Mehrkosten und Rückbau fehlen: nur, wenn allgemeine Teile berührt sind. -/
theorem gegenbeispiel_folgen :
    pruefe { muster with antenne := some { musterAntenne with folgen := ⟨false, false, false⟩ } }
      = [.erhaltungFehlt "Satellitenantenne", .mehrkostenFehlt "Satellitenantenne",
         .rueckbauFehlt "Satellitenantenne"] ∧
    pruefe { muster with antenne := some { musterAntenne with allgemeineTeile := false, folgen := ⟨false, false, false⟩ } }
      = [] := by decide

/-- Ohne die vier Klauseln bleibt das Muster mangelfrei. -/
theorem ohne_zusatzklauseln :
    pruefe { muster with vermietung := none, antenne := none, balkon := none, klima := none } = [] := by decide

/-- Die Klimabewilligung: in der Schutzzone mit Außenwirkung ja, außerhalb nein, unbekannt offen. -/
theorem klima_bewilligung_beispiele :
    klimaBewilligung { musterKlima with schutzzone := some true, aussenWirkung := .ja } = .ja ∧
    klimaBewilligung musterKlima = .nein ∧
    klimaBewilligung { musterKlima with schutzzone := none, aussenWirkung := .ja } = .offen := by decide

/-- Das Muster mit drei weiteren Stellplätzen, die dem Eigentümer `a`, `b` und `c` gehören: fünf
    Stellplätze bei vier Wohnungen und Geschäftsräumen, also einer überzählig. -/
def mitStellplaetzen (a b c : String) : Entwurf :=
  { muster with
    nenner := 310
    objekte := muster.objekte ++ [objekt "Stellplatz 3" .stellplatz 10 a, objekt "Stellplatz 4" .stellplatz 10 b,
      objekt "Stellplatz 5" .stellplatz 10 c] }

/-- Ein überzähliger Stellplatz: Eine Eigentümerin mit einer Wohnung darf zwei haben, nicht drei. -/
theorem stellplatz_ueberzaehlig_grenze :
    pruefe (mitStellplaetzen "Anna Muster" "Muster-Bauträger GmbH" "Muster-Bauträger GmbH") = [] ∧
    pruefe (mitStellplaetzen "Anna Muster" "Anna Muster" "Muster-Bauträger GmbH")
      = [.stellplatz "Anna Muster"] := by decide

/-- Ein vereinbarter Schlüssel in einem nicht schriftlichen Vertrag gilt nicht (§ 32 Abs 2). -/
theorem schluessel_braucht_schriftform :
    (pruefe { muster with kostenGrundlage := .alleVereinbart, schriftlich := false }).contains
      .kostenschluessel = true := by decide

/-- Schon ein Monat Verzicht weicht von § 21 Abs 1 ab. -/
theorem verzicht_grenze :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .unbestimmt, verzichtMonate := 1 } }
      = [.verzichtBeiUnbefristet 1] := by decide

/-- Muss die Erklärung nach den drei Jahren liegen: Bei Beginn am 1. September 2027 reicht die Kündigung
    zum Ende 2030, bei Beginn am 1. Oktober 2027 erst die zum Ende 2031. -/
theorem fruehestes_ende_grenze :
    fruehestesEnde .erklaerung ⟨2027, 9, 1⟩ = some 2030 ∧
    fruehestesEnde .erklaerung ⟨2027, 10, 1⟩ = some 2031 := by decide

/-! ## Bericht -/

/-- Überschrift und Rechtsfolge eines Mangels. -/
def mangelText : Mangel → String × String × String
  | .begruendung .vertragUnvollstaendig => ("Der Vertrag ist nicht schriftlich oder nicht von allen Miteigentümern unterschrieben.",
      "§ 3 Abs 1 Z 1 WEG (NOR40138439)", "Damit wird Wohnungseigentum so nicht begründet.")
  | .begruendung .nichtAlleObjekte => ("Nicht alle gewidmeten Teile sind erfasst.",
      "§ 3 Abs 2 WEG (NOR40138439)", "Die Begründung muss sich auf alle gewidmeten tauglichen Objekte beziehen.")
  | .begruendung .allgemeineTeile => ("Wohnungseigentum soll an allgemeinen Teilen begründet werden.",
      "§ 3 Abs 3 WEG (NOR40138439)", "An allgemeinen Teilen ist kein Wohnungseigentum möglich.")
  | .nichtTauglich o => (s!"{o} ist nicht wohnungseigentumstauglich.", "§ 2 Abs 2 WEG (NOR40080349)",
      "An diesem Objekt kann kein Wohnungseigentum begründet werden.")
  | .mindestanteil o => (s!"Der Anteil von {o} passt nicht zum Nutzwert.", "§ 2 Abs 9 WEG (NOR40080349)",
      "Der Mindestanteil ergibt sich aus Nutzwert und Summe aller Nutzwerte.")
  | .stellplatz n => (s!"{n} erhält mehr Stellplätze, als § 5 Abs 2 erlaubt.", "§ 5 Abs 2 WEG (NOR40167131)",
      "In den ersten drei Jahren gilt: höchstens so viele wie Wohnungen und Geschäftsräume, außer es gibt überzählige.")
  | .kostenschluessel => ("Der abweichende Kostenschlüssel ist nicht schriftlich von allen vereinbart.",
      "§ 32 Abs 2 WEG (NOR40240620)", "Es bleibt beim gesetzlichen Schlüssel.")
  | .benuetzungsregelung => ("Die Benützungsregelung ist nicht wirksam.", "§ 17 WEG (NOR40029901)",
      "Sie braucht die schriftliche Vereinbarung aller und einen verfügbaren Teil.")
  | .klausel38 k => (s!"Unwirksame Sonderklausel: {k}.", "§ 38 Abs 1 WEG (NOR40029923)",
      "Diese Klausel ist unwirksam; der übrige Vertrag wird dadurch nicht automatisch unwirksam.")
  | .zustimmungFehlt k => (s!"{k}: Die Klausel trägt nicht die schriftliche Zustimmung aller.", "§ 16 Abs 2 WEG (NOR40263403)",
      "Die vorweg erteilte Zustimmung fehlt.")
  | .rechtsnachfolger => ("Die Zustimmung zur Vermietung wird Rechtsnachfolgern nicht überbunden.", "OGH 5 Ob 15/24b",
      "Ob ein neuer Eigentümer gebunden ist, ist dann offen.")
  | .bauordnungVerbietet => ("Die geplante Vermietung ist nach der Bauordnung nicht erlaubt.", "§ 129 Abs 1a BO für Wien (LWI40017756)",
      "Die Klausel ändert daran nichts; eine Ausnahmebewilligung ist nicht möglich.")
  | .balkonUeberGrenze w => (s!"Das Balkonkraftwerk darf laut Klausel {w} W haben.", "ElWG, Kleinsterzeugung (bis 800 W)",
      "Über 800 W ist es keine Kleinsterzeugungsanlage; die Zustimmungsfiktion des § 16 Abs 5 WEG gilt dafür nicht.")
  | .klimaOhneMassstab => ("Die Klimaklausel nennt keinen Lärmmaßstab.", "§ 364 Abs 2 ABGB (NOR40045307)",
      "Die Klausel ist deshalb nicht unwirksam; es gilt nur der Maßstab des Gesetzes, und der ist eine Wertung.")
  | .erhaltungFehlt k => (s!"{k}: Die Erhaltung der Anlage ist nicht geregelt.", "Vertragsgestaltung (§ 16 WEG, NOR40263403, regelt das nicht ausdrücklich)",
      "Wer die Anlage erhält, sollte im Vertrag stehen.")
  | .mehrkostenFehlt k => (s!"{k}: Die Mehrkosten sind nicht geregelt.", "§ 16 Abs 6 WEG (NOR40263403)",
      "Ohne Klausel trägt der ändernde Eigentümer die Mehrkosten der Erhaltung; im Vertrag sollte es klar stehen.")
  | .rueckbauFehlt k => (s!"{k}: Der Rückbau ist nicht geregelt.", "Vertragsgestaltung (§ 16 WEG, NOR40263403, regelt das nicht ausdrücklich)",
      "Wer am Ende zurückbaut, sollte im Vertrag stehen.")
  | .verwalterNichtVonAllen => ("Die Verwaltung ist nicht von allen Miteigentümern bestellt.", "§ 19 WEG (NOR40080379), RS0013769",
      "Ob die Bestellung gegen die Käufer wirkt, ist nicht belegt (offen).")
  | .verwalterLaufzeit m => (s!"Die Verwaltung ist für {m} Monate fest, ohne ordentliche Kündigung, bestellt.", "§ 21 Abs 2 und 5 WEG (NOR40080382)",
      "Die Gemeinschaft kann nach drei Jahren trotzdem kündigen; die längere Bindung gilt insoweit nicht.")
  | .verzichtBeiUnbefristet m => (s!"Unbefristet, aber {m} Monate Kündigungsverzicht.", "§ 21 Abs 1 und 5 WEG (NOR40080382)",
      "Der Verzicht bindet die Gemeinschaft nicht.")
  | .wichtigerGrundAusgeschlossen => ("Die Kündigung aus wichtigem Grund ist ausgeschlossen.", "§ 21 Abs 3 und 5 WEG (NOR40080382)",
      "Der Ausschluss bindet nicht; auch das Gericht kann bei grober Pflichtverletzung auflösen.")
  | .ersichtlichmachungNicht => ("Die Verwaltung kann nicht ersichtlich gemacht werden.", "§ 19 Satz 2 WEG (NOR40080379)",
      "Es braucht eine Urkunde mit beglaubigten Unterschriften eines Eigentümers und der Verwaltung.")

/-- Ein Mangel als Block. -/
def mangelBlock (i : Nat) (m : Mangel) : String :=
  let (t, norm, folge) := mangelText m
  s!"[{i}] {t}\n    Norm: {norm}\n    Rechtsfolge: {folge}\n"

/-- Eine Wertung in Worten. -/
def wertungText : Wertung → String
  | .ja => "ja"
  | .nein => "nein"
  | .offen => "offen"

/-- Die Antwort der Bauordnung in Worten. -/
def erlaubnisText : Erlaubnis → String
  | .ohneBewilligung => "erlaubt ohne Bewilligung (§ 119 Abs 2a lit b BO für Wien)"
  | .nurMitAusnahmebewilligung => "nur mit Ausnahmebewilligung (§ 129 Abs 1a BO für Wien)"
  | .ausnahmeNichtMoeglich => "nicht erlaubt, eine Ausnahmebewilligung ist nicht möglich"
  | .nichtEntschieden => "nicht entschieden"

/-- Die Zustimmung, die ohne Klausel nötig wäre (`WEG.Aenderung`, bei möglicher Beeinträchtigung). -/
def zustimmungText : Aenderung.Zustimmung → String
  | .nichtErforderlich => "keine Zustimmung nötig"
  | .erforderlichErsetzbar => "Zustimmung aller nötig, sie darf aber nicht verweigert werden"
  | .erforderlichVerweigerbar => "Zustimmung aller nötig, sie darf verweigert werden"
  | .erforderlichErsetzungOffen => "Zustimmung aller nötig; ob das Gericht sie ersetzt, ist offen"
  | .erforderlichkeitOffen => "ob eine Zustimmung nötig ist, ist offen"

/-- Zustimmung zur Antenne ohne Klausel. -/
def antenneOhneKlausel (k : AntennenKlausel) : Aenderung.Zustimmung :=
  Aenderung.zustimmung
    { art := .rundfunkEmpfang k.anschlussUnmoeglich
      beeintraechtigungMoeglich := .ja
      allgemeineTeile := k.allgemeineTeile
      anschlussUnzumutbar := k.anschlussUnzumutbar }

/-- Ohne Klausel ist bei der Antenne des Musters offen, ob das Gericht die Zustimmung ersetzt. -/
theorem antenne_ohne_klausel :
    antenneOhneKlausel musterAntenne = .erforderlichErsetzungOffen := by decide

/-- Abschnitt zur Vermietung. -/
def vermietungBericht (e : Entwurf) (k : VermietungsKlausel) : String :=
  let privat := (Wertung.ofBool (zustimmungAller e)).und k.bestimmtGenug
  "A) Kurzfristige Vermietung (auch privat)\n" ++
  s!"   Bewirkt im Haus: Zustimmung aller zur Widmungsänderung nach § 16 Abs 2 WEG (OGH 5 Ob 2/25t): {wertungText privat}.\n" ++
  s!"   Rechtsnachfolger gebunden: {if k.ueberbindung then "ja, weil überbunden" else "offen"}.\n" ++
  s!"   Bauordnung für die geplante Nutzung: {erlaubnisText (erlaubnis k.nutzung)}.\n" ++
  "   Bleibt nötig: Die Klausel erlaubt nichts, was die Bauordnung verbietet. Eine Zustimmung im Vertrag\n" ++
  "   genügt auch nicht für den Antrag nach § 129 Abs 1a (VwGH Ra 2025/05/0007); dafür braucht es eine\n" ++
  "   neue schriftliche Zustimmung aller zum konkreten Vorhaben. Ortstaxe und Gewerberecht sind nicht geprüft.\n"

/-- Abschnitt zur Antenne. -/
def antennenBericht (e : Entwurf) (k : AntennenKlausel) : String :=
  "B) Satellitenantenne\n" ++
  s!"   Ohne Klausel (§ 16 Abs 2 WEG): {zustimmungText (antenneOhneKlausel k)}; keine Zustimmungsfiktion.\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (Wertung.ofBool (zustimmungAller e))}.\n" ++
  "   Bleibt nötig: Andere dürfen nicht geschädigt werden; Bauvorschriften gelten weiter (§ 62a BO für Wien).\n"

/-- Abschnitt zum Balkonkraftwerk. -/
def balkonBericht (e : Entwurf) (k : BalkonKlausel) : String :=
  "C) Balkonkraftwerk (steckerfertig)\n" ++
  s!"   Ohne Klausel: {if Aenderung.fiktionsfaehig .pvSteckerfertig && ElWG.Eigenerzeugung.istKleinsterzeugung k.leistungWatt then
    "Verständigung aller und Schweigen über zwei Monate können die Zustimmung fingieren (§ 16 Abs 5 WEG)"
    else "keine Zustimmungsfiktion, die Zustimmung aller ist einzuholen"}.\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (Wertung.ofBool (zustimmungAller e))}, bis {k.leistungWatt} W.\n" ++
  s!"   Innerhalb der Kleinsterzeugung (bis 800 W): {if ElWG.Eigenerzeugung.istKleinsterzeugung k.leistungWatt then "ja" else "nein"}.\n" ++
  "   Bleibt nötig: Elektrorecht und Netzanschluss (nicht geprüft); in Schutzzonen auch die Bauordnung.\n"

/-- Abschnitt zum Klimagerät. -/
def klimaBericht (e : Entwurf) (k : KlimaKlausel) : String :=
  let immission : ABGB.Nachbarrecht.Immission := {}
  "D) Klimagerät (Außengerät)\n" ++
  "   Ohne Klausel: Das WEG kennt dafür keine Erleichterung und keine Zustimmungsfiktion.\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (Wertung.ofBool (zustimmungAller e))}.\n" ++
  s!"   Lärm: {match k.laermHoechstwertDB with
    | some d => s!"Vertragswert {d} dB; er ist keine Grenze des Gesetzes"
    | none => "kein Vertragswert"}.\n" ++
  s!"   § 364 Abs 2 ABGB (ortsübliches Maß, wesentliche Beeinträchtigung): {
    if ABGB.Nachbarrecht.anspruchBeiImmission immission = .immissionOffen then "offen, Einzelfall" else "entschieden"}.\n" ++
  s!"   Baubewilligung (Schutzzone, § 60 Abs 1 lit e BO für Wien): {wertungText (klimaBewilligung k)}.\n" ++
  "   Bleibt nötig: Im Übrigen Bauanzeige oder Bewilligungsfreiheit nach §§ 62, 62a BO für Wien prüfen.\n"

/-- Abschnitt zur Verwaltung. -/
def verwaltungBericht (e : Entwurf) : String :=
  let v := e.verwaltung
  let ende := match v.laufzeit with
    | .bestimmt b _ =>
      let jahr : Option Nat → String := fun j => j.elim "nicht berechnet" (fun n => s!"31. Dezember {n}")
      s!"   Frühestes Ende durch ordentliche Kündigung: {jahr (fruehestesEnde .wirkung b)} (Lesart Ende nach drei Jahren)\n" ++
      s!"   oder {jahr (fruehestesEnde .erklaerung b)} (Lesart Erklärung nach drei Jahren), § 21 Abs 2.\n"
    | .unbestimmt => "   Unbestimmte Zeit: ordentliche Kündigung mit dreimonatiger Frist zum Ende der Abrechnungsperiode.\n"
  s!"E) Verwaltung: {v.name}\n" ++ ende ++
  s!"   Honorar: {v.honorarEuroImJahr.elim "nicht vereinbart" (fun h => s!"{h} Euro je Jahr (Vertragswert)")}.\n" ++
  "   Auch vorher: Kündigung aus wichtigem Grund und Auflösung durch das Gericht bei grober\n" ++
  "   Pflichtverletzung (§ 21 Abs 3). Anzeigen an die Verwaltung ersetzen die Zustimmung der Eigentümer nicht.\n" ++
  (if v.naheZumBautraeger then
    "   Die Verwaltung steht dem Bauträger nahe: Bei Mängeln am Haus kann das ein Interessenkonflikt sein.\n" ++
    "   Einzelne Eigentümer können Gewährleistungsansprüche selbst verfolgen (RS0082907, RS0108157).\n" else "")

/-- Die Mängel und die Erläuterung der Klauseln. -/
def bericht (titel : String) (e : Entwurf) : String :=
  let ms := pruefe e
  let maengel := if ms.isEmpty then "Keine Mängel gefunden.\n"
    else s!"{ms.length} Mängel:\n" ++ String.join (ms.zipIdx.map (fun (m, i) => mangelBlock (i + 1) m))
  s!"PRÜFBERICHT: {titel}\n\n" ++ maengel ++ "\n" ++
  e.vermietung.elim "" (vermietungBericht e) ++ e.antenne.elim "" (antennenBericht e) ++
  e.balkon.elim "" (balkonBericht e) ++ e.klima.elim "" (klimaBericht e) ++ verwaltungBericht e

/-! ## Formular -/

/-- Ja oder nein. -/
def jn (b : Bool) : String := if b then "ja" else "nein"

/-- Eine unbekannte Angabe. -/
def jnU (o : Option Bool) : String := o.elim "unbekannt" jn

/-- Die Folgenpunkte als Text. -/
def folgenText (f : Folgen) : String :=
  s!"Erhaltung {jn f.erhaltung}, Mehrkosten {jn f.mehrkosten}, Rückbau {jn f.rueckbau}"

/-- Die geplante Nutzung als Text. -/
def nutzungText (n : Vermietung) : String :=
  let z (o : Option Nat) : String := o.elim "unbekannt" toString
  s!"Stichtag {n.stichtag.tag}.{n.stichtag.monat}.{n.stichtag.jahr}, Ortstaxe {jnU n.ortstaxepflichtig}, Tage {z n.tageImJahr}, " ++
  s!"Wohnsitz bleibt {jnU n.wohnsitzBleibt}, andere Wohnung in Wien {jnU n.andereWohnungInWien}, Wohnzone {jnU n.wohnzone},\n" ++
  s!"    Kleingartenfläche {jnU n.kleingartenflaeche}, Wohnbauförderung {jnU n.wohnbaufoerderung}, Wohnungen {z n.wohnungen} " ++
  s!"(davon zu Wohnzwecken {z n.wohnungenZuWohnzwecken}), Nutzungseinheiten {z n.nutzungseinheiten} (davon Beherbergung {z n.einheitenBeherbergung})"

/-- Der Entwurf als Text, aus dem Lean-Wert erzeugt. -/
def formularText (e : Entwurf) : String :=
  let art : ObjektArt → String := fun a => match a with
    | .wohnung => "Wohnung" | .geschaeftslokal => "Geschäftslokal" | .stellplatz => "Stellplatz"
  let grund : Verwaltung.Grundlage → String := fun g => match g with
    | .gesetzlich => "gesetzlich" | .alleVereinbart => "von allen vereinbart" | .verbrauchsbeschluss => "nach Verbrauch beschlossen"
  let teil : Benuetzungsregelung.Gegenstand17 → String := fun g => match g with
    | .verfuegbarerAllgemeinerTeil => "verfügbarer allgemeiner Teil" | .kuenftigVerfuegbar => "künftig verfügbares Objekt"
    | .zwingendAllgemein => "zwingend allgemeiner Teil" | .rechtAnNachbarliegenschaft => "Recht an der Nachbarliegenschaft"
  let art38 : UnwirksameVereinbarungen.Klauselart38 → String := fun k => match k with
    | .nutzung .. => "Nutzungsrecht" | .arbeitenOderVermittlung => "künftige Arbeiten oder Vermittlung"
    | .vorkaufWiederkauf => "Vorkauf oder Wiederkauf" | .rechtsbeschraenkung .. => "Rechtsbeschränkung"
    | .strafeReugeld => "Strafe oder Reugeld" | .sonstige _ => "sonstige"
  let laufzeit := match e.verwaltung.laufzeit with
    | .unbestimmt => "unbestimmte Zeit"
    | .bestimmt b m => s!"ab {b.tag}.{b.monat}.{b.jahr} für {m} Monate"
  let weg := match e.verwaltung.bestelltDurch with
    | .vertragAllerMiteigentuemer => "im Vertrag durch alle Miteigentümer"
    | .nurBautraeger => "nur durch den Bauträger"
    | .vorErstemVerkauf => "vor dem ersten Verkauf"
  s!"{e.titel}\nSchriftlich: {jn e.schriftlich}. Miteigentümer: {", ".intercalate e.miteigentuemer}.\n" ++
  s!"Unterschrieben: {", ".intercalate e.unterzeichnet}.\n" ++
  s!"Bauträger: {e.bautraeger}, hauptverantwortlich: {jn e.hauptverantwortlich}.\n" ++
  s!"Gewidmet: {", ".intercalate e.gewidmet}. An allgemeinen Teilen: {jn e.anAllgemeinenTeilen}.\n" ++
  String.join (e.objekte.map (fun o =>
    s!"  {o.name} ({art o.art}): Nutzwert {o.nutzwert}, Anteil {o.anteil}/{e.nenner}, Eigentum {o.eigentuemer}, tauglich {wertungText o.tauglich}\n")) ++
  s!"Kostenschlüssel: {grund e.kostenGrundlage}. Benützungsregelung: {e.benuetzung.elim "keine" teil}.\n" ++
  s!"Sonderklauseln: {if e.sonderklauseln.isEmpty then "keine" else
    "; ".intercalate (e.sonderklauseln.map (fun k => s!"{k.1} ({art38 k.2})"))}.\n" ++
  e.vermietung.elim "Vermietungsklausel: keine.\n" (fun k =>
    s!"Vermietungsklausel: Überbindung {jn k.ueberbindung}, bestimmt genug {wertungText k.bestimmtGenug}.\n" ++
    s!"  Geplant: {nutzungText k.nutzung}.\n") ++
  e.antenne.elim "Antennenklausel: keine.\n" (fun k =>
    s!"Antennenklausel: Anschluss unmöglich {jn k.anschlussUnmoeglich}, unzumutbar {wertungText k.anschlussUnzumutbar}, allgemeine Teile {jn k.allgemeineTeile}; {folgenText k.folgen}.\n") ++
  e.balkon.elim "Balkonkraftwerk: keine Klausel.\n" (fun k =>
    s!"Balkonkraftwerk: bis {k.leistungWatt} W, allgemeine Teile {jn k.allgemeineTeile}; {folgenText k.folgen}.\n") ++
  e.klima.elim "Klimagerät: keine Klausel.\n" (fun k =>
    s!"Klimagerät: Lärmwert {k.laermHoechstwertDB.elim "keiner" (fun d => s!"{d} dB (Vertragswert)")}, allgemeine Teile {jn k.allgemeineTeile}, Schutzzone {jnU k.schutzzone}, Außenwirkung {wertungText k.aussenWirkung}; {folgenText k.folgen}.\n") ++
  s!"Verwaltung: {e.verwaltung.name}, bestellt {weg}, {laufzeit}, Kündigungsverzicht {e.verwaltung.verzichtMonate} Monate,\n" ++
  s!"  wichtiger Grund ausgeschlossen {jn e.verwaltung.wichtigerGrundAusgeschlossen}, beglaubigt: Eigentümer {jn e.verwaltung.unterschriftEigentuemerBeglaubigt}, Verwaltung {jn e.verwaltung.unterschriftVerwalterBeglaubigt},\n" ++
  s!"  Honorar {e.verwaltung.honorarEuroImJahr.elim "offen" (fun h => s!"{h} Euro je Jahr")}, nahe zum Bauträger {jn e.verwaltung.naheZumBautraeger}."

/-- Entwurf mit typischen Mängeln für die Anzeige. -/
def beispielEntwurf : Entwurf :=
  { muster with
    titel := "Wohnungseigentumsvertrag Musterstraße 1, Wien (Entwurf mit Mängeln)",
    objekte := muster.objekte.map (fun o =>
      if o.name = "Stellplatz 2" then { o with eigentuemer := "Anna Muster" }
      else if o.name = "Top 3" then { o with anteil := 75 } else o),
    sonderklauseln := [("Reparaturen macht immer die Baufirma des Bauträgers", .arbeitenOderVermittlung)],
    vermietung := some
      { musterVermietung with
        ueberbindung := false
        nutzung := { musterNutzung with wohnzone := some true, tageImJahr := some 120 } },
    balkon := some { musterBalkon with leistungWatt := 1200, folgen := ⟨false, true, false⟩ },
    klima := some { musterKlima with laermHoechstwertDB := none },
    verwaltung :=
      { musterVerwaltung with
        laufzeit := .bestimmt ⟨2027, 1, 1⟩ 120
        wichtigerGrundAusgeschlossen := true } }

#eval IO.println (formularText beispielEntwurf)
#eval IO.println (bericht "Entwurf mit Mängeln" beispielEntwurf)
#eval IO.println (bericht "Muster" muster)

-- NUR SCHNAPPSCHUSS: Ab hier steht die Ausgabe nicht auf der Webseite, sie hält nur die Zweige von `formularText` fest.
#eval IO.println ("ZUSATZ-SCHNAPPSCHUSS: " ++ formularText { muster with vermietung := none, antenne := none, balkon := none, klima := none, benuetzung := none })

end AustrianLawLean.Pruefungen.Wohnungseigentumsvertrag
