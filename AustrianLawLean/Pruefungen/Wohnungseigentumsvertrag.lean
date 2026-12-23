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
im Vertrag. `pruefe` liest den Entwurf und meldet rechtliche Mängel mit Norm und Rechtsfolge,
`hinweise` die Punkte zur Vertragsgestaltung; eine fehlende Schriftform oder Unterschrift ist ein Mangel
mit seinen Folgen darunter (`folgenDerForm`). `bericht` sagt zu den vier Zusatzklauseln, was sie bewirken
und was trotzdem nötig bleibt; `klauselText` gibt den Wortlaut der Vertragspunkte aus dem Lean-Wert aus.
Keine echten Personen und Adressen.

## Verwendete Normen

RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. WEG 2002: §§ 2 (`NOR40080349`), 3
(`NOR40138439`), 5 (`NOR40167131`), 16 (`NOR40263403`), 17 (`NOR40029901`), 19 (`NOR40080379`), 20
(`NOR40240624`), 21 (`NOR40080382`), 28 (`NOR40240616`), 32 (`NOR40240620`), 38 (`NOR40029923`), 52
(`NOR40240622`). ABGB § 364
(`NOR40045307`). BO für Wien §§ 7a, 119, 129 (`WrBO.KurzfristigeVermietung`), §§ 60, 62, 62a
(`WrBO.Querschnitt`). ElWG, Grenze der Kleinsterzeugung (`ElWG.Eigenerzeugung`).

## Rechtsprechung

* **Kurzzeitvermietung als Widmungsänderung** (OGH 30.4.2025, 5 Ob 2/25t,
  ECLI:AT:OGH0002:2025:0050OB00002.25T.0430.000): »die kurzzeitige Vermietung eines als Wohnung gewidmeten Wohnungseigentumsobjekts zu Fremdenverkehrszwecken grundsätzlich als eine nach § 16 Abs 2 WEG genehmigungspflichtige Widmungsänderung zu werten.«
  Ebenso OGH 5 Ob 43/19p, ECLI:AT:OGH0002:2020:E125097.
* **Zustimmung vorweg** (OGH 30.1.2025, 5 Ob 15/24b, ECLI:AT:OGH0002:2025:0050OB00015.24B.0130.000):
  Die Zustimmung zu einer Änderung kann vorweg erteilt werden, auch im Wohnungseigentumsvertrag; ob sie
  bestimmt genug ist, entscheidet der Einzelfall. Ein Einzelrechtsnachfolger ist jedenfalls gebunden,
  wenn ihm die Zustimmung vertraglich überbunden wurde. Ohne ausdrückliche Grenzen wird ergänzend nach den
  Grundsätzen des § 16 Abs 2 WEG ausgelegt. Vorweg-Zustimmungen können an § 38 Abs 1 WEG gemessen werden;
  die dortige hielt stand, weil sie zugunsten aller und unterschiedslos vereinbart war.
* **Klimagerät** (OGH 15.4.2008, 5 Ob 24/08b, ECLI:AT:OGH0002:2008:0050OB00024.08B.0415.000): Ein
  Außengerät kann einem wichtigen Interesse dienen; abzuwägen ist gegen Alternativen und die
  Inanspruchnahme allgemeiner Teile. Die Hürde ist hoch: Der Wunsch muss »fast an eine Notwendigkeit der
  Durchführung der Veränderung reichen«.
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
* Ob eine formlose Zustimmung aller nach § 16 Abs 2 WEG vorliegt, wenn der Vertrag nicht schriftlich oder
  nicht von allen unterschrieben ist (§ 16 Abs 2 verlangt keine Schriftform).
* Ob ein Kündigungsverzicht bei unbefristeter Bestellung in eine befristete Bestellung umgedeutet wird.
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

-- Modultabelle: §§ 3, 5, 16, 17, 19, 21, 28, 32, 38 WEG 2002, OGH 5 Ob 15/24b, 5 Ob 2/25t | `muster_ohne_mangel`, `gegenbeispiel_zehn_jahre`, `gegenbeispiel_nur_bautraeger`

set_option autoImplicit false

namespace AustrianLawLean.Pruefungen.Wohnungseigentumsvertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WEG
open AustrianLawLean.WrBO.KurzfristigeVermietung (Vermietung Erlaubnis erlaubnis genuegtDemAntrag)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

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
  /-- Höchstzahl der Tage je Kalenderjahr und Wohnung, die die Klausel nennt. -/
  tageHoechstens : Nat
  /-- Höchstzahl der Gäste, die die Klausel nennt. -/
  gaesteHoechstens : Nat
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
  /-- Höchster Durchmesser der Parabolantenne in Zentimetern, den die Klausel nennt. -/
  durchmesserCm : Nat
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
  /-- Höchstmaße des Außengeräts in Zentimetern, die die Klausel nennt. -/
  breiteCm : Nat
  hoeheCm : Nat
  tiefeCm : Nat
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
  /-- Die Zustimmungen und Pflichten der Zusatzklauseln sind jedem Rechtsnachfolger zu überbinden. -/
  ueberbindung : Bool
  verwaltung : VerwalterKlausel

/-- Ein rechtlicher Mangel des Entwurfs. -/
inductive Mangel where
  | begruendung (m : Begruendung.Mangel)
  | nichtTauglich (objekt : String)
  | mindestanteil (objekt : String)
  | stellplatz (eigentuemer : String)
  /-- Alle nicht Hauptverantwortlichen zusammen erhalten mehr zusätzliche Plätze, als überzählig sind. -/
  | stellplaetzeZusammen (mehr ueber : Nat)
  | benuetzungsregelung
  | klausel38 (klausel : String)
  | bauordnungVerbietet
  | verzichtBeiUnbefristet (monate : Nat)
  | wichtigerGrundAusgeschlossen
  | ersichtlichmachungNicht
  deriving DecidableEq, Repr

/-- Ein Hinweis zur Vertragsgestaltung, kein rechtlicher Mangel. -/
inductive Hinweis where
  | ueberbindungFehlt
  | balkonUeberGrenze (watt : Nat)
  | klimaOhneMassstab
  | erhaltungFehlt (klausel : String)
  | mehrkostenFehlt (klausel : String)
  | rueckbauFehlt (klausel : String)
  | verwaltungNichtImVertrag
  | verwalterLaufzeit (monate : Nat)
  deriving DecidableEq, Repr

/-- Eine Folge der fehlenden Schriftform oder Unterschrift: Sie steht unter diesem Mangel, nicht für sich. -/
inductive Folge where
  | benuetzungsregelung
  | kostenschluessel
  | zustimmung (klausel : String)
  | verwaltung
  | ersichtlichmachung
  deriving DecidableEq, Repr

/-- Alle Miteigentümer haben unterschrieben. -/
def alleUnterzeichnet (e : Entwurf) : Bool := e.miteigentuemer.all (e.unterzeichnet.contains ·)

/-- Die Zustimmung aller, die die Klausel vorweg trägt. § 16 Abs 2 WEG verlangt keine Schriftform: Trägt der
    Vertrag sie nicht, ist offen, ob formlos zugestimmt wurde. -/
def zustimmungImVertrag (e : Entwurf) : Wertung := if e.schriftlich && alleUnterzeichnet e then .ja else .offen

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

/-- Zusätzliche Stellplätze aller außer dem Hauptverantwortlichen zusammen (§ 5 Abs 2 Satz 2); gezählt nur,
    wenn jede Person für sich zulässig ist. -/
def mehrplaetze (e : Entwurf) : Nat :=
  (e.miteigentuemer.filter (fun w => !(e.hauptverantwortlich && w == e.bautraeger))).foldl
    (fun s w => s + (anzahl e (· == .stellplatz) w - anzahl e (· != .stellplatz) w)) 0

/-- Stellplatzmängel: zuerst je Person; passt jede für sich, aber nicht alle zusammen, einmal der Vertrag. -/
def stellplatzMaengel (e : Entwurf) : List Mangel :=
  let einzeln := (e.miteigentuemer.filter (!stellplatzZulaessig e ·)).map Mangel.stellplatz
  if einzeln.isEmpty && decide (ueberzaehlig e < mehrplaetze e) then
    [.stellplaetzeZusammen (mehrplaetze e) (ueberzaehlig e)]
  else einzeln

/-- Mängel an Objekten: Tauglichkeit, Mindestanteil (§ 2 Abs 9), Stellplätze. -/
def objektMaengel (e : Entwurf) : List Mangel :=
  e.objekte.filterMap (fun o => if o.tauglich = .nein then some (.nichtTauglich o.name) else none) ++
  e.objekte.filterMap (fun o => if Begruendung.istMindestanteil o.anteil e.nenner o.nutzwert (nutzwertSumme e)
    then none else some (.mindestanteil o.name)) ++
  stellplatzMaengel e

/-- Mängel an Benützungsregelung und Sonderklauseln. Die Form der Benützungsregelung und des Kostenschlüssels
    steht in `folgenDerForm`; hier bleibt, was an ihr auch in gehöriger Form fehlt. -/
def klauselMaengel (e : Entwurf) : List Mangel :=
  (match e.benuetzung with
    | some g => if Benuetzungsregelung.vereinbarungWirksam true true g then [] else [.benuetzungsregelung]
    | none => []) ++
  e.sonderklauseln.filterMap (fun k =>
    if UnwirksameVereinbarungen.klausel38 k.2 false = .unwirksam then some (.klausel38 k.1) else none)

/-- Mängel der Klausel zur Vermietung: nur, was die Bauordnung ausschließt. -/
def vermietungMaengel (e : Entwurf) : List Mangel :=
  match e.vermietung with
  | none => []
  | some k => if erlaubnis k.nutzung = .ausnahmeNichtMoeglich then [.bauordnungVerbietet] else []

/-- Die Bestellung für die Ersichtlichmachung (§ 19 Satz 2). Die Urkunde ist der Vertrag selbst. -/
def bestellung (e : Entwurf) : Verwaltervertrag.Bestellung19 :=
  { Verwaltervertrag.musterBestellung with
    urkunde := e.schriftlich,
    unterschriftEigentuemerBeglaubigt := e.verwaltung.unterschriftEigentuemerBeglaubigt,
    unterschriftVerwalterBeglaubigt := e.verwaltung.unterschriftVerwalterBeglaubigt }

/-- Ob mit einer schriftlichen Urkunde auf Antrag ersichtlich gemacht würde (die Unterschriften genügen). -/
def beglaubigungGenuegt (e : Entwurf) : Bool :=
  decide (Verwaltervertrag.ersichtlichmachung { bestellung e with urkunde := true } = .aufAntrag)

/-- Mängel der Verwalterklauseln (§§ 19, 21). -/
def verwalterMaengel (e : Entwurf) : List Mangel :=
  let v := e.verwaltung
  (match v.laufzeit with
    | .bestimmt .. => []
    | .unbestimmt => if 0 < v.verzichtMonate then [.verzichtBeiUnbefristet v.verzichtMonate] else []) ++
  (if v.wichtigerGrundAusgeschlossen then [.wichtigerGrundAusgeschlossen] else []) ++
  (if beglaubigungGenuegt e then [] else [.ersichtlichmachungNicht])

/-- Alle rechtlichen Mängel des Entwurfs, in der Reihenfolge der Abschnitte. -/
def pruefe (e : Entwurf) : List Mangel :=
  (Begruendung.maengel (vorhaben e)).map .begruendung ++ objektMaengel e ++ klauselMaengel e ++
    vermietungMaengel e ++ verwalterMaengel e

/-- Die Bezeichnungen der vorhandenen Zusatzklauseln. -/
def zusatzklauseln (e : Entwurf) : List String :=
  (if e.vermietung.isSome then ["Kurzzeitvermietung"] else []) ++
  (if e.antenne.isSome then ["Satellitenantenne"] else []) ++
  (if e.balkon.isSome then ["Balkonkraftwerk"] else []) ++
  (if e.klima.isSome then ["Klimagerät"] else [])

/-- Was aus der fehlenden Schriftform oder Unterschrift folgt (§§ 3, 17, 19, 32 WEG). -/
def folgenDerForm (e : Entwurf) : List Folge :=
  if e.schriftlich && alleUnterzeichnet e then [] else
    (match e.benuetzung with
      | some g => if Benuetzungsregelung.vereinbarungWirksam true true g then [.benuetzungsregelung] else []
      | none => []) ++
    (if e.kostenGrundlage = .alleVereinbart then [.kostenschluessel] else []) ++
    (zusatzklauseln e).map .zustimmung ++
    (if !alleUnterzeichnet e && decide (e.verwaltung.bestelltDurch = .vertragAllerMiteigentuemer)
      then [.verwaltung] else []) ++
    (if !e.schriftlich && beglaubigungGenuegt e then [.ersichtlichmachung] else [])

/-- Fehlende Klauselpunkte bei einer Anlage an allgemeinen Teilen. -/
def folgenHinweise (klausel : String) (allgemeineTeile : Bool) (f : Folgen) : List Hinweis :=
  if allgemeineTeile then
    (if f.erhaltung then [] else [.erhaltungFehlt klausel]) ++
    (if f.mehrkosten then [] else [.mehrkostenFehlt klausel]) ++
    (if f.rueckbau then [] else [.rueckbauFehlt klausel])
  else []

/-- Alle Hinweise zur Gestaltung. -/
def hinweise (e : Entwurf) : List Hinweis :=
  (if !e.ueberbindung && !(zusatzklauseln e).isEmpty then [.ueberbindungFehlt] else []) ++
  e.antenne.elim [] (fun k => folgenHinweise "Satellitenantenne" k.allgemeineTeile k.folgen) ++
  e.balkon.elim [] (fun k =>
    (if ElWG.Eigenerzeugung.istKleinsterzeugung k.leistungWatt then [] else [.balkonUeberGrenze k.leistungWatt]) ++
    folgenHinweise "Balkonkraftwerk" k.allgemeineTeile k.folgen) ++
  e.klima.elim [] (fun k =>
    (if k.laermHoechstwertDB.isSome then [] else [.klimaOhneMassstab]) ++
    folgenHinweise "Klimagerät" k.allgemeineTeile k.folgen) ++
  (if e.verwaltung.bestelltDurch = .vertragAllerMiteigentuemer then [] else [.verwaltungNichtImVertrag]) ++
  (match e.verwaltung.laufzeit with
    | .bestimmt _ monate => if 36 < monate then [.verwalterLaufzeit monate] else []
    | .unbestimmt => [])

/-! ## Ende der Verwaltung (§ 21) -/

/-- Der letzte Tag der Vertragszeit, wenn `beginn` der erste Vertragstag ist (Lesart wie in
    `Verwaltervertrag.letzterTagDerDreiJahre`). -/
def vertragsEnde (beginn : Datum) (monate : Nat) : Datum :=
  let j := Datum.plusMonate beginn monate
  if j.tag = beginn.tag then Datum.vortag j else j

/-- Der späteste Zugang, bei dem die Frist sicher gewahrt ist (fällt ihr letzter Tag auf einen freien Tag,
    ist dieser selbst offen, § 21 Abs 1 und 2). -/
def sichererZugang (periodenEnde : Datum) : Datum :=
  let t := Datum.toTag (Verwaltervertrag.letzterZugang periodenEnde)
  ((List.range 7).map (fun n => Datum.ofTag (t - n))).find?
      (fun z => Verwaltervertrag.fristEingehalten argKalender z periodenEnde == .ja)
    |>.getD (Verwaltervertrag.letzterZugang periodenEnde)

/-- Das erste Ende einer Abrechnungsperiode (Kalenderjahr) **vor** dem Vertragsende, zu dem nach
    `Verwaltervertrag.ordentlicheKuendigung` wirksam gekündigt werden kann. -/
def fruehestesEnde (b : Verwaltervertrag.Dreijahresbezug) (beginn : Datum) (monate : Nat) : Option Datum :=
  ((List.range 6).map (fun n => (⟨beginn.jahr + n, 12, 31⟩ : Datum))).find? (fun p =>
    Datum.lt p (vertragsEnde beginn monate) &&
    Verwaltervertrag.ordentlicheKuendigung argKalender b (.bestimmt beginn monate) (sichererZugang p) p
      == .wirksam)

/-- Wie die Verwaltung ordentlich endet. -/
inductive VertragsEnde where
  /-- Unbefristet: kündbar zum Ende jeder Abrechnungsperiode (§ 21 Abs 1). -/
  | unbestimmt
  /-- Bis drei Jahre befristet: keine ordentliche Kündigung, der Vertrag endet durch Zeitablauf. -/
  | zeitablauf (ende : Datum)
  /-- Mehr als drei Jahre befristet: die frühesten Kündigungstermine vor dem Ende, für beide Lesarten
      des § 21 Abs 2. -/
  | ueberDreiJahre (ende : Datum) (wirkung erklaerung : Option Datum)
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2: Die Fallunterscheidung kommt aus `Verwaltervertrag.ordentlicheKuendigung`, das für
    befristete Verträge bis drei Jahre `nichtGeregelt` antwortet. -/
def verwaltungsEnde : Verwaltervertrag.Laufzeit → VertragsEnde
  | .unbestimmt => .unbestimmt
  | .bestimmt beginn monate =>
    -- `nichtGeregelt` hängt nur an der Dauer; Zugang und Periodenende sind hier beliebig.
    if Verwaltervertrag.ordentlicheKuendigung argKalender .wirkung (.bestimmt beginn monate) beginn beginn
        = .nichtGeregelt then .zeitablauf (vertragsEnde beginn monate)
    else .ueberDreiJahre (vertragsEnde beginn monate) (fruehestesEnde .wirkung beginn monate)
      (fruehestesEnde .erklaerung beginn monate)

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
def musterVermietung : VermietungsKlausel := ⟨90, 4, .offen, musterNutzung⟩

/-- Muster: Antennenklausel (kein Anschluss möglich, Fassade). -/
def musterAntenne : AntennenKlausel := ⟨true, .offen, 60, true, alleFolgen⟩

/-- Muster: Balkonkraftwerk bis 800 W. -/
def musterBalkon : BalkonKlausel := ⟨800, true, alleFolgen⟩

/-- Muster: Klimagerät mit Vertragswert 45 dB, keine Schutzzone. -/
def musterKlima : KlimaKlausel := ⟨some 45, 80, 60, 35, true, some false, .offen, alleFolgen⟩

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
    klima := some musterKlima, ueberbindung := true, verwaltung := musterVerwaltung }

/-- Das Muster mit drei weiteren Stellplätzen, die dem Eigentümer `a`, `b` und `c` gehören: fünf
    Stellplätze bei vier Wohnungen und Geschäftsräumen, also einer überzählig. -/
def mitStellplaetzen (a b c : String) : Entwurf :=
  { muster with
    nenner := 310
    objekte := muster.objekte ++ [objekt "Stellplatz 3" .stellplatz 10 a, objekt "Stellplatz 4" .stellplatz 10 b,
      objekt "Stellplatz 5" .stellplatz 10 c] }

/-- Das Muster hat keinen Mangel und keinen Hinweis. -/
theorem muster_ohne_mangel : pruefe muster = [] ∧ hinweise muster = [] ∧ folgenDerForm muster = [] := by decide

/-- Die zusätzlichen Plätze zählen ohne die des Hauptverantwortlichen. -/
theorem mehrplaetze_beispiele :
    mehrplaetze (mitStellplaetzen "Anna Muster" "Ben Beispiel" "Muster-Bauträger GmbH") = 2 ∧
    mehrplaetze (mitStellplaetzen "Muster-Bauträger GmbH" "Muster-Bauträger GmbH" "Muster-Bauträger GmbH") = 0 := by
  decide

/-- § 21: Bis 36 Monate endet der Vertrag durch Zeitablauf, ohne ordentliche Kündigung. Ab 37 Monaten gibt es
    Kündigungstermine nur, soweit sie vor dem Vertragsende liegen. -/
theorem verwaltung_ende_beispiele :
    verwaltungsEnde (.bestimmt ⟨2027, 1, 1⟩ 36) = .zeitablauf ⟨2029, 12, 31⟩ ∧
    verwaltungsEnde (.bestimmt ⟨2027, 1, 1⟩ 37) = .ueberDreiJahre ⟨2030, 1, 31⟩ (some ⟨2029, 12, 31⟩) none ∧
    verwaltungsEnde (.bestimmt ⟨2027, 1, 1⟩ 60)
      = .ueberDreiJahre ⟨2031, 12, 31⟩ (some ⟨2029, 12, 31⟩) (some ⟨2030, 12, 31⟩) ∧
    verwaltungsEnde (.bestimmt ⟨2027, 1, 1⟩ 120)
      = .ueberDreiJahre ⟨2036, 12, 31⟩ (some ⟨2029, 12, 31⟩) (some ⟨2030, 12, 31⟩) ∧
    verwaltungsEnde .unbestimmt = .unbestimmt := by decide +kernel

/-- Ein Termin zum Vertragsende selbst ist keine Kündigung davor: 48 Monate, Erklärung nach drei Jahren. -/
theorem verwaltung_ende_am_vertragsende :
    verwaltungsEnde (.bestimmt ⟨2027, 1, 1⟩ 48)
      = .ueberDreiJahre ⟨2030, 12, 31⟩ (some ⟨2029, 12, 31⟩) none := by decide +kernel

/-- Muss die Erklärung nach den drei Jahren liegen: Bei Beginn am 1. September 2027 reicht die Kündigung
    zum Ende 2030, bei Beginn am 1. Oktober 2027 erst die zum Ende 2031. -/
theorem fruehestes_ende_grenze :
    fruehestesEnde .erklaerung ⟨2027, 9, 1⟩ 60 = some ⟨2030, 12, 31⟩ ∧
    fruehestesEnde .erklaerung ⟨2027, 10, 1⟩ 60 = some ⟨2031, 12, 31⟩ := by decide +kernel

/-- Zehn Jahre fest: kein Mangel, aber ein Hinweis auf die Kündigung nach drei Jahren (§ 21 Abs 2, Abs 5). -/
theorem gegenbeispiel_zehn_jahre :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .bestimmt ⟨2027, 1, 1⟩ 120 } } = [] ∧
    hinweise { muster with verwaltung := { musterVerwaltung with laufzeit := .bestimmt ⟨2027, 1, 1⟩ 120 } }
      = [.verwalterLaufzeit 120] := by decide

/-- Grenze: 36 Monate ohne Hinweis, 37 mit. -/
theorem laufzeit_grenze :
    hinweise { muster with verwaltung := { musterVerwaltung with laufzeit := .bestimmt ⟨2027, 1, 1⟩ 37 } }
      = [.verwalterLaufzeit 37] := by decide

/-- Unbefristet, aber fünf Jahre Kündigungsverzicht: weicht von § 21 Abs 1 ab. -/
theorem gegenbeispiel_verzicht :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .unbestimmt, verzichtMonate := 60 } }
      = [.verzichtBeiUnbefristet 60] ∧
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .unbestimmt } } = [] := by decide

/-- Schon ein Monat Verzicht weicht von § 21 Abs 1 ab. -/
theorem verzicht_grenze :
    pruefe { muster with verwaltung := { musterVerwaltung with laufzeit := .unbestimmt, verzichtMonate := 1 } }
      = [.verzichtBeiUnbefristet 1] := by decide

/-- Auch nicht aus wichtigem Grund kündbar. -/
theorem gegenbeispiel_wichtiger_grund :
    pruefe { muster with verwaltung := { musterVerwaltung with wichtigerGrundAusgeschlossen := true } }
      = [.wichtigerGrundAusgeschlossen] := by decide

/-- Bestellung nur durch den Bauträger oder vor dem ersten Verkauf: ein Hinweis, kein Mangel (§§ 19, 28). -/
theorem gegenbeispiel_nur_bautraeger :
    pruefe { muster with verwaltung := { musterVerwaltung with bestelltDurch := .nurBautraeger } } = [] ∧
    hinweise { muster with verwaltung := { musterVerwaltung with bestelltDurch := .nurBautraeger } }
      = [.verwaltungNichtImVertrag] ∧
    hinweise { muster with verwaltung := { musterVerwaltung with bestelltDurch := .vorErstemVerkauf } }
      = [.verwaltungNichtImVertrag] := by decide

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

/-- Eine fehlende Unterschrift ist ein Mangel; alles Weitere sind seine Folgen. -/
theorem gegenbeispiel_ohne_zustimmung_aller :
    pruefe { muster with unterzeichnet := ["Muster-Bauträger GmbH", "Anna Muster", "Clara Probe"] }
      = [.begruendung .vertragUnvollstaendig] ∧
    folgenDerForm { muster with unterzeichnet := ["Muster-Bauträger GmbH", "Anna Muster", "Clara Probe"] }
      = [.benuetzungsregelung, .zustimmung "Kurzzeitvermietung", .zustimmung "Satellitenantenne",
         .zustimmung "Balkonkraftwerk", .zustimmung "Klimagerät", .verwaltung] := by decide

/-- Nicht schriftlich: ein Mangel; die Verwaltung bleibt bestellbar, aber nicht ersichtlich zu machen. -/
theorem gegenbeispiel_nicht_schriftlich :
    pruefe { muster with schriftlich := false } = [.begruendung .vertragUnvollstaendig] ∧
    folgenDerForm { muster with schriftlich := false }
      = [.benuetzungsregelung, .zustimmung "Kurzzeitvermietung", .zustimmung "Satellitenantenne",
         .zustimmung "Balkonkraftwerk", .zustimmung "Klimagerät", .ersichtlichmachung] := by decide

/-- Ohne Schriftform ist die Zustimmung nicht „nein“, sondern offen (§ 16 Abs 2 verlangt sie nicht). -/
theorem zustimmung_ohne_schriftform_offen :
    zustimmungImVertrag { muster with schriftlich := false } = .offen ∧
    zustimmungImVertrag muster = .ja := by decide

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

/-- Ein vereinbarter Schlüssel ohne die Unterschrift aller ist eine Folge der fehlenden Unterschrift. -/
theorem gegenbeispiel_schluessel :
    pruefe { muster with kostenGrundlage := .alleVereinbart } = [] ∧
    folgenDerForm { muster with kostenGrundlage := .alleVereinbart } = [] ∧
    (folgenDerForm { muster with kostenGrundlage := .alleVereinbart, unterzeichnet := ["Anna Muster"] }).contains
      .kostenschluessel = true ∧
    (folgenDerForm { muster with kostenGrundlage := .alleVereinbart, schriftlich := false }).contains
      .kostenschluessel = true := by decide

/-- Eine Benützungsregelung an zwingend allgemeinen Teilen. -/
theorem gegenbeispiel_benuetzung :
    pruefe { muster with benuetzung := some .zwingendAllgemein } = [.benuetzungsregelung] := by decide

/-- Zusatzklauseln ohne Überbindungspflicht. -/
theorem gegenbeispiel_ueberbindung :
    hinweise { muster with ueberbindung := false } = [.ueberbindungFehlt] ∧
    hinweise { muster with
      ueberbindung := false, vermietung := none, antenne := none, balkon := none, klima := none } = [] := by
  decide

/-- Klausel in einer Wohnzone: über 90 Tage verbietet die Bauordnung die Nutzung; bei 60 Tagen ist offen,
    ob lit b dort gilt, und der Prüfer meldet keinen Mangel. -/
theorem gegenbeispiel_wohnzone :
    pruefe { muster with vermietung := some { musterVermietung with
      nutzung := { musterNutzung with wohnzone := some true, tageImJahr := some 120 } } }
      = [.bauordnungVerbietet] ∧
    pruefe { muster with vermietung := some { musterVermietung with
      nutzung := { musterNutzung with wohnzone := some true } } } = [] := by decide

/-- Balkonkraftwerk mit 1 200 W; Grenze 800 W und 801 W. Kein Mangel: Alle können mehr zustimmen. -/
theorem gegenbeispiel_balkon :
    pruefe { muster with balkon := some { musterBalkon with leistungWatt := 1200 } } = [] ∧
    hinweise { muster with balkon := some { musterBalkon with leistungWatt := 1200 } }
      = [.balkonUeberGrenze 1200] ∧
    hinweise { muster with balkon := some { musterBalkon with leistungWatt := 801 } }
      = [.balkonUeberGrenze 801] := by decide

/-- Klimagerät ohne Lärmmaßstab. -/
theorem gegenbeispiel_laermmassstab :
    hinweise { muster with klima := some { musterKlima with laermHoechstwertDB := none } }
      = [.klimaOhneMassstab] := by decide

/-- Erhaltung, Mehrkosten und Rückbau fehlen: nur, wenn allgemeine Teile berührt sind. -/
theorem gegenbeispiel_folgen :
    hinweise { muster with antenne := some { musterAntenne with folgen := ⟨false, false, false⟩ } }
      = [.erhaltungFehlt "Satellitenantenne", .mehrkostenFehlt "Satellitenantenne",
         .rueckbauFehlt "Satellitenantenne"] ∧
    hinweise { muster with antenne := some { musterAntenne with allgemeineTeile := false, folgen := ⟨false, false, false⟩ } }
      = [] := by decide

/-- Ohne die vier Klauseln bleibt das Muster mangelfrei. -/
theorem ohne_zusatzklauseln :
    pruefe { muster with vermietung := none, antenne := none, balkon := none, klima := none } = [] := by decide

/-- Die Klimabewilligung: in der Schutzzone mit Außenwirkung ja, außerhalb nein, unbekannt offen. -/
theorem klima_bewilligung_beispiele :
    klimaBewilligung { musterKlima with schutzzone := some true, aussenWirkung := .ja } = .ja ∧
    klimaBewilligung musterKlima = .nein ∧
    klimaBewilligung { musterKlima with schutzzone := none, aussenWirkung := .ja } = .offen := by decide

/-- Ein überzähliger Stellplatz: Eine Eigentümerin mit einer Wohnung darf zwei haben, nicht drei. -/
theorem stellplatz_ueberzaehlig_grenze :
    pruefe (mitStellplaetzen "Anna Muster" "Muster-Bauträger GmbH" "Muster-Bauträger GmbH") = [] ∧
    pruefe (mitStellplaetzen "Anna Muster" "Anna Muster" "Muster-Bauträger GmbH")
      = [.stellplatz "Anna Muster"] := by decide

/-- Zwei Eigentümer mit je zwei Plätzen, aber nur ein überzähliger: Jeder für sich passt, zusammen nicht. -/
theorem stellplatz_zusammen :
    pruefe (mitStellplaetzen "Anna Muster" "Ben Beispiel" "Muster-Bauträger GmbH")
      = [.stellplaetzeZusammen 2 1] := by decide

/-! ## Bericht -/

/-- Überschrift, Norm und Rechtsfolge eines Mangels. -/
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
      "In den ersten drei Jahren erwirbt nur, wer eine Wohnung oder einen Geschäftsraum im Haus hat; mehr Plätze als solche nur, soweit Plätze überzählig sind.")
  | .stellplaetzeZusammen m u => (s!"Der Vertrag verteilt {m} zusätzliche Stellplätze, überzählig sind nur {u}.",
      "§ 5 Abs 2 WEG (NOR40167131)",
      "Zusätzliche Plätze gibt es in den ersten drei Jahren nur, soweit mehr Plätze als Wohnungen und Geschäftsräume da sind. So lässt sich der Vertrag nicht durchführen.")
  | .benuetzungsregelung => ("Die Benützungsregelung betrifft einen Teil, über den sie nicht geschlossen werden kann.",
      "§ 17 WEG (NOR40029901)", "Geregelt werden können nur verfügbare allgemeine Teile und künftig verfügbare Objekte.")
  | .klausel38 k => (s!"Unwirksame Sonderklausel: {k}.", "§ 38 Abs 1 WEG (NOR40029923)",
      "Diese Klausel ist unwirksam; der übrige Vertrag wird dadurch nicht automatisch unwirksam.")
  | .bauordnungVerbietet => ("Die geplante Vermietung ist nach der Bauordnung nicht erlaubt.",
      "§ 129 Abs 1a BO für Wien (LWI40017756)",
      "Die Klausel ändert daran nichts; eine Ausnahmebewilligung ist nicht möglich. Vorbehalt: nicht geprüft sind Ausnahmen von der Wohnzone (§ 7a Abs 5) und ob eine nicht gewerbliche Vermietung übliche Wohnnutzung ist (§ 119 Abs 2a lit a).")
  | .verzichtBeiUnbefristet m => (s!"Unbefristet, aber {m} Monate Kündigungsverzicht.", "§ 21 Abs 1 und 5 WEG (NOR40080382)",
      "Der Verzicht weicht vom Wortlaut des Abs 1 ab und bindet nach Abs 5 nicht (Lesart; Rechtsprechung dazu nicht gefunden).")
  | .wichtigerGrundAusgeschlossen => ("Die Kündigung aus wichtigem Grund ist ausgeschlossen.", "§ 21 Abs 3 und 5 WEG (NOR40080382)",
      "Der Ausschluss bindet nicht; auch das Gericht kann bei grober Pflichtverletzung auflösen.")
  | .ersichtlichmachungNicht => ("Die Verwaltung kann nicht ersichtlich gemacht werden.", "§ 19 Satz 2 WEG (NOR40080379)",
      "Es fehlen die beglaubigten Unterschriften eines Eigentümers und der Verwaltung.")

/-- Überschrift, Norm und Rat eines Hinweises. -/
def hinweisText : Hinweis → String × String × String
  | .ueberbindungFehlt => ("Die Zusatzklauseln verpflichten nicht zur Überbindung.", "OGH 5 Ob 15/24b, 5 Ob 25/24y",
      "Ob ein neuer Eigentümer gebunden ist, ist ohne Überbindung offen.")
  | .balkonUeberGrenze w => (s!"Das Balkonkraftwerk darf laut Klausel {w} W haben.", "§ 16 Abs 2 und 5 WEG (NOR40263403), ElWG",
      "Alle können vorweg auch mehr zustimmen. Über 800 W ist es aber keine Kleinsterzeugungsanlage: Dann gilt keine Zustimmungsfiktion (Abs 5); für die Photovoltaik am Balkon oder an der Terrasse zur Versorgung des Objekts bleibt die Erleichterung des Abs 2 Z 2, aber nur, wenn der Anschluss an eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist.")
  | .klimaOhneMassstab => ("Die Klimaklausel nennt keinen Lärmmaßstab.", "§ 364 Abs 2 ABGB (NOR40045307)",
      "Die Klausel ist deshalb nicht unwirksam; es gilt nur der Maßstab des Gesetzes, und der ist eine Wertung.")
  | .erhaltungFehlt k => (s!"{k}: Die Klausel sagt nichts zur Erhaltung.", "§ 16 Abs 6 und 7 WEG (NOR40263403)",
      "Nach Abs 7 wartet und erhält der Eigentümer sein Objekt und die dafür bestimmten Einrichtungen auf eigene Kosten so, dass anderen kein Nachteil erwächst. Sitzt die Anlage an allgemeinen Teilen, ist die Zuordnung offen; die Klausel sollte sie regeln.")
  | .mehrkostenFehlt k => (s!"{k}: Die Klausel nennt die Mehrkosten nicht.", "§ 16 Abs 6 WEG (NOR40263403)",
      "Die Mehrkosten der Erhaltung allgemeiner Teile trägt schon nach dem Gesetz, wer geändert hat; die Klausel kann es klarstellen.")
  | .rueckbauFehlt k => (s!"{k}: Die Klausel regelt den Rückbau nicht.", "Vertragsgestaltung",
      "Wer die Anlage am Ende entfernt und den früheren Zustand herstellt, sollte im Vertrag stehen.")
  | .verwaltungNichtImVertrag => ("Die Verwaltung ist im Vertrag nicht von allen Miteigentümern bestellt.",
      "§§ 19, 28 Abs 1 Z 5 WEG (NOR40080379, NOR40240616), RS0013769",
      "Ob ein Mehrheitsbeschluss oder eine Bestellung durch den damaligen Alleineigentümer vorliegt, prüft das Muster nicht.")
  | .verwalterLaufzeit m => (s!"Die Verwaltung ist für {m} Monate befristet.", "§ 21 Abs 2 und 5 WEG (NOR40080382)",
      "Nach drei Jahren können Gemeinschaft und Verwaltung trotzdem ohne Angabe von Gründen kündigen.")

/-- Eine Folge der fehlenden Form in Worten. -/
def folgeText : Folge → String
  | .benuetzungsregelung => "Die Benützungsregelung ist nicht wirksam: § 17 WEG verlangt die schriftliche Vereinbarung aller."
  | .kostenschluessel => "Der abweichende Kostenschlüssel gilt nicht (§ 32 Abs 2 WEG); es bleibt beim gesetzlichen."
  | .zustimmung k => s!"{k}: Dieser Vertrag belegt die Zustimmung aller nicht; § 16 Abs 2 WEG verlangt keine Schriftform, ob formlos zugestimmt wurde, ist offen."
  | .verwaltung => "Die Verwaltung ist im Vertrag nicht von allen bestellt; ob ein Mehrheitsbeschluss (§ 28 Abs 1 Z 5 WEG) sie trägt, ist nicht geprüft."
  | .ersichtlichmachung => "Ohne schriftliche Urkunde wird die Verwaltung nicht im Grundbuch ersichtlich gemacht (§ 19 Satz 2 WEG)."

/-- Ein Mangel als Block; unter der fehlenden Form stehen ihre Folgen. -/
def mangelBlock (folgen : List Folge) (i : Nat) (m : Mangel) : String :=
  let (t, norm, folge) := mangelText m
  let dazu := if m = .begruendung .vertragUnvollstaendig && !folgen.isEmpty then
    "    Folgen derselben Ursache:\n" ++ String.join (folgen.map (fun f => s!"      - {folgeText f}\n"))
  else ""
  s!"[{i}] {t}\n    Norm: {norm}\n    Rechtsfolge: {folge}\n" ++ dazu

/-- Ein Hinweis als Block. -/
def hinweisBlock (i : Nat) (h : Hinweis) : String :=
  let (t, norm, rat) := hinweisText h
  s!"[H{i}] {t}\n    Norm: {norm}\n    Hinweis: {rat}\n"

/-- Eine Wertung in Worten. -/
def wertungText : Wertung → String
  | .ja => "ja"
  | .nein => "nein"
  | .offen => "offen"

/-- Die Antwort der Bauordnung in Worten. -/
def erlaubnisText : Erlaubnis → String
  | .ohneBewilligung => "erlaubt ohne Bewilligung (Vermietung bis 90 Tage, § 119 Abs 2a lit b BO für Wien)"
  | .nurMitAusnahmebewilligung => "nur mit Ausnahmebewilligung (§ 129 Abs 1a BO für Wien)"
  | .ausnahmeNichtMoeglich => "nicht erlaubt, eine Ausnahmebewilligung ist nicht möglich"
  | .nichtEntschieden => "nicht entschieden"

/-- Was zum Antrag auf Ausnahmebewilligung zu sagen ist, je nach Antwort der Bauordnung. -/
def antragText (r : Erlaubnis) : String :=
  let klausel := if genuegtDemAntrag .nurImWohnungseigentumsvertrag then "Die Klausel genügt dafür."
    else "Die Klausel im Vertrag genügt dafür nicht\n   (VwGH Ra 2025/05/0007): Alle Miteigentümer müssen dem konkreten Vorhaben eigens schriftlich zustimmen."
  let lita := "Nicht geprüft ist, ob eine nicht gewerbliche Vermietung übliche Wohnnutzung ist (§ 119 Abs 2a lit a)."
  match r with
  | .ohneBewilligung => "Ein Antrag ist für diese Nutzung nicht nötig. Über 90 Tage oder ohne eine der Bedingungen wäre er es."
  | .nurMitAusnahmebewilligung =>
    s!"Die Bewilligung gilt höchstens fünf Jahre; dem Antrag liegt die schriftliche Zustimmung aller bei.\n   {klausel}\n   {lita}"
  | .ausnahmeNichtMoeglich =>
    s!"Ein Antrag hätte keinen Erfolg. {lita}\n   Auch Ausnahmen von der Wohnzone (§ 7a Abs 5) sind nicht geprüft."
  | .nichtEntschieden => s!"Ist eine Ausnahmebewilligung nötig: {klausel}"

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
  let r := erlaubnis k.nutzung
  "A) Kurzfristige Vermietung (auch privat)\n" ++
  "   Ohne Klausel: Alle anderen Wohnungseigentümer müssen zustimmen, denn die Vermietung an Touristen ist\n" ++
  "   grundsätzlich eine Widmungsänderung (OGH 5 Ob 2/25t). Das Gericht kann eine Zustimmung unter\n" ++
  "   Voraussetzungen ersetzen (§ 16 Abs 2, § 52 Abs 1 Z 2 WEG).\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (zustimmungImVertrag e)}; ob die Klausel bestimmt genug ist: {wertungText k.bestimmtGenug}.\n" ++
  s!"   Bauordnung für die geplante Nutzung: {erlaubnisText r}.\n" ++
  s!"   {antragText r}\n" ++
  "   Die Klausel erlaubt nichts, was die Bauordnung verbietet.\n" ++
  "   Bleibt nötig: Ab 1. Jänner 2027 Registrierung im Wiener Register für Kurzzeitvermietungen\n" ++
  "   (LGBl. für Wien Nr. 40/2026). Ortstaxe und Gewerberecht sind nicht geprüft.\n"

/-- Abschnitt zur Antenne. -/
def antennenBericht (e : Entwurf) (k : AntennenKlausel) : String :=
  "B) Satellitenantenne\n" ++
  s!"   Ohne Klausel, wenn andere beeinträchtigt sein können: {zustimmungText (antenneOhneKlausel k)}\n" ++
  "   (§ 16 Abs 2, § 52 Abs 1 Z 2 WEG); keine Zustimmungsfiktion.\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (zustimmungImVertrag e)}.\n" ++
  "   Bleibt nötig: Andere dürfen nicht geschädigt werden. Ohne Baubewilligung und Anzeige sind Antennen nur\n" ++
  "   außerhalb von Schutzzonen, Gebieten mit Bausperre und Grünland-Schutzgebiet frei (§ 62a Abs 1 Z 24 BO für Wien).\n"

/-- Abschnitt zum Balkonkraftwerk. -/
def balkonBericht (e : Entwurf) (k : BalkonKlausel) : String :=
  "C) Balkonkraftwerk (steckerfertig)\n" ++
  s!"   Ohne Klausel: {if Aenderung.fiktionsfaehig .pvSteckerfertig && ElWG.Eigenerzeugung.istKleinsterzeugung k.leistungWatt then
    "Verständigung aller und Schweigen über zwei Monate können die Zustimmung ersetzen (§ 16 Abs 5 WEG)"
    else "keine Zustimmungsfiktion; die Zustimmung aller ist einzuholen, das Gericht kann sie unter Voraussetzungen ersetzen (§ 16 Abs 2 WEG)"}.\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (zustimmungImVertrag e)}, bis {k.leistungWatt} W.\n" ++
  s!"   Steckerfertige Anlage bis 800 W (Kleinsterzeugungsanlage): {if ElWG.Eigenerzeugung.istKleinsterzeugung k.leistungWatt then "ja" else "nein"}.\n" ++
  "   Bleibt nötig: Elektrorecht und Netzanschluss (nicht geprüft); in Schutzzonen auch die Bauordnung.\n"

/-- Abschnitt zum Klimagerät. -/
def klimaBericht (e : Entwurf) (k : KlimaKlausel) : String :=
  "D) Klimagerät (Außengerät)\n" ++
  "   Ohne Klausel: Zustimmung aller, wenn andere beeinträchtigt sein können; keine Zustimmungsfiktion. Das\n" ++
  "   Gericht kann sie ersetzen (§ 16 Abs 2, § 52 Abs 1 Z 2 WEG); ein wichtiges Interesse ist möglich, die\n" ++
  "   Hürde aber hoch (OGH 5 Ob 24/08b).\n" ++
  s!"   Mit Klausel: Zustimmung aller vorweg: {wertungText (zustimmungImVertrag e)}.\n" ++
  s!"   Lärm: {match k.laermHoechstwertDB with
    | some d => s!"Vertragswert {d} dB; er ist keine Grenze des Gesetzes"
    | none => "kein Vertragswert"}.\n" ++
  "   § 364 Abs 2 ABGB (ortsübliches Maß, wesentliche Beeinträchtigung): offen, Einzelfall.\n" ++
  s!"   Baubewilligung (Schutzzone, § 60 Abs 1 lit e BO für Wien): {wertungText (klimaBewilligung k)}.\n" ++
  "   Bleibt nötig: Im Übrigen Bauanzeige oder Bewilligungsfreiheit nach §§ 62, 62a BO für Wien prüfen.\n"

/-- Was für alle Vorweg-Zustimmungen gilt. -/
def gemeinsamBericht (e : Entwurf) : String :=
  if (zusatzklauseln e).isEmpty then "" else
  "Für alle Vorweg-Zustimmungen (A bis D)\n" ++
  s!"   Rechtsnachfolger: {if e.ueberbindung then
    "Die Klauseln verpflichten zur Überbindung; gebunden ist, wem tatsächlich überbunden wurde"
    else "Es gibt keine Pflicht zur Überbindung; ob ein neuer Eigentümer gebunden ist, ist offen"} (OGH 5 Ob 15/24b).\n" ++
  "   § 38 Abs 1 WEG: Eine Vorweg-Zustimmung kann daran gemessen werden. In 5 Ob 15/24b hielt sie stand, weil\n" ++
  "   sie zugunsten aller und unterschiedslos galt; ob das hier reicht, ist nicht geprüft.\n"

/-- Ein Datum in Worten. -/
def datumText (d : Datum) : String :=
  let monat := match d.monat with
    | 1 => "Jänner" | 2 => "Februar" | 3 => "März" | 4 => "April" | 5 => "Mai" | 6 => "Juni"
    | 7 => "Juli" | 8 => "August" | 9 => "September" | 10 => "Oktober" | 11 => "November" | _ => "Dezember"
  s!"{d.tag}. {monat} {d.jahr}"

/-- Das ordentliche Ende der Verwaltung in Worten. -/
def endeText : VertragsEnde → String
  | .unbestimmt => "   Unbestimmte Zeit: ordentliche Kündigung mit drei Monaten Frist zum Ende jeder Abrechnungsperiode\n   (§ 21 Abs 1).\n"
  | .zeitablauf d =>
    s!"   Der Vertrag endet durch Zeitablauf am {datumText d}; vorher gibt es keine ordentliche Kündigung.\n" ++
    "   Wird er stillschweigend verlängert, gilt er als unbefristet (§ 21 Abs 6); sonst braucht es eine neue\n   Bestellung.\n"
  | .ueberDreiJahre d w k =>
    let t : Option Datum → String := fun o => o.elim "kein Termin vor dem Vertragsende" (fun x => s!"zum {datumText x}")
    s!"   Befristet bis {datumText d}. Nach drei Jahren darf ohne Angabe von Gründen gekündigt werden (§ 21 Abs 2),\n" ++
    "   frühestens (der Text lässt zwei Auslegungen zu):\n" ++
    s!"   - genügt, dass die Kündigung nach drei Jahren wirkt: {t w};\n" ++
    s!"   - darf sie erst nach drei Jahren erklärt werden: {t k}.\n"

/-- Abschnitt zur Verwaltung. -/
def verwaltungBericht (e : Entwurf) : String :=
  let v := e.verwaltung
  s!"E) Verwaltung: {v.name}\n" ++ endeText (verwaltungsEnde v.laufzeit) ++
  s!"   Honorar: {v.honorarEuroImJahr.elim "nicht vereinbart" (fun h => s!"{h} Euro je Jahr (Vertragswert)")}.\n" ++
  "   Unabhängig davon: Kündigung aus wichtigem Grund und Auflösung durch das Gericht bei grober\n" ++
  "   Pflichtverletzung (§ 21 Abs 3). Anzeigen an die Verwaltung ersetzen die Zustimmung der Eigentümer nicht.\n" ++
  (if v.naheZumBautraeger then
    "   Die Verwaltung steht dem Bauträger nahe: Bei Mängeln am Haus kann das ein Interessenkonflikt sein.\n" ++
    "   Einzelne Eigentümer können Gewährleistungsansprüche selbst verfolgen (RS0082907, RS0108157).\n" else "")

/-- Mängel, Hinweise und die Erläuterung der Klauseln. -/
def bericht (titel : String) (e : Entwurf) : String :=
  let ms := pruefe e
  let hs := hinweise e
  let folgen := folgenDerForm e
  let maengel := if ms.isEmpty then "Rechtliche Mängel: keine gefunden.\n"
    else s!"Rechtliche Mängel: {ms.length}\n" ++
      String.join (ms.zipIdx.map (fun (m, i) => mangelBlock folgen (i + 1) m))
  let gestaltung := if hs.isEmpty then "Hinweise zur Gestaltung: keine.\n"
    else s!"Hinweise zur Gestaltung: {hs.length}\n" ++ String.join (hs.zipIdx.map (fun (h, i) => hinweisBlock (i + 1) h))
  s!"PRÜFBERICHT: {titel}\n\n" ++ maengel ++ "\n" ++ gestaltung ++ "\n" ++
  e.vermietung.elim "" (vermietungBericht e) ++ e.antenne.elim "" (antennenBericht e) ++
  e.balkon.elim "" (balkonBericht e) ++ e.klima.elim "" (klimaBericht e) ++ gemeinsamBericht e ++
  verwaltungBericht e

/-! ## Wortlaut der Klauseln -/

/-- Eine Aufzählung mit „und“ vor dem letzten Glied. -/
def aufzaehlung : List String → String
  | [] => ""
  | [a] => a
  | [a, b] => s!"{a} und {b}"
  | a :: rest => s!"{a}, {aufzaehlung rest}"

/-- § A: kurzfristige Vermietung. -/
def klauselVermietung (e : Entwurf) (k : VermietungsKlausel) : String :=
  let tops := (e.objekte.filter (·.art == .wohnung)).map (·.name)
  "§ A Kurzfristige Vermietung.\n" ++
  s!"(1) Alle Miteigentümer stimmen zu, dass die Wohnungen {aufzaehlung tops} gegen Entgelt kurzfristig zu\n" ++
  "    Beherbergungszwecken, auch über Online-Plattformen, vermietet werden (Widmungsänderung nach § 16\n" ++
  "    Abs 2 WEG). Die Zustimmung gilt zugunsten aller Wohnungseigentümer in gleicher Weise.\n" ++
  s!"(2) Zulässig sind höchstens {k.tageHoechstens} Tage je Kalenderjahr und Wohnung und höchstens {k.gaesteHoechstens} Gäste, und nur,\n" ++
  "    soweit die Bauordnung für Wien das im jeweiligen Zeitpunkt erlaubt. Die Vermietenden geben ihren\n" ++
  "    Wohnsitz in der Wohnung nicht dauerhaft auf, vermieten keine andere Wohnung in Wien auf diese Weise\n" ++
  "    und entrichten die Ortstaxe.\n" ++
  "(3) An allgemeinen Teilen werden keine Schlüsselkästen, Schilder oder Geräte angebracht. Die Hausordnung\n" ++
  "    wird den Gästen überbunden.\n" ++
  "(4) Die Vermietung wird der Verwaltung vorher angezeigt; die Anzeige ersetzt keine Zustimmung oder\n" ++
  "    Bewilligung.\n" ++
  "(5) Diese Klausel ist keine Zustimmung nach § 129 Abs 1a der Bauordnung für Wien. Eine solche ist für jede\n" ++
  "    Wohnung und jeden Antrag gesondert schriftlich zu erklären; ein Anspruch darauf wird hier nicht\n" ++
  "    begründet.\n"

/-- Die Pflichten aus den Folgenpunkten einer Anlage. -/
def pflichtenText (f : Folgen) : String :=
  (if f.erhaltung then "    Der Berechtigte errichtet, wartet und erhält die Anlage auf seine Kosten.\n" else "") ++
  (if f.mehrkosten then "    Er trägt Mehrkosten der Erhaltung allgemeiner Teile (§ 16 Abs 6 WEG).\n" else "") ++
  (if f.rueckbau then "    Bei Außerbetriebnahme entfernt er sie und stellt den früheren Zustand her.\n" else "")

/-- Die Folgenpunkte aller vorhandenen Anlagenklauseln. -/
def anlagenFolgen (e : Entwurf) : List Folgen :=
  e.antenne.elim [] (fun k => [k.folgen]) ++ e.balkon.elim [] (fun k => [k.folgen]) ++
  e.klima.elim [] (fun k => [k.folgen])

/-- Stehen bei allen Anlagenklauseln dieselben Folgenpunkte? -/
def folgenGleich (e : Entwurf) : Bool :=
  match anlagenFolgen e with
  | [] => true
  | f :: rest => rest.all (· == f)

/-- Die Folgenpunkte bei der einzelnen Klausel, wenn sie sich unterscheiden. -/
def eigenePflichten (e : Entwurf) (f : Folgen) : String := if folgenGleich e then "" else pflichtenText f

/-- § B: Satellitenantenne. -/
def klauselAntenne (e : Entwurf) (k : AntennenKlausel) : String :=
  "§ B Satellitenantenne.\n" ++
  s!"    {if k.anschlussUnmoeglich then "Ist der Anschluss an eine bestehende Empfangseinrichtung nicht möglich, darf jeder Wohnungseigentümer"
    else "Jeder Wohnungseigentümer darf"} für sein\n" ++
  s!"    Objekt eine Parabolantenne bis {k.durchmesserCm} cm Durchmesser an der in Beilage 1 bezeichneten Stelle\n" ++
  "    der Fassade oder des Daches anbringen, fachgerecht befestigt, in der Farbe des Untergrunds und unter\n" ++
  "    Einhaltung der Bauvorschriften.\n" ++ eigenePflichten e k.folgen

/-- § C: Balkonkraftwerk. -/
def klauselBalkon (e : Entwurf) (k : BalkonKlausel) : String :=
  "§ C Balkonkraftwerk.\n" ++
  "    Jeder Wohnungseigentümer darf am Balkon oder an der Terrasse seiner Wohnung an der in Beilage 1\n" ++
  s!"    bezeichneten Stelle eine steckerfertige Photovoltaikanlage mit höchstens {k.leistungWatt} W Leistung zur\n" ++
  "    Versorgung der Wohnung anbringen. Elektrorecht, Netzanschluss und Bauvorschriften bleiben unberührt.\n" ++
  eigenePflichten e k.folgen

/-- § D: Klimagerät. -/
def klauselKlima (e : Entwurf) (k : KlimaKlausel) : String :=
  "§ D Klimagerät.\n" ++
  s!"    Jeder Wohnungseigentümer darf für sein Objekt ein Außengerät bis {k.breiteCm} × {k.hoeheCm} × {k.tiefeCm} cm an der in\n" ++
  "    Beilage 1 bezeichneten Stelle samt Leitungen und Kondensatableitung anbringen.\n" ++
  (match k.laermHoechstwertDB with
    | some d => s!"    Vereinbart ist ein Schalldruckpegel von höchstens {d} dB(A), gemessen am nächstgelegenen Fenster\n" ++
        "    eines fremden Aufenthaltsraums. Dieser Wert ist eine Vereinbarung; Ansprüche nach § 364 Abs 2 ABGB\n" ++
        "    bleiben unberührt.\n"
    | none => "    Ein Lärmwert ist nicht vereinbart.\n") ++
  "    Die Bauvorschriften sind einzuhalten; behördliche Anzeigen und Bewilligungen holt der Berechtigte\n" ++
  "    selbst ein.\n" ++ eigenePflichten e k.folgen

/-- Der gemeinsame Teil zu B bis D. -/
def klauselGemeinsam (e : Entwurf) : String :=
  match anlagenFolgen e with
  | [] => ""
  | f :: _ => "Zu B bis D gemeinsam.\n" ++
    "    Alle Miteigentümer stimmen diesen Änderungen vorweg zu. Andere dürfen dadurch nicht geschädigt werden.\n" ++
    (if folgenGleich e then pflichtenText f else "")

/-- Die Pflicht zur Überbindung. -/
def klauselUeberbindung (e : Entwurf) : String :=
  if e.ueberbindung && !(zusatzklauseln e).isEmpty then
    "Überbindung.\n" ++
    "    Jeder Miteigentümer überbindet die Zustimmungen und Pflichten dieser Klauseln ausdrücklich und\n" ++
    "    namentlich jedem Einzelrechtsnachfolger samt der Pflicht zur Weiterüberbindung.\n"
  else ""

/-- § E: Verwaltung. -/
def klauselVerwaltung (e : Entwurf) : String :=
  let v := e.verwaltung
  let wer := match v.bestelltDurch with
    | .vertragAllerMiteigentuemer => "Die Miteigentümer bestellen"
    | .nurBautraeger => s!"Die {e.bautraeger} bestellt"
    | .vorErstemVerkauf => s!"Die {e.bautraeger} als Alleineigentümerin bestellt"
  let dauer := match v.laufzeit with
    | .unbestimmt => "auf unbestimmte Zeit"
    | .bestimmt b m => s!"vom {datumText b} bis {datumText (vertragsEnde b m)}"
  let kuendigung := match v.laufzeit with
    | .bestimmt .. => "Eine ordentliche Kündigung ist in dieser Zeit nicht vorgesehen"
    | .unbestimmt => if v.verzichtMonate = 0 then "Die ordentliche Kündigung richtet sich nach § 21 Abs 1 WEG"
        else s!"Auf die ordentliche Kündigung wird für {v.verzichtMonate} Monate verzichtet"
  "§ E Verwaltung.\n" ++
  s!"(1) {wer} die {v.name} zur Verwalterin {dauer}.\n" ++
  s!"(2) {kuendigung}; {if v.wichtigerGrundAusgeschlossen then "die Kündigung aus wichtigem Grund ist ausgeschlossen" else "§ 21 Abs 3 WEG bleibt unberührt"}.\n" ++
  (match v.laufzeit with
    | .bestimmt .. => "(3) Wird der Vertrag nach Ablauf stillschweigend verlängert, gilt § 21 Abs 6 WEG.\n"
    | .unbestimmt => "(3) Die Abrechnungsperiode ist das Kalenderjahr.\n") ++
  s!"(4) {v.honorarEuroImJahr.elim "Ein Honorar ist nicht vereinbart." (fun h => s!"Das Honorar beträgt {h} Euro je Jahr zuzüglich der gesetzlichen Umsatzsteuer; eine Wertanpassung ist nicht vereinbart.")}\n" ++
  "(5) Die Aufgaben richten sich nach § 20 WEG.\n" ++
  (if v.naheZumBautraeger then
    s!"(6) Die Verwalterin steht der {e.bautraeger} nahe. Gewährleistungsansprüche einzelner Wohnungseigentümer\n    bleiben unberührt.\n" else "") ++
  (if v.unterschriftEigentuemerBeglaubigt && v.unterschriftVerwalterBeglaubigt then
    s!"({if v.naheZumBautraeger then 7 else 6}) Die Unterschriften eines Wohnungseigentümers und der Verwalterin werden zur Ersichtlichmachung\n    (§ 19 WEG) öffentlich beglaubigt."
  else s!"({if v.naheZumBautraeger then 7 else 6}) Eine Beglaubigung der Unterschriften zur Ersichtlichmachung ist nicht vorgesehen.")

/-- Der Wortlaut der Vertragspunkte, aus dem Lean-Wert erzeugt: so könnten die Klauseln lauten. -/
def klauselText (e : Entwurf) : String :=
  "KLAUSELTEXT (erfunden, kein Vertrag zum Verwenden)\n\n" ++
  e.vermietung.elim "" (fun k => klauselVermietung e k ++ "\n") ++
  e.antenne.elim "" (fun k => klauselAntenne e k ++ "\n") ++
  e.balkon.elim "" (fun k => klauselBalkon e k ++ "\n") ++
  e.klima.elim "" (fun k => klauselKlima e k ++ "\n") ++
  (let g := klauselGemeinsam e; if g.isEmpty then "" else g ++ "\n") ++
  (let u := klauselUeberbindung e; if u.isEmpty then "" else u ++ "\n") ++
  klauselVerwaltung e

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
    s!"Vermietungsklausel: höchstens {k.tageHoechstens} Tage und {k.gaesteHoechstens} Gäste, bestimmt genug {wertungText k.bestimmtGenug}.\n" ++
    s!"  Geplant: {nutzungText k.nutzung}.\n") ++
  e.antenne.elim "Antennenklausel: keine.\n" (fun k =>
    s!"Antennenklausel: Anschluss unmöglich {jn k.anschlussUnmoeglich}, unzumutbar {wertungText k.anschlussUnzumutbar}, bis {k.durchmesserCm} cm, allgemeine Teile {jn k.allgemeineTeile}; {folgenText k.folgen}.\n") ++
  e.balkon.elim "Balkonkraftwerk: keine Klausel.\n" (fun k =>
    s!"Balkonkraftwerk: bis {k.leistungWatt} W, allgemeine Teile {jn k.allgemeineTeile}; {folgenText k.folgen}.\n") ++
  e.klima.elim "Klimagerät: keine Klausel.\n" (fun k =>
    s!"Klimagerät: Lärmwert {k.laermHoechstwertDB.elim "keiner" (fun d => s!"{d} dB (Vertragswert)")}, bis {k.breiteCm} × {k.hoeheCm} × {k.tiefeCm} cm, allgemeine Teile {jn k.allgemeineTeile}, Schutzzone {jnU k.schutzzone}, Außenwirkung {wertungText k.aussenWirkung}; {folgenText k.folgen}.\n") ++
  s!"Überbindung an Rechtsnachfolger: {jn e.ueberbindung}.\n" ++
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
    ueberbindung := false,
    vermietung := some
      { musterVermietung with
        nutzung := { musterNutzung with wohnzone := some true, tageImJahr := some 120 } },
    balkon := some { musterBalkon with leistungWatt := 1200, folgen := ⟨false, true, false⟩ },
    klima := some { musterKlima with laermHoechstwertDB := none },
    verwaltung :=
      { musterVerwaltung with
        laufzeit := .bestimmt ⟨2027, 1, 1⟩ 120
        wichtigerGrundAusgeschlossen := true } }

#eval IO.println (formularText beispielEntwurf)
#eval IO.println (klauselText muster)
#eval IO.println (bericht "Entwurf mit Mängeln" beispielEntwurf)
#eval IO.println (bericht "Muster" muster)

-- NUR SCHNAPPSCHUSS: Ab hier steht die Ausgabe nicht auf der Webseite, sie hält nur die Zweige von `formularText` fest.
#eval IO.println ("ZUSATZ-SCHNAPPSCHUSS: " ++ formularText { muster with vermietung := none, antenne := none, balkon := none, klima := none, benuetzung := none })
#eval IO.println (klauselText beispielEntwurf)
#eval IO.println (klauselText
  { muster with
    antenne := some { musterAntenne with anschlussUnmoeglich := false },
    verwaltung := { musterVerwaltung with
      bestelltDurch := .nurBautraeger, laufzeit := .unbestimmt, verzichtMonate := 60,
      honorarEuroImJahr := none, naheZumBautraeger := false, unterschriftVerwalterBeglaubigt := false } })
#eval IO.println (bericht "Ohne Unterschrift" { muster with unterzeichnet := ["Muster-Bauträger GmbH"] })

end AustrianLawLean.Pruefungen.Wohnungseigentumsvertrag
