import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.AusfuehrungNichtigkeitsbeschwerde
import AustrianLawLean.StPO.BerufungOberlandesgericht

/-!
# Rechtsmittel gegen Urteile (StPO) als Diagramm

Dieses Modul **ändert kein Modul der StPO**. Es zeichnet für jeden Spruchkörper, welche Rechtsmittel gegen sein Urteil offenstehen (`Beendigung.anmeldefristTage`), mit welchen Fristen und an welches Gericht sie gehen
(`Rechtsmittelgerichte.rechtsmittelgericht`), als Diagramm (DOT, `Grundlagen/Diagramm.lean`) für die Seite ‚Strafprozess (StPO)‘. Der Rechtstext steht in den verlinkten Modulen.

## Befunde

* **Ein Rechtsmittel ist genau dann gezeichnet, wenn die Funktion eine Anmeldefrist nennt (`kanten_nur_mit_frist`)**; die Instanz am Ende jeder Kette ist die der Funktion (`instanz_kanten`), und darüber hinaus steht keine Kante im Bild (`kanten_genau`).
* **Die Nichtigkeitsbeschwerde gegen Urteile des Bezirksgerichts und des Einzelrichters ist kein Ausgang:** Sie ist nicht gezeichnet; die Nichtigkeitsgründe werden dort mit der Berufung geltend gemacht (Kantentext).
* **Ist außer über die Berufung auch über eine Nichtigkeitsbeschwerde zu entscheiden, entscheidet der Oberste Gerichtshof auch über die Berufung (`nb_und_berufung_an_ogh`)**, außer er geht nach § 285i vor.
* **Jeder Knoten ist ein Link (`rechtsmittel_verlinkt`).**

## Nicht modelliert

* Die Beschwerde gegen Beschlüsse, der Einspruch gegen Abwesenheitsurteile (§ 427 Abs 3), Wiederaufnahme und Erneuerung; die Ausnahmen der Fristläufe (Abwesenheit: Verständigung; Verlängerung) stehen in den Modulen, nicht im Bild.
  Die Ausführungsfristen beider Rechtsmittel sind vier Wochen und rücken auf den nächsten Werktag (§ 84 Abs 1 Z 3 und 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Rechtsmittel gegen Urteile nach Spruchkörper als Diagramm (Anmelde- und Ausführungsfrist, Instanz), Links auf Code und RIS | `kanten_nur_mit_frist`, `instanz_kanten`, `kanten_genau`, `nb_und_berufung_an_ogh`, `rechtsmittel_verlinkt`

namespace AustrianLawLean.StPO.DiagrammRechtsmittel

open Grundlagen.Diagramm Grundlagen.DiagrammLinks
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen (Gerichtsstufe)
open AustrianLawLean.StPO.Rechtsmittelgerichte (Rechtsmittelart rechtsmittelgericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Der Spruchkörper in der Einteilung von `Beendigung.Gericht` (Schöffen- und Geschworenengericht sind dort ein Fall). -/
def beendigungGericht : Hauptverfahrensgericht → Beendigung.Gericht
  | .bezirksgericht => .bezirksgericht
  | .landesgerichtEinzelrichter => .landesgerichtEinzelrichter
  | .schoeffengericht | .geschworenengericht => .landesgerichtKollegial

/-- Das Rechtsmittel in der Einteilung von `Beendigung.Rechtsmittel`. -/
def rechtsmittelArt : Rechtsmittelart → Beendigung.Rechtsmittel
  | .berufung => .berufung
  | .nichtigkeitsbeschwerde => .nichtigkeitsbeschwerde

/-- Die Anmeldefrist in Tagen, `none`, wenn das Rechtsmittel nicht zulässig ist. -/
def anmeldetage (g : Hauptverfahrensgericht) (r : Rechtsmittelart) : Option Nat :=
  Beendigung.anmeldefristTage (beendigungGericht g) (rechtsmittelArt r)

/-- Die Wochen der Frist zur Ausführung der Nichtigkeitsbeschwerde (§ 285 Abs 1). -/
def nbWochen : Nat := 4

/-- **Satz (die Frist der Nichtigkeitsbeschwerde ist die der Funktion).** -/
theorem nbWochen_diagramm (k : Grundlagen.Fristende.Fristkalender) (a : AVG.Fristen.Tag) (z : Option AVG.Fristen.Tag) :
    AusfuehrungNichtigkeitsbeschwerde.nichtigkeitsbeschwerdeAusfuehrungEnde k a z =
      Fristberechnung84.wochenfristEnde k (AusfuehrungNichtigkeitsbeschwerde.ausfuehrungsbeginn a z) nbWochen := rfl

/-- Die Kennung des Urteilsknotens. -/
def urteilKnoten : Hauptverfahrensgericht → String
  | .bezirksgericht => "ubg"
  | .landesgerichtEinzelrichter => "uer"
  | .schoeffengericht => "usg"
  | .geschworenengericht => "ugg"

/-- Die Kennung des Knotens ‚angemeldet‘ für Gericht und Rechtsmittel (Schöffen- und Geschworenengericht teilen sich die Knoten). -/
def angemeldetKnoten (g : Hauptverfahrensgericht) : Rechtsmittelart → String
  | .berufung => match g with
    | .bezirksgericht => "bber"
    | .landesgerichtEinzelrichter => "eber"
    | _ => "kber"
  | .nichtigkeitsbeschwerde => "knb"

/-- Die Kennung der Instanz. -/
def instanzKnoten : Gerichtsstufe → String
  | .bezirksgericht => "bg"
  | .landesgericht => "lg"
  | .oberlandesgericht => "olg"
  | .obersterGerichtshof => "ogh"

private def kn (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } modul decl nor

private def urteil (id text nor : String) : Knoten :=
  kn id text .anfang `AustrianLawLean.StPO.Beendigung ``Beendigung.anmeldefristTage nor

private def ber (id text nor : String) : Knoten :=
  kn id text .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.ausfuehrungsfristEnde nor

/-- Die Frist in Worten, wie das Gesetz sie nennt (drei Tage). -/
def tageWort (n : Nat) : String := if n = 3 then "drei" else toString n

/-- Was das Rechtsmittel gegen dieses Urteil angreifen kann: Gegen Urteile des Bezirksgerichts und des Einzelrichters geht die Berufung auch wegen Nichtigkeitsgründen (§ 464 Z 1, § 489 Abs 1), gegen Urteile
    des Schöffen- und Geschworenengerichts nur gegen Strafe und privatrechtliche Ansprüche (§ 283 Abs 1, § 346). -/
def rechtsmittelText (g : Hauptverfahrensgericht) : Rechtsmittelart → String
  | .nichtigkeitsbeschwerde => "Nichtigkeitsbeschwerde"
  | .berufung => match g with
    | .bezirksgericht | .landesgerichtEinzelrichter => "Berufung (auch wegen Nichtigkeit)"
    | .schoeffengericht | .geschworenengericht => "Berufung (nur Strafe und Ansprüche)"

/-- Die Kante ‚Anmeldung‘: nur, wenn `anmeldetage` eine Frist nennt, sonst leer. -/
def anmeldeKanten (g : Hauptverfahrensgericht) (r : Rechtsmittelart) : List Kante :=
  match anmeldetage g r with
  | some n =>
    [{ von := urteilKnoten g, nach := angemeldetKnoten g r,
       beschriftung := rechtsmittelText g r ++ s!":\nanmelden binnen {tageWort n} Tagen ab\nVerkündung oder Verständigung", frist := true }]
  | none => []

/-- Der Text der Ausführungsfrist (§ 285 Abs 1, § 294 Abs 2, § 467 Abs 1). -/
def ausfuehrungsText : String := "Ausführung binnen vier Wochen ab\nAnmeldung oder späterer Zustellung\nder Urteilsabschrift"

/-- Die Kante ‚Ausführung‘ zur Instanz, je Gericht und Rechtsmittel einmal. Bei der Berufung am Kollegialgericht sagt sie, dass das Oberlandesgericht nur über die Berufung allein (oder nach § 285i) entscheidet. -/
def ausfuehrungsKante (g : Hauptverfahrensgericht) (r : Rechtsmittelart) : Kante :=
  { von := angemeldetKnoten g r, nach := instanzKnoten (rechtsmittelgericht g r),
    beschriftung := if r = .berufung ∧ rechtsmittelgericht g r = .oberlandesgericht ∧ angemeldetKnoten g r = "kber" then
      "Berufung allein (oder § 285i):\n" ++ ausfuehrungsText else ausfuehrungsText,
    frist := true }

/-- Die Beschriftung der Kante, mit der die Berufung neben der Nichtigkeitsbeschwerde an den Obersten Gerichtshof geht (§ 296 Abs 1). -/
def mitNbText : String := "neben Nichtigkeitsbeschwerde,\naußer § 285i (§ 296 Abs 1)"

/-- Das Diagramm: vier Urteile, die angemeldeten Rechtsmittel und die Instanzen. -/
def rechtsmittelDiagramm : Diagramm where
  titel := "Rechtsmittel gegen Urteile"
  richtung := .linksRechts
  knoten :=
    [ urteil "ubg" "Urteil des\nBezirksgerichts" "NOR40093569",
      urteil "uer" "Urteil des\nEinzelrichters (LG)" "NOR40181059",
      urteil "usg" "Urteil des\nSchöffengerichts" "NOR40267192",
      urteil "ugg" "Urteil des\nGeschworenengerichts" "NOR12036902",
      ber "bber" "Berufung angemeldet\n(§§ 466, 467)" "NOR40267205",
      ber "eber" "Berufung angemeldet\n(§ 489)" "NOR40181059",
      ber "kber" "Berufung angemeldet\n(§ 294)" "NOR40267194",
      kn "knb" "Nichtigkeitsbeschwerde\nangemeldet (§ 285)" .zwischen `AustrianLawLean.StPO.AusfuehrungNichtigkeitsbeschwerde
        ``AusfuehrungNichtigkeitsbeschwerde.nichtigkeitsbeschwerdeAusfuehrungEnde "NOR40124606",
      kn "lg" "Landesgericht\n(Senat)" .ende `AustrianLawLean.StPO.Rechtsmittelgerichte ``Rechtsmittelgerichte.rechtsmittelgericht "NOR40279849",
      kn "olg" "Oberlandesgericht" .ende `AustrianLawLean.StPO.Rechtsmittelgerichte ``Rechtsmittelgerichte.rechtsmittelgericht "NOR40263194",
      kn "ogh" "Oberster Gerichtshof" .ende `AustrianLawLean.StPO.Rechtsmittelgerichte ``Rechtsmittelgerichte.rechtsmittelgericht "NOR40050493" ]
  kanten :=
    anmeldeKanten .bezirksgericht .berufung ++ anmeldeKanten .bezirksgericht .nichtigkeitsbeschwerde ++
    anmeldeKanten .landesgerichtEinzelrichter .berufung ++ anmeldeKanten .landesgerichtEinzelrichter .nichtigkeitsbeschwerde ++
    anmeldeKanten .schoeffengericht .berufung ++ anmeldeKanten .schoeffengericht .nichtigkeitsbeschwerde ++
    anmeldeKanten .geschworenengericht .berufung ++ anmeldeKanten .geschworenengericht .nichtigkeitsbeschwerde ++
    [ ausfuehrungsKante .bezirksgericht .berufung, ausfuehrungsKante .landesgerichtEinzelrichter .berufung,
      ausfuehrungsKante .schoeffengericht .berufung, ausfuehrungsKante .schoeffengericht .nichtigkeitsbeschwerde,
      { von := "kber", nach := "ogh", beschriftung := mitNbText, linie := .gestrichelt } ]

/-- **Satz (Rechtsmittel nur mit Frist):** Die Kante vom Urteil zum angemeldeten Rechtsmittel steht genau dann im Bild, wenn `anmeldefristTage` eine Frist nennt. -/
theorem kanten_nur_mit_frist (g : Hauptverfahrensgericht) (r : Rechtsmittelart) :
    hatKante rechtsmittelDiagramm (urteilKnoten g) (angemeldetKnoten g r) = (anmeldetage g r).isSome := by
  cases g <;> cases r <;> decide +kernel

/-- **Satz (die Instanz ist die der Funktion):** Zu jedem zulässigen Rechtsmittel führt eine Kante vom angemeldeten Rechtsmittel zum Gericht `rechtsmittelgericht`. -/
theorem instanz_kanten (g : Hauptverfahrensgericht) (r : Rechtsmittelart) (h : (anmeldetage g r).isSome = true) :
    hatKante rechtsmittelDiagramm (angemeldetKnoten g r) (instanzKnoten (rechtsmittelgericht g r)) = true := by
  revert h
  cases g <;> cases r <;> decide +kernel

/-- Alle Kanten, die die Funktionen verlangen: je zulässigem Rechtsmittel die Anmeldung und der Weg zur Instanz, dazu die Kante des § 296 Abs 1. -/
def sollKanten : List (String × String) :=
  ([.bezirksgericht, .landesgerichtEinzelrichter, .schoeffengericht, .geschworenengericht] : List Hauptverfahrensgericht).flatMap (fun g =>
    ([.berufung, .nichtigkeitsbeschwerde] : List Rechtsmittelart).flatMap fun r =>
      if (anmeldetage g r).isSome then [(urteilKnoten g, angemeldetKnoten g r), (angemeldetKnoten g r, instanzKnoten (rechtsmittelgericht g r))] else []) ++ [("kber", "ogh")]

/-- Enthält das Diagramm genau die Kanten von `sollKanten`, jede einmal? -/
def kantenStimmen (d : Diagramm) : Bool :=
  let paare := d.kanten.map fun e => (e.von, e.nach)
  paare.all (sollKanten.contains ·) && sollKanten.all (paare.contains ·) && decide paare.Nodup

/-- **Satz (keine Kante zu viel, keine falsche, keine fehlt):** Jede Kante des Bildes ist eine, die die Funktionen verlangen, oder die des § 296 Abs 1, und jede davon steht genau einmal da. -/
theorem kanten_genau : kantenStimmen rechtsmittelDiagramm = true := by decide +kernel

/-- **Satz (Berufung neben der Nichtigkeitsbeschwerde):** Ohne Rückziehung und nicht zur Wahrung des Gesetzes entscheidet der Oberste Gerichtshof über die Berufung mit (`besteht`), außer nach § 285i ist das
    Oberlandesgericht zuständig; so sagen es die Beschriftungen der beiden Kanten von der angemeldeten Berufung. -/
theorem nb_und_berufung_an_ogh (w : Grundlagen.Wertung.Wertung) :
    BerufungOberlandesgericht.oghEntscheidetUeberBerufung true true false .keine w none = .besteht ∧
    BerufungOberlandesgericht.oghEntscheidetUeberBerufung true true false .keine w (some .oberlandesgericht) = .ausgeschlossen ∧
    kantenText rechtsmittelDiagramm "kber" "ogh" = mitNbText ∧
    kantenText rechtsmittelDiagramm "kber" "olg" = "Berufung allein (oder § 285i):\n" ++ ausfuehrungsText := by
  cases w <;> decide +kernel

/-- **Satz (Fristen):** Jede Anmeldefrist im Bild ist drei Tage. -/
theorem anmeldefristen_drei_tage (g : Hauptverfahrensgericht) (r : Rechtsmittelart) (n : Nat) (h : anmeldetage g r = some n) : n = 3 := by
  cases g <;> cases r <;> simp_all [anmeldetage, beendigungGericht, rechtsmittelArt, Beendigung.anmeldefristTage]

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem rechtsmittel_verlinkt : alleKnotenVerlinkt rechtsmittelDiagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem rechtsmittelDiagramm_wohlgeformt : rechtsmittelDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.StPO.DiagrammRechtsmittel
