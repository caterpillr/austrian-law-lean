import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Garagengesetz 2008: Lage der Anlagen und Tankstellen (§§ 4, 5, 27 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026: § 4 `LWI40016498` (seit 14. Dezember 2023,
LGBl. Nr. 37/2023), § 5 `LWI40001275`, § 27 `LWI40001297` (beide Fassungsbeginn im RIS 1. Jänner 2014).
Frühere Fassung des § 4: `LWI40001274` (bis 13. Dezember 2023), nur für die Fläche der Kleinanlagen (Abs 3) verwendet.
Stammfassung LGBl. für Wien Nr. 34/2009.

Zitate:
* **§ 4 Abs 1:** „Auf öffentlichen Verkehrsflächen dürfen Anlagen zum Einstellen von Kraftfahrzeugen nicht errichtet werden.“
* **§ 4 Abs 2:** „Im Wohngebiet sind Anlagen zum Einstellen von Kraftfahrzeugen bis zu einem höchsten zulässigen Gesamtgewicht von 3.500 kg sowie von Autobussen für Beherbergungsstätten zulässig.“
* **§ 4 Abs 3:** „Anlagen zum Einstellen von Kraftfahrzeugen sind auf gärtnerisch auszugestaltenden Teilen der Liegenschaft grundsätzlich unzulässig.“
* **§ 4 Abs 4:** „Die Gebäudehöhe darf nicht mehr als 3,50 m und die Firsthöhe nicht mehr als 4 m betragen.“
* **§ 4 Abs 8:** „Bei der Herstellung von nicht überdachten Anlagen zum Einstellen von Kraftfahrzeugen mit mehr als zehn Stellplätzen hat die Oberfläche zumindest im Bereich der Stellplätze eine versickerungsfähige Befestigung aufzuweisen, sofern aus Gründen des Gewässerschutzes nichts dagegen spricht.“
* **§ 4 Abs 10:** „Im Erdgeschoß ist die Errichtung solcher Anlagen unzulässig.“
* **§ 5:** „dreimal so viele Stellplätze geschaffen werden, als auf den öffentlichen Verkehrsflächen durch die Herstellung der Ein- und Ausfahrten untergehen“
* **§ 27 Abs 1:** „Die Errichtung von Tankstellen ist nur in als Betriebsbaugebiet ausgewiesenen Teilen des gemischten Baugebietes, im Industriegebiet, in Sondergebieten sowie auf Verkehrsbändern zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen zu § 4 Abs 3 und 8 bis 10 verlangen einen `stichtag`; Abs 4 (`hoehenEingehalten`) lautet in beiden Fassungen
gleich und hat keinen. Die Fassung LGBl. Nr. 37/2023 gilt ab 14. Dezember 2023;
anhängige Verfahren bleiben nach Art. V Abs 1 LGBl. Nr. 37/2023 beim alten Recht (Eingabe `anhaengig`, wie in
`AustrianLawLean.WrGarG.Stellplatzverpflichtung`). Die Fläche der Kleinanlage (Abs 3) rechnet das Modell für beide Fassungen;
Abs 8 bis 10 gibt es in der früheren Fassung nicht (`none`). Die Funktionen mit `stichtag` geben vor dem 1. Jänner 2014
(Beginn der Fassungen im RIS) `none`; § 4 Abs 1 und 2, § 5 und § 27 haben keinen `stichtag` und rechnen die geltende Fassung.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim VwGH und beim LVwG Wien mit der Norm `"GaragenG Wr 2008"` und `"GaragenG Wr 2008 §4 Abs3"` (VwGH 3 Treffer zu
§ 4 Abs 3); zu §§ 5 und 27 wurde in den gesehenen Treffern nichts gefunden; die Entscheidungstexte sind nicht durchsucht.

* **VwGH Ra 2021/05/0097** (27. 10. 2023, `ECLI:AT:VWGH:2023:RA2021050097.L01`, wiederholt in Ra 2024/05/0083 vom
  20. 11. 2025, `ECLI:AT:VWGH:2025:RA2024050083.L02`): Die Bauklassen I und II gebe es »somit nach der Definition in § 75
  Abs. 1 Wr BauO nur im Wohngebiet und im gemischten Baugebiet, aber nicht im Gartensiedlungsgebiet«. Die Sätze ergingen zur
  Vorgängerfassung und nennen noch 50 m2.

## Befunde

* **Die Kleinanlage auf gärtnerisch auszugestaltenden Flächen ist seit 2023 halb so groß (`kleinanlage_flaeche_2023`):**
  Bis 13. Dezember 2023 durfte sie 50 m² haben, seither 25 m²; 30 m² waren vorher möglich und sind es jetzt nicht mehr.
* **Der Baubestand öffnet den Vorgarten nicht mehr (`vorgarten_baubestand_2023`):** Die frühere Fassung ließ die Anlage im
  Vorgarten auch wegen des vorhandenen Baubestandes zu, die geltende nur noch wegen der Geländeverhältnisse.
* **Im Gartensiedlungsgebiet nie (`gartensiedlung_nie`):** Nach dem VwGH gibt es dort keine Bauklasse I oder II, also keine
  Ausnahme vom Verbot.

## Nicht modelliert

* § 4 Abs 5: Anrechnung der Grundfläche auf die bebaubare Fläche: Verweis auf die Bauordnung und den Bebauungsplan.
* § 4 Abs 6: Keine Beschränkungen des Bebauungsplans für Nebengebäude: Wirkung nur gegenüber dem Plan.
* § 4 Abs 7: Bäume je fünftem Stellplatz: in `WrGarG.Ausstattung.baeumePflanzen`.
* Vorkehrungen in der Nähe von Schulen, Krankenanstalten und ähnlichen Einrichtungen (§ 4 Abs 2 Satz 2): ‚geboten‘ ist eine
  Wertung ohne Zahl. Die Baubewilligung nach § 71 BauO für Flugdächer und die neuerliche Bewilligung (Abs 9 Satz 2 und 3).
* Bei § 5 die Gesichtspunkte der Beurteilung (Satz 2) und ein gebrochenes ‚geringeres Verhältnis‘ des Bebauungsplans.
* Die zweite Stufe des § 27 Abs 2 (straßenpolizeiliche Vorschriften).
-/
-- Modultabelle: §§ 4 Abs 1 bis 4 und 8 bis 10, 5, 27 Wiener Garagengesetz 2008 | `kleinanlage_flaeche_2023`, `gartensiedlung_nie`, `tankstelle_nur_in_vier_gebieten`

namespace AustrianLawLean.WrGarG.Lage

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Beginn der geltenden Fassung des § 4 (LGBl. Nr. 37/2023). -/
def neuAb : Datum := ⟨2023, 12, 14⟩

/-- Beginn der Fassungen im RIS. -/
def risAb : Datum := ⟨2014, 1, 1⟩

/-- Gilt am `stichtag` die alte Fassung? `none` vor dem 1. Jänner 2014. Bei anhängigem Verfahren gilt nach Art. V Abs 1 LGBl.
Nr. 37/2023 die alte. -/
def altfassung (stichtag : Datum) (anhaengig : Bool) : Option Bool :=
  if Datum.lt stichtag risAb then none else some (Datum.lt stichtag neuAb || anhaengig)

/-! ## § 4 Abs 1 und 2: Grundsatz -/

/-- Wo die Anlage errichtet werden soll. -/
inductive Standort where
  | oeffentlicheVerkehrsflaeche
  | wohngebiet
  | uebrigesBauland
  | ausserhalbBauland
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und 2: Auf öffentlichen Verkehrsflächen nie (`nein`); im übrigen Bauland grundsätzlich zulässig (`ja`); im
Wohngebiet bis 3.500 kg höchstzulässigem Gesamtgewicht oder für Autobusse einer Beherbergungsstätte (`ja`). Schwerere
Fahrzeuge im Wohngebiet nennt der Text nicht als zulässig; dass sie damit ausgeschlossen sind, ist eine Lesart (`offen`).
Außerhalb des Baulands sagt Abs 1 nichts (`offen`). `ja` heißt nur: Abs 1 und 2 stehen nicht entgegen; Höhen (Abs 4), § 5 und
andere Vorschriften sind damit nicht geprüft. `gewichtKg`: höchstes zulässiges Gesamtgewicht der einzustellenden Fahrzeuge. -/
def grundsatz (ort : Standort) (gewichtKg : Nat) (autobusBeherbergung : Bool) : Wertung :=
  match ort with
  | .oeffentlicheVerkehrsflaeche => .nein
  | .uebrigesBauland => .ja
  | .wohngebiet => if decide (gewichtKg ≤ 3500) || autobusBeherbergung then .ja else .offen
  | .ausserhalbBauland => .offen

/-- Auf öffentlichen Verkehrsflächen ist die Anlage ausnahmslos unzulässig, für jedes Gewicht. -/
theorem verkehrsflaeche_nie (g : Nat) (b : Bool) : grundsatz .oeffentlicheVerkehrsflaeche g b = .nein := rfl

/-- Grenze: 3.500 kg im Wohngebiet ja, 3.501 kg nennt der Text nicht (außer für Autobusse einer Beherbergungsstätte). -/
theorem wohngebiet_gewicht :
    grundsatz .wohngebiet 3500 false = .ja ∧ grundsatz .wohngebiet 3501 false = .offen ∧
    grundsatz .wohngebiet 18000 true = .ja ∧ grundsatz .uebrigesBauland 18000 false = .ja ∧
    grundsatz .ausserhalbBauland 1000 false = .offen := by decide

/-! ## § 4 Abs 3 und 4: Kleinanlagen auf gärtnerisch auszugestaltenden Teilen -/

/-- Höchste Nutzfläche der Ausnahme in m²: 50 bis 13. Dezember 2023, 25 seither. -/
def hoechstflaeche (alt : Bool) : Nat := if alt then 50 else 25

/-- Baugebiet des Grundstücks. -/
inductive Baugebiet where
  | wohngebiet
  | gemischtesBaugebiet
  | gartensiedlungsgebiet
  | anderes
  deriving DecidableEq, Repr

/-- Auf welchem gärtnerisch auszugestaltenden Teil die Anlage steht. -/
inductive Teil where
  | seitlicheAbstandsflaeche
  | vorgarten
  | sonstigerGaertnerisch
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einer Kleinanlage. -/
structure Kleinanlage where
  /-- Nutzfläche in m². -/
  flaecheM2 : Nat
  gebiet : Baugebiet
  /-- Das Grundstück liegt in der Bauklasse I oder II. -/
  bauklasseEinsOderZwei : Bool
  teil : Teil
  /-- Im Vorgarten: die Errichtung auf seitlichen Abstandsflächen oder bebaubaren Teilen ist wegen der Geländeverhältnisse
  nicht zumutbar. -/
  gelaendeUnzumutbar : Wertung
  /-- Dasselbe wegen des vorhandenen Baubestandes (nur alte Fassung). -/
  baubestandUnzumutbar : Wertung
  deriving DecidableEq, Repr

/-- Die Bauklasse I oder II gibt es nach VwGH Ra 2021/05/0097 nur im Wohngebiet und im gemischten Baugebiet. -/
def bauklasseErfasst (a : Kleinanlage) : Bool :=
  a.bauklasseEinsOderZwei && (a.gebiet == .wohngebiet || a.gebiet == .gemischtesBaugebiet)

/-- § 4 Abs 3: Ausnahme vom Verbot auf gärtnerisch auszugestaltenden Teilen; `alt` wählt die Fassung. Größere Fläche oder keine
Bauklasse I/II: `nein`; auf seitlichen Abstandsflächen `ja`; im Vorgarten nach der Zumutbarkeit; sonst `nein`. `ja` heißt nur: Abs 3 steht nicht entgegen. -/
def ausnahme (alt : Bool) (a : Kleinanlage) : Wertung :=
  if decide (hoechstflaeche alt < a.flaecheM2) || !bauklasseErfasst a then .nein
  else match a.teil with
    | .seitlicheAbstandsflaeche => .ja
    | .vorgarten => if alt then Wertung.oder a.gelaendeUnzumutbar a.baubestandUnzumutbar else a.gelaendeUnzumutbar
    | .sonstigerGaertnerisch => .nein

/-- § 4 Abs 3 am Stichtag. -/
def ausnahmeAm (stichtag : Datum) (anhaengig : Bool) (a : Kleinanlage) : Option Wertung :=
  (altfassung stichtag anhaengig).map (fun alt => ausnahme alt a)

/-- Im Gartensiedlungsgebiet greift die Ausnahme nie, auch nicht bei angegebener Bauklasse I oder II (VwGH Ra 2021/05/0097,
`ECLI:AT:VWGH:2023:RA2021050097.L01`, Rechtsprechung zur Vorgängerfassung, **Anwendung** auf die geltende). -/
theorem gartensiedlung_nie (alt : Bool) (a : Kleinanlage) (h : a.gebiet = .gartensiedlungsgebiet) :
    ausnahme alt a = .nein := by
  simp [ausnahme, bauklasseErfasst, h]

/-- Beispieldaten: 30 m² auf der seitlichen Abstandsfläche im Wohngebiet, Bauklasse I. -/
def musterKlein (flaeche : Nat) (teil : Teil) (gelaende bestand : Wertung) : Kleinanlage :=
  ⟨flaeche, .wohngebiet, true, teil, gelaende, bestand⟩

/-- 30 m² waren vor dem 14. Dezember 2023 möglich und sind seither nicht mehr möglich; 25 m² sind es noch. -/
theorem kleinanlage_flaeche_2023 :
    ausnahmeAm ⟨2023, 12, 13⟩ false (musterKlein 30 .seitlicheAbstandsflaeche .offen .offen) = some .ja ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 30 .seitlicheAbstandsflaeche .offen .offen) = some .nein ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 25 .seitlicheAbstandsflaeche .offen .offen) = some .ja ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 26 .seitlicheAbstandsflaeche .offen .offen) = some .nein ∧
    ausnahmeAm ⟨2023, 12, 13⟩ false (musterKlein 50 .seitlicheAbstandsflaeche .offen .offen) = some .ja ∧
    ausnahmeAm ⟨2023, 12, 13⟩ false (musterKlein 51 .seitlicheAbstandsflaeche .offen .offen) = some .nein ∧
    ausnahmeAm ⟨2026, 1, 1⟩ true (musterKlein 30 .seitlicheAbstandsflaeche .offen .offen) = some .ja ∧
    ausnahmeAm ⟨2013, 12, 31⟩ false (musterKlein 25 .seitlicheAbstandsflaeche .offen .offen) = none := by decide

/-- Im Vorgarten half früher auch der Baubestand, seit 14. Dezember 2023 nur das Gelände. -/
theorem vorgarten_baubestand_2023 :
    ausnahmeAm ⟨2023, 12, 13⟩ false (musterKlein 20 .vorgarten .nein .ja) = some .ja ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 20 .vorgarten .nein .ja) = some .nein ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 20 .vorgarten .ja .nein) = some .ja ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 20 .vorgarten .offen .ja) = some .offen ∧
    ausnahmeAm ⟨2023, 12, 14⟩ false (musterKlein 20 .sonstigerGaertnerisch .ja .ja) = some .nein := by decide

/-- § 4 Abs 4: höchstens ein oberirdisches Geschoß, Gebäudehöhe höchstens 350 cm, Firsthöhe höchstens 400 cm. Annahme: Die
Kennzahlen gelten für jede Kleinanlage nach Abs 3. -/
def hoehenEingehalten (geschosse gebaeudeCm firstCm : Nat) : Bool :=
  decide (geschosse ≤ 1) && decide (gebaeudeCm ≤ 350) && decide (firstCm ≤ 400)

theorem hoehen_grenze :
    hoehenEingehalten 1 350 400 = true ∧ hoehenEingehalten 1 351 400 = false ∧
    hoehenEingehalten 1 350 401 = false ∧ hoehenEingehalten 2 350 400 = false := by decide

/-! ## § 4 Abs 8: Versickerung -/

/-- § 4 Abs 8 Satz 1: Nicht überdachte Anlagen mit mehr als zehn Stellplätzen brauchen eine versickerungsfähige Befestigung,
sofern Gewässerschutz nicht dagegen spricht. `true`: Pflicht besteht. Vor 14. Dezember 2023 gibt es die Bestimmung nicht
(`none`). -/
def befestigungPflicht (stichtag : Datum) (anhaengig ueberdacht gewaesserschutzDagegen : Bool) (stellplaetze : Nat) :
    Option Bool :=
  match altfassung stichtag anhaengig with
  | some false => some (!ueberdacht && decide (10 < stellplaetze) && !gewaesserschutzDagegen)
  | _ => none

/-- § 4 Abs 8 Satz 2: Die Niederschlagswässer ‚dieser Anlage‘ sind auf dem Bauplatz zu versickern. Ob der
Gewässerschutz-Vorbehalt des Satzes 1 auch hier gilt, sagt der Text nicht (`offen`). -/
def niederschlagPflicht (stichtag : Datum) (anhaengig ueberdacht gewaesserschutzDagegen : Bool) (stellplaetze : Nat) :
    Option Wertung :=
  match altfassung stichtag anhaengig with
  | some false =>
      some (if ueberdacht || decide (stellplaetze ≤ 10) then .nein else if gewaesserschutzDagegen then .offen else .ja)
  | _ => none

theorem versickerung_ab_elf :
    befestigungPflicht ⟨2026, 1, 1⟩ false false false 10 = some false ∧
    befestigungPflicht ⟨2026, 1, 1⟩ false false false 11 = some true ∧
    befestigungPflicht ⟨2026, 1, 1⟩ false true false 11 = some false ∧
    befestigungPflicht ⟨2026, 1, 1⟩ false false true 11 = some false ∧
    befestigungPflicht ⟨2022, 1, 1⟩ false false false 11 = none ∧
    niederschlagPflicht ⟨2026, 1, 1⟩ false false true 11 = some .offen ∧
    niederschlagPflicht ⟨2026, 1, 1⟩ false false false 11 = some .ja ∧
    niederschlagPflicht ⟨2026, 1, 1⟩ false false false 10 = some .nein := by decide

/-! ## § 4 Abs 9: Flugdächer mit Fotovoltaik -/

/-- § 4 Abs 9 Satz 1: Flugdächer mit Fotovoltaik über Stellplätzen werden nicht auf die bebaubare Fläche angerechnet, wenn alle
drei Voraussetzungen vorliegen: außerhalb des Wohngebiets, mehr als zehn Stellplätze, Bestand höchstens 15 Jahre. `dauerMonate`
ist der vorgesehene Bestand in Monaten.
 -/
def flugdachNichtAnzurechnen (stichtag : Datum) (anhaengig imWohngebiet : Bool) (stellplaetze dauerMonate : Nat) :
    Option Bool :=
  match altfassung stichtag anhaengig with
  | some false => some (!imWohngebiet && decide (10 < stellplaetze) && decide (dauerMonate ≤ 180))
  | _ => none

theorem garagen_flugdach_grenzen :
    flugdachNichtAnzurechnen ⟨2026, 1, 1⟩ false false 11 180 = some true ∧
    flugdachNichtAnzurechnen ⟨2026, 1, 1⟩ false false 11 181 = some false ∧
    flugdachNichtAnzurechnen ⟨2026, 1, 1⟩ false false 10 180 = some false ∧
    flugdachNichtAnzurechnen ⟨2026, 1, 1⟩ false true 11 180 = some false := by decide

/-! ## § 4 Abs 10: Einkaufszentren -/

/-- § 4 Abs 10 Satz 1: Bei Bauvorhaben mit Einkaufszentrum mindestens zwei Drittel der Stellplätze in Garagen, Garagengebäuden
oder Parkdecks und höchstens ein Drittel im Freien, sofern der Bebauungsplan nichts anderes bestimmt (`none`). Die Grenze wird
ganzzahlig geprüft: 3 · im Freien ≤ alle. -/
def einkaufszentrumAufteilung (stichtag : Datum) (anhaengig planAbweichend : Bool) (inGaragen imFreien : Nat) : Option Bool :=
  match altfassung stichtag anhaengig with
  | some false => if planAbweichend then none else some (decide (3 * imFreien ≤ inGaragen + imFreien))
  | _ => none

/-- § 4 Abs 10 Satz 2: ‚Im Erdgeschoß ist die Errichtung solcher Anlagen unzulässig.‘ Lesart: ‚solcher Anlagen‘ meint alle
Anlagen zum Einstellen, die mit einem Einkaufszentrum errichtet werden (Satz 1); für einen Stellplatz in einem Gebäude ist
das Erdgeschoß dann `nein`. Ob eine Freifläche ein Erdgeschoß ist, sagt der Text nicht (`offen`). Die Ausnahme ‚sofern der
Bebauungsplan nicht anderes bestimmt‘ steht nur in Satz 1. -/
def erdgeschossZulaessig (stichtag : Datum) (anhaengig imFreien : Bool) : Option Wertung :=
  match altfassung stichtag anhaengig with
  | some false => some (if imFreien then .offen else .nein)
  | _ => none

theorem einkaufszentrum_drittel :
    einkaufszentrumAufteilung ⟨2026, 1, 1⟩ false false 200 100 = some true ∧
    einkaufszentrumAufteilung ⟨2026, 1, 1⟩ false false 199 101 = some false ∧
    einkaufszentrumAufteilung ⟨2026, 1, 1⟩ false true 0 300 = none ∧
    erdgeschossZulaessig ⟨2026, 1, 1⟩ false false = some .nein ∧
    erdgeschossZulaessig ⟨2026, 1, 1⟩ false true = some .offen := by decide

/-! ## § 5: Verlorene Stellplätze im öffentlichen Raum -/

/-- § 5 Satz 1: Mindestzahl der zu schaffenden Stellplätze wegen der durch Ein- und Ausfahrten untergehenden öffentlichen
Stellplätze: dreimal so viele, außer bei Gebäuden mit höchstens zwei Wohnungen und Reihenhäusern, und außer der Bebauungsplan
setzt ein geringeres Verhältnis (`planFaktor`, ganze Zahl). Ein Faktor von 3 oder mehr im Plan ist nicht ‚geringer‘ und bleibt
ohne Wirkung. Ob es die Verkehrsverhältnisse gestatten, ist eine weitere Voraussetzung (`errichtungNichtAusgeschlossen`). -/
def mindestStellplaetze (zweiWohnungenOderReihenhaus : Bool) (planFaktor : Option Nat) (verlorene : Nat) : Nat :=
  if zweiWohnungenOderReihenhaus then 0
  else match planFaktor with
    | some f => (if f < 3 then f else 3) * verlorene
    | none => 3 * verlorene

/-- § 5: Die Errichtung ist nur zulässig, wenn es die Verkehrsverhältnisse gestatten (Wertung) und die Mindestzahl erreicht ist.
`ja` heißt nur: § 5 schließt die Errichtung nicht aus. -/
def errichtungNichtAusgeschlossen (verkehr : Wertung) (zweiOderReihe : Bool) (planFaktor : Option Nat) (verlorene geschaffen : Nat) :
    Wertung :=
  Wertung.und verkehr (Wertung.ofBool (decide (mindestStellplaetze zweiOderReihe planFaktor verlorene ≤ geschaffen)))

/-- Die Mindestzahl wächst mit der Zahl der verlorenen Stellplätze. -/
theorem mindest_monoton (z : Bool) (p : Option Nat) {a b : Nat} (h : a ≤ b) :
    mindestStellplaetze z p a ≤ mindestStellplaetze z p b := by
  unfold mindestStellplaetze
  cases z <;> cases p <;> simp <;> exact Nat.mul_le_mul_left _ h

theorem mindest_beispiele :
    mindestStellplaetze false none 2 = 6 ∧ mindestStellplaetze false (some 1) 2 = 2 ∧
    mindestStellplaetze false (some 5) 2 = 6 ∧ mindestStellplaetze true none 2 = 0 ∧
    errichtungNichtAusgeschlossen .ja false none 2 5 = .nein ∧ errichtungNichtAusgeschlossen .ja false none 2 6 = .ja ∧
    errichtungNichtAusgeschlossen .offen false none 2 5 = .nein ∧ errichtungNichtAusgeschlossen .offen true none 2 0 = .offen := by decide

/-! ## § 27: Tankstellen -/

/-- Flächenwidmung am Standort einer Tankstelle. -/
inductive Widmung where
  | betriebsbaugebiet
  | industriegebiet
  | sondergebiet
  | verkehrsband
  | oeffentlicheVerkehrsflaeche
  | anderes
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 2 (`ja` heißt nur: § 27 schließt den Standort nicht aus; die Errichtung braucht weiter §§ 26 und 28): ‚nur‘ in Betriebsbaugebiet (Teile des gemischten Baugebietes), Industriegebiet, Sondergebieten und auf
Verkehrsbändern; auf öffentlichen Verkehrsflächen, wenn der Zweck der Widmung nicht beeinträchtigt wird (`beeintraechtigt`).
Lesart: Abs 2 ist für öffentliche Verkehrsflächen eine eigene Regel neben Abs 1 und nennt sie nicht in der Liste; die
Bedingung ist notwendig, ob sie genügt, sagt der Text nicht (straßenpolizeiliche Vorschriften bleiben unberührt), daher höchstens
`offen`, wenn der Zweck nicht beeinträchtigt wird. -/
def tankstelleStandortNichtAusgeschlossen (w : Widmung) (beeintraechtigt : Wertung) : Wertung :=
  match w with
  | .betriebsbaugebiet | .industriegebiet | .sondergebiet | .verkehrsband => .ja
  | .oeffentlicheVerkehrsflaeche => Wertung.und (Wertung.nicht beeintraechtigt) .offen
  | .anderes => .nein

/-- Außerhalb der vier Gebiete und der öffentlichen Verkehrsflächen nie. -/
theorem tankstelle_nur_in_vier_gebieten :
    tankstelleStandortNichtAusgeschlossen .anderes .nein = .nein ∧ tankstelleStandortNichtAusgeschlossen .industriegebiet .ja = .ja ∧
    tankstelleStandortNichtAusgeschlossen .verkehrsband .ja = .ja ∧ tankstelleStandortNichtAusgeschlossen .oeffentlicheVerkehrsflaeche .ja = .nein ∧
    tankstelleStandortNichtAusgeschlossen .oeffentlicheVerkehrsflaeche .nein = .offen := by decide

end AustrianLawLean.WrGarG.Lage
