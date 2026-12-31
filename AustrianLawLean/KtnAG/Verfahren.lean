import AustrianLawLean.KtnAG.Geltung

/-!
# Kärntner Aufzugsgesetz (K-AG): Einbau, wesentliche Änderung, Vor- und Abnahmeprüfung, Mängelauftrag (§§ 5 bis 7, 9, 15b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, K-AG (Gesetzesnummer 20000019), Fassung vom 28. Dezember 2026, CC BY 4.0: § 5 (`LKT40015689`, gültig ab 1. Juni 2021),
§ 6 (`LKT40009163`) und § 7 (`LKT40009164`, beide ab 1. Jänner 2014), § 9 (`LKT40006522`, ab 1. Juli 2011), § 15b (`LKT40015691`,
ab 1. Juni 2021).
Ab 1. Jänner 2027 ergänzt das Gesetz LGBl. Nr. 96/2026 (kundgemacht am 23. Dezember 2026, Art VII und VIII Abs 1; im
Landesgesetzblatt gelesen am 31. Dezember 2026) in § 5 Abs 2 nach ‚der ASV 2015‘ und in Abs 3 nach ‚der MSV 2010‘ die Worte
‚oder den bundesrechtlichen Bestimmungen des Notfallverfahrens für die Konformitätsbewertung und Konformitätsvermutung‘.

Zitate (wörtlich):
* **§ 6 Abs 1:** „Vor dem Einbau einer überwachungsbedürftigen Hebeanlage in ein Gebäude oder eine bauliche Anlage oder vor der Vornahme wesentlicher Änderungen im Rahmen eines Umbaus oder einer Modernisierung einer überwachungsbedürftigen Hebeanlage hat der Betreiber eine Vorprüfung durch einen Aufzugsprüfer durchführen zu lassen.“
* **§ 6 Abs 5:** „Als wesentliche Änderung einer überwachungsbedürftigen Hebeanlage gemäß Abs. 1 gelten Änderungen, die auf die Beschaffenheit, die eine überwachungsbedürftige Hebeanlage nach den Erfordernissen gemäß § 5 aufzuweisen hat, von Einfluss sein können.“
* **§ 6 Abs 5 lit n:** „die Erhöhung der Beanspruchungen von Schacht und Gebäudeteilen durch die Einwirkungen (Kräfte) infolge des Betriebes einer überwachungsbedürftigen Hebeanlage um mehr als 10 % bezogen auf die Angaben bei der Errichtung.“
* **§ 7 Abs 2:** „Die überwachungsbedürftige Hebeanlage darf erst nach Ausstellung und Hinterlegung des Prüfzeugnisses über die Abnahmeprüfung in Betrieb genommen werden.“
* **§ 7 Abs 3:** „Wird eine überwachungsbedürftige Hebeanlage in Betrieb genommen, ohne dass ein Prüfzeugnis nach Abs. 2 vorliegt, hat die Behörde den Betrieb der überwachungsbedürftigen Hebeanlage zu untersagen.“
* **§ 9 Abs 3:** „Befindet sich eine überwachungsbedürftige Hebeanlage in einem diesem Gesetz nicht entsprechenden Zustand, so hat die Behörde dem Betreiber die unverzügliche Behebung der Mängel oder Gebrechen aufzutragen.“

## Annahmen und Lesarten

1. **§ 6 Abs 5 und 6.** Die Fälle der lit a bis n (Aufzüge und andere Anlagen) und der lit a bis d (Fahrtreppen und
   Fahrsteige) sind Beispiele (‚insbesondere‘) bzw. jedenfalls wesentlich. Trifft keiner zu, entscheidet die allgemeine Regel
   (‚von Einfluss sein können‘), eine Wertung.
2. **§ 6 Abs 5 lit a.** ‚Höhenänderungen bis 0,25 m bleiben unberücksichtigt‘: Eine Halte- oder Ladestelle, die höchstens 25 cm
   verschoben wird, gilt nicht als geänderte Lage; mehr Haltestellen sind immer wesentlich.
3. **Prozentgrenzen** (lit c, d, n) sind ‚um mehr als 10 %‘, also genau 10 % noch nicht wesentlich. lit n misst gegen die Angaben
   bei der Errichtung, nicht gegen den letzten Stand.
4. **§ 6 Abs 5 lit d.** ‚Änderung‘ der Betriebsgeschwindigkeit zählt in beide Richtungen; die Nennlast und die Masse zählen nur
   als ‚Erhöhung‘.
5. **§ 7 Abs 2.** Betrieb erst nach Ausstellung **und** Hinterlegung des Prüfzeugnisses.
6. **Anwendungsbereich** nach § 1 ist vorausgesetzt; für private Treppenschrägaufzüge siehe `KtnAG.Geltung.bestimmungGilt`.

## Geltungsbeginn

§§ 6 und 7 in der gelesenen Fassung gelten ab 1. Jänner 2014 (die Fassung davor sprach bei der Untersagung von ‚mit Bescheid‘),
§ 9 ab 1. Juli 2011 (das Modell rechnet ihn gemeinsam mit §§ 6 und 7 ab 1. Jänner 2014); die §§ 5 und 15b ab 1. Juni 2021. Vor dem jeweiligen Tag geben die Funktionen `offen` oder `none`.
Rechtskräftige Bewilligungen für bestehende Anlagen bleiben nach Art II Abs 2 LGBl. Nr. 47/2011 unberührt; die Behörde hat dort
Verbesserungen vorzuschreiben, soweit § 5 es verlangt (hier nicht modelliert).
Der zweite Weg des § 5 Abs 2 und 3 (Notfallverfahren) zählt ab 1. Jänner 2027 (`inverkehrbringenErfuellt`); eine
Übergangsbestimmung dazu enthält LGBl. Nr. 96/2026 nicht.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026. Im Normfeld bei VwGH und LVwG unter ‚K-AG‘, ‚K-AG 2000‘, ‚AufzugsG Krnt‘ und ‚Aufzugsgesetz Krnt‘:
0 Treffer; welche Schreibweise das RIS führt, ist damit nicht belegt. Mit Suchworten: LVwG ‚K-AG‘ 27 Treffer, keiner nennt im Normenfeld
dieses Gesetz; VwGH ‚K-AG‘ 76 und VfGH ‚K-AG‘ 2 sowie ‚Aufzugsprüfer‘ 1 Treffer (nur Trefferlisten, nicht Text für Text gelesen). Eine
Entscheidung zu den hier modellierten Paragraphen ist darunter nicht bekannt.

## Spannungen

Keine bekannt.

## Befunde

* Jede Änderung der Antriebsart eines Aufzugs ist ohne Wertung wesentlich (`antriebsart_immer_wesentlich`). Eine Verschiebung
  einer Haltestelle um höchstens 25 cm allein ist kein genannter Fall; dann entscheidet die Wertung nach dem ersten Satz des § 6
  Abs 5 (`verschiebung_bis_25cm_zaehlt_nicht`).
* Beanspruchungen zählen gegen den Stand bei der Errichtung: Zwei Erhöhungen um je 6 % liegen zusammen über der Grenze von
  10 %, jede für sich nicht (`zwei_kleine_erhoehungen`).

## Nicht modelliert

* § 5 Abs 1 (Stand der Technik und die Anforderungen als Wertung), § 6 Abs 2 (Konformitätsvermutung: Nachweis in den Unterlagen),
  die Vorschreibung von Verbesserungen durch die Behörde (§ 6 Abs 4 Satz 3) im Einzelnen.
* Die Pflicht der Behörde, bei Anlagen mit alter rechtskräftiger Bewilligung Mängelbehebung und Verbesserungen vorzuschreiben
  (§ 18 Abs 1; Art II Abs 2 LGBl. Nr. 47/2011), und die Ausnahme des § 23 Abs 2 HBV 2009 bei § 15b.
* § 15a (Ermächtigung der Landesregierung; die Kärntner Aufzugsverordnung steht in `KtnAG.Sicherheitspruefung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 7, 9, 15b K-AG (technische Verordnung, wesentliche Änderung, Vor- und Abnahmeprüfung, Untersagung, Modernisierung) | `verschiebung_bis_25cm_zaehlt_nicht`, `antriebsart_immer_wesentlich`, `zwei_kleine_erhoehungen`

namespace AustrianLawLean.KtnAG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnAG.Geltung

/-- Beginn des gemeinsamen Rechnungszeitraums. -/
def fassungAb : Datum := ⟨2014, 1, 1⟩

/-- Inkrafttreten der heutigen Fassung der §§ 5 und 15b (LGBl. Nr. 48/2021). -/
def fassung2021 : Datum := ⟨2021, 6, 1⟩

/-! ## Technische Verordnung (§ 5 Abs 2 und 3) -/

/-- Die Bundesverordnung, deren Regeln über das Inverkehrbringen die Anlage erfüllen muss. -/
inductive Verordnung where
  /-- § 5 Abs 2: Aufzüge (§ 2 lit a). -/
  | asv2015
  /-- § 5 Abs 3: § 2 lit b bis h. -/
  | msv2010
  deriving DecidableEq, Repr

/-- § 5 Abs 2 und 3. `none` vor der gelesenen Fassung. -/
def massgeblicheVerordnung (stichtag : Datum) (art : Art) : Option Verordnung :=
  if stichtag.lt fassung2021 then none
  else some (if art = .aufzug then .asv2015 else .msv2010)

/-- Inkrafttreten der Ergänzung des § 5 Abs 2 und 3 um das Notfallverfahren (LGBl. Nr. 96/2026, Art VIII Abs 1). -/
def fassung2027 : Datum := ⟨2027, 1, 1⟩

/-- § 5 Abs 2 und 3: Ist die Voraussetzung über das Inverkehrbringen für Errichtung und Inbetriebnahme erfüllt?
    `verordnungErfuellt`: die Anlage entspricht den Bestimmungen der Verordnung nach `massgeblicheVerordnung`;
    `notfallErfuellt`: sie entspricht den bundesrechtlichen Bestimmungen des Notfallverfahrens (zählt ab 1. Jänner 2027).
    Eine notwendige Bedingung („nur … wenn“): `some true` heißt nicht, dass die Anlage sonst zulässig ist.
    `none` vor dem 1. Juni 2021. -/
def inverkehrbringenErfuellt (stichtag : Datum) (verordnungErfuellt notfallErfuellt : Bool) : Option Bool :=
  if stichtag.lt fassung2021 then none
  else some (verordnungErfuellt || (!stichtag.lt fassung2027 && notfallErfuellt))

/-- Am 31. Dezember 2026 genügt das Notfallverfahren allein nicht, ab 1. Jänner 2027 schon. -/
theorem notfallverfahren_ab_2027 :
    inverkehrbringenErfuellt ⟨2026, 12, 31⟩ false true = some false ∧
    inverkehrbringenErfuellt ⟨2027, 1, 1⟩ false true = some true ∧
    inverkehrbringenErfuellt ⟨2027, 1, 1⟩ false false = some false ∧
    inverkehrbringenErfuellt ⟨2026, 12, 31⟩ true false = some true ∧
    inverkehrbringenErfuellt ⟨2021, 5, 31⟩ true true = none := by decide +kernel

/-- Wer der Verordnung entspricht, erfüllt die Voraussetzung an jedem Tag ab dem 1. Juni 2021. -/
theorem verordnung_genuegt (d : Datum) (h : d.lt fassung2021 = false) (n : Bool) :
    inverkehrbringenErfuellt d true n = some true := by
  simp [inverkehrbringenErfuellt, h]

example : inverkehrbringenErfuellt ⟨2030, 5, 5⟩ true false = some true := verordnung_genuegt _ (by decide) _

/-! ## Wesentliche Änderung (§ 6 Abs 5 und 6) -/

/-- § 6 Abs 5: die Maße einer Änderung an einer überwachungsbedürftigen Hebeanlage. Längen in Millimetern;
    Lasten, Massen, Geschwindigkeiten und Beanspruchungen in einer beliebigen, aber je Paar gleichen Einheit. -/
structure Aenderung where
  /-- lit a: mehr Halte- oder Ladestellen. -/
  mehrHaltestellen : Bool
  /-- lit a: größte Höhenverschiebung einer bestehenden Halte- oder Ladestelle. -/
  lageVerschiebungMm : Nat
  /-- lit a: eine Halte- oder Ladestelle wird anders als in der Höhe verlegt (etwa auf eine andere Seite). -/
  lageSonstGeaendert : Bool
  /-- lit b: Änderung der Förderhöhe. -/
  foerderhoeheMm : Nat
  nennlastAlt : Nat
  nennlastNeu : Nat
  fahrkorbmasseAlt : Nat
  fahrkorbmasseNeu : Nat
  geschwindigkeitAlt : Nat
  geschwindigkeitNeu : Nat
  /-- lit e: andere Art der Schachttüren, die begehbare Flächen beeinträchtigt oder den Brandschutz ändert. -/
  schachttuerart : Bool
  /-- lit f: Änderung der Abmessungen der Schachttüren, in Millimetern. -/
  schachttuerMm : Nat
  /-- lit g und h: Art der Benützung oder Antriebsart. -/
  benuetzungsart : Bool
  antriebsart : Bool
  /-- lit i und j: Lage der Gegengewichtsfahrbahn, Lage oder Entfall von Triebwerks- oder Rollenraum. -/
  gegengewichtsbahn : Bool
  triebwerksraumLage : Bool
  /-- lit k: Zugang oder Maße des Triebwerks- oder Rollenraums, wenn Stand- oder Brandsicherheit gefährdet werden. -/
  triebwerksraumZugangGefaehrdend : Bool
  /-- lit l: Schachtkopfhöhe oder Grubentiefe, wenn ein Schutzraum verringert wird. -/
  schutzraumVerringert : Bool
  /-- lit m: Zugänglichkeit zu Ladestellen eingeschränkt. -/
  zugangEingeschraenkt : Bool
  /-- lit n: Beanspruchung von Schacht und Gebäudeteilen bei der Errichtung und jetzt. -/
  beanspruchungErrichtung : Nat
  beanspruchungNeu : Nat

/-- Eine Änderung, die nichts ändert (Ausgangspunkt der Beispiele). -/
def musterKeine : Aenderung :=
  { mehrHaltestellen := false, lageVerschiebungMm := 0, lageSonstGeaendert := false, foerderhoeheMm := 0, nennlastAlt := 100, nennlastNeu := 100,
    fahrkorbmasseAlt := 100, fahrkorbmasseNeu := 100, geschwindigkeitAlt := 100, geschwindigkeitNeu := 100,
    schachttuerart := false, schachttuerMm := 0, benuetzungsart := false, antriebsart := false, gegengewichtsbahn := false,
    triebwerksraumLage := false, triebwerksraumZugangGefaehrdend := false, schutzraumVerringert := false,
    zugangEingeschraenkt := false, beanspruchungErrichtung := 100, beanspruchungNeu := 100 }

/-- § 6 Abs 5 lit c und n: Erhöhung um mehr als 10 %. -/
def mehrAls10Prozent (alt neu : Nat) : Bool := decide (alt * 110 < neu * 100)

/-- § 6 Abs 5 lit d: Änderung um mehr als 10 % nach oben oder unten. -/
def aenderungUeber10Prozent (alt neu : Nat) : Bool :=
  mehrAls10Prozent alt neu || decide (neu * 100 < alt * 90)

/-- § 6 Abs 5 lit a bis n: trifft eines der genannten Beispiele zu? -/
def genannterFall (a : Aenderung) : Bool :=
  a.mehrHaltestellen || a.lageSonstGeaendert || decide (250 < a.lageVerschiebungMm) || decide (250 < a.foerderhoeheMm)
  || mehrAls10Prozent a.nennlastAlt a.nennlastNeu || mehrAls10Prozent a.fahrkorbmasseAlt a.fahrkorbmasseNeu
  || aenderungUeber10Prozent a.geschwindigkeitAlt a.geschwindigkeitNeu || a.schachttuerart || decide (50 < a.schachttuerMm)
  || a.benuetzungsart || a.antriebsart || a.gegengewichtsbahn || a.triebwerksraumLage || a.triebwerksraumZugangGefaehrdend
  || a.schutzraumVerringert || a.zugangEingeschraenkt || mehrAls10Prozent a.beanspruchungErrichtung a.beanspruchungNeu

/-- § 6 Abs 5: wesentlich, wenn ein genannter Fall vorliegt oder die Änderung auf die Beschaffenheit nach § 5 von Einfluss sein
    kann (`einfluss`, Wertung). `offen` vor der gelesenen Fassung. -/
def wesentlich (stichtag : Datum) (a : Aenderung) (einfluss : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (Wertung.ofBool (genannterFall a)).oder einfluss

/-- § 6 Abs 6 lit a bis d: Änderungen an Fahrtreppen und Fahrsteigen. -/
structure FahrtreppenAenderung where
  geschwindigkeit : Bool
  traggeruest : Bool
  balustrade : Bool
  einbauortImGebaeude : Bool

/-- § 6 Abs 5 und 6: bei Fahrtreppen und Fahrsteigen. Abs 6 nennt weitere Fälle und schließt Abs 5 nicht aus, der für jede
    überwachungsbedürftige Hebeanlage gilt (`sonst`, etwa die Antriebsart, lit h). -/
def fahrtreppeWesentlich (stichtag : Datum) (a : FahrtreppenAenderung) (sonst : Aenderung) (einfluss : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (Wertung.ofBool (a.geschwindigkeit || a.traggeruest || a.balustrade || a.einbauortImGebaeude || genannterFall sonst)).oder einfluss

/-! ## Vorprüfung und Abnahmeprüfung (§§ 6 und 7) -/

/-- § 6 Abs 1: Ist vor dem Vorhaben eine Vorprüfung durchzuführen? Beim Einbau immer, bei einer Änderung, wenn sie wesentlich
    ist. Der Wortlaut nennt wesentliche Änderungen ‚im Rahmen eines Umbaus oder einer Modernisierung‘; das Modell setzt voraus, dass
    die beurteilte Änderung eine solche ist. -/
def vorpruefungNoetig (stichtag : Datum) (einbau : Bool) (wesentlicheAenderung : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else (Wertung.ofBool einbau).oder wesentlicheAenderung

/-- § 6 Abs 3, 4 und 7: Was der Aufzugsprüfer nach der Vorprüfung zu tun hat. -/
structure PrueferPflichten where
  /-- Abs 3: Prüfzeugnis ausstellen. -/
  pruefzeugnis : Bool
  /-- Abs 4: die Behörde unverzüglich schriftlich verständigen; Abs 7: unverzüglich. -/
  behoerdeVerstaendigen : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 3, 4 und 7. `verbesserungenOffen`: vom Prüfer vorgeschlagene Verbesserungen wurden innerhalb angemessener Frist nicht
    durchgeführt. -/
def nachVorpruefung (stichtag : Datum) (positiv verbesserungenOffen : Bool) : Option PrueferPflichten :=
  if stichtag.lt fassungAb then none
  else some ⟨positiv, !positiv || verbesserungenOffen⟩

/-- § 7 Abs 1 und 2: Darf die neu eingebaute oder wesentlich geänderte Anlage (`neuOderGeaendert`) in Betrieb gehen? Erst
    wenn das Prüfzeugnis ausgestellt und im Aufzugsbuch hinterlegt ist. Ohne erstmalige Inbetriebnahme oder wesentliche
    Änderung ist keine Abnahmeprüfung vorgesehen (`none`). -/
def inbetriebnahmeZulaessig (stichtag : Datum) (neuOderGeaendert zeugnisAusgestellt zeugnisHinterlegt : Bool) : Option Bool :=
  if stichtag.lt fassungAb || !neuOderGeaendert then none
  else some (zeugnisAusgestellt && zeugnisHinterlegt)

/-- § 7 Abs 1: Wer die Abnahmeprüfung durchführen darf. `befasst`: der Prüfer der Vorprüfung; ein anderer nur in begründeten
    Fällen (Wertung). `vorpruefung`: es gab eine Vorprüfung; ohne sie (etwa beim privaten Treppenschrägaufzug, für den § 6 nicht
    gilt und § 7 nur sinngemäß) sagt der Wortlaut nicht, wer prüft (`offen`). -/
def abnahmeDurch (stichtag : Datum) (vorpruefung befasst : Bool) (begruendeterFall : Wertung) : Wertung :=
  if stichtag.lt fassungAb || !vorpruefung then .offen
  else (Wertung.ofBool befasst).oder begruendeterFall

/-- § 7 Abs 3: Die Folge eines Betriebs ohne Prüfzeugnis. -/
structure Betriebsfolge where
  /-- „hat … zu untersagen“. -/
  untersagen : Bool
  /-- „kann … durch … Befehls- und Zwangsgewalt sperren“. -/
  sperreZulaessig : Wertung
  deriving DecidableEq, Repr

/-- § 7 Abs 3: Betrieb ohne Prüfzeugnis nach Abs 2. `neuOderGeaendert`: die Anlage war nach § 7 Abs 1 abzunehmen (erstmalige
    Inbetriebnahme oder wesentliche Änderung). Sonst, etwa bei Anlagen mit rechtskräftiger Bewilligung nach früherem Recht
    (§ 18 Abs 1; Art II Abs 2 LGBl. Nr. 47/2011), `none`: Abs 3 regelt den Fall nicht. -/
def betriebOhneZeugnis (stichtag : Datum) (neuOderGeaendert inBetrieb zeugnisVorhanden : Bool) (gefahrImVerzug : Wertung) :
    Option Betriebsfolge :=
  if stichtag.lt fassungAb || !neuOderGeaendert then none
  else some (if inBetrieb && !zeugnisVorhanden then ⟨true, gefahrImVerzug⟩ else ⟨false, .nein⟩)

example : betriebOhneZeugnis ⟨2027, 1, 1⟩ false true false .ja = none := by decide

/-! ## Mängel (§ 9 Abs 1, Abs 2 Satz 3 und Abs 3) -/

/-- § 9 Abs 2 Satz 3: Verständigung der Behörde auch, wenn der Prüfer eine wesentliche Änderung ohne Einhaltung des § 7 Abs 1
    feststellt. -/
def verstaendigungWegenAenderung (stichtag : Datum) (wesentlicheAenderung : Wertung) (abnahmeGeprueft : Bool) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else if abnahmeGeprueft then .nein else wesentlicheAenderung

/-- § 9 Abs 3: Die Behörde hat die unverzügliche Behebung aufzutragen, wenn die Anlage nicht dem Gesetz entspricht. -/
def behebungsauftrag (stichtag : Datum) (entsprichtGesetz : Wertung) : Wertung :=
  if stichtag.lt fassungAb then .offen else entsprichtGesetz.nicht

/-! ## Umbau nicht CE-gekennzeichneter Anlagen (§ 15b) -/

/-- § 15b: Muss beim Umbau oder der Modernisierung eine Verbesserung der Sicherheit sichergestellt werden? Nur bei Anlagen, die
    vor Inkrafttreten der MSV oder der ASV 1996 in Verkehr gebracht und/oder in Betrieb genommen und daher nicht CE-gekennzeichnet
    sind (`altOhneCE`, Tatsache). Die nach § 15b Satz 2 sinngemäß anzuwendende Ausnahme des § 23 Abs 2 HBV 2009 (Ersatzbauteile
    bei technischer Inkompatibilität) ist nicht modelliert. Die Modernisierung von Aufzügen und Hebeeinrichtungen folgt zusätzlich § 16 Abs 2 HBV 2009. -/
def verbesserungBeiUmbau (stichtag : Datum) (altOhneCE umbauOderModernisierung : Bool) : Option Bool :=
  if stichtag.lt fassung2021 then none else some (altOhneCE && umbauOderModernisierung)

/-! ## Sätze -/

/-- § 6 Abs 5 lit h: Eine Änderung der Antriebsart ist wesentlich, was immer die Wertung zum Einfluss sagt. -/
theorem antriebsart_immer_wesentlich (stichtag : Datum) (a : Aenderung) (w : Wertung) (h : a.antriebsart = true)
    (ht : stichtag.lt fassungAb = false) : wesentlich stichtag a w = .ja := by
  have : genannterFall a = true := by simp [genannterFall, h]
  cases w <;> simp [wesentlich, ht, this, Wertung.oder, Wertung.ofBool]

/-- § 6 Abs 5 lit a: Die Verschiebung einer Haltestelle um höchstens 25 cm allein ist kein genannter Fall; es bleibt bei der
    Wertung. -/
theorem verschiebung_bis_25cm_zaehlt_nicht (stichtag : Datum) (mm : Nat) (w : Wertung) (h : mm ≤ 250)
    (ht : stichtag.lt fassungAb = false) : wesentlich stichtag { musterKeine with lageVerschiebungMm := mm } w = w := by
  have : genannterFall { musterKeine with lageVerschiebungMm := mm } = false := by
    have h' : ¬ 250 < mm := by omega
    simp only [genannterFall, musterKeine, decide_eq_false h']
    rfl
  cases w <;> simp [wesentlich, ht, this, Wertung.oder, Wertung.ofBool]

/-- § 6 Abs 5 lit n: Zwei Erhöhungen der Beanspruchung um je 6 % (100 → 106 → 112) sind zusammen mehr als 10 % über dem Stand der
    Errichtung, jede für sich nicht. -/
theorem zwei_kleine_erhoehungen :
    mehrAls10Prozent 100 106 = false ∧ mehrAls10Prozent 106 112 = false ∧ mehrAls10Prozent 100 112 = true := by decide

/-- § 7 Abs 2: Ohne ausgestelltes oder ohne hinterlegtes Zeugnis darf die neue oder wesentlich geänderte Anlage nie in Betrieb
    (ausgewiesen: entfaltet die Definition). -/
theorem ohne_zeugnis_nie_betrieb (stichtag : Datum) (n a b : Bool) (h : inbetriebnahmeZulaessig stichtag n a b = some true) :
    a = true ∧ b = true := by
  unfold inbetriebnahmeZulaessig at h
  split at h
  · cases h
  · simpa using h

/-- § 7 Abs 2 und 3: Wird die neu eingebaute oder wesentlich geänderte Anlage ohne Zeugnis betrieben, ist der Betrieb zu untersagen, auch ohne Gefahr. -/
theorem untersagung_auch_ohne_gefahr (stichtag : Datum) (g : Wertung) (ht : stichtag.lt fassungAb = false) :
    (betriebOhneZeugnis stichtag true true false g).map (·.untersagen) = some true := by
  simp [betriebOhneZeugnis, ht]

/-! ## Beispiele -/

example : massgeblicheVerordnung ⟨2027, 1, 1⟩ .aufzug = some .asv2015 := by decide
example : massgeblicheVerordnung ⟨2027, 1, 1⟩ .hubtisch = some .msv2010 := by decide
example : massgeblicheVerordnung ⟨2021, 5, 31⟩ .aufzug = none := by decide

example : wesentlich ⟨2027, 1, 1⟩ musterKeine .nein = .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ musterKeine .offen = .offen := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with mehrHaltestellen := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with lageVerschiebungMm := 250 } .nein = .nein :=
  verschiebung_bis_25cm_zaehlt_nicht ⟨2027, 1, 1⟩ 250 .nein (by omega) (by decide)
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with lageVerschiebungMm := 251 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with lageSonstGeaendert := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with foerderhoeheMm := 250 } .nein = .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with foerderhoeheMm := 251 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with nennlastNeu := 110 } .nein = .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with nennlastNeu := 111 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with fahrkorbmasseNeu := 111 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with nennlastNeu := 50 } .nein = .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with geschwindigkeitNeu := 90 } .nein = .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with geschwindigkeitNeu := 89 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with geschwindigkeitNeu := 111 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with schachttuerart := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with schachttuerMm := 50 } .nein = .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with schachttuerMm := 51 } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with benuetzungsart := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with antriebsart := true } .offen = .ja :=
  antriebsart_immer_wesentlich ⟨2027, 1, 1⟩ _ _ rfl (by decide)
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with gegengewichtsbahn := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with triebwerksraumLage := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with triebwerksraumZugangGefaehrdend := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with schutzraumVerringert := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with zugangEingeschraenkt := true } .nein = .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ { musterKeine with beanspruchungNeu := 111 } .nein = .ja := by decide
example : wesentlich ⟨2013, 12, 31⟩ { musterKeine with antriebsart := true } .ja = .offen := by decide

example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨false, false, false, false⟩ musterKeine .nein = .nein := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨true, false, false, false⟩ musterKeine .nein = .ja := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨false, true, false, false⟩ musterKeine .nein = .ja := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨false, false, true, false⟩ musterKeine .nein = .ja := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨false, false, false, true⟩ musterKeine .nein = .ja := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨false, false, false, false⟩ musterKeine .offen = .offen := by decide
example : fahrtreppeWesentlich ⟨2027, 1, 1⟩ ⟨false, false, false, false⟩ { musterKeine with antriebsart := true } .nein = .ja := by decide
example : fahrtreppeWesentlich ⟨2013, 12, 31⟩ ⟨true, false, false, false⟩ musterKeine .nein = .offen := by decide

example : vorpruefungNoetig ⟨2027, 1, 1⟩ true .nein = .ja := by decide
example : vorpruefungNoetig ⟨2027, 1, 1⟩ false .nein = .nein := by decide
example : vorpruefungNoetig ⟨2027, 1, 1⟩ false .ja = .ja := by decide
example : vorpruefungNoetig ⟨2013, 1, 1⟩ true .ja = .offen := by decide

example : nachVorpruefung ⟨2027, 1, 1⟩ true false = some ⟨true, false⟩ := by decide
example : nachVorpruefung ⟨2027, 1, 1⟩ true true = some ⟨true, true⟩ := by decide
example : nachVorpruefung ⟨2027, 1, 1⟩ false false = some ⟨false, true⟩ := by decide
example : nachVorpruefung ⟨2013, 1, 1⟩ false false = none := by decide

example : inbetriebnahmeZulaessig ⟨2027, 1, 1⟩ true true true = some true := by decide
example : inbetriebnahmeZulaessig ⟨2027, 1, 1⟩ true true false = some false := by decide
example : inbetriebnahmeZulaessig ⟨2027, 1, 1⟩ true false true = some false := by decide
example : true = true ∧ true = true := ohne_zeugnis_nie_betrieb ⟨2027, 1, 1⟩ true true true (by decide)
example : inbetriebnahmeZulaessig ⟨2013, 1, 1⟩ true true true = none := by decide

example : inbetriebnahmeZulaessig ⟨2027, 1, 1⟩ false true true = none := by decide
example : abnahmeDurch ⟨2027, 1, 1⟩ false true .ja = .offen := by decide
example : abnahmeDurch ⟨2027, 1, 1⟩ true true .nein = .ja := by decide
example : abnahmeDurch ⟨2027, 1, 1⟩ true false .nein = .nein := by decide
example : abnahmeDurch ⟨2027, 1, 1⟩ true false .offen = .offen := by decide
example : abnahmeDurch ⟨2013, 1, 1⟩ true true .ja = .offen := by decide

example : betriebOhneZeugnis ⟨2027, 1, 1⟩ true true false .ja = some ⟨true, .ja⟩ := by decide
example : (betriebOhneZeugnis ⟨2027, 1, 1⟩ true true false .nein).map (·.untersagen) = some true :=
  untersagung_auch_ohne_gefahr _ _ (by decide)
example : betriebOhneZeugnis ⟨2027, 1, 1⟩ true true true .ja = some ⟨false, .nein⟩ := by decide
example : betriebOhneZeugnis ⟨2027, 1, 1⟩ true false false .ja = some ⟨false, .nein⟩ := by decide
example : betriebOhneZeugnis ⟨2013, 1, 1⟩ true true false .ja = none := by decide

example : verstaendigungWegenAenderung ⟨2027, 1, 1⟩ .ja false = .ja := by decide
example : verstaendigungWegenAenderung ⟨2027, 1, 1⟩ .ja true = .nein := by decide
example : verstaendigungWegenAenderung ⟨2027, 1, 1⟩ .offen false = .offen := by decide
example : verstaendigungWegenAenderung ⟨2013, 1, 1⟩ .ja false = .offen := by decide

example : behebungsauftrag ⟨2027, 1, 1⟩ .nein = .ja := by decide
example : behebungsauftrag ⟨2027, 1, 1⟩ .ja = .nein := by decide
example : behebungsauftrag ⟨2027, 1, 1⟩ .offen = .offen := by decide
example : behebungsauftrag ⟨2013, 1, 1⟩ .nein = .offen := by decide

example : verbesserungBeiUmbau ⟨2027, 1, 1⟩ true true = some true := by decide
example : verbesserungBeiUmbau ⟨2027, 1, 1⟩ false true = some false := by decide
example : verbesserungBeiUmbau ⟨2027, 1, 1⟩ true false = some false := by decide
example : verbesserungBeiUmbau ⟨2021, 5, 31⟩ true true = none := by decide

end AustrianLawLean.KtnAG.Verfahren
