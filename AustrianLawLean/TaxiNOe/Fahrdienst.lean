import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.TaxiNOe.Betrieb

/-!
# NÖ Taxi-Betriebsordnung: Ausstattung, Bestand, Beleg, Ausschluss, Schülertransporte, Fahrpreisanzeiger, Gästewagen

**Landesrecht (Niederösterreich).** NÖ Taxi-Betriebsordnung, LGBl. 7001/20, zuletzt geändert durch LGBl. Nr. 14/2022,
Gesetzesnummer 20000642. Fassung: RIS, Landesrecht Niederösterreich, gelesen am 27. Dezember 2026, CC BY 4.0. Dokumentnummern: § 4
`LNO40060565`, § 6 `LNO40060567`, § 8 `LNO40005551`, § 9 `LNO40005552`, § 12 `LNO40060573`, § 14 `LNO40060575`, § 18 `LNO40005561`,
§ 20 `LNO40060581`.

Keine Rechtsauskunft. Siehe README.

Zitate (wörtlich):
* **§ 4 Z 5 Satz 2:** „Erfolgt die Abmeldung aufgrund der Verlegung des dauernden Standortes des Fahrzeuges in einen anderen Verwaltungsbezirk oder aufgrund der Zuweisung eines neuen Kennzeichens so ist die Weiterverwendung ebenfalls zulässig“
* **§ 6 Abs 1:** „bei Fahrten, bei denen der gesamte Fahrpreis vom Fahrgast direkt nach Beendigung der Fahrt zu leisten ist, einen Beleg auszufolgen“
* **§ 6 Abs 2:** „Tiere, welche nicht in Behältnissen sicher verwahrt werden oder welche den Verkehr oder den Betrieb gefährden oder behindern oder das Fahrzeug beschmutzen oder beschädigen können“
* **§ 9:** „Der Lenker eines Schülertransportes hat die Alarmblinkanlage einzuschalten, wenn das Fahrzeug stillsteht und Schüler ein- oder aussteigen.“
* **§ 12 Abs 2 Satz 2:** „in einer solchen Entfernung von der Aufnahmestelle einzuschalten, die der Entfernung zwischen Aufnahmestelle und den ihr nächstgelegenen Standplatz entspricht“
* **§ 18 Abs 3:** „Ein Lenker darf nicht umherfahren um Fahrgäste zu gewinnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 22: Die §§ 2 Abs 2, 3, 4, 6 Abs 1 und 2, 11 Abs 4, 11a, 12 Abs 4, 13 Abs 1, 14 Abs 1, 20 und 21 in der Fassung LGBl. Nr. 14/2022
gelten seit 1. März 2022. Die Funktionen zu §§ 4, 6 und 20 geben für frühere Tage `none`. Die früheren Fassungen der §§ 4 und 6
(1. Jänner 2015 bis 28. Februar 2022) verlangten weder Euro 6 noch Klimaanlage, Navigation oder Beleg; die des § 20 ist nicht gelesen.
§§ 8, 9, 12 Abs 1 bis 3 und 18 sind nicht in § 22 genannt.

## Rechtsprechung

Am 28. Dezember 2026 im RIS nach Stichworten gesucht (VwGH: Taxi mit Assistenzhund, Rauchverbot, Euro 6 Betriebsordnung, Begutachtung;
LVwG: dieselben, Klimaanlage und Schülertransport; VfGH: Taxi Betriebsordnung). Die zwei gelesenen Entscheidungen (VfGH E 2597/2025, VwGH Ra 2026/03/0051) betreffen die Wiener bzw. bundesweite Betriebsordnung. In den Kurzangaben der
Trefferlisten ist nichts zu den hier modellierten Bestimmungen aufgefallen; die Entscheidungen selbst sind nicht gelesen.
Die Abfragen zum Kern der Verordnung stehen in `AustrianLawLean.TaxiNOe.Betrieb`.

## Befunde

* **Ein altes Fahrzeug bleibt auch nach einem Wechsel des Bezirks oder neuem Kennzeichen verwendbar (`bestand_standortwechsel`):**
  § 4 Z 5 erlaubt dem bisherigen Zulassungsinhaber die Weiterverwendung bis zur Abmeldung; die Abmeldung wegen Standortverlegung oder
  neuen Kennzeichens zählt nicht.
* **Umherfahren ist auch außerhalb der Standplätze verboten (`umherfahren_noe`):** § 18 Abs 3 steht neben Abs 1; wer nach Abs 1
  halten darf (`AustrianLawLean.TaxiNOe.Betrieb.haltenNOe`), darf deshalb noch nicht umherfahren.

**Lesarten (Annahmen):** (1) Die Ausnahmen des § 4 Z 4 (historische Fahrzeuge, Elektro, Hybrid, Erdgas, Stretch-Limousinen mit
quer angeordneten Sitzen) betreffen den ganzen Satz (Euro 6, Klimaanlage und Heizung). (2) ‚Neu zugelassene Fahrzeuge‘ sind die
seit dem 1. März 2022 zugelassenen; für vorher zugelassene, die schon eingesetzt waren, gilt Z 5. (3) ‚Inkrafttreten dieser
Verordnung‘ in Z 5 wird als 1. März 2022 (LGBl. Nr. 14/2022) gelesen.

## Nicht modelliert

§ 4 Z 1 bis 3 (Ausstattung ohne Zahl), § 5, § 6 Abs 1 im Übrigen und Abs 2 (Ausschluss: Personen und Gepäck sind Wertungen, Tiere und Assistenzhunde stehen in
`Betrieb.tierAusschliessbar`), § 9 (Einschalten der Blinkanlage), § 10 (Rauchverbot bei Schülertransporten), § 7, § 11, § 11a,
§ 12 Abs 1, § 13, § 15 bis § 17, § 19, § 21.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 8, 12, 14, 18, 20 NÖ Taxi-BO: Bestand, Navigation, Beleg, Schülertransport, Fahrpreisanzeiger, Gästewagen | `bestand_standortwechsel`, `umherfahren_noe`, `beleg_verzicht`

namespace AustrianLawLean.TaxiNOe.Fahrdienst

open AustrianLawLean.Grundlagen (Datum)

/-! ## Euro 6, Klimaanlage, Bestand (§ 4 Z 4 und 5) -/

/-- Warum das Fahrzeug seit dem Inkrafttreten abgemeldet wurde. -/
inductive Abmeldung where
  | keine
  | standortwechsel
  | neuesKennzeichen
  | sonst

/-- Ein Fahrzeug für § 4 Z 4 und 5. `neuZugelassen`: seit dem 1. März 2022 neu zugelassen; `beiInkrafttretenEingesetzt`: am
1. März 2022 zugelassen und gewerblich zur Personenbeförderung eingesetzt; `bisherigerInhaber`; `ausgenommeneArt`: historisch,
Elektro, Hybrid, Erdgas oder Stretch-Limousine mit quer angeordneten Sitzen; `fahrzeugArt2`: Fahrzeug im Sinne des Art 2 der VO (EG)
715/2007. -/
structure Fahrzeug where
  neuZugelassen : Bool
  beiInkrafttretenEingesetzt : Bool
  bisherigerInhaber : Bool
  abmeldung : Abmeldung
  ausgenommeneArt : Bool
  fahrzeugArt2 : Bool

/-- § 4 Z 5: Weiterverwendung durch den bisherigen Zulassungsinhaber bis zur Abmeldung; die Abmeldung wegen Standortverlegung in
einen anderen Verwaltungsbezirk oder neuen Kennzeichens schadet nicht. -/
def bestand (f : Fahrzeug) : Bool :=
  f.beiInkrafttretenEingesetzt && f.bisherigerInhaber &&
    (match f.abmeldung with
     | .keine | .standortwechsel | .neuesKennzeichen => true
     | .sonst => false)

/-- § 4 Z 4 und 5: Muss das Fahrzeug Euro 6, Klimaanlage und Heizung haben? Vor dem 1. März 2022 `none`. Z 4 gilt für neu
zugelassene Fahrzeuge; für andere ohne Bestandsschutz nach Z 5 sagt sie nichts (`none`), ebenso für Fahrzeuge außerhalb des
Art 2. -/
def euro6Pflicht (stichtag : Datum) (f : Fahrzeug) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 3, 1⟩ then none
  else if f.ausgenommeneArt || bestand f then some false
  else if !f.neuZugelassen || !f.fahrzeugArt2 then none
  else some true

theorem bestand_standortwechsel :
    euro6Pflicht ⟨2026, 12, 27⟩ ⟨false, true, true, .standortwechsel, false, true⟩ = some false ∧
      euro6Pflicht ⟨2026, 12, 27⟩ ⟨false, true, true, .neuesKennzeichen, false, true⟩ = some false ∧
      euro6Pflicht ⟨2026, 12, 27⟩ ⟨false, true, true, .sonst, false, true⟩ = none ∧
      euro6Pflicht ⟨2026, 12, 27⟩ ⟨true, true, true, .sonst, false, true⟩ = some true ∧
      euro6Pflicht ⟨2026, 12, 27⟩ ⟨true, false, true, .keine, false, true⟩ = some true ∧
      euro6Pflicht ⟨2026, 12, 27⟩ ⟨true, false, false, .keine, true, true⟩ = some false ∧
      euro6Pflicht ⟨2026, 12, 27⟩ ⟨true, false, false, .keine, false, false⟩ = none ∧
      euro6Pflicht ⟨2022, 2, 28⟩ ⟨true, false, false, .keine, false, true⟩ = none := by
  decide

/-- § 4 Z 6: Ein digitales Navigationssystem mit aktuellem Kartenmaterial muss mitgeführt werden, außer bei Schülertransporten.
Vor dem 1. März 2022 `none`. -/
def navigationPflicht (stichtag : Datum) (schuelertransport : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 3, 1⟩ then none else some (!schuelertransport)

theorem navigation :
    navigationPflicht ⟨2022, 3, 1⟩ false = some true ∧ navigationPflicht ⟨2022, 3, 1⟩ true = some false ∧
      navigationPflicht ⟨2022, 2, 28⟩ false = none := by
  decide

/-! ## Beleg (§ 6 Abs 1) -/

/-- § 6 Abs 1: Beleg, wenn der gesamte Fahrpreis vom Fahrgast direkt nach der Fahrt zu leisten ist, außer der Fahrgast verzichtet.
In anderen Fällen (Vorkasse, Rechnung) sagt der Spiegelstrich nichts (`none`). Vor dem 1. März 2022 `none`. -/
def belegPflicht (stichtag : Datum) (gesamtpreisDirektNachFahrt verzicht : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 3, 1⟩ then none
  else if gesamtpreisDirektNachFahrt then some (!verzicht) else none

theorem beleg_verzicht :
    belegPflicht ⟨2026, 1, 1⟩ true false = some true ∧ belegPflicht ⟨2026, 1, 1⟩ true true = some false ∧
      belegPflicht ⟨2026, 1, 1⟩ false false = none ∧ belegPflicht ⟨2022, 2, 28⟩ true false = none := by
  decide

/-! ## Schülertransporte (§§ 8 und 9) -/

/-- § 8: vorne und hinten je eine gelbrote 400-mm-Tafel mit 30-mm-Rand und 200-mm-Darstellung. `some false` bei abweichenden Maßen
oder fehlender Tafel; Farbe und Rückstrahlung sind nicht geprüft (`none`). -/
def schuelertafeln (vorne hinten : Bool) (seiteMm randMm bildMm : Nat) : Option Bool :=
  if vorne && hinten && decide (seiteMm = 400) && decide (randMm = 30) && decide (bildMm = 200) then none else some false

theorem schuelertafeln_noe :
    schuelertafeln true true 400 30 200 = none ∧ schuelertafeln false true 400 30 200 = some false ∧
      schuelertafeln true false 400 30 200 = some false ∧ schuelertafeln true true 400 30 199 = some false := by
  decide

/-- § 8 Sätze 2 und 3: bei anderen als Schülertransporten abdecken oder entfernen, außer bei Leerfahrten im Rahmen von
Schülertransporten. -/
def tafelAbdecken (schuelertransport leerfahrtImRahmen : Bool) : Bool :=
  !schuelertransport && !leerfahrtImRahmen

theorem tafel_abdecken_noe :
    tafelAbdecken false false = true ∧ tafelAbdecken false true = false ∧ tafelAbdecken true false = false := by
  decide

/-! ## Fahrpreisanzeiger (§ 12 Abs 2 und 3) -/

/-- § 12 Abs 2 Satz 2: Wird ein Auftrag an ein nicht am Standplatz befindliches Taxi weitergeleitet, so ist in der Entfernung von
der Aufnahmestelle einzuschalten, die der Entfernung zwischen Aufnahmestelle und nächstgelegenem Standplatz entspricht: die
Restentfernung in Metern beim Einschalten. Sätze der Tarifverordnung gehen vor (hier nicht geprüft). -/
def einschaltAbstandMeter (standplatzZurAufnahmestelle : Nat) : Nat :=
  standplatzZurAufnahmestelle

/-- Wer weiter vom Fahrgast entfernt einschaltet als der nächste Standplatz liegt, ist zu früh. -/
def einschaltenNichtZuFrueh (restEntfernung standplatzZurAufnahmestelle : Nat) : Bool :=
  restEntfernung ≤ einschaltAbstandMeter standplatzZurAufnahmestelle

theorem einschalten_noe :
    einschaltenNichtZuFrueh 500 500 = true ∧ einschaltenNichtZuFrueh 501 500 = false := by
  decide

/-- § 12 Abs 3: Bei Verwendung eines Fahrpreisanzeigers darf kein anderer als der angezeigte Preis verlangt werden. -/
def preisZulaessig (verlangtCent angezeigtCent : Nat) : Bool :=
  verlangtCent == angezeigtCent

theorem preis_anzeiger : preisZulaessig 1500 1500 = true ∧ preisZulaessig 1600 1500 = false ∧
    preisZulaessig 1400 1500 = false := by
  decide

/-! ## Mitbeförderung und Umherfahren (§ 14 Abs 2, § 18 Abs 3) -/

/-- § 14 Abs 2: andere Personen als der Auftraggeber (außer bei platzweiser Vergabe) oder Tiere nur mit Zustimmung des
auftraggebenden Fahrgasts. Lesart: die Ausnahme der platzweisen Vergabe steht bei den Personen. `some false`: die nötige
Zustimmung fehlt; sonst `none`. -/
def mitbefoerderungErlaubt (tier platzweiseVergabe zustimmung : Bool) : Option Bool :=
  if zustimmung || (!tier && platzweiseVergabe) then none else some false

theorem mitbefoerderung_noe :
    mitbefoerderungErlaubt false true false = none ∧ mitbefoerderungErlaubt true true false = some false ∧
      mitbefoerderungErlaubt false false false = some false := by
  decide

/-- § 18 Abs 3: Umherfahren zum Gewinnen und Anwerben an Haltestellen, Bahnhöfen und Flughäfen sind verboten; aufgenommen werden
darf, wer das Taxi auf der Fahrt zu einem Standplatz anhält. -/
def aufnehmenUnterwegs (umherfahrenZumGewinnen anwerbenHaltestelleBahnhofFlughafen angehaltenAufFahrtZumStandplatz : Bool) :
    Option Bool :=
  if umherfahrenZumGewinnen || anwerbenHaltestelleBahnhofFlughafen then some false
  else if angehaltenAufFahrtZumStandplatz then some true
  else none

theorem umherfahren_noe :
    aufnehmenUnterwegs true false true = some false ∧ aufnehmenUnterwegs false true false = some false ∧
      aufnehmenUnterwegs false false true = some true ∧ aufnehmenUnterwegs false false false = none := by
  decide

/-! ## Gästewagen (§ 20) -/

/-- § 20: hinten eine grüne quadratische Tafel, 150 mm Seitenlänge, 10 mm Umrandung, ‚G‘ 75 mm hoch. Vor dem 1. März 2022 `none`;
bei abweichenden Maßen `some false`; Farbe nicht geprüft (`none`). -/
def gaestewagenTafel (stichtag : Datum) (seiteMm randMm buchstabeMm : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 3, 1⟩ then none
  else if seiteMm = 150 ∧ randMm = 10 ∧ buchstabeMm = 75 then none else some false

theorem gaestewagen_noe :
    gaestewagenTafel ⟨2023, 1, 1⟩ 150 10 75 = none ∧ gaestewagenTafel ⟨2023, 1, 1⟩ 150 11 75 = some false ∧
      gaestewagenTafel ⟨2022, 2, 28⟩ 1 1 1 = none := by
  decide

end AustrianLawLean.TaxiNOe.Fahrdienst
