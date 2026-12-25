import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.JagdFischerei.Uebersicht

/-!
# Entscheidungsbaum: Darf ich hier fischen?

Vier Fragen in der Reihenfolge, in der sie sich stellen: Erlaubnis des Fischereiberechtigten, Vorarlberg (keine
Landeskarte), eigene Karte des Landes, Kind. Die Enden verweisen auf die Tabelle der Übersichtsseite; der Satz
`vorarlberg_ohne_landeskarte` und `baum_hat_pfeile` binden das Bild an die Funktionen.

Fassung: keine eigene Norm; siehe die Landesmodule.

## Rechtsprechung

Siehe die eingebundenen Module.

## Befunde

* **Vorarlberg hat keine Landeskarte (`vorarlberg_ohne_landeskarte`):** Dort genügt für kurze Zeit die Erlaubnis des Bewirtschafters.

## Nicht modelliert

* Die Ausnahme, dass keine Lizenz braucht, wer in Gesellschaft des Fischereiberechtigten fischt, steht nur im ersten Kasten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zum Fischen als Diagramm | `vorarlberg_ohne_landeskarte`, `baum_hat_pfeile`

set_option autoImplicit false

namespace AustrianLawLean.JagdFischerei.DiagrammFischen

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs hatKante alleKnotenVerlinkt)
open AustrianLawLean.JagdFischerei.Uebersicht (fischKarteAb)

/-- Ein Knoten mit Link auf eine Deklaration. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.JagdFischerei.Uebersicht decl, ris := "" }

/-- Das Bild. -/
def diagramm : Diagramm where
  titel := "Darf ich hier fischen?"
  richtung := .obenUnten
  knoten :=
    [ knoten "erlaubnis" "Haben Sie die Erlaubnis des\nFischereiberechtigten (Lizenz),\noder ist er selbst dabei?" .anfang
        `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
      knoten "keineErlaubnis" "Nicht fischen.\nErst die Erlaubnis holen." .ende
        `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
      knoten "vbg" "Fischen Sie in\nVorarlberg?" .zwischen `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
      knoten "vbgEnde" "Keine Landeskarte nötig.\nÜber zwei Wochen:\nFischerausweis. Unter 7:\nkeine Erlaubnis." .ende
        `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
      knoten "karte" "Haben Sie eine Fischerkarte\ndieses Landes?" .zwischen
        `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
      knoten "darf" "Sie dürfen fischen.\nSchonzeiten beachten." .erfuellt
        `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
      knoten "kind" "Geht es um ein Kind?" .zwischen `AustrianLawLean.JagdFischerei.Uebersicht.kindOhneKarte,
      knoten "kindEnde" "Je nach Land und Alter\nmit Aufsicht, sonst\neigene Karte: Tabelle." .offen
        `AustrianLawLean.JagdFischerei.Uebersicht.kindOhneKarte,
      knoten "gast" "Gastkarte (für Gäste) oder\nJahreskarte holen:\nTabelle." .ende
        `AustrianLawLean.JagdFischerei.Uebersicht.fischGastTage ]
  kanten :=
    [ { von := "erlaubnis", nach := "keineErlaubnis", beschriftung := "nein" },
      { von := "erlaubnis", nach := "vbg", beschriftung := "ja" },
      { von := "vbg", nach := "vbgEnde", beschriftung := "ja" },
      { von := "vbg", nach := "karte", beschriftung := "nein" },
      { von := "karte", nach := "darf", beschriftung := "ja" },
      { von := "karte", nach := "kind", beschriftung := "nein" },
      { von := "kind", nach := "kindEnde", beschriftung := "ja" },
      { von := "kind", nach := "gast", beschriftung := "nein" } ]

/-- **Vorarlberg verlangt keine Landeskarte**, Niederösterreich nennt kein Mindestalter. -/
theorem vorarlberg_ohne_landeskarte : fischKarteAb .vorarlberg = none ∧ fischKarteAb .niederoesterreich = none := ⟨rfl, rfl⟩

/-- **Jede Frage hat ihre Antworten als Pfeil.** -/
theorem baum_hat_pfeile :
    (["erlaubnis", "vbg", "karte", "kind"].all fun f => (diagramm.kanten.filter fun k => k.von == f).length == 2) = true := by
  decide +kernel

/-- **Jeder Kasten ist verlinkt, das Bild ist wohlgeformt.** -/
theorem verlinkt_und_wohlgeformt : alleKnotenVerlinkt diagramm = true ∧ diagramm.Wohlgeformt := by
  constructor <;> decide +kernel

/-- **Alle Pfeile des Bildes.** -/
theorem pfeile : diagramm.kanten.map (fun k => (k.von, k.nach, k.beschriftung)) =
    [ ("erlaubnis", "keineErlaubnis", "nein"), ("erlaubnis", "vbg", "ja"), ("vbg", "vbgEnde", "ja"),
      ("vbg", "karte", "nein"), ("karte", "darf", "ja"), ("karte", "kind", "nein"), ("kind", "kindEnde", "ja"),
      ("kind", "gast", "nein") ] := by
  decide +kernel

end AustrianLawLean.JagdFischerei.DiagrammFischen
