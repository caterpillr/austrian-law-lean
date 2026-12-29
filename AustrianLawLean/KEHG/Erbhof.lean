import AustrianLawLean.Hoefe.Gemeinsam

/-!
# Kärntner Erbhöfegesetz 1990: Erbhof, Geltung, Stundung, Veräußerung und Nachtragserbteilung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, Gesetzesnummer 10002891 (Bundesgesetz 1990, Art. III und Art. 31 bis 32 der
Änderung BGBl. I Nr. 112/2003). Modelliert: § 1 Abs 1 und 3 (`NOR40173207`, Fassung seit 1. 1. 2017), § 2 Abs 1 (`NOR40214146`,
Fassung 2019), § 13 Abs 1 und 3 (`NOR12034997`), § 21 Abs 1 bis 3 (`NOR40173219`), § 22 Abs 1 und 2 (`NOR40173220`), § 24 Abs 2 und 3 (`NOR40214152`,
Fassung 2019). Die Wortlaute stehen im Zwischenspeicher, zitate.py prüft sie gegen den Normtext.

## Geltungsbeginn

Das Gesetz tritt am 1. Jänner 1990 in Kraft (§ 24 Abs 1). Es gilt für Erbfälle, in denen der Verstorbene nach dem Inkrafttreten verstirbt (§ 24 Abs 2);
§ 21 und § 22 gelten, wenn der Übernehmer nach dem Inkrafttreten überträgt (§ 24 Abs 3). Die modellierten Paragraphen haben ihre heutige Fassung
seit 2017, 2018 bzw. 2019 (§ 24 Abs 4 bis 6). Für Erbfälle und Übertragungen vor dem 1. Juni 2019 gibt jede Funktion `offen` (`mitFassung`), weil die
früheren Fassungen hier nicht gelesen sind. Vor 1990 gilt das Gesetz vom 16. September 1903 (§ 25 Abs 1), das hier nicht modelliert ist.

## Modelliert

* `geltungsbereichW`: Erbhof in Kärnten (§ 1 Abs 1), Übernahme bereit (§ 1 Abs 3), Verstorbener nach dem 31. 12. 1989 (§ 24 Abs 2).
* `istErbhof`: Hofstelle, Mindestfläche von fünf Hektar und Durchschnittsertrag bis zum Sechsfachen des Bedarfs (§ 2 Abs 1 Satz 1, Fassung 2019).
* `stundungW`: die Frist der Abfindung, höchstens drei Jahre ab Rechtskraft der Einantwortung (§ 13 Abs 1 Satz 2).
* `sofortFaelligW`: Veräußerung vor Ablauf der Frist, außer an Ehegatte, Elternteil oder Kind (§ 13 Abs 3).
* `nachtragPflicht`: die Nachtragserbteilung (§ 21 Abs 1 und 3; § 22 Abs 1 Z 1 und 2, Verwendung als Eingabe).
* `antragRechtzeitigW`: das Antragsrecht erlischt drei Jahre nach der Einverleibung (§ 22 Abs 2 Satz 2).

Die Zehnjahresfrist und das Erlöschen sind die gleichen Regeln wie im Anerbengesetz und im Tiroler Höferechtsgesetz; sie stehen im gemeinsamen Modul
`Hoefe/Gemeinsam.lean`, dort mit dem Wortlaut der drei Gesetze.

## Annahmen

* **Lage:** „in Kärnten gelegen“ (§ 1 Abs 1) ist eine Eingabe.
* **Übernahme bereit (§ 1 Abs 3):** Ist sich keiner der Berufenen zur Übernahme bereit, ist das Gesetz nicht anzuwenden (`false`).
* **Bedarf einer fünfköpfigen Familie:** Der Betrag, den die Erhaltung erfordert, ist eine Eingabe in Cent (nicht berechnet).
* **Abfindung (§ 13 Abs 1):** Die Frist ist eine Stundung bis zum Tag `ende`; der Antrag des Übernehmers ist eine Wertung.
* **Veräußerung vor Ablauf (§ 13 Abs 3):** „vor Ablauf“ heißt: am Tag vor dem Tag, an dem die Frist endet (Lesart).
* **Nachtragserbteilung:** Der Mehrbetrag, der Abzug für Verbesserungen und der bereits verwendete Betrag sind Eingaben (`Hoefe/Gemeinsam.lean`).

## Befunde

* **§ 2 Abs 1 nennt die Mindestfläche mit „wenigstens fünf Hektar“.** Ein Betrieb mit genau fünf Hektar (500 Ar) ist ein Erbhof, wenn die übrigen
  Merkmale vorliegen (`erbhof_flaeche_genau`).
* **COVID-19 (2020-03-22 bis 2020-04-30):** Die Fristen dieser Regeln sind solche des materiellen Rechts (Stundung, Nachtragserbteilung, Erlöschen des Antragsrechts); die Hemmungsregeln der COVID-19-Gesetze sind hier nicht angewandt, Fristen, die in diese Zeit fielen, sind nicht geprüft.
* **Die Stundung endet drei Jahre nach der Rechtskraft, nicht drei Jahre nach dem Tod.** Das ist anders als im Anerbengesetz (§ 12 Abs 1: fünf Jahre
  vom Todestag).
* **Die Verwendung des Mehrbetrags ist an „gleichwertige Grundstücke“ oder die Erhaltung der Leistungsfähigkeit gebunden** (§ 22 Abs 1 Z 1, wie AnerbG § 18
  Abs 3 Z 1). Im Tiroler Gesetz (THRG § 25 Abs 4 Z 1) fehlt das Wort „gleichwertig“. Die Eingabe `verwendet` zählt nur Verwendungen dieser Art.

## Nicht modelliert

* § 3 (Hofbestandteile, Halthuben, Nutzungsrechte, Feststellung durch das Gericht) und § 2 Abs 2: Umfang des Hofes, Wertung der Zugehör.
* § 4 (Verfügungsfreiheit, Ausnahme vom Pflichtteil: Wertung): Zwar ist der Eigentümer nicht beschränkt; die Bevorzugung des Übernehmers ist
  ausdrücklich der letztwilligen Verfügung zugänglich.
* § 5 bis § 9 (Bestimmung des Übernehmers, Ausschluss, Vorrang bei mehreren Höfen): Rangregeln und Wertungen, im Anerbengesetz gleichartig, hier
  nicht gerechnet.
* § 11 und § 12 (Erbteilung, Übernahmswert, Schätzung durch das Gericht): billiges Ermessen.
* § 14 (Aufschub der Erbteilung bei minderjährigem Übernehmer) und § 15 (Pflichtteil): Verfahren und Wertung.
* § 16 bis § 20 (Versorgung, Ausgedinge, Fruchtgenuss): § 16 Abs 1 sagt „bis zu ihrer Volljährigkeit, längstens aber bis zu ihrer Selbsterhaltungsfähigkeit“.
  Dieser Satz lässt offen, welche der beiden Grenzen gilt, wenn sie verschieden sind. Deshalb nicht modelliert, bis die Lesart geklärt ist
  (offene Lesart, im PR als offener Punkt).
* § 22 Abs 2 Satz 1 (wer den Antrag stellt) und § 22 Abs 1 Z 2 (Tausch): Wertungen der Antragsberechtigung und des Tauschs.
* § 25 (Außerkrafttreten des Gesetzes von 1903) und § 26 (Vollziehung): ohne Rechtsfolge für den Einzelfall.

## Rechtsprechung

Abfrage `judikatur "Krnt HöfeG"` im RIS: 100 Treffer in der Justiz, keiner im Verwaltungsgerichtshof, Landesverwaltungsgericht oder
Verfassungsgerichtshof; `judikatur "Krnt HöfeG 1990"`: 8 Justiz-Treffer. Die 14 neuesten sind im Zwischenspeicher der Abfrage gelesen; die Rechtssätze mit
Bezug zu § 2 und § 21 stehen unten.

## Spannungen

### Ab fünf Hektar kommt es nach der Rechtsprechung nicht mehr auf den Ertrag an
**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 1 Satz 1 (Fassung 2019): „deren Durchschnittsertrag das Sechsfache des zur Erhaltung einer fünfköpfigen Familie Erforderlichen nicht übersteigt“.

**Rechtsprechung:** OGH 6 Ob 24/99v, RS0111735 (ECLI:AT:OGH0002:1999:RS0111735): Mit der Untergrenze von fünf Hektar liegt ein Erbhof vor, ohne dass es auf
einen erzielbaren Ertrag ankäme. Die Entscheidung betrifft die Untergrenze, nicht die Obergrenze des Ertrags.

**Modell:** `istErbhof` verlangt beides: die Fläche (500 Ar) und die Ertragsgrenze (das Sechsfache). Folgt man dem Rechtssatz, gäbe das Modell für einen Betrieb
mit fünf Hektar und zu hohem Ertrag ein zu enges `nein`; der Wortlaut der Obergrenze spricht gegen den Rechtssatz. Offen, bis geklärt ist, ob die
Obergrenze der älteren Fassung gilt (die Fassung 2019 ist hier gelesen; der Rechtssatz stammt aus einer früheren Zeit).

### Eine Weiterübertragung durch Angehörige: siehe `Hoefe/Gemeinsam.lean`
**Art:** Höchstgericht

**Wortlaut:** § 21 Abs 3 KEHG.

**Rechtsprechung:** OGH 6 Ob 275/07w, RS0124372 (ECLI:AT:OGH0002:2008:RS0124372): dazu dort.

**Modell:** Dort gesetzt, hier unverändert: die Ausnahme gilt nur für den Erwerb durch den Angehörigen selbst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KEHG.Erbhof

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Hoefe.Gemeinsam

/-- Die Mindestfläche des Erbhofs: wenigstens fünf Hektar, also 500 Ar (§ 2 Abs 1). -/
def flaecheReicht (flaecheAr : Nat) : Bool := 500 ≤ flaecheAr

/-- Der Durchschnittsertrag übersteigt nicht das Sechsfache des zur Erhaltung einer fünfköpfigen Familie Erforderlichen (§ 2 Abs 1; Beträge in Cent). -/
def ertragReicht (ertragCent bedarfCent : Int) : Bool := ertragCent ≤ 6 * bedarfCent

/-- Erbhof nach § 2 Abs 1 Satz 1: Hofstelle, land- oder forstwirtschaftlicher Betrieb (Abs 2 zählt Obst- und Gemüsebau dazu), Fläche und Ertrag. -/
def istErbhof (hofstelle landForstlich : Bool) (flaecheAr : Nat) (ertragCent bedarfCent : Int) : Bool :=
  hofstelle && landForstlich && flaecheReicht flaecheAr && ertragReicht ertragCent bedarfCent

/-- Ist es ein Erbhof (§ 2 Abs 1), mit dem Datum `stichtag` der Entscheidung oder Übertragung? Die Fassung 2019 gilt ab 1. 6. 2019; davor `offen`. -/
def istErbhofW (stichtag : Datum) (hofstelle landForstlich : Bool) (flaecheAr : Nat) (ertragCent bedarfCent : Int) : Wertung :=
  mitFassung stichtag (Wertung.ofBool (istErbhof hofstelle landForstlich flaecheAr ertragCent bedarfCent))

/-- Geltung für die gesetzliche Erbteilung (§ 1 Abs 1 und 3, § 24 Abs 2): Der Erbhof liegt in Kärnten, sich zur Übernahme bereit erklärt jemand, und der
    Verstorbene ist nach dem Inkrafttreten (1. 1. 1990) verstorben. Vor 1990 gilt das Gesetz von 1903 (§ 25 Abs 1), nicht hier. -/
def geltungsbereichW (inKaernten uebernahmeBereit : Bool) (tod : Datum) : Wertung :=
  if !inKaernten then .nein
  else if !uebernahmeBereit then .nein
  else if Datum.le tod ⟨1989, 12, 31⟩ then .nein
  else .ja

/-- Die Frist der Abfindung (§ 13 Abs 1 Satz 2): eine Stundung bis `ende`, höchstens drei Jahre ab der Rechtskraft der Einantwortung. -/
def stundungW (antrag : Wertung) (ende rechtskraft : Datum) : Wertung :=
  mitFassung rechtskraft (stundungZulaessigW antrag ende rechtskraft)

/-- Werden die Abfindungsansprüche sofort fällig (§ 13 Abs 3)? Ja, wenn vor Ablauf der Frist an einen anderen als Ehegatte, Elternteil oder Kind
    veräußert wird. -/
def sofortFaelligW (uebertragung frist : Datum) (anFamilie : Bool) : Wertung :=
  mitFassung uebertragung (Wertung.ofBool (sofortFaellig uebertragung frist anFamilie))

/-- Besteht eine Pflicht zur Nachtragserbteilung (§ 21 Abs 1 und 3, § 22 Abs 1)? `erloes`, `uebernahmswert`, `verbesserungen`, `verwendet` in Cent;
    `uebertragung` muss innerhalb der zehn Jahre liegen (Lesart: am Tag des Fristendes noch rechtzeitig). -/
def nachtragPflicht (tod volljaehrig uebertragung : Datum) (minderjaehrigBeiTod anFamilie : Bool)
    (erloes uebernahmswert verbesserungen verwendet : Int) : Wertung :=
  mitFassung uebertragung
    (nachtragsPflicht (rechtzeitig (nachtragsfristRechnerisch tod volljaehrig minderjaehrigBeiTod) uebertragung)
      anFamilie (offenerBetrag erloes uebernahmswert verbesserungen verwendet))

/-- Ist das Antragsrecht auf Nachtragserbteilung am Tag `antrag` noch da (§ 22 Abs 2 Satz 2)? Es erlischt drei Jahre nach der Einverleibung des
    Eigentumsrechts des Erwerbers. -/
def antragRechtzeitigW (einverleibung antrag : Datum) : Wertung :=
  mitFassung einverleibung (rechtzeitig (erloeschenRechnerisch einverleibung) antrag)

/-! ## Beispiele -/

example : flaecheReicht 500 = true := by decide
example : flaecheReicht 499 = false := by decide
example : ertragReicht 600000 100000 = true := by decide
example : ertragReicht 600001 100000 = false := by decide
example : istErbhof true true 500 600000 100000 = true := by decide
example : istErbhof true true 499 600000 100000 = false := by decide
example : istErbhof true false 800 100000 100000 = false := by decide
example : istErbhofW ⟨2019, 5, 31⟩ true true 500 600000 100000 = .offen := by decide
example : istErbhofW ⟨2026, 1, 1⟩ true true 500 600000 100000 = .ja := by decide

example : geltungsbereichW true true ⟨1990, 1, 1⟩ = .ja := by decide
example : geltungsbereichW true true ⟨1989, 12, 31⟩ = .nein := by decide
example : geltungsbereichW false true ⟨2026, 1, 1⟩ = .nein := by decide
example : geltungsbereichW true false ⟨2026, 1, 1⟩ = .nein := by decide

example : stundungW .ja ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja := by decide
example : stundungW .ja ⟨2029, 3, 3⟩ ⟨2026, 3, 2⟩ = .nein := by decide
example : stundungW .ja ⟨2029, 3, 2⟩ ⟨2019, 1, 1⟩ = .offen := by decide

example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false = .ja := by decide
example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ true = .nein := by decide

/-- Die Nachtragserbteilung: Verkauf eines Hofes mit Übernahmswert 100 000 Euro um 150 000 Euro, ohne Verbesserungen, zwei Jahre nach dem Tod. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false 15000000 10000000 0 0 = .ja := by decide
/-- Gleicher Fall, Verkauf an das Kind: keine Nachtragserbteilung. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false true 15000000 10000000 0 0 = .nein := by decide
/-- Der Erlös bleibt im Verwendungsbetrag: nichts herauszugeben. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false 15000000 10000000 0 5000000 = .nein := by decide

example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 1⟩ = .ja := by decide
/-- Die Frist endet am Samstag 1. 1. 2028; am Sonntag 2. 1. ist es offen (Art 5 EuFrÜb: Montag 3. 1.), am Dienstag 4. 1. nicht mehr. -/
example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 2⟩ = .offen := by decide
example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 4⟩ = .nein := by decide

/-- Bei Veräußerung an Fremde vor Ablauf der Frist wird die Abfindung sofort fällig: das gilt für jede Veräußerung, die vor dem Fristende liegt. -/
theorem angehoerige_nie_sofort (u f : Datum) : sofortFaellig u f true = false := by
  simp [sofortFaellig]

end AustrianLawLean.KEHG.Erbhof
