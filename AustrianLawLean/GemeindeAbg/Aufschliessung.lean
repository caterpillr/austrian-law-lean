import AustrianLawLean.GemeindeAbg.Kanal

/-!
# Aufschließungs- und Anliegerbeiträge der Gemeinden (Straße und Kanal, Landesrecht)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027
(Abruf mit `--datum 2027-01-01`, Vergleich der Bestimmungen eines Gesetzes nach Dokumentnummer und Text) ist für die gelesenen Bestimmungen gleich (NÖ Bauordnung 2014: nur § 5 anders, nicht hier gelesen; Wiener
Bauordnung: keine Änderung der gelesenen Bestimmungen). Rechtsgrundlage der Ermächtigung ist § 16 Abs 1 Z 15 FAG 2024 (Interessentenbeiträge) beziehungsweise § 6 Abs 1 Z 5 F-VG 1948
(ausschließliche Gemeindeabgaben; so die NÖ Bauordnung). Das Landesgesetz setzt den Rahmen; die **Gemeinde setzt Einheitssätze und Prozentsätze durch Verordnung** fest (Eingaben). Bauland- und Verkehrsflächen
regeln `NOeBO`, `OoeBauO`, `TBO`, `WrBO`, `SbgBauPolG` und die anderen Baugesetze nur im Baurecht; hier steht die Abgabe.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Niederösterreich | Bauordnung 2014 § 38 (Aufschließungsabgabe), § 39 (Ergänzungsabgabe) | `LNO40085469`, `LNO40085470` |
| Oberösterreich | Raumordnungsgesetz 1994 §§ 25, 26, 28 (Aufschließungsbeitrag, Erhaltungsbeitrag) | `LOO40021972`, `LOO40016689`, `LOO40023759` |
| Tirol | Verkehrsaufschließungs- und Ausgleichsabgabengesetz §§ 5, 7, 9 (Erschließungsbeitrag) | `LTI40050261`, `LTI40046824`, `LTI40050263` |
| Wien | Bauordnung für Wien § 51 (Anliegerbeitrag) | `LWI40017998` |
| Salzburg | Anliegerleistungsgesetz §§ 3, 6, 11 (Beleuchtung, Gehsteig, Hauptkanal) | `LSB40002238`, `LSB40002239`, `LSB12003083` |
| Kärnten, Burgenland, Vorarlberg | Aufschließungs- und Erschließungsbeitrag für den Kanal (K-GKG § 21; Kanalabgabegesetz § 4; Kanalisationsgesetz § 13); Kärnten auch für das Wasser (K-GWVG §§ 18, 20) | `LKT40019836`; `LBG40027117`; `LVB40045536`; `LKT12004635`, `LKT40016617` |
| Steiermark | **nicht gefunden** (siehe Befunde) | – |

Zitate (Wortlaut RIS):
* **Niederösterreich, § 38 Abs 3 bis 6 (`LNO40085469`):** „Sie wird aus dem Produkt von Berechnungslänge (BL), Bauklassenkoeffizient (BKK) und Einheitssatz (ES) errechnet: A = BL x BKK x ES“. „Die Berechnungslänge ist die Seite eines mit dem Bauplatz flächengleichen Quadrates: Bauplatzfläche = BF  BL = √BF“.
  „Der Bauklassenkoeffizient beträgt: in der Bauklasse I 1,00 und bei jeder weiteren zulässigen Bauklasse um je 0,25 mehr, in Industriegebieten und verkehrsbeschränkten Industriegebieten ohne Bauklassenfestlegung 2,00“; „Im Baulandbereich ohne Bebauungsplan beträgt der Bauklassenkoeffizient mindestens 1,25, sofern nicht eine Höhe eines Gebäudes bewilligt wird oder zulässig ist, die einer höheren Bauklasse entspricht als der Bauklasse II.“
  „Der Einheitssatz ist die Summe der durchschnittlichen Herstellungskosten einer 3 m breiten Fahrbahnhälfte, eines 1,25 m breiten Gehsteiges, der Oberflächenentwässerung und der Beleuchtung der Fahrbahnhälfte und des Gehsteiges pro Laufmeter.“ „Der Einheitssatz ist mit Verordnung des Gemeinderates festzusetzen.“
  Abs 2: Vorauszahlung auf die Aufschließungsabgabe „einheitlich für alle durch die Gemeindestraße aufgeschlossenen Grundstücke in einer Höhe von 20 % bis 80 % der Aufschließungsabgabe, wenn mit dem Bau der Straße erst begonnen wird, in einer Höhe von 10 % bis 40 % der Aufschließungsabgabe, wenn mit dem Bau der Straße schon begonnen wurde“.
  § 39 (`LNO40085470`): Ergänzungsabgabe: „Von der Summe der neuen Berechnungslängen wird die Summe der damaligen Berechnungslängen abgezogen. Der Differenzbetrag wird mit dem zur Zeit der Bewilligung der Grenzänderung (§ 10) geltenden Bauklassenkoeffizienten und Einheitssatz multipliziert“.
* **Oberösterreich, §§ 26, 28 (`LOO40016689`, `LOO40023759`):** „Der Einheitssatz beträgt für die Aufschließung durch eine Abwasserentsorgungsanlage 1,45 Euro und für die Aufschließung durch eine Wasserversorgungsanlage 73 Cent pro Quadratmeter. Für Grundstücke in den Widmungen gemischte Baugebiete […], Betriebsbaugebiete, Industriegebiete und Ländeflächen betragen die Beträge 73 Cent und 36 Cent.“
  „Der Gemeinderat hat durch Verordnung niedrigere Einheitsätze pro Quadratmeter festzulegen, wenn auf Grund der örtlichen Verhältnisse in der Gemeinde die Kosten […] niedriger sind […]. Die Aufschließungsbeiträge dürfen jedoch bis höchstens 50% herabgesetzt werden.“ Fläche: „der Berechnung [ist] jedenfalls eine Fläche von 500 m2 zugrundezulegen, soweit nicht das Grundstück insgesamt kleiner ist“, wenn ein Teil unter 500 m² in den Anschlussbereich von 50 m reicht (§ 26 Abs 1 Z 1).
  Verkehrsfläche (§ 26 Abs 1 Z 2): Produkt aus anrechenbarer Breite, anrechenbarer Frontlänge und Einheitssatz; „der sich daraus ergebende Betrag ist um 60% zu vermindern“.
  § 28 Abs 3 und die Anmerkung zur Kundmachung LGBl. Nr. 78/2023: Erhaltungsbeitrag ab fünftem Jahr nach der Vorschreibung; „Der Erhaltungsbeitrag beträgt für die Aufschließung durch eine Abwasserentsorgungsanlage 33 Cent und für die Aufschließung durch eine Wasserversorgungsanlage 15 Cent pro Quadratmeter“ (mit 1. Jänner 2024); die Gemeinden dürfen „bis zum Doppelten pro Quadratmeter“ anheben, „sofern dies zur Deckung der tatsächlich anfallenden Erhaltungskosten bzw. aus Gründen der Baulandmobilisierung erforderlich ist“.
* **Tirol, §§ 5, 7, 9 (`LTI40050261`, `LTI40046824`, `LTI40050263`):** „Der Erschließungsbeitragssatz ist ein Prozentsatz des Erschließungskostenfaktors nach § 5 Abs. 2. […] darf 7 v. H. des Erschließungskostenfaktors nicht überschreiten.“ „Der Erschließungsbeitrag ist die Summe aus dem Bauplatzanteil (Abs. 2) und dem Baumassenanteil (Abs. 4).“
  „Der Bauplatzanteil ist […] das Produkt aus der Fläche des Bauplatzes in Quadratmetern und 150 v. H. des Erschließungsbeitragssatzes.“ Der Baumassenanteil ist das Produkt aus der Baumasse in Kubikmetern „und 70 v. H. des Erschließungsbeitragssatzes“. Der Erschließungskostenfaktor setzt sich aus den Kosten für einen Quadratmeter Fahrbahn „im landesweiten Durchschnitt“ und „10 v. H. des ortsüblichen Durchschnittspreises für einen Quadratmeter bebaubaren Grundes“ zusammen und wird durch Verordnung der Landesregierung je Gemeinde festgelegt (§ 5 Abs 2).
* **Wien, § 51 (`LWI40017998`):** „Die Höhe des Beitrages ergibt sich aus der anrechenbaren Breite der Fahrbahn, der anrechenbaren Frontlänge des Bauplatzes oder Bauloses und dem für den Quadratmeter festgesetzten Einheitssatz.“ „In keinem Falle darf die anrechenbare Breite folgende Höchstmaße überschreiten: a) in der Bauklasse I und im Gartensiedlungsgebiet: 3 m; b) in der Bauklasse II und in Industriegebieten: 4 m; c) in der Bauklasse III: 5 m; d) in den Bauklasse IV, V und VI: 6 m.“ „Der Einheitssatz ist von der Landesregierung nach den Durchschnittskosten der Herstellung einer Fahrbahn […] festzustellen und durch Verordnung kundzumachen.“ (Der Einheitssatz 45,85 Euro der Verordnung LGBl. Nr. 16/2026 steht in `site/steuern.json`, Dokument `LWI40018070`.)
* **Salzburg (`LSB40002238`, `LSB40002239`, `LSB12003083`):** Straßenbeleuchtung: „einen Beitrag von je einem Viertel der Kosten“ (beiderseits bebaut); Gehsteig: „einen Beitrag in der Höhe der Hälfte der Herstellungskosten“, bei beiderseitiger Lage je ein Viertel; Hauptkanal: „einen Beitrag von je einem Viertel der Kosten“. Der Beitrag wird „nach der Seitenlänge eines mit dem Grundstück flächengleichen Quadrates“ berechnet (Beleuchtung, Gehsteig), beim Hauptkanal nach der Längenausdehnung des Bauplatzes.
* **Kärnten, § 21 Abs 1 und 2 K-GKG (`LKT40019836`):** Aufschließungsbeitrag mit „einheitliche[n] Sätze[n] in der Höhe von mindestens 0,70 Euro, höchstens jedoch von 1,40 Euro je Quadratmeter des Grundstücks oder Grundstücksteils“; Abs 2: „Die Festsetzung der Sätze nach Abs. 1 hat so zu erfolgen, daß im Hinblick auf den zu erwartenden Anfall an Abwässern die Hälfte des voraussichtlichen Kanalanschlußbeitrages nicht überschritten wird.“ **K-GWVG § 20 (`LKT40016617`):** Wasser „mindestens 0,27 Euro, höchstens jedoch von 0,54 Euro je Quadratmeter des Grundstückes oder Grundstücksteiles“, ebenfalls höchstens die Hälfte des voraussichtlichen Wasseranschlußbeitrages. **Burgenland, § 4 (`LBG40027117`):** Erschließungsbeitrag für unbebaute Bauland-Grundstücke bis 30 m vom Sammelkanal; „Die Berechnungsfläche hat 10 v.H. der als Bauland gewidmeten Anschlußgrundfläche zu betragen.“ **Vorarlberg, § 13 Abs 2 (`LVB40045536`):** Die Bewertungseinheit „darf 5 v.H. der in den Einzugsbereich fallenden Grundstücksfläche (m²) nicht übersteigen“.

## Rechtsprechung

* Keine gefestigte Rechtsprechung mit Zahlen zu diesen Beiträgen gelesen, die sich als Rechenbeispiel eignet. **Kein Praxisfall** (Paketdatei, `offen`).

## Befunde

* **Steiermark sowie (außer Kanal und, in Kärnten, Wasser) Kärnten und Burgenland: kein Landesgesetz über Aufschließungsabgaben gefunden.** Volltextsuche im RIS-Landesrecht (7. 12. 2026) nach „Aufschließungsabgabe“, „Aufschließungsbeitrag“, „Anliegerbeitrag“ ohne Treffer in einem weiteren Gesetz; die Baugesetze von Steiermark, Kärnten, Burgenland (und das Steiermärkische und Burgenländische Raumordnungsgesetz) nennen keinen solchen Beitrag. Das Burgenländische Raumplanungsgesetz 2019 regelt in § 24a die **Baulandmobilisierungsabgabe**, eine gemeinschaftliche Landesabgabe (50 vH an die Gemeinde) für unbebaute Baulandgrundstücke; sie ist keine Aufschließungsabgabe der Gemeinde und nicht modelliert.
* **Kärnten: Der Aufschließungsbeitrag gilt für Kanal und Wasser und ist an die Hälfte des Anschlussbeitrags gebunden.** Kanal 0,70 bis 1,40 Euro (§ 21 Abs 1 K-GKG), Wasser 0,27 bis 0,54 Euro je m² (§ 20 Abs 1 K-GWVG); die Sätze sind so festzusetzen, dass die Hälfte des voraussichtlichen Anschlussbeitrags nicht überschritten wird (§ 21 Abs 2 K-GKG, § 20 Abs 2 K-GWVG; `ktnHaelftePasst`). Das heißt: **nicht gefunden, nicht „gibt es nicht“**; Verkehrsflächenbeiträge können in Verträgen mit der Gemeinde stehen (Steiermark § 43 Raumordnungsgesetz 2010: Vereinbarungen über Infrastrukturbeiträge; nicht gelesen im Einzelnen).
* **Niederösterreich: Die Aufschließungsabgabe hängt von der Bauplatzfläche nur mit der Wurzel ab** (`BL = √BF`): Vervierfacht sich die Fläche, verdoppelt sich die Abgabe (`noe_wurzel_beispiele`); der Einheitssatz ist nur beschrieben (durchschnittliche Herstellungskosten je Laufmeter), nicht gedeckelt.
* **Oberösterreich: Die Beträge stehen im Gesetz, nicht in einer Verordnung** (1,45 Euro und 73 Cent je Quadratmeter für Kanal und Wasser; 33 und 15 Cent Erhaltungsbeitrag seit 1. 1. 2024, `ooe_einheitssaetze`); die Gemeinde darf nur bis auf die Hälfte herabsetzen. Der geleistete Aufschließungsbeitrag ist auf den späteren Anschlussbeitrag anzurechnen (`GemeindeAbg.Kanal`).
* **Tirol: Die Gemeinde setzt nur den Prozentsatz bis 7 vH fest, den Erschließungskostenfaktor setzt das Land je Gemeinde fest;** die Verordnung mit den Faktoren wurde im RIS nicht gefunden (nicht modelliert, Eingabe `ekf`).
* **Niederösterreich: In Industriegebieten und verkehrsbeschränkten Industriegebieten ohne Bauklassenfestlegung beträgt der Bauklassenkoeffizient 2,00** (`noeBKKIndustrie`).
* **Wien: Der Anliegerbeitrag rechnet mit der anrechenbaren Fahrbahnbreite bis höchstens 3 bis 6 m je Bauklasse** (`wien_breite`); die Ermäßigungen nach § 52 sind nicht gelesen.

**Annahmen:** (1) Beträge in Cent, Flächen in m², Längen in cm für die Wurzel, abgerundet (keine Rundung im Wortlaut). (2) `isqrt` ist die abgerundete ganzzahlige Quadratwurzel (Newton-Verfahren mit 64 Schritten, genau für `n` unter 2^60; im Beweis nur durch Zahlenbeispiele geprüft, ausgewiesen). (3) Der Bauklassenkoeffizient wird in Hundertsteln geführt; die Bauklassen sind Eingaben (`noeBKK` rechnet für Bauklasse I bis VI nach der Formel: je weitere Bauklasse um 0,25 mehr). (4) Salzburg: Die Längenausdehnung des Hauptkanals ist Eingabe. (5) Die Erhöhung der Grundflächen für die 500-m²-Regel (Oberösterreich) gilt nur für den Anschlussbereich; die Berechnung der Fläche im Bereich ist Eingabe. (6) Oberösterreich: Sätze in ganzen Cent; die Hälfte des Gesetzessatzes von 1,45 Euro (72,5 Cent) ist im Gesetz zulässig, im Modell nicht darstellbar (`ooeAufschliessung` verlangt `2 * satz ≥ Gesetzessatz` und ganze Cent, also mindestens 73 Cent).

## Nicht modelliert

* Ermäßigungen (Wien § 52), Anrechnung früherer Leistungen (Niederösterreich § 38 Abs 7), Rückzahlung bei geänderten Voraussetzungen (Oberösterreich § 26 Abs 7), Vorauszahlungen in Teilbeträgen, Fälligkeit, Abgabenschuldner, Erschließungsbeitrag-Details (Tirol Randflächen, landwirtschaftliche Gebäude), Sonderregeln für Baumasse.
* Die Straßenerrichtungspflicht der Gemeinde (Niederösterreich § 38 Abs 8: 70 vH bei einseitiger, 50 vH bei zweiseitiger Bebauung) ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GemeindeAbg.Aufschliessung

open Kanal

/-- Newton-Schritte für die ganzzahlige Quadratwurzel (Treibstoff `f`, Radikand `n`, aktueller Wert `x`). -/
def isqrtGo : Nat → Nat → Nat → Nat
  | 0, _, x => x
  | f + 1, n, x => if (x + n / x) / 2 < x then isqrtGo f n ((x + n / x) / 2) else x

/-- Abgerundete ganzzahlige Quadratwurzel (genau für `n` unter 2^60, 64 Newton-Schritte). -/
def isqrt (n : Nat) : Nat := if n = 0 then 0 else isqrtGo 64 n n

/-- Die Seitenlänge eines flächengleichen Quadrates in Zentimetern (Fläche in m²). -/
def seitenlaengeCm (flaecheM2 : Nat) : Nat := isqrt (flaecheM2 * 10000)

/-- Niederösterreich: Bauklassenkoeffizient in Hundertsteln: Bauklasse I 100, je weitere Bauklasse um 25 mehr (Bauklasse ab 1). -/
def noeBKK (bauklasse : Nat) : Nat := 100 + 25 * (bauklasse - 1)

/-- Niederösterreich, § 38 Abs 5: In Industriegebieten und verkehrsbeschränkten Industriegebieten ohne Bauklassenfestlegung beträgt der Bauklassenkoeffizient 2,00 (200 Hundertstel). -/
def noeBKKIndustrie : Nat := 200

/-- Niederösterreich: Im Baulandbereich ohne Bebauungsplan mindestens 1,25 (125 Hundertstel), sofern nicht eine höhere Bauklasse als II zulässig ist oder bewilligt wird (dann gilt deren Koeffizient). -/
def noeBKKOhnePlan (bauklasse : Nat) : Nat := if bauklasse ≤ 2 then max 125 (noeBKK bauklasse) else noeBKK bauklasse

/-- Niederösterreich, § 38 Abs 3: A = BL × BKK × ES in Cent; BL die Seitenlänge des flächengleichen Quadrates, `bkk` in Hundertsteln, `es` in Cent je Laufmeter. -/
def noeAufschliessung (bauplatzM2 bkk es : Nat) : Nat := seitenlaengeCm bauplatzM2 * bkk * es / 10000

/-- Niederösterreich, § 39: Ergänzungsabgabe aus dem Unterschied der Berechnungslängen (neue Summe minus alte Summe, in Zentimetern, nicht negativ). -/
def noeErgaenzung (neueBLcm alteBLcm bkk es : Nat) : Nat := (neueBLcm - alteBLcm) * bkk * es / 10000

/-- Niederösterreich, § 38 Abs 2: Zulässig ist eine einheitliche Vorauszahlung von 20 bis 80 vH (Straßenbau noch nicht begonnen) beziehungsweise 10 bis 40 vH (begonnen). -/
def noeVorauszahlungPasst (strasseBegonnen : Bool) (prozent : Nat) : Bool :=
  if strasseBegonnen then decide (10 ≤ prozent ∧ prozent ≤ 40) else decide (20 ≤ prozent ∧ prozent ≤ 80)

/-- Die Art der Anlage in Oberösterreich. -/
inductive Anlage where
  /-- Gemeindeeigene Abwasserentsorgungsanlage. -/
  | abwasser
  /-- Gemeindeeigene Wasserversorgungsanlage. -/
  | wasser
  deriving DecidableEq, Repr

/-- Oberösterreich, § 26 Abs 2: Einheitssatz des Gesetzes in Cent je m² (Wohnbauland: 145 und 73; gemischte Baugebiete mit Einschränkung, Betriebsbaugebiete, Industriegebiete und Ländeflächen: 73 und 36). -/
def ooeEinheitssatz (a : Anlage) (betrieb : Bool) : Nat :=
  match a, betrieb with
  | .abwasser, false => 145
  | .wasser, false => 73
  | .abwasser, true => 73
  | .wasser, true => 36

/-- Oberösterreich, § 26 Abs 1 Z 1: Anzurechnende Fläche im Anschlussbereich; reicht ein Teil unter 500 m² hinein, gilt jedenfalls 500 m², soweit das Grundstück nicht kleiner ist. -/
def ooeFlaeche (imBereich gesamt : Nat) : Nat :=
  if imBereich = 0 then 0 else if imBereich < 500 then min 500 gesamt else imBereich

/-- Oberösterreich: Der Aufschließungsbeitrag für Kanal oder Wasser; `satz` ist der Satz der Gemeinde (Cent je m²) und muss zwischen der Hälfte des Gesetzessatzes und dem Gesetzessatz liegen, sonst ist er unzulässig. -/
def ooeAufschliessung (a : Anlage) (betrieb : Bool) (imBereich gesamt satz : Nat) : Beitrag :=
  if 2 * satz < ooeEinheitssatz a betrieb ∨ ooeEinheitssatz a betrieb < satz then .satzUnzulaessig
  else .betrag (ooeFlaeche imBereich gesamt * satz)

/-- Oberösterreich, § 26 Abs 1 Z 2: Aufschließungsbeitrag für eine öffentliche Verkehrsfläche: anrechenbare Breite (cm) mal Frontlänge (cm) mal Einheitssatz (Cent je m²), um 60 vH vermindert (40 vH bleiben). -/
def ooeVerkehrsflaeche (breiteCm frontCm es : Nat) : Nat := breiteCm * frontCm * es * 40 / (100 * 10000)

/-- Oberösterreich, § 28: Der Erhaltungsbeitrag in Cent je m² seit 1. Jänner 2024 (Kundmachung LGBl. Nr. 78/2023): 33 für Abwasser, 15 für Wasser. Die Gemeinde darf bis zum Doppelten anheben. -/
def ooeErhaltungsbeitrag (a : Anlage) : Nat :=
  match a with
  | .abwasser => 33
  | .wasser => 15

/-- Ist der Erhaltungsbeitrag der Gemeinde (Cent je m²) im Rahmen (nicht unter dem Gesetzessatz, höchstens das Doppelte)? -/
def ooeErhaltungPasst (a : Anlage) (satz : Nat) : Bool :=
  decide (ooeErhaltungsbeitrag a ≤ satz ∧ satz ≤ 2 * ooeErhaltungsbeitrag a)

/-- Tirol, § 7 Abs 3: Der Erschließungsbeitragssatz (in Cent je m² beziehungsweise m³) ist `promille` Promille des Erschließungskostenfaktors (Cent) und darf 7 vH, also 70 Promille, nicht überschreiten. Sonst `none`. -/
def tirolSatz (ekf promille : Nat) : Option Nat :=
  if 70 < promille then none else some (ekf * promille / 1000)

/-- Tirol, § 9: Erschließungsbeitrag = Bauplatzanteil (Fläche mal 150 vH des Satzes) plus Baumassenanteil (Baumasse in m³ mal 70 vH des Satzes), in Cent. -/
def tirolBeitrag (satz bauplatzM2 baumasseM3 : Nat) : Nat :=
  bauplatzM2 * satz * 150 / 100 + baumasseM3 * satz * 70 / 100

/-- Wien, § 51 Abs 3 und 4: Höchstmaß der anrechenbaren Fahrbahnbreite in cm nach der Bauklasse (I: 3 m, II: 4 m, III: 5 m, IV bis VI: 6 m). -/
def wienHoechstBreiteCm (bauklasse : Nat) : Nat :=
  if bauklasse ≤ 1 then 300 else if bauklasse = 2 then 400 else if bauklasse = 3 then 500 else 600

/-- Wien, § 51: Der Anliegerbeitrag in Cent aus anrechenbarer Breite (cm, höchstens das Höchstmaß), Frontlänge (cm) und Einheitssatz (Cent je m²). -/
def wienAnliegerbeitrag (bauklasse breiteCm frontCm es : Nat) : Nat :=
  min breiteCm (wienHoechstBreiteCm bauklasse) * frontCm * es / 10000

/-- Salzburg, §§ 3 und 6: Beitrag für Straßenbeleuchtung oder Gehsteig aus dem Anteil (in Prozent der Kosten; Beleuchtung beiderseits 25, Gehsteig einseitig 50), den durchschnittlichen Kosten je Laufmeter (Cent) und der Seitenlänge des flächengleichen Quadrates (cm). -/
def sbgAnliegerbeitrag (anteilProzent kostenJeM flaecheM2 : Nat) : Nat :=
  anteilProzent * kostenJeM * seitenlaengeCm flaecheM2 / 10000

/-- Kärnten, § 21 K-GKG: Die einheitlichen Sätze des Aufschließungsbeitrags liegen zwischen 70 und 140 Cent je m²; Beitrag aus Satz und Fläche. -/
def ktnKanalAufschliessung (satz flaecheM2 : Nat) : Beitrag :=
  if satz < 70 ∨ 140 < satz then .satzUnzulaessig else .betrag (satz * flaecheM2)

/-- Kärnten, § 20 K-GWVG: Die einheitlichen Sätze des Aufschließungsbeitrags für das Wasser liegen zwischen 27 und 54 Cent je m²; Beitrag aus Satz und Fläche. -/
def ktnWasserAufschliessung (satz flaecheM2 : Nat) : Beitrag :=
  if satz < 27 ∨ 54 < satz then .satzUnzulaessig else .betrag (satz * flaecheM2)

/-- Kärnten, § 21 Abs 2 K-GKG und § 20 Abs 2 K-GWVG: Der Aufschließungsbeitrag darf die Hälfte des voraussichtlichen Anschlussbeitrags (Cent) nicht überschreiten. -/
def ktnHaelftePasst (aufschliessung anschlussbeitrag : Nat) : Bool := decide (2 * aufschliessung ≤ anschlussbeitrag)

/-- Burgenland, § 4 Kanalabgabegesetz: Die Berechnungsfläche des Erschließungsbeitrags ist 10 vH der Bauland-Anschlussgrundfläche; Beitrag mit dem Beitragssatz (Cent je m²) der Gemeinde (Berechnungsfläche nicht vorab auf ganze m² gerundet, Ergebnis abgerundet). -/
def bgldKanalErschliessung (anschlussflaecheM2 satz : Nat) : Nat := anschlussflaecheM2 * satz / 10

/-- Vorarlberg, § 13 Abs 2 Kanalisationsgesetz: Die Bewertungseinheit darf 5 vH der Grundstücksfläche im Einzugsbereich nicht überschreiten. -/
def vbgBewertungseinheitPasst (flaecheM2 einheitM2 : Nat) : Bool := decide (20 * einheitM2 ≤ flaecheM2)

/-! ## Beispiele und Grenzfälle -/

/-- Niederösterreich: Die Berechnungslänge ist die Seite des flächengleichen Quadrates (800 m² geben 28,28 m; 900 m² genau 30 m; 3 600 m² genau 60 m). Vervierfacht sich die Fläche, verdoppelt sich die Länge. -/
theorem noe_wurzel_beispiele :
    seitenlaengeCm 900 = 3000 ∧ seitenlaengeCm 3600 = 6000 ∧ seitenlaengeCm 800 = 2828 ∧ seitenlaengeCm 0 = 0 ∧
    noeAufschliessung 900 100 25000 = 30 * 25000 ∧ noeAufschliessung 3600 100 25000 = 2 * noeAufschliessung 900 100 25000 := by decide

/-- Niederösterreich: Bauklassenkoeffizient 1,00 für Bauklasse I, 1,25 für II, 1,50 für III; ohne Bebauungsplan mindestens 1,25 (bei Bauklasse I und II), bei höherer Bauklasse deren Wert. -/
theorem noe_bauklassenkoeffizient :
    noeBKK 1 = 100 ∧ noeBKK 2 = 125 ∧ noeBKK 3 = 150 ∧ noeBKKOhnePlan 1 = 125 ∧ noeBKKOhnePlan 2 = 125 ∧ noeBKKOhnePlan 3 = 150 ∧ noeBKKIndustrie = 200 := by decide

/-- Niederösterreich: Die Abgabe wächst mit dem Einheitssatz und dem Bauklassenkoeffizienten (Monotonie). -/
theorem noe_aufschliessung_monoton (bf : Nat) {b b' e e' : Nat} (hb : b ≤ b') (he : e ≤ e') :
    noeAufschliessung bf b e ≤ noeAufschliessung bf b' e' := by
  unfold noeAufschliessung
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul (Nat.mul_le_mul_left _ hb) he

/-- Niederösterreich: Die Ergänzungsabgabe entfällt, wenn die Berechnungslängen nicht wachsen. -/
theorem noe_ergaenzung_null {neu alt : Nat} (h : neu ≤ alt) (bkk es : Nat) : noeErgaenzung neu alt bkk es = 0 := by
  unfold noeErgaenzung
  have : neu - alt = 0 := by omega
  simp [this]

/-- Niederösterreich: Vorauszahlung 20 bis 80 vH, wenn der Straßenbau noch nicht begonnen ist, 10 bis 40 vH danach. -/
theorem noe_vorauszahlung :
    noeVorauszahlungPasst false 20 = true ∧ noeVorauszahlungPasst false 19 = false ∧ noeVorauszahlungPasst false 80 = true ∧
    noeVorauszahlungPasst false 81 = false ∧ noeVorauszahlungPasst true 10 = true ∧ noeVorauszahlungPasst true 41 = false := by decide

/-- Oberösterreich: Die Einheitssätze des Gesetzes (145 und 73 Cent; 73 und 36 Cent in Betriebsgebieten); Erhaltungsbeitrag 33 und 15 Cent, bis zum Doppelten. -/
theorem ooe_einheitssaetze :
    ooeEinheitssatz .abwasser false = 145 ∧ ooeEinheitssatz .wasser false = 73 ∧ ooeEinheitssatz .abwasser true = 73 ∧ ooeEinheitssatz .wasser true = 36 ∧
    ooeErhaltungsbeitrag .abwasser = 33 ∧ ooeErhaltungsbeitrag .wasser = 15 ∧
    ooeErhaltungPasst .abwasser 66 = true ∧ ooeErhaltungPasst .abwasser 67 = false ∧ ooeErhaltungPasst .abwasser 32 = false := by decide

/-- Oberösterreich: Die Gemeinde darf den Satz bis auf die Hälfte herabsetzen, nicht weiter und nicht darüber; reicht nur 300 m² eines 2 000 m² großen Grundstücks in den Anschlussbereich, gelten 500 m²; ist das Grundstück insgesamt kleiner, gilt dessen Größe. -/
theorem ooe_aufschliessung :
    ooeAufschliessung .abwasser false 300 2000 145 = .betrag (500 * 145) ∧ ooeAufschliessung .abwasser false 300 400 145 = .betrag (400 * 145) ∧
    ooeAufschliessung .abwasser false 800 2000 73 = .betrag (800 * 73) ∧ ooeAufschliessung .abwasser false 800 2000 72 = .satzUnzulaessig ∧
    ooeAufschliessung .abwasser false 800 2000 146 = .satzUnzulaessig ∧ ooeAufschliessung .abwasser false 0 2000 145 = .betrag 0 := by decide

/-- Oberösterreich: Die Verkehrsfläche bleibt zu 40 vH: 5 m Breite, 20 m Front, 40 Euro je m²: 4 000 Euro mal 0,4. -/
theorem ooe_verkehrsflaeche : ooeVerkehrsflaeche 500 2000 4000 = 160000 := by decide

/-- Tirol: Der Satz darf 7 vH des Erschließungskostenfaktors nicht überschreiten; bei 600 Euro Faktor sind 7 vH 42 Euro. Ein Gebäude mit 800 m² Bauplatz und 900 m³ Baumasse. -/
theorem tirol_beitrag :
    tirolSatz 60000 70 = some 4200 ∧ tirolSatz 60000 71 = none ∧
    tirolBeitrag 4200 800 900 = 800 * 4200 * 150 / 100 + 900 * 4200 * 70 / 100 := by decide

/-- Tirol: Der Beitrag wächst mit der Baumasse (Monotonie). -/
theorem tirol_beitrag_monoton (s b : Nat) {m m' : Nat} (h : m ≤ m') : tirolBeitrag s b m ≤ tirolBeitrag s b m' := by
  unfold tirolBeitrag
  have : m * s * 70 / 100 ≤ m' * s * 70 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h))
  omega

/-- Wien: Höchstmaße der anrechenbaren Fahrbahnbreite (3, 4, 5, 6 m); bei Bauklasse III und 7 m Fahrbahn zählen nur 5 m. 45,85 Euro je m², 20 m Front: 5 mal 20 mal 45,85 Euro. -/
theorem wien_breite :
    wienHoechstBreiteCm 1 = 300 ∧ wienHoechstBreiteCm 2 = 400 ∧ wienHoechstBreiteCm 3 = 500 ∧ wienHoechstBreiteCm 4 = 600 ∧ wienHoechstBreiteCm 6 = 600 ∧
    wienAnliegerbeitrag 3 700 2000 4585 = 5 * 20 * 4585 ∧ wienAnliegerbeitrag 3 400 2000 4585 = 4 * 20 * 4585 := by decide

/-- Wien: Der Anliegerbeitrag steigt nicht mit der Fahrbahnbreite über das Höchstmaß der Bauklasse (Deckel, für alle Breiten). -/
theorem wien_breite_deckel (b b' f e : Nat) (k : Nat) (h : wienHoechstBreiteCm k ≤ b) (h' : wienHoechstBreiteCm k ≤ b') :
    wienAnliegerbeitrag k b f e = wienAnliegerbeitrag k b' f e := by
  unfold wienAnliegerbeitrag
  have h1 : min b (wienHoechstBreiteCm k) = wienHoechstBreiteCm k := Nat.min_eq_right h
  have h2 : min b' (wienHoechstBreiteCm k) = wienHoechstBreiteCm k := Nat.min_eq_right h'
  rw [h1, h2]

/-- Salzburg: Ein Viertel der Kosten für Straßenbeleuchtung: 30 Euro je Laufmeter, 900 m² (Seitenlänge 30 m): 25 vH von 30 Euro mal 30 m, 225 Euro. -/
theorem sbg_beleuchtung : sbgAnliegerbeitrag 25 3000 900 = 22500 ∧ sbgAnliegerbeitrag 50 12000 900 = 180000 := by decide

/-- Kärnten: 70 bis 140 Cent je m² (Grenzen zulässig); Burgenland: 10 vH Berechnungsfläche; Vorarlberg: Bewertungseinheit höchstens 5 vH. -/
theorem kanal_erschliessung :
    ktnKanalAufschliessung 70 1000 = .betrag 70000 ∧ ktnKanalAufschliessung 69 1000 = .satzUnzulaessig ∧
    ktnKanalAufschliessung 140 1000 = .betrag 140000 ∧ ktnKanalAufschliessung 141 1000 = .satzUnzulaessig ∧
    bgldKanalErschliessung 1000 5000 = 100 * 5000 ∧ bgldKanalErschliessung 1005 5000 = 502500 ∧
    vbgBewertungseinheitPasst 1000 50 = true ∧ vbgBewertungseinheitPasst 1000 51 = false := by decide

/-- Kärnten, Wasser: 27 bis 54 Cent je m² (Grenzen zulässig); der Aufschließungsbeitrag höchstens die Hälfte des Anschlussbeitrags. -/
theorem ktn_wasser_aufschliessung :
    ktnWasserAufschliessung 27 1000 = .betrag 27000 ∧ ktnWasserAufschliessung 26 1000 = .satzUnzulaessig ∧
    ktnWasserAufschliessung 54 1000 = .betrag 54000 ∧ ktnWasserAufschliessung 55 1000 = .satzUnzulaessig ∧
    ktnHaelftePasst 50 100 = true ∧ ktnHaelftePasst 51 100 = false := by decide

/-! ## Nicht leer, ausgewiesen -/

/-- Nicht leer: In Niederösterreich, Oberösterreich, Tirol, Wien, Salzburg, Kärnten, Burgenland und Vorarlberg gibt es zulässige Sätze mit Betrag (Zahlenbeispiele der Tabelle, Definitionssatz, ausgewiesen). -/
theorem laender_zulaessig :
    noeAufschliessung 900 100 25000 > 0 ∧ ooeAufschliessung .wasser false 800 2000 73 = .betrag (800 * 73) ∧
    (tirolSatz 60000 70).isSome = true ∧ wienAnliegerbeitrag 3 500 2000 4585 > 0 ∧ sbgAnliegerbeitrag 25 3000 900 > 0 ∧
    ktnKanalAufschliessung 100 1000 = .betrag 100000 ∧ ktnWasserAufschliessung 40 1000 = .betrag 40000 ∧ bgldKanalErschliessung 1000 5000 > 0 ∧ vbgBewertungseinheitPasst 1000 50 = true := by decide

end AustrianLawLean.GemeindeAbg.Aufschliessung
