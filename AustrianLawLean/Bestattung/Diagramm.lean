import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Bestattung.Uebersicht

/-!
# Entscheidungsbaum: Darf die Urne nach Hause?

Ein kleines Bild zur Seite `bestattung.html`: Die neun Länder stehen in vier Gruppen mit gleicher Folge (`folge`).

**Befund:** Nur im Burgenland ist das Aufbewahren daheim nicht vorgesehen; sonst braucht es eine Bewilligung, in Wien und
Vorarlberg nur ausnahmsweise, in Kärnten nach unserer Lesart nur als Familienanlage (`urnebaum_wie_fachfunktionen`).

## Was die Sätze belegen und was nicht

`urnebaum_wie_fachfunktionen` hält die Gruppen neben die Funktionen der Ländermodule: was dort ohne Bewilligung nicht geht
und was mit Bewilligung geht. Ob eine Gemeinde im Einzelfall bewilligt, entscheidet der Baum nicht. Die Fragetexte sind von
Hand geschrieben. Für Kärnten ist die Folge eine Lesart (siehe `KtnBStG/Bestimmung`).

## Rechtsprechung

Keine gesucht; siehe `Bestattung/Uebersicht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum ‚Darf die Urne nach Hause?‘ für die neun Länder | `urnebaum_wie_fachfunktionen`, `urnebaum_jedes_land_einmal`

set_option autoImplicit false

namespace AustrianLawLean.Bestattung.Diagramm

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)

/-- Die Folge für die Urne daheim. -/
inductive Folge where
  /-- Daheim nicht vorgesehen. -/
  | nein
  /-- Nur in einer bewilligten Familienanlage (Lesart). -/
  | familienanlage
  /-- Mit Bewilligung. -/
  | bewilligung
  /-- Nur ausnahmsweise mit Bewilligung. -/
  | ausnahme
  deriving DecidableEq, Repr

/-- Die Folge je Land. -/
def folge : Bundesland → Folge
  | .burgenland => .nein
  | .kaernten => .familienanlage
  | .niederoesterreich | .oberoesterreich | .salzburg | .steiermark | .tirol => .bewilligung
  | .vorarlberg | .wien => .ausnahme

/-- Kurzname im Bild. -/
def kurz : Bundesland → String
  | .burgenland => "Burgenland"
  | .kaernten => "Kärnten"
  | .niederoesterreich => "Niederösterreich"
  | .oberoesterreich => "Oberösterreich"
  | .salzburg => "Salzburg"
  | .steiermark => "Steiermark"
  | .tirol => "Tirol"
  | .vorarlberg => "Vorarlberg"
  | .wien => "Wien"

/-- Alle neun Länder. -/
def laender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Beschriftung des Pfeils zu einer Gruppe: die Namen ihrer Länder. -/
def namen (f : Folge) : String := ",\n".intercalate ((laender.filter (fun l => folge l == f)).map kurz)

/-- **Jedes Land steht in genau einer Gruppe.** -/
theorem urnebaum_jedes_land_einmal (l : Bundesland) : l ∈ laender ∧ laender.count l = 1 := by
  cases l <;> decide

/-- **Die Gruppen und die Funktionen der Ländermodule:** Burgenland verlangt den Raum des Bestatters; Kärnten lässt nur eine
    Sonderbestattungsanlage zu; in den übrigen Ländern geht es mit Bewilligung, in Vorarlberg außerhalb der drei Fälle nach
    Ermessen. -/
theorem urnebaum_wie_fachfunktionen :
    BgldLBG.Aussen.aufbewahrungStehtNichtEntgegen false = false ∧
    KtnBStG.Bestimmung.ortStehtNichtEntgegen .sonst = false ∧
    KtnBStG.Bestimmung.ortStehtNichtEntgegen .sonderbestattungsanlage = true ∧
    NOeBestG.Bestimmung.urneBewilligungW .nein = .ja ∧
    OoeLBG.Grab.urneAussen ⟨2026, 12, 25⟩ .keine false .ja = some .ohneBewilligungUnzulaessig ∧
    SbgLBG.Bestimmung.urneBewilligungW .nein = .offen ∧
    StmkLBG.Grab.urneAusserhalb ⟨2026, 12, 25⟩ .ja .ja .ja = some .zuErteilen ∧
    TirGSDG.Bestattung.urneAussenW TirGSDG.Bestattung.musterAntrag = .ja ∧
    VbgBestG.Bestimmung.urneAussenW ⟨false, false, false, false, false, false⟩ = .offen ∧
    WrLBG.Urne.bewilligungsfaehig WrLBG.Urne.musterUrne = .ja := by decide

/-- Adresse eines Landesgesetzes im RIS. -/
def risLand (dok : String) : String :=
  "https://www.ris.bka.gv.at/Dokumente/Landesnormen/" ++ dok ++ "/" ++ dok ++ ".html"

/-- Ein Knoten mit Link auf eine Deklaration und, wenn angegeben, auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (ris : String := "") : Knoten :=
  { id, beschriftung, art, url := docs modul decl, ris }

/-- Das Bild. -/
def diagramm : Diagramm where
  titel := "Darf die Urne nach Hause?"
  richtung := .obenUnten
  knoten :=
    [ knoten "land" "In welchem Bundesland\nsoll die Urne stehen?" .anfang
        `AustrianLawLean.Bestattung.Diagramm ``folge,
      knoten "nein" "NEIN\nDie Urne bleibt bis zur\nBeisetzung beim Bestatter." .verletzt
        `AustrianLawLean.BgldLBG.Aussen ``BgldLBG.Aussen.aufbewahrungStehtNichtEntgegen (risLand "LBG40020406"),
      knoten "anlage" "Nur in einer bewilligten\nFamilienanlage\n(unsere Lesart)" .ende
        `AustrianLawLean.KtnBStG.Bestimmung ``KtnBStG.Bestimmung.ortStehtNichtEntgegen (risLand "LKT40009201"),
      knoten "bewilligung" "Mit Bewilligung" .zwischen
        `AustrianLawLean.Bestattung.Diagramm ``urnebaum_wie_fachfunktionen,
      knoten "ausnahme" "Nur ausnahmsweise\nmit Bewilligung" .zwischen
        `AustrianLawLean.Bestattung.Diagramm ``urnebaum_wie_fachfunktionen,
      knoten "frage" "Haben Sie die\nBewilligung schon?" .zwischen
        `AustrianLawLean.Bestattung.Diagramm ``urnebaum_wie_fachfunktionen,
      knoten "ja" "JA\nHalten Sie die\nAuflagen ein." .erfuellt
        `AustrianLawLean.Bestattung.Diagramm ``urnebaum_wie_fachfunktionen,
      knoten "warten" "NOCH NICHT\nBis dahin nicht nach Hause.\nIn Tirol sonst binnen\n14 Tagen beisetzen." .offen
        `AustrianLawLean.TirGSDG.Bestattung ``TirGSDG.Bestattung.urneFristW (risLand "LTI40051851") ]
  kanten :=
    [ { von := "land", nach := "nein", beschriftung := namen .nein },
      { von := "land", nach := "anlage", beschriftung := namen .familienanlage },
      { von := "land", nach := "bewilligung", beschriftung := namen .bewilligung },
      { von := "land", nach := "ausnahme", beschriftung := namen .ausnahme },
      { von := "bewilligung", nach := "frage", beschriftung := "" },
      { von := "ausnahme", nach := "frage", beschriftung := "" },
      { von := "frage", nach := "ja", beschriftung := "ja" },
      { von := "frage", nach := "warten", beschriftung := "nein" } ]

/-- **Die Länder an den Pfeilen.** -/
theorem urnebaum_pfeile : namen .nein = "Burgenland" ∧ namen .familienanlage = "Kärnten" ∧
    namen .bewilligung = "Niederösterreich,\nOberösterreich,\nSalzburg,\nSteiermark,\nTirol" ∧
    namen .ausnahme = "Vorarlberg,\nWien" := by decide +kernel

/-- **Alle Pfeile:** von, nach und die Beschriftung daran. -/
theorem urnebaum_alle_pfeile : diagramm.kanten.map (fun k => (k.von, k.nach, k.beschriftung)) =
    [ ("land", "nein", namen .nein), ("land", "anlage", namen .familienanlage),
      ("land", "bewilligung", namen .bewilligung), ("land", "ausnahme", namen .ausnahme),
      ("bewilligung", "frage", ""), ("ausnahme", "frage", ""), ("frage", "ja", "ja"), ("frage", "warten", "nein") ] := by
  decide +kernel

/-- Die Links eines Knotens: zuerst die Seite des Moduls, dahinter die Deklaration. -/
theorem urnebaum_link : (diagramm.knoten.map (·.url)).head? =
    some "docs/AustrianLawLean/Bestattung/Diagramm.html#AustrianLawLean.Bestattung.Diagramm.folge" := by
  decide +kernel

/-- Jeder Knoten ist ein Link. -/
theorem urnebaum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem urnebaum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.Bestattung.Diagramm
