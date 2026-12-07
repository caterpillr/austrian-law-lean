import AustrianLawLean.KfzStG.Steuersatz

/-!
# Kraftfahrzeugsteuer: Steuergegenstand, Schuldner, Befreiungen und Dauer (§§ 1 bis 4 KfzStG 1992)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (und vom 2. Jänner 2027, unverändert), CC BY 4.0. KfzStG 1992 § 1 (`NOR40268811`), § 2 (`NOR40268866`), § 3 (`NOR12051642`),
§ 4 (`NOR12051643`). Gesetzesnummer 10004742.

Zitate:
* **§ 1 Abs 1 KfzStG:** „Der Kraftfahrzeugsteuer unterliegen 1. in einem inländischen Zulassungsverfahren zum Verkehr zugelassene Kraftfahrzeuge a) deren höchstes zulässiges
  Gesamtgewicht mehr als 3,5 Tonnen beträgt; b) die kraftfahrrechtlich als Zugmaschine oder Motorkarren genehmigt sind; c) wenn und solange für diese eine 
  Kraftfahrzeug-Haftpflichtversicherung, auf die § 6 des Versicherungssteuergesetzes 1953 (VersStG 1953), BGBl. Nr. 133/1953, anzuwenden ist, nicht besteht; 2. in einem ausländischen
  Zulassungsverfahren zum Verkehr zugelassene Kraftfahrzeuge, die auf Straßen mit öffentlichem Verkehr im Inland verwendet werden; 3. Kraftfahrzeuge, die auf Straßen mit
  öffentlichem Verkehr im Inland ohne die kraftfahrrechtlich erforderliche Zulassung verwendet werden (widerrechtliche Verwendung).“
* **§ 1 Abs 2 KfzStG:** „1. Anhänger mit einem höchsten zulässigen Gesamtgewicht von mehr als 3,5 Tonnen gelten als Kraftfahrzeuge im Sinne dieses Gesetzes. 2. Übersteigt
  die Anzahl der Anhänger die Anzahl der ziehenden steuerpflichtigen Kraftfahrzeuge mit einem höchsten zulässigen Gesamtgewicht von mehr als 3,5 Tonnen desselben
  Steuerschuldners (überzählige Anhänger), sind jene Anhänger steuerfrei, die die niedrigere Bemessungsgrundlage aufweisen. Die Feststellung, ob überzählige Anhänger
  vorhanden sind, hat jeweils auf den 1. Tag eines Kalendermonats zu erfolgen. Anhänger, die von einem Kraftfahrzeug eines anderen Steuerschuldners gezogen werden, sind bei
  der Feststellung, ob überzählige Anhänger vorhanden sind, nicht zu berücksichtigen; für sie ist die Steuer für den Kalendermonat, in dem die Verwendung erfolgt, zu erheben.“
* **§ 2 Abs 1 KfzStG** (Auszug): „Von der Steuer sind befreit: 1. Kraftfahrzeuge, die für den Bund oder eine andere Gebietskörperschaft zugelassen und zur Verwendung im
  Bereich des öffentlichen Sicherheitsdienstes oder der Justizwache bestimmt sind, sowie Heeresfahrzeuge; 2. Kraftfahrzeuge, die ausschließlich oder vorwiegend für die
  Feuerwehr, für den Rettungsdienst oder als Krankenwagen bestimmt sind; 3. Kraftfahrzeuge, die mit Probefahrtkennzeichen oder mit Überstellungskennzeichen benützt werden;
  4. Kraftfahrzeuge der Klassen M2 und M3 (Omnibusse) sowie Kraftfahrzeuge, die ausschließlich oder vorwiegend im Mietwagen- oder Taxigewerbe verwendet werden; 5.
  Invalidenkraftfahrzeuge; 6. Kraftfahrzeuge der Klassen L1e, L2e, L3e, L4e und L5e (Krafträder), deren Hubraum 100 Kubikzentimeter nicht übersteigt; 7. Zugmaschinen und
  Motorkarren, die ausschließlich oder vorwiegend in land- und forstwirtschaftlichen Betrieben verwendet werden und ausschließlich von jenen gezogene Anhänger; 8.
  kraftfahrrechtlich als selbstfahrende Arbeitsmaschine und als Anhänger-Arbeitsmaschine genehmigte Fahrzeuge; 9. Elektrisch angetriebene Kraftfahrzeuge gemäß § 1 Abs. 1 Z 1
  sowie der Klassen L1e, L2e, L3e, L4e und L5e (Krafträder), deren Leistung des Elektromotors in Kilowatt 4 Kilowatt nicht übersteigt. Kraftfahrzeuge gemäß § 1 Abs. 1 Z 1
  lit. c sind von der Befreiung insoweit umfasst, als diese auch die Voraussetzungen nach § 1 Abs. 1 Z 1 lit. a oder b erfüllen; 10. Kraftfahrzeuge, für die die
  Bescheinigung der Zulassung und die Kennzeichentafeln bei der zuständigen Behörde hinterlegt werden, – bei Fahrzeugen, deren höchstes zulässiges Gesamtgewicht mehr als 3,5
  Tonnen beträgt, für einen Zeitraum von mindestens zehn Tagen, – bei anderen Fahrzeugen für einen Zeitraum von mindestens 45 Tagen; der Tag, an dem die Hinterlegung
  erfolgt, und der Tag der Wiederausfolgung werden nicht in die Frist einbezogen. […] 12. Kraftfahrzeuge, die ausschließlich für Menschen mit Behinderung zugelassen sind
  und von diesen zur persönlichen Fortbewegung verwendet werden müssen, unter folgenden Voraussetzungen: a) Überreichung einer Abgabenerklärung an das Finanzamt. Bei
  Erfüllung aller Voraussetzungen entsteht der Anspruch auf Steuerfreiheit mit der Überreichung der Abgabenerklärung; […] b) Nachweis der Behinderung durch – einen
  Ausweis gemäß § 29b der Straßenverkehrsordnung 1960 oder – einen Eintrag der Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel oder der Blindheit im
  Behindertenpass gemäß § 40 ff. Bundesbehindertengesetz, BGBl. Nr. 283/1990 in der geltenden Fassung; c) vorwiegende Verwendung des Kraftfahrzeuges zur persönlichen
  Fortbewegung des Menschen mit Behinderung und für Fahrten, die Zwecken des Menschen mit Behinderung und seiner Haushaltsführung dienen; d) die Steuerbefreiung steht nur
  für ein Kraftfahrzeug zu. Unter einem Wechselkennzeichen zum Verkehr zugelassene Kraftfahrzeuge werden von der Steuerbefreiung miterfasst; […] 14. in einem inländischen
  Zulassungsverfahren zugelassene Kraftfahrzeuge mit einem höchsten zulässigen Gesamtgewicht von mehr als 3,5 Tonnen in dem Kalendermonat, in welchem diese ausschließlich
  im Vor- und Nachlaufverkehr zum kombinierten Verkehr Straße/Schiene für die Zustellung und Abholung von Containern von mindestens 20 Fuß Länge, von auswechselbaren
  Aufbauten oder von bahnbeförderten Anhängern verwendet werden. Ein Vor- oder Nachlaufverkehr liegt nur dann vor, wenn von der Be- oder Entladestelle der nächstgelegene
  technisch geeignete inländische Ver- oder Entladebahnhof benützt wird.“
* **§ 3 KfzStG:** „Steuerschuldner ist 1. bei einem in einem inländischen Zulassungsverfahren zugelassenen Kraftfahrzeug die Person, für die das Kraftfahrzeug zugelassen ist;
  2. in allen anderen Fällen die Person, die das Kraftfahrzeug auf Straßen mit öffentlichem Verkehr im Inland verwendet.“
* **§ 4 KfzStG:** „(1) Die Steuerpflicht dauert: 1. Für ein in einem inländischen Zulassungsverfahren zugelassenes Kraftfahrzeug vom Tag der Zulassung bis zum Tag, an dem
  die Zulassung endet; 2. für ein in einem ausländischen Zulassungsverfahren zugelassenes Kraftfahrzeug vom Tag des Grenzeintrittes bis zum Tag des Grenzaustrittes; 3. bei
  widerrechtlicher Verwendung (§ 1 Z 3) eines Kraftfahrzeuges vom Beginn des Kalendermonates, in dem die Verwendung einsetzt, bis zum Ablauf des Kalendermonates, in dem die
  Verwendung endet. (2) Wird ein steuerbefreites Kraftfahrzeug steuerpflichtig, so beginnt die Steuerpflicht mit dem Tag, an dem der Befreiungsgrund wegfällt. (3) Kommt es zu
  einer Änderung der für die Steuerbemessung maßgeblichen Verhältnisse, so ist dies ab dem Tag der Änderung zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KfzStG 1992 §1" --gericht Vwgh` (5 Treffer), `"KfzStG 1992 §2"` (11 Treffer, zehn gesichtet), `"KfzStG 1992 §3"` (1 Treffer), `"KfzStG 1992 §4"` (2 Treffer).
* **VwGH 2005/16/0282, 18. 5. 2006 (RS 2, `ECLI:AT:VWGH:2006:2005160282.X02`) und VwGH 2010/16/0056, 17. 10. 2012 (RS 1, `ECLI:AT:VWGH:2012:2010160056.X01`) zu § 1 Abs 2:** „Kraftfahrzeug eines
  anderen Steuerschuldners“ ist ‚richtlinienkonform‘ auszulegen als Kraftfahrzeug eines anderen Steuerschuldners, der auf Grund des Gemeinschaftsrechts mit einer Kraftfahrzeugsteuer belastet ist (2005/16/0282); gemietete Anhänger, die nicht für den Mieter zugelassen sind, erfasst die Begünstigung für überzählige Anhänger nicht, weil der Mieter dafür nicht als Steuerschuldner in Betracht kommt (2010/16/0056, sinngemäß). Das Modell hat dafür die Eingabe, ob ein Anhänger von einem Fahrzeug eines anderen Steuerschuldners gezogen wird (`KfzStG.Berechnung`).
* **VwGH 97/16/0295, 7. 12. 2000 (RS 1, `ECLI:AT:VWGH:2000:1997160295.X01`) zu § 2 Abs 1 Z 14:** Befreit ist nur die Fahrt zu einem im Inland gelegenen Bahnhof; die Beladung auf die Bahn oder die Entladung von der Bahn muss in einem österreichischen Bahnhof erfolgen (sinngemäß). Das Modell hat dafür die Bedingung `nurInlaendischerBahnhof`.
* **VwGH 2006/11/0211, 18. 12. 2006 (RS 1) und weitere zu § 2 Abs 1 Z 12 lit b:** die Eintragung der „Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel“ im Behindertenpass ist einer der Nachweise der
  Behinderung; der Behindertenpass nach § 40 BBG 1990 ist Voraussetzung. Im Modell ist der Nachweis eine Bedingung (`Behinderung.nachweis`), die Beurteilung der Eintragung liegt bei der Behörde.
* **VwGH 2011/16/0221, 21. 11. 2013 (RS 1 und 2, `ECLI:AT:VWGH:2013:2011160221.X01` und `.X02`) zu § 1 Abs 1 Z 3 und § 4 Abs 1 Z 3:** RS 1: Die Frist des § 82 Abs 8 KFG ist auf das Fahrzeug bezogen, nicht auf die Verwendung
  durch eine Person; RS 2: die Jahresfrist des § 79 KFG beginnt bei Verbringung ins Ausland und neuerlicher Einbringung desselben Fahrzeugs neu zu laufen (beides zur Abgrenzung der widerrechtlichen Verwendung). Das Modul bildet nur das Ergebnis ab (`Zulassung.keine`),
  nicht die Fristen des KFG.
* Zu § 2 Abs 1 Z 9 (elektrisch angetriebene Fahrzeuge): kein Treffer (`KfzStG 1992 §2 Abs1 Z9`, Vwgh 0 Treffer); die Lesart unten ist durch keine Rechtsprechung gedeckt.

## Befunde

* **Das KfzStG trifft Pkw nur ausnahmsweise (`pkw_mit_haftpflicht_nicht_steuerbar`, `pkw_ohne_haftpflicht_steuerbar`):** Ein inländisch zugelassener Pkw bis 3,5 t mit Haftpflichtversicherung, auf die § 6
  VersStG anzuwenden ist, unterliegt nicht der Kraftfahrzeugsteuer; er zahlt stattdessen die motorbezogene Versicherungssteuer. Dasselbe gilt für Krafträder und die übrigen Kraftfahrzeuge bis 3,5 t
  mit Ausnahme der Zugmaschinen und Motorkarren (die der motorbezogenen Versicherungssteuer nicht unterliegen, § 6 Abs 1 Z 3 VersStG); sie zahlen die Kraftfahrzeugsteuer nur ohne diese Versicherung. Besteht keine solche Versicherung, gilt die Kraftfahrzeugsteuer nach
  § 1 Abs 1 Z 1 lit c. Ein Kraftfahrzeug mit ausländischem Kennzeichen unterliegt der Steuer immer, solange es auf Straßen mit öffentlichem Verkehr im Inland verwendet wird (`auslaendisch_steuerbar`).
  „Nicht steuerbar“ und „befreit“ sind verschieden (`Ergebnis`): Der Pkw mit Haftpflichtversicherung ist nicht steuerbar, der Taxi-Pkw ohne Versicherung ist befreit.
* **Anhänger bis 3,5 t sind nie steuerpflichtig (`anhaenger_bis_3_5_nicht_steuerbar`),** auch nicht ohne Zulassung oder mit ausländischem Kennzeichen: Nur Anhänger über 3,5 t „gelten als Kraftfahrzeuge im Sinne
  dieses Gesetzes“ (§ 1 Abs 2 Z 1).
* **Nach der Lesart des Modells (Annahme 1) sind elektrisch angetriebene Lkw und Zugmaschinen befreit, ein Elektro-Pkw ohne Haftpflichtversicherung aber nicht (`elektro_lkw_befreit`, `elektro_pkw_ohne_versicherung_nicht_befreit`):**
  Bei Krafträdern hängt die Befreiung an 4 kW (`elektrokraftrad_grenze_4_kw`).
* **Behinderung (Z 12): alle Voraussetzungen müssen zusammentreffen (`behinderung_nur_mit_allen`),** auch die Beschränkung auf ein Fahrzeug je Person; ein Wechselkennzeichen wird mit erfasst.
* **Hinterlegung der Kennzeichentafeln befreit je nach Gewicht (`hinterlegung_schwellen`):** bei mehr als 3,5 t schon ab zehn Tagen, bei anderen Fahrzeugen erst ab 45 Tagen; Hinterlegungs- und Rückgabetag zählen nicht mit
  (`hinterlegungstage_ohne_randtage`).
* **Widerrechtliche Verwendung wird nach Kalendermonaten besteuert (`widerrechtlich_ganze_monate`):** ein einziger Tag der Verwendung begründet die Steuer für den ganzen Monat, anders als bei zugelassenen Fahrzeugen
  (`inland_tagesgenau`).

**Annahmen und Lesarten:** (1) § 2 Abs 1 Z 9: „deren Leistung des Elektromotors in Kilowatt 4 Kilowatt nicht übersteigt“ bezieht das Modell nur auf die Krafträder, nicht auf die Fahrzeuge „gemäß § 1 Abs. 1 Z 1“;
sonst wäre kein Elektro-Lkw befreit (ein Elektro-Lkw hat mehr als 4 kW). Lit-c-Fahrzeuge (ohne Haftpflichtversicherung) sind nur befreit, wenn sie zugleich lit a oder b erfüllen (Satz 2); ein elektrischer Pkw ohne
Versicherung erfüllt weder lit a noch lit b. Rechtsprechung: keine (siehe oben). (2) Die Dauer nach § 4 Abs 1 Z 1 und 2 zählt den Tag der Zulassung (des Grenzeintritts) und den Tag, an dem sie enden, mit; angefangene Tage zählen als volle Tage (sinngemäß, § 5 Abs 5). (3) Die Anhänger über 3,5 t gelten nur dann als überzählig, wenn sie nicht von einem Fahrzeug eines anderen Steuerschuldners gezogen werden; dann ist die Steuer für den Monat der Verwendung zu erheben
(`KfzStG.Berechnung`).

**Definitionssätze (ausgewiesen):** `behinderung_nur_mit_allen`, `nicht_steuerbar_ergebnis`, `elektro_lkw_befreit`, `elektro_pkw_ohne_versicherung_nicht_befreit`, `elektrokraftrad_grenze_4_kw`, `hinterlegung_schwellen`, `hinterlegungstage_ohne_randtage`, `widerrechtlich_ganze_monate` und `inland_tagesgenau` entfalten die Definitionen und prüfen den Wortlaut an Zahlen; die Aussage steckt im Wortlaut des Gesetzes, nicht im Beweis. Die übrigen Sätze (Obergrenzen, Monotonie, Summen, Unterschiede der Fassungen) sind eigene Aussagen über die Rechenregeln.

## Nicht modelliert

* Die Anzeige- und Aufzeichnungspflichten und die Steuererklärung (§ 6 Abs 1, 2, 4), die Bekanntgabe beim Grenzübertritt (§ 6 Abs 5); die Aufhebung der Zulassung wegen Nichtzahlung (§ 8); § 2 Abs 1 Z 11 (Staatsverträge und Gegenseitigkeit) nur
  als Eingabe `staatsvertrag`.
* Die Fassung des KFG, die „zugelassen“, die Klassen und die Verwendung „auf Straßen mit öffentlichem Verkehr“ bestimmt (§ 9 Abs 2 KfzStG); die Klassen sind Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KfzStG.Steuerpflicht

/-! ## Steuergegenstand (§ 1) -/

/-- Wie ein Kraftfahrzeug zugelassen ist: in einem inländischen Zulassungsverfahren, in einem ausländischen oder gar nicht (widerrechtliche Verwendung im Inland). `ausland` und `keine` setzen voraus, dass das Fahrzeug
    auf Straßen mit öffentlichem Verkehr im Inland verwendet wird (§ 1 Abs 1 Z 2 und 3); das ist Teil der Fragestellung, keine Eingabe. -/
inductive Zulassung where
  | inland
  | ausland
  | keine
  deriving DecidableEq, Repr

/-- Das Fahrzeug für die Frage nach dem Steuergegenstand. Keine Vorgaben: jedes Feld ist anzugeben. -/
structure Fahrzeug where
  /-- Art der Zulassung. -/
  zulassung : Zulassung
  /-- Höchstes zulässiges Gesamtgewicht in Kilogramm (kraftfahrrechtlich). -/
  hzggKg : Nat
  /-- Ist das Fahrzeug ein Anhänger (§ 1 Abs 2)? -/
  anhaenger : Bool
  /-- Ist es kraftfahrrechtlich als Zugmaschine oder Motorkarren genehmigt (§ 1 Abs 1 Z 1 lit b)? -/
  zugmaschineOderMotorkarren : Bool
  /-- Besteht für das Fahrzeug eine Kraftfahrzeug-Haftpflichtversicherung, auf die § 6 VersStG anzuwenden ist (§ 1 Abs 1 Z 1 lit c)? -/
  haftpflichtNachVersStG6 : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Z 1: Anhänger gelten nur über 3,5 Tonnen als Kraftfahrzeuge; alle anderen Fahrzeuge sind Kraftfahrzeuge im Sinn des Gesetzes. -/
def Fahrzeug.istKfz (f : Fahrzeug) : Bool := !f.anhaenger || decide (3500 < f.hzggKg)

/-- Die Tatbestände des § 1 Abs 1. -/
inductive Tatbestand where
  /-- Z 1 lit a: inländisch zugelassen, höchstes zulässiges Gesamtgewicht über 3,5 Tonnen. -/
  | schwer
  /-- Z 1 lit b: inländisch zugelassen, als Zugmaschine oder Motorkarren genehmigt. -/
  | zugmaschine
  /-- Z 1 lit c: inländisch zugelassen, keine Haftpflichtversicherung, auf die § 6 VersStG anzuwenden ist. -/
  | ohneHaftpflicht
  /-- Z 2: ausländisch zugelassen und im Inland auf Straßen mit öffentlichem Verkehr verwendet. -/
  | auslaendisch
  /-- Z 3: widerrechtliche Verwendung (ohne die erforderliche Zulassung). -/
  | widerrechtlich
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1 bis 3 und Abs 2 Z 1: Die erfüllten Tatbestände (leer, wenn das Fahrzeug nicht steuerbar ist). Ein Anhänger bis 3,5 t ist kein Kraftfahrzeug und löst keinen aus. -/
def Fahrzeug.tatbestaende (f : Fahrzeug) : List Tatbestand :=
  if f.istKfz then
    match f.zulassung with
    | .inland =>
        (if 3500 < f.hzggKg then [Tatbestand.schwer] else []) ++
        (if f.zugmaschineOderMotorkarren then [Tatbestand.zugmaschine] else []) ++
        (if !f.haftpflichtNachVersStG6 && !f.anhaenger then [Tatbestand.ohneHaftpflicht] else [])
    | .ausland => [Tatbestand.auslaendisch]
    | .keine => [Tatbestand.widerrechtlich]
  else []

/-- Das Fahrzeug unterliegt der Kraftfahrzeugsteuer (mindestens ein Tatbestand des § 1 Abs 1). -/
def Fahrzeug.steuerbar (f : Fahrzeug) : Bool := !f.tatbestaende.isEmpty

/-! ## Steuerschuldner (§ 3) -/

/-- Die Steuerschuldner des § 3: die Person, für die das Kraftfahrzeug zugelassen ist, oder die Person, die es im Inland verwendet. -/
inductive Schuldner where
  | zulassungsbesitzer
  | verwender
  deriving DecidableEq, Repr

/-- § 3: Steuerschuldner ist bei inländischer Zulassung der Zulassungsbesitzer, in allen anderen Fällen der Verwender. -/
def schuldner : Zulassung → Schuldner
  | .inland => .zulassungsbesitzer
  | _ => .verwender

/-! ## Befreiungen (§ 2 Abs 1) -/

/-- Die Fälle der Z 12 (Menschen mit Behinderung): alle Voraussetzungen müssen erfüllt sein. -/
structure Behinderung where
  /-- Einleitungssatz: ausschließlich für den Menschen mit Behinderung zugelassen und zur persönlichen Fortbewegung zu verwenden. -/
  ausschliesslichZugelassen : Bool
  /-- lit a: Abgabenerklärung an das Finanzamt überreicht. -/
  abgabenerklaerung : Bool
  /-- lit b: Nachweis der Behinderung (Ausweis nach § 29b StVO oder Eintrag im Behindertenpass). -/
  nachweis : Bool
  /-- lit c: vorwiegende Verwendung für die persönliche Fortbewegung und die Haushaltsführung. -/
  vorwiegendPersoenlich : Bool
  /-- lit d: die Befreiung steht nur für ein Kraftfahrzeug zu (nicht schon für ein anderes in Anspruch genommen). -/
  nurEinFahrzeug : Bool
  deriving DecidableEq, Repr

/-- Z 12: befreit nur, wenn alle Voraussetzungen erfüllt sind. -/
def Behinderung.befreit (b : Behinderung) : Bool :=
  b.ausschliesslichZugelassen && b.abgabenerklaerung && b.nachweis && b.vorwiegendPersoenlich && b.nurEinFahrzeug

/-- Wofür ein Fahrzeug elektrisch angetrieben ist (Z 9): Fahrzeuge nach § 1 Abs 1 Z 1 lit a oder b, solche, die nur lit c erfüllen, oder Krafträder (Leistung in Kilowatt). -/
inductive ElektroArt where
  /-- Fahrzeug nach § 1 Abs 1 Z 1 lit a oder b (schwer oder Zugmaschine). -/
  | schwerOderZugmaschine
  /-- Fahrzeug, das nur Z 1 lit c erfüllt (zum Beispiel ein Pkw ohne Haftpflichtversicherung). -/
  | nurOhneHaftpflicht
  /-- Kraftrad der Klassen L1e bis L5e mit der Leistung des Elektromotors in Kilowatt. -/
  | kraftrad (kw : Nat)
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 9 (Lesart, Annahme 1): elektrisch angetriebene Fahrzeuge nach Z 1 lit a oder b sind befreit; Fahrzeuge, die nur lit c erfüllen, nicht; Krafträder bis 4 kW. -/
def elektroBefreit (elektrisch : Bool) : ElektroArt → Bool
  | .schwerOderZugmaschine => elektrisch
  | .nurOhneHaftpflicht => false
  | .kraftrad kw => elektrisch && decide (kw ≤ 4)

/-- § 2 Abs 1 Z 6: Kraftrad bis 100 Kubikzentimeter Hubraum. -/
def kraftradBis100ccm (kraftrad : Bool) (ccm : Nat) : Bool := kraftrad && decide (ccm ≤ 100)

/-- Z 10: die Tage, die in die Frist einbezogen werden (der Tag der Hinterlegung und der Tag der Wiederausfolgung nicht); `von` und `bis` zählen Tage derselben Zeitrechnung. -/
def hinterlegungstage (von bis : Nat) : Nat := bis - von - 1

/-- Z 10: Hinterlegung der Zulassungsbescheinigung und Kennzeichentafeln befreit ab zehn Tagen bei mehr als 3,5 t, sonst ab 45 Tagen (Tage nach `hinterlegungstage`). -/
def hinterlegungBefreit (hzggKg tage : Nat) : Bool :=
  if 3500 < hzggKg then decide (10 ≤ tage) else decide (45 ≤ tage)

/-- Z 14: Vor- und Nachlaufverkehr zum kombinierten Verkehr: inländisch zugelassen, mehr als 3,5 t, im Kalendermonat ausschließlich dafür verwendet und nur ein inländischer Bahnhof benützt
    (VwGH 97/16/0295). -/
def kombinierterVerkehrBefreit (zulassung : Zulassung) (hzggKg : Nat) (ausschliesslich nurInlaendischerBahnhof : Bool) : Bool :=
  decide (zulassung = .inland) && decide (3500 < hzggKg) && ausschliesslich && nurInlaendischerBahnhof

/-- Die Befreiungsgründe des § 2 Abs 1, soweit hier nicht einzeln berechnet: jedes Feld ist anzugeben (keine Vorgaben). -/
structure Befreiung where
  /-- Z 1: für eine Gebietskörperschaft zugelassen, zur Verwendung im öffentlichen Sicherheitsdienst oder der Justizwache bestimmt, oder Heeresfahrzeug. -/
  oeffentlicherDienst : Bool
  /-- Z 2: ausschließlich oder vorwiegend Feuerwehr, Rettungsdienst oder Krankenwagen. -/
  feuerwehrRettung : Bool
  /-- Z 3: mit Probefahrtkennzeichen oder Überstellungskennzeichen benützt. -/
  probeOderUeberstellung : Bool
  /-- Z 4: Omnibus (M2, M3) oder ausschließlich oder vorwiegend im Mietwagen- oder Taxigewerbe. -/
  omnibusOderTaxi : Bool
  /-- Z 5: Invalidenkraftfahrzeug. -/
  invalidenfahrzeug : Bool
  /-- Z 6: Kraftrad bis 100 Kubikzentimeter (`kraftradBis100ccm`). -/
  kraftradBis100 : Bool
  /-- Z 7: Zugmaschine oder Motorkarren ausschließlich oder vorwiegend in land- und forstwirtschaftlichen Betrieben, und ausschließlich von jenen gezogene Anhänger. -/
  landForstwirtschaft : Bool
  /-- Z 8: als selbstfahrende Arbeitsmaschine oder Anhänger-Arbeitsmaschine genehmigt. -/
  arbeitsmaschine : Bool
  /-- Z 9: elektrisch angetrieben (`elektroBefreit`). -/
  elektrisch : Bool
  /-- Z 10: Zulassungsbescheinigung und Kennzeichentafeln hinterlegt (`hinterlegungBefreit`). -/
  hinterlegt : Bool
  /-- Z 11: Staatsvertrag, Gegenseitigkeitserklärung oder zwischenstaatliches Steuerrecht. -/
  staatsvertrag : Bool
  /-- Z 12: Mensch mit Behinderung (`Behinderung.befreit`). -/
  behinderung : Bool
  /-- Z 13: Anhänger für die Beförderung von Schienenfahrzeugen auf der Straße. -/
  schienenfahrzeugAnhaenger : Bool
  /-- Z 14: Vor- und Nachlaufverkehr zum kombinierten Verkehr (`kombinierterVerkehrBefreit`). -/
  kombinierterVerkehr : Bool
  deriving DecidableEq, Repr

/-- Kein Befreiungsgrund. -/
def Befreiung.keine : Befreiung :=
  { oeffentlicherDienst := false, feuerwehrRettung := false, probeOderUeberstellung := false, omnibusOderTaxi := false,
    invalidenfahrzeug := false, kraftradBis100 := false, landForstwirtschaft := false, arbeitsmaschine := false,
    elektrisch := false, hinterlegt := false, staatsvertrag := false, behinderung := false,
    schienenfahrzeugAnhaenger := false, kombinierterVerkehr := false }

/-- Ein Befreiungsgrund des § 2 Abs 1 liegt vor. -/
def Befreiung.befreit (b : Befreiung) : Bool :=
  b.oeffentlicherDienst || b.feuerwehrRettung || b.probeOderUeberstellung || b.omnibusOderTaxi || b.invalidenfahrzeug ||
  b.kraftradBis100 || b.landForstwirtschaft || b.arbeitsmaschine || b.elektrisch || b.hinterlegt || b.staatsvertrag ||
  b.behinderung || b.schienenfahrzeugAnhaenger || b.kombinierterVerkehr

/-- Das Ergebnis der Prüfung, ob ein Fahrzeug Kraftfahrzeugsteuer zahlt: nicht steuerbar (kein Tatbestand des § 1), befreit (§ 2) oder steuerpflichtig. -/
inductive Ergebnis where
  | nichtSteuerbar
  | befreit
  | steuerpflichtig
  deriving DecidableEq, Repr

/-- § 1 und § 2: nicht steuerbar, befreit oder steuerpflichtig. -/
def ergebnis (f : Fahrzeug) (b : Befreiung) : Ergebnis :=
  if !f.steuerbar then .nichtSteuerbar else if b.befreit then .befreit else .steuerpflichtig

/-! ## Dauer der Steuerpflicht (§ 4) -/

/-- § 4 Abs 1 Z 1 und 2: Zahl der Tage in einem Kalendermonat von `beginn` bis `ende` (Tage des Monats, beide eingeschlossen, Annahme 2). -/
def tageInland (beginn ende : Nat) : Nat := ende + 1 - beginn

/-- § 4 Abs 1 Z 3: Zahl der Kalendermonate (volle Monate) von Beginn des Monats, in dem die widerrechtliche Verwendung einsetzt, bis zum Ablauf des Monats, in dem sie endet (Monatsnummern im selben Jahr). -/
def monateWiderrechtlich (beginnMonat endeMonat : Nat) : Nat := endeMonat + 1 - beginnMonat

/-- § 4 Abs 3 und § 5 Abs 5: Ändern sich die Verhältnisse im Monat, gelten die Steuersätze ab dem Tag der Änderung; die Tage vorher und nachher sind anteilig (Monat zu 30 Tagen).
    Die Teilbeträge sind auf ein Zehntausendstel Euro abgeschnitten (ZE); für den Betrag in Cent `steuerMitAenderungCent` verwenden, denn die Summe der abgeschnittenen Teile kann beim Runden um einen Cent abweichen
    (`Steuersatz.tagesanteil_summe_abgeschnitten`). -/
def steuerMitAenderung (vorher nachher tageVorher tageNachher : Nat) : Nat :=
  Steuersatz.tagesanteil vorher tageVorher + Steuersatz.tagesanteil nachher tageNachher

/-- Wie `steuerMitAenderung`, aber der Betrag in vollen Cent: die Teilbeträge werden ungekürzt addiert und die Summe einmal nach § 204 Abs 1 BAO gerundet. -/
def steuerMitAenderungCent (vorher nachher tageVorher tageNachher : Nat) : Nat :=
  Steuersatz.inCentZE30 (Steuersatz.tagesanteil30 vorher tageVorher + Steuersatz.tagesanteil30 nachher tageNachher)

/-! ## Beispiele (alle Ausgänge) -/

/-- Ein Pkw (1 600 kg), inländisch zugelassen, mit Haftpflichtversicherung. -/
def pkwVersichert : Fahrzeug :=
  { zulassung := .inland, hzggKg := 1600, anhaenger := false, zugmaschineOderMotorkarren := false, haftpflichtNachVersStG6 := true }

/-- Derselbe Pkw ohne Haftpflichtversicherung. -/
def pkwOhneVersicherung : Fahrzeug := { pkwVersichert with haftpflichtNachVersStG6 := false }

/-- Ein Lkw mit 7 500 kg, inländisch zugelassen, versichert. -/
def lkw : Fahrzeug :=
  { zulassung := .inland, hzggKg := 7500, anhaenger := false, zugmaschineOderMotorkarren := false, haftpflichtNachVersStG6 := true }

/-- Ein Anhänger mit 3 000 kg, ausländisch zugelassen. -/
def kleinerAnhaenger : Fahrzeug :=
  { zulassung := .ausland, hzggKg := 3000, anhaenger := true, zugmaschineOderMotorkarren := false, haftpflichtNachVersStG6 := false }

/-- Fünf Ausgänge: nicht steuerbar (Pkw mit Versicherung, kleiner Anhänger), steuerpflichtig (Lkw, Pkw ohne Versicherung), befreit (Taxi ohne Versicherung). -/
example :
    ergebnis pkwVersichert Befreiung.keine = .nichtSteuerbar ∧
    ergebnis kleinerAnhaenger Befreiung.keine = .nichtSteuerbar ∧
    ergebnis lkw Befreiung.keine = .steuerpflichtig ∧
    ergebnis pkwOhneVersicherung Befreiung.keine = .steuerpflichtig ∧
    ergebnis pkwOhneVersicherung { Befreiung.keine with omnibusOderTaxi := true } = .befreit := by
  decide

/-- Tatbestände: Lkw schwer; Zugmaschine bis 3,5 t versichert; Auslandsfahrzeug; widerrechtlich. -/
example :
    lkw.tatbestaende = [.schwer] ∧
    ({ lkw with hzggKg := 3000, zugmaschineOderMotorkarren := true } : Fahrzeug).tatbestaende = [.zugmaschine] ∧
    ({ pkwVersichert with zulassung := .ausland } : Fahrzeug).tatbestaende = [.auslaendisch] ∧
    ({ pkwVersichert with zulassung := .keine } : Fahrzeug).tatbestaende = [.widerrechtlich] ∧
    pkwOhneVersicherung.tatbestaende = [.ohneHaftpflicht] := by
  decide

/-- Befreiungen: Elektro-Lkw frei, Elektro-Pkw ohne Versicherung nicht, Elektrokraftrad mit 4 kW frei und mit 5 kW nicht. -/
theorem elektro_lkw_befreit :
    elektroBefreit true .schwerOderZugmaschine = true ∧ elektroBefreit false .schwerOderZugmaschine = false := by
  decide

/-- Elektro-Pkw ohne Haftpflichtversicherung: nur lit c, deshalb nach der Lesart (Annahme 1) nicht befreit. -/
theorem elektro_pkw_ohne_versicherung_nicht_befreit : elektroBefreit true .nurOhneHaftpflicht = false := by
  decide

/-- Elektrokrafträder: bis 4 kW befreit, ab 5 kW nicht. -/
theorem elektrokraftrad_grenze_4_kw :
    elektroBefreit true (.kraftrad 4) = true ∧ elektroBefreit true (.kraftrad 5) = false ∧
    elektroBefreit false (.kraftrad 3) = false := by
  decide

/-- Kraftrad bis 100 ccm: befreit; ein Pkw mit 90 ccm gilt nicht als Kraftrad; 101 ccm nicht. -/
example : kraftradBis100ccm true 100 = true ∧ kraftradBis100ccm true 101 = false ∧ kraftradBis100ccm false 90 = false := by
  decide

/-- Z 10: Hinterlegung. Schwer ab zehn Tagen, leicht ab 45 Tagen; Hinterlegungstag und Rückgabetag zählen nicht. -/
theorem hinterlegung_schwellen :
    hinterlegungBefreit 7500 10 = true ∧ hinterlegungBefreit 7500 9 = false ∧
    hinterlegungBefreit 1600 45 = true ∧ hinterlegungBefreit 1600 44 = false ∧
    hinterlegungBefreit 3500 44 = false := by
  decide

/-- Hinterlegt am Tag 100 und zurückgegeben am Tag 155: 54 Tage zählen; die Tage 100 und 155 selbst nicht (45 Tage wären erst bei Rückgabe am Tag 146 erreicht). -/
theorem hinterlegungstage_ohne_randtage :
    hinterlegungstage 100 155 = 54 ∧ hinterlegungstage 100 146 = 45 ∧ hinterlegungstage 100 145 = 44 := by
  decide

/-- Z 14: Vor- und Nachlauf mit inländischem Bahnhof befreit; mit ausländischem Bahnhof nicht (VwGH 97/16/0295); Pkw nie. -/
example :
    kombinierterVerkehrBefreit .inland 40000 true true = true ∧
    kombinierterVerkehrBefreit .inland 40000 true false = false ∧
    kombinierterVerkehrBefreit .inland 1600 true true = false ∧
    kombinierterVerkehrBefreit .ausland 40000 true true = false := by
  decide

/-- Z 12: Ein Mensch mit Behinderung, alle Voraussetzungen erfüllt, ist befreit; fehlt die Abgabenerklärung, nicht. -/
example :
    ({ ausschliesslichZugelassen := true, abgabenerklaerung := true, nachweis := true, vorwiegendPersoenlich := true,
       nurEinFahrzeug := true } : Behinderung).befreit = true ∧
    ({ ausschliesslichZugelassen := true, abgabenerklaerung := false, nachweis := true, vorwiegendPersoenlich := true,
       nurEinFahrzeug := true } : Behinderung).befreit = false := by
  decide

/-- Schuldner: Zulassungsbesitzer bei inländischer Zulassung, sonst der Verwender. -/
example : schuldner .inland = .zulassungsbesitzer ∧ schuldner .ausland = .verwender ∧ schuldner .keine = .verwender := by
  decide

/-! ## Sätze -/

/-- Befund: Ein inländisch zugelassener Pkw bis 3,5 t mit Haftpflichtversicherung nach § 6 VersStG unterliegt nicht der Kraftfahrzeugsteuer (kein Anhänger, keine Zugmaschine). Das Modell unterscheidet die Fahrzeugklasse nicht;
    der Satz gilt ebenso für Krafträder und übrige Kraftfahrzeuge bis 3,5 t, die § 6 Abs 1 Z 1 und 3 VersStG erfasst. -/
theorem pkw_mit_haftpflicht_nicht_steuerbar (kg : Nat) (h : kg ≤ 3500) :
    ({ zulassung := .inland, hzggKg := kg, anhaenger := false, zugmaschineOderMotorkarren := false,
       haftpflichtNachVersStG6 := true } : Fahrzeug).steuerbar = false := by
  simp [Fahrzeug.steuerbar, Fahrzeug.tatbestaende, Fahrzeug.istKfz, show ¬ (3500 < kg) from by omega]

/-- Befund: Fehlt die Haftpflichtversicherung, unterliegt der Pkw nach § 1 Abs 1 Z 1 lit c der Kraftfahrzeugsteuer. -/
theorem pkw_ohne_haftpflicht_steuerbar (kg : Nat) (h : kg ≤ 3500) :
    ({ zulassung := .inland, hzggKg := kg, anhaenger := false, zugmaschineOderMotorkarren := false,
       haftpflichtNachVersStG6 := false } : Fahrzeug).tatbestaende = [.ohneHaftpflicht] := by
  simp [Fahrzeug.tatbestaende, Fahrzeug.istKfz, show ¬ (3500 < kg) from by omega]

/-- Befund: Jedes Kraftfahrzeug (kein Anhänger bis 3,5 t) mit ausländischer Zulassung ist steuerbar, solange es im Inland auf Straßen mit öffentlichem Verkehr verwendet wird (Voraussetzung der Fragestellung, siehe `Zulassung`). -/
theorem auslaendisch_steuerbar (f : Fahrzeug) (h : f.zulassung = .ausland) (hk : f.istKfz = true) :
    f.steuerbar = true := by
  simp [Fahrzeug.steuerbar, Fahrzeug.tatbestaende, hk, h]

/-- Befund: Ein Anhänger bis 3,5 t ist nie steuerbar, ganz gleich wie er zugelassen ist (§ 1 Abs 2 Z 1). -/
theorem anhaenger_bis_3_5_nicht_steuerbar (f : Fahrzeug) (ha : f.anhaenger = true) (h : f.hzggKg ≤ 3500) :
    f.steuerbar = false := by
  simp [Fahrzeug.steuerbar, Fahrzeug.tatbestaende, Fahrzeug.istKfz, ha, show ¬ (3500 < f.hzggKg) from by omega]

/-- Befund: Ein Fahrzeug, das nicht steuerbar ist, ist nie „befreit“ und nie „steuerpflichtig“ (ehrliche Ergebnisse). -/
theorem nicht_steuerbar_ergebnis (f : Fahrzeug) (b : Befreiung) (h : f.steuerbar = false) :
    ergebnis f b = .nichtSteuerbar := by
  simp [ergebnis, h]

/-- Befund (Definitionssatz, ausgewiesen): Die Befreiung der Z 12 verlangt jede einzelne Voraussetzung. -/
theorem behinderung_nur_mit_allen (b : Behinderung) (h : b.befreit = true) :
    b.ausschliesslichZugelassen = true ∧ b.abgabenerklaerung = true ∧ b.nachweis = true ∧
    b.vorwiegendPersoenlich = true ∧ b.nurEinFahrzeug = true := by
  simp [Behinderung.befreit] at h
  exact ⟨h.1.1.1.1, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

/-- Befund: Widerrechtliche Verwendung wird nach ganzen Kalendermonaten besteuert: Verwendung in einem einzigen Monat sind ein Monat, von März bis Mai drei Monate. -/
theorem widerrechtlich_ganze_monate : monateWiderrechtlich 3 3 = 1 ∧ monateWiderrechtlich 3 5 = 3 := by
  decide

/-- Befund: Bei zugelassenen Fahrzeugen zählen die Tage genau: vom 10. bis 12. eines Monats sind es drei Tage, am selben Tag ein Tag; mit dem Anteil von 30 Tagen der Monatsbetrag zu 3/30. -/
theorem inland_tagesgenau :
    tageInland 10 12 = 3 ∧ tageInland 10 10 = 1 ∧ Steuersatz.tagesanteil 300000 (tageInland 10 12) = 30000 := by
  decide

/-- Beispiel zu Abs 3: Ein Fahrzeug wechselt am 21. des Monats in eine teurere Stufe (zehn Tage nachher): 20 Tage zu 18,60 Euro und zehn Tage zu 22,10 Euro. -/
example : Steuersatz.schwerMonat 12000 false = 186000 ∧ Steuersatz.schwerMonat 12001 false = 221000 ∧
    steuerMitAenderung 186000 221000 20 10 = 124000 + 73666 := by
  decide

/-- Befund (Rundung): Für den Betrag in Cent zählt die Summe der ungekürzten Teile: Ein Pkw (vor Oktober 2020) ändert am 6. des Monats die eingetragene Leistung von 32 kW (6,82 Euro im Monat, 5 Tage) auf 37 kW
    (8,866 Euro, 25 Tage): 8,525 Euro, also 8,53 Euro (853 Cent). Die Summe der auf ein Zehntausendstel Euro abgeschnittenen Teile (85 249) ergäbe 8,52 Euro. -/
theorem aenderung_rundet_die_summe :
    steuerMitAenderungCent (Steuersatz.pkwAlt 32) (Steuersatz.pkwAlt 37) 5 25 = 853 ∧
    Steuersatz.inCentZE (steuerMitAenderung (Steuersatz.pkwAlt 32) (Steuersatz.pkwAlt 37) 5 25) = 852 ∧
    steuerMitAenderung (Steuersatz.pkwAlt 32) (Steuersatz.pkwAlt 37) 5 25 = 85249 := by
  decide

end AustrianLawLean.KfzStG.Steuerpflicht
