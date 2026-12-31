import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Taxi- und Gästewagen-Betriebsordnung: Fahrzeug, Dachschild, Fahrpreisanzeiger, Standplatz und Beförderungspflicht (§§ 8, 15, 16, 21, 24, 26, 27, 32 bis 35, 37, 43)

**Landesrecht (Salzburg).** Salzburger Taxi- und Gästewagen-Betriebsordnung, Verordnung des Landeshauptmannes von Salzburg vom 14. April 1994 (aufgrund § 13 Abs 2 bis 4 GelverkG 1996), LGBl. Nr. 56/1994, zuletzt geändert durch LGBl. Nr. 13/2023, Gesetzesnummer 10000848. Fassung: RIS, Landesrecht Salzburg, Stand 27. Dezember 2026, CC BY 4.0. Die Betriebsordnung 1994 (BGBl. Nr. 951/1993) gilt für das Taxi-Gewerbe nur mit den Anforderungen an die Lenker (§ 1 Abs 1); Fahrzeug und Betrieb regelt das Land. Dokumentnummern: § 8 `LSB40021111`, § 15 `LSB40027035`, § 16 `LSB12009455`, § 21 `LSB40027038`, § 24 `LSB40027040`, § 26 `LSB40027042`, § 27 `LSB40027043`, § 32 `LSB40027044`, § 33 `LSB40027045`, § 34 `LSB40027046`, § 35 `LSB40027047`, § 37 `LSB40027049`, § 43 `LSB40009839`.

Zitate (wörtlich):
* **§ 15 Abs 1:** „Anstelle zweier Türen genügt eine Schiebetüre an der rechten Fahrzeugseite.“ Der Satz davor verlangt „mindestens vier Türen“.
* **§ 15 Abs 2 lit a bis d:** „Außenlänge (größte Länge): 4200 mm“, „Außenbreite (größte Breite): 1560 mm“, „Außenhöhe (größte Höhe): 1300 mm“, „Kofferrauminhalt: 400 l bzw im Bedarfsfall jederzeit auf mindestens 400 l erweiterbar“.
* **§ 15 Abs 3:** „Für die im Abs. 2 angeführten Maße sind ausschließlich die im Typenschein angegebenen Maße beachtlich.“
* **§ 16 Abs 1:** „Der Abstand der Sitze - gemessen von der Oberkante der vorderen zur Oberkante der hinteren Sitzlehne - muß mindestens 600 mm betragen“
* **§ 21 Abs 1:** „Taxifahrzeuge müssen durch ein gut sichtbares gelbschwarzes Dachschild (mind 180 x 100 mm) gekennzeichnet sein“; „Die verpflichtende Kennzeichnung mit einem TAXI-Dachschild gilt nicht für Fahrzeuge, mit denen ausschließlich Fahrten gemäß § 14 Abs 1a oder b GelverkG 1996 angeboten und/oder durchgeführt werden.“
* **§ 24 Abs 1:** „Taxifahrzeuge sind mit einem beleuchtbaren und nach den Bestimmungen des Maß- und Eichgesetzes geeichten Fahrpreisanzeiger auszustatten, wenn für die Gemeinde des Standorts der Taxikonzession ein verbindlicher Taxitarif (§ 14 Abs 1 GelverkG 1996) festgelegt ist“
* **§ 24 Abs 2:** „Die Anbringung eines Fahrpreisanzeigers in Taxifahrzeugen ist unzulässig, wenn für die Gemeinde des Standorts der Konzession für das Personenbeförderungsgewerbe mit Pkw – Taxi kein verbindlicher Tarif (§ 14 Abs. 1 GelVerkG) festgelegt ist.“
* **§ 26 Abs 1 lit a:** „Das Auffahren und Bereithalten von Taxifahrzeugen ist zulässig: a) nur innerhalb der Gemeinde des Standortes der Konzession für das Personenbeförderungsgewerbe mit Pkw – Taxi“
* **§ 26 Abs 2:** „Außerhalb der Standortgemeinde dürfen Fahrgäste nur aufgenommen werden, wenn der Fahrtauftrag innerhalb der Standortgemeinde entgegengenommen wurde.“
* **§ 27:** „Für das Personenbeförderungsgewerbe mit Pkw – Taxi besteht Beförderungspflicht a) innerhalb des Gebiets der Standortgemeinde und b) innerhalb des Tarifgebiets, für das durch Verordnung verbindliche Tarife festgelegt sind, wenn nicht ein Ausschließungsgrund nach den §§ 7, 8 Abs. 1 und 2, 9 oder 28 vorliegt.“
* **§ 34 Abs 1:** „In Gemeinden, in denen Standplätze für das Personenbeförderungsgewerbe mit Pkw – Taxi festgelegt sind (§ 96 Abs. 4 StVO 1960) dürfen Taxifahrzeuge nur auf diesen Plätzen auffahren“
* **§ 35 Abs 1:** „Das Halten oder Parken von Taxifahrzeugen auf öffentlichen Verkehrsflächen außerhalb der Standplätze (§ 34 Abs. 1) ist unbeschadet der straßenpolizeilichen Vorschriften und des § 34 Abs. 2 gestattet, wenn“
* **§ 37 Abs 1:** „Die Standplätze dürfen nach Maßgabe des § 26 nur mit gemäß § 21 Abs 1 bis 3 gekennzeichneten Taxifahrzeugen und, wenn für die Gemeinde ein verbindlicher Taxitarif verordnet ist, nur mit Fahrzeugen bezogen werden, die mit einem Fahrpreisanzeiger ausgestattet sind.“
* **§ 27:** „Eine Beförderungspflicht besteht weiter nicht, wenn im Einzelfall durch die Erfüllung eines Auftrages gegen eine sonstige Rechtsvorschrift verstoßen würde.“
* **§ 32 Abs 1:** „daß er auf eine Geldnote von 50 €, die ihm zur Bezahlung des Fahrpreises übergeben wird, herausgeben kann.“
* **§ 33 Abs 1:** „Mit Taxifahrzeugen, deren Fahrpreisanzeiger nicht ordnungsgemäß funktionsfähig sind, dürfen Fahrtaufträge nicht übernommen und Standplätze nicht bezogen werden.“
* **§ 43 Abs 2:** „Übertretungen von Bestimmungen, die zu einem Ausschluß von der Beförderung geführt haben, gelten nicht als Übertretung im Sinne des Abs. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 44 Abs 1: Die Verordnung trat am 1. Mai 1994 in Kraft. Die Fassungen der hier modellierten Bestimmungen: § 15 Abs 1, 2 und 4, § 21 Abs 1, § 24 Abs 1 und 2, § 26 Abs 1 und 1a, § 34 Abs 1, § 35 Abs 1, § 37 Abs 1 nach LGBl. Nr. 13/2023 seit 1. April 2023 (§ 44 Abs 17); § 8 nach LGBl. Nr. 51/2018 seit 24. Mai 2018 (§ 44 Abs 14); § 27 zuletzt nach LGBl. Nr. 13/2023 seit 1. April 2023 (§ 44 Abs 17), davor nach LGBl. Nr. 16/2006 (§ 44 Abs 10); § 33 Abs 1 und § 43 Abs 2 sind im Änderungsverzeichnis des § 44 nicht genannt. Vor diesen Daten geltende Fassungen sind nicht modelliert. Die Übergangsregeln § 15 Abs 4 (Mietwagen vor dem 1. Jänner 2021, beim bisherigen Zulassungsinhaber bis zur Abmeldung) und § 44 (Bestandsfahrzeuge beim Inkrafttreten und bei der Novelle LGBl. Nr. 16/2006) sowie die Ausnahme des Landeshauptmanns von § 15 Abs 2 (§ 42) sind nicht modelliert: `tuerenSbg` und `masseSbg` gelten im Modell für Fahrzeuge ohne Bestandsschutz und ohne Ausnahme.

## Rechtsprechung

Abgefragt: Lvwg-Entscheidungstexte zu ‚Taxi Salzburg Betriebsordnung‘ (drei Treffer: Salzburg 2017 und 2018 zu GelverkG § 5 Abs 3 Z 3 und zur alten BetriebsO 1955, Wien 2022 zum GSpG). Vwgh-Entscheidungstexte zu „Taxi Standplatz“ (Trefferliste überflogen, nicht vollständig gelesen) und Vfgh-Rechtssätze zu „Taxi“ (Wien, Wr. LandesbetriebsO). Zu den modellierten §§ 8, 15, 21, 24, 26, 27, 33 bis 35, 37 und 43 keine Entscheidung gefunden.

## Befunde

Die Befunde geben Wortlaut und Lesarten mit Beispielen wieder; sie sind keine Folgerungen über die Definitionen hinaus.

* **Eine Übertretung, die zum Ausschluss geführt hat, ist keine Übertretung nach § 43 Abs 1 (`ausschluss_keine_uebertretung`):** § 43 Abs 2 nimmt die Bestimmungen aus, deren Verletzung zum Ausschluss von der Beförderung geführt hat. Die Funktion bildet nur diesen Satz ab, nicht die Strafbemessung.
* **Ohne verbindlichen Tarif am Standort darf kein Fahrpreisanzeiger eingebaut sein (`fahrpreisanzeiger_schweigt`):** Für Gemeinden ohne verbindlichen Tarif verbietet § 24 Abs 2 den Einbau, mit verbindlichem Tarif verlangt Abs 1 ihn. Liegt bei verbindlichem Tarif eine Ausnahme nach § 14 Abs 1a oder 1b GelverkG vor, sagt die Verordnung nichts (`none`).
* **Aufgefahren wird nur in der Standortgemeinde (`auffahren_sbg_standort`):** § 26 Abs 1 lit a beschränkt Auffahren und Bereithalten auf die Gemeinde des Standorts. Nach unserer Lesart gilt das auch bei Großveranstaltungen, an Flughäfen und Bahnhöfen.
* **Maßgeblich sind allein die Maße des Typenscheins (`masse_grenze`):** Nach § 15 Abs 3 genügen 4200 mm Länge, 4199 mm nicht.

**Lesarten (Annahmen):** (1) Die Schiebetür des § 15 Abs 1 zählt als zwei Türen, wie in Oberösterreich und Niederösterreich. (2) „Taxi ... auf diesen Plätzen“ bezieht die Standplatzpflicht nur auf Gemeinden mit festgelegten Standplätzen; wo keine festgelegt sind, schweigt § 34 (`none`). (3) Die drei Fälle des § 35 Abs 1 (nicht erkennbar, besetzt oder bestellt, außer Dienst) sind hinreichende Gründe, keine ausschließlichen.

## Nicht modelliert

Einige der hier genannten Bestimmungen sind inzwischen in `AustrianLawLean.TaxiSbg.Fahrdienst` modelliert.

§ 2 (Ausstattung, Sauberkeit, Heizung und Klimaanlage, Euro 5 und 6 mit den Übergangsregeln in § 2 Abs 6 bis 9 und § 44 Abs 16, bargeldlose Zahlung in § 2 Abs 10), § 3 bis § 7 (Rauchverbot, Abdruck der Verordnung, Verhalten, Fahrgastpflichten), § 9 bis § 13 (Tiere, Krankentransporte, Schülertransporte), § 14 (Überprüfung nach § 56 KFG und jährliche Begutachtung nach Abs 3; die Fristen sind nicht als Eingabe modelliert), § 17 bis 20 (Innenbeleuchtung, Verständigung, Gepäckplatz von 75 kg, Alarmsystem der Funkzentrale), § 22 (Kennzeichnungen des Standorts und der Tarifsätze), § 23 (Verbandszeug), § 25 (Freizeitkleidung), § 28 bis 32 (Gründe der Weigerung, Fahrtstrecke, Beleg nach § 32 Abs 2, Auskünfte), § 33 Abs 2 bis 6 (Ablesbarkeit, Einschalten, Bestelldauer), § 36 (Umherfahren, Ankündigungen), § 37 Abs 2 bis 4 und § 38 bis 39 (Standplatzreihung, Fahrbereitschaft), § 41 bis 42 (Gästewagen, Ausnahmen), § 43a bis 43b (Verweisungen, Notifikation).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 15, 16, 21, 24, 26, 27, 32 bis 35, 37, 43 Sbg. Taxi-BO: Maße und Türen, Dachschild, Fahrpreisanzeiger, Standplatz, Beförderungspflicht, Strafbarkeit | `masse_grenze`, `fahrpreisanzeiger_schweigt`, `ausschluss_keine_uebertretung`

namespace AustrianLawLean.TaxiSbg.Betrieb

open AustrianLawLean.Grundlagen (Datum)

/-! ## Fassung (Stichtag) -/

/-- Eigenständiger Hinweis; keine andere Funktion dieser Datei liest ihn. Die wichtigsten modellierten Regeln (§ 15 Abs 1, 2, § 21 Abs 1, § 24, § 26 Abs 1 und 1a, § 34 Abs 1, § 35 Abs 1, § 37 Abs 1) stammen aus der Fassung LGBl. Nr. 13/2023 seit 1. April 2023 (§ 44 Abs 17). Vor diesem Stichtag ergibt die Funktion `none`. -/
def fassungGiltAm (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 4, 1⟩ then none else some true

theorem fassung_stichtag_sbg :
    fassungGiltAm ⟨2023, 3, 31⟩ = none ∧ fassungGiltAm ⟨2023, 4, 1⟩ = some true := by
  decide

/-! ## Türen und Maße (§ 15 Abs 1 bis 3, § 16 Abs 1) -/

/-- § 15 Abs 1: mindestens vier Türen; anstelle zweier Türen genügt eine Schiebetür an der rechten Fahrzeugseite (Lesart: sie zählt als zwei Türen). `uebrigeTueren` sind alle anderen Türen; eine Schiebetür an der linken Seite zählt dort als eine. -/
def tuerenSbg (uebrigeTueren : Nat) (schiebetuerRechts : Bool) : Bool :=
  4 ≤ uebrigeTueren + (if schiebetuerRechts then 2 else 0)

theorem tuerenSbg_grenze :
    tuerenSbg 2 true = true ∧ tuerenSbg 1 true = false ∧ tuerenSbg 3 false = false := by
  decide

/-- § 15 Abs 2: Außenlänge mindestens 4200 mm, Außenbreite mindestens 1560 mm, Außenhöhe mindestens 1300 mm, Kofferraum mindestens 400 l (oder jederzeit erweiterbar), mindestens fünf Sitzplätze einschließlich Lenker (Lesart: die Sitzbedingung gilt nur für den erweiterbaren Kofferraum). Nach Abs 3 gelten nur die Maße des Typenscheins (Eingaben). -/
def masseSbg (laengeMm breiteMm hoeheMm kofferraumLiter sitzplaetze : Nat) (erweiterbar : Bool) : Bool :=
  4200 ≤ laengeMm && 1560 ≤ breiteMm && 1300 ≤ hoeheMm &&
    (400 ≤ kofferraumLiter || (erweiterbar && 5 ≤ sitzplaetze))

theorem masse_grenze :
    masseSbg 4200 1560 1300 400 4 false = true ∧ masseSbg 4199 1560 1300 400 5 false = false ∧
      masseSbg 4200 1559 1300 400 5 false = false ∧ masseSbg 4200 1560 1299 400 5 false = false ∧ masseSbg 4200 1560 1300 300 4 true = false := by
  decide

/-- § 16 Abs 1: der Abstand der Sitze, gemessen von Lehne zu Lehne, mindestens 600 mm. -/
def sitzabstandGenuegt (mm : Nat) : Bool :=
  600 ≤ mm

theorem sitzabstand_grenze :
    sitzabstandGenuegt 600 = true ∧ sitzabstandGenuegt 599 = false := by
  decide

/-! ## Dachschild (§ 21 Abs 1) -/

/-- § 21 Abs 1: Ein Dachschild unter 180 x 100 mm genügt nicht (`some false`). Die Maße sind nur eine Voraussetzung (auch
gelbschwarz und vorne und hinten nur die Aufschrift „TAXI“, Abs 2 Beleuchtung); deshalb ergibt ein großes Schild `none`. Nicht
verpflichtend für Fahrzeuge, die ausschließlich Fahrten nach § 14 Abs 1a oder 1b GelverkG anbieten oder durchführen (Eingabe
`ausgenommen`, `some true`). -/
def dachschildSbg (ausgenommen : Bool) (breiteMm hoeheMm : Nat) : Option Bool :=
  if ausgenommen then some true else if 180 ≤ breiteMm && 100 ≤ hoeheMm then none else some false

theorem dachschild_sbg_grenze :
    dachschildSbg false 180 100 = none ∧ dachschildSbg false 180 99 = some false ∧
      dachschildSbg false 179 100 = some false ∧ dachschildSbg true 0 0 = some true := by
  decide

/-! ## Fahrpreisanzeiger (§ 24 Abs 1 und 2) -/

/-- § 24 Abs 1 und 2: Pflicht zum Fahrpreisanzeiger bei verbindlichem Tarif am Standort, sofern keine Ausnahme nach § 14 Abs 1a oder 1b GelverkG gilt; Einbau ist unzulässig ohne verbindlichen Tarif (`some false`). Mit Tarif, aber ausgenommenen Fahrten sagt die Verordnung nichts (`none`). -/
def fahrpreisanzeigerSbg (verbindlicherTarif ausnahme : Bool) : Option Bool :=
  if !verbindlicherTarif then some false
  else if ausnahme then none
  else some true

theorem fahrpreisanzeiger_schweigt :
    fahrpreisanzeigerSbg true false = some true ∧ fahrpreisanzeigerSbg false false = some false ∧
      fahrpreisanzeigerSbg true true = none := by
  decide

/-! ## Wechselgeld (§ 32 Abs 1) -/

/-- § 32 Abs 1: Wechselgeld, mit dem auf eine Geldnote von 50 Euro herausgegeben werden kann. Lesart: herauszugeben sind 5000 Cent abzüglich des Fahrpreises (Eingabe, in Cent). -/
def wechselgeldSbg (fahrpreisCent wechselgeldCent : Nat) : Option Bool :=
  if fahrpreisCent ≤ 5000 then some (5000 - fahrpreisCent ≤ wechselgeldCent) else none

theorem wechselgeld_sbg :
    wechselgeldSbg 3000 2000 = some true ∧ wechselgeldSbg 3000 1999 = some false ∧
      wechselgeldSbg 5001 0 = none := by
  decide

/-! ## Beförderungspflicht und Ausschluss (§ 8, § 27, § 33 Abs 1) -/

/-- § 27: Beförderungspflicht innerhalb der Standortgemeinde oder innerhalb eines Tarifgebiets mit verbindlichen Tarifen, sofern kein Ausschließungsgrund nach §§ 7, 8 Abs 1 und 2, 9 oder 28 vorliegt und die Erfüllung nicht gegen eine Rechtsvorschrift verstieße. -/
def befoerderungspflichtSbg (inStandortgemeinde inTarifgebiet ausschliessungsgrund rechtswidrig : Bool) : Bool :=
  (inStandortgemeinde || inTarifgebiet) && !ausschliessungsgrund && !rechtswidrig

theorem befoerderungspflicht_sbg :
    befoerderungspflichtSbg false true false false = true ∧
      befoerderungspflichtSbg true false true false = false ∧
      befoerderungspflichtSbg false false false false = false ∧
      befoerderungspflichtSbg true false false true = false := by
  decide

/-- § 8 Z 1 bis 3: von der Beförderung ausgeschlossen werden können Personen mit Gefährdung, Tiere und gefährdendes Gepäck. Lesart: Z 2 nennt Tiere „insbesondere“ bösartige oder verschmutzte, ausgenommen Assistenzhunde; `tier` ist jedes Tier (auch ein Hund ohne Maulkorb), und ein Assistenzhund ist nicht ausschließbar. Die Befugnis ist keine Pflicht. -/
def ausschliessbarSbg (gefaehrdungPerson tier assistenzhund gefaehrdendesGepaeck : Bool) : Bool :=
  gefaehrdungPerson || (tier && !assistenzhund) || gefaehrdendesGepaeck

theorem ausschliessbar_sbg :
    ausschliessbarSbg false true false false = true ∧
      ausschliessbarSbg false true true false = false := by
  decide

/-- § 33 Abs 1: Mit einem Taxi, dessen Fahrpreisanzeiger nicht funktionsfähig ist, dürfen Fahrtaufträge nicht übernommen und Standplätze nicht bezogen werden (`some false`); sonst sagt der Absatz nichts (`none`). -/
def auftragUebernehmbarSbg (fahrpreisanzeigerGestoert : Bool) : Option Bool :=
  if fahrpreisanzeigerGestoert then some false else none

theorem auftrag_sbg :
    auftragUebernehmbarSbg true = some false ∧ auftragUebernehmbarSbg false = none := by
  decide

/-! ## Ausschluss und Strafbarkeit (§ 43 Abs 2) -/

/-- § 43 Abs 2: eine Übertretung, die zu einem Ausschluss von der Beförderung geführt hat, gilt nicht als Übertretung im Sinne des
Abs 1 (`some false`, ebenso ohne Übertretung). Sonst `none`: Ob die Übertretung nach Abs 1 in Verbindung mit dem GelverkG strafbar
ist, prüft die Funktion nicht. -/
def strafbarSbg (ausschlussVonBefoerderung uebertretung : Bool) : Option Bool :=
  if uebertretung && !ausschlussVonBefoerderung then none else some false

theorem ausschluss_keine_uebertretung :
    strafbarSbg true true = some false ∧ strafbarSbg false true = none ∧ strafbarSbg false false = some false := by
  decide

/-! ## Standplatz und Halten (§ 26 Abs 2, § 34 Abs 1, § 35, § 37 Abs 1) -/

/-- § 26 Abs 2: außerhalb der Standortgemeinde nur, wenn der Fahrtauftrag innerhalb der Standortgemeinde entgegengenommen wurde. „Nur wenn“ ist eine notwendige Bedingung: ohne sie `some false`, mit ihr sagt der Absatz nicht, dass alles Übrige erfüllt ist (`none`). -/
def aufnahmeAusserhalbStandortZulaessig (auftragInStandortEntgegengenommen : Bool) : Option Bool :=
  if auftragInStandortEntgegengenommen then none else some false

theorem aufnahme_ausserhalb :
    aufnahmeAusserhalbStandortZulaessig false = some false ∧
      aufnahmeAusserhalbStandortZulaessig true = none := by
  decide

/-- § 26 Abs 1 lit a und § 34 Abs 1 bis 3: Außerhalb der Gemeinde des Standorts der Konzession ist das Auffahren nicht zulässig (`some false`), auch bei Großveranstaltungen und auf Vorfahrten (Lesart: § 34 Abs 2 und 3 sagen nichts Gegenteiliges). In der Standortgemeinde, wo Standplätze festgelegt sind: außerhalb eines Standplatzes darf nicht aufgefahren werden (`some false`), außer bei Großveranstaltungen (Abs 2) und auf nicht öffentlichen Vorfahrten an Flughäfen und Bahnhöfen mit Erlaubnis des Berechtigten (Abs 3), dort `some true`. Abs 3 gilt für Flächen ohne öffentlichen Verkehr und wird deshalb unabhängig von festgelegten Standplätzen und Anordnungen beantwortet (Lesart). Sonst entscheidet die Funktion auf dem Standplatz selbst, ohne festgelegte Standplätze oder bei besonderen straßenpolizeilichen Anordnungen (Abs 1) nichts (`none`), auch bei Großveranstaltungen. -/
def auffahrenSbg (inStandortgemeinde standplatzFestgelegt besondereAnordnung grossveranstaltung flughafenBahnhofMitErlaubnis
    aufStandplatz : Bool) : Option Bool :=
  if !inStandortgemeinde then some false
  else if flughafenBahnhofMitErlaubnis then some true
  else if !standplatzFestgelegt || besondereAnordnung || aufStandplatz then none
  else some grossveranstaltung

theorem auffahren_sbg_schweigt :
    auffahrenSbg true false false false false false = none ∧ auffahrenSbg true true false false false false = some false ∧
      auffahrenSbg true true false true false false = some true ∧ auffahrenSbg true true false false true false = some true ∧
      auffahrenSbg true true true false false false = none ∧ auffahrenSbg true true true true false false = none ∧
      auffahrenSbg true false true false true false = some true := by
  decide

/-- Außerhalb der Standortgemeinde auch bei Großveranstaltungen und mit Erlaubnis am Flughafen nicht (§ 26 Abs 1 lit a). -/
theorem auffahren_sbg_standort :
    auffahrenSbg false true false true false false = some false ∧ auffahrenSbg false true false false true false = some false ∧
      auffahrenSbg false false false false false false = some false := by
  decide

/-- § 35 Abs 1: Halten oder Parken außerhalb der Standplätze ist gestattet, wenn das Fahrzeug nicht als Taxi erkennbar, als besetzt oder bestellt oder als außer Dienst gekennzeichnet ist. Der Satz nennt hinreichende Fälle; sonst schweigt er (`none`). `some true` heißt nur: nach § 35 Abs 1 erlaubt. Die straßenpolizeilichen Vorschriften (etwa Halte- und Parkverbote der StVO) und § 34 Abs 2 bleiben unberührt. -/
def haltenSbg (nichtErkennbar besetztOderBestellt ausserDienst : Bool) : Option Bool :=
  if nichtErkennbar || besetztOderBestellt || ausserDienst then some true else none

theorem halten_sbg :
    haltenSbg false false false = none ∧ haltenSbg false false true = some true := by
  decide

/-- § 35 Abs 2: außer Dienst oder bestellt beziehungsweise besetzt darf ein Taxi auf Standplätzen nicht abgestellt werden (`some false`); sonst sagt der Absatz nichts (`none`). -/
def abstellenAufStandplatzSbg (ausserDienst besetztOderBestellt : Bool) : Option Bool :=
  if ausserDienst || besetztOderBestellt then some false else none

/-- § 37 Abs 1: auf einem Standplatz nur mit gekennzeichneten Taxis, und bei verbindlichem Tarif nur mit Fahrpreisanzeiger. Fehlt eines: `some false`; sonst `none`, denn § 37 Abs 1 verweist auch auf § 26 und § 33 Abs 1 bleibt daneben. -/
def standplatzBezugSbg (gekennzeichnet verbindlicherTarif fahrpreisanzeiger : Bool) : Option Bool :=
  if !gekennzeichnet || (verbindlicherTarif && !fahrpreisanzeiger) then some false else none

theorem standplatz_sbg :
    standplatzBezugSbg true true false = some false ∧ standplatzBezugSbg true true true = none ∧
      standplatzBezugSbg true false false = none ∧ standplatzBezugSbg false false false = some false ∧
      abstellenAufStandplatzSbg true false = some false ∧ abstellenAufStandplatzSbg false false = none := by
  decide

end AustrianLawLean.TaxiSbg.Betrieb
