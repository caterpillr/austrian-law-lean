import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.TaxiOOe.Betrieb

/-!
# Oö. Taxi-Betriebsordnung: Ausnahmen, Übergang, Ausstattung, Fahrgäste, Tiere, Schülertransporte

**Landesrecht (Oberösterreich).** Oö. Taxi-Betriebsordnung, LGBl. Nr. 47/2021, zuletzt geändert durch LGBl. Nr. 111/2023,
Gesetzesnummer 20001151. Fassung: RIS, Landesrecht Oberösterreich, gelesen am 27. Dezember 2026, CC BY 4.0. Dokumentnummern: § 1
`LOO40022214`, § 3 `LOO40022216`, § 7 `LOO40022220`, § 8 `LOO40024508`, § 10 `LOO40022223`, § 13 `LOO40022226`, § 17 `LOO40022230`,
§ 18 `LOO40022231`, § 19 `LOO40022232`, § 21 `LOO40022234`, § 23 `LOO40022236`, § 24 `LOO40022237`, § 26 `LOO40022239`, § 28
`LOO40022241`, § 31 `LOO40022244`, § 32 `LOO40024509`.

Keine Rechtsauskunft. Siehe README.

Zitate (wörtlich):
* **§ 1 Abs 2:** „mit einer Zeitdauer von mehr als einer Stunde mit hierfür vorgesehenen Repräsentationsfahrzeugen für besondere Ereignisse“
* **§ 8 Abs 1:** „dürfen nur Kraftfahrzeuge als Taxi neu in Verwendung genommen bzw. zugelassen werden“
* **§ 8 Abs 2:** „Ausgenommen von der Bestimmung des Abs. 1 sind bis zum Ablauf des 31. Dezember 2025 Kraftfahrzeuge, die ausschließlich für Fahrten gemäß § 14 Abs. 1a Z 2 bis 4 des Gelegenheitsverkehrs-Gesetzes 1996 eingesetzt werden.“
* **§ 10 Abs 1:** „mit einer Schriftgröße von mindestens 4 mm“
* **§ 13 Abs 2:** „Sportbekleidung, wie insbesondere Jogging- und Trainingsanzüge, darf nicht getragen werden.“
* **§ 18 Abs 1:** „Die Lenkerin oder der Lenker hat den kürzestmöglichen Weg zum Fahrziel zu wählen, wenn nicht der Fahrgast etwas anderes bestimmt.“
* **§ 18 Abs 2:** „preislich oder zeitlich günstiger ist“
* **§ 18 Abs 3:** „auf Verlangen des Fahrgastes Auskunft über die Fahrstrecke, die voraussichtliche Zeitdauer der Fahrt, den voraussichtlichen Fahrpreis sowie über den Tarif zu geben“
* **§ 26 Abs 2 Satz 2:** „Für Assistenzhunde, auf deren Begleitung die zu befördernde Person angewiesen ist, besteht eine Beförderungspflicht sowie keine Maulkorb- und Leinenpflicht.“
* **§ 26 Abs 3:** „Tiere dürfen nicht auf Sitzplätzen befördert werden, sofern sie nicht in speziell zur Beförderung von Tieren geeigneten Transportbehältern untergebracht sind.“
* **§ 31 Abs 1:** „nicht über eine Klimaanlage verfügen, dürfen bis zum Ablauf des 31. Dezember 2023 weiter verwendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 32 Abs 1: Die Verordnung trat mit Ablauf des Kundmachungstages in Kraft (laut RIS seit 15. Mai 2021). § 32 Abs 2: § 8 erst ab
1. Jänner 2022. § 32 Abs 3: § 16 ab 1. Jänner 2026. Die frühere Fassung des § 8 (1. Jänner 2022 bis
14. Dezember 2023) verlangte Euro 6 ohne die Ausnahme des Abs 2; sie ist nicht modelliert. Die Funktion zu § 8 gibt bei einem Stichtag
vor 2024 `none`, also auch für die ersten Tage der geltenden Fassung ab 15. Dezember 2023.

## Rechtsprechung

Am 28. Dezember 2026 im RIS nach Stichworten gesucht (VwGH: Taxi mit Assistenzhund, Rauchverbot, Euro 6 Betriebsordnung, Begutachtung;
LVwG: dieselben, Klimaanlage und Schülertransport; VfGH: Taxi Betriebsordnung). Die zwei gelesenen Entscheidungen (VfGH E 2597/2025, VwGH Ra 2026/03/0051) betreffen die Wiener bzw. bundesweite Betriebsordnung. In den Kurzangaben der
Trefferlisten ist nichts zu den hier modellierten Bestimmungen aufgefallen; die Entscheidungen selbst sind nicht gelesen.
Die Abfragen zum Kern der Verordnung stehen in `AustrianLawLean.TaxiOOe.Betrieb`.

## Befunde

* **Ein Repräsentationsfahrzeug für eine lange, im Voraus vereinbarte Fahrt fällt ganz aus der Verordnung (`repraesentation_genau`):**
  § 1 Abs 2 nimmt Z-8-Fahrten von mehr als einer Stunde mit dafür vorgesehenen Fahrzeugen, auf ausdrücklichen Wunsch vereinbart und
  geplant, aus, soweit sie die Bestimmungen nicht erfüllen. Genau eine Stunde genügt nicht.
* **Ab 2026 gilt Euro 6 auch für reine Schülertaxis und die übrigen Fahrten nach § 14 Abs 1a Z 2 bis 4 GelverkG (`euro6_ausnahme_endet`):** Die Ausnahme des § 8 Abs 2
  lief mit Ablauf des 31. Dezember 2025 aus; `§ 8` betrifft nur die neue Verwendung oder Zulassung, nicht vorhandene Fahrzeuge.
* **Die Klimaanlagen-Ausnahme für den Altbestand ist mit dem 31. Dezember 2023 ausgelaufen (`klima_altbestand_ausgelaufen`).**

**Lesarten (Annahmen):** (1) ‚Mehr als einer Stunde‘ wird in Minuten gerechnet: 61 Minuten ja, 60 nein. (2) ‚Außer Fahrdienst‘ nach
§ 21 Abs 2 verlangt mehr als 15 Minuten Abwesenheit (bereits in `Betrieb.ausserFahrdienst`). (3) Die Frage, ob eine Bestellung vor
dem Eintreffen beim Unternehmer oder Lenker eingelangt ist, ist eine Tatsache (§ 23 Abs 2 Satz 2).

## Nicht modelliert

§ 2, § 4, § 5, § 7 (Ausnahme des Landeshauptmanns von § 6), § 21 Abs 1 und 3, § 28 Abs 3 (Einschalten der Warnleuchten) und die Regel
zum Abdecken der Tafeln, § 9, § 12, § 14, § 16, § 17 Abs 2, § 20, § 22 (Anwerben), § 23 Abs 3 bis 7, § 25, § 29, § 30, § 33, Anlage 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 8, 10, 13, 18, 19, 23, 24, 26, 28, 31 Oö. Taxi-BO: Ausnahmen, Übergang, Ausstattung, Tiere, Schülertransport | `repraesentation_genau`, `euro6_ausnahme_endet`, `tiere_sitzplatz`

namespace AustrianLawLean.TaxiOOe.Fahrdienst

open AustrianLawLean.Grundlagen (Datum)

/-! ## Repräsentationsfahrzeuge (§ 1 Abs 2) -/

/-- § 1 Abs 2: Fahrten nach § 14 Abs 1a Z 8 GelverkG mit mehr als einer Stunde Dauer, mit dafür vorgesehenen
Repräsentationsfahrzeugen für besondere Ereignisse, im Voraus auf ausdrücklichen Wunsch vereinbart und geplant, sind von der
Verordnung ausgenommen, wenn sie ihre Bestimmungen nicht erfüllen. Die Voraussetzungen sind Tatsachen; erfüllt das Fahrzeug die
Bestimmungen, stellt sich die Frage nicht. -/
def ausgenommenNachPar1 (z8Fahrt repraesentationsfahrzeug vorabVereinbart erfuelltNicht : Bool) (dauerMinuten : Nat) : Bool :=
  z8Fahrt && repraesentationsfahrzeug && vorabVereinbart && erfuelltNicht && decide (60 < dauerMinuten)

theorem repraesentation_genau :
    ausgenommenNachPar1 true true true true 61 = true ∧ ausgenommenNachPar1 true true true true 60 = false ∧
      ausgenommenNachPar1 false true true true 120 = false ∧ ausgenommenNachPar1 true false true true 120 = false ∧
      ausgenommenNachPar1 true true false true 120 = false := by
  decide

/-! ## Euro 6 und Klimaanlage (§§ 3, 8, 31) -/

/-- § 8 Abs 1 und 2: Für die neue Verwendung oder Zulassung als Taxi gilt Euro 6; bis Ablauf des 31. Dezember 2025 ausgenommen
waren Fahrzeuge ausschließlich für Fahrten nach § 14 Abs 1a Z 2 bis 4 GelverkG. Vor dem 1. Jänner 2024 `none` (nicht modelliert,
siehe ‚Geltungsbeginn‘). -/
def euro6BeiNeuzulassung (stichtag : Datum) (nurSchuelerUndCo : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2024, 1, 1⟩ then none
  else some (!(nurSchuelerUndCo && Datum.le stichtag ⟨2025, 12, 31⟩))

theorem euro6_ausnahme_endet :
    euro6BeiNeuzulassung ⟨2025, 12, 31⟩ true = some false ∧ euro6BeiNeuzulassung ⟨2026, 1, 1⟩ true = some true ∧
      euro6BeiNeuzulassung ⟨2025, 12, 31⟩ false = some true ∧ euro6BeiNeuzulassung ⟨2023, 12, 31⟩ false = none := by
  decide

/-- § 3 Abs 2 mit § 31 Abs 1: Klimaanlage Pflicht, außer ein bei Inkrafttreten schon als Taxi verwendetes Fahrzeug ohne sie bis
Ablauf des 31. Dezember 2023. Für Fahrzeuge mit Ausnahmebewilligung des Landeshauptmanns nach der alten Verordnung sagt § 31 Abs 2
nichts Zusätzliches zur Klimaanlage (Abs 1 bleibt unberührt). Vor dem 15. Mai 2021 `none`. -/
def klimaanlagePflicht (stichtag : Datum) (altbestand : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 5, 15⟩ then none
  else some (!(altbestand && Datum.le stichtag ⟨2023, 12, 31⟩))

theorem klima_altbestand_ausgelaufen :
    klimaanlagePflicht ⟨2023, 12, 31⟩ true = some false ∧ klimaanlagePflicht ⟨2024, 1, 1⟩ true = some true ∧
      klimaanlagePflicht ⟨2022, 1, 1⟩ false = some true ∧ klimaanlagePflicht ⟨2021, 5, 14⟩ false = none := by
  decide

/-- Ab dem 1. Jänner 2024 ist die Antwort für jeden Bestand ‚Pflicht‘. -/
theorem klima_ab_2024 (stichtag : Datum) (h1 : Datum.lt stichtag ⟨2021, 5, 15⟩ = false) (h2 : Datum.le stichtag ⟨2023, 12, 31⟩ = false)
    (alt : Bool) : klimaanlagePflicht stichtag alt = some true := by
  cases alt <;> simp [klimaanlagePflicht, h1, h2]

example : klimaanlagePflicht ⟨2026, 12, 27⟩ true = some true :=
  klima_ab_2024 ⟨2026, 12, 27⟩ (by decide) (by decide) true

/-! ## Namensschild (§ 10) -/

/-- § 10 Abs 1 und 2: Name, Standort und Kennzeichen mit mindestens 4 mm Schrift; nicht bei Fahrten nach § 14 Abs 1a Z 2 und 4
GelverkG. `some true`: ausgenommen; `some false`: Schrift zu klein; sonst `none` (Lage und Lesbarkeit sind nicht geprüft). -/
def namensschild (ausgenommen : Bool) (schriftMm : Nat) : Option Bool :=
  if ausgenommen then some true else if schriftMm < 4 then some false else none

theorem namensschild_4mm :
    namensschild false 4 = none ∧ namensschild false 3 = some false ∧ namensschild true 0 = some true := by
  decide

/-- § 10 Abs 3: Auszug aus den Tarifsätzen bei Standort in Tarifgebieten, außer bei Fahrten nach § 14 Abs 1a GelverkG. -/
def tarifauszugPflicht (imTarifgebiet fahrtNach14Abs1a : Bool) : Bool :=
  imTarifgebiet && !fahrtNach14Abs1a

theorem tarifauszug : tarifauszugPflicht true false = true ∧ tarifauszugPflicht true true = false ∧
    tarifauszugPflicht false false = false := by
  decide

/-! ## Bekleidung und Verhalten im Fahrzeug (§ 13 Abs 2, § 24 Abs 2) -/

/-- § 13 Abs 2 Satz 2: Sportbekleidung, insbesondere Jogging- und Trainingsanzüge, darf nicht getragen werden. -/
def bekleidungZulaessig (sportbekleidung : Bool) : Option Bool :=
  if sportbekleidung then some false else none

example : bekleidungZulaessig true = some false ∧ bekleidungZulaessig false = none := by decide

/-- § 24 Abs 2: Speisen und Getränke sind während der Fahrt nicht gestattet; außerhalb der Fahrt sagt Abs 2 nichts. -/
def essenTrinkenFahrgast (waehrendDerFahrt : Bool) : Option Bool :=
  if waehrendDerFahrt then some false else none

theorem essen_nur_fahrt : essenTrinkenFahrgast true = some false ∧ essenTrinkenFahrgast false = none := by
  decide

/-! ## Fahrtstrecke und Auskunft (§ 18 Abs 1 bis 3) -/

/-- § 18 Abs 1: der kürzestmögliche Weg, außer der Fahrgast bestimmt etwas anderes. -/
def kuerzesterWegPflicht (fahrgastBestimmtAnderes : Bool) : Bool :=
  !fahrgastBestimmtAnderes

example : kuerzesterWegPflicht false = true ∧ kuerzesterWegPflicht true = false := by decide

/-- § 18 Abs 2: Ist anzunehmen, dass eine andere Strecke für den Fahrgast preislich oder zeitlich günstiger ist, hat der Lenker ihn
zu informieren, damit er die Strecke bestimmt. `some true` in diesem Fall; sonst `none` (Abs 2 sagt nur, wann informiert werden
muss). -/
def streckenHinweisPflicht (preislichGuenstiger zeitlichGuenstiger : Bool) : Option Bool :=
  if preislichGuenstiger || zeitlichGuenstiger then some true else none

theorem strecken_hinweis :
    streckenHinweisPflicht true false = some true ∧ streckenHinweisPflicht false true = some true ∧
      streckenHinweisPflicht false false = none := by
  decide

/-- § 18 Abs 3: Innerhalb von Tarifgebieten Auskunft über Strecke, Dauer, Preis und Tarif auf Verlangen. `some true` dann, sonst
`none` (außerhalb gilt Abs 4; § 14 Abs 1b und 1c GelverkG bleiben unberührt, nicht modelliert). -/
def streckenAuskunftPflicht (imTarifgebiet verlangt : Bool) : Option Bool :=
  if imTarifgebiet && verlangt then some true else none

theorem strecken_auskunft :
    streckenAuskunftPflicht true true = some true ∧ streckenAuskunftPflicht true false = none ∧
      streckenAuskunftPflicht false true = none := by
  decide

/-! ## Preisauskunft und Mitbeförderung (§ 18 Abs 4 und 5) -/

/-- § 18 Abs 4: Außerhalb von Tarifgebieten hat der Lenker vor Fahrtantritt unaufgefordert den Fahrpreis oder die Angaben zu seiner
Bestimmung bekannt zu geben; in Tarifgebieten nur auf Verlangen (Abs 3, `none`). -/
def preisUnaufgefordert (imTarifgebiet : Bool) : Option Bool :=
  if imTarifgebiet then none else some true

example : preisUnaufgefordert false = some true ∧ preisUnaufgefordert true = none := by decide

/-- § 18 Abs 5: andere Personen nur mit Zustimmung des auftraggebenden Fahrgasts, außer bei platzweiser Vergabe der Sitzplätze
(etwa Anrufsammeltaxis). `some false`: die nötige Zustimmung fehlt; sonst `none`. -/
def mitfahrerZulaessig (platzweiseVergabe zustimmung : Bool) : Option Bool :=
  if platzweiseVergabe || zustimmung then none else some false

theorem mitfahrer_ooe : mitfahrerZulaessig true false = none ∧ mitfahrerZulaessig false false = some false := by
  decide

/-! ## Gestörter Fahrpreisanzeiger (§ 19 Abs 4) -/

/-- § 19 Abs 4: Mit gestörtem Fahrpreisanzeiger dürfen Aufträge nicht übernommen und Standplätze nicht bezogen werden. -/
def auftragUebernehmbar (gestoert : Bool) : Option Bool :=
  if gestoert then some false else none

example : auftragUebernehmbar true = some false ∧ auftragUebernehmbar false = none := by decide

/-! ## Standortgemeinde und Bestellung (§ 23 Abs 2) -/

/-- § 23 Abs 2: Außerhalb der Standortgemeinde dürfen weder Standplätze aufgesucht noch Aufträge angeboten werden; Fahrgäste dürfen
dort nur aufgenommen werden, wenn die Bestellung vor dem Eintreffen beim Unternehmer oder Lenker eingelangt ist (`none`: ob sonst
alles erfüllt ist, sagt der Satz nicht). -/
def aufnahmeAusserhalb (bestellungVorEintreffen : Bool) : Option Bool :=
  if bestellungVorEintreffen then none else some false

theorem aufnahme_ooe : aufnahmeAusserhalb false = some false ∧ aufnahmeAusserhalb true = none := by
  decide

/-! ## Tiere (§ 26 Abs 2 und 3) -/

/-- § 26 Abs 3: Tiere nicht auf Sitzplätzen, außer in geeigneten Transportbehältern oder als Assistenzhunde nach Abs 2 letzter Satz,
auf deren Begleitung die Person angewiesen ist. -/
def tierAufSitzplatz (transportbehaelter assistenzhund angewiesen : Bool) : Bool :=
  transportbehaelter || (assistenzhund && angewiesen)

theorem tiere_sitzplatz :
    tierAufSitzplatz false false false = false ∧ tierAufSitzplatz true false false = true ∧
      tierAufSitzplatz false true true = true ∧ tierAufSitzplatz false true false = false := by
  decide

/-- § 26 Abs 2 Satz 2: Für Assistenzhunde, auf die die Person angewiesen ist, besteht Beförderungspflicht; sonst beurteilt der Lenker
die sichere Beförderung (Abs 2 Satz 1, Wertung: `none`). -/
def assistenzhundPflicht (assistenzhund angewiesen : Bool) : Option Bool :=
  if assistenzhund && angewiesen then some true else none

theorem assistenzhund_ooe :
    assistenzhundPflicht true true = some true ∧ assistenzhundPflicht true false = none ∧
      assistenzhundPflicht false true = none := by
  decide

/-! ## Schülertransporte (§ 28) -/

/-- § 28 Abs 1 und 2: vorne und hinten je eine gelbrote 400-mm-Tafel mit 30-mm-Rand und 200-mm-Darstellung sowie zwei von hinten
sichtbare gelbrote Warnleuchten. `some false` bei abweichenden Maßen, fehlender Tafel oder weniger als zwei Leuchten; Farbe,
Material und Rückstrahlung sind nicht geprüft (`none`). -/
def schuelerAusruestung (tafelVorne tafelHinten : Bool) (seiteMm randMm bildMm warnleuchten : Nat) : Option Bool :=
  if tafelVorne && tafelHinten && decide (seiteMm = 400) && decide (randMm = 30) && decide (bildMm = 200) &&
      decide (2 ≤ warnleuchten) then none else some false

theorem schueler_ooe :
    schuelerAusruestung true true 400 30 200 2 = none ∧ schuelerAusruestung false true 400 30 200 2 = some false ∧
      schuelerAusruestung true true 400 30 200 1 = some false ∧ schuelerAusruestung true true 401 30 200 2 = some false := by
  decide

end AustrianLawLean.TaxiOOe.Fahrdienst
