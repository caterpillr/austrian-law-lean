import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Wahlen.Uebersicht

/-!
# Entscheidungsbaum: Darf ich in meiner Gemeinde wählen?

Ein Baum zum Wahlrecht beim Gemeinderat. Er ist ein Wert: `auswerten` folgt ihm, und der Satz `baum_wie_module` zeigt, dass
dabei dasselbe herauskommt wie bei den Funktionen der Landesmodule, aus denen die Tabellen der Übersichtsseite entstehen.

## Rechtsprechung

Siehe die eingebundenen Module.

## Befunde

* **Baum und Module stimmen überein (`baum_wie_module`):** für alle neun Länder, 15 und 16 Jahre, jede Staatsangehörigkeit,
  Hauptwohnsitz oder weiteren Wohnsitz, mit und ohne Eintragung in die Wählerevidenz und kurzen, vorübergehenden Aufenthalt.

Vereinfacht: Der Ausschluss durch ein Gericht steht nicht im Baum (Hinweis am Ende), ebenso wenig Sonderfälle von Graz und Innsbruck,
die wie das übrige Land sind.

## Nicht modelliert

Alles, was die eingebundenen Module nicht modellieren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zum Wahlrecht in der Gemeinde | `baum_wie_module`

namespace AustrianLawLean.Wahlen.DiagrammGemeinde

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs hatKante)
open AustrianLawLean.GemeindeWahl (Staatsangehoerigkeit)
open AustrianLawLean.Wahlen

/-- Die Fragen des Baums. -/
inductive Frage where
  | alter16
  | staatOderEu
  | hauptwohnsitz
  | burgenlandMitWohnsitz
  | kurzInTirolVorarlberg
  | wienUndNichtOesterreich
  | euBurgenlandOhneEintragung
  deriving DecidableEq, Repr

/-- Die Antwort auf eine Frage. -/
def antwort (l : Bundesland) (w : Waehler) : Frage → Bool
  | .alter16 => decide (16 ≤ w.alter)
  | .staatOderEu => GemeindeWahl.staatsbuergerOderEu w.staatsangehoerigkeit
  | .hauptwohnsitz => w.hauptwohnsitz
  | .burgenlandMitWohnsitz => decide (l = .burgenland) && w.weitererWohnsitz
  | .kurzInTirolVorarlberg => decide (l = .tirol ∨ l = .vorarlberg) && w.nurVoruebergehend
  | .wienUndNichtOesterreich => decide (l = .wien) && (w.staatsangehoerigkeit != .oesterreich)
  | .euBurgenlandOhneEintragung => decide (l = .burgenland) && (w.staatsangehoerigkeit != .oesterreich) && !w.eingetragen

/-- Die Enden. -/
inductive Ergebnis where
  | ja
  | nein
  | nurBezirk
  deriving DecidableEq, Repr

/-- Der Baum: ein Ende oder eine Frage mit zwei Teilbäumen. -/
inductive Baum where
  | blatt (e : Ergebnis)
  | frage (f : Frage) (ja nein : Baum)

/-- Den Fragen folgen. -/
def auswerten (l : Bundesland) (w : Waehler) : Baum → Ergebnis
  | .blatt e => e
  | .frage f j n => if antwort l w f then auswerten l w j else auswerten l w n

/-- Ab „Ja, Sie haben dort einen Wohnsitz, der zählt“. -/
def nachWohnsitz : Baum :=
  .frage .euBurgenlandOhneEintragung (.blatt .nein)
    (.frage .kurzInTirolVorarlberg (.blatt .nein) (.frage .wienUndNichtOesterreich (.blatt .nurBezirk) (.blatt .ja)))

/-- Der Baum. -/
def baum : Baum :=
  .frage .alter16
    (.frage .staatOderEu
      (.frage .hauptwohnsitz nachWohnsitz (.frage .burgenlandMitWohnsitz nachWohnsitz (.blatt .nein)))
      (.blatt .nein))
    (.blatt .nein)

/-- Was die Module sagen. -/
def nachModulen (l : Bundesland) (w : Waehler) : Ergebnis :=
  if Uebersicht.gemeindeWaehlt l w then .ja
  else if l = .wien && WrGWO.Wahlrecht.wahlberechtigtBezirk w then .nurBezirk
  else .nein

/-- Alle geprüften Lagen. -/
def lagen : List Waehler :=
  [15, 16].flatMap fun a =>
    [Staatsangehoerigkeit.oesterreich, .euMitgliedstaat, .andere].flatMap fun s =>
      [Wohnsitzlage.haupt, .ohneHaupt true none, .ohneHaupt false none].flatMap fun p =>
        [true, false].flatMap fun e =>
          [true, false].map fun v => ⟨a, s, p, e, false, v⟩

/-- **Satz (Baum und Module):** In jeder der geprüften Lagen und in jedem Land führt der Baum zu dem, was die Module sagen. -/
theorem baum_wie_module : ∀ l ∈ Landesverfassung.Tabelle.alleLaender, ∀ w ∈ lagen,
    auswerten l w baum = nachModulen l w := by
  decide +kernel

/-- Adresse eines Landesgesetzes im RIS. -/
def risLand (dok : String) : String :=
  "https://www.ris.bka.gv.at/Dokumente/Landesnormen/" ++ dok ++ "/" ++ dok ++ ".html"

def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (ris : String := "") : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.Wahlen.Uebersicht decl, ris }

/-- Die Knoten. -/
def diagrammKnoten : List Knoten :=
  [ knoten "alter16" "Sind Sie am Wahltag\nmindestens 16?" .anfang `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt,
    knoten "staatOderEu" "Sind Sie Österreicherin,\nÖsterreicher oder\nUnionsbürger?" .zwischen
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt,
    knoten "hauptwohnsitz" "Haben Sie Ihren\nHauptwohnsitz\nin der Gemeinde?" .zwischen
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt,
    knoten "burgenlandMitWohnsitz" "Burgenland: Haben Sie\ndort einen weiteren Wohnsitz,\nder zählt?" .zwischen
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt (risLand "LBG40028842"),
    knoten "kurzInTirolVorarlberg" "Tirol oder Vorarlberg:\nunter einem Jahr und\nnur vorübergehend da?" .zwischen
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt,
    knoten "wienUndNichtOesterreich" "Wien, aber nicht\nösterreichisch?" .zwischen
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt (risLand "LWI40005972"),
    knoten "euBurgenlandOhneEintragung" "Burgenland, Unionsbürger:\nweder in der Wählerevidenz\nnoch (Zweitwohnsitz) bis zum\nStichtag beantragt?" .zwischen
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt (risLand "LBG40024267"),
    knoten "ja" "Ja, wenn Sie am Stichtag\nim Wählerverzeichnis stehen\nund kein Gericht Sie\nausgeschlossen hat." .erfuellt
      `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt,
    knoten "nurBezirk" "Gemeinderat: nein.\nBezirksvertretung: ja." .ende `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt
      (risLand "LWI40005972"),
    knoten "nein" "Nein." .verletzt `AustrianLawLean.Wahlen.Uebersicht.gemeindeWaehlt ]

/-- Das Bild. -/
def diagramm : Diagramm where
  titel := "Darf ich in meiner\nGemeinde wählen?"
  richtung := .obenUnten
  knoten := diagrammKnoten
  kanten :=
    [ { von := "alter16", nach := "staatOderEu", beschriftung := "ja" },
      { von := "alter16", nach := "nein", beschriftung := "nein" },
      { von := "staatOderEu", nach := "hauptwohnsitz", beschriftung := "ja" },
      { von := "staatOderEu", nach := "nein", beschriftung := "nein" },
      { von := "hauptwohnsitz", nach := "euBurgenlandOhneEintragung", beschriftung := "ja" },
      { von := "hauptwohnsitz", nach := "burgenlandMitWohnsitz", beschriftung := "nein" },
      { von := "burgenlandMitWohnsitz", nach := "euBurgenlandOhneEintragung", beschriftung := "ja" },
      { von := "burgenlandMitWohnsitz", nach := "nein", beschriftung := "nein" },
      { von := "kurzInTirolVorarlberg", nach := "nein", beschriftung := "ja" },
      { von := "kurzInTirolVorarlberg", nach := "wienUndNichtOesterreich", beschriftung := "nein" },
      { von := "wienUndNichtOesterreich", nach := "nurBezirk", beschriftung := "ja" },
      { von := "wienUndNichtOesterreich", nach := "ja", beschriftung := "nein" },
      { von := "euBurgenlandOhneEintragung", nach := "nein", beschriftung := "ja" },
      { von := "euBurgenlandOhneEintragung", nach := "kurzInTirolVorarlberg", beschriftung := "nein" } ]

def Frage.kennung : Frage → String
  | .alter16 => "alter16"
  | .staatOderEu => "staatOderEu"
  | .hauptwohnsitz => "hauptwohnsitz"
  | .burgenlandMitWohnsitz => "burgenlandMitWohnsitz"
  | .kurzInTirolVorarlberg => "kurzInTirolVorarlberg"
  | .wienUndNichtOesterreich => "wienUndNichtOesterreich"
  | .euBurgenlandOhneEintragung => "euBurgenlandOhneEintragung"

def Baum.kennung : Baum → String
  | .blatt .ja => "ja"
  | .blatt .nein => "nein"
  | .blatt .nurBezirk => "nurBezirk"
  | .frage f _ _ => f.kennung

def Baum.teilbaeume : Baum → List Baum
  | .blatt e => [.blatt e]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- **Satz (Bild und Baum):** Zu jeder Frage führt für ‚ja‘ und ‚nein‘ ein Pfeil zum Teilbaum, mit dem der Prüfer weiterrechnet. -/
theorem antworten_haben_pfeile :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage _ j n => hatKante diagramm t.kennung j.kennung && hatKante diagramm t.kennung n.kennung) = true := by
  decide +kernel

end AustrianLawLean.Wahlen.DiagrammGemeinde
