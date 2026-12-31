import AustrianLawLean.Grundlagen.Datum

/-!
# Oberösterreichische Taxi-Betriebsordnung: Fahrzeug, Wechselgeld, Dachschild, Standplatz und Beförderungspflicht (§§ 6, 11, 13, 15, 17, 21, 27)

**Landesrecht (Oberösterreich).** Verordnung des Landeshauptmanns von Oberösterreich betreffend die Betriebsordnung für das Personenbeförderungsgewerbe mit PKW (Taxi) in Oberösterreich (Oö. Taxi-Betriebsordnung), LGBl. Nr. 47/2021, zuletzt geändert durch LGBl. Nr. 111/2023, Gesetzesnummer 20001151. Fassung: RIS, Landesrecht Oberösterreich, Stand 27. Dezember 2026, CC BY 4.0. Die Betriebsordnung 1994 (BGBl. Nr. 951/1993) gilt für das Taxi-Gewerbe nur mit den Anforderungen an die Lenker (§ 1 Abs 1); Fahrzeug und Betrieb regelt das Land. Dokumentnummern: § 6 `LOO40022219`, § 11 `LOO40022224`, § 13 `LOO40022226`, § 15 `LOO40022228`, § 17 `LOO40022230`, § 21 `LOO40022234`, § 27 `LOO40022240`.

Zitate (wörtlich):
* **§ 6 Abs 1:** „Das Kraftfahrzeug muss mindestens vier Türen haben und muss dem Fahrgast einen bequemen Ein- und Ausstieg ermöglichen. Eine Schiebetüre darf anstelle zweier Türen angebracht werden.“
* **§ 6 Abs 2 Z 1 und 2:** „Außenlänge (größte Länge): 4200 mm“ und „Kofferrauminhalt: 400 l“ (laut Typenschein).
* **§ 11 Abs 1:** „In Gemeinden mit über 100.000 Einwohnerinnen und Einwohnern und in Gemeinden, für die verbindliche Tarife festgelegt wurden, müssen Kraftfahrzeuge mit einem beleuchtbaren Fahrpreisanzeiger ausgestattet sein.“
* **§ 13 Abs 4:** „Jede Lenkerin oder jeder Lenker hat so viel Wechselgeld mit sich zu führen, dass sie oder er auf eine Banknote von 100 Euro herausgeben kann, die ihr oder ihm zur Bezahlung des Fahrpreises übergeben wird.“
* **§ 15 Abs 1:** „Kraftfahrzeuge müssen am Dach durch ein innen beleuchtbares, gut sichtbares Schild (mindestens 18 x 10 cm) mit der zumindest vorne wahrnehmbaren Aufschrift“
* **§ 17 Abs 1:** „Innerhalb des Gebiets der Standortgemeinde besteht Beförderungspflicht, sofern nicht die Ausschließungsgründe des Abs. 2 sowie des § 19 Abs. 4 sowie der §§ 24 bis 26 vorliegen.“
* **§ 21 Abs 2:** „Als außer Fahrdienst gilt ein Kraftfahrzeug, dessen Lenkerin oder Lenker über einen Zeitraum von mehr als 15 Minuten vom Kraftfahrzeug abwesend ist.“
* **§ 21 Abs 1:** „ist unbeschadet der straßenpolizeilichen Vorschriften und des § 20 Abs. 2 gestattet, wenn die Kraftfahrzeuge als“ (Kennzeichnung „besetzt“ oder „bestellt“ folgt im Text).
* **§ 27 Abs 1:** „nur vorübergehend, längstens jedoch für vier Wochen, gerechnet ab dem Datum der erstmaligen Inbetriebnahme des Ersatzfahrzeugs“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 32 Abs 1: Die Verordnung tritt mit Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt in Kraft. § 32 Abs 2 (§ 8, Euro 6) gilt ab 1. Jänner 2022 und § 32 Abs 3 (§ 16, Taxilenkerausweis) ab 1. Jänner 2026; beide sind hier nicht modelliert. Die Verordnung LGBl. Nr. 47/2021 ist laut RIS seit 15. Mai 2021 in Kraft; die Regeln dieser Datei folgen dem Text vom Stichtag (mit der Änderung LGBl. Nr. 111/2023), frühere Textstände sind nicht geprüft. Ältere Verordnungen (LGBl. Nr. 94/2003, § 32 Abs 1 Satz 2) sind nicht modelliert. Der Stichtag für die Zahlen dieser Datei ist der 27. Dezember 2026.

## Rechtsprechung

Abgefragt: Rechtssätze von Vwgh, Vfgh und Lvwg zu „Taxi-Betriebsordnung“ (Norm) ohne Treffer; Lvwg-Entscheidungstexte zu den Suchworten ‚Taxi Oberösterreich Betriebsordnung‘ (drei Treffer, keiner zu den modellierten §§: Steiermark, Wien, Niederösterreich). Eine Entscheidung zu den §§ 6, 11, 15, 17, 21 und 27 dieser Verordnung gibt es nach dieser Suche nicht; das ist kein Beweis, dass es keine gibt. Die Judikatur zu § 14 GelverkG (Vwgh-Rechtssätze ohne Treffer, Lvwg Wien 2024) betrifft die Wiener Verordnung.

## Befunde

Die Befunde geben Wortlaut und Lesarten mit Beispielen wieder; sie sind keine Folgerungen über die Definitionen hinaus.

* **Die vier Wochen gelten nur für ein Ersatzfahrzeug, das nicht auf den Betrieb zugelassen ist (`ersatz_eigene_zulassung`):** § 27 Abs 1 nennt Fahrzeuge, deren Zulassung nicht auf den Gewerbetreibenden lautet oder nicht für seinen Betrieb erfolgte; für ein eigenes, für den Betrieb zugelassenes Fahrzeug sagt die Vorschrift nichts.
* **Bei den vier Wochen ist der 29. Kalendertag offen (`ersatz_oo_grenze`):** Bis zum 28. Kalendertag (Tag der Inbetriebnahme als Tag 1) ist die Frist eingehalten, ab dem 30. überschritten; für den 29. führen die beiden Zählweisen auseinander.
* **Eine Schiebetür zählt in der Mindestzahl als zwei Türen (`tueren_schiebe_zaehlt`):** Drei Drehtüren und eine Schiebetür genügen, zwei Drehtüren und eine Schiebetür genügen ebenfalls, eine Drehtür und eine Schiebetür nicht.
* **Die Taxameterpflicht hängt in Oberösterreich an der Einwohnerzahl, nicht nur am Tarif (`fahrpreisanzeiger_grenze`):** Eine Gemeinde mit genau 100 000 Einwohnern und ohne verbindlichen Tarif fällt nicht unter die Pflicht, eine mit 100 001 schon.

**Lesarten (Annahmen):** (1) § 27 Abs 1 sagt „längstens … vier Wochen, gerechnet ab dem Datum der erstmaligen Inbetriebnahme“. Zählt der Tag der Inbetriebnahme mit, endet die Frist mit dem 28. Kalendertag; nach der Zählweise des § 902 Abs 2 ABGB (Ende am gleich benannten Wochentag) erst mit dem 29. Ob § 902 hier gilt, ist offen, deshalb ist Tag 29 `none`. (2) Eine Schiebetür „anstelle zweier Türen“ zählt bei der Mindestzahl des § 6 Abs 1 als zwei Türen. (3) Die Einwohnerzahl ist die der Standortgemeinde (Eingabe). (4) § 21 Abs 1 sagt „gestattet, wenn“: Das ist ein hinreichender Fall, kein notwendiger (`parkenGestattetAbs1`). (5) Die Regeln setzen voraus, dass die Verordnung gilt: Fahrten, die in Oberösterreich beginnen (§ 1 Abs 1), und keine nach § 1 Abs 2 ausgenommene Fahrt.

## Nicht modelliert

Einige der hier genannten Bestimmungen sind inzwischen in `AustrianLawLean.TaxiOOe.Fahrdienst` modelliert.

§ 1 (Geltungsbereich; Abs 2 nimmt lange Fahrten mit Repräsentationsfahrzeugen für besondere Ereignisse ganz aus, auch von §§ 6 und 15), § 2 (Sauberkeit und Schäden, allgemein), § 3 (Kilometerzähler, Klimaanlage), § 4 (Rauchverbot), § 5 (besondere Überprüfung durch Stelle nach § 57a KFG), § 7 (Ausnahme durch den Landeshauptmann von § 6), § 8 (Euro 6), § 31 (Übergangsregeln, darunter Ausnahmen von § 6), § 9 (Videoüberwachung), § 10 (Name, Standort, Kennzeichen, Tarifauszug), § 12 bis 14 (Abdruck der Verordnung, Verhalten nach § 13 Abs 1 bis 3, Fundgegenstände), § 16 (Taxilenkerausweis), § 18 bis 19 (Kürzester Weg und Auskunft, seither in `Fahrdienst`; Fahrpreisanzeiger im Einzelnen), § 20 (Auffahren auf Standplätzen, Großveranstaltungen), § 22 (Umherfahren), § 23 (Standplatzordnung; Abs 2 verbietet Standplätze außerhalb der Standortgemeinde), § 24 bis 26 (Ausschluss, Gepäck und Tiere, Assistenzhunde), § 28 (Schülertransporte), § 30 (Strafen nach GelverkG), Anlage 1 (Muster).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 11, 13, 15, 17, 21, 27 Oö. Taxi-BO: Türen und Maße, Taxameter, Wechselgeld, Dachschild, Beförderungspflicht, Standplatz, Ersatzfahrzeug | `tueren_schiebe_zaehlt`, `fahrpreisanzeiger_grenze`, `ersatz_oo_grenze`

namespace AustrianLawLean.TaxiOOe.Betrieb

open AustrianLawLean.Grundlagen (Datum)

/-! ## Fassung (Stichtag) -/

/-- Eigenständiger Hinweis auf das Inkrafttreten der Verordnung LGBl. Nr. 47/2021 (Inkrafttretensdatum laut RIS, 15. Mai 2021); keine andere Funktion dieser Datei liest ihn. `none` davor: Ältere Verordnungen (LGBl. Nr. 94/2003) sind nicht modelliert. `some true` sagt nichts darüber, ob jede Bestimmung seither unverändert ist (LGBl. Nr. 111/2023). -/
def fassungGiltAm (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 5, 15⟩ then none else some true

theorem fassung_stichtag_ooe :
    fassungGiltAm ⟨2021, 5, 14⟩ = none ∧ fassungGiltAm ⟨2021, 5, 15⟩ = some true := by
  decide

/-! ## Türen und Abmessungen (§ 6 Abs 1 und 2) -/

/-- § 6 Abs 1: mindestens vier Türen; eine Schiebetüre darf anstelle zweier Türen angebracht werden. Lesart: eine Schiebetüre zählt als zwei Türen (`schiebetueren` ist die Zahl der Schiebetüren). -/
def tuerenGenuegen (drehtueren schiebetueren : Nat) : Bool :=
  4 ≤ drehtueren + 2 * schiebetueren

/-- § 6 Abs 2 Z 1: Außenlänge (größte Länge) mindestens 4200 mm, nach dem Typenschein (Abs 2 erster Satz; Anhängerkupplungen zählen nicht, Abs 3). -/
def laengeGenuegt (aussenlaengeMm : Nat) : Bool :=
  4200 ≤ aussenlaengeMm

/-- § 6 Abs 2 Z 2: Kofferrauminhalt 400 l. -/
def kofferraumGenuegt (kofferraumLiter : Nat) : Bool :=
  400 ≤ kofferraumLiter

theorem tueren_grenze :
    tuerenGenuegen 4 0 = true ∧ tuerenGenuegen 3 0 = false := by
  decide

/-- Beispiel für Lesart (2): zwei Drehtüren und eine Schiebetür erfüllen die Mindestzahl, eine Drehtür und eine Schiebetür nicht. -/
theorem tueren_schiebe_zaehlt :
    tuerenGenuegen 2 1 = true ∧ tuerenGenuegen 1 1 = false := by
  decide

theorem laenge_grenze :
    laengeGenuegt 4200 = true ∧ laengeGenuegt 4199 = false := by
  decide

theorem kofferraum_grenze_ooe :
    kofferraumGenuegt 400 = true ∧ kofferraumGenuegt 399 = false := by
  decide

/-! ## Taxameter (§ 11 Abs 1 und 2) -/

/-- § 11 Abs 1: Fahrpreisanzeiger in Gemeinden mit mehr als 100 000 Einwohnern oder mit verbindlichem Tarif; Abs 2 nimmt Fahrzeuge aus, die ausschließlich für Fahrten nach § 14 Abs 1a GelverkG verwendet werden. Die Einwohnerzahl ist eine Eingabe (Lesart 3). -/
def fahrpreisanzeigerPflicht (einwohner : Nat) (verbindlicherTarif ausschliesslichAbs1a : Bool) : Bool :=
  !ausschliesslichAbs1a && (100000 < einwohner || verbindlicherTarif)

/-- Grenze: 100 000 Einwohner allein genügen nicht, 100 001 schon. -/
theorem fahrpreisanzeiger_grenze :
    fahrpreisanzeigerPflicht 100000 false false = false ∧
      fahrpreisanzeigerPflicht 100001 false false = true := by
  decide

/-- Beispiel: auch eine kleine Gemeinde mit verbindlichem Tarif verlangt den Fahrpreisanzeiger. -/
theorem fahrpreisanzeiger_tarif :
    fahrpreisanzeigerPflicht 5000 true false = true ∧
      fahrpreisanzeigerPflicht 200000 false true = false := by
  decide

/-! ## Dachschild (§ 15 Abs 1 und 2) -/

/-- § 15 Abs 1 und 2: Ein Dachschild unter 180 x 100 mm (mindestens 18 x 10 cm) genügt nicht (`some false`). Die Maße sind nur eine
Voraussetzung (auch Aufschrift „TAXI“, Beleuchtung innen, kein Lauftext); deshalb ergibt ein großes Schild `none`. Abs 2 nimmt die
Fahrten nach § 14 Abs 1a Z 1 bis 4 und 6 bis 8 GelverkG aus (Eingabe `ausgenommen`, `some true`). -/
def dachschildErfuellt (ausgenommen : Bool) (breiteMm hoeheMm : Nat) : Option Bool :=
  if ausgenommen then some true else if 180 ≤ breiteMm && 100 ≤ hoeheMm then none else some false

theorem dachschild_grenze_ooe :
    dachschildErfuellt false 180 100 = none ∧ dachschildErfuellt false 179 100 = some false ∧
      dachschildErfuellt false 180 99 = some false ∧ dachschildErfuellt true 0 0 = some true := by
  decide

/-! ## Beförderungspflicht (§ 17 Abs 1 und 2) -/

/-- Tatsachen eines Fahrtauftrags. Alle Felder sind Pflichtangaben, ohne Voreinstellung. -/
structure Auftrag where
  /-- Die Fahrt beginnt in der Standortgemeinde (§ 17 Abs 1 Satz 1). -/
  inStandortgemeinde : Bool
  /-- Bedenken hinsichtlich der Sicherheit (§ 17 Abs 2; dort eine Befugnis, keine Pflicht). -/
  bedenken : Bool
  /-- Ausschließungsgrund nach § 19 Abs 4 (gestörter Fahrpreisanzeiger). -/
  stoerungFahrpreisanzeiger : Bool
  /-- Ausschließungsgrund nach §§ 24 bis 26 (Verhalten des Fahrgastes, Gepäck, Tiere). -/
  ausschliessungNach24bis26 : Bool
  /-- Die Erfüllung verstieße gegen eine sonstige Rechtsvorschrift (§ 17 Abs 1 Satz 2). -/
  rechtswidrig : Bool

/-- § 17 Abs 1: Beförderungspflicht innerhalb der Standortgemeinde, sofern kein Ausschließungsgrund vorliegt und die Erfüllung nicht gegen eine Rechtsvorschrift verstieße. -/
def befoerderungspflicht (a : Auftrag) : Bool :=
  a.inStandortgemeinde && !a.bedenken && !a.stoerungFahrpreisanzeiger &&
    !a.ausschliessungNach24bis26 && !a.rechtswidrig

/-- Beispiel: Ein Auftrag in der Standortgemeinde ohne Hindernis ist pflichtig, derselbe mit Bedenken nicht mehr (dort kann man ablehnen, muss aber nicht). -/
theorem befoerderung_beispiel :
    befoerderungspflicht ⟨true, false, false, false, false⟩ = true ∧
      befoerderungspflicht ⟨true, true, false, false, false⟩ = false := by
  decide

/-- Nicht-Leerheit am Rand: außerhalb der Standortgemeinde besteht keine Pflicht nach § 17 Abs 1 (eine Fahrt aus einer anderen Gemeinde kann nach § 23 Abs 2 nur mit vorheriger Bestellung übernommen werden; das ist nicht modelliert). -/
theorem befoerderung_ausserhalb :
    befoerderungspflicht ⟨false, false, false, false, false⟩ = false := by
  decide

/-! ## Wechselgeld (§ 13 Abs 4) -/

/-- § 13 Abs 4: Wechselgeld, mit dem auf eine Banknote von 100 Euro herausgegeben werden kann. Lesart: herauszugeben ist die Note abzüglich des Fahrpreises, alles in Cent (Eingabe). Liegt der Fahrpreis über 100 Euro, schweigt Abs 4 (`none`). -/
def wechselgeldOOe (fahrpreisCent wechselgeldCent : Nat) : Option Bool :=
  if fahrpreisCent ≤ 10000 then some (10000 - fahrpreisCent ≤ wechselgeldCent) else none

theorem wechselgeld_100_euro :
    wechselgeldOOe 3000 7000 = some true ∧ wechselgeldOOe 3000 6999 = some false ∧
      wechselgeldOOe 10001 0 = none := by
  decide

/-! ## Außer Fahrdienst und Halten (§ 21) -/

/-- § 21 Abs 2 Satz 2: Als außer Fahrdienst gilt ein Fahrzeug, dessen Lenker mehr als 15 Minuten abwesend ist (`some true`). Die
Umkehrung sagt der Satz nicht: bei kürzerer Abwesenheit `none`. -/
def ausserFahrdienst (abwesendMinuten : Nat) : Option Bool :=
  if 15 < abwesendMinuten then some true else none

/-- § 21 Abs 2 Satz 1: ein außer Fahrdienst befindliches Fahrzeug darf auf Taxistandplätzen nicht abgestellt werden (`some true`: das Verbot greift). Das Verbot folgt nur aus `ausserFahrdienst`; bei kürzerer Abwesenheit schweigt der Satz (`none`). -/
def aufStandplatzAbstellenVerboten (abwesendMinuten : Nat) : Option Bool :=
  if ausserFahrdienst abwesendMinuten == some true then some true else none

theorem ausser_fahrdienst_grenze :
    ausserFahrdienst 15 = none ∧ ausserFahrdienst 16 = some true ∧
      aufStandplatzAbstellenVerboten 15 = none ∧ aufStandplatzAbstellenVerboten 16 = some true := by
  decide

/-- § 21 Abs 1 Satz 1: Parken oder Aufstellen eines im Fahrdienst befindlichen Fahrzeugs außerhalb der Taxistandplätze ist in Standortgemeinden mit Taxistandplätzen gestattet, wenn es als besetzt oder bestellt gekennzeichnet ist. Der Satz nennt nur einen hinreichenden Fall; sonst schweigt er (`none`, nicht „nein“). `some true` heißt nur: nach § 21 Abs 1 erlaubt. Die straßenpolizeilichen Vorschriften (etwa Halte- und Parkverbote der StVO) und § 20 Abs 2 bleiben unberührt. -/
def parkenGestattetAbs1 (imFahrdienst standortMitStandplaetzen besetztOderBestellt : Bool) : Option Bool :=
  if imFahrdienst && standortMitStandplaetzen && besetztOderBestellt then some true else none

/-- Schweigen ist nicht „nein“: ohne Kennzeichnung entscheidet § 21 Abs 1 nichts (`none`); ein Verbot folgt daraus nicht. -/
theorem parken_schweigt_nicht_nein :
    parkenGestattetAbs1 true true true = some true ∧ parkenGestattetAbs1 true true false = none ∧
      parkenGestattetAbs1 false true true = none ∧
      (∀ f s b : Bool, parkenGestattetAbs1 f s b ≠ some false) := by
  decide

/-! ## Ersatzfahrzeug (§ 27 Abs 1) -/

/-- § 27 Abs 1, nur die Frist: Ein Ersatzfahrzeug, dessen Zulassung nicht auf den Gewerbetreibenden lautet oder nicht für seinen
Betrieb erfolgte (`fremdzulassung`), längstens vier Wochen, gerechnet ab der erstmaligen Inbetriebnahme. `kalendertag` zählt ab dem
Tag der Inbetriebnahme als Tag 1: bis 28 eingehalten, 29 offen (Lesart 1), ab 30 überschritten; 0 liegt vor der Inbetriebnahme
(`none`). Ohne Fremdzulassung sagt Abs 1 nichts (`none`). Die weiteren Bedingungen („nur unter Einhaltung“ der Abs 2 bis 4) prüft die
Funktion nicht. -/
def ersatzfahrzeugInFrist (fremdzulassung : Bool) (kalendertag : Nat) : Option Bool :=
  if !fremdzulassung || kalendertag == 0 || kalendertag == 29 then none else some (kalendertag ≤ 28)

theorem ersatz_oo_grenze :
    ersatzfahrzeugInFrist true 28 = some true ∧ ersatzfahrzeugInFrist true 29 = none ∧
      ersatzfahrzeugInFrist true 30 = some false ∧ ersatzfahrzeugInFrist true 0 = none := by
  decide

/-- Beispiel: Am 31. Tag ist das gemietete Ersatzfahrzeug zu spät, für das eigene, für den Betrieb zugelassene nennt § 27 Abs 1 keine
Grenze. -/
theorem ersatz_eigene_zulassung :
    ersatzfahrzeugInFrist true 31 = some false ∧ ersatzfahrzeugInFrist false 31 = none := by
  decide

end AustrianLawLean.TaxiOOe.Betrieb
