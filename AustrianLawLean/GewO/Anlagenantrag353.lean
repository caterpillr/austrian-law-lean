import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.AVG.Anbringen

/-!
# Gewerbeordnung: Was in den Antrag auf eine Betriebsanlage gehört (§§ 353 bis 355 GewO 1994)

Wer eine Betriebsanlage (etwa eine Werkstatt oder eine Gaststätte mit Küche) genehmigen lassen will, legt Unterlagen bei. Fehlt eine, weist die Behörde den Antrag nicht sofort ab, sondern fordert zur
Ergänzung auf (§ 13 Abs 3 AVG, ‚Mängelbehebung‘). ‚IPPC-Anlagen‘ sind große Industrieanlagen mit strengeren Vorgaben. Man kann auch verlangen, dass private Sachverständige statt Amtssachverständige beigezogen
werden, dann muss man ihre Kosten tragen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 353 (`NOR40263424`) seit 23. Juli 2024, § 353a (`NOR40152944`) seit 12. Juli 2013,
§ 353b (`NOR40194334`) seit 18. Juli 2017, § 354 (`NOR40029724`) seit 1. August 2002, § 355 (`NOR40073990`) seit 24. Jänner 2006. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 353 GewO 1994:**
  * § 353 Satz 1: „Dem Ansuchen um Genehmigung einer Betriebsanlage sind folgende Unterlagen anzuschließen:“
  * § 353 Z 1 Satz 1: „in vierfacher Ausfertigung“
  * § 353 Z 1 lit a: „eine Betriebsbeschreibung einschließlich eines Verzeichnisses der Maschinen und sonstigen Betriebseinrichtungen; das Verzeichnis hat zumindest aus Rahmenangaben von Prozess-, Leistungs- oder Emissionsdaten und von Stoffeigenschaften und -mengen (mit beispielhaft angeführten Maschinen, Geräten oder Ausstattungen sowie Gefährlichkeitsmerkmalen) zu bestehen, wobei diese Rahmenangaben jeweils den höchsten beabsichtigten Auslastungsgrad, die höchste beabsichtigte Emissionsintensität bzw. den höchsten Gefährlichkeitsgrad anzuführen haben,“
  * § 353 Z 1 lit b: „die erforderlichen Pläne und Skizzen,“
  * § 353 Z 1 lit c: „ein Abfallwirtschaftskonzept; dieses hat zu enthalten:“
  * § 353 Z 1 lit b Z 1: „Angaben über die Branchen und den Zweck der Anlage,“
  * § 353 Z 1 lit b Z 2: „eine verfahrensbezogene Darstellung des Betriebs,“
  * § 353 Z 1 lit b Z 3: „eine abfallrelevante Darstellung des Betriebs,“
  * § 353 Z 1 lit b Z 4: „organisatorische Vorkehrungen zur Einhaltung abfallwirtschaftlicher Rechtsvorschriften und“
  * § 353 Z 1 lit b Z 5: „eine Abschätzung der zukünftigen Entwicklung.“
  * § 353 Z 2: „in einfacher Ausfertigung nicht unter Z 1 fallende für die Beurteilung des Projekts und der zu erwartenden Emissionen der Anlage im Ermittlungsverfahren erforderliche technische Unterlagen und“
  * § 353 Z 3: „in einfacher Ausfertigung die zur Beurteilung des Schutzes jener Interessen erforderlichen Unterlagen, die die Behörde nach anderen Rechtsvorschriften im Verfahren zur Genehmigung der Betriebsanlage mitzuberücksichtigen hat.“
  * § 353 Schlussteil: „Werden die in Z 1 genannten Unterlagen elektronisch eingebracht, genügt der Anschluss in einfacher Ausfertigung.“
* **§ 353a GewO 1994:**
  * § 353a Abs 1 Satz 1: „Soweit nicht bereits nach § 353 erforderlich, hat der Genehmigungsantrag für eine gemäß § 77a zu genehmigende IPPC-Anlage folgende Angaben zu enthalten:“
  * § 353a Abs 1 Z 1: „die in der Betriebsanlage verwendeten oder erzeugten Stoffe und Energie;“
  * § 353a Abs 1 Z 2: „eine Beschreibung des Zustands des Betriebsanlagengeländes;“
  * § 353a Abs 1 Z 3: „einen Bericht über den Ausgangszustand (Abs. 3) in Hinblick auf eine mögliche Verschmutzung des Bodens und Grundwassers auf dem Anlagengelände, wenn in der IPPC-Anlage relevante gefährliche Stoffe (§ 71b Z 6) verwendet, erzeugt oder freigesetzt werden;“
  * § 353a Abs 1 Z 4: „die Quellen der Emissionen aus der Betriebsanlage;“
  * § 353a Abs 1 Z 5: „Art und Menge der vorhersehbaren Emissionen aus der Betriebsanlage in jedes Umweltmedium;“
  * § 353a Abs 1 Z 6: „die zu erwartenden erheblichen Auswirkungen der Emissionen auf die Umwelt;“
  * § 353a Abs 1 Z 7: „Maßnahmen zur Überwachung der Emissionen;“
  * § 353a Abs 1 Z 8: „Maßnahmen zur Vermeidung oder, sofern dies nicht möglich ist, Verminderung der Emissionen;“
  * § 353a Abs 1 Z 9: „sonstige Maßnahmen zur Erfüllung der Voraussetzungen gemäß § 77a;“
  * § 353a Abs 1 Z 10: „die wichtigsten vom Antragsteller gegebenenfalls geprüften Alternativen zu den vorgeschlagenen Technologien, Techniken und Maßnahmen in einer Übersicht;“
  * § 353a Abs 1 Z 11: „eine allgemein verständliche Zusammenfassung der vorstehenden sowie der gemäß § 353 Z 1 lit. a und lit. c erforderlichen Angaben.“
  * § 353a Abs 1 Schlussteil: „Sind Vorschriften des WRG 1959 mit anzuwenden (§ 356b Abs. 1), so hat der Genehmigungswerber schon vor dem Genehmigungsantrag dem wasserwirtschaftlichen Planungsorgan die Grundzüge des Projekts anzuzeigen.“
  * § 353a Abs 2: „Der Abs. 1 gilt sinngemäß für den Antrag um Genehmigung einer wesentlichen Änderung (§ 81a Z 1) einer IPPC-Anlage.“
  * § 353a Abs 3 Satz 1: „Der Bericht über den Ausgangszustand hat die Informationen zu enthalten, die erforderlich sind, um den Stand der Boden- und Grundwasserverschmutzung zu ermitteln, damit ein quantifizierter Vergleich mit dem Zustand bei der Auflassung der IPPC-Anlage (§ 83a) vorgenommen werden kann.“
  * § 353a Abs 3 Satz 2: „Der Bericht muss jedenfalls“
  * § 353a Abs 3 Z 1: „Informationen über die derzeitige Nutzung und, falls verfügbar, über die frühere Nutzung des Geländes, sowie“
  * § 353a Abs 3 Z 2: „falls verfügbar, bestehende Informationen über Boden- und Grundwassermessungen, die den Zustand zum Zeitpunkt der Erstellung des Berichts widerspiegeln, oder neue Boden- und Grundwassermessungen bezüglich der Möglichkeit einer Verschmutzung des Bodens und des Grundwassers durch die gefährlichen Stoffe, die durch die betreffende Anlage verwendet, erzeugt oder freigesetzt werden sollen,“
  * § 353a Abs 3 Schlussteil: „enthalten.“
* **§ 353b GewO 1994:**
  * § 353b Abs 1 Satz 1: „In Verfahren betreffend Betriebsanlagen, die auf Erlassung eines an einen Antrag des Inhabers einer Betriebsanlage gebundenen Bescheides gerichtet sind, kann der Inhaber der Betriebsanlage für bestimmte Fachgebiete die Bestellung von nichtamtlichen Sachverständigen unwiderruflich beantragen.“
  * § 353b Abs 1 Satz 2: „Der Antrag muss spätestens gleichzeitig mit dem verfahrenseinleitenden Anbringen gestellt werden und hat die genaue Bezeichnung des jeweiligen Fachgebietes, für das ein nichtamtlicher Sachverständiger bestellt werden soll, zu enthalten.“
  * § 353b Abs 1 Satz 3: „§ 13 Abs. 3 AVG ist auf Anträge, die keine genaue Bezeichnung des Fachgebietes enthalten, nicht anzuwenden.“
  * § 353b Abs 1 Satz 4: „Verspätete Anträge oder Anträge, die keine genaue Bezeichnung des Fachgebietes enthalten, sind von der Behörde unverzüglich zurückzuweisen.“
  * § 353b Abs 2 Satz 1: „Die Behörde hat dem Antragsteller innerhalb von vier Wochen ab Einlangen eines Antrages gemäß Abs. 1 oder ab Rechtskraft einer Entscheidung eines Verwaltungsgerichtes oder des Verwaltungsgerichtshofes, mit der ein Bescheid gemäß Abs. 1 letzter Satz aufgehoben worden ist, mit Verfahrensanordnung aufzutragen, dass ein von der Behörde zu bestimmender Betrag zur Deckung des mit der Aufnahme des Beweises durch nichtamtliche Sachverständige verbundenen Aufwandes vom Antragsteller innerhalb einer bestimmten angemessenen Frist vorschussweise zu erlegen ist.“
  * § 353b Abs 2 Satz 2: „Wenn der Betrag nicht vollständig innerhalb dieser Frist vom Antragsteller bei der Behörde erlegt wird, wird der gemäß Abs. 1 gestellte Antrag unwirksam.“
  * § 353b Abs 3: „Wenn ein Antrag gemäß Abs. 1 gestellt worden ist, beginnen die Fristen betreffend die Verpflichtung der Behörde zur Erlassung von Bescheiden ab Rechtskraft eines Bescheides gemäß Abs. 1 letzter Satz oder mit Ablauf der von der Behörde gemäß Abs. 2 zum Erlag eines vorschussweisen Betrages bestimmten Frist zu laufen.“
  * § 353b Abs 4: „Die Kosten für die Heranziehung eines auf Grund eines Antrages gemäß Abs. 1 beigezogenen nichtamtlichen Sachverständigen sind im vollen Umfang vom Antragsteller zu tragen.“
  * § 353b Abs 5: „Auf eine Verfahrensanordnung gemäß Abs. 2 ist § 63 Abs. 2 AVG mit der Maßgabe anzuwenden, dass sie nur hinsichtlich ihrer Höhe und nur dann anfechtbar ist, wenn der Gesamtbetrag der dem Antragsteller aufgetragenen Kostenvorschüsse 4 000 Euro übersteigt.“
* **§ 354 GewO 1994:**
  * § 354 Satz 1: „Wenn sich das Ermittlungsverfahren wegen des außergewöhnlichen Umfangs oder der besonderen Beschaffenheit der Anlage voraussichtlich auf einen längeren Zeitraum erstrecken wird und anzunehmen ist, dass die Errichtung und der Betrieb der Anlage bei Vorschreibung bestimmter Auflagen zulässig sein wird, oder wenn zur Ausarbeitung des Projekts einer Anlage Vorarbeiten erforderlich sind oder wenn das Vorliegen des Ergebnisses bestimmter Vorarbeiten für die Entscheidung der Behörde von wesentlicher Bedeutung ist, kann diese Behörde nach Durchführung einer mündlichen Verhandlung mit Bescheid, erforderlichenfalls unter Vorschreibung bestimmter Auflagen, schon vor der Genehmigung der Errichtung und des Betriebs der Anlage die Durchführung der erforderlichen Arbeiten (zB eines Versuchsbetriebs) genehmigen.“
  * § 354 Satz 2: „Gegen diese Genehmigung ist ein abgesondertes Rechtsmittel nicht zulässig.“
* **§ 355 GewO 1994:**
  * § 355 Abs 1: „Die Gemeinde ist im Verfahren zur Genehmigung der Betriebsanlage zum Schutz der öffentlichen Interessen im Sinne des § 74 Abs. 2 Z 2 bis 5 im Rahmen ihres Wirkungsbereiches zu hören.“
  * § 355 Abs 2: „Im Verfahren zur Genehmigung einer Anlage zur Erzeugung oder Verarbeitung von Schieß- und Sprengmitteln (§ 2 Abs. 16) und im Verfahren zur Genehmigung einer Anlage zur Lagerung von Schieß- und Sprengmitteln (§ 2 Abs. 16) ist die Sicherheitsbehörde zum Schutz der öffentlichen Interessen im Sinne des § 74 Abs. 2 Z 2 bis 5 im Rahmen ihres Wirkungsbereiches zu hören.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Die Betriebsbeschreibung muss alle Angaben enthalten, die für die Immissionen auf die Nachbarn zählen, und die Grenzen des Betriebs klar erkennen lassen.** VwGH Ra 2021/04/0132 (ECLI:AT:VWGH:2024:RA2021040132.L03); bei Gastbetrieben gehört die Zahl der Verabreichungsplätze dazu (ECLI:AT:VWGH:2024:RA2021040132.L04).
* **Der Antrag bestimmt den Gegenstand des Verfahrens.** VwGH Ra 2016/04/0126 (ECLI:AT:VWGH:2017:RA2016040126.L01).
* Die Folge fehlender Unterlagen stützt das Modul auf § 13 Abs 3 AVG (Modul `AVG.Anbringen`).

## Spannungen

Keine belegte.

## Befunde

* **Die Vorschreibung eines Kostenvorschusses können Sie nur ausnahmsweise sofort bekämpfen:** wegen der Höhe und über 4 000 Euro, sonst erst gemeinsam mit dem Bescheid (`sachverstaendige_faelle`).

## Annahmen

* Im konsolidierten Text steht das Abfallwirtschaftskonzept als lit c (in Klammern bezeichnet); die Stellenschlüssel führen es unter lit b. Das Modell führt Pläne und Konzept als eigene Unterlagen.
* Die Erfordernisse der Z 2 und Z 3 hängen davon ab, ob solche Unterlagen für die Beurteilung nötig sind; das entscheidet der Aufrufer.
* Der Erlag des Vorschusses ist eine Verfahrenshandlung der Partei; das Fristende rückt nach § 33 Abs 2 AVG.
* „Spätestens gleichzeitig“ ist bei getrennter Einbringung am selben Tag offen gelassen.
* Der Beginn der Entscheidungsfrist nach § 353b Abs 3 ist bei Zurückweisung deren Rechtskraft, sonst der Ablauf der Erlagsfrist.

## Nicht modelliert

@nicht-modelliert 10007517/p354/t1/satz2: Gegen die vorläufige Genehmigung gibt es kein abgesondertes Rechtsmittel; das gilt ohne Voraussetzung, nichts zu berechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 353 bis 355 GewO 1994 | `fehlendeUnterlagen`, `fehlendeIppcAngaben`, `antragRechtzeitig353b`, `verfahrensanordnungAnfechtbar`

namespace AustrianLawLean.GewO.Anlagenantrag353

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 353. -/
def fassung353 : Datum := ⟨2024, 7, 23⟩
/-- Beginn der gelesenen Fassung des § 353a. -/
def fassung353a : Datum := ⟨2013, 7, 12⟩
/-- Beginn der gelesenen Fassung des § 353b. -/
def fassung353b : Datum := ⟨2017, 7, 18⟩
/-- Beginn der gelesenen Fassung des § 354. -/
def fassung354 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 355. -/
def fassung355 : Datum := ⟨2006, 1, 24⟩

/-! ## § 353: Unterlagen -/

/-- Die Unterlagen des Ansuchens. Die ersten sieben stehen in Z 1. -/
inductive Unterlage where
  /-- Betriebsbeschreibung mit Verzeichnis der Maschinen und Einrichtungen. -/
  | betriebsbeschreibung
  | plaeneUndSkizzen
  | awkBranchenUndZweck
  | awkVerfahrensdarstellung
  | awkAbfallrelevanteDarstellung
  | awkVorkehrungen
  | awkEntwicklung
  /-- Z 2: weitere technische Unterlagen, die das Ermittlungsverfahren braucht. -/
  | technischeUnterlagenZ2
  /-- Z 3: Unterlagen zum Schutz von Interessen nach anderen Rechtsvorschriften. -/
  | schutzunterlagenZ3
  deriving DecidableEq, Repr

/-- Die Unterlagen, die immer anzuschließen sind (Z 1), dazu die erforderlichen der Z 2 und Z 3. -/
def verlangt (z2Erforderlich z3Erforderlich : Bool) : List Unterlage :=
  [.betriebsbeschreibung, .plaeneUndSkizzen, .awkBranchenUndZweck, .awkVerfahrensdarstellung, .awkAbfallrelevanteDarstellung, .awkVorkehrungen, .awkEntwicklung] ++
  (if z2Erforderlich then [.technischeUnterlagenZ2] else []) ++ (if z3Erforderlich then [.schutzunterlagenZ3] else [])

/-- Die fehlenden Unterlagen.
    @key 10007517/p353/t1/satz1
    @key 10007517/p353/z1/lita
    @key 10007517/p353/z1/litb/satz1
    @key 10007517/p353/z1/litb/z1
    @key 10007517/p353/z1/litb/z2
    @key 10007517/p353/z1/litb/z3
    @key 10007517/p353/z1/litb/z4
    @key 10007517/p353/z1/litb/z5
    @key 10007517/p353/z2
    @key 10007517/p353/z3 -/
def fehlendeUnterlagen (tag : Datum) (vorhanden : List Unterlage) (z2Erforderlich z3Erforderlich : Bool) : Option (List Unterlage) :=
  seit fassung353 tag ((verlangt z2Erforderlich z3Erforderlich).filter fun u => !vorhanden.contains u)

/-- Genügt das Verzeichnis der Maschinen? Es braucht Rahmenangaben mit beispielhaft angeführten Geräten, jeweils mit den höchsten beabsichtigten Werten.
    @key 10007517/p353/z1/lita -/
def verzeichnisGenuegt (tag : Datum) (rahmenangaben beispielhafteGeraete hoechstwerte : Wertung) : Option Wertung :=
  seit fassung353 tag ((rahmenangaben.und beispielhafteGeraete).und hoechstwerte)

/-- Wie viele Ausfertigungen der Unterlage anzuschließen sind.
    @key 10007517/p353/z1/satz1
    @key 10007517/p353/s1 -/
def ausfertigungen (tag : Datum) (u : Unterlage) (elektronisch : Bool) : Option Nat :=
  seit fassung353 tag <|
    match u with
    | .technischeUnterlagenZ2 | .schutzunterlagenZ3 => 1
    | _ => if elektronisch then 1 else 4

/-- Was die Behörde bei fehlenden Unterlagen tut: nach § 13 Abs 3 AVG, gerechnet von `AVG.Anbringen.abs3`; die Lage des Antrags gibt der Aufrufer an. -/
def folgeFehlender (tag : Datum) (fehlt : List Unterlage) (l : AustrianLawLean.AVG.Anbringen.Mangellage) : Option AustrianLawLean.AVG.Anbringen.Folge3 :=
  seit fassung353 tag (AustrianLawLean.AVG.Anbringen.abs3 { l with mangelVorhanden := !fehlt.isEmpty })

/-! ## § 353a: IPPC-Anlagen -/

/-- Die Angaben nach § 353a Abs 1. -/
inductive Angabe where
  | stoffeUndEnergie | zustandDesGelaendes | ausgangszustandsbericht | emissionsquellen | artUndMengeDerEmissionen | auswirkungen
  | ueberwachung | vermeidungUndVerminderung | sonstigeMassnahmen | alternativen | zusammenfassung
  deriving DecidableEq, Repr

/-- Die fehlenden Angaben für die IPPC-Anlage (Neugenehmigung oder wesentliche Änderung). Der Ausgangszustandsbericht nur bei relevanten gefährlichen Stoffen, die Alternativen nur, wenn geprüft.
    @key 10007517/p353a/abs1/satz1
    @key 10007517/p353a/abs1/z1
    @key 10007517/p353a/abs1/z2
    @key 10007517/p353a/abs1/z3
    @key 10007517/p353a/abs1/z4
    @key 10007517/p353a/abs1/z5
    @key 10007517/p353a/abs1/z6
    @key 10007517/p353a/abs1/z7
    @key 10007517/p353a/abs1/z8
    @key 10007517/p353a/abs1/z9
    @key 10007517/p353a/abs1/z10
    @key 10007517/p353a/abs1/z11
    @key 10007517/p353a/abs2 -/
def fehlendeIppcAngaben (tag : Datum) (ippcNeuOderWesentlicheAenderung relevanteGefaehrlicheStoffe alternativenGeprueft : Bool) (vorhanden : List Angabe) : Option (Aussage (List Angabe)) :=
  seit fassung353a tag <|
    if ippcNeuOderWesentlicheAenderung then
      let pflicht : List Angabe :=
        [Angabe.stoffeUndEnergie, Angabe.zustandDesGelaendes] ++ (if relevanteGefaehrlicheStoffe then [Angabe.ausgangszustandsbericht] else []) ++
        [Angabe.emissionsquellen, Angabe.artUndMengeDerEmissionen, Angabe.auswirkungen, Angabe.ueberwachung, Angabe.vermeidungUndVerminderung, Angabe.sonstigeMassnahmen] ++
        (if alternativenGeprueft then [Angabe.alternativen] else []) ++ [Angabe.zusammenfassung]
      .gilt (pflicht.filter fun a => !vorhanden.contains a)
    else .nichtGeregelt

/-- Muss dem wasserwirtschaftlichen Planungsorgan schon vor dem Antrag das Projekt angezeigt werden? Wenn Vorschriften des WRG 1959 mit anzuwenden sind (§ 356b Abs 1).
    @key 10007517/p353a/abs1/s1 -/
def planungsorganVorabAnzeigen (tag : Datum) (ippcAntrag wrgMitAnzuwenden : Bool) : Option (Aussage Bool) :=
  seit fassung353a tag <| if ippcAntrag && wrgMitAnzuwenden then .gilt true else .nichtGeregelt

/-- Was im Ausgangszustandsbericht fehlen kann. -/
inductive Fehlstelle where
  | ermoeglichtKeinenVergleich | derzeitigeNutzung | fruehereNutzung | messungen
  deriving DecidableEq, Repr

/-- Die Tatsachen zum Bericht. -/
structure Bericht where
  /-- Ermöglicht einen quantifizierten Vergleich mit dem Zustand bei der Auflassung. -/
  vergleichMoeglich : Bool
  derzeitigeNutzungAngegeben : Bool
  fruehereNutzungVerfuegbar : Bool
  fruehereNutzungAngegeben : Bool
  bestehendeMessungenVerfuegbar : Bool
  bestehendeMessungenAngegeben : Bool
  neueMessungen : Bool

/-- Die Mängel des Berichts. Frühere Nutzung und bestehende Messungen nur, soweit verfügbar; sonst braucht es neue Messungen.
    @key 10007517/p353a/abs3/satz1
    @key 10007517/p353a/abs3/satz2
    @key 10007517/p353a/abs3/z1
    @key 10007517/p353a/abs3/z2
    @key 10007517/p353a/abs3/s1 -/
def berichtMaengel (tag : Datum) (b : Bericht) : Option (List Fehlstelle) :=
  seit fassung353a tag <|
    (if b.vergleichMoeglich then [] else [.ermoeglichtKeinenVergleich]) ++
    (if b.derzeitigeNutzungAngegeben then [] else [.derzeitigeNutzung]) ++
    (if b.fruehereNutzungVerfuegbar && !b.fruehereNutzungAngegeben then [.fruehereNutzung] else []) ++
    (if (b.bestehendeMessungenVerfuegbar && b.bestehendeMessungenAngegeben) || b.neueMessungen then [] else [.messungen])

/-! ## § 353b: Nichtamtliche Sachverständige auf Antrag -/

/-- Wurde der Antrag auf Bestellung spätestens gleichzeitig mit dem verfahrenseinleitenden Anbringen gestellt? Am selben Tag ohne gemeinsame Einbringung offen. -/
def antragRechtzeitig353b (tag gestelltAm anbringenAm : Datum) (gemeinsam : Bool) : Option Wertung :=
  seit fassung353b tag <|
    if gemeinsam then .ja else if Datum.lt gestelltAm anbringenAm then .ja else if gestelltAm == anbringenAm then .offen else .nein

/-- Was mit dem Antrag geschieht. -/
inductive Antragsfolge where
  | weiterNachAbs2
  /-- Unverzüglich zurückzuweisen; keine Mängelbehebung. -/
  | zurueckweisen
  | offen
  deriving DecidableEq, Repr

/-- Der Antrag setzt ein Betriebsanlagenverfahren voraus, das auf einen antragsgebundenen Bescheid gerichtet ist; er muss rechtzeitig und mit genauem Fachgebiet sein. Ein ungenauer Antrag wird nicht verbessert.
    @key 10007517/p353b/abs1/satz1
    @key 10007517/p353b/abs1/satz2
    @key 10007517/p353b/abs1/satz3
    @key 10007517/p353b/abs1/satz4 -/
def antragFolge (tag : Datum) (antragsgebundenesAnlagenverfahren : Bool) (rechtzeitig : Wertung) (fachgebietGenauBezeichnet : Bool) : Option (Aussage Antragsfolge) :=
  seit fassung353b tag <|
    if !antragsgebundenesAnlagenverfahren then .nichtGeregelt else
    .gilt (match rechtzeitig, fachgebietGenauBezeichnet with
      | .nein, _ | _, false => .zurueckweisen
      | .offen, true => .offen
      | .ja, true => .weiterNachAbs2)

/-- Rechnerisches Ende der vier Wochen für den Erlagsauftrag, ab Einlangen des Antrags oder ab Rechtskraft der aufhebenden Entscheidung.
    @key 10007517/p353b/abs2/satz1 -/
def erlagsauftragFristEnde (beginn : Datum) : Datum := beginn.plusTage 28

/-- Der Stand des Antrags nach dem Erlagsauftrag. -/
inductive Erlagsstand where
  | wirksam | fristLaeuft | unwirksam
  deriving DecidableEq, Repr

/-- Der Antrag wird unwirksam, wenn der Betrag nicht vollständig innerhalb der gesetzten Frist erlegt wird.
    @key 10007517/p353b/abs2/satz2 -/
def erlagsstand (tag fristEnde : Datum) (vollstaendigErlegtAm : Option Datum) : Option Erlagsstand :=
  seit fassung353b tag <|
    let ende := fristendeAvg33 fristEnde
    match vollstaendigErlegtAm with
    | some a => if Datum.le a ende then .wirksam else .unwirksam
    | none => if Datum.le tag ende then .fristLaeuft else .unwirksam

/-- Ab wann die Entscheidungsfristen der Behörde laufen: bei Zurückweisung des Antrags ab deren Rechtskraft, sonst mit Ablauf der Erlagsfrist. Nur wenn ein Antrag gestellt wurde.
    @key 10007517/p353b/abs3 -/
def beginnEntscheidungsfrist (tag : Datum) (antragGestellt : Bool) (zurueckweisungRechtskraeftigAm : Option Datum) (erlagsfristAblauf : Datum) : Option (Aussage Datum) :=
  seit fassung353b tag <|
    if antragGestellt then .gilt (zurueckweisungRechtskraeftigAm.getD (fristendeAvg33 erlagsfristAblauf)) else .nichtGeregelt

/-- Wer die Kosten des auf Antrag beigezogenen Sachverständigen trägt: der Antragsteller zur Gänze.
    @key 10007517/p353b/abs4 -/
def kostenTraegtAntragsteller (tag : Datum) (aufAntragBeigezogen : Bool) : Option (Aussage Bool) :=
  seit fassung353b tag <| if aufAntragBeigezogen then .gilt true else .nichtGeregelt

/-- Ist die Verfahrensanordnung gesondert anfechtbar? Nur wegen der Höhe und nur, wenn die Vorschüsse zusammen mehr als 4 000 Euro ausmachen; sonst erst gemeinsam mit dem Bescheid (§ 63 Abs 2 AVG).
    @key 10007517/p353b/abs5 -/
def verfahrensanordnungAnfechtbar (tag : Datum) (nurWegenDerHoehe : Bool) (vorschuesseCent : Nat) : Option Bool :=
  seit fassung353b tag (nurWegenDerHoehe && decide (400000 < vorschuesseCent))

/-! ## § 354: Vorläufige Arbeiten -/

/-- Kann die Behörde vorab (etwa einen Versuchsbetrieb) genehmigen? Bei langem Verfahren mit erwartbarer Zulässigkeit, bei nötigen Vorarbeiten oder wenn deren Ergebnis für die Entscheidung wesentlich ist, jeweils nach
    mündlicher Verhandlung.
    @key 10007517/p354/t1/satz1 -/
def vorabGenehmigungMoeglich (tag : Datum) (langesVerfahrenZuErwarten zulaessigMitAuflagenAnzunehmen vorarbeitenErforderlich ergebnisWesentlich : Wertung) (muendlicheVerhandlung : Bool) : Option Wertung :=
  seit fassung354 tag (((langesVerfahrenZuErwarten.und zulaessigMitAuflagenAnzunehmen).oder (vorarbeitenErforderlich.oder ergebnisWesentlich)).und (Wertung.ofBool muendlicheVerhandlung))

/-! ## § 355: Wen man anhört -/

/-- Muss die Gemeinde gehört werden? Im Genehmigungsverfahren der Betriebsanlage, zum Schutz der Interessen des § 74 Abs 2 Z 2 bis 5.
    @key 10007517/p355/abs1 -/
def gemeindeZuHoeren (tag : Datum) (genehmigungsverfahrenBetriebsanlage : Bool) : Option (Aussage Bool) :=
  seit fassung355 tag <| if genehmigungsverfahrenBetriebsanlage then .gilt true else .nichtGeregelt

/-- Die Art der Anlage für die Sicherheitsbehörde. -/
inductive Sprengmittelanlage where
  | erzeugung | verarbeitung | lagerung | andereAnlage
  deriving DecidableEq, Repr

/-- Muss die Sicherheitsbehörde gehört werden? Bei Anlagen zur Erzeugung, Verarbeitung oder Lagerung von Schieß- und Sprengmitteln.
    @key 10007517/p355/abs2 -/
def sicherheitsbehoerdeZuHoeren (tag : Datum) (genehmigungsverfahren : Bool) (a : Sprengmittelanlage) : Option (Aussage Bool) :=
  seit fassung355 tag <| if genehmigungsverfahren && a != .andereAnlage then .gilt true else .nichtGeregelt

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem anlagenantrag_fassungsgrenzen :
    fehlendeUnterlagen ⟨2024, 7, 22⟩ [] false false = none ∧ verfahrensanordnungAnfechtbar ⟨2017, 7, 17⟩ true 500000 = none ∧
    vorabGenehmigungMoeglich ⟨2002, 7, 31⟩ .ja .ja .ja .ja true = none ∧ gemeindeZuHoeren ⟨2006, 1, 23⟩ true = none := by decide

/-- **Satz (Unterlagen):** Nichts vorhanden fehlt alles aus Z 1; elektronisch genügt eine Ausfertigung. -/
theorem unterlagen_faelle :
    fehlendeUnterlagen heute [] false false = some (verlangt false false) ∧ fehlendeUnterlagen heute (verlangt true true) true true = some [] ∧
    fehlendeUnterlagen heute (verlangt false false) true false = some [.technischeUnterlagenZ2] ∧
    fehlendeUnterlagen heute (verlangt false false) false true = some [.schutzunterlagenZ3] ∧
    ausfertigungen heute .plaeneUndSkizzen false = some 4 ∧ ausfertigungen heute .plaeneUndSkizzen true = some 1 ∧
    ausfertigungen heute .technischeUnterlagenZ2 false = some 1 ∧
    verzeichnisGenuegt heute .ja .ja .nein = some .nein ∧ verzeichnisGenuegt heute .ja .ja .ja = some .ja := by decide

/-- **Satz (fehlende Unterlagen):** Kein Abweisen, sondern Mängelbehebung. -/
theorem folge_fehlender :
    folgeFehlender heute [.plaeneUndSkizzen] AustrianLawLean.AVG.Anbringen.mangelOhneAuftrag = some .behebungVeranlassen ∧
    folgeFehlender heute [] AustrianLawLean.AVG.Anbringen.mangelOhneAuftrag = some .sachlichBehandeln := by decide

/-- **Satz (IPPC):** Ausgangszustandsbericht nur bei gefährlichen Stoffen, Alternativen nur bei Prüfung; Anzeige beim Planungsorgan nur bei WRG. -/
theorem ippc_faelle :
    fehlendeIppcAngaben heute true false false [] = some (.gilt [.stoffeUndEnergie, .zustandDesGelaendes, .emissionsquellen, .artUndMengeDerEmissionen, .auswirkungen,
      .ueberwachung, .vermeidungUndVerminderung, .sonstigeMassnahmen, .zusammenfassung]) ∧
    fehlendeIppcAngaben heute true true true [.stoffeUndEnergie, .zustandDesGelaendes, .emissionsquellen, .artUndMengeDerEmissionen, .auswirkungen, .ueberwachung,
      .vermeidungUndVerminderung, .sonstigeMassnahmen, .zusammenfassung] = some (.gilt [.ausgangszustandsbericht, .alternativen]) ∧
    fehlendeIppcAngaben heute false true true [] = some .nichtGeregelt ∧
    planungsorganVorabAnzeigen heute true true = some (.gilt true) ∧ planungsorganVorabAnzeigen heute true false = some .nichtGeregelt := by decide

/-- **Satz (Ausgangszustandsbericht):** Neue Messungen ersetzen die alten. -/
theorem bericht_faelle :
    berichtMaengel heute ⟨true, true, false, false, false, false, true⟩ = some [] ∧
    berichtMaengel heute ⟨true, true, true, false, true, true, false⟩ = some [.fruehereNutzung] ∧
    berichtMaengel heute ⟨false, false, false, false, true, false, false⟩ = some [.ermoeglichtKeinenVergleich, .derzeitigeNutzung, .messungen] := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Sachverständige):** Zurückweisung ohne Mängelbehebung, Erlag am 2. März mit Frist, Kosten beim Antragsteller, Anfechtung erst über 4 000 Euro. -/
theorem sachverstaendige_faelle :
    antragRechtzeitig353b heute ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ false = some .ja ∧ antragRechtzeitig353b heute ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false = some .offen ∧
    antragRechtzeitig353b heute ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ false = some .nein ∧ antragRechtzeitig353b heute ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true = some .ja ∧
    antragFolge heute true .ja true = some (.gilt .weiterNachAbs2) ∧ antragFolge heute true .ja false = some (.gilt .zurueckweisen) ∧
    antragFolge heute true .nein true = some (.gilt .zurueckweisen) ∧ antragFolge heute true .offen true = some (.gilt .offen) ∧
    antragFolge heute false .ja true = some .nichtGeregelt ∧
    erlagsauftragFristEnde ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ ∧
    erlagsstand ⟨2026, 3, 10⟩ ⟨2026, 3, 30⟩ none = some .fristLaeuft ∧ erlagsstand heute ⟨2026, 3, 30⟩ none = some .unwirksam ∧
    erlagsstand heute ⟨2026, 3, 30⟩ (some ⟨2026, 3, 30⟩) = some .wirksam ∧ erlagsstand heute ⟨2026, 3, 30⟩ (some ⟨2026, 3, 31⟩) = some .unwirksam ∧
    beginnEntscheidungsfrist heute true none ⟨2026, 3, 30⟩ = some (.gilt ⟨2026, 3, 30⟩) ∧
    beginnEntscheidungsfrist heute true (some ⟨2026, 4, 9⟩) ⟨2026, 3, 30⟩ = some (.gilt ⟨2026, 4, 9⟩) ∧
    beginnEntscheidungsfrist heute false none ⟨2026, 3, 30⟩ = some .nichtGeregelt ∧
    kostenTraegtAntragsteller heute true = some (.gilt true) ∧
    verfahrensanordnungAnfechtbar heute true 400000 = some false ∧ verfahrensanordnungAnfechtbar heute true 400001 = some true ∧
    verfahrensanordnungAnfechtbar heute false 900000 = some false := by decide

/-- **Satz (Vorab-Genehmigung und Anhörung):** Verhandlung ist Voraussetzung; Gemeinde und Sicherheitsbehörde nur im jeweiligen Verfahren. -/
theorem vorab_und_anhoerung :
    vorabGenehmigungMoeglich heute .ja .ja .nein .nein true = some .ja ∧ vorabGenehmigungMoeglich heute .ja .nein .nein .nein true = some .nein ∧
    vorabGenehmigungMoeglich heute .nein .nein .ja .nein true = some .ja ∧ vorabGenehmigungMoeglich heute .nein .nein .nein .ja true = some .ja ∧
    vorabGenehmigungMoeglich heute .ja .ja .ja .ja false = some .nein ∧
    gemeindeZuHoeren heute true = some (.gilt true) ∧ gemeindeZuHoeren heute false = some .nichtGeregelt ∧
    sicherheitsbehoerdeZuHoeren heute true .lagerung = some (.gilt true) ∧ sicherheitsbehoerdeZuHoeren heute true .erzeugung = some (.gilt true) ∧
    sicherheitsbehoerdeZuHoeren heute true .verarbeitung = some (.gilt true) ∧
    sicherheitsbehoerdeZuHoeren heute true .andereAnlage = some .nichtGeregelt := by decide

/-- **Satz (Unterlagen):** Die Liste nach Z 1 bis 3, vollständig. -/
theorem verlangt_liste :
    verlangt true true = [.betriebsbeschreibung, .plaeneUndSkizzen, .awkBranchenUndZweck, .awkVerfahrensdarstellung, .awkAbfallrelevanteDarstellung, .awkVorkehrungen, .awkEntwicklung, .technischeUnterlagenZ2, .schutzunterlagenZ3] := by decide

set_option maxRecDepth 20000 in
/-- **Satz (letzter Tag):** Am letzten Tag läuft die Erlagsfrist noch. -/
theorem erlag_letzter_tag : erlagsstand ⟨2026, 3, 30⟩ ⟨2026, 3, 30⟩ none = some .fristLaeuft := by decide

/-- **Satz (Verzeichnis):** Rahmenangaben, Beispiele und Höchstwerte zusammen. -/
theorem verzeichnis_kumulativ : verzeichnisGenuegt ⟨2026, 12, 25⟩ .ja .nein .ja = some .nein := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem anlagenantrag_beginn_je_funktion :
    (∀ (vorhanden : List Unterlage) (z2Erforderlich z3Erforderlich : Bool), (fehlendeUnterlagen ⟨2024, 7, 23⟩ vorhanden z2Erforderlich z3Erforderlich).isSome = true ∧ fehlendeUnterlagen ⟨2024, 7, 22⟩ vorhanden z2Erforderlich z3Erforderlich = none) ∧
    (∀ (rahmenangaben beispielhafteGeraete hoechstwerte : Wertung), (verzeichnisGenuegt ⟨2024, 7, 23⟩ rahmenangaben beispielhafteGeraete hoechstwerte).isSome = true ∧ verzeichnisGenuegt ⟨2024, 7, 22⟩ rahmenangaben beispielhafteGeraete hoechstwerte = none) ∧
    (∀ (u : Unterlage) (elektronisch : Bool), (ausfertigungen ⟨2024, 7, 23⟩ u elektronisch).isSome = true ∧ ausfertigungen ⟨2024, 7, 22⟩ u elektronisch = none) ∧
    (∀ (fehlt : List Unterlage) (l : AustrianLawLean.AVG.Anbringen.Mangellage), (folgeFehlender ⟨2024, 7, 23⟩ fehlt l).isSome = true ∧ folgeFehlender ⟨2024, 7, 22⟩ fehlt l = none) ∧
    (∀ (ippcNeuOderWesentlicheAenderung relevanteGefaehrlicheStoffe alternativenGeprueft : Bool) (vorhanden : List Angabe), (fehlendeIppcAngaben ⟨2013, 7, 12⟩ ippcNeuOderWesentlicheAenderung relevanteGefaehrlicheStoffe alternativenGeprueft vorhanden).isSome = true ∧ fehlendeIppcAngaben ⟨2013, 7, 11⟩ ippcNeuOderWesentlicheAenderung relevanteGefaehrlicheStoffe alternativenGeprueft vorhanden = none) ∧
    (∀ (ippcAntrag wrgMitAnzuwenden : Bool), (planungsorganVorabAnzeigen ⟨2013, 7, 12⟩ ippcAntrag wrgMitAnzuwenden).isSome = true ∧ planungsorganVorabAnzeigen ⟨2013, 7, 11⟩ ippcAntrag wrgMitAnzuwenden = none) ∧
    (∀ (b : Bericht), (berichtMaengel ⟨2013, 7, 12⟩ b).isSome = true ∧ berichtMaengel ⟨2013, 7, 11⟩ b = none) ∧
    (∀ (gestelltAm anbringenAm : Datum) (gemeinsam : Bool), (antragRechtzeitig353b ⟨2017, 7, 18⟩ gestelltAm anbringenAm gemeinsam).isSome = true ∧ antragRechtzeitig353b ⟨2017, 7, 17⟩ gestelltAm anbringenAm gemeinsam = none) ∧
    (∀ (antragsgebundenesAnlagenverfahren : Bool) (rechtzeitig : Wertung) (fachgebietGenauBezeichnet : Bool), (antragFolge ⟨2017, 7, 18⟩ antragsgebundenesAnlagenverfahren rechtzeitig fachgebietGenauBezeichnet).isSome = true ∧ antragFolge ⟨2017, 7, 17⟩ antragsgebundenesAnlagenverfahren rechtzeitig fachgebietGenauBezeichnet = none) ∧
    (∀ (fristEnde : Datum) (vollstaendigErlegtAm : Option Datum), (erlagsstand ⟨2017, 7, 18⟩ fristEnde vollstaendigErlegtAm).isSome = true ∧ erlagsstand ⟨2017, 7, 17⟩ fristEnde vollstaendigErlegtAm = none) ∧
    (∀ (antragGestellt : Bool) (zurueckweisungRechtskraeftigAm : Option Datum) (erlagsfristAblauf : Datum), (beginnEntscheidungsfrist ⟨2017, 7, 18⟩ antragGestellt zurueckweisungRechtskraeftigAm erlagsfristAblauf).isSome = true ∧ beginnEntscheidungsfrist ⟨2017, 7, 17⟩ antragGestellt zurueckweisungRechtskraeftigAm erlagsfristAblauf = none) ∧
    (∀ (aufAntragBeigezogen : Bool), (kostenTraegtAntragsteller ⟨2017, 7, 18⟩ aufAntragBeigezogen).isSome = true ∧ kostenTraegtAntragsteller ⟨2017, 7, 17⟩ aufAntragBeigezogen = none) ∧
    (∀ (nurWegenDerHoehe : Bool) (vorschuesseCent : Nat), (verfahrensanordnungAnfechtbar ⟨2017, 7, 18⟩ nurWegenDerHoehe vorschuesseCent).isSome = true ∧ verfahrensanordnungAnfechtbar ⟨2017, 7, 17⟩ nurWegenDerHoehe vorschuesseCent = none) ∧
    (∀ (langesVerfahrenZuErwarten zulaessigMitAuflagenAnzunehmen vorarbeitenErforderlich ergebnisWesentlich : Wertung) (muendlicheVerhandlung : Bool), (vorabGenehmigungMoeglich ⟨2002, 8, 1⟩ langesVerfahrenZuErwarten zulaessigMitAuflagenAnzunehmen vorarbeitenErforderlich ergebnisWesentlich muendlicheVerhandlung).isSome = true ∧ vorabGenehmigungMoeglich ⟨2002, 7, 31⟩ langesVerfahrenZuErwarten zulaessigMitAuflagenAnzunehmen vorarbeitenErforderlich ergebnisWesentlich muendlicheVerhandlung = none) ∧
    (∀ (genehmigungsverfahrenBetriebsanlage : Bool), (gemeindeZuHoeren ⟨2006, 1, 24⟩ genehmigungsverfahrenBetriebsanlage).isSome = true ∧ gemeindeZuHoeren ⟨2006, 1, 23⟩ genehmigungsverfahrenBetriebsanlage = none) ∧
    (∀ (genehmigungsverfahren : Bool) (a : Sprengmittelanlage), (sicherheitsbehoerdeZuHoeren ⟨2006, 1, 24⟩ genehmigungsverfahren a).isSome = true ∧ sicherheitsbehoerdeZuHoeren ⟨2006, 1, 23⟩ genehmigungsverfahren a = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Anlagenantrag353
