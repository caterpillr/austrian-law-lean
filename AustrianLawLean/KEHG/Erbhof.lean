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
seit 2017, 2018 bzw. 2019 (§ 24 Abs 4 bis 6). Für Erbfälle und Übertragungen vor dem 1. Juni 2019 gibt jede Funktion, die eine Fassungsregel anwendet, `offen` (`mitFassung`), weil die früheren Fassungen
hier nicht gelesen sind. Die Geltung nach dem Todestag (`geltungsbereichW`, § 24 Abs 2) gibt vor dem 1. 1. 2017 `offen` (§ 24 Abs 4: § 1 in der Fassung des ErbRÄG 2015 gilt erst seither); § 21 und § 22 knüpfen an
die Übertragung (§ 24 Abs 3), nicht an den Erbfall. Vor 1990 gilt das Gesetz vom 16. September 1903 (§ 25 Abs 1), das hier nicht modelliert ist.

## Modelliert

* `geltungsbereichW`: Erbhof in Kärnten (§ 1 Abs 1), Übernahme bereit (§ 1 Abs 3), Verstorbener nach dem 31. 12. 1989 (§ 24 Abs 2).
* `istErbhof`: Hofstelle, Mindestfläche von fünf Hektar und Durchschnittsertrag bis zum Sechsfachen des Bedarfs (§ 2 Abs 1 Satz 1, Fassung 2019).
* `stundungW`: die Frist der Abfindung, höchstens drei Jahre ab Rechtskraft der Einantwortung (§ 13 Abs 1 Satz 2).
* `sofortFaelligW`: sofortiges Begehren bei Veräußerung vor Ablauf der Frist, außer an Ehegatte, Elternteil oder Kind (§ 13 Abs 3, § 16 Abs 2).
* `nachtragPflicht`: die Nachtragserbteilung (§ 21 Abs 1 und 3; § 22 Abs 1 Z 1, Verwendung als Eingabe; bei Tausch nach Z 2 `offen`).
* `antragRechtzeitigW`: das Antragsrecht erlischt drei Jahre nach der Einverleibung (§ 22 Abs 2 Satz 2).

Die Zehnjahresfrist und das Erlöschen sind dieselben Regeln wie im Tiroler Höferechtsgesetz; sie stehen im gemeinsamen Modul
`Hoefe/Gemeinsam.lean`, dort mit dem Wortlaut der drei Gesetze.

## Annahmen

* **Lage:** „in Kärnten gelegen“ (§ 1 Abs 1) ist eine Eingabe.
* **Einigung (§ 13 Abs 1):** Die Stundung entscheidet nur das Gericht, wenn sich die Miterben nicht einigen (`mangelsEinigung`); sonst gibt es `none`.
* **Übernahme bereit (§ 1 Abs 3):** Ist sich keiner der Berufenen zur Übernahme bereit, ist das Gesetz nicht anzuwenden (`false`).
* **Bedarf einer fünfköpfigen Familie:** Der Betrag, den die Erhaltung erfordert, ist eine Eingabe in Cent (nicht berechnet).
* **Abfindung (§ 13 Abs 1):** Die Frist ist eine Stundung bis zum Tag `ende`; der Antrag des Übernehmers ist eine Wertung.
* **Veräußerung vor Ablauf (§ 13 Abs 3):** „vor Ablauf“ heißt: bis einschließlich zum Tag `frist` (Lesart).
* **Nachtragserbteilung:** Der Mehrbetrag, der Abzug für Verbesserungen und der bereits verwendete Betrag sind Eingaben (`Hoefe/Gemeinsam.lean`).

## Befunde

* **§ 2 Abs 1 nennt die Mindestfläche mit „wenigstens fünf Hektar“.** Ein Betrieb mit genau fünf Hektar (500 Ar) ist ein Erbhof, wenn die übrigen
  Merkmale vorliegen (`erbhof_flaeche_genau`).
* **COVID-19 (2020-03-22 bis 2020-04-30):** Die Fristen dieser Regeln sind solche des materiellen Rechts (Stundung, Nachtragserbteilung, Erlöschen des Antragsrechts); die Hemmungsregeln der COVID-19-Gesetze sind hier nicht angewandt, Fristen, die in diese Zeit fielen, sind nicht geprüft.
* **Die Stundung endet drei Jahre nach der Rechtskraft, nicht drei Jahre nach dem Tod.** Das Anerbengesetz (nicht in diesem Paket) hat dafür fünf Jahre
  vom Todestag.
* **Die Verwendung des Mehrbetrags ist an „gleichwertigen Grundstücken“ oder die Erhaltung der Leistungsfähigkeit gebunden** (§ 22 Abs 1 Z 1). Im Tiroler Gesetz (THRG § 25 Abs 4 Z 1) fehlt das Wort „gleichwertig“. Die Eingabe `verwendet` zählt nur Verwendungen dieser Art.

## Nicht modelliert

* § 3 (Hofbestandteile, Halthuben, Nutzungsrechte, Feststellung durch das Gericht) und § 2 Abs 2: Umfang des Hofes, Wertung der Zugehör.
* § 4 (Verfügungsfreiheit, Ausnahme vom Pflichtteil: Wertung): Zwar ist der Eigentümer nicht beschränkt; die Bevorzugung des Übernehmers ist
  ausdrücklich der letztwilligen Verfügung zugänglich.
* § 5 bis § 9 (Bestimmung des Übernehmers, Ausschluss, Vorrang bei mehreren Höfen): Rangregeln und Wertungen, hier
  nicht gerechnet.
* § 11 und § 12 (Erbteilung, Übernahmswert, Schätzung durch das Gericht): billiges Ermessen.
* § 14 (Aufschub der Erbteilung bei minderjährigem Übernehmer) und § 15 (Pflichtteil): Verfahren und Wertung.
* § 16 bis § 20 (Versorgung, Ausgedinge, Fruchtgenuss): § 16 Abs 1 nennt die Volljährigkeit und die Selbsterhaltung als Grenzen, die nicht eindeutig zueinander stehen (Lesart offen).
  Dieser Satz lässt offen, welche der beiden Grenzen gilt, wenn sie verschieden sind. Deshalb nicht modelliert, bis die Lesart geklärt ist
  (offene Lesart, im PR als offener Punkt).
* § 22 Abs 2 Satz 1 (wer den Antrag stellt) und § 22 Abs 1 Z 2 (Tausch): Wertungen der Antragsberechtigung und des Tauschs.
* § 25 (Außerkrafttreten des Gesetzes von 1903) und § 26 (Vollziehung): ohne Rechtsfolge für den Einzelfall.

## Rechtsprechung

Abfrage `judikatur "Krnt HöfeG"` im RIS: 100 Treffer in der Justiz, keiner im Verwaltungsgerichtshof, Landesverwaltungsgericht oder
Verfassungsgerichtshof; `judikatur "Krnt HöfeG 1990"`: 8 Justiz-Treffer. Die 14 neuesten sind im Zwischenspeicher der Abfrage gelesen; die Rechtssätze mit
Bezug zu § 2 und § 21 stehen unten.

## Spannungen

### Ab fünf Hektar soll es nach der Rechtsprechung nicht mehr auf den Ertrag ankommen
**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 1 Satz 1, in der Fassung 1990 wie 2019: „deren Durchschnittsertrag das Sechsfache des zur Erhaltung einer fünfköpfigen Familie Erforderlichen nicht übersteigt“.

**Rechtsprechung:** OGH 6 Ob 24/99v, RS0111735 (ECLI:AT:OGH0002:1999:RS0111735): Mit der Untergrenze von fünf Hektar liegt ein Erbhof vor, ohne dass es auf
einen erzielbaren Ertrag ankäme. Der Rechtssatz betrifft den Betrieb ab fünf Hektar, und die Obergrenze des Ertrags ist in der damaligen Fassung dieselbe.

**Modell:** `istErbhof` folgt dem Wortlaut und verlangt beides: die Fläche (500 Ar) und die Ertragsgrenze. `istErbhofW` gibt für einen Betrieb ab fünf
Hektar mit höherem Ertrag `offen` (Beispiel unten), weil der Rechtssatz auf den Ertrag nicht abstellt. Ob er auch die Obergrenze meint, sagt er nicht; die
Entscheidungstexte sind nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 13, 21, 22, 24 Kärntner Erbhöfegesetz 1990 (Erbhof, Stundung, Nachtragserbteilung) | `istErbhof`, `nachtragPflicht`

namespace AustrianLawLean.KEHG.Erbhof

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Hoefe.Gemeinsam

/-- Die Mindestfläche des Erbhofs: wenigstens fünf Hektar, also 500 Ar (§ 2 Abs 1). -/
def flaecheReicht (flaecheAr : Nat) : Bool := 500 ≤ flaecheAr

/-- Der Durchschnittsertrag übersteigt nicht das Sechsfache des zur Erhaltung einer fünfköpfigen Familie Erforderlichen (§ 2 Abs 1; Beträge in Cent). -/
def ertragReicht (ertragCent bedarfCent : Int) : Bool := ertragCent ≤ 6 * bedarfCent

/-- Erbhof nach dem Wortlaut des § 2 Abs 1 Satz 1 (den Rechtssatz zur Ertragsgrenze berücksichtigt erst `istErbhofW`): Hofstelle, land- oder forstwirtschaftlicher Betrieb (Abs 2 zählt Obst- und Gemüsebau dazu), Fläche und Ertrag. -/
def istErbhof (hofstelle landForstlich : Bool) (flaecheAr : Nat) (ertragCent bedarfCent : Int) : Bool :=
  hofstelle && landForstlich && flaecheReicht flaecheAr && ertragReicht ertragCent bedarfCent

/-- Ist es ein Erbhof (§ 2 Abs 1)? Die Fassung 2019 gilt für Erbfälle nach dem 31. Mai 2019 (§ 24 Abs 6), davor `offen`; `tod` ist der Todestag.
    Übersteigt nur der Ertrag die Grenze, ist das Ergebnis `offen`: Nach RS0111735 kommt es ab fünf Hektar nicht auf den Ertrag an. -/
def istErbhofW (tod : Datum) (hofstelle landForstlich : Bool) (flaecheAr : Nat) (ertragCent bedarfCent : Int) : Wertung :=
  mitFassung tod
    (if istErbhof hofstelle landForstlich flaecheAr ertragCent bedarfCent then .ja
     else if hofstelle && landForstlich && flaecheReicht flaecheAr then .offen
     else .nein)

/-- Geltung für die gesetzliche Erbteilung (§ 1 Abs 1 und 3, § 24 Abs 2): Der Erbhof liegt in Kärnten, sich zur Übernahme bereit erklärt jemand, und der
    Verstorbene ist nach dem Inkrafttreten (1. 1. 1990) verstorben. Der Verstorbene muss allein oder gemeinsam mit Ehegatte, Elternteil oder Kind
    Eigentümer gewesen sein (`eigentumAlleinOderFamilie`, § 1 Abs 1). Bei gewillkürter Nachfolge (`gesetzlicheErbfolge = false`, § 1 Abs 2, Voraussetzungen nicht
    modelliert) ist das Ergebnis `offen`. Für Todesfälle vor dem 1. 1. 2017 ebenfalls `offen`, weil § 1 in der Fassung des Erbrechts-Änderungsgesetzes 2015
    erst seit diesem Tag gilt (§ 24 Abs 4). Vor 1990 gilt das Gesetz von 1903 (§ 25 Abs 1), nicht hier. -/
def geltungsbereichW (inKaernten uebernahmeBereit eigentumAlleinOderFamilie gesetzlicheErbfolge : Bool) (tod : Datum) : Wertung :=
  if !inKaernten then .nein
  else if !uebernahmeBereit then .nein
  else if !eigentumAlleinOderFamilie then .nein
  else if Datum.le tod ⟨1989, 12, 31⟩ then .nein
  else if Datum.le tod ⟨2016, 12, 31⟩ then .offen
  else if !gesetzlicheErbfolge then .offen
  else .ja

/-- Die Frist der Abfindung (§ 13 Abs 1 Satz 2): eine Stundung bis `ende`, höchstens drei Jahre ab der Rechtskraft der Einantwortung. Nur wenn sich die
    Miterben nicht einigen (`mangelsEinigung`), entscheidet das Gericht; sonst `none`. -/
def stundungW (mangelsEinigung : Bool) (antrag : Wertung) (ende rechtskraft : Datum) : Option Wertung :=
  if mangelsEinigung then some (mitFassung rechtskraft (stundungZulaessigW antrag ende rechtskraft)) else none

/-- Können die Abfindungsberechtigten die Auszahlung sogleich begehren (§ 13 Abs 3)? Ja, wenn vor Ablauf der Frist an einen anderen als Ehegatte,
    Elternteil oder Kind veräußert wird; nicht der Nachkomme, der noch auf dem Hof versorgt wird (`versorgtAufHof`, § 16 Abs 2). -/
def sofortFaelligW (uebertragung frist : Datum) (anFamilie versorgtAufHof : Bool) : Wertung :=
  if versorgtAufHof then .nein
  else mitFassung uebertragung (Wertung.ofBool (sofortFaellig uebertragung frist anFamilie))

/-- Besteht eine Pflicht zur Nachtragserbteilung (§ 21 Abs 1 und 3, § 22 Abs 1)? Ein Erwerb durch Angehörige (`anFamilie`) ist nach dem Wortlaut nur für Ehegatte,
    Elternteil und Kind ausgenommen. `erloes`, `uebernahmswert`, `verbesserungen`, `verwendet` in Cent;
    `uebertragung` muss innerhalb der zehn Jahre liegen (Lesart: am Tag des Fristendes noch rechtzeitig). `verkuerzung`: ob der weichende Miterbe
    gegenüber der nichtbäuerlichen Erbfolge verkürzt ist (RS0050443). -/
def nachtragPflicht (tod volljaehrig uebertragung : Datum) (minderjaehrigBeiTod anFamilie weitereGeradeLinie tausch : Bool)
    (erloes uebernahmswert verbesserungen verwendet : Int) (verkuerzung : Wertung) : Wertung :=
  let w := mitFassung uebertragung
    (nachtragsPflicht (rechtzeitig (nachtragsfristRechnerisch tod volljaehrig minderjaehrigBeiTod) uebertragung)
      anFamilie (offenerBetrag erloes uebernahmswert verbesserungen verwendet) verkuerzung)
  if Datum.lt uebertragung tod then .offen
  else if weitereGeradeLinie || tausch then Wertung.und .offen w else w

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
/-- Fünf Hektar, aber ein Ertrag über der Grenze: nach dem Wortlaut kein Erbhof, mit RS0111735 `offen`. Unter fünf Hektar bleibt es bei `nein`. -/
example : istErbhof true true 500 600001 100000 = false ∧ istErbhofW ⟨2026, 1, 1⟩ true true 500 600001 100000 = .offen := by decide
example : istErbhofW ⟨2026, 1, 1⟩ true true 499 600000 100000 = .nein := by decide
example : istErbhofW ⟨2018, 1, 1⟩ true true 1000 600000 100000 = .offen := by decide

example : geltungsbereichW true true true true ⟨1990, 1, 1⟩ = .offen := by decide
example : geltungsbereichW true true true true ⟨1989, 12, 31⟩ = .nein := by decide
example : geltungsbereichW true true true true ⟨2016, 12, 31⟩ = .offen ∧ geltungsbereichW true true true true ⟨2017, 1, 1⟩ = .ja := by decide
example : geltungsbereichW false true true true ⟨2026, 1, 1⟩ = .nein := by decide
example : geltungsbereichW true false true true ⟨2026, 1, 1⟩ = .nein := by decide

example : geltungsbereichW true true false true ⟨2026, 1, 1⟩ = .nein := by decide
example : geltungsbereichW true true true false ⟨2026, 1, 1⟩ = .offen := by decide

example : stundungW true .ja ⟨2029, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja := by decide
example : stundungW true .ja ⟨2029, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein := by decide
example : stundungW true .ja ⟨2029, 3, 2⟩ ⟨2019, 1, 1⟩ = some .offen := by decide
example : stundungW false .ja ⟨2031, 3, 2⟩ ⟨2026, 3, 2⟩ = none := by decide

example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false false = .ja := by decide
example : sofortFaelligW ⟨2029, 3, 3⟩ ⟨2029, 3, 2⟩ false false = .nein := by decide
example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ true false = .nein := by decide

/-- Die Nachtragserbteilung: Verkauf eines Hofes mit Übernahmswert 100 000 Euro um 150 000 Euro, ohne Verbesserungen, zwei Jahre nach dem Tod. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .ja := by decide
/-- Ohne festgestellte Verkürzung des weichenden Miterben (RS0050443) bleibt es offen; steht fest, dass er nicht verkürzt ist, besteht keine Pflicht. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .offen = .offen := by decide
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .nein = .nein := by decide
/-- Gleicher Fall, Verkauf an das Kind: keine Nachtragserbteilung. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false true false false 15000000 10000000 0 0 .ja = .nein := by decide
/-- Der Erlös bleibt im Verwendungsbetrag: nichts herauszugeben. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 5000000 .ja = .nein := by decide

example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 1⟩ = .ja := by decide
/-- Die Frist endet am Samstag 1. 1. 2028; am Sonntag 2. 1. ist es offen (Art 5 EuFrÜb: Montag 3. 1.), am Dienstag 4. 1. nicht mehr. -/
example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 2⟩ = .offen := by decide
example : antragRechtzeitigW ⟨2025, 1, 1⟩ ⟨2028, 1, 4⟩ = .nein := by decide

/-- Genau fünf Hektar reichen, ein Ar weniger nicht (§ 2 Abs 1). -/
theorem erbhof_flaeche_genau : flaecheReicht 500 = true ∧ flaecheReicht 499 = false := by decide

/-- Erwirbt Ehegatte, Elternteil oder Kind, wird nichts vorzeitig fällig, gleich wann übertragen wird (§ 13 Abs 3 Satz 2). -/
theorem angehoerige_nie_sofort (u f : Datum) : sofortFaellig u f true = false := by
  simp [sofortFaellig]

/-- Verkauf an ein Enkelkind (`weitereGeradeLinie`): Wortlaut und Rechtssatz gehen auseinander, also offen. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false true false 15000000 10000000 0 0 .ja = .offen := by decide
/-- Erwerb durch Tausch: Umfang des Wegfalls nicht gerechnet. -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false true 15000000 10000000 0 0 .ja = .offen := by decide
/-- Solange der Nachkomme auf dem Hof erhalten wird, ist seine Abfindung nicht sofort zu zahlen. -/
example : sofortFaelligW ⟨2028, 6, 1⟩ ⟨2029, 3, 2⟩ false true = .nein := by decide

/-- Eine Übertragung vor dem Tod liegt nicht „nach dem Tod“; die analoge Anwendung bei Übergabe zu Lebzeiten ist nicht gerechnet, daher `offen`. -/
example : nachtragPflicht ⟨2025, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2025, 6, 14⟩ false false false false 15000000 10000000 0 0 .ja = .offen ∧
    nachtragPflicht ⟨2025, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2025, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .ja := by decide

/-- War der Anerbe beim Tod minderjährig, laufen die zehn Jahre ab der Volljährigkeit (hier 1. 1. 2030). -/
example : nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2031, 6, 15⟩ true false false false 15000000 10000000 0 0 .ja = .ja ∧
    nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2031, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .nein := by decide

end AustrianLawLean.KEHG.Erbhof
