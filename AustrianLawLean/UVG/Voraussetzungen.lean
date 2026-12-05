/-!
# Unterhaltsvorschuss: Anspruch und Vorschussgründe (§§ 2, 3, 4, 20 UVG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Unterhaltsvorschußgesetz 1985 (UVG):
§ 2 (`NOR40047133`), § 3 (`NOR40108897`), § 4 (`NOR40108912`), § 20 (`NOR40047142`).

Zitate:
* **§ 2 Abs 1 Satz 1 UVG:** „Anspruch auf Vorschüsse haben minderjährige Kinder, die ihren gewöhnlichen
  Aufenthalt im Inland haben und entweder österreichische Staatsbürger oder staatenlos sind.“
* **§ 2 Abs 2 UVG:** „Ein Anspruch auf Vorschüsse besteht nicht, wenn das Kind 1. mit dem
  Unterhaltsschuldner im gemeinsamen Haushalt lebt oder 2. auf Grund einer Maßnahme der Sozialhilfe oder
  der vollen Erziehung nach dem öffentlichen Jugendwohlfahrtsrecht in einer Pflegefamilie, in einem Heim
  oder in einer sonstigen Einrichtung untergebracht ist.“
* **§ 3 UVG:** „Vorschüsse sind zu gewähren, wenn 1. für den gesetzlichen Unterhaltsanspruch ein im Inland
  vollstreckbarer Exekutionstitel besteht und 2. der Unterhaltsschuldner nach Eintritt der
  Vollstreckbarkeit den laufenden Unterhaltsbeitrag nicht zur Gänze leistet sowie das Kind glaubhaft
  macht (§ 11 Abs. 2), einen Exekutionsantrag nach § 294a EO oder, sofern der Unterhaltsschuldner offenbar
  keine Gehaltsforderung oder keine andere in fortlaufenden Bezügen bestehende Forderung hat, einen
  Exekutionsantrag auf bewegliche körperliche Sachen unter Berücksichtigung von § 372 EO eingebracht zu
  haben; […]“ (weiter: Auslandsfall mit Vollstreckungsantrag im Ausland).
* **§ 4 UVG:** „Vorschüsse sind auch zu gewähren, wenn 1. zwar die Voraussetzungen des § 3 Z 1 gegeben
  sind, aber die Führung einer Exekution nach § 3 Z 2 aussichtslos scheint, besonders weil im Inland ein
  Drittschuldner oder ein Vermögen, dessen Verwertung einen die laufenden Unterhaltsbeiträge deckenden
  Ertrag erwarten läßt, nicht bekannt ist; 2. die Festsetzung des Unterhaltsbeitrags überhaupt oder, falls
  der Exekutionstitel im Sinn des § 3 Z 1, gerechnet vom Zeitpunkt der Erlassung, älter als drei Jahre
  ist, die Erhöhung des Unterhaltsbeitrags aus Gründen auf Seite des Unterhaltsschuldners nicht gelingt,
  außer dieser ist nach seinen Kräften offenbar zu einer Unterhaltsleistung beziehungsweise einer höheren
  Unterhaltsleistung nicht imstande; 3. dem Unterhaltsschuldner auf Grund einer Anordnung in einem
  strafgerichtlichen Verfahren länger als einen Monat im Inland die Freiheit entzogen wird und er deshalb
  seine Unterhaltspflicht nicht erfüllen kann; 4. die Abstammung eines Kindes in erster Instanz
  festgestellt und ein Antrag auf Unterhaltsfestsetzung bereits eingebracht worden ist oder für den Fall
  der Feststellung der Abstammung des Kindes ein gerichtlicher Unterhaltsvergleich geschlossen worden
  ist.“
* **§ 20 Abs 1 UVG:** „Die Vorschüsse sind einzustellen 1. auf Antrag des Kindes (§ 9 Abs. 1), 2. auf
  Antrag des Unterhaltsschuldners, wenn er nachweist, daß er alle fälligen Unterhaltsbeiträge gezahlt und
  den Unterhaltsbeitrag für die kommenden zwei Monate entweder gleichfalls gezahlt oder zugunsten des
  Kindes gerichtlich erlegt hat (§ 1425 ABGB), 3. auf Antrag eines sonst Unterhaltspflichtigen, wenn er
  nachweist, daß er die Unterhaltsbeiträge des Unterhaltsschuldners regelmäßig voll leistet, oder 4. auf
  Antrag oder von Amts wegen, wenn a) eine der Voraussetzungen der Gewährung der Vorschüsse, ausgenommen
  die des § 3 Z 2, wegfällt, b) nach § 7 Abs. 1 die Vorschüsse zur Gänze zu versagen sind oder c) im Fall
  des § 4 Z 4 der Antrag auf Unterhaltsfestsetzung zurückgenommen wird oder der Unterhaltsvergleich seine
  Wirkung verliert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UVG §3"`, `"UVG §4"` und `"UVG §7"`, Gericht `Justiz` (je die ersten zehn
Treffer, §§ 3 und 7 mit Text). Was im Wortlaut der Rechtssätze steht:
* **RS0126246** (ECLI:AT:OGH0002:2010:RS0126246): „§ 3 Z 2 UVG idF BGBl I 2009/75 ist teleologisch dahin
  zu reduzieren, dass sich das Kind nicht die Voraussetzungen des § 3 Z 2 UVG dadurch erhalten kann, dass
  es „irgendwann“, also ohne konkreten Zusammenhang mit einem Vorschussantrag, einen Exekutionsantrag
  gestellt hat.“ Der Exekutionsantrag muss „grundsätzlich erfolgversprechend“ sein. Im Modell ist das ein
  Parameter (`exekutionBeantragt` gilt nur für einen tauglichen Antrag).
* **RS0135229** (ECLI:AT:OGH0002:2024:RS0135229): Die taugliche Exekutionsführung muss sich auf alle
  Unterhaltsbeiträge beziehen, für die Vorschüsse gewährt werden sollen, auch auf den Monat der
  Antragstellung (nicht modelliert).
* **RS0108900** (ECLI:AT:OGH0002:1997:RS0108900): Der Unterschied zwischen § 3 Z 2 und § 4 Z 1 UVG liege
  „nur darin, dass bei letzterem das Erfordernis des erfolglosen Versuchs einer Exekution wegfällt“. Das
  Modell trennt beide Gründe (`Grund.titel`, `Grund.aussichtslos`), beide setzen den Titel voraus
  (`titel_gruende_brauchen_titel`).
* **RS0076036** (ECLI:AT:OGH0002:1991:RS0076036): Bei Zutreffen des § 7 Abs 2 UVG kann das Kind „für die
  ersten sechs Monate des Freiheitsentzuges zwischen Vorschüssen gemäß § 3 oder § 4 Z 1, 2 oder 4 UVG
  einerseits und jenen nach § 4 Z 3 UVG wählen“. Das Modell liefert alle zutreffenden Gründe als Liste
  (`gruende`), die Wahl trifft das Kind.
* **RS0135356** (ECLI:AT:OGH0002:2025:RS0135356): Wem der Status eines Asylberechtigten rechtskräftig
  zuerkannt wurde, ist den in § 2 Abs 1 UVG genannten Anspruchsberechtigten gleichgestellt;
  **RS0142720** (ECLI:AT:OGH0002:2025:RS0142720): Gleiches gilt für subsidiär Schutzberechtigte. Im Modell
  das Feld `gleichgestellt`.

## Befunde

* **Titel ist Grundvoraussetzung der Titelvorschüsse (`titel_gruende_brauchen_titel`):** Ohne im Inland
  vollstreckbaren Exekutionstitel gibt es weder Vorschuss nach § 3 noch nach § 4 Z 1; § 4 Z 2 hat beim
  Titel eine Altersgrenze von drei Jahren (`festsetzung_titelalter_grenze`: 36 Monate genügen nicht, 37
  ja), und Haft (§ 4 Z 3) und Abstammungsverfahren (§ 4 Z 4) brauchen gar keinen Titel
  (`haft_ohne_titel`).
* **Haushalt mit dem Schuldner schließt aus (`haushalt_mit_schuldner_nie`):** Egal, welche Gründe
  vorliegen: Lebt das Kind mit dem Unterhaltsschuldner im gemeinsamen Haushalt, ist kein Vorschuss
  gewährbar (§ 2 Abs 2 Z 1); ebenso nicht bei Unterbringung nach Sozialhilfe oder voller Erziehung
  (`fremdunterbringung_nie`).
* **Zahlung allein stellt die Vorschüsse nicht ein (`zahlung_allein_stellt_nicht_ein`):** § 20 Abs 1
  Z 4 lit a nimmt § 3 Z 2 (Nichtzahlung und Exekutionsantrag) ausdrücklich aus; ob die Vorschüsse
  bestehen bleiben, hängt daher nicht davon ab, ob der Schuldner gerade zahlt. Er muss nach § 20 Abs 1
  Z 2 alle fälligen Beiträge zahlen und zwei Monate vorauszahlen oder erlegen, und einen Antrag stellen.
* **Beispiel (`beispiel_gruende`):** Jedes der fünf Gründe wird in Beispielen erreicht, auch das
  Zusammentreffen von Titel- und Haftvorschuss.

**Annahmen:** (1) Alter und Dauer in ganzen Monaten; „älter als drei Jahre“ heißt im Modell mehr als 36
Monate seit Erlassung; „länger als einen Monat“ Haft heißt mehr als ein Monat (tagesgenau nicht
modelliert; wer ganze Monate zählt und abrundet, sieht eine Haft von einem Monat und zehn Tagen als einen
Monat und damit nicht als Grund, obwohl sie länger als einen Monat dauert: die Eingabe `haftMonate` ist
dann aufzurunden). (2) § 3 Z 2 und § 4 Z 1 sind nach dem Wortlaut gelesen; dass der Schuldner im Fall des
§ 4 Z 1 den Unterhalt nicht zahlt, steht dort nicht ausdrücklich (sonst gäbe es keinen Bedarf). (3) Die
Fragen, ob der Antrag tauglich war, ob die Festsetzung „aus Gründen auf Seite des Unterhaltsschuldners“ nicht
gelingt, und ob die Exekution „aussichtslos scheint“, sind Eingaben (Wahrscheinlichkeitsurteile des
Gerichts).

## Nicht modelliert

* Auslandsfälle des § 3 Z 2 (Vollstreckung nach dem Übereinkommen 1969, Auslandsunterhaltsgesetz), § 2
  Abs 1 Satz 2 (Dienstpflicht im Ausland), Glaubhaftmachung (§ 11 Abs 2), Zuständigkeit und Verfahren
  (§§ 9 bis 17), Rechtsmittel (§ 15), Versagen nach § 7 (siehe `UVG/Hoehe.lean`).
* § 7 Abs 3 (Vorschuss nicht deshalb versagt, weil ein sonst Unterhaltspflichtiger besteht): Das Modell
  fragt nirgends nach einem sonst Unterhaltspflichtigen, das Ergebnis hängt davon also nicht ab.
* Die Wahl zwischen Titel- und Haftvorschuss (RS0076036) und das Wieder-in-Geltung-Setzen nach § 7
  Abs 2 (RS0143795), § 4 Z 5 (aufgehoben).
* Die Einstellung auf Antrag nach § 20 Abs 1 Z 1 bis 3 (die Anträge sind Eingaben, hier nur als
  Zusammenfassung `einzustellen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UVG.Voraussetzungen

/-- Staatsangehörigkeit des Kindes (§ 2 Abs 1 UVG). -/
inductive Staat where
  | oesterreichisch
  | staatenlos
  | sonstige
  deriving DecidableEq, Repr

/-- Das Kind (§ 2 UVG). `gleichgestellt`: asylberechtigt oder subsidiär schutzberechtigt (OGH
    RS0135356, RS0142720: den Anspruchsberechtigten des § 2 Abs 1 gleichgestellt). -/
structure Kind where
  /-- § 2 Abs 1: minderjährig. -/
  minderjaehrig : Bool
  /-- § 2 Abs 1: gewöhnlicher Aufenthalt im Inland. -/
  aufenthaltInland : Bool
  /-- § 2 Abs 1: Staatsangehörigkeit. -/
  staat : Staat
  /-- Asylberechtigt oder subsidiär schutzberechtigt (RS0135356, RS0142720). -/
  gleichgestellt : Bool := false
  /-- § 2 Abs 2 Z 1: lebt im gemeinsamen Haushalt mit dem Unterhaltsschuldner. -/
  imHaushaltMitSchuldner : Bool := false
  /-- § 2 Abs 2 Z 2: wegen Sozialhilfe oder voller Erziehung in Pflegefamilie, Heim oder Einrichtung. -/
  fremduntergebracht : Bool := false
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 2 UVG: Das Kind ist anspruchsberechtigt (noch ohne Vorschussgrund). -/
def anspruchsberechtigt (k : Kind) : Bool :=
  k.minderjaehrig && k.aufenthaltInland &&
    (k.staat == .oesterreichisch || k.staat == .staatenlos || k.gleichgestellt) &&
    !k.imHaushaltMitSchuldner && !k.fremduntergebracht

/-- Die Lage des Unterhaltsanspruchs (§§ 3, 4 UVG). -/
structure Lage where
  /-- § 3 Z 1: Alter des im Inland vollstreckbaren Exekutionstitels in Monaten seit Erlassung;
      `none`: kein solcher Titel. -/
  titelAlterMonate : Option Nat := none
  /-- § 3 Z 2: Der Schuldner leistet den laufenden Unterhaltsbeitrag nach Eintritt der
      Vollstreckbarkeit nicht zur Gänze. -/
  schuldnerZahltNichtGanz : Bool := false
  /-- § 3 Z 2: Das Kind macht glaubhaft, einen (tauglichen, RS0126246) Exekutionsantrag nach § 294a EO
      oder auf bewegliche Sachen eingebracht zu haben. -/
  exekutionBeantragt : Bool := false
  /-- § 4 Z 1: Die Führung der Exekution scheint aussichtslos. -/
  exekutionAussichtslos : Bool := false
  /-- § 4 Z 2: Die Festsetzung (kein Titel) oder die Erhöhung (Titel älter als drei Jahre) des
      Unterhaltsbeitrags gelingt aus Gründen auf Seite des Schuldners nicht. -/
  festsetzungOderErhoehungGescheitert : Bool := false
  /-- § 4 Z 2 letzter Halbsatz: Der Schuldner ist nach seinen Kräften offenbar zu einer (höheren)
      Unterhaltsleistung nicht imstande. -/
  schuldnerOffenbarUnfaehig : Bool := false
  /-- § 4 Z 3: Dauer der Freiheitsentziehung im Inland in Monaten. -/
  haftMonate : Nat := 0
  /-- § 4 Z 3: Der Schuldner kann deshalb seine Unterhaltspflicht nicht erfüllen. -/
  haftHindertZahlung : Bool := false
  /-- § 4 Z 4: Die Abstammung ist in erster Instanz festgestellt. -/
  abstammungErsterInstanz : Bool := false
  /-- § 4 Z 4: Ein Antrag auf Unterhaltsfestsetzung ist bereits eingebracht. -/
  festsetzungsantragEingebracht : Bool := false
  /-- § 4 Z 4: Für den Fall der Feststellung der Abstammung ist ein gerichtlicher Unterhaltsvergleich
      geschlossen. -/
  vergleichFuerFeststellung : Bool := false
  deriving DecidableEq, Repr

/-- Die Vorschussgründe: § 3 (Titelvorschuss) und § 4 Z 1 bis 4. -/
inductive Grund where
  /-- § 3: Titel, Nichtzahlung und Exekutionsantrag. -/
  | titel
  /-- § 4 Z 1: Titel, Exekution aussichtslos. -/
  | aussichtslos
  /-- § 4 Z 2: Festsetzung oder Erhöhung gelingt nicht. -/
  | festsetzung
  /-- § 4 Z 3: Haft des Schuldners im Inland länger als ein Monat. -/
  | haft
  /-- § 4 Z 4: Abstammung festgestellt, Antrag oder Vergleich. -/
  | abstammung
  deriving DecidableEq, Repr

/-- Der Grund liegt vor (§ 3, § 4 Z 1 bis 4 UVG). Z 2: Ohne Titel genügt das Scheitern der Festsetzung,
    mit Titel nur, wenn er älter als 36 Monate ist und die Erhöhung scheitert; beide Male außer dem
    offenbar leistungsunfähigen Schuldner. -/
def Grund.gilt : Grund → Lage → Bool
  | .titel, l => l.titelAlterMonate.isSome && l.schuldnerZahltNichtGanz && l.exekutionBeantragt
  | .aussichtslos, l => l.titelAlterMonate.isSome && l.exekutionAussichtslos
  | .festsetzung, l =>
      (match l.titelAlterMonate with
        | none => l.festsetzungOderErhoehungGescheitert
        | some m => decide (36 < m) && l.festsetzungOderErhoehungGescheitert) &&
      !l.schuldnerOffenbarUnfaehig
  | .haft, l => decide (1 < l.haftMonate) && l.haftHindertZahlung
  | .abstammung, l =>
      l.abstammungErsterInstanz && (l.festsetzungsantragEingebracht || l.vergleichFuerFeststellung)

/-- Alle zutreffenden Vorschussgründe. -/
def gruende (l : Lage) : List Grund :=
  [Grund.titel, .aussichtslos, .festsetzung, .haft, .abstammung].filter (·.gilt l)

/-- Ergebnis der Prüfung nach §§ 2 bis 4. `keinAnspruchNach2` und `keinVorschussgrund` sind
    ausdrücklich keine Gewährung. -/
inductive Ergebnis where
  /-- Anspruchsberechtigt und mindestens ein Grund liegt vor (alle zutreffenden genannt). -/
  | gewaehrbar (gruende : List Grund)
  /-- Das Kind ist nach § 2 nicht anspruchsberechtigt. -/
  | keinAnspruchNach2
  /-- Anspruchsberechtigt, aber kein Grund nach §§ 3, 4 liegt vor. -/
  | keinVorschussgrund
  deriving DecidableEq, Repr

/-- Prüfung der Voraussetzungen der Gewährung (§§ 2 bis 4 UVG). -/
def pruefe (k : Kind) (l : Lage) : Ergebnis :=
  if anspruchsberechtigt k then
    match gruende l with
    | [] => .keinVorschussgrund
    | gs => .gewaehrbar gs
  else .keinAnspruchNach2

/-- § 20 Abs 1 Z 4 lit a mit Abs 2: Die Voraussetzungen bestehen weiter. Die Voraussetzungen des § 3 Z 2
    (Nichtzahlung, Exekutionsantrag) bleiben außer Betracht; die Prüfung rechnet sie als gegeben. -/
def bestehtWeiter (k : Kind) (l : Lage) : Bool :=
  anspruchsberechtigt k &&
    !(gruende { l with schuldnerZahltNichtGanz := true, exekutionBeantragt := true }).isEmpty

/-- Anträge und Gründe nach § 20 Abs 1 Z 1 bis 3. -/
structure Einstellungsantraege where
  /-- Z 1: Antrag des Kindes. -/
  kind : Bool := false
  /-- Z 2: Antrag des Schuldners mit Nachweis (alles gezahlt, zwei Monate voraus gezahlt oder erlegt). -/
  schuldnerMitNachweis : Bool := false
  /-- Z 3: Antrag eines sonst Unterhaltspflichtigen mit Nachweis. -/
  sonstUnterhaltspflichtigerMitNachweis : Bool := false
  /-- Z 4 lit b: Die Vorschüsse sind nach § 7 Abs 1 zur Gänze zu versagen. -/
  ganzVersagen : Bool := false
  deriving DecidableEq, Repr

/-- § 20 Abs 1: Die Vorschüsse sind einzustellen (Z 1 bis 3, Z 4 lit a und b). Z 4 lit c nicht
    modelliert. -/
def einzustellen (k : Kind) (l : Lage) (a : Einstellungsantraege) : Bool :=
  a.kind || a.schuldnerMitNachweis || a.sonstUnterhaltspflichtigerMitNachweis ||
    a.ganzVersagen || !bestehtWeiter k l

/-- Ohne Titel gibt es weder einen Titelvorschuss (§ 3) noch einen Vorschuss nach § 4 Z 1 (RS0108900:
    § 4 Z 1 ist Sonderfall zu § 3). -/
theorem titel_gruende_brauchen_titel (l : Lage) (h : l.titelAlterMonate = none) :
    Grund.titel.gilt l = false ∧ Grund.aussichtslos.gilt l = false := by
  simp [Grund.gilt, h]

/-- Lebt das Kind mit dem Unterhaltsschuldner im gemeinsamen Haushalt, gibt es nie einen Vorschuss,
    welche Gründe auch vorliegen (§ 2 Abs 2 Z 1 UVG). -/
theorem haushalt_mit_schuldner_nie (k : Kind) (l : Lage) (h : k.imHaushaltMitSchuldner = true) :
    pruefe k l = .keinAnspruchNach2 := by
  simp [pruefe, anspruchsberechtigt, h]

/-- Ebenso bei Unterbringung nach Sozialhilfe oder voller Erziehung (§ 2 Abs 2 Z 2 UVG). -/
theorem fremdunterbringung_nie (k : Kind) (l : Lage) (h : k.fremduntergebracht = true) :
    pruefe k l = .keinAnspruchNach2 := by
  simp [pruefe, anspruchsberechtigt, h]

/-- Befund: Wer nach § 2 nicht anspruchsberechtigt ist, bekommt in keinem Fall den Vorschuss, auch
    wenn alle Gründe vorliegen. -/
theorem ohne_anspruch_nie_gewaehrbar (k : Kind) (l : Lage) (h : anspruchsberechtigt k = false) (gs : List Grund) :
    pruefe k l ≠ .gewaehrbar gs := by
  simp [pruefe, h]

/-- Grenze beim Titelalter (§ 4 Z 2): Bei einem Titel von genau 36 Monaten gibt es keinen
    Vorschuss nach Z 2, bei 37 Monaten (und gescheiterter Erhöhung) schon. -/
theorem festsetzung_titelalter_grenze :
    Grund.festsetzung.gilt { titelAlterMonate := some 36, festsetzungOderErhoehungGescheitert := true } = false ∧
    Grund.festsetzung.gilt { titelAlterMonate := some 37, festsetzungOderErhoehungGescheitert := true } = true ∧
    Grund.festsetzung.gilt { festsetzungOderErhoehungGescheitert := true } = true ∧
    Grund.festsetzung.gilt { festsetzungOderErhoehungGescheitert := true, schuldnerOffenbarUnfaehig := true } = false := by
  decide

/-- Haft und Abstammungsverfahren brauchen keinen Titel (§ 4 Z 3 und Z 4). -/
theorem haft_ohne_titel :
    Grund.haft.gilt { haftMonate := 6, haftHindertZahlung := true } = true ∧
    Grund.haft.gilt { haftMonate := 1, haftHindertZahlung := true } = false ∧
    Grund.abstammung.gilt { abstammungErsterInstanz := true, festsetzungsantragEingebracht := true } = true ∧
    Grund.abstammung.gilt { festsetzungsantragEingebracht := true } = false := by
  decide

/-- Befund (§ 20 Abs 1 Z 4 lit a: „ausgenommen die des § 3 Z 2“): Ob der Schuldner gerade zahlt,
    ändert nichts daran, ob die Voraussetzungen weiter bestehen. -/
theorem zahlung_allein_stellt_nicht_ein (k : Kind) (l : Lage) (b : Bool) :
    bestehtWeiter k { l with schuldnerZahltNichtGanz := b } = bestehtWeiter k l := by
  rfl

/-- Ebenso für den Exekutionsantrag (er fällt unter dieselbe Ausnahme). -/
theorem exekutionsantrag_allein_stellt_nicht_ein (k : Kind) (l : Lage) (b : Bool) :
    bestehtWeiter k { l with exekutionBeantragt := b } = bestehtWeiter k l := by
  rfl

/-- Ein Kind, das alle Annahmen der Sätze erfüllt: minderjährig, Inland, österreichisch. -/
def beispielKind : Kind := { minderjaehrig := true, aufenthaltInland := true, staat := .oesterreichisch }

/-- Nicht-Leerheit und alle Ausgänge: Jeder der fünf Gründe liegt in einem Beispiel vor, ebenso
    `keinVorschussgrund`, `keinAnspruchNach2` und das Zusammentreffen von Titel- und Haftvorschuss. -/
theorem beispiel_gruende :
    pruefe beispielKind { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }
      = .gewaehrbar [.titel] ∧
    pruefe beispielKind { titelAlterMonate := some 12, exekutionAussichtslos := true }
      = .gewaehrbar [.aussichtslos] ∧
    pruefe beispielKind { festsetzungOderErhoehungGescheitert := true } = .gewaehrbar [.festsetzung] ∧
    pruefe beispielKind { haftMonate := 8, haftHindertZahlung := true } = .gewaehrbar [.haft] ∧
    pruefe beispielKind { abstammungErsterInstanz := true, vergleichFuerFeststellung := true }
      = .gewaehrbar [.abstammung] ∧
    pruefe beispielKind { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true,
                          haftMonate := 8, haftHindertZahlung := true } = .gewaehrbar [.titel, .haft] ∧
    pruefe beispielKind { titelAlterMonate := some 12 } = .keinVorschussgrund ∧
    pruefe { beispielKind with imHaushaltMitSchuldner := true }
      { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }
      = .keinAnspruchNach2 ∧
    pruefe { beispielKind with staat := .sonstige }
      { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }
      = .keinAnspruchNach2 ∧
    pruefe { beispielKind with staat := .sonstige, gleichgestellt := true }
      { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }
      = .gewaehrbar [.titel] := by
  decide

/-- Beispiele zur Einstellung (§ 20): Zahlt der Schuldner nur gerade, besteht der Vorschuss weiter;
    auf Antrag des Kindes, oder wenn der Titel wegfällt, wird eingestellt. -/
theorem beispiel_einstellung :
    let l : Lage := { titelAlterMonate := some 12, schuldnerZahltNichtGanz := false, exekutionBeantragt := true }
    einzustellen beispielKind l {} = false ∧
    einzustellen beispielKind l { kind := true } = true ∧
    einzustellen beispielKind { l with titelAlterMonate := none } {} = true ∧
    einzustellen { beispielKind with minderjaehrig := false } l {} = true := by
  decide

end AustrianLawLean.UVG.Voraussetzungen
