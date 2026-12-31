import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Niederösterreichische Taxi-Betriebsordnung: Fahrzeug, Kennzeichnung, Standplatz und Beförderungspflicht (§§ 2, 3, 6, 11, 12, 14, 15, 18)

**Landesrecht (Niederösterreich).** NÖ Taxi-Betriebsordnung, Verordnung der Landeshauptfrau von Niederösterreich (aufgrund § 13 Abs 3 und 4 GelverkG), LGBl. 7001/20-4, zuletzt geändert durch LGBl. Nr. 14/2022, Gesetzesnummer 20000642. Fassung: RIS, Landesrecht Niederösterreich, Stand 27. Dezember 2026, CC BY 4.0. Die Betriebsordnung 1994 (BGBl. Nr. 951/1993) gilt für das Taxi-Gewerbe nur mit den Anforderungen an die Lenker (§ 1 Abs 1); Fahrzeug und Betrieb regelt das Land. Dokumentnummern: § 2 `LNO40060563`, § 3 `LNO40060564`, § 6 `LNO40060567`, § 11 `LNO40060572`, § 12 `LNO40060573`, § 14 `LNO40060575`, § 15 `LNO40005558`, § 18 `LNO40005561`.

Zitate (wörtlich):
* **§ 2 Abs 1:** „Eine Schiebetüre, die eine lichte Öffnung von mindestens 1.000 mm freigibt, darf anstelle zweier Türen angebracht werden.“ Der Satz davor verlangt „mindestens vier Türen“.
* **§ 2 Abs 2:** „Für die Mitnahme von Reisegepäck muss ein Kofferraum mit einem Inhalt von zumindest 400 l vorhanden sein oder muss dieser im Bedarfsfall jederzeit auf mindestens 400 l erweiterbar sein, wobei mindestens fünf Sitzplätze einschließlich dem Sitzplatz für den Lenker oder die Lenkerin verbleiben müssen.“
* **§ 3:** „Die Fahrzeuge müssen eine Außenlänge von zumindest 4.200 mm aufweisen.“
* **§ 6 Abs 1 (dritter Spiegelstrich):** „jederzeit Wechselgeld in ausreichender Höhe mitzuführen, sodass auf eine Banknote von 50 Euro herausgegeben werden kann“
* **§ 6 Abs 2:** „Tiere, welche nicht in Behältnissen sicher verwahrt werden oder welche den Verkehr oder den Betrieb gefährden oder behindern oder das Fahrzeug beschmutzen oder beschädigen können; für Hunde besteht jedoch Beförderungspflicht, wenn die zu befördernde Person auf die Begleitung eines Assistenzhundes“
* **§ 11 Abs 1:** „Ein Taxi muß durch ein innen mit weißem oder gelbem Licht beleuchtbares, gut sichtbares Schild (mindestens 18 x 10 cm)“
* **§ 11 Abs 4:** „Ausgenommen von der Bestimmung des Abs. 1 sind Fahrten gemäß § 14 Abs. 1a, 1b und 1c des Gelegenheitsverkehrs-Gesetzes 1996“
* **§ 12 Abs 4:** „muss ein Fahrpreisanzeiger eingebaut sein und verwendet werden. Dies gilt nicht, wenn das Taxi ausschließlich für Fahrten gemäß § 14 Abs. 1a, 1b oder 1c des Gelegenheitsverkehrs-Gesetzes 1996“
* **§ 14 Abs 1:** „Für das Taxi-Gewerbe besteht, wenn kein Ausschließungsgrund gemäß § 6 vorliegt, Beförderungspflicht“
* **§ 15 Abs 1:** „dürfen Taxis, sofern besondere straßenpolizeiliche Anordnungen nicht anders verfügen, nur auf diesen Plätzen auffahren.“
* **§ 18 Abs 1:** „Ein Taxi darf auf öffentlichen Verkehrsflächen außerhalb der Standplätze unbeschadet der straßenpolizeilichen Vorschriften und des Abs. 3 halten oder parken, wenn“
* **§ 18 Abs 2:** „darf auf Standplätze nicht auffahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 22: Die Fassung LGBl. Nr. 14/2022 der §§ 2 Abs 2, 3, 4, 6 Abs 1 und 2, 11 Abs 4, 11a, 12 Abs 4, 13 Abs 1, 14 Abs 1, 20 und 21 gilt seit 1. März 2022; §§ 12 Abs 5 und 6 sowie 13 Abs 2 sind mit Ablauf des 28. Februar 2022 außer Kraft getreten. Die Beförderungspflicht des § 14 Abs 1 (`befoerderungspflichtNOe`) gilt in dieser Fassung ab dem 1. März 2022; für früher liegende Fahrten ist sie nicht modelliert und ergibt `none`. Was vor dem 1. März 2022 galt, ist hier nicht geprüft und nicht modelliert.

## Rechtsprechung

Vwgh 26. November 2010, 2010/02/0252, ECLI:AT:VWGH:2010:2010020252.X01 (Rechtssatz zur Fassung 1994 von § 18 Abs 1 NÖ Taxi-BO; der Wortlaut „unbeschadet“ ist derselbe): »Der Wortinterpretation des Begriffes "unbeschadet" in § 18 Abs. 1 der NÖ Taxi-Betriebsordnung ist die Bedeutung "ohne diese zu berühren, zu verändern" … zugrunde zu legen.« Danach bleiben die Vorschriften der StVO 1960 anwendbar; die Gestattung des § 18 Abs 1 ist keine Ausnahme von der StVO. Die Rechtssatz-Lesart stammt aus der Fassung 1994 und wird hier nur auf den gleichen Wortlaut angewendet (Analogie zur geltenden Fassung).

Abgefragt: Vwgh-Rechtssätze zu „GelverkG 1996 §14“ (keine Treffer zu den Taxi-Vorschriften); Lvwg-Rechtssätze zu derselben Norm (ein Treffer, Wien); Vwgh- und Lvwg-Entscheidungstexte zu „Taxi Standplatz“ (Trefferlisten überflogen, nicht vollständig gelesen).

## Befunde

Die Befunde geben Wortlaut und Lesarten mit Beispielen wieder; sie sind keine Folgerungen über die Definitionen hinaus.

* **Die Beförderungspflicht reicht über die Standortgemeinde hinaus nur mit einem Standplatz im verbindlichen Tarifgebiet (`befoerderungspflichtNOe`):** Außerhalb der Standortgemeinde zählt die Fahrt nur, wenn der Fahrgast im Tarifgebiet in ein dort auf dem Standplatz bereitgehaltenes Taxi einsteigen will (`befoerderungspflicht_tarifgebiet`). In der Standortgemeinde ist ein Anruf ohne Einsteigen am Standplatz nach der zweiten Lesart des Satzbaus nicht erfasst, das bleibt offen (`befoerderungspflicht_anruf_offen`).
* **Eine Schiebetür mit 999 mm Öffnung ist keine Ersatztür (`schiebetuer_1000`):** Die Mindestöffnung von 1000 mm und die Zählung „anstelle zweier Türen“ gelten gemeinsam.
* **Der Wechselgeldbetrag hängt an der Herausgabe, nicht an einem Festbetrag (`wechselgeld_50_euro`):** Bei 30 Euro Fahrpreis und einer 50-Euro-Note genügen 20 Euro Wechselgeld.
* **Schweigen ist nicht „nein“ (`auffahren_schweigt`):** Außerhalb eines Standorts mit Standplätzen entscheidet § 15 nichts; dort gibt es `none`, kein Verbot.

**Lesarten (Annahmen):** (1) Die Herausgabe nach § 6 Abs 1 ist 50 Euro abzüglich des Fahrpreises; die Verordnung nennt keinen Fahrpreis, deshalb ist der Fahrpreis eine Eingabe. (2) „Anstelle zweier Türen“ zählt die Schiebetür als zwei Türen (wie in Oberösterreich). (3) Die fünf Sitzplätze des § 2 Abs 2 zählen den Lenker mit. (4) § 4 Z 5 lässt Fahrzeuge, die beim Inkrafttreten schon im Gewerbe waren, beim bisherigen Zulassungsinhaber „weiterhin“ zu; ob das auch Türen, Länge und Kofferraum (§§ 2, 3) deckt, ist offen und hier nicht modelliert: Die Maße gelten im Modell ohne Bestandsschutz. (5) § 18 Abs 1 nennt Fälle, in denen das Halten gestattet ist („wenn“), keine ausschließlichen; sonst schweigt die Vorschrift (`none`). (6) § 14 Abs 1: Der Satz ‚wenn der Kunde in ein dort auf einem Standplatz bereitgehaltenes Taxi einsteigen will‘ lässt sich auf das Tarifgebiet allein oder auch auf die Standortgemeinde beziehen. Das Modell lässt das offen: In der Standortgemeinde ist ein Auftrag ohne Einsteigen am Standplatz (etwa ein Anruf) `offen`, mit Einsteigen am Standplatz `ja`.

## Nicht modelliert

Einige der hier genannten Bestimmungen sind inzwischen in `AustrianLawLean.TaxiNOe.Fahrdienst` modelliert.

§ 2 Abs 1 Satz 1 (bequemer Ein- und Ausstieg), § 4 (Ausstattung: Innenbeleuchtung, Verbandszeug, Verständigung, Euro 6 nach Z 4 mit den Ausnahmen Z 5, digitale Navigation Z 6), § 5 (Kennzeichnung, Tarifsätze am Armaturenbrett), § 7 (Pflichten der Fahrgäste), § 8 bis 10 (Schülertransporte), § 18 Abs 3 (kein Umherfahren und Anwerben; `haltenNOe` steht unbeschadet dieser Regel), § 11a (Taxilenkerausweis), § 12 Abs 1 bis 3 (Eichung, Beleuchtung, Tarifpflicht ohne Gebiet), § 13 (kürzester Weg), § 16 (Verhalten auf Standplätzen, Reihung, telefonische Bestellungen), § 17 (Ankündigungen), § 19 (Rauchverbot), § 20 (Gästewagen), § 21 (Informationsverfahren), § 6 Abs 1 im Übrigen (Auskunft, Beleg, Sitzplätze), § 6 Abs 2 (Ausschluss wegen Rauchens).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 6, 11, 12, 14, 15, 18 NÖ Taxi-BO: Türen und Maße, Wechselgeld, Dachschild, Taxameter, Beförderungspflicht, Standplatz | `schiebetuer_1000`, `wechselgeld_50_euro`, `befoerderungspflicht_stichtag`

namespace AustrianLawLean.TaxiNOe.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Türen, Kofferraum und Länge (§ 2 Abs 1 und 2, § 3) -/

/-- § 2 Abs 1: mindestens vier Türen. Eine Schiebetüre mit lichter Öffnung von mindestens 1000 mm darf anstelle zweier Türen angebracht werden (Lesart: sie zählt als zwei Türen). Eine schmälere Schiebetür ersetzt keine zwei Türen, zählt aber als eine (Lesart). `drehtueren` sind die übrigen Türen, `schiebetuer` die lichte Öffnung in mm, falls eine Schiebetür vorhanden ist. -/
def tuerenGenuegen (drehtueren : Nat) (schiebetuer : Option Nat) : Bool :=
  match schiebetuer with
  | none => 4 ≤ drehtueren
  | some oeffnungMm => 4 ≤ drehtueren + (if 1000 ≤ oeffnungMm then 2 else 1)

theorem schiebetuer_1000 :
    tuerenGenuegen 2 (some 1000) = true ∧ tuerenGenuegen 2 (some 999) = false ∧
      tuerenGenuegen 3 (some 999) = true ∧
      tuerenGenuegen 4 none = true ∧ tuerenGenuegen 3 none = false := by
  decide

/-- § 2 Abs 2: Kofferraum mit mindestens 400 l, oder jederzeit auf 400 l erweiterbar; „wobei mindestens fünf Sitzplätze einschließlich dem Sitzplatz für den Lenker“ verbleiben müssen. Lesart: die Sitzbedingung gilt nur für den erweiterbaren Kofferraum. -/
def kofferraumGenuegt (liter sitzplaetzeInklLenker : Nat) (erweiterbarAuf400 : Bool) : Bool :=
  400 ≤ liter || (erweiterbarAuf400 && 5 ≤ sitzplaetzeInklLenker)

theorem kofferraum_grenze_noe :
    kofferraumGenuegt 400 4 false = true ∧ kofferraumGenuegt 399 5 false = false ∧
      kofferraumGenuegt 300 5 true = true ∧ kofferraumGenuegt 300 4 true = false := by
  decide

/-- § 3: Außenlänge mindestens 4200 mm. -/
def aussenlaengeGenuegt (mm : Nat) : Bool :=
  4200 ≤ mm

theorem aussenlaenge_grenze :
    aussenlaengeGenuegt 4200 = true ∧ aussenlaengeGenuegt 4199 = false := by
  decide

/-! ## Wechselgeld (§ 6 Abs 1) -/

/-- § 6 Abs 1: Wechselgeld in ausreichender Höhe, sodass auf eine Banknote von 50 Euro herausgegeben werden kann. Lesart: herauszugeben sind 5000 Cent abzüglich des Fahrpreises (Eingabe, in Cent). Liegt der Fahrpreis über 50 Euro, schweigt Abs 1 (`none`). -/
def wechselgeldNOe (fahrpreisCent wechselgeldCent : Nat) : Option Bool :=
  if fahrpreisCent ≤ 5000 then some (5000 - fahrpreisCent ≤ wechselgeldCent) else none

theorem wechselgeld_50_euro :
    wechselgeldNOe 3000 2000 = some true ∧ wechselgeldNOe 3000 1999 = some false ∧
      wechselgeldNOe 5001 0 = none := by
  decide

/-! ## Dachschild und Taxameter (§ 11 Abs 1 und 4, § 12 Abs 4) -/

/-- § 11 Abs 1 und 4: Ein Dachschild unter 180 x 100 mm (mindestens 18 x 10 cm) genügt nicht (`some false`). Die Maße sind nur eine
Voraussetzung (auch Beleuchtbarkeit innen mit weißem oder gelbem Licht, Aufschrift “Taxi”, Anbringung am Dach); deshalb ergibt ein
großes Schild `none`. Abs 4 nimmt die Fahrten nach § 14 Abs 1a bis 1c GelverkG aus (Eingabe `ausgenommen`, `some true`). Maße in mm. -/
def dachschildNOe (ausgenommen : Bool) (breiteMm hoeheMm : Nat) : Option Bool :=
  if ausgenommen then some true else if 180 ≤ breiteMm && 100 ≤ hoeheMm then none else some false

theorem dachschild_grenze_noe :
    dachschildNOe false 180 100 = none ∧ dachschildNOe false 180 99 = some false ∧
      dachschildNOe false 179 100 = some false ∧ dachschildNOe true 0 0 = some true := by
  decide

/-- § 12 Abs 4: Fahrpreisanzeiger ist in einem Tarifgebiet einzubauen und zu verwenden, ausgenommen Taxis, die ausschließlich für Fahrten nach § 14 Abs 1a bis 1c GelverkG verwendet werden, und Fälle, in denen die Tarifordnung diese Ausnahme vorsieht; `ausschliesslichAusgenommen` fasst beide Fälle als Eingabe zusammen. In Niederösterreich gibt es keine Einwohnerschwelle. -/
def fahrpreisanzeigerNOe (tarifgebiet ausschliesslichAusgenommen : Bool) : Bool :=
  tarifgebiet && !ausschliesslichAusgenommen

theorem fahrpreisanzeiger_beispiel :
    fahrpreisanzeigerNOe true false = true ∧ fahrpreisanzeigerNOe true true = false ∧
      fahrpreisanzeigerNOe false false = false := by
  decide

/-! ## Beförderungspflicht (§ 14 Abs 1) -/

/-- § 14 Abs 1: Beförderungspflicht in der Standortgemeinde sowie in einem Tarifgebiet, wenn der Kunde in ein dort auf einem
Standplatz bereitgehaltenes Taxi einsteigen will (`amStandplatz`), außer ein Ausschließungsgrund nach § 6 liegt vor. In der
Standortgemeinde ohne Einsteigen am Standplatz `offen` (Lesart 6). In der Fassung vom 1. März 2022 (`stichtag`), davor `none`. -/
def befoerderungspflichtNOe (stichtag : Datum) (inStandortgemeinde tarifgebiet amStandplatz ausschliessungNach6 : Bool) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2022, 3, 1⟩ then none
  else some <|
    if ausschliessungNach6 then .nein
    else if inStandortgemeinde then (if amStandplatz then .ja else .offen)
    else Wertung.ofBool (tarifgebiet && amStandplatz)

theorem befoerderungspflicht_stichtag :
    befoerderungspflichtNOe ⟨2022, 2, 28⟩ true false true false = none ∧
      befoerderungspflichtNOe ⟨2022, 3, 1⟩ true false true false = some .ja ∧
      befoerderungspflichtNOe ⟨2026, 12, 27⟩ false true true true = some .nein := by
  decide

/-- Außerhalb der Standortgemeinde: mit Standplatz im Tarifgebiet besteht die Pflicht, sonst nicht. -/
theorem befoerderungspflicht_tarifgebiet :
    befoerderungspflichtNOe ⟨2026, 12, 27⟩ false true true false = some .ja ∧
      befoerderungspflichtNOe ⟨2026, 12, 27⟩ false true false false = some .nein ∧
      befoerderungspflichtNOe ⟨2026, 12, 27⟩ false false true false = some .nein := by
  decide

/-- In der Standortgemeinde: am Standplatz ja, beim Anruf offen (Lesart 6), mit Ausschließungsgrund nein. -/
theorem befoerderungspflicht_anruf_offen :
    befoerderungspflichtNOe ⟨2026, 12, 27⟩ true false false false = some .offen ∧
      befoerderungspflichtNOe ⟨2026, 12, 27⟩ true false true false = some .ja ∧
      befoerderungspflichtNOe ⟨2026, 12, 27⟩ true false false true = some .nein := by
  decide

/-- § 6 Abs 2: Tiere, die nicht in Behältnissen sicher verwahrt sind oder den Verkehr oder Betrieb gefährden oder behindern oder das Fahrzeug beschmutzen oder beschädigen können (in der Eingabe zusammengefasst), dürfen ausgeschlossen werden; für Hunde besteht Beförderungspflicht, wenn die Person auf einen Assistenzhund angewiesen ist. -/
def tierAusschliessbar (nichtSicherVerwahrtOderGefaehrdend assistenzhundAngewiesen : Bool) : Bool :=
  nichtSicherVerwahrtOderGefaehrdend && !assistenzhundAngewiesen

theorem tier_beispiel :
    tierAusschliessbar true false = true ∧ tierAusschliessbar true true = false := by
  decide

/-! ## Standplatz, Halten und Parken (§ 15, § 18) -/

/-- § 15 Abs 1 und 2, wo Standplätze vorgesehen sind: außerhalb eines Standplatzes darf nicht aufgefahren werden (`some false`), bei Großveranstaltungen schon (`some true`, Abs 2). Auf dem Standplatz selbst, ohne vorgesehene Standplätze oder bei besonderen straßenpolizeilichen Anordnungen (Abs 1) entscheidet die Funktion nichts (`none`). -/
def auffahrenNOe (standplatzVorgesehen besondereAnordnung grossveranstaltung aufStandplatz : Bool) : Option Bool :=
  if !standplatzVorgesehen || besondereAnordnung || aufStandplatz then none else some grossveranstaltung

theorem auffahren_schweigt :
    auffahrenNOe false false false false = none ∧ auffahrenNOe true false false false = some false ∧
      auffahrenNOe true false true false = some true ∧ auffahrenNOe true true false false = none ∧ auffahrenNOe true false false true = none := by
  decide

/-- § 18 Abs 1: außerhalb der Standplätze darf ein Taxi halten oder parken, wenn der Fahrpreisanzeiger eingeschaltet ist, das Taxi als besetzt oder bestellt gekennzeichnet ist oder eine Tafel ‚außer Dienst‘ trägt. „Wenn“ nennt hinreichende Fälle; sonst schweigt die Vorschrift. `some true` heißt nur: nach § 18 Abs 1 erlaubt. Die straßenpolizeilichen Vorschriften (etwa Halte- und Parkverbote der StVO) und § 18 Abs 3 bleiben unberührt. -/
def haltenNOe (fahrpreisanzeigerEin besetztOderBestellt ausserDienstTafel : Bool) : Option Bool :=
  if fahrpreisanzeigerEin || besetztOderBestellt || ausserDienstTafel then some true else none

theorem halten_schweigt :
    haltenNOe false false false = none ∧ haltenNOe false false true = some true := by
  decide

/-- § 18 Abs 2: ein Taxi, das außer Dienst oder besetzt ist, darf nicht auf Standplätze auffahren (`some false`); sonst sagt der Satz nichts (`none`). -/
def aufStandplatzZulaessig (ausserDienst besetzt : Bool) : Option Bool :=
  if ausserDienst || besetzt then some false else none

theorem auffahren_verbot :
    aufStandplatzZulaessig true false = some false ∧ aufStandplatzZulaessig false true = some false ∧
      aufStandplatzZulaessig false false = none := by
  decide

end AustrianLawLean.TaxiNOe.Betrieb
