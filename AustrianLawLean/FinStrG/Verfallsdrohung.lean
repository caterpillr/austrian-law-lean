import AustrianLawLean.FinStrG.Qualifikation
import AustrianLawLean.FinStrG.Verfall

/-!
# Bei welchen Finanzvergehen droht der Verfall? (§§ 33 Abs 6, 35 bis 48b, 52 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 33 `NOR40273559`, § 35 `NOR40264217`, § 37 `NOR40216015`, § 38a `NOR40143682`, § 39 `NOR40216016`, § 43 `NOR40264218`, § 44 `NOR40123231`, § 46 `NOR40216018`, § 52 `NOR40093327`. Dieses Modul liefert die Eingabe `angedroht` für `Verfall`.

* **§ 33 Abs 6:** „Betrifft die Abgabenhinterziehung eine Verbrauchsteuer, so ist auf Verfall nach Maßgabe des § 17 zu erkennen. Der Verfall umfaßt auch die Rohstoffe, Hilfsstoffe, Halbfabrikate, Geräte und Vorrichtungen.“
* **§§ 35 Abs 4, 37 Abs 2, 46 Abs 2:** „Auf Verfall ist nach Maßgabe des § 17 zu erkennen.“
* **§§ 38a Abs 2, 39 Abs 3:** „Außerdem sind die Bestimmungen der §§ 33, 35 und 37 über den Verfall anzuwenden; der Verfall umfasst auch die Beförderungsmittel im Sinne des § 17 Abs. 2 lit. c Z 3.“
* **§ 43 Abs 3:** Der Verfall „umfasst auch die Geräte, Vorrichtungen, Rohstoffe, Hilfsstoffe, Halbfabrikate und Verpackungen“. **§ 44 Abs 3:** Er „umfasst auch die Rohstoffe, Hilfsstoffe, Halbfabrikate, Geräte und Vorrichtungen“.
* **§ 52 Abs 2:** Bei der Berauschung richtet sich der Umfang des Verfalls „nach den Strafbestimmungen des Finanzvergehens, das dem Berauschten nicht zugerechnet werden kann“; einzusetzen ist also das im Rausch begangene Vergehen.

## Rechtsprechung

Abfragen wie in `Verfall` und `Eingangsabgaben`.

* **VwGH 2002/16/0065:** Der Verfall »setzt die Begehung eines vorsätzlichen Finanzvergehens, das als Strafe auch den Verfall normiert, voraus«.

## Befunde

* **Bei fahrlässig begangenen Finanzvergehen kein Verfall** (`kein_verfall_bei_fahrlaessigkeit`), ausgenommen die Berauschung: § 52 erfasst auch, wer sich fahrlässig berauscht, und der Verfall richtet sich dann nach der Tat im Rausch. Wer Ware nur grob fahrlässig am Zoll vorbeibringt, zahlt Strafe und Abgaben, behält aber die Ware, soweit es um diese Strafe geht. Auch nicht angemeldetes Bargeld (§ 48b) verfällt nach dem Finanzstrafgesetz nicht.
* **Das Auto des Einzelschmugglers** (`auto_nur_bei_bande`): Verbirgt jemand Ware an unüblicher Stelle im eigenen Wagen, verfällt der Wagen nur bei Bande, Waffe oder Abgabenbetrug. Anders ein Wagen mit eigens gebautem Versteck: Er unterliegt schon beim einfachen Schmuggel dem Verfall (§ 17 Abs 2 lit b).

**Lesart:** Bei §§ 38a und 39 verfällt das Beförderungsmittel nur, wenn schon die Grundtat den Verfall androht. „Der Verfall umfasst auch“ setzt voraus, dass es einen Verfall gibt.
**Gegenlesart:** Der Halbsatz ordnet den Verfall des Beförderungsmittels selbständig an, auch bei einer Bande, die Einkommensteuer hinterzieht. Der Unterschied zeigt sich nur bei der Hinterziehung von Abgaben, die keine Verbrauchsteuern sind. Eine Entscheidung dazu ist nicht gefunden.

## Nicht modelliert

* Verpackungen (§ 43 Abs 3) nennt § 17 Abs 2 nicht als eigene Gruppe; sie sind hier bei den Rohstoffen mitgemeint. Die Fassungen vor 2011.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33 Abs 6, 35 Abs 4, 37 Abs 2, 38a Abs 2, 39 Abs 3, 43 Abs 3, 44 Abs 3, 46 Abs 2, 52 Abs 2 FinStrG (Verfall je Finanzvergehen), VwGH 2002/16/0065 | `drohung_je_vergehen`, `kein_verfall_bei_fahrlaessigkeit`, `auto_nur_bei_bande`

namespace AustrianLawLean.FinStrG.Verfallsdrohung

open Qualifikation (Grundtat)
open Strafrahmen (Delikt)
open Verfall (Gegenstand)

/-- Was § 17 Abs 2 lit a und b ohne weitere Anordnung erfasst: die Sache und das Beförderungsmittel mit besonderen Vorrichtungen. -/
def immer : Gegenstand → Bool
  | .sache | .mitVorrichtung => true
  | .erzeugungsgeraet | .rohstoff | .befoerderungsmittel => false

/-- Dazu Rohstoffe, Hilfsstoffe, Halbfabrikate, Geräte und Vorrichtungen (§ 17 Abs 2 lit c Z 1 und 2). -/
def mitErzeugung (g : Gegenstand) : Bool := immer g || decide (g = .erzeugungsgeraet) || decide (g = .rohstoff)

/-- §§ 33 Abs 6, 35 Abs 4, 37 Abs 2: Drohung der Grundtat. Bei der Hinterziehung nur, wenn sie eine Verbrauchsteuer betrifft. -/
def grunddrohung (g : Grundtat) (verbrauchsteuer : Bool) (x : Gegenstand) : Bool :=
  match g with
  | .hinterziehung => verbrauchsteuer && mitErzeugung x
  | .schmuggel | .eingangsabgaben | .hehlerei => immer x
  | .andere => false

/-- §§ 38a Abs 2, 39 Abs 3: Drohung der Grundtat, dazu das Beförderungsmittel, wenn die Grundtat überhaupt den Verfall androht (Lesart, siehe Kopf). -/
def mitBefoerderung (g : Grundtat) (verbrauchsteuer : Bool) (x : Gegenstand) : Bool := grunddrohung g verbrauchsteuer x || (grunddrohung g verbrauchsteuer .sache && decide (x = .befoerderungsmittel))

/-- Droht das Gesetz für dieses Finanzvergehen den Verfall dieser Art von Gegenstand an (Eingabe `angedroht` in `Verfall`)? Bei §§ 38a und 39 kommt es auf die Grundtat `g` an. Der Satz über den Verfall ist dort Schlusssatz des Absatzes und gilt vor Gericht und Behörde. -/
def drohung (d : Delikt) (g : Grundtat) (verbrauchsteuer : Bool) (x : Gegenstand) : Bool :=
  match d with
  | .hinterziehung => (grunddrohung .hinterziehung verbrauchsteuer x)
  | .eingangsabgaben _ => (grunddrohung .schmuggel verbrauchsteuer x)
  | .abgabenhehlerei _ => (grunddrohung .hehlerei verbrauchsteuer x)
  | .abgabenbetrug _ | .bandeOderGewalt _ => (mitBefoerderung g verbrauchsteuer x)
  | .tabakherstellung true | .monopoleingriff => (mitErzeugung x)
  | .monopolhehlerei true => (immer x)
  | .grobFahrlaessigeVerkuerzung | .grobFahrlaessigeEingangsabgaben | .grobFahrlaessigeAbgabenhehlerei | .umsatzsteuerbetrug | .tabakherstellung false | .grobFahrlaessigerMonopoleingriff | .monopolhehlerei false
  | .finanzordnungswidrigkeit49 | .finanzordnungswidrigkeit51 | .verschlusssicherheit _ | .praeferenznachweis _ | .barmittel _ | .schenkungsmeldung | .mitteilungAusland | .meldepflicht _ | .zahlungserleichterung | .programmverfaelschung | .falscheBelege => false

/-- Alle Arten von Gegenständen, für die Aufzählungen. -/
def alleGegenstaende : List Gegenstand := [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff, .befoerderungsmittel]

/-- Welche Gegenstände verfallen: je Vergehen die vollständige Liste. -/
theorem drohung_je_vergehen :
    let f := fun d g v => alleGegenstaende.filter (drohung d g v)
    f .hinterziehung .hinterziehung false = [] ∧ f .hinterziehung .hinterziehung true = [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff] ∧ f (.eingangsabgaben false) .schmuggel false = [.sache, .mitVorrichtung] ∧
    f (.abgabenhehlerei true) .hehlerei false = [.sache, .mitVorrichtung] ∧ f (.bandeOderGewalt false) .schmuggel false = [.sache, .mitVorrichtung, .befoerderungsmittel] ∧ f (.bandeOderGewalt false) .hinterziehung false = [] ∧
    f (.abgabenbetrug false) .hinterziehung true = alleGegenstaende ∧ f (.abgabenbetrug true) .eingangsabgaben false = [.sache, .mitVorrichtung, .befoerderungsmittel] ∧
    f (.tabakherstellung true) .andere false = [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff] ∧ f .monopoleingriff .andere false = [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff] ∧ f (.monopolhehlerei true) .andere false = [.sache, .mitVorrichtung] ∧
    f (.bandeOderGewalt false) .andere true = [] ∧ f (.bandeOderGewalt true) .schmuggel false = [.sache, .mitVorrichtung, .befoerderungsmittel] := by
  decide

/-- **Befund:** Bei den fahrlässig begangenen Vergehen verfällt nichts, ebenso wenig bei den Finanzordnungswidrigkeiten (§§ 49 bis 51b), beim Umsatzsteuerbetrug und bei §§ 48 bis 48b. Zu § 52 siehe Kopf. -/
theorem kein_verfall_bei_fahrlaessigkeit (g : Grundtat) (v : Bool) (x : Gegenstand) :
    drohung .grobFahrlaessigeEingangsabgaben g v x = false ∧ drohung .grobFahrlaessigeAbgabenhehlerei g v x = false ∧ drohung .grobFahrlaessigeVerkuerzung g v x = false ∧ drohung .grobFahrlaessigerMonopoleingriff g v x = false ∧
    drohung (.monopolhehlerei false) g v x = false ∧ drohung (.tabakherstellung false) g v x = false ∧ drohung .umsatzsteuerbetrug g v x = false ∧ (∀ b, drohung (.barmittel b) g v x = false ∧ drohung (.verschlusssicherheit b) g v x = false ∧ drohung (.praeferenznachweis b) g v x = false ∧ drohung (.meldepflicht b) g v x = false) ∧
    (([.finanzordnungswidrigkeit49, .schenkungsmeldung, .mitteilungAusland, .zahlungserleichterung, .finanzordnungswidrigkeit51, .programmverfaelschung, .falscheBelege] : List Delikt).any fun d => drohung d g v x) = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, fun _ => ⟨rfl, rfl, rfl, rfl⟩, rfl⟩

/-- **Befund:** Das eigene Auto, in dem der Schmuggler Ware an unüblicher Stelle verbirgt, verfällt beim einfachen Schmuggel nicht, wohl aber, wenn eine Bande schmuggelt. -/
theorem auto_nur_bei_bande :
    let auto := fun d => Verfall.unterliegt { Verfall.musterWare with gegenstand := .befoerderungsmittel, verborgen := .ja, angedroht := drohung d .schmuggel false .befoerderungsmittel }
    auto (.eingangsabgaben false) = .nein ∧ auto (.bandeOderGewalt false) = .ja := by
  decide

end AustrianLawLean.FinStrG.Verfallsdrohung
