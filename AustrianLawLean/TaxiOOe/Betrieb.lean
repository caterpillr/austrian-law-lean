import AustrianLawLean.Grundlagen.Datum

/-!
# Oberösterreichische Taxi-Betriebsordnung: Fahrzeug, Dachschild, Standplatz und Beförderungspflicht (§§ 6, 11, 15, 17, 21, 27)

**Landesrecht (Oberösterreich).** Verordnung des Landeshauptmanns von Oberösterreich betreffend die Betriebsordnung für das Personenbeförderungsgewerbe mit PKW (Taxi) in Oberösterreich (Oö. Taxi-Betriebsordnung), LGBl. Nr. 47/2021, zuletzt geändert durch LGBl. Nr. 111/2023, Gesetzesnummer 20001151. Fassung: RIS, Landesrecht Oberösterreich, Stand 27. Dezember 2026, CC BY 4.0. Dokumentnummern: § 6 `LOO40022219`, § 11 `LOO40022224`, § 13 `LOO40022226`, § 15 `LOO40022228`, § 17 `LOO40022230`, § 21 `LOO40022234`, § 27 `LOO40022240`.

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

§ 32 Abs 1: Die Verordnung tritt mit Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt in Kraft. § 32 Abs 2 (§ 8, Euro 6) gilt ab 1. Jänner 2022 und § 32 Abs 3 (§ 16, Taxilenkerausweis) ab 1. Jänner 2026; beide sind hier nicht modelliert. Die Regeln dieser Datei gelten nach § 32 Abs 1 seit dem Inkrafttreten der Fassung LGBl. Nr. 47/2021; ältere Verordnungen (LGBl. Nr. 94/2003, § 32 Abs 1 Satz 2) sind nicht modelliert. Der Stichtag für die Zahlen dieser Datei ist der 27. Dezember 2026.

## Rechtsprechung

Abgefragt: Rechtssätze von Vwgh, Vfgh und Lvwg zu „Taxi-Betriebsordnung“ (Norm) ohne Treffer; Lvwg-Entscheidungstexte zu den Suchworten ‚Taxi Oberösterreich Betriebsordnung‘ (drei Treffer, keiner zu den modellierten §§: Steiermark, Wien, Niederösterreich). Eine Entscheidung zu den §§ 6, 11, 15, 17, 21 und 27 dieser Verordnung gibt es nach dieser Suche nicht; das ist kein Beweis, dass es keine gibt. Die Judikatur zu § 14 GelverkG (Vwgh-Rechtssätze ohne Treffer, Lvwg Wien 2024) betrifft die Wiener Verordnung.

## Befunde

* **Die vier Wochen sind 28 Kalendertage (`ersatz_oo_grenze`):** Das Ersatzfahrzeug darf am 28. Kalendertag, der Tag der Inbetriebnahme als Tag 1 gerechnet, noch eingesetzt werden, am 29. nicht mehr (Lesart, siehe unten).
* **Eine Schiebetür zählt in der Mindestzahl als zwei Türen (`tueren_schiebe_zaehlt`):** Drei Drehtüren und eine Schiebetür genügen, zwei Drehtüren und eine Schiebetür genügen ebenfalls, eine Drehtür und eine Schiebetür nicht.
* **Die Taxameterpflicht hängt in Oberösterreich an der Einwohnerzahl, nicht nur am Tarif (`fahrpreisanzeiger_grenze`):** Eine Gemeinde mit genau 100 000 Einwohnern fällt nicht unter die Pflicht, eine mit 100 001 schon, auch ohne verbindlichen Tarif.

**Lesarten (Annahmen):** (1) Die vier Wochen des § 27 Abs 1 sind 28 Kalendertage, gezählt ab dem Tag der Inbetriebnahme als Tag 1; der 28. Kalendertag ist der letzte erlaubte. Der Text sagt „längstens … vier Wochen“, nicht, ob der Tag der Inbetriebnahme mitzählt. (2) Eine Schiebetür „anstelle zweier Türen“ zählt bei der Mindestzahl des § 6 Abs 1 als zwei Türen. (3) Die Einwohnerzahl ist die der Standortgemeinde (Eingabe). (4) Nach § 21 Abs 1 Satz 1 bleibt außerhalb der Standplätze das Halten nach § 20 Abs 2 unberührt; „gestattet, wenn …“ ist hinreichend, nicht notwendig (siehe `parkenGestattetAbs1`).

## Nicht modelliert

§ 2 (Sauberkeit und Schäden, allgemein), § 3 (Kilometerzähler, Klimaanlage), § 4 (Rauchverbot), § 5 (besondere Überprüfung durch Stelle nach § 57a KFG), § 7 (Ausnahme durch den Landeshauptmann von § 6), § 8 und § 31 Abs 1 bis 2 (Euro 6 und Übergangsfristen), § 9 (Videoüberwachung), § 10 (Name, Standort, Kennzeichen, Tarifauszug), § 12 bis 14 (Abdruck der Verordnung, Verhalten nach § 13 Abs 1 bis 3, Fundgegenstände), § 16 (Taxilenkerausweis), § 18 bis 19 (Kürzester Weg, Fahrpreisanzeiger im Einzelnen), § 20 Abs 2 (Großveranstaltungen), § 22 bis 26 (Fahrgastpflichten, Ausschluss im Einzelnen, Gepäck und Tiere, Assistenzhunde), § 28 (Schülertransporte), § 30 (Strafen nach GelverkG), Anlage 1 (Muster).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 11, 15, 17, 21, 27 Oö. Taxi-BO: Türen und Maße, Taxameter, Dachschild, Beförderungspflicht, Standplatz, Ersatzfahrzeug | `tueren_schiebe_zaehlt`, `fahrpreisanzeiger_grenze`, `ersatz_oo_grenze`

namespace AustrianLawLean.TaxiOOe.Betrieb

open AustrianLawLean.Grundlagen (Datum)

/-! ## Fassung (Stichtag) -/

/-- Die Regeln dieser Datei gelten nach dem Stichtag der Fassung LGBl. Nr. 47/2021 (Datum der Verordnung im RIS, 15. Mai 2021; Lesart, § 32 Abs 1 nennt den Tag der Kundmachung). Für früher liegende Stichtage ergibt die Funktion `none`: Ältere Verordnungen (LGBl. Nr. 94/2003) sind nicht modelliert. -/
def fassungGiltAm (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 5, 15⟩ then none else some true

theorem fassung_stichtag :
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

theorem kofferraum_grenze :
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

/-- § 15 Abs 1: Dachschild mindestens 18 x 10 cm (180 x 100 mm). Abs 2 nimmt die Fahrten nach § 14 Abs 1a Z 1 bis 4 und 6 bis 8 GelverkG aus (Eingabe `ausgenommen`). -/
def dachschildErfuellt (ausgenommen : Bool) (breiteMm hoeheMm : Nat) : Bool :=
  ausgenommen || (180 ≤ breiteMm && 100 ≤ hoeheMm)

theorem dachschild_grenze :
    dachschildErfuellt false 180 100 = true ∧ dachschildErfuellt false 179 100 = false := by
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

/-- § 21 Abs 2 Satz 2: außer Fahrdienst gilt ein Fahrzeug, dessen Lenker mehr als 15 Minuten abwesend ist. Die Umkehrung sagt der Satz nicht; ein kürzerer Zeitraum macht das Fahrzeug nicht zwingend zu einem im Fahrdienst befindlichen. -/
def ausserFahrdienst (abwesendMinuten : Nat) : Bool :=
  15 < abwesendMinuten

/-- § 21 Abs 2 Satz 1: ein außer Fahrdienst befindliches Fahrzeug darf auf Taxistandplätzen nicht abgestellt werden. Das Verbot folgt nur aus `ausserFahrdienst`; bei kürzerer Abwesenheit schweigt der Satz (`none`), es ist nicht „erlaubt“ gesagt. -/
def aufStandplatzAbstellenVerboten (abwesendMinuten : Nat) : Option Bool :=
  if ausserFahrdienst abwesendMinuten then some false else none

theorem ausser_fahrdienst_grenze :
    ausserFahrdienst 15 = false ∧ ausserFahrdienst 16 = true ∧
      aufStandplatzAbstellenVerboten 15 = none ∧ aufStandplatzAbstellenVerboten 16 = some false := by
  decide

/-- § 21 Abs 1 Satz 1: Parken oder Aufstellen im Fahrdienst außerhalb der Taxistandplätze ist in Standortgemeinden mit Taxistandplätzen gestattet, wenn das Fahrzeug als besetzt oder bestellt gekennzeichnet ist. Der Satz nennt nur einen hinreichenden Fall; sonst schweigt er (`none`, nicht „nein“). -/
def parkenGestattetAbs1 (standortMitStandplaetzen besetztOderBestellt : Bool) : Option Bool :=
  if standortMitStandplaetzen && besetztOderBestellt then some true else none

/-- Schweigen ist nicht „nein“: ohne Kennzeichnung entscheidet § 21 Abs 1 nichts (`none`); ein Verbot folgt daraus nicht. -/
theorem parken_schweigt_nicht_nein :
    parkenGestattetAbs1 true true = some true ∧ parkenGestattetAbs1 true false = none ∧
      (∀ s b : Bool, parkenGestattetAbs1 s b ≠ some false) := by
  decide

/-! ## Ersatzfahrzeug (§ 27 Abs 1) -/

/-- § 27 Abs 1: ein Ersatzfahrzeug nur vorübergehend, längstens vier Wochen, gerechnet ab der erstmaligen Inbetriebnahme. Lesart 1: `kalendertag` zählt ab dem Tag der Inbetriebnahme als Tag 1; erlaubt bis einschließlich Tag 28. -/
def ersatzfahrzeugZulaessig (kalendertag : Nat) : Bool :=
  1 ≤ kalendertag && kalendertag ≤ 28

theorem ersatz_oo_grenze :
    ersatzfahrzeugZulaessig 28 = true ∧ ersatzfahrzeugZulaessig 29 = false := by
  decide

end AustrianLawLean.TaxiOOe.Betrieb
