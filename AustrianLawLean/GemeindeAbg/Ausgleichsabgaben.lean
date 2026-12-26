import AustrianLawLean.GemeindeAbg.Kanal
import AustrianLawLean.Grundlagen.Datum

/-!
# Ausgleichsabgaben für Stellplätze, Spielplätze und Bäume (Landesrecht, Gemeindeabgaben)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027
(Abruf mit `--datum 2027-01-01`, Vergleich der Bestimmungen nach Dokumentnummer und Text) ist für die gelesenen Bestimmungen gleich (Wiener Garagengesetz 2008: keine Änderung; NÖ Bauordnung 2014: nur § 5 anders;
Wiener Baumschutzgesetz: Fassung am 1. 1. 2027 wie am 7. 12. 2026 abgefragt, Dokumente gleich). Die Ausgleichsabgabe tritt an die Stelle einer Pflicht des Bauherrn (Stellplatz, Spielplatz, Ersatzbaum), die nicht erfüllt werden kann;
das Landesgesetz setzt Rahmen oder Einheitssatz, die **Gemeinde beschließt teils den Satz** (Eingabe). Wien ist Land und Gemeinde.
Die Bauordnungen (`WrBO`, `NOeBO`, `SbgBauPolG`, `TBO`, `VbgBauG`) regeln, wie viele Stellplätze oder welche Spielfläche zu schaffen sind; hier steht die Abgabe.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Wien | Garagengesetz 2008 §§ 48, 50, 50a, 54 und Verordnung (Einheitssatz); Baumschutzgesetz §§ 6, 9 | `LWI40016501`, `LWI40016502`, `LWI40016507`, `LWI40016505` (bis 13. 12. 2023 § 54 `LWI40001324`), `LWI40016635`; `LWI40016881`, `LWI40016883` |
| Niederösterreich | Bauordnung 2014 §§ 41, 42 | `LNO40085496`, `LNO40083196` |
| Salzburg | Bautechnikgesetz 2015 §§ 50, 51 | `LSB40018164`, `LSB40018165` |
| Vorarlberg | Baugesetz §§ 11, 13 | `LVB40009310`, `LVB40009312` |
| Tirol | Verkehrsaufschließungs- und Ausgleichsabgabengesetz §§ 3, 5, 25 und Anpassungsverordnung | `LTI40050260`, `LTI40050261`, `LTI40046827`, `LTI40052186` |
| Burgenland, Kärnten, Steiermark, Oberösterreich | **nicht gefunden** (siehe Befunde); Steiermark: Baumschutzgesetz 1989 § 2a Abs 3 und 4 (Ausgleichszahlung, `LST40027989`) | – |

Zitate (Wortlaut RIS):
* **Wien, Garagengesetz §§ 50, 50a, 54 (`LWI40016502`, `LWI40016507`, `LWI40016505`):** „bei Wohngebäuden: für je 100 m² Wohnnutzfläche ist ein Stellplatz zu schaffen.“ „Bei Anwendung der Abs. 1 und 2 ist ein Stellplatz jeweils nur für die volle Verhältniszahl zu berechnen.“ (§ 50 Abs 3).
  „Der Umfang der Stellplatzverpflichtung ergibt sich aus folgenden Prozentsätzen der nach § 50 Abs. 1 zu schaffenden Stellplätze: Zone 1: 70 vH Zone 2: 80 vH Zone 3: 100 vH“ (§ 50a Abs 2). § 48 Abs 2: Der Bebauungsplan kann den Umfang „auf bis zu 10 % verringern oder auf bis zu 110% erhöhen“.
  „Die Ausgleichsabgabe ergibt sich aus dem Produkt des Einheitssatzes und jener Zahl, um die nach den Feststellungen des Bewilligungsbescheides (§ 52 Abs. 1) die Zahl der vorgesehenen Stellplätze hinter der gesetzlich geforderten Anzahl zurückbleibt. Der Einheitssatz wird nach den durchschnittlichen Kosten des Grunderwerbes und der Errichtung eines Stellplatzes durch Verordnung der Wiener Landesregierung festgesetzt; er beträgt je Stellplatz höchstens 25.000,–- Euro.“ (seit 14. Dezember 2023; davor, `LWI40001324`, höchstens 18.000 Euro) Verordnung (`LWI40016635`, Durchführung des Wiener Garagengesetzes 2008 § 1): „Der Einheitssatz der Ausgleichsabgabe beträgt je Stellplatz 16.320 Euro.“
* **Wien, Baumschutzgesetz §§ 6, 9 (`LWI40016881`, `LWI40016883`):** „pro angefangenen 15 cm Stammumfang des zu entfernenden Baumes, gemessen in 1 m Höhe vom Beginn der Wurzelverzweigung, ein mittel- bis großkroniger Ersatzbaum mittlerer Baumschulenqualität (16 bis 18 cm Stammumfang) zu pflanzen“ (§ 6 Abs 2); „Die Ausgleichsabgabe ergibt sich aus dem Produkt des Einheitssatzes und jener Zahl der Bäume, um die nach den bescheidmäßigen Feststellungen gemäß § 6 Abs. 5 die Zahl der Ersatzpflanzungen (Umpflanzungen) hinter der gesetzlich geforderten Zahl zurückbleibt. Der Einheitssatz beträgt 5.000 Euro.“ (§ 9 Abs 3; Valorisierung nach VPI 2020 ab Schwellenwert 3 % nach Abs 3a, 3b).
* **Niederösterreich, §§ 41, 42 (`LNO40085496`, `LNO40083196`):** „Die Höhe der Stellplatz-Ausgleichsabgabe für Kraftfahrzeuge ist vom Gemeinderat mit einer Verordnung tarifmäßig auf Grund der durchschnittlichen Grundbeschaffungs- und Baukosten für einen Abstellplatz von 30 m 2 Nutzfläche festzusetzen.“ Für Fahrräder: Abstellplatz von 3 m². „Die Spielplatz-Ausgleichsabgabe ergibt sich aus dem Produkt aus der Fläche des nichtöffentlichen Spielplatzes in Quadratmetern, der nach § 66 Abs. 2 zu errichten wäre, und des durch Verordnung des Gemeinderates zu bestimmenden Richtwertes.“
* **Salzburg, §§ 50, 51 (`LSB40018164`, `LSB40018165`):** „Die Höhe der Ausgleichsabgabe je Stellplatz ist von der Gemeindevertretung […] nach den ortsüblichen durchschnittlichen Grundbeschaffungskosten im Bauland und auf der Grundlage von 200 € Errichtungskosten je Quadratmeter festzusetzen. Dabei ist ein Flächenbedarf von 25 m² je Stellplatz zugrunde zu legen. Die Ausgleichsabgabe je Stellplatz darf 20.000 € nicht überschreiten.“ Spielplatz: „Die Höhe der Ausgleichsabgabe ergibt sich durch Multiplikation der Fläche gemäß § 36 Abs 3 mit dem Richtwert.“
* **Vorarlberg, §§ 11, 13 (`LVB40009310`, `LVB40009312`):** „einmalig eine Ausgleichsabgabe in folgender Höhe zu erheben: a) 1.840 Euro im Falle einer Ausnahme nach § 10 Abs. 5 und b) 1.300 Euro im Falle einer Festlegung nach § 10 Abs. 6“ je Wohnung; die Beträge ändern sich „ab 2015 zu Beginn eines jeden Kalenderjahres in dem Ausmaß, in dem sich der in Vorarlberg allgemein verwendete Baukostenindex des zweitvorangegangenen Jahres gegenüber jenem des Jahres 2012 geändert hat“.
  Stellplätze (§ 13 Abs 4): „Hiebei darf das aus der Summe folgender Beträge sich ergebende Höchstausmaß nicht überschritten werden: a) ortsüblicher Durchschnittspreis für Baugrundstücke pro m²; b) 910 Euro pro m² bei fehlender Einstellplatzfläche und 210 Euro pro m² bei fehlender Abstellplatzfläche“ (mit derselben Indexierung).
* **Tirol, §§ 3, 5, 25 (`LTI40050260`, `LTI40050261`, `LTI40046827`, `LTI40052186`):** „Die Ausgleichsabgabe beträgt für jede Abstellmöglichkeit, für die eine Befreiung erteilt wird, das Zwanzigfache, wenn jedoch aufgrund des § 8 Abs. 2 der Tiroler Bauordnung 2022 oder einer Verordnung nach § 8 Abs. 10 der Tiroler Bauordnung 2022 Parkdecks oder unterirdische Garagen errichtet werden müssen, das Sechzigfache des Erschließungskostenfaktors.“
  Spielplatz § 25 Abs 1: bei Wohnanlagen mit „a) sieben bis zwölf Wohnungen 5.000,- Euro, b) 13 bis 24 Wohnungen 10.000,- Euro, c) 25 bis 50 Wohnungen 15.000,- Euro und d) mehr als 50 Wohnungen 25.000,- Euro“; die Landesregierung hat die Beträge durch Verordnung anzupassen. Die Verordnung (LGBl. Nr. 29/2024, `LTI40052186`) nennt 6.125, 12.250, 18.376 und 30.626 Euro (so der Auszug in `site/steuern.json`).

## Rechtsprechung

* Keine gefestigte Rechtsprechung mit Zahlen zu den Ausgleichsabgaben gelesen. **Kein Praxisfall** (Paketdatei, `offen`).

## Befunde

* **Burgenland, Kärnten, Steiermark, Oberösterreich: keine Ausgleichsabgabe für Stellplätze oder Spielplätze gefunden.** Die Volltextsuche im Burgenländischen Baugesetz 1997, in der Kärntner Bauordnung 1996 und im Steiermärkischen Baugesetz nach „Ausgleichsabgabe“, „Stellplatzabgabe“, „Aufschließungsabgabe“ ergab keinen Treffer; für Oberösterreich ergab die Volltextsuche im gesamten konsolidierten Landesrecht (7. 12. 2026) nach „Ausgleichsabgabe“, „Stellplatzabgabe“ und „Spielplatzabgabe“ 0 Treffer. Das heißt: **nicht gefunden, nicht „gibt es nicht“** (andere Gesetze, etwa Garagen- oder Raumordnungsgesetze, sind für die ersten drei Länder nicht durchsucht).
* **Steiermark: Das Baumschutzgesetz 1989 kennt eine Ausgleichszahlung** (§ 2a Abs 3 und 4, `LST40027989`): Kann die Ersatzpflanzung nicht erfüllt werden, ist im Bescheid eine Ausgleichszahlung vorzuschreiben, die sich „an den jeweiligen durchschnittlichen Anschaffungs- und Pflanzungskosten für einen Baum“ orientiert und der Gemeinde zufließt. Der Wortlaut nennt keine Zahl; nicht modelliert.
* **Wien: Stellplatzverpflichtung abgerundet nach § 50 Abs 3, danach der Zonenprozentsatz** (70, 80 oder 100 vH). Wie ein Bruchteil der Prozentrechnung zu runden ist, steht nicht im Wortlaut; eine Rundungsregel wurde in Rechtsprechung (LVwG, VwGH, Stichwortsuchen am 23. 12. 2026) nicht gefunden, die Materialien sind nicht gelesen. Dann gibt `wienStellplaetze` keine Antwort (`wien_stellplaetze`). Der Einheitssatz 16.320 Euro liegt unter dem Gesetzesmaximum von 25.000 Euro seit 14. Dezember 2023, davor 18.000 Euro (`wien_einheitssatz`, `wienHoechstsatz`).
* **Wien, Baumschutz: Der Betrag von 5.000 Euro je Baum wird nach VPI 2020 valorisiert** (§ 9 Abs 3a und 3b: ab 3 vH Änderung seit 1. 1. 2025, Stichtag 30. Juni, Anpassung zum folgenden 1. Jänner); der Betrag des Jahres 2026 steht nicht im Gesetzestext, eine Kundmachung wurde nicht gefunden (`wienBaumAusgleich` nimmt den Einheitssatz als Eingabe, `wienBaumEinheitssatzWortlaut` ist der Wortlaut).
* **Salzburg: Die Grundlage der Stellplatzabgabe ist 25 m² mal (Grundpreis plus 200 Euro), höchstens 20.000 Euro je Stellplatz** (`sbg_stellplatz`). Das Landesgesetz nennt den Satz als Grundlage der Festsetzung, nur die 20.000 Euro sind eine ausdrückliche Grenze (hier geprüft).
* **Niederösterreich: Tarif nach Kosten für 30 m² (Auto) oder 3 m² (Fahrrad), keine Zahlengrenze im Wortlaut** (`noe_stellplatz`). Die Spielplatzabgabe ist Fläche mal Richtwert.
* **Vorarlberg: Die Spielplatzabgabe von 1.840 und 1.300 Euro je Wohnung sind Ausgangswerte von 2012, die Beträge des Jahres 2026 folgen aus dem Baukostenindex und stehen nicht im Gesetzestext** (`vbg_index`). `site/steuern.json` nennt 1.840 und 1.300 Euro mit dem Hinweis auf die jährliche Indexierung.
* **Tirol: Im Gesetz stehen Ausgangsbeträge, in der Verordnung die angepassten** (`tirol_spielplatz`); die Stellplatzabgabe rechnet mit dem Erschließungskostenfaktor der Landesregierung (Eingabe, nicht gefunden).

**Annahmen:** (1) Beträge in Cent, Flächen in m². (2) Wien: Die Wohnnutzfläche wird nach § 50 Abs 1 Z 1 ohne Bestand und Änderung der Raumwidmung gerechnet (Neubau). (3) Der Baukostenindex in Vorarlberg ist als Verhältnis in Prozent zum Jahr 2012 (100 für den Ausgangswert) Eingabe. (4) Die Zahl der vorgesehenen und der geforderten Stellplätze entsteht aus dem Bewilligungsbescheid (Eingabe); fehlende Plätze sind nicht negativ.

## Nicht modelliert

* Stellplatzverpflichtung außerhalb von Wohngebäuden (§ 50 Abs 1 Z 2 bis 5), Kleingärten, Bebauungsplan-Regulativ im Einzelnen (nur die Spanne 10 bis 110 vH), Stellplatzbedarf in Niederösterreich (§ 63 NÖ BO) und Salzburg (§ 39 BTG), Ersatzbaum-Sonderfälle (Wien § 6 Abs 2 Verhältnis 1:1), Rückzahlung, Verwendungszweck, Abgabenschuldner und Haftung.
* Wien Baumschutzgesetz: Die Valorisierung (VPI-Schwellenwert) ist nicht gerechnet; der Betrag 5.000 Euro ist der Wortlaut des § 9 Abs 3, der valorisierte Betrag ist Eingabe. Salzburg: Die Landesregierung kann die 200 Euro Errichtungskosten und das Höchstmaß 20.000 Euro nach dem Baukostenindex ändern (§ 51); eine Verordnung wurde nicht gefunden. Wien Garagengesetz: Der Einheitssatz der Verordnung ist die Eingabe `wienEinheitssatz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Stellplatz-, Spielplatz- und Baumausgleichsabgaben nach den Landesgesetzen (Wien, Niederösterreich, Salzburg, Vorarlberg mit Index, Tirol mit Erschließungskostenfaktor und angepassten Spielplatzbeträgen); Burgenland, Kärnten, Steiermark, Oberösterreich: nicht gefunden | `wien_stellplaetze`, `wien_einheitssatz`, `wien_ausgleich_monoton`, `wien_baum`, `wien_baum_monoton`, `noe_stellplatz`, `sbg_stellplatz`, `vbg_stellplatz`, `vbg_index`, `vbg_index_monoton`, `tirol_spielplatz`, `tirol_angepasst_nicht_niedriger`, `stellplatz_laender`, `laender_betrag`

namespace AustrianLawLean.GemeindeAbg.Ausgleichsabgaben

open Kanal

/-- Das Ergebnis einer Ausgleichsabgabe. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Der Satz liegt über der Grenze des Landesgesetzes. -/
  | satzUnzulaessig
  /-- Kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“**. -/
  | keinLandesgesetzGefunden
  deriving DecidableEq, Repr

/-- Die Zahl der fehlenden Einheiten: geforderte minus vorgesehene, nicht negativ. -/
def fehlend (gefordert vorgesehen : Nat) : Nat := gefordert - vorgesehen

/-! ## Wien: Stellplätze -/

/-- Wien, § 50 Abs 1 Z 1 und Abs 3 sowie § 50a: Zahl der Pflichtstellplätze eines Wohngebäudes: für je 100 m² Wohnnutzfläche einer (nur volle Verhältniszahl), davon der Zonenprozentsatz (70, 80 oder 100; der Text sagt nicht, wie ein Bruchteil nach dem Prozentsatz zu runden ist: dann `none`. -/
def wienStellplaetze (wohnNutzM2 zonenProzent : Nat) : Option Nat :=
  if wohnNutzM2 / 100 * zonenProzent % 100 = 0 then some (wohnNutzM2 / 100 * zonenProzent / 100) else none

/-- Wien, § 54: höchster Einheitssatz je Stellplatz in Cent am `stichtag`: 18.000 Euro von 1. Jänner 2014 (Beginn der Fassungen im
RIS, `LWI40001324`) bis 13. Dezember 2023, 25.000 Euro ab 14. Dezember 2023 (`LWI40016505`). Davor: `none`. -/
def wienHoechstsatz (stichtag : AustrianLawLean.Grundlagen.Datum) : Option Nat :=
  if stichtag.lt ⟨2014, 1, 1⟩ then none else some (if stichtag.lt ⟨2023, 12, 14⟩ then 1800000 else 2500000)

/-- Wien, § 54: Ausgleichsabgabe in Cent aus Einheitssatz und der Zahl der fehlenden Stellplätze; der Einheitssatz darf je
Stellplatz höchstens `wienHoechstsatz` betragen. `none` vor dem 1. Jänner 2014. -/
def wienAusgleich (stichtag : AustrianLawLean.Grundlagen.Datum) (einheitssatz gefordert vorgesehen : Nat) : Option Ergebnis :=
  (wienHoechstsatz stichtag).map fun hoechst =>
    if hoechst < einheitssatz then .satzUnzulaessig else .betrag (fehlend gefordert vorgesehen * einheitssatz)

/-- Wien, Verordnung zum Garagengesetz § 1: Einheitssatz 16.320 Euro je Stellplatz (Stand RIS 7. 12. 2026). -/
def wienEinheitssatz : Nat := 1632000

/-! ## Wien: Bäume -/

/-- Wien, Baumschutzgesetz § 6 Abs 2: Zahl der Ersatzbäume aus dem Stammumfang in cm: pro angefangenen 15 cm einer (Regelfall; § 4 Abs 1 Z 1, 3, 6 Verhältnis 1:1 ist nicht modelliert). -/
def wienErsatzbaeume (stammumfangCm : Nat) : Nat := (stammumfangCm + 14) / 15

/-- Wien, Baumschutzgesetz § 9 Abs 3: Einheitssatz nach dem Wortlaut, 5.000 Euro je Baum (Cent). **Nach Abs 3a und 3b valorisiert der Magistrat den Betrag** nach dem VPI 2020 (Schwellenwert 3 vH, Stichtag 30. Juni, erstmals seit 1. Jänner 2025, aufgerundet auf 10 Cent); eine Kundmachung mit einem neuen Betrag wurde nicht gefunden. -/
def wienBaumEinheitssatzWortlaut : Nat := 500000

/-- Wien, Baumschutzgesetz § 9 Abs 3: Ausgleichsabgabe in Cent: Einheitssatz (Wortlaut 5.000 Euro, gegebenenfalls valorisiert, Eingabe) je Baum, um den die Ersatzpflanzungen hinter der geforderten Zahl zurückbleiben. -/
def wienBaumAusgleich (einheitssatz gefordert gepflanzt : Nat) : Nat := fehlend gefordert gepflanzt * einheitssatz

/-! ## Niederösterreich, Salzburg, Vorarlberg, Tirol: Stellplätze -/

/-- Niederösterreich, § 41: Stellplatz-Ausgleichsabgabe in Cent: Zahl der festgestellten Stellplätze mal Tarif der Gemeinde (der Wortlaut nennt keine Zahlengrenze). -/
def noeStellplatz (zahl tarif : Nat) : Nat := zahl * tarif

/-- Niederösterreich, § 41 Abs 3: Grundlage des Tarifs ist der Durchschnitt der Grundbeschaffungs- und Baukosten für einen Abstellplatz von 30 m² (Fahrrad: 3 m²); hier die Summe in Cent aus Grundpreis und Baukosten je m². -/
def noeTarifGrundlage (flaecheM2 grundJeM2 baukostenJeM2 : Nat) : Nat := flaecheM2 * (grundJeM2 + baukostenJeM2)

/-- Niederösterreich, § 42: Spielplatz-Ausgleichsabgabe in Cent aus Fläche in m² und Richtwert (Cent je m²). -/
def noeSpielplatz (flaecheM2 richtwert : Nat) : Nat := flaecheM2 * richtwert

/-- Salzburg, § 51: Grundlage der Festsetzung je Stellplatz in Cent: 25 m² mal (Grundbeschaffungskosten je m² plus 200 Euro Errichtungskosten). Die Errichtungskosten und das Höchstmaß kann die Landesregierung nach dem Baukostenindex ändern (nicht modelliert). -/
def sbgStellplatzGrundlage (grundJeM2 : Nat) : Nat := 25 * (grundJeM2 + 20000)

/-- Salzburg, § 51: Die Ausgleichsabgabe je Stellplatz darf 20.000 Euro nicht überschreiten; Abgabe in Cent aus Satz und Zahl der nicht hergestellten Stellplätze. -/
def sbgStellplatz (satz zahl : Nat) : Ergebnis :=
  if 2000000 < satz then .satzUnzulaessig else .betrag (satz * zahl)

/-- Salzburg, § 50: Spielplatz: Fläche mal Richtwert (Cent). -/
def sbgSpielplatz (flaecheM2 richtwert : Nat) : Nat := flaecheM2 * richtwert

/-- Vorarlberg, § 13 Abs 4: Höchstsatz je m² fehlender Fläche in Cent: Grundpreis plus 910 Euro (Einstellplatz) beziehungsweise 210 Euro (Abstellplatz), die Beträge mal Baukostenindex in Prozent des Jahres 2012. -/
def vbgStellplatzHoechst (grundJeM2 indexProzent : Nat) (einstell : Bool) : Nat :=
  grundJeM2 + (if einstell then 91000 else 21000) * indexProzent / 100

/-- Vorarlberg, § 13: Abgabe in Cent aus fehlenden m² und Satz je m² (höchstens der Höchstsatz). -/
def vbgStellplatz (grundJeM2 indexProzent : Nat) (einstell : Bool) (satz fehlendM2 : Nat) : Ergebnis :=
  if vbgStellplatzHoechst grundJeM2 indexProzent einstell < satz then .satzUnzulaessig else .betrag (satz * fehlendM2)

/-- Vorarlberg, § 11: Spielplatz-Ausgleichsabgabe je Wohnung in Cent: 1.840 Euro (Ausnahme nach § 10 Abs 5) oder 1.300 Euro (Festlegung nach § 10 Abs 6), mal Baukostenindex in Prozent des Jahres 2012. -/
def vbgSpielplatzJeWohnung (ausnahme : Bool) (indexProzent : Nat) : Nat :=
  (if ausnahme then 184000 else 130000) * indexProzent / 100

/-- Tirol, § 5: Ausgleichsabgabe je Abstellmöglichkeit: das 20fache, bei verpflichtenden Parkdecks oder Garagen das 60fache des Erschließungskostenfaktors (Cent). -/
def tirolStellplatz (ekf : Nat) (garage : Bool) (zahl : Nat) : Nat := zahl * ekf * (if garage then 60 else 20)

/-- Tirol, § 25 Abs 1 und Verordnung: Spielplatz-Ausgleichsabgabe bei Wohnanlagen ab sieben Wohnungen; `angepasst`: Beträge der Verordnung (6.125, 12.250, 18.376, 30.626 Euro), sonst Ausgangsbeträge des Gesetzes (5.000, 10.000, 15.000, 25.000 Euro). Unter sieben Wohnungen: keine Abgabe. -/
def tirolSpielplatz (wohnungen : Nat) (angepasst : Bool) : Nat :=
  if wohnungen < 7 then 0
  else if wohnungen ≤ 12 then (if angepasst then 612500 else 500000)
  else if wohnungen ≤ 24 then (if angepasst then 1225000 else 1000000)
  else if wohnungen ≤ 50 then (if angepasst then 1837600 else 1500000)
  else (if angepasst then 3062600 else 2500000)

/-- Die Stellplatzabgabe je Land (Beispieleingabe: `satz` je Stellplatz in Cent, `zahl` fehlende Stellplätze). Burgenland, Kärnten,
Steiermark, Oberösterreich: kein Landesgesetz gefunden. Der `stichtag` wirkt nur in Wien (`wienAusgleich`, vor 2014 `none`); die
anderen Länder rechnen die gelesene Fassung. -/
def stellplatzAbgabe (l : Land) (stichtag : AustrianLawLean.Grundlagen.Datum) (satz zahl : Nat) : Option Ergebnis :=
  match l with
  | .wien => wienAusgleich stichtag satz zahl 0
  | .niederoesterreich => some (.betrag (noeStellplatz zahl satz))
  | .salzburg => some (sbgStellplatz satz zahl)
  | .vorarlberg => some (.betrag (satz * zahl))
  | .tirol => some (.betrag (tirolStellplatz satz false zahl))
  | .burgenland | .kaernten | .steiermark | .oberoesterreich => some .keinLandesgesetzGefunden

/-! ## Beispiele und Grenzfälle -/

/-- Wien: Ein Wohngebäude mit 450 m² Wohnnutzfläche hat 4 Verhältniszahlen (nur volle zählen); in Zone 1 (70 vH, 2,8) und Zone 2 (80 vH, 3,2) entsteht ein Bruchteil, dort gibt es keine Antwort; in Zone 3 sind es 4, bei 1 000 m² in Zone 1 sieben. Mit 99 m² keiner. -/
theorem wien_stellplaetze :
    wienStellplaetze 450 70 = none ∧ wienStellplaetze 450 80 = none ∧ wienStellplaetze 450 100 = some 4 ∧ wienStellplaetze 1000 70 = some 7 ∧
    wienStellplaetze 99 100 = some 0 ∧ wienStellplaetze 100 100 = some 1 := by decide

/-- Wien: Bei Einheitssatz 16.320 Euro und zwei fehlenden Stellplätzen (4 gefordert, 2 vorgesehen) 32.640 Euro; der Einheitssatz darf
seit 14. Dezember 2023 25.000 Euro nicht überschreiten, davor 18.000 Euro (Grenze zulässig, ein Cent mehr nicht); sind alle
Stellplätze vorgesehen, ist die Abgabe null. Vor 2014 keine Antwort. -/
theorem wien_einheitssatz :
    wienAusgleich ⟨2026, 1, 1⟩ wienEinheitssatz 4 2 = some (.betrag 3264000) ∧
    wienAusgleich ⟨2023, 12, 14⟩ 2500000 3 2 = some (.betrag 2500000) ∧
    wienAusgleich ⟨2023, 12, 14⟩ 2500001 3 2 = some .satzUnzulaessig ∧
    wienAusgleich ⟨2023, 12, 13⟩ 1800000 3 2 = some (.betrag 1800000) ∧
    wienAusgleich ⟨2023, 12, 13⟩ 1800001 3 2 = some .satzUnzulaessig ∧
    wienAusgleich ⟨2014, 1, 1⟩ 100 1 0 = some (.betrag 100) ∧
    wienAusgleich ⟨2013, 12, 31⟩ 100 1 0 = none ∧
    wienAusgleich ⟨2026, 1, 1⟩ wienEinheitssatz 3 3 = some (.betrag 0) ∧
    wienAusgleich ⟨2026, 1, 1⟩ wienEinheitssatz 3 5 = some (.betrag 0) := by decide

/-- Wien: Mehr vorgesehene Stellplätze verringern die Abgabe nie (Monotonie, für alle Zahlen und Sätze bis zur Grenze am Stichtag). -/
theorem wien_ausgleich_monoton (stichtag : AustrianLawLean.Grundlagen.Datum) (satz g h' : Nat) {v v' : Nat} (h : v ≤ v')
    (hh : wienHoechstsatz stichtag = some h') (hs : satz ≤ h') :
    ∃ a b, wienAusgleich stichtag satz g v = some (.betrag a) ∧ wienAusgleich stichtag satz g v' = some (.betrag b) ∧ b ≤ a := by
  have hs' : ¬ h' < satz := by omega
  refine ⟨fehlend g v * satz, fehlend g v' * satz, by simp [wienAusgleich, hh, hs'], by simp [wienAusgleich, hh, hs'], ?_⟩
  exact Nat.mul_le_mul_right _ (by unfold fehlend; omega)

/-- Wien, Baumschutz: ein Ersatzbaum je angefangene 15 cm Stammumfang; 5.000 Euro (Wortlaut) je fehlendem Baum. Ein Baum mit 80 cm Umfang braucht 6 Ersatzbäume (80 durch 15 aufgerundet); 4 gepflanzt: 10.000 Euro; bei einem valorisierten Einheitssatz von 5.150 Euro 10.300 Euro. -/
theorem wien_baum :
    wienErsatzbaeume 15 = 1 ∧ wienErsatzbaeume 16 = 2 ∧ wienErsatzbaeume 80 = 6 ∧ wienErsatzbaeume 0 = 0 ∧
    wienBaumAusgleich wienBaumEinheitssatzWortlaut 6 4 = 1000000 ∧ wienBaumAusgleich wienBaumEinheitssatzWortlaut 6 6 = 0 ∧
    wienBaumAusgleich wienBaumEinheitssatzWortlaut 6 9 = 0 ∧ wienBaumAusgleich 515000 6 4 = 1030000 := by decide

/-- Wien, Baumschutz: Die Abgabe wächst mit der geforderten Zahl an Bäumen (Monotonie) und sinkt mit jeder gepflanzten. -/
theorem wien_baum_monoton (e : Nat) {g g' p : Nat} (h : g ≤ g') : wienBaumAusgleich e g p ≤ wienBaumAusgleich e g' p := by
  unfold wienBaumAusgleich fehlend
  exact Nat.mul_le_mul_right _ (by omega)

/-- Niederösterreich: Tarifgrundlage für einen Autoabstellplatz von 30 m² bei 100 Euro Grund und 400 Euro Baukosten je m²: 15.000 Euro; für ein Fahrrad (3 m²) 1.500 Euro. -/
theorem noe_stellplatz :
    noeTarifGrundlage 30 10000 40000 = 1500000 ∧ noeTarifGrundlage 3 10000 40000 = 150000 ∧
    noeStellplatz 2 1500000 = 3000000 ∧ noeSpielplatz 120 8000 = 960000 := by decide

/-- Salzburg: Grundlage bei 120 Euro Grund je m²: 25 m² mal 320 Euro, 8.000 Euro; die Obergrenze 20.000 Euro je Stellplatz (Grenze zulässig, ein Cent mehr nicht). -/
theorem sbg_stellplatz :
    sbgStellplatzGrundlage 12000 = 800000 ∧ sbgStellplatz 2000000 2 = .betrag 4000000 ∧ sbgStellplatz 2000001 2 = .satzUnzulaessig := by decide

/-- Vorarlberg: Höchstsatz für fehlende Einstellplatzfläche bei Grundpreis 200 Euro je m² und Index 100: 200 plus 910 Euro, für Abstellplatzfläche 200 plus 210 Euro; bei Index 130 ändert sich nur der Zuschlag, nicht der Grundpreis (Index: `vbg_index`). -/
theorem vbg_stellplatz :
    vbgStellplatzHoechst 20000 100 true = 111000 ∧ vbgStellplatzHoechst 20000 100 false = 41000 ∧
    vbgStellplatz 20000 100 true 111000 25 = .betrag (111000 * 25) ∧ vbgStellplatz 20000 100 true 111001 25 = .satzUnzulaessig := by decide

/-- Vorarlberg: Die Spielplatzabgabe je Wohnung ist im Ausgangsjahr 2012 (Index 100) 1.840 oder 1.300 Euro und wächst mit dem Index (Monotonie). -/
theorem vbg_index :
    vbgSpielplatzJeWohnung true 100 = 184000 ∧ vbgSpielplatzJeWohnung false 100 = 130000 ∧ vbgSpielplatzJeWohnung true 130 = 239200 := by decide

/-- Vorarlberg: Je höher der Index, desto höher die Abgabe. -/
theorem vbg_index_monoton (a : Bool) {i j : Nat} (h : i ≤ j) : vbgSpielplatzJeWohnung a i ≤ vbgSpielplatzJeWohnung a j := by
  unfold vbgSpielplatzJeWohnung
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Tirol: Ausgangsbeträge des Gesetzes und angepasste Beträge der Verordnung; erst ab sieben Wohnungen; die Stellplatzabgabe ist das 20- oder 60fache des Erschließungskostenfaktors (hier 600 Euro). -/
theorem tirol_spielplatz :
    tirolSpielplatz 6 false = 0 ∧ tirolSpielplatz 7 false = 500000 ∧ tirolSpielplatz 7 true = 612500 ∧ tirolSpielplatz 12 true = 612500 ∧
    tirolSpielplatz 13 true = 1225000 ∧ tirolSpielplatz 25 true = 1837600 ∧ tirolSpielplatz 51 true = 3062600 ∧ tirolSpielplatz 51 false = 2500000 ∧
    tirolStellplatz 60000 false 2 = 2400000 ∧ tirolStellplatz 60000 true 1 = 3600000 := by decide

/-- Tirol: Die angepassten Beträge sind nie niedriger als die Ausgangsbeträge (für jede Zahl von Wohnungen). -/
theorem tirol_angepasst_nicht_niedriger (w : Nat) : tirolSpielplatz w false ≤ tirolSpielplatz w true := by
  simp only [tirolSpielplatz, Bool.false_eq_true, ite_false, ite_true]
  repeat' split
  all_goals omega

/-- Die Stellplatzabgabe je Land: Burgenland, Kärnten, Steiermark und Oberösterreich nicht gefunden (nicht „gibt es nicht“). -/
theorem stellplatz_laender :
    stellplatzAbgabe .burgenland ⟨2026, 1, 1⟩ 100 2 = some .keinLandesgesetzGefunden ∧
    stellplatzAbgabe .kaernten ⟨2026, 1, 1⟩ 100 2 = some .keinLandesgesetzGefunden ∧
    stellplatzAbgabe .steiermark ⟨2026, 1, 1⟩ 100 2 = some .keinLandesgesetzGefunden ∧
    stellplatzAbgabe .oberoesterreich ⟨2026, 1, 1⟩ 100 2 = some .keinLandesgesetzGefunden ∧
    stellplatzAbgabe .niederoesterreich ⟨2026, 1, 1⟩ 100 2 = some (.betrag 200) ∧
    stellplatzAbgabe .salzburg ⟨2026, 1, 1⟩ 2000001 1 = some .satzUnzulaessig := by decide

/-! ## Nicht leer, ausgewiesen -/

/-- Nicht leer: In Wien, Niederösterreich, Salzburg, Vorarlberg und Tirol gibt es eine zulässige Stellplatzabgabe mit Betrag (Zahlenbeispiel, Definitionssatz, ausgewiesen). -/
theorem laender_betrag :
    stellplatzAbgabe .wien ⟨2026, 1, 1⟩ wienEinheitssatz 2 = some (.betrag 3264000) ∧
    stellplatzAbgabe .niederoesterreich ⟨2026, 1, 1⟩ 100 2 = some (.betrag 200) ∧
    stellplatzAbgabe .salzburg ⟨2026, 1, 1⟩ 800000 1 = some (.betrag 800000) ∧
    stellplatzAbgabe .vorarlberg ⟨2026, 1, 1⟩ 111000 1 = some (.betrag 111000) ∧
    stellplatzAbgabe .tirol ⟨2026, 1, 1⟩ 60000 1 = some (.betrag 1200000) := by decide

/-- Wien: 99 m² ergeben auch in Zone 1 null, 10 000 m² in Zone 3 hundert. -/
example : wienStellplaetze 99 70 = some 0 ∧ wienStellplaetze 10000 100 = some 100 := by decide

-- Stellplatzabgabe je Land: Niederösterreich und Vorarlberg rechnen Zahl mal Satz.
example : stellplatzAbgabe .niederoesterreich ⟨2026, 1, 1⟩ 1500 3 = some (.betrag 4500) ∧
    stellplatzAbgabe .vorarlberg ⟨2026, 1, 1⟩ 100 3 = some (.betrag 300) := by decide

end AustrianLawLean.GemeindeAbg.Ausgleichsabgaben
