import AustrianLawLean.FinStrG.Qualifikation
import AustrianLawLean.FinStrG.Verfall

/-!
KOPF
-/

namespace AustrianLawLean.FinStrG.Verfallsdrohung

open AustrianLawLean.Grundlagen.Wertung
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

/-- Droht das Gesetz für dieses Finanzvergehen den Verfall dieser Art von Gegenstand an (Eingabe `angedroht` in `Verfall`)? Bei §§ 38a und 39 kommt es auf die Grundtat `g` an, und das Beförderungsmittel tritt hinzu. -/
def drohung (d : Delikt) (g : Grundtat) (verbrauchsteuer : Bool) (x : Gegenstand) : Bool :=
  match d with
  | .hinterziehung => grunddrohung .hinterziehung verbrauchsteuer x
  | .eingangsabgaben _ => grunddrohung .schmuggel verbrauchsteuer x
  | .abgabenhehlerei _ => grunddrohung .hehlerei verbrauchsteuer x
  | .bandeOderGewalt _ | .abgabenbetrug _ => grunddrohung g verbrauchsteuer x || (grunddrohung g verbrauchsteuer .sache && decide (x = .befoerderungsmittel))
  | .tabakherstellung true | .monopoleingriff => mitErzeugung x
  | .monopolhehlerei true => immer x
  | .grobFahrlaessigeVerkuerzung | .grobFahrlaessigeEingangsabgaben | .grobFahrlaessigeAbgabenhehlerei | .umsatzsteuerbetrug | .tabakherstellung false | .grobFahrlaessigerMonopoleingriff | .monopolhehlerei false
  | .finanzordnungswidrigkeit49 | .finanzordnungswidrigkeit51 | .verschlusssicherheit _ | .praeferenznachweis _ | .barmittel _ | .schenkungsmeldung | .mitteilungAusland | .meldepflicht _ | .zahlungserleichterung | .programmverfaelschung | .falscheBelege => false

/-- Alle Arten von Gegenständen, für die Aufzählungen. -/
def alleGegenstaende : List Gegenstand := [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff, .befoerderungsmittel]

/-- Welche Gegenstände verfallen: je Vergehen die vollständige Liste. -/
theorem drohung_je_vergehen :
    let f := fun d g v => alleGegenstaende.filter (drohung d g v)
    f .hinterziehung .hinterziehung false = [] ∧ f .hinterziehung .hinterziehung true = [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff] ∧ f (.eingangsabgaben false) .schmuggel false = [.sache, .mitVorrichtung] ∧
    f (.abgabenhehlerei true) .hehlerei false = [.sache, .mitVorrichtung] ∧ f (.bandeOderGewalt false) .schmuggel false = [.sache, .mitVorrichtung, .befoerderungsmittel] ∧ f (.bandeOderGewalt true) .hinterziehung false = [] ∧
    f (.abgabenbetrug false) .hinterziehung true = alleGegenstaende ∧ f (.abgabenbetrug true) .eingangsabgaben false = [.sache, .mitVorrichtung, .befoerderungsmittel] ∧
    f (.tabakherstellung true) .andere false = [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff] ∧ f .monopoleingriff .andere false = [.sache, .mitVorrichtung, .erzeugungsgeraet, .rohstoff] ∧ f (.monopolhehlerei true) .andere false = [.sache, .mitVorrichtung] ∧
    f (.bandeOderGewalt true) .andere true = [] := by
  decide

/-- **Befund:** Bei Fahrlässigkeit verfällt nichts, ebenso wenig bei den Finanzordnungswidrigkeiten, beim Umsatzsteuerbetrug und bei §§ 48 bis 48b. -/
theorem kein_verfall_bei_fahrlaessigkeit (g : Grundtat) (v : Bool) (x : Gegenstand) :
    drohung .grobFahrlaessigeEingangsabgaben g v x = false ∧ drohung .grobFahrlaessigeAbgabenhehlerei g v x = false ∧ drohung .grobFahrlaessigeVerkuerzung g v x = false ∧ drohung .grobFahrlaessigerMonopoleingriff g v x = false ∧
    drohung (.monopolhehlerei false) g v x = false ∧ drohung (.tabakherstellung false) g v x = false ∧ drohung .umsatzsteuerbetrug g v x = false ∧ drohung (.barmittel true) g v x = false ∧ drohung (.verschlusssicherheit true) g v x = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Befund:** Das eigene Auto, in dem der Schmuggler Ware an unüblicher Stelle verbirgt, verfällt beim einfachen Schmuggel nicht, wohl aber, wenn eine Bande schmuggelt. -/
theorem auto_nur_bei_bande :
    let auto := fun d => Verfall.unterliegt { Verfall.musterWare with gegenstand := .befoerderungsmittel, verborgen := .ja, angedroht := drohung d .schmuggel false .befoerderungsmittel }
    auto (.eingangsabgaben false) = .nein ∧ auto (.bandeOderGewalt false) = .ja := by
  decide

end AustrianLawLean.FinStrG.Verfallsdrohung
