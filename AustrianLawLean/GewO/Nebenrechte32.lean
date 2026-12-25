import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Befaehigung17

/-!
# Gewerbeordnung: Umfang der Gewerbeberechtigung und Nebenrechte (§§ 29, 32 und 33 GewO 1994)

Jeder Gewerbetreibende darf mehr als sein eigentliches Handwerk: etwa kleine Arbeiten anderer Gewerbe, die dazugehören, Verkauf, Montage und Wartung (‚Nebenrechte‘). Der Tischler darf beim Auftrag auch ausmalen,
aber nur in Grenzen (30 und 15 Prozent).

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 29 (`NOR40032570`) seit 1. August 2002, § 32 (`NOR40194273`) seit 18. Juli 2017, § 33 (`NOR40096308`) seit 27. Februar 2008.
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 29 GewO** (`NOR40032570`):
  * § 29 Satz 1: „Für den Umfang der Gewerbeberechtigung ist der Wortlaut der Gewerbeanmeldung (§ 339) oder des Bescheides gemäß § 340 Abs. 2 im Zusammenhalt mit den einschlägigen Rechtsvorschriften maßgebend.“
  * § 29 Satz 2: „Im Zweifelsfalle sind die den einzelnen Gewerben eigentümlichen Arbeitsvorgänge, die verwendeten Roh- und Hilfsstoffe sowie Werkzeuge und Maschinen, die historische Entwicklung und die in den beteiligten gewerblichen Kreisen bestehenden Anschauungen und Vereinbarungen zur Beurteilung des Umfanges der Gewerbeberechtigung heranzuziehen.“
* **§ 32 GewO** (`NOR40194273`):
  * § 32 Abs 1 Satz 1: „Gewerbetreibenden stehen auch folgende Rechte zu:“
  * § 32 Abs 1 Z 1: „alle Vorarbeiten und Vollendungsarbeiten auf dem Gebiet anderer Gewerbe vorzunehmen, die dazu dienen, die Produkte, die sie erzeugen oder vertreiben, sowie Dienstleistungen, die sie erbringen, absatzfähig zu machen;“
  * § 32 Abs 1 Z 2: „die ausschließlich für die Erbringung von Leistungen des eigenen Unternehmens bestimmten Maschinen, Werkzeuge und sonstigen Werksvorrichtungen anzufertigen;“
  * § 32 Abs 1 Z 3: „ihre Betriebseinrichtungen, Maschinen, Werkzeuge, Betriebsmittel, sonstigen Betriebsbehelfe und Betriebsgebäude instand zu halten und instand zu setzen;“
  * § 32 Abs 1 Z 4: „die Beistellung des zu verwendenden Materials, wenn Aufträge zur Herstellung von Waren erteilt werden;“
  * § 32 Abs 1 Z 5: „die zum Verkauf der von ihnen erzeugten oder vertriebenen Waren dienenden Verpackungen und Umhüllungen (Säcke, Kartonagen, Tuben, Dosen, Kisten und ähnliche Gegenstände), Etiketten oder sonstigen handelsüblichen Hilfsmittel herzustellen und zu bedrucken;“
  * § 32 Abs 1 Z 6: „das Aufstellen, die Montage, der Austausch schadhaft gewordener Bestandteile, die Nachfüllung von Behältern, das Anbringen von Zubehör und die regelmäßige Wartung der hergestellten, verkauften oder vermieteten Gegenstände;“
  * § 32 Abs 1 Z 7: „das Sammeln und Behandeln von Abfällen; abfallrechtliche Regelungen bleiben hievon unberührt;“
  * § 32 Abs 1 Z 8: „Arbeiten, die im zulässigen Umfang ihrer Gewerbeausübung liegen, zu planen;“
  * § 32 Abs 1 Z 9: „Gesamtaufträge zu übernehmen, sofern ein wichtiger Teil des Auftrages ihrem Gewerbe zukommt, jedoch unter der Voraussetzung, dass sie die Arbeiten, für deren Ausführung sie keine Gewerbeberechtigung besitzen, durch befugte Gewerbetreibende ausführen lassen;“
  * § 32 Abs 1 Z 10: „Waren zurückzunehmen, zu kaufen, zu verkaufen, zu vermieten und zu vermitteln, soweit diese Tätigkeiten nicht Gegenstand eines reglementierten Gewerbes sind;“
  * § 32 Abs 1 Z 11: „einfache Tätigkeiten von reglementierten Gewerben, deren fachgemäße Ausübung den sonst vorgeschriebenen Befähigungsnachweis nicht erfordert, auszuüben;“
  * § 32 Abs 1 Z 12: „Teilgewerbe (§ 31 Abs. 2 ff) und die in § 162 Abs. 1 genannten freien Gewerbe auszuüben, soweit diese in fachlichem Zusammenhang mit der hauptberuflich ausgeübten gewerblichen Tätigkeit stehen;“
  * § 32 Abs 1 Z 13: „die Ausübung des nicht konzessionspflichtigen Werkverkehrs mit Gütern;“
  * § 32 Abs 1 Z 14: „die Ausübung des nicht konzessionspflichtigen, nicht linienmäßigen Personenwerkverkehrs;“
  * § 32 Abs 1 Z 15: „die unentgeltliche Ausschank von Getränken; hiefür darf jedoch nicht geworben werden und dürfen keine zusätzlichen Hilfskräfte noch ausschließlich diesem Ausschank dienende Räume verwendet werden.“
  * § 32 Abs 1a Satz 1: „Gewerbetreibenden steht auch das Erbringen von Leistungen anderer Gewerbe zu, wenn diese Leistungen die eigene Leistung wirtschaftlich sinnvoll ergänzen.“
  * § 32 Abs 1a Satz 2: „Dabei dürfen die ergänzenden Leistungen insgesamt bis zu 30 vH des im Wirtschaftsjahr vom Gewerbetreibenden erzielten Gesamtumsatzes nicht übersteigen.“
  * § 32 Abs 1a Satz 3: „Innerhalb dieser Grenze dürfen auch ergänzende Leistungen reglementierter Gewerbe erbracht werden, wenn sie im Fall von Zielschuldverhältnissen bis zur Abnahme durch den Auftraggeber oder im Fall von Dauerschuldverhältnissen bis zur Kündigung der ergänzten eigenen Leistungen beauftragt werden und sie außerdem bis zu 15 vH der gesamten Leistung ausmachen.“
  * § 32 Abs 2 Satz 1: „Bei Ausübung der Rechte gemäß Abs. 1 und Abs. 1a müssen der wirtschaftliche Schwerpunkt und die Eigenart des Betriebes erhalten bleiben.“
  * § 32 Abs 2 Satz 2: „Soweit dies aus Gründen der Sicherheit notwendig ist, haben sich die Gewerbetreibenden entsprechend ausgebildeter und erfahrener Fachkräfte zu bedienen.“
  * § 32 Abs 3: „Bei Ausübung eines Teilgewerbes (Abs. 1 Z 12) haben die Gewerbetreibenden einen Arbeitnehmer, der den Befähigungsnachweis für das betreffende Teilgewerbe erbringt und der nach den Bestimmungen des Sozialversicherungsrechtes voll versicherungspflichtig ist, im Betrieb zu beschäftigen.“
  * § 32 Abs 4 Satz 1: „Erzeugern von Webwaren, Strick- und Wirkwaren, Tapeten, Glaswaren, Gummi- und Plastikwaren, Kunstharzgegenständen sowie von Verpackungen und Umhüllungen, Etiketten, Briefumschlägen und sonstigen handelsüblichen Hilfsmitteln steht auch das Recht zum Bedrucken ihrer eigenen Erzeugnisse zu.“
  * § 32 Abs 4 Satz 2: „Sie dürfen auch gleichartige zugekaufte Waren bedrucken, soweit der wirtschaftliche Schwerpunkt und die Eigenart des Betriebes erhalten bleiben.“
  * § 32 Abs 5: „Das Sammeln und Behandeln von Abfällen, soweit es nicht durch Abs. 1 Z 7 gedeckt wird, ist - unabhängig davon, ob für die Ausübung dieser Tätigkeit gemäß dem AWG 2002 zusätzliche Voraussetzungen zu erfüllen sind - ein freies Gewerbe.“
  * § 32 Abs 6 Satz 1: „Gewerbetreibenden sind, wenn die Versicherung eine Ergänzung der im Rahmen der Haupttätigkeit gelieferten Waren oder erbrachten Dienstleistungen darstellt, gemäß den Bestimmungen der §§ 137 bis 138 und den sonstigen Bestimmungen betreffend Versicherungsvermittlung auch Tätigkeiten der Versicherungsvermittlung erlaubt.“
  * § 32 Abs 6 Satz 2: „Die Ausübung dieses Rechts steht nur nach Erbringung der Nachweise und Registrierung gemäß den genannten Bestimmungen zu.“
* **§ 33 GewO** (`NOR40096308`):
  * § 33 Abs 1: „Die Prüfung und Überwachung von Anlagen, Einrichtungen und Gegenständen darf, sofern gesetzlich nicht anderes bestimmt ist, nur von den zur Herstellung der betreffenden Anlagen, Einrichtungen oder Gegenstände berechtigten Gewerbetreibenden und im Rahmen ihres Fachgebietes von zur Ausübung des Gewerbes eines Ingenieurbüros (§ 94 Z 69) berechtigten Gewerbetreibenden vorgenommen werden.“
  * § 33 Abs 2 Satz 1: „Die im Abs. 1 angeführten Gewerbetreibenden sowie Unternehmensberater einschließlich der Unternehmensorganisatoren (§ 94 Z 74) sind auch zur Ausübung der Tätigkeit einer Sicherheitsfachkraft (§ 73 Abs. 1 Z 2 ASchG) berechtigt, wenn sie die erforderlichen Fachkenntnisse gemäß § 74 ASchG nachweisen.“
  * § 33 Abs 2 Satz 2: „Dies gilt auch für sicherheitstechnische Zentren (§ 75 ASchG), auf die die Merkmale des § 1 zutreffen.“
  * § 33 Abs 2 Satz 3: „Bei den zur Ausübung des Gewerbes eines Ingenieurbüros berechtigten Gewerbetreibenden ist die Tätigkeit als Sicherheitsfachkraft nicht auf das technische Fachgebiet beschränkt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026, `--gericht Vwgh`): ‚GewO 1994 §29‘ 48 Treffer, ‚§32‘ 58 (je 10 gezeigt); Justiz 0; zu § 33 keine Treffer (Abfrage des Reviews).

* **VwGH Ra 2024/04/0417** (`ECLI:AT:VWGH:2025:RA2024040417.L01`), zu § 32: Danach stehen die sonstigen Rechte nach der GewO »nur denjenigen zustehen, die bereits über ein Recht nach der GewO 1994, somit eine Gewerbeberechtigung, verfügen«. Das Modul setzt eine solche
  Berechtigung bei allen Funktionen zu § 32 voraus und prüft sie nicht.
* **VwGH Ra 2024/04/0418** (`ECLI:AT:VWGH:2025:RA2024040418.L01`), zu § 29: Zuerst zählt der Wortlaut der Gewerbeberechtigung, »Nur wenn anhand dieser Kriterien Zweifel offen bleiben« die Kriterien des zweiten Satzes.
  `umfang29` rechnet darum die Hilfskriterien nur bei offenem Wortlaut.
* **VwGH Ra 2023/04/0257** (`ECLI:AT:VWGH:2025:RA2023040257.L07`), zu § 32 Abs 1a: Die Bestimmung ist an die Stelle des früheren letzten Falls von Abs 1 Z 1 getreten; im Zweifel sind die Nebenrechte weit auszulegen (L01).

## Befunde

* **Die Grenzen 30 und 15 Prozent sind erreicht zulässig, darüber nicht (`grenzen_einschliesslich`).**
* **Ergänzende Leistungen reglementierter Gewerbe müssen rechtzeitig beauftragt sein (`beauftragung_bis_abnahme`).**
* **Versicherungsvermittlung als Nebenrecht erst nach Registrierung (`vermittlung_erst_registriert`).**
* **Prüfen darf nur, wer herstellen darf, oder ein Ingenieurbüro im eigenen Fach (`pruefen_nur`).**

## Annahmen

* Die Anteile werden in Cent gerechnet: 100 mal ergänzend höchstens 30 mal Gesamtumsatz.
* Die Beauftragung am Tag der Abnahme oder Kündigung bleibt offen.

## Nicht modelliert

* Die Wertungen ‚einfache Tätigkeit‘ (`Befaehigung17.einfacheTaetigkeit`), ‚wirtschaftlich sinnvoll ergänzen‘ und ‚Eigenart‘ sind Eingaben.
* Der Inhalt von § 162 Abs 1 (freie Gewerbe der Liste, Paket 5) und die §§ 137 bis 138 (Versicherungsvermittlung).
* @nicht-modelliert 10007517/p32/abs1/satz1: Einleitungssatz; die Rechte sind je Ziffer gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 32, 33 GewO, VwGH Ra 2024/04/0418, Ra 2023/04/0257 | `grenzen_einschliesslich`, `beauftragung_bis_abnahme`, `vermittlung_erst_registriert`, `pruefen_nur`

namespace AustrianLawLean.GewO.Nebenrechte32

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Befaehigung17 (Einfach31)
open AustrianLawLean.GewO.Gewerbe (Einordnung)

/-- Beginn der gelesenen Fassung des § 29. -/
def fassung29 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 32. -/
def fassung32 : Datum := ⟨2017, 7, 18⟩
/-- Beginn der gelesenen Fassung des § 33. -/
def fassung33 : Datum := ⟨2008, 2, 27⟩

/-! ## § 29: Umfang der Gewerbeberechtigung -/

/-- **§ 29:** Für den Umfang zählt der Wortlaut der Gewerbeanmeldung oder des Bescheids im Zusammenhang mit den Vorschriften; nur im Zweifel zählen die weiteren Gesichtspunkte
    (historische Entwicklung und eigentümliche Arbeitsvorgänge, Rohstoffe, Werkzeuge, Maschinen; Ausbildung, Verbote, Anschauungen der Kreise).
    * @key 10007517/p29/t1/satz1
    * @key 10007517/p29/t1/satz2 -/
def umfang29 (tag : Datum) (wortlautDecktDieTaetigkeit weitereGesichtspunkteSprechenDafuer : Wertung) : Option Wertung :=
  seit fassung29 tag (match wortlautDecktDieTaetigkeit with
    | .offen => weitereGesichtspunkteSprechenDafuer
    | w => w)

/-! ## § 32 Abs 1: die Nebenrechte -/

/-- Das Nebenrecht mit den Eingaben, an die es geknüpft ist. -/
inductive Nebenrecht where
  /-- Z 1: Vor- und Vollendungsarbeiten anderer Gewerbe. -/
  | vorUndVollendung (dientDerAbsatzfaehigkeit : Wertung)
  /-- Z 2: eigene Werksvorrichtungen anfertigen. -/
  | werksvorrichtungen (ausschliesslichFuerEigeneLeistungen : Bool)
  /-- Z 3: Betriebseinrichtungen instand halten. -/
  | instandhaltung
  /-- Z 4: Material beistellen bei Herstellungsaufträgen. -/
  | materialBeistellen (auftragZurHerstellungVonWaren : Bool)
  /-- Z 5: Verpackungen und Etiketten herstellen und bedrucken. -/
  | verpackungen (dientDemVerkaufEigenerWaren : Bool)
  /-- Z 6: Aufstellen, Montage, Wartung. -/
  | montageWartung (hergestellteVerkaufteOderVermieteteGegenstaende : Bool)
  /-- Z 7: Abfälle sammeln und behandeln. -/
  | abfaelle
  /-- Z 8: eigene Arbeiten planen. -/
  | planen (imZulaessigenUmfang : Bool)
  /-- Z 9: Gesamtaufträge. -/
  | gesamtauftrag (wichtigerTeilZumEigenenGewerbe : Wertung) (uebrigesDurchBefugte : Bool)
  /-- Z 10: Waren zurücknehmen, handeln, vermieten, vermitteln. -/
  | warenhandel (gegenstandEinesReglementiertenGewerbes : Bool)
  /-- Z 11: einfache Tätigkeiten reglementierter Gewerbe. -/
  | einfacheTaetigkeiten (befund : Einfach31)
  /-- Z 12: Teilgewerbe und die freien Gewerbe des § 162 Abs 1. -/
  | teilgewerbe (fachlicherZusammenhang : Wertung)
  /-- Z 13: Werkverkehr mit Gütern. -/
  | werkverkehrGueter (konzessionspflichtig : Bool)
  /-- Z 14: Personenwerkverkehr. -/
  | werkverkehrPersonen (konzessionspflichtig linienmaessig : Bool)
  /-- Z 15: unentgeltlicher Ausschank. -/
  | ausschank (unentgeltlich geworben zusaetzlicheHilfskraefte eigeneRaeume : Bool)
  deriving DecidableEq, Repr

/-- **§ 32 Abs 1:** Ob das Nebenrecht besteht.
    * @key 10007517/p32/abs1/z1
    * @key 10007517/p32/abs1/z2
    * @key 10007517/p32/abs1/z3
    * @key 10007517/p32/abs1/z4
    * @key 10007517/p32/abs1/z5
    * @key 10007517/p32/abs1/z6
    * @key 10007517/p32/abs1/z7
    * @key 10007517/p32/abs1/z8
    * @key 10007517/p32/abs1/z9
    * @key 10007517/p32/abs1/z10
    * @key 10007517/p32/abs1/z11
    * @key 10007517/p32/abs1/z12
    * @key 10007517/p32/abs1/z13
    * @key 10007517/p32/abs1/z14
    * @key 10007517/p32/abs1/z15 -/
def nebenrecht (tag : Datum) (n : Nebenrecht) : Option Wertung :=
  seit fassung32 tag (match n with
    | .vorUndVollendung w => w
    | .werksvorrichtungen b => .ofBool b
    | .instandhaltung => .ja
    | .materialBeistellen b => .ofBool b
    | .verpackungen b => .ofBool b
    | .montageWartung b => .ofBool b
    | .abfaelle => .ja
    | .planen b => .ofBool b
    | .gesamtauftrag w befugte => Wertung.und w (.ofBool befugte)
    | .warenhandel regl => .ofBool (!regl)
    | .einfacheTaetigkeiten b => (match b with
      | .nichtVorbehalten => .ja
      | .nichtEinfach => .nein
      | .offen => .offen)
    | .teilgewerbe w => w
    | .werkverkehrGueter k => .ofBool (!k)
    | .werkverkehrPersonen k l => .ofBool (!k && !l)
    | .ausschank u g h r => .ofBool (u && !g && !h && !r))

/-! ## § 32 Abs 1a: ergänzende Leistungen -/

/-- Die Beauftragung einer reglementierten Ergänzung. -/
inductive Vertragsart where
  /-- Zielschuldverhältnis: bis zur Abnahme durch den Auftraggeber. -/
  | ziel (abnahme : Option Datum)
  /-- Dauerschuldverhältnis: bis zur Kündigung der eigenen Leistungen. -/
  | dauer (kuendigung : Option Datum)
  deriving DecidableEq, Repr

/-- Die Zahlen zu ergänzenden Leistungen, in Cent. -/
structure Ergaenzung where
  wirtschaftlichSinnvoll : Wertung
  /-- Alle ergänzenden Leistungen im Wirtschaftsjahr. -/
  ergaenzendImJahr : Nat
  gesamtumsatzImJahr : Nat
  /-- Die ergänzende Leistung stammt aus einem reglementierten Gewerbe. -/
  reglementiert : Bool
  /-- Ihr Wert in diesem Auftrag. -/
  reglementierterAnteil : Nat
  gesamteLeistung : Nat
  vertrag : Vertragsart
  beauftragtAm : Datum
  deriving Repr

/-- Ob die Ergänzung rechtzeitig beauftragt ist. -/
def rechtzeitigBeauftragt (e : Ergaenzung) : Wertung :=
  let grenze := match e.vertrag with
    | .ziel a => a
    | .dauer k => k
  match grenze with
  | none => .ja
  | some g =>
    if e.beauftragtAm = g then .offen else .ofBool (e.beauftragtAm.lt g)

/-- **§ 32 Abs 1a Satz 1 und 2:** Die ergänzenden Leistungen aller Art höchstens 30 vH des Gesamtumsatzes des Wirtschaftsjahres.
    * @key 10007517/p32/abs1a/satz1
    * @key 10007517/p32/abs1a/satz2 -/
def inGesamtgrenze (e : Ergaenzung) : Bool := decide (100 * e.ergaenzendImJahr ≤ 30 * e.gesamtumsatzImJahr)

/-- **§ 32 Abs 1a Satz 3:** Reglementierte Ergänzungen zusätzlich rechtzeitig und höchstens 15 vH der gesamten Leistung.
    * @key 10007517/p32/abs1a/satz3 -/
def ergaenzungZulaessig (tag : Datum) (e : Ergaenzung) : Option Wertung :=
  seit fassung32 tag (
    let grundsaetzlich := Wertung.und e.wirtschaftlichSinnvoll (.ofBool (inGesamtgrenze e))
    if e.reglementiert then
      Wertung.und grundsaetzlich
        (Wertung.und (.ofBool (decide (100 * e.reglementierterAnteil ≤ 15 * e.gesamteLeistung))) (rechtzeitigBeauftragt e))
    else grundsaetzlich)

/-! ## § 32 Abs 2 bis 6 -/

/-- **§ 32 Abs 2 Satz 1:** Bei allen Rechten nach Abs 1 und 1a müssen Schwerpunkt und Eigenart erhalten bleiben (notwendige Bedingung).
    * @key 10007517/p32/abs2/satz1 -/
def schwerpunktGewahrt (tag : Datum) (recht : Wertung) (schwerpunktUndEigenartErhalten : Wertung) : Option Wertung :=
  seit fassung32 tag (Wertung.und recht schwerpunktUndEigenartErhalten)

/-- **§ 32 Abs 2 Satz 2:** Aus Gründen der Sicherheit entsprechend ausgebildete Fachkräfte, soweit notwendig.
    * @key 10007517/p32/abs2/satz2 -/
def fachkraefteGenuegen (tag : Datum) (fuerSicherheitNotwendig fachkraefteEingesetzt : Bool) : Option Bool :=
  seit fassung32 tag (!fuerSicherheitNotwendig || fachkraefteEingesetzt)

/-- **§ 32 Abs 3:** Bei Ausübung eines Teilgewerbes: Arbeitnehmer mit Befähigungsnachweis für dieses Teilgewerbe, voll versicherungspflichtig.
    * @key 10007517/p32/abs3 -/
def teilgewerbeArbeitnehmer (tag : Datum) (hatArbeitnehmerMitNachweis vollversicherungspflichtig : Bool) : Option Bool :=
  seit fassung32 tag (hatArbeitnehmerMitNachweis && vollversicherungspflichtig)

/-- Ob zugekaufte oder eigene Waren bedruckt werden. -/
inductive Druck where
  | eigeneErzeugnisse
  | gleichartigeZugekaufte (schwerpunktErhalten : Wertung)
  | andere
  deriving DecidableEq, Repr

/-- **§ 32 Abs 4:** Erzeuger der aufgezählten Waren und Hilfsmittel dürfen die eigenen Erzeugnisse bedrucken und gleichartige zugekaufte, wenn der Schwerpunkt bleibt; andere Fälle regelt der Absatz nicht.
    * @key 10007517/p32/abs4/satz1
    * @key 10007517/p32/abs4/satz2 -/
def bedrucken (tag : Datum) (erzeugerDerAufgezaehltenWaren : Bool) (d : Druck) : Option Wertung :=
  seit fassung32 tag (if !erzeugerDerAufgezaehltenWaren then .offen else match d with
    | .eigeneErzeugnisse => .ja
    | .gleichartigeZugekaufte w => w
    | .andere => .offen)

/-- **§ 32 Abs 5:** Sammeln und Behandeln von Abfällen außerhalb des Abs 1 Z 7 ist ein freies Gewerbe; `none`, wenn es durch Z 7 gedeckt ist.
    * @key 10007517/p32/abs5 -/
def abfallGewerbe (tag : Datum) (durchZ7Gedeckt : Bool) : Option (Option Einordnung) :=
  seit fassung32 tag (if durchZ7Gedeckt then none else some .freiesGewerbe)

/-- **§ 32 Abs 6:** Versicherungsvermittlung als Ergänzung der Haupttätigkeit, erst nach Nachweisen und Registrierung.
    * @key 10007517/p32/abs6/satz1
    * @key 10007517/p32/abs6/satz2 -/
def versicherungsvermittlung (tag : Datum) (ergaenztHaupttaetigkeit nachweiseUndRegistrierung : Bool) : Option Bool :=
  seit fassung32 tag (ergaenztHaupttaetigkeit && nachweiseUndRegistrierung)

/-! ## § 33: Prüfung und Überwachung -/

/-- Wer prüfen oder überwachen will. -/
inductive Pruefer where
  /-- Zur Herstellung der betreffenden Anlage, Einrichtung oder Gegenstände berechtigt. -/
  | hersteller
  /-- Ingenieurbüro (§ 94 Z 69). -/
  | ingenieurbuero (imFachgebiet : Bool)
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis zu § 33 Abs 1. -/
inductive Pruefrecht where
  | darf
  | darfNicht
  /-- Ein anderes Gesetz bestimmt Anderes. -/
  | andereGesetze
  deriving DecidableEq, Repr

/-- **§ 33 Abs 1:** Nur Hersteller und im Fachgebiet Ingenieurbüros, sofern gesetzlich nicht anderes bestimmt ist.
    * @key 10007517/p33/abs1 -/
def pruefrecht (tag : Datum) (gesetzlichAnderesBestimmt : Bool) (p : Pruefer) : Option Pruefrecht :=
  seit fassung33 tag (if gesetzlichAnderesBestimmt then .andereGesetze else match p with
    | .hersteller => .darf
    | .ingenieurbuero im => if im then .darf else .darfNicht
    | .anderer => .darfNicht)

/-- Wer als Sicherheitsfachkraft tätig sein will. -/
inductive Sicherheitsfachkraft where
  /-- Ein in Abs 1 Genannter oder Unternehmensberater (§ 94 Z 74). -/
  | gewerbetreibender
  /-- Sicherheitstechnisches Zentrum mit den Merkmalen des § 1. -/
  | zentrum (merkmaleDesP1 : Bool)
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis zu § 33 Abs 2 Satz 1 und 2. -/
inductive Sicherheitsberechtigung where
  | berechtigt
  /-- Der Genannte hat die Fachkenntnisse nicht nachgewiesen: aus diesem Satz kein Recht. -/
  | ausDiesemSatzNicht
  deriving DecidableEq, Repr

/-- **§ 33 Abs 2 Satz 1 und 2:** Mit den Fachkenntnissen nach § 74 ASchG zur Tätigkeit berechtigt. Der Satz sagt, wer ‚auch … berechtigt‘ ist, nicht, dass sonst niemand darf.
    * @key 10007517/p33/abs2/satz1
    * @key 10007517/p33/abs2/satz2 -/
def sicherheitsfachkraft (tag : Datum) (wer : Sicherheitsfachkraft) (fachkenntnisseNachgewiesen : Bool) : Option Sicherheitsberechtigung :=
  seit fassung33 tag (if fachkenntnisseNachgewiesen && (match wer with
    | .gewerbetreibender => true
    | .zentrum m => m
    | .anderer => false) then .berechtigt else .ausDiesemSatzNicht)

/-- **§ 33 Abs 2 Satz 3:** Bei Ingenieurbüros ist die Tätigkeit nicht auf das Fachgebiet beschränkt.
    * @key 10007517/p33/abs2/satz3 -/
def fachgebietBeschraenkt (tag : Datum) (ingenieurbuero : Bool) : Option (Option Bool) :=
  seit fassung33 tag (if ingenieurbuero then some false else none)

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **§ 29:** Der Wortlaut geht vor, die Kriterien nur im Zweifel. -/
theorem wortlaut_vor :
    umfang29 heute .ja .nein = some .ja ∧ umfang29 heute .nein .ja = some .nein ∧ umfang29 heute .offen .ja = some .ja ∧
    umfang29 heute .offen .nein = some .nein ∧ umfang29 heute .offen .offen = some .offen ∧ umfang29 ⟨2002, 7, 31⟩ .ja .ja = none := by decide

/-- **§ 32 Abs 1:** Beispiele je Ziffer mit Bedingung. -/
theorem nebenrecht_beispiele :
    nebenrecht heute (.vorUndVollendung .ja) = some .ja ∧ nebenrecht heute (.vorUndVollendung .nein) = some .nein ∧
    nebenrecht heute (.werksvorrichtungen false) = some .nein ∧ nebenrecht heute .instandhaltung = some .ja ∧
    nebenrecht heute (.materialBeistellen true) = some .ja ∧ nebenrecht heute (.verpackungen false) = some .nein ∧
    nebenrecht heute (.montageWartung true) = some .ja ∧ nebenrecht heute .abfaelle = some .ja ∧ nebenrecht heute (.planen true) = some .ja ∧
    nebenrecht heute (.gesamtauftrag .ja true) = some .ja ∧ nebenrecht heute (.gesamtauftrag .ja false) = some .nein ∧
    nebenrecht heute (.gesamtauftrag .offen true) = some .offen ∧ nebenrecht heute (.warenhandel true) = some .nein ∧ nebenrecht heute (.warenhandel false) = some .ja ∧
    nebenrecht heute (.einfacheTaetigkeiten .nichtVorbehalten) = some .ja ∧ nebenrecht heute (.einfacheTaetigkeiten .nichtEinfach) = some .nein ∧
    nebenrecht heute (.einfacheTaetigkeiten .offen) = some .offen ∧ nebenrecht heute (.teilgewerbe .nein) = some .nein ∧
    nebenrecht heute (.werkverkehrGueter true) = some .nein ∧ nebenrecht heute (.werkverkehrGueter false) = some .ja ∧
    nebenrecht heute (.werkverkehrPersonen false false) = some .ja ∧ nebenrecht heute (.werkverkehrPersonen false true) = some .nein ∧
    nebenrecht heute (.werkverkehrPersonen true false) = some .nein ∧ nebenrecht heute (.ausschank true false false false) = some .ja ∧
    nebenrecht heute (.ausschank false false false false) = some .nein ∧ nebenrecht heute (.ausschank true true false false) = some .nein ∧
    nebenrecht heute (.ausschank true false true false) = some .nein ∧ nebenrecht heute (.ausschank true false false true) = some .nein := by decide

private def basis : Ergaenzung := ⟨.ja, 30000, 100000, true, 1500, 10000, .ziel (some ⟨2026, 12, 1⟩), ⟨2026, 11, 2⟩⟩

/-- **§ 32 Abs 1a:** Genau 30 und 15 Prozent sind zulässig, ein Cent mehr nicht. -/
theorem grenzen_einschliesslich :
    ergaenzungZulaessig heute basis = some .ja ∧ ergaenzungZulaessig heute { basis with ergaenzendImJahr := 30001 } = some .nein ∧
    ergaenzungZulaessig heute { basis with reglementierterAnteil := 1501 } = some .nein ∧
    ergaenzungZulaessig heute { basis with reglementiert := false, reglementierterAnteil := 9000 } = some .ja ∧
    ergaenzungZulaessig heute { basis with wirtschaftlichSinnvoll := .offen } = some .offen ∧
    ergaenzungZulaessig heute { basis with wirtschaftlichSinnvoll := .nein } = some .nein ∧
    ergaenzungZulaessig ⟨2017, 7, 17⟩ basis = none := by decide

/-- **§ 32 Abs 1a Satz 3:** Nach der Abnahme oder Kündigung zu spät; am selben Tag offen; ohne Ereignis rechtzeitig. -/
theorem beauftragung_bis_abnahme :
    ergaenzungZulaessig heute { basis with beauftragtAm := ⟨2026, 12, 2⟩ } = some .nein ∧
    ergaenzungZulaessig heute { basis with beauftragtAm := ⟨2026, 12, 1⟩ } = some .offen ∧
    ergaenzungZulaessig heute { basis with vertrag := .ziel none, beauftragtAm := ⟨2026, 12, 2⟩ } = some .ja ∧
    ergaenzungZulaessig heute { basis with vertrag := .dauer (some ⟨2026, 11, 1⟩) } = some .nein ∧
    ergaenzungZulaessig heute { basis with vertrag := .dauer none } = some .ja := by decide

/-- **§ 32 Abs 2 bis 5.** -/
theorem weitere_bedingungen :
    schwerpunktGewahrt heute .ja .nein = some .nein ∧ schwerpunktGewahrt heute .nein .ja = some .nein ∧ schwerpunktGewahrt heute .ja .ja = some .ja ∧
    schwerpunktGewahrt heute .ja .offen = some .offen ∧ fachkraefteGenuegen heute true false = some false ∧ fachkraefteGenuegen heute false false = some true ∧
    fachkraefteGenuegen heute true true = some true ∧ teilgewerbeArbeitnehmer heute true true = some true ∧ teilgewerbeArbeitnehmer heute true false = some false ∧
    teilgewerbeArbeitnehmer heute false true = some false ∧ bedrucken heute true .eigeneErzeugnisse = some .ja ∧
    bedrucken heute true (.gleichartigeZugekaufte .nein) = some .nein ∧ bedrucken heute true .andere = some .offen ∧
    bedrucken heute false .eigeneErzeugnisse = some .offen ∧ abfallGewerbe heute false = some (some .freiesGewerbe) ∧ abfallGewerbe heute true = some none := by decide

/-- **§ 32 Abs 6:** Beides nötig. -/
theorem vermittlung_erst_registriert :
    versicherungsvermittlung heute true true = some true ∧ versicherungsvermittlung heute true false = some false ∧
    versicherungsvermittlung heute false true = some false := by decide

/-- **§ 33:** Nur die Genannten, im Fachgebiet, sonst nicht. -/
theorem pruefen_nur :
    pruefrecht heute false .hersteller = some .darf ∧ pruefrecht heute false (.ingenieurbuero true) = some .darf ∧
    pruefrecht heute false (.ingenieurbuero false) = some .darfNicht ∧ pruefrecht heute false .anderer = some .darfNicht ∧
    pruefrecht heute true .anderer = some .andereGesetze ∧
    sicherheitsfachkraft heute .gewerbetreibender true = some .berechtigt ∧ sicherheitsfachkraft heute .gewerbetreibender false = some .ausDiesemSatzNicht ∧
    sicherheitsfachkraft heute (.zentrum true) true = some .berechtigt ∧ sicherheitsfachkraft heute (.zentrum false) true = some .ausDiesemSatzNicht ∧
    sicherheitsfachkraft heute .anderer true = some .ausDiesemSatzNicht ∧ fachgebietBeschraenkt heute true = some (some false) ∧ fachgebietBeschraenkt heute false = some none := by decide

/-- Jede Funktion antwortet erst ab dem Beginn der gelesenen Fassung: beide Grenztage. -/
theorem stichtage_nebenrechte32 :
    (((umfang29 ⟨2002, 7, 31⟩ .ja .ja).isNone && (umfang29 ⟨2002, 8, 1⟩ .ja .ja).isSome) &&
    ((nebenrecht ⟨2017, 7, 17⟩ .abfaelle).isNone && (nebenrecht ⟨2017, 7, 18⟩ .abfaelle).isSome) &&
    ((ergaenzungZulaessig ⟨2017, 7, 17⟩ basis).isNone && (ergaenzungZulaessig ⟨2017, 7, 18⟩ basis).isSome) &&
    ((schwerpunktGewahrt ⟨2017, 7, 17⟩ .ja .ja).isNone && (schwerpunktGewahrt ⟨2017, 7, 18⟩ .ja .ja).isSome) &&
    ((fachkraefteGenuegen ⟨2017, 7, 17⟩ true true).isNone && (fachkraefteGenuegen ⟨2017, 7, 18⟩ true true).isSome) &&
    ((teilgewerbeArbeitnehmer ⟨2017, 7, 17⟩ true true).isNone && (teilgewerbeArbeitnehmer ⟨2017, 7, 18⟩ true true).isSome) &&
    ((bedrucken ⟨2017, 7, 17⟩ true .andere).isNone && (bedrucken ⟨2017, 7, 18⟩ true .andere).isSome) &&
    ((abfallGewerbe ⟨2017, 7, 17⟩ true).isNone && (abfallGewerbe ⟨2017, 7, 18⟩ true).isSome) &&
    ((versicherungsvermittlung ⟨2017, 7, 17⟩ true true).isNone && (versicherungsvermittlung ⟨2017, 7, 18⟩ true true).isSome) &&
    ((pruefrecht ⟨2008, 2, 26⟩ false .hersteller).isNone && (pruefrecht ⟨2008, 2, 27⟩ false .hersteller).isSome) &&
    ((sicherheitsfachkraft ⟨2008, 2, 26⟩ .anderer true).isNone && (sicherheitsfachkraft ⟨2008, 2, 27⟩ .anderer true).isSome) &&
    ((fachgebietBeschraenkt ⟨2008, 2, 26⟩ true).isNone && (fachgebietBeschraenkt ⟨2008, 2, 27⟩ true).isSome)) = true := by decide

end AustrianLawLean.GewO.Nebenrechte32
