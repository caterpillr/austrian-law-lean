import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Campinggesetz 2001 (TirCampG): Flächengrenzen für Kurzzeitstandplätze und Mobilheime, Anteil der wechselnden Gäste und Strafrahmen (§ 6 Abs 1 lit a bis c, § 16 Abs 1, § 17 Abs 4)

Fassung: RIS, Landesrecht Tirol, Fassung vom 23. Dezember 2026, CC BY 4.0. Campinggesetz 2001, Tiroler (Gesetzesnummer `20000099`, LGBl. Nr. 37/2001, zuletzt geändert durch LGBl. Nr. 76/2024). Dokumentnummern (heute, gültig seit 16. 11. 2024): § 6 `LTI40051521`, § 16 `LTI40051522`; § 17 `LTI40045717` (seit 26. 3. 2021); § 2 steht in `Begriff.lean` (`LTI40051519`). Frühere Fassungen, die das Modell rechnet: § 6 `LTI40036900` (26. 11. 2014 bis 25. 3. 2021), `LTI40045714` (26. 3. 2021 bis 15. 11. 2024); § 16 `LTI40035633`, `LTI40036905`, `LTI40045716` und `LTI40002816`.

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 6 Abs 1 lit a TirCampG:** „die Fläche eines Kurzzeitstandplatzes 10 v. H. der Fläche der übrigen Standplätze des Campingplatzes nicht überschreitet; ein Kurzzeitstandplatz muss weiters von den übrigen Standplätzen durch geeignete Vorkehrungen gut sichtbar abgegrenzt werden;“
* **§ 6 Abs 1 lit b TirCampG:** „ein Kurzzeitstandplatz und mindestens die Hälfte der Standplätze für wechselnde Gäste freigehalten wird und“
* **§ 6 Abs 1 lit c Z 4 TirCampG:** „Mobilheime auf höchstens 20 v. H. der Gesamtfläche der Standplätze.“
* **§ 6 Abs 1, Schlusssatz TirCampG:** „Die von der mobilen Unterkunft allein überdeckte Fläche darf 45 m², die unter Hinzurechnung aller Einrichtungen im Sinn der lit. c Z 2 und 3 insgesamt überdeckte Fläche 60 m² nicht übersteigen.“
* **§ 16 Abs 1 TirCampG (Schluss):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde in den Fällen nach lit. a und b mit einer Geldstrafe bis zu 600,- Euro und in allen übrigen Fällen mit einer Geldstrafe bis zu 7.300,– Euro zu bestrafen.“
* **§ 17 Abs 4 Satz 2 TirCampG:** „Wenn zum Zeitpunkt des Inkrafttretens des Gesetzes LGBl. Nr. 48/2021 auf dem Campingplatz bereits auf mehr als 20 v. H. der Gesamtfläche der Standplätze Mobilheime rechtmäßig bestehen, dürfen für die Dauer von 20 Jahren ab dem Inkrafttreten des angeführten Gesetzes alle rechtmäßig bestehenden Mobilheime auf ihrem Standplatz verbleiben, jedoch keine weiteren errichtet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

Welcher Tag zählt:

* **Höchststrafe (`hoechststrafeEuro`):** der Tag der Tat (§ 1 Abs 2 VStG: Recht zur Tatzeit; die spätere Anhebung von 220 auf 600 Euro ist für den Beschuldigten nicht günstiger). Seit 1. Jänner 2002 (Euro); davor `none` (Schilling). § 16 Abs 1 lit a und b: bis 15. November 2024 220 Euro, seit 16. November 2024 (LGBl. Nr. 76/2024) 600 Euro; die übrigen Fälle 7 300 Euro.
* **Größe (`mobilheimGroesseOk`):** der Tag der Errichtung, bei angezeigten Vorhaben der Tag der Entscheidung (§ 17 Abs 5 wendet die Fassung LGBl. Nr. 48/2021 auf damals anhängige Verfahren an; LVwG Tirol LVwG-2021/40/3352-7 prüft Bestandsobjekte nach der Grenze zur Zeit der Errichtung). Seit 26. November 2014 (LGBl. Nr. 150/2014) 60 m² insgesamt, seit 26. März 2021 (LGBl. Nr. 48/2021) 45 m² insgesamt, seit 16. November 2024 45 m² allein und 60 m² insgesamt. Vor dem 26. November 2014 nennt § 6 keine Größe: `none`.
* **Anteil (`mobilheimFlaecheOk`):** der Tag, an dem der Bestand beurteilt wird; die 20 v. H. gelten seit 26. März 2021. Davor `none`. Der Altbestandsschutz des § 17 Abs 4 läuft 20 Jahre, also bis 26. März 2041 (Annahme: Ablauf am gleichnamigen Tag, § 32 Abs 2 AVG; an dem Tag hängt keine Handlung, er steht am rechnerischen Tag).

Kurzzeitstandplatz (bis 15. November 2024 ‚Autocamp-Platz‘) und die Hälfte für wechselnde Gäste lauten seit 1. Juni 2001 gleich (§ 18 Abs 1); diese Funktionen brauchen keinen Stichtag. Für Sachverhalte vor dem 1. Juni 2001 gilt das Gesetz nicht.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 im RIS (LVwG Tirol, Suchworte ‚Campingplatzgesetz‘, ‚Campingplatz‘, ‚Mobilheim‘, ‚Mobilheimplatz‘); gelesen und hier erheblich:

* **LVwG Tirol LVwG-2021/22/1178-8, 28. Jänner 2022:** Anzeige nach § 4 nach der Fassung LGBl. Nr. 48/2021: die 20 v. H. und die 45 m² gelten nach § 17 Abs 5 auch in dem damals anhängigen Verfahren; Untersagung bestätigt.
* **LVwG Tirol LVwG-2021/40/3352-7, 9. Mai 2022:** drei Objekte mit 69,66 und 69,38 m², vor dem 25. März 2021 errichtet, waren auch damals nicht zulässig (60-m²-Grenze). Nachgerechnet in `lvwg_glampingzelte`.
* **LVwG Tirol LVwG-2021/40/3201-12, 7. August 2023:** 16 Mobilheime mit je weniger als 45 m² und 7 % der Stellplätze; Anzeige zur Kenntnis genommen. Nachgerechnet in `lvwg_sechzehn_mobilheime` (Fläche als 7 von 100 gerechnet).
* **LVwG Tirol LVwG-2024/34/1628-15, 23. Juli 2024:** vier Mobilheime mit 44,99 m², durch offene Terrassen auf 50,437 m² vergrößert: über den damals erlaubten 45 m², Untersagung bestätigt (ordentliche Revision zugelassen). Nachgerechnet in `lvwg_terrassen`.
* **LVwG Tirol LVwG-2021/22/2370-13, 26. Juli 2022:** Straferkenntnis nach § 16 Abs 1 (Baumaßnahmen vor Ablauf der vier Monate des § 4), Strafrahmen 7 300 Euro, bestätigt. Nachgerechnet in `lvwg_straferkenntnis`.
* **LVwG Tirol LVwG-2025/34/0850-26, 11. Juni 2025:** Mobilheime aus 2013 und 2018 ohne Anzeige: Die Bestandsmeldung nach § 17 Abs 3 ersetzt keine Anzeige, ihr Weiterbetrieb wurde nach § 4 Abs 8 untersagt (ordentliche Revision zugelassen). Folge für das Modell: ‚Altbestand‘ heißt rechtmäßig bestehend; das ist eine Eingabe.
* **LVwG Tirol LVwG-2024/40/0717-2, LVwG-2024/22/0718-2 und LVwG-2024/34/0719-4 (April 2024):** Zur Anzeige nach § 4 ist der Inhaber des Campingplatzes berufen, nicht der Pächter eines Standplatzes (nicht modelliert).

LVwG Vorarlberg und Burgenland: unter den Suchworten keine Entscheidung zu den Campingplatzgesetzen. Zu § 6 Abs 1 lit a und b, § 17 Abs 4 und zum Austausch nach Ablauf oder während der Bestandsfrist keine Entscheidung gefunden. VwGH 95/06/0091 vom 30. Mai 1996 betrifft das Tiroler Campingplatzgesetz 1980 und ist nicht einschlägig.

## Befunde

* **Kurzzeitstandplätze bleiben klein (`kurzzeit_grenze`):** Bei 100 m² übrigen Standplatzflächen höchstens 10 m². Kreuzmultiplikation (10 · K ≤ U).
* **Mobilheime sind auf einem Fünftel der Standplatzfläche begrenzt (`mobilheim_grenze`), seit 26. März 2021 (`mobilheim_stichtag`).**
* **Der Altbestand endet (`mobilheim_altbestand`):** Bestanden am 26. März 2021 rechtmäßig schon mehr als 20 v. H., bleiben die Mobilheime bis 26. März 2041 auf ihrem Standplatz, weitere dürfen nicht errichtet werden. Danach gilt die Grenze. Ob ein bloßer Austausch oder eine örtliche Veränderung in dieser Zeit zulässig ist, ist offen (`altbestand_austausch_offen`): § 4 Abs 1 und 11 erfassen beides mit Anzeige und Untersagung bei Widerspruch zu § 6 Abs 1 lit c Z 4, § 17 Abs 4 lässt die Mobilheime ‚auf ihrem Standplatz‘.
* **Die Hälfte für wechselnde Gäste ist exakt (`halb_grenze`):** Bei elf Standplätzen reichen fünf nicht, sechs schon.
* **Die Größenregel hat sich zweimal geändert (`groesse_grenze`, `groesse_stichtag`):** Ein Mobilheim mit 45 m² allein und 60 m² insgesamt ist heute zulässig, war es von 26. März 2021 bis 15. November 2024 nicht und davor seit 26. November 2014 schon. Der Schlusssatz gilt nach dem Wortlaut für jede mobile Unterkunft.
* **Der Strafrahmen hängt am Tattag (`tirol_strafe_grenze`, `strafe_stichtag`).**

**Annahmen (Lesarten):** (1) „Gesamtfläche der Standplätze“ (lit c Z 4) ist die Summe aller Standplatzflächen, ohne den Kurzzeitstandplatz auszunehmen; nicht entschieden. (2) „mindestens die Hälfte“ als 2 · F ≥ S. (3) Flächen in ganzen m²; Zehntel rundet der Aufrufer (bei Grenzfällen nicht abrunden). (4) Beim Austausch oder bei Verlegung zählt die Fläche nach der Maßnahme.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_stichtag`, `*_monoton`), sagen nichts über den Wortlaut hinaus.

## Beispiel

`beispiel_platz`: Ein Platz an allen vier Kanten.

## Nicht modelliert

Die Freihaltung des Kurzzeitstandplatzes selbst (lit b, erster Teil) und die sichtbare Abgrenzung (lit a, Satz 2). Das Anzeigeverfahren, die Untersagung des Betriebes und die Fristen des § 17 Abs 3 und 5 stehen in `TirCampG.Verfahren`, die Zuordnung der Tatbestände in `TirCampG.Strafen`; § 6 Abs 1 lit c und Abs 3, § 7 Abs 1, 2 und 4 sowie §§ 8 und 11 stehen (zum Teil) in `TirCampG.Betrieb`, das Verbot des Kampierens außerhalb (§ 3) in `TirCampG.Ausserhalb`; § 5 Abs 2 und § 13 fehlen. Die Entfernungspflicht nach § 17 Abs 4 Sätze 3 bis 5 ist nur als Grenze ab 2041 gerechnet. Nach § 17 Abs 2 bleiben Bewilligungen nach dem früheren Campingplatzgesetz unberührt; ob ein alter Bestand die Größen- oder Flächengrenzen einhalten muss, rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 1 lit a bis c, § 16 Abs 1, § 17 Abs 4 TirCampG, mit Stichtagen | `kurzzeit_grenze`, `mobilheim_grenze`, `mobilheim_altbestand`, `halb_grenze`, `groesse_stichtag`, `strafe_stichtag`, `lvwg_terrassen`

namespace AustrianLawLean.TirCampG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)

/-! ## Kurzzeitstandplatz (§ 6 Abs 1 lit a) -/

/-- § 6 Abs 1 lit a: die Fläche des Kurzzeitstandplatzes (K) überschreitet 10 v. H. der Fläche der übrigen Standplätze (U) nicht, also K ≤ U / 10, als Kreuzmultiplikation 10 · K ≤ U. Quadratmeter. -/
def kurzzeitFlaecheOk (kurzzeit uebrige : Nat) : Bool :=
  decide (10 * kurzzeit ≤ uebrige)

theorem kurzzeit_grenze :
    kurzzeitFlaecheOk 10 100 = true ∧ kurzzeitFlaecheOk 11 100 = false := by
  decide

theorem kurzzeit_monoton (k k' u : Nat) (h : k' ≤ k) (ok : kurzzeitFlaecheOk k u = true) :
    kurzzeitFlaecheOk k' u = true := by
  unfold kurzzeitFlaecheOk at *
  simp at *
  omega

/-! ## Mobilheime auf höchstens 20 v. H. (§ 6 Abs 1 lit c Z 4, § 17 Abs 4) -/

/-- Seit 26. März 2021 (LGBl. Nr. 48/2021) gelten die 20 v. H. -/
def anteilSeit : Datum := ⟨2021, 3, 26⟩

/-- Ende des Bestandsschutzes: 20 Jahre ab 26. März 2021 (§ 17 Abs 4). -/
def altbestandBis : Datum := ⟨2041, 3, 26⟩

/-- Was am Bestand geschieht (§ 4 Abs 1): nichts, ein weiteres Mobilheim wird errichtet, oder eines wird ausgetauscht oder örtlich verändert. -/
inductive Massnahme where
  | keine
  | weitere
  | austauschOderVerlegung
  deriving DecidableEq

/-- § 6 Abs 1 lit c Z 4 mit § 17 Abs 4: Mobilheime (M, nach der Maßnahme) auf höchstens 20 v. H. der Gesamtfläche der Standplätze (G), als 5 · M ≤ G. `altbestandUeberGrenze`: Am 26. März 2021 bestanden rechtmäßig schon auf mehr als 20 v. H. Mobilheime. Dann bleiben sie bis 26. März 2041 auf ihrem Standplatz (`keine`: `some true`), ein weiteres darf nicht errichtet werden (`some false`); Austausch und örtliche Veränderung sind offen (`none`). Vor dem 26. März 2021 und bei M > G `none`. -/
def mobilheimFlaecheOk (stichtag : Datum) (altbestandUeberGrenze : Bool) (massnahme : Massnahme)
    (mobil gesamt : Nat) : Option Bool :=
  if Datum.lt stichtag anteilSeit then none
  else if gesamt < mobil then none
  else if altbestandUeberGrenze && Datum.le stichtag altbestandBis then
    match massnahme with
    | .keine => some true
    | .weitere => some false
    | .austauschOderVerlegung => none
  else some (decide (5 * mobil ≤ gesamt))

theorem mobilheim_grenze :
    mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .keine 20 100 = some true ∧
      mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .keine 21 100 = some false := by
  decide

theorem mobilheim_stichtag :
    mobilheimFlaecheOk ⟨2021, 3, 25⟩ false .keine 50 100 = none ∧
      mobilheimFlaecheOk ⟨2021, 3, 26⟩ false .keine 50 100 = some false := by
  decide

/-- § 17 Abs 4: Altbestand über der Grenze darf bis 26. März 2041 bleiben; ein weiteres Mobilheim darf dort nicht errichtet werden; ab 27. März 2041 gilt die Grenze. -/
theorem mobilheim_altbestand :
    mobilheimFlaecheOk ⟨2026, 12, 23⟩ true .keine 30 100 = some true ∧
      mobilheimFlaecheOk ⟨2026, 12, 23⟩ true .weitere 30 100 = some false ∧
      mobilheimFlaecheOk ⟨2041, 3, 26⟩ true .keine 30 100 = some true ∧
      mobilheimFlaecheOk ⟨2041, 3, 27⟩ true .keine 30 100 = some false ∧
      mobilheimFlaecheOk ⟨2041, 3, 27⟩ true .keine 20 100 = some true := by
  decide

theorem altbestand_austausch_offen :
    mobilheimFlaecheOk ⟨2026, 12, 23⟩ true .austauschOderVerlegung 30 100 = none ∧
      mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .austauschOderVerlegung 30 100 = some false ∧
      mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .keine 101 100 = none ∧
      mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .keine 100 100 = some false := by
  decide

theorem mobilheim_monoton (d : Datum) (mas : Massnahme) (m m' g : Nat) (h : m' ≤ m)
    (ok : mobilheimFlaecheOk d false mas m g = some true) :
    mobilheimFlaecheOk d false mas m' g = some true := by
  unfold mobilheimFlaecheOk at *
  split at ok
  · cases ok
  · rename_i h1
    split at ok
    · cases ok
    · rename_i h2
      simp at ok
      rw [ite_eq_right h1, ite_eq_right (by omega : ¬ g < m')]
      simp
      omega

/-! ## Standplätze für wechselnde Gäste (§ 6 Abs 1 lit b) -/

/-- § 6 Abs 1 lit b: mindestens die Hälfte der Standplätze (S) ist für wechselnde Gäste freigehalten (F), als 2 · F ≥ S. Lesart: die Hälfte wird aufgerundet, weil das Gesetz nicht abrundet. -/
def halbFreigehalten (frei standplaetze : Nat) : Bool :=
  decide (standplaetze ≤ 2 * frei)

theorem halb_grenze :
    halbFreigehalten 5 10 = true ∧ halbFreigehalten 4 10 = false ∧
      halbFreigehalten 5 11 = false ∧ halbFreigehalten 6 11 = true := by
  decide

/-! ## Größe der mobilen Unterkunft (§ 6 Abs 1, Schlusssatz) -/

/-- § 6 Abs 1, Schlusssatz (auch Mobilheime): am `stichtag` (Errichtung bzw. Entscheidung über die Anzeige) zulässige Größe; `allein`: die von der Unterkunft allein, `insgesamt`: die mit allen Einrichtungen nach lit. c Z 2 und 3 überdeckte Fläche in m². Ab 16. November 2024: 45 und 60 m²; 26. März 2021 bis 15. November 2024: insgesamt 45 m²; 26. November 2014 bis 25. März 2021: insgesamt 60 m². Davor und bei `insgesamt < allein` `none`. -/
def mobilheimGroesseOk (stichtag : Datum) (allein insgesamt : Nat) : Option Bool :=
  if insgesamt < allein then none
  else if Datum.lt stichtag ⟨2014, 11, 26⟩ then none
  else if Datum.lt stichtag anteilSeit then some (decide (insgesamt ≤ 60))
  else if Datum.lt stichtag ⟨2024, 11, 16⟩ then some (decide (insgesamt ≤ 45))
  else some (decide (allein ≤ 45 ∧ insgesamt ≤ 60))

theorem groesse_grenze :
    mobilheimGroesseOk ⟨2026, 12, 23⟩ 45 60 = some true ∧ mobilheimGroesseOk ⟨2026, 12, 23⟩ 46 60 = some false ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 45 61 = some false ∧ mobilheimGroesseOk ⟨2026, 12, 23⟩ 46 45 = none := by
  decide

/-- Dieselbe Unterkunft (45 m² allein, 60 m² insgesamt) an den Fassungsgrenzen. -/
theorem groesse_stichtag :
    mobilheimGroesseOk ⟨2014, 11, 25⟩ 45 60 = none ∧ mobilheimGroesseOk ⟨2014, 11, 26⟩ 45 60 = some true ∧
      mobilheimGroesseOk ⟨2021, 3, 25⟩ 45 60 = some true ∧ mobilheimGroesseOk ⟨2021, 3, 26⟩ 45 60 = some false ∧
      mobilheimGroesseOk ⟨2024, 11, 15⟩ 45 60 = some false ∧ mobilheimGroesseOk ⟨2024, 11, 16⟩ 45 60 = some true ∧
      mobilheimGroesseOk ⟨2020, 1, 1⟩ 40 61 = some false ∧ mobilheimGroesseOk ⟨2022, 1, 1⟩ 40 46 = some false := by
  decide

/-! ## Strafrahmen (§ 16 Abs 1) -/

/-- § 16 Abs 1: Höchststrafe in Euro für eine am `tatzeit` begangene Tat; `ausLitAB`: die Tat fällt unter lit a oder b. Lit a und b: bis 15. November 2024 220 Euro, seither 600; die übrigen Fälle 7 300. Vor 1. Jänner 2002 (Schilling) `none`. -/
def hoechststrafeEuro (tatzeit : Datum) (ausLitAB : Bool) : Option Nat :=
  if Datum.lt tatzeit ⟨2002, 1, 1⟩ then none
  else if ausLitAB then some (if Datum.lt tatzeit ⟨2024, 11, 16⟩ then 220 else 600)
  else some 7300

theorem tirol_strafe_grenze :
    hoechststrafeEuro ⟨2026, 12, 23⟩ true = some 600 ∧ hoechststrafeEuro ⟨2026, 12, 23⟩ false = some 7300 := by
  decide

theorem strafe_stichtag :
    hoechststrafeEuro ⟨2001, 12, 31⟩ true = none ∧ hoechststrafeEuro ⟨2024, 11, 15⟩ true = some 220 ∧
      hoechststrafeEuro ⟨2024, 11, 16⟩ true = some 600 ∧ hoechststrafeEuro ⟨2002, 1, 1⟩ false = some 7300 := by
  decide

/-! ## Entschiedene Fälle (LVwG Tirol) -/

/-- LVwG-2024/34/1628-15: 44,99 m² angezeigt, mit offener Terrasse 50,437 m² (hier abgerundet auf 50), im Mai 2024 nicht zulässig; die angezeigte Fassung mit 44,99 (auf 45 gerundet) schon. -/
theorem lvwg_terrassen :
    mobilheimGroesseOk ⟨2024, 5, 7⟩ 44 50 = some false ∧ mobilheimGroesseOk ⟨2024, 5, 7⟩ 44 45 = some true := by
  decide

/-- LVwG-2021/40/3352-7: Objekte mit 69,38 und 69,66 m², vor dem 25. März 2021 errichtet (Stichtag hier 24. März 2021), auch nach der 60-m²-Grenze nicht zulässig. -/
theorem lvwg_glampingzelte : mobilheimGroesseOk ⟨2021, 3, 24⟩ 58 69 = some false := by
  decide

/-- LVwG-2021/40/3201-12: größte Fläche 44,08 m² (auf 45 gerundet), Anteil 7 %; die Anzeige wurde zur Kenntnis genommen. -/
theorem lvwg_sechzehn_mobilheime :
    mobilheimGroesseOk ⟨2023, 8, 7⟩ 45 45 = some true ∧
      mobilheimFlaecheOk ⟨2023, 8, 7⟩ false .weitere 7 100 = some true := by
  decide

/-- LVwG-2021/22/2370-13: Tat April und Mai 2021, Strafrahmen 7 300 Euro. -/
theorem lvwg_straferkenntnis : hoechststrafeEuro ⟨2021, 4, 20⟩ false = some 7300 := by
  decide

/-! ## Beispiel: ein Platz an allen Kanten -/

/-- Beispiel für alle vier Flächengrenzen zugleich (Stichtag 23. Dezember 2026). -/
theorem beispiel_platz :
    kurzzeitFlaecheOk 20 200 = true ∧ mobilheimFlaecheOk ⟨2026, 12, 23⟩ false .keine 40 200 = some true ∧
      halbFreigehalten 5 10 = true ∧ mobilheimGroesseOk ⟨2026, 12, 23⟩ 45 60 = some true ∧
      kurzzeitFlaecheOk 21 200 = false := by
  decide

/-- Der allgemeine Satz (`kurzzeit_monoton`) angewendet auf ein Beispiel. -/
example : kurzzeitFlaecheOk 15 200 = true :=
  kurzzeit_monoton 20 15 200 (by decide) (by decide)

end AustrianLawLean.TirCampG.Bewilligung
