import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.TaxiSbg.Betrieb

/-!
# Salzburger Taxi- und Gästewagen-Betriebsordnung: Bestandsschutz, Ausstattung, Begutachtung, Schülertransporte, Fahrdienst

**Landesrecht (Salzburg).** Salzburger Taxi- und Gästewagen-Betriebsordnung, LGBl. Nr. 56/1994, zuletzt geändert durch LGBl.
Nr. 13/2023, Gesetzesnummer 10000848. Fassung: RIS, Landesrecht Salzburg, gelesen am 27. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 2 `LSB40027033`, § 3 `LSB40021110`, § 11 `LSB40011924`, § 12 `LSB40011925`, § 14 `LSB40027034`, § 15
`LSB40027035`, § 19 `LSB40027036`, § 29 `LSB40021113`, § 30 `LSB12009469`, § 32 `LSB40027044`, § 33 `LSB40027045`, § 36
`LSB40027048`, § 37 `LSB40027049`, § 41 `LSB40027052`, § 44 `LSB40027056`.

Keine Rechtsauskunft. Siehe README.

Zitate (wörtlich):
* **§ 2 Abs 5:** „Die Kraftfahrzeuge müssen mindestens der Emissionsnorm Euro 6“
* **§ 2 Abs 6 Schluss:** „Die Änderung der Verwendungsbestimmung eines Fahrzeuges gemäß § 12 Abs 2 der Zulassungsstellenverordnung bei Fahrzeugen gemäß Z 1 und 2 gilt nicht als Abmeldung oder Aufhebung der Zulassung.“
* **§ 2 Abs 8:** „Die Bestimmungen der Abs 5 bis 7 gelten nicht für Elektrofahrzeuge, Hybridfahrzeuge und mit Erdgas betriebene Fahrzeuge.“
* **§ 2 Abs 10:** „Alle im Personenbeförderungsgewerbe mit PKW – Taxi eingesetzten Fahrzeuge müssen über funktionierende Einrichtungen zur bargeldlosen Bezahlung mittels Kredit-, Debit- oder Bankomatkarte verfügen.“
* **§ 3:** „Das Rauchen, der Konsum von Suchtgift sowie der Konsum von Speisen und Getränken in Fahrzeugen ist verboten.“
* **§ 14 Abs 1:** „dürfen nur Kraftfahrzeuge verwendet werden, deren Einzelgenehmigung, Überprüfung gemäß § 56 KFG 1967 oder Begutachtung gemäß § 57a KFG 1967 nicht länger als ein Jahr zurückliegt.“
* **§ 14 Abs 3:** „dessen erstmalige Zulassung zum Verkehr länger als vier Jahre zurück liegt“
* **§ 19 Abs 1:** „Für die Mitnahme von mindestens 75 kg üblichen Reisegepäcks muß ein geeigneter Platz vorhanden sein.“
* **§ 44 Abs 3:** „finden die Bestimmungen der §§ 15, 16 und 19 keine Anwendung.“
* **§ 44 Abs 10:** „§ 15 Abs 2 lit d findet auf Kraftfahrzeuge, die bereits im Zeitpunkt des Inkrafttretens der Verordnung LGBl Nr 16/2006 zur gewerblichen Personenbeförderung (§ 3 Abs 1 GelVerkG) eingesetzt werden, keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 44: § 2 Abs 4 bis 9 (Klimaanlage, Euro 6, Bestand) in der Fassung LGBl. Nr. 30/2019 seit 1. Juli 2019 (Abs 16); § 2 Abs 6 und 10,
§ 14 Abs 1, 3 und 4, § 15 Abs 4, § 19, § 26 und § 37 Abs 1 in der Fassung LGBl. Nr. 13/2023 seit 1. April 2023 (Abs 17). Die
Funktionen mit Stichtag geben für frühere Tage `none`; frühere Fassungen sind nicht modelliert.

## Rechtsprechung

Am 28. Dezember 2026 im RIS nach Stichworten gesucht (VwGH: Taxi mit Assistenzhund, Rauchverbot, Euro 6 Betriebsordnung, Begutachtung;
LVwG: dieselben, Klimaanlage und Schülertransport; VfGH: Taxi Betriebsordnung). Die zwei gelesenen Entscheidungen (VfGH E 2597/2025, VwGH Ra 2026/03/0051) betreffen die Wiener bzw. bundesweite Betriebsordnung. Die Trefferlisten
nennen zu Salzburg unter anderem LVwG-2/96/6-2015 (Rauchen im Taxi), nicht gelesen. Die übrigen Treffer sind ebenfalls nicht gelesen.
Die Abfragen zum Kern der Verordnung stehen in `AustrianLawLean.TaxiSbg.Betrieb`.

## Befunde

* **Auch der Altbestand braucht heute eine Klimaanlage (`klima_auch_bestand`):** § 2 Abs 6 nimmt Bestandsfahrzeuge von
  der Klimaanlage aus, Abs 7 verlangt sie ab 1. Juli 2021 doch (das Modell prüft erst ab 1. April 2023). Für Elektro-, Hybrid- und Erdgasfahrzeuge gilt Abs 6 nach Abs 8
  („Abs 5 bis 7 gelten nicht“) gar nicht, sie haben also keine Befreiung von Abs 4. Offen bleibt nur die Ausnahme nach Abs 9.
* **Alte Mietwagen müssen die Mindestmaße und den Gepäckplatz nicht erfüllen (`mietwagen_2020`):** § 15 Abs 4 und § 19 Abs 2
  gelten bei bisherigem Zulassungsinhaber bis zur ersten Abmeldung oder Aufhebung; `AustrianLawLean.TaxiSbg.Betrieb.masseSbg`
  und `tuerenSbg` sagen das für Fahrzeuge ohne Bestandsschutz.

**Lesarten (Annahmen):** (1) „nicht länger als ein Jahr zurückliegt“ wird bis einschließlich des Jahrestags gerechnet (29. Februar:
28. Februar des Folgejahres); ein Zeitablauf, keine Handlungsfrist, daher ohne Verschiebung. (2) „länger als vier Jahre“ beginnt am
Tag nach dem vierten Jahrestag der Erstzulassung. (3) Für § 2 Abs 6 Z 2 zählt, ob die Bestellung oder der Vertrag am 1. Juli 2019 schon
vorlag (Eingabe).

## Nicht modelliert

§ 2 Abs 2 und 3 (Zustand, Sauberkeit: Wertungen), § 11 Abs 2 (Einschalten der Blinkanlage), § 13 (Rauchverbot bei Schülertransporten,
schon von § 3 erfasst), § 33 Abs 2, 3 und 5, die Bestätigung der Interessenvertretung nach § 2 Abs 5 Satz 2, § 14 Abs 2 und 4,
§ 15 Abs 3, § 44 Abs 1 bis 2 und 4 bis 9, 11 bis 15, § 4 bis § 7, § 9 (Tiere auf Sitzplätzen) und § 10 (Verhalten, Fundsachen, Krankentransport), § 17,
§ 18, § 20, § 22, § 23, § 25 (Kleidung), § 31, § 38 und § 39, § 41 Abs 1, § 43a und 43b.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 11, 12, 14, 15, 19, 29, 30, 32, 33, 36, 37, 41, 44 Sbg. Taxi-BO: Bestandsschutz, Euro-Norm, Begutachtung, Schülertransport, Fahrdienst | `klima_auch_bestand`, `mietwagen_2020`, `begutachtung_ein_jahr`

namespace AustrianLawLean.TaxiSbg.Fahrdienst

open AustrianLawLean.Grundlagen (Datum)

/-! ## Klimaanlage, Euro-Norm und Bestandsschutz (§ 2 Abs 4 bis 9) -/

/-- Ein Fahrzeug, soweit § 2 Abs 6 bis 8 danach fragen. `bestandsfahrzeug`: vor dem 1. Juli 2019 als Taxi, Mietwagen oder Gästewagen
zugelassen (Z 1) oder an diesem Tag schon verbindlich bestellt, gekauft oder geleast (Z 2). `seitherAbgemeldet`: seit dem 1. Juli 2019
erstmals abgemeldet oder die Zulassung aufgehoben (eine bloße Änderung der Verwendungsbestimmung zählt nicht).
`alternativAntrieb`: Elektro-, Hybrid- oder Erdgasfahrzeug. -/
structure Fahrzeug where
  bestandsfahrzeug : Bool
  seitherAbgemeldet : Bool
  alternativAntrieb : Bool

/-- § 2 Abs 6: der Bestandsschutz gilt, bis das Fahrzeug erstmals abgemeldet oder die Zulassung aufgehoben wird. -/
def bestandsschutz (f : Fahrzeug) : Bool :=
  f.bestandsfahrzeug && !f.seitherAbgemeldet

/-- § 2 Abs 4 und 6 bis 9: Muss das Fahrzeug am Stichtag eine funktionsfähige Heizung und Klimaanlage haben? Abs 4 verlangt sie;
die Befreiung des Abs 6 für Bestandsfahrzeuge endet für Verbrennungsfahrzeuge mit Abs 7 (1. Juli 2021) und gilt für Elektro-,
Hybrid- und Erdgasfahrzeuge nach Abs 8 nicht. Es bleibt die Ausnahme des Landeshauptmanns nach Abs 9 (`ausnahmeLH`). Vor dem
1. April 2023 ist die Regel nicht modelliert (`none`). -/
def klimaanlagePflicht (stichtag : Datum) (ausnahmeLH : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 4, 1⟩ then none else some (!ausnahmeLH)

/-- § 2 Abs 5 bis 9: die Mindest-Emissionsklasse (6, 5 oder 0 für keine Vorgabe). Vor dem 1. April 2023 `none`. Die Ausnahme des
Landeshauptmanns (Abs 9) hebt die Vorgabe auf. -/
def mindestEuro (stichtag : Datum) (f : Fahrzeug) (ausnahmeLH : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 4, 1⟩ then none
  else if f.alternativAntrieb || ausnahmeLH then some 0
  else if bestandsschutz f then some 5
  else some 6

theorem klima_auch_bestand :
    klimaanlagePflicht ⟨2023, 4, 1⟩ false = some true ∧ klimaanlagePflicht ⟨2026, 12, 27⟩ true = some false ∧
      klimaanlagePflicht ⟨2023, 3, 31⟩ false = none := by
  decide

theorem euro_bestand :
    mindestEuro ⟨2023, 4, 1⟩ ⟨true, false, false⟩ false = some 5 ∧ mindestEuro ⟨2023, 3, 31⟩ ⟨true, false, false⟩ false = none ∧
      mindestEuro ⟨2026, 12, 27⟩ ⟨true, true, false⟩ false = some 6 ∧ mindestEuro ⟨2026, 12, 27⟩ ⟨false, false, false⟩ false = some 6 ∧
      mindestEuro ⟨2026, 12, 27⟩ ⟨false, false, true⟩ false = some 0 ∧ mindestEuro ⟨2026, 12, 27⟩ ⟨false, false, false⟩ true = some 0 := by
  decide

/-- Wer einmal abgemeldet wurde, braucht wieder Euro 6 (ohne alternativen Antrieb und Ausnahme, für jeden Stichtag seit dem
1. April 2023). -/
theorem abgemeldet_euro6 (stichtag : Datum) (h : Datum.lt stichtag ⟨2023, 4, 1⟩ = false) (b : Bool) :
    mindestEuro stichtag ⟨b, true, false⟩ false = some 6 := by
  cases b <;> simp [mindestEuro, bestandsschutz, h]

example : mindestEuro ⟨2024, 1, 1⟩ ⟨true, true, false⟩ false = some 6 :=
  abgemeldet_euro6 ⟨2024, 1, 1⟩ (by decide) true

/-! ## Bargeldlose Zahlung (§ 2 Abs 10) -/

/-- § 2 Abs 10: funktionierende Einrichtung zur bargeldlosen Zahlung; ausgenommen sind Fahrzeuge, die ausschließlich der
Schülerbeförderung oder Fahrten auf ärztliche Transportanweisung dienen. -/
def bargeldlosPflicht (nurSchuelerOderTransportanweisung : Bool) : Bool :=
  !nurSchuelerOderTransportanweisung

theorem bargeldlos_ausnahme : bargeldlosPflicht true = false ∧ bargeldlosPflicht false = true := by
  decide

/-! ## Rauchen, Essen, Trinken (§ 3) -/

/-- Was § 3 in Fahrzeugen nennt. -/
inductive Konsum where
  | rauchen
  | suchtgift
  | speisen
  | getraenke
  | telefonieren

/-- § 3: verboten sind Rauchen, Konsum von Suchtgift, Speisen und Getränken (`some false`); zu anderem schweigt § 3 (`none`). -/
def konsumErlaubtSbg : Konsum → Option Bool
  | .rauchen | .suchtgift | .speisen | .getraenke => some false
  | .telefonieren => none

theorem konsum_sbg :
    konsumErlaubtSbg .speisen = some false ∧ konsumErlaubtSbg .getraenke = some false ∧
      konsumErlaubtSbg .rauchen = some false ∧ konsumErlaubtSbg .suchtgift = some false ∧
      konsumErlaubtSbg .telefonieren = none := by
  decide

/-! ## Schülertransporte (§§ 11 und 12) -/

/-- § 11 Abs 1: Für Schülertransporte mit Fahrzeugen bis neun Sitzplätze nur solche mit Alarmblinkanlage und mindestens zwei von
hinten sichtbaren gelbroten Warnleuchten. Für größere Fahrzeuge sagt § 11 nichts (`none`); Fehlen der Ausrüstung: `some false`. -/
def schuelerFahrzeugSbg (sitzplaetze warnleuchtenHinten : Nat) (alarmblinkanlage : Bool) : Option Bool :=
  if 9 < sitzplaetze then none else some (alarmblinkanlage && 2 ≤ warnleuchtenHinten)

theorem schueler_fahrzeug_sbg :
    schuelerFahrzeugSbg 9 2 true = some true ∧ schuelerFahrzeugSbg 9 1 true = some false ∧
      schuelerFahrzeugSbg 9 2 false = some false ∧ schuelerFahrzeugSbg 10 0 false = none := by
  decide

/-- § 12: Die Tafel muss hinten am Fahrzeug angebracht sein, quadratisch, 400 mm Seitenlänge, mit 30 mm breiter schwarzer Umrandung
und der Kinderdarstellung von 200 mm Höhe. `some false` bei anderen Maßen; die Farbe, das Material und die Rückstrahlung sind nicht
geprüft, deshalb sonst `none`. Die Maße sind als genaue Werte gelesen. -/
def schuelertafelMasseSbg (seiteMm randMm bildMm : Nat) : Option Bool :=
  if seiteMm = 400 ∧ randMm = 30 ∧ bildMm = 200 then none else some false

theorem schuelertafel_sbg :
    schuelertafelMasseSbg 400 30 200 = none ∧ schuelertafelMasseSbg 399 30 200 = some false ∧
      schuelertafelMasseSbg 400 29 200 = some false ∧ schuelertafelMasseSbg 400 30 199 = some false := by
  decide

/-- § 12: Die Tafel ist bei anderen als Schülertransporten abzudecken oder zu entfernen, außer bei Leerfahrten. `some true`: sie muss
abgedeckt oder entfernt sein; `some false`: die Ausnahme greift oder es ist ein Schülertransport. -/
def tafelAbdecken (schuelertransport leerfahrt : Bool) : Bool :=
  !schuelertransport && !leerfahrt

theorem tafel_abdecken :
    tafelAbdecken false false = true ∧ tafelAbdecken false true = false ∧ tafelAbdecken true false = false := by
  decide

/-! ## Begutachtung (§ 14 Abs 1 und 3) -/

/-- § 14 Abs 1: Die letzte Einzelgenehmigung, Überprüfung oder Begutachtung darf am Stichtag nicht länger als ein Jahr zurückliegen
(bis einschließlich Jahrestag). `true` betrifft nur diese Voraussetzung, nicht die übrige Verwendbarkeit. Vor dem 1. April 2023 `none`. -/
def pruefungAktuellSbg (stichtag letztePruefung : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 4, 1⟩ then none
  else some (Datum.le stichtag (letztePruefung.plusJahre 1))

theorem begutachtung_ein_jahr :
    pruefungAktuellSbg ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ = some true ∧ pruefungAktuellSbg ⟨2026, 3, 2⟩ ⟨2025, 3, 1⟩ = some false ∧
      pruefungAktuellSbg ⟨2025, 2, 28⟩ ⟨2024, 2, 29⟩ = some true ∧ pruefungAktuellSbg ⟨2025, 3, 1⟩ ⟨2024, 2, 29⟩ = some false ∧
      pruefungAktuellSbg ⟨2023, 3, 31⟩ ⟨2023, 3, 1⟩ = none := by
  decide

/-- § 14 Abs 3: Liegt die erste Zulassung länger als vier Jahre zurück, ist jährlich eine Begutachtung auf die Anforderungen der §§ 2
und 15 bis 24 fällig. -/
def jahresbegutachtungPflicht (stichtag erstzulassung : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 4, 1⟩ then none
  else some (Datum.lt (erstzulassung.plusJahre 4) stichtag)

theorem jahresbegutachtung_vier :
    jahresbegutachtungPflicht ⟨2026, 3, 1⟩ ⟨2022, 3, 1⟩ = some false ∧
      jahresbegutachtungPflicht ⟨2026, 3, 2⟩ ⟨2022, 3, 1⟩ = some true ∧
      jahresbegutachtungPflicht ⟨2023, 3, 31⟩ ⟨2000, 1, 1⟩ = none := by
  decide

/-! ## Ausnahmen für Bestandsfahrzeuge (§ 15 Abs 4, § 19 Abs 2, § 44 Abs 3 und 10) -/

/-- Für die Ausnahmen der §§ 15 Abs 4, 19 Abs 2 und 44. `mietwagenVor2021`: vor dem 1. Jänner 2021 als Mietwagen
(Verwendungsbestimmung 29) zugelassen; `bisherigerInhaber`; `abgemeldet`: seither erstmals abgemeldet oder aufgehoben.
`mietOderGaestewagen1994`: beim Inkrafttreten am 1. Mai 1994 schon zur gewerblichen Personenbeförderung im Mietwagen- oder
Gästewagengewerbe zugelassen (§ 44 Abs 3). `gewerblich2006`: beim Inkrafttreten der LGBl. Nr. 16/2006 (1. April 2006) schon zur
gewerblichen Personenbeförderung eingesetzt (§ 44 Abs 10). -/
structure Bestand where
  mietwagenVor2021 : Bool
  bisherigerInhaber : Bool
  abgemeldet : Bool
  mietOderGaestewagen1994 : Bool
  gewerblich2006 : Bool

/-- § 15 Abs 4 und § 19 Abs 2: die Ausnahme für alte Mietwagen. -/
def mietwagenAusnahme (b : Bestand) : Bool :=
  b.mietwagenVor2021 && b.bisherigerInhaber && !b.abgemeldet

/-- §§ 15 und 19 gelten für das Fahrzeug nicht: alter Mietwagen (§ 15 Abs 4, § 19 Abs 2) oder Fahrzeug nach § 44 Abs 3
(dort auch § 16). -/
def masseAusgenommen (b : Bestand) : Bool :=
  mietwagenAusnahme b || b.mietOderGaestewagen1994

/-- § 15 Abs 2 lit d (Kofferraum 400 l) gilt nicht: ausgenommen nach `masseAusgenommen`, § 44 Abs 10 oder durch die Ausnahme des
Landeshauptmanns nach § 42 (`ausnahmeLH`). -/
def kofferraumPflicht (b : Bestand) (ausnahmeLH : Bool) : Bool :=
  !(masseAusgenommen b || b.gewerblich2006 || ausnahmeLH)

/-- § 19 Abs 1: Platz für mindestens 75 kg Gepäck. `true`: erfüllt oder nach `masseAusgenommen` nicht erforderlich. -/
def gepaeckplatzErfuellt (b : Bestand) (platzKg : Nat) : Bool :=
  masseAusgenommen b || 75 ≤ platzKg

theorem mietwagen_2020 :
    masseAusgenommen ⟨true, true, false, false, false⟩ = true ∧ masseAusgenommen ⟨true, false, false, false, false⟩ = false ∧
      masseAusgenommen ⟨true, true, true, false, false⟩ = false ∧ masseAusgenommen ⟨false, true, false, true, false⟩ = true ∧
      kofferraumPflicht ⟨false, true, false, false, true⟩ false = false ∧ kofferraumPflicht ⟨false, true, false, false, false⟩ false = true ∧
      kofferraumPflicht ⟨false, true, false, false, false⟩ true = false := by
  decide

theorem gepaeck_75 :
    gepaeckplatzErfuellt ⟨false, true, false, false, false⟩ 75 = true ∧
      gepaeckplatzErfuellt ⟨false, true, false, false, false⟩ 74 = false ∧
      gepaeckplatzErfuellt ⟨true, true, false, false, false⟩ 0 = true := by
  decide

/-! ## Fahrtstrecke, Mitbeförderung, Beleg (§§ 29, 30, 32 Abs 2) -/

/-- § 29 Abs 1: der kürzest mögliche Weg, außer der Fahrgast bestimmt etwas anderes. -/
def kuerzesterWegPflicht (fahrgastBestimmtAnderes : Bool) : Bool :=
  !fahrgastBestimmtAnderes

example : kuerzesterWegPflicht false = true ∧ kuerzesterWegPflicht true = false := by decide

/-- § 30: andere Personen oder Tiere nur mit Zustimmung des auftraggebenden Fahrgasts; bei platzweiser Vergabe der Sitzplätze gilt
die Zustimmung für andere Personen nicht (Tiere brauchen sie weiter, Lesart: die Ausnahme bezieht sich auf Personen).
`some false`: die nötige Zustimmung fehlt; sonst `none` (§ 30 nennt nur das Erfordernis, nicht die übrige Zulässigkeit). -/
def mitbefoerderungErlaubt (tier platzweiseVergabe zustimmung : Bool) : Option Bool :=
  if zustimmung || (!tier && platzweiseVergabe) then none else some false

theorem mitbefoerderung :
    mitbefoerderungErlaubt false true false = none ∧ mitbefoerderungErlaubt true true false = some false ∧
      mitbefoerderungErlaubt false false false = some false ∧ mitbefoerderungErlaubt true false true = none := by
  decide

/-- § 32 Abs 2: elektronisch erzeugter Beleg mit Kennzeichen bei Barzahlung, Kredit- oder Bankomatkarte oder vergleichbaren
Zahlungsformen (Eingabe `barOderKarte`); sonst nennt der Absatz nichts (`none`). Ausnahmen von der Registrierkassenpflicht (Satz 2) sind nicht geprüft. -/
def belegPflicht (barOderKarte : Bool) : Option Bool :=
  if barOderKarte then some true else none

example : belegPflicht true = some true ∧ belegPflicht false = none := by decide

/-! ## Fahrpreisanzeiger im Betrieb (§ 33 Abs 4 und 6) -/

/-- § 33 Abs 4: Einschalten bei einem fernmündlichen Auftrag am Auftragsort; ist eine Bestellzeit vereinbart, erst zu diesem
Zeitpunkt. Zeiten in Minuten ab Mitternacht desselben Tages. Regelt der Tarif nach § 14 GelverkG Abweichendes, gilt er nach § 44
Abs 15 bis zur Anpassung weiter (`none`). Lesart: ohne Bestellzeit erst bei Erreichen des Auftragsorts, mit ihr nicht früher. -/
def einschaltenZulaessig (tarifRegeltAnders amAuftragsort : Bool) (bestellzeit : Option Nat) (zeit : Nat) : Option Bool :=
  if tarifRegeltAnders then none
  else match bestellzeit with
    | none => some amAuftragsort
    | some b => some (amAuftragsort && decide (b ≤ zeit))

theorem einschalten_bestellzeit :
    einschaltenZulaessig false true (some 600) 599 = some false ∧ einschaltenZulaessig false true (some 600) 600 = some true ∧
      einschaltenZulaessig false true none 0 = some true ∧ einschaltenZulaessig false false none 0 = some false ∧
      einschaltenZulaessig true false none 0 = none := by
  decide

/-! ## Umherfahren, Heranwinken, Herbeirufen (§ 36 Abs 1 bis 3, § 37 Abs 3) -/

/-- § 36 Abs 1 und 2: Umherfahren, um Fahrgäste zu gewinnen, ist nicht gestattet; wer auf der Fahrt zu einem Standplatz in der
Standortgemeinde angehalten wird, darf aufnehmen. `some true`: nach § 36 Abs 2 erlaubt; `some false`: Umherfahren zum Gewinnen;
sonst `none`. `anwerben`: Anwerben auf Standplätzen, bei Haltestellen, Bahnhöfen, Flughäfen, vor Gastgewerbebetrieben,
Geschäftslokalen oder Veranstaltungsorten (§ 36 Abs 1). -/
def aufnehmenAufDerFahrt (inStandortgemeinde zumStandplatz angehalten umherfahrenZumGewinnen anwerben : Bool) :
    Option Bool :=
  if umherfahrenZumGewinnen || anwerben then some false
  else if inStandortgemeinde && zumStandplatz && angehalten then some true
  else none

theorem heranwinken_sbg :
    aufnehmenAufDerFahrt true true true false false = some true ∧ aufnehmenAufDerFahrt false true true false false = none ∧
      aufnehmenAufDerFahrt true true true true false = some false ∧ aufnehmenAufDerFahrt true true true false true = some false ∧
      aufnehmenAufDerFahrt true false true false false = none := by
  decide

/-- § 36 Abs 3: Fahrten dürfen durch Ankündigung nur angeboten werden, wenn das Taxi gleichzeitig bereitgehalten wird (`some false`
ohne Bereithalten); Fahrpreistafeln sind zulässig. Mit Bereithalten bleiben die Grenzen der §§ 27 und 39 (`none`). -/
def ankuendigungZulaessig (nurFahrpreistafel bereitgehalten : Bool) : Option Bool :=
  if nurFahrpreistafel then some true else if !bereitgehalten then some false else none

example : ankuendigungZulaessig true false = some true ∧ ankuendigungZulaessig false false = some false ∧
    ankuendigungZulaessig false true = none := by decide

/-- § 37 Abs 3: Am Standplatz angenommene Aufträge sind mit den dortigen Taxis auszuführen; nicht anwesende dürfen nur
herbeigerufen werden, wenn kein oder nicht genügend geeignete Taxis dort sind. Grenze (‚nur dann gestattet, wenn‘): `some false`, wenn
genug geeignete Taxis dort sind; sonst `none`. -/
def herbeirufenZulaessig (geeigneteAmStandplatz benoetigt : Nat) : Option Bool :=
  if geeigneteAmStandplatz < benoetigt then none else some false

theorem herbeirufen :
    herbeirufenZulaessig 0 1 = none ∧ herbeirufenZulaessig 1 1 = some false ∧ herbeirufenZulaessig 1 2 = none := by
  decide

/-! ## Gästewagen (§ 41 Abs 2) -/

/-- § 41 Abs 2: hinten eine grüne quadratische Tafel, 150 mm Seitenlänge, 10 mm schwarzer Rand, ‚G‘ mit 75 mm Höhe. `some false`
bei abweichenden Maßen; Farbe und Anbringung sind nicht geprüft (`none`). -/
def gaestewagenTafelMasse (seiteMm randMm buchstabeMm : Nat) : Option Bool :=
  if seiteMm = 150 ∧ randMm = 10 ∧ buchstabeMm = 75 then none else some false

theorem gaestewagen_tafel :
    gaestewagenTafelMasse 150 10 75 = none ∧ gaestewagenTafelMasse 151 10 75 = some false ∧
      gaestewagenTafelMasse 150 9 75 = some false ∧ gaestewagenTafelMasse 150 10 76 = some false := by
  decide

end AustrianLawLean.TaxiSbg.Fahrdienst
