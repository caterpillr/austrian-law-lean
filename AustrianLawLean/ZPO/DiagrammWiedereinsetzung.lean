import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung

/-!
# Wiedereinsetzung in den vorigen Stand (§§ 146, 148 ZPO) als Diagramm

Dieses Modul **ändert `ZPO/VersaeumungWiedereinsetzung.lean` nicht**. Es zeichnet die Prüfung `wiedereinsetzungPflicht` als Entscheidungsbaum (DOT, `Grundlagen/Diagramm.lean`) für die Seite
‚Zivilprozess (ZPO)‘ der Webseite und rechnet für einen Antrag den **Weg** durch das Diagramm aus. Der Rechtstext (§ 146 `NOR12020279`, § 148 `NOR12020281`; RIS, Fassung vom 16. Dezember 2026)
und die Rechtsprechung stehen in `ZPO/VersaeumungWiedereinsetzung.lean`; hier kommt keine neue Rechtsquelle hinzu und keine Rechtsfolge, die dort nicht schon steht.

## Das Diagramm

`wiedereinsetzungDiagramm` hat einen Anfang (das Hindernis ist weggefallen), die **Frist von 14 Tagen** für den Antrag (§ 148 Abs 2; gestrichelte Kante, aus `wiedereinsetzungsfristEnde`)
und drei Entscheidungsknoten in der Reihenfolge der Funktion `wiedereinsetzungPflicht`:

* `unzureichend`: Ist der Antrag ausschließlich auf Umstände gestützt, die das Gericht schon für unzureichend befunden hat, die Frist zu verlängern oder die Tagsatzung zu erstrecken
  (§ 146 Abs 2)? Dann `ausgeschlossen` (rot); feststehend schlägt offen.
* `voraussetzung`: Waren die Partei verhindert, der Ausschluss die Folge und bestimmt das Gesetz nichts anderes (§ 146 Abs 1 Satz 1)? Nein: `nichtGeregelt` (grau), kein ‚nein‘.
* `wertung`: die **dreiwertige** Entscheidung: Das Hindernis war ein unvorhergesehenes oder unabwendbares Ereignis (`Wertung`) und das Verschulden hindert die Bewilligung nicht
  (kein Verschulden oder minderer Grad des Versehens: `ja`; höherer Grad: `offen`, Satz 2 sagt dazu nichts). `ja`: `besteht` (grün, die Wiedereinsetzung ist zu bewilligen),
  `nein`: `nichtGeregelt`, `offen`: `offen` (gelb).

Die Endknoten sind die Ausgänge von `Ausgang`: grün `besteht`, rot `ausgeschlossen`, grau `nichtGeregelt`, gelb `offen`.

## Befunde

* **Der Weg endet im Ergebnis (`weg_endet_im_ergebnis`):** Das letzte Element von `weg a` ist der Endknoten von `wiedereinsetzungPflicht a`, für jeden Antrag.
* **Jeder Weg ist ein Weg im Diagramm (`weg_folgt_kanten`)** und **jeder Endknoten ist erreichbar (`endknoten_erreichbar`).**
* **Jeder Knoten ist ein Link (`wiedereinsetzung_verlinkt`)** auf die Deklaration, die ihn rechnet, mit einem zweiten Link auf den Text im RIS.
* **Die Frist des Diagramms ist die der Funktion (`antragsfrist_diagramm`):** Die Beschriftung der Kante nennt `wiedereinsetzungsfristTage`, und für jeden Kalender und jeden Tag des Wegfalls ist
  `wiedereinsetzungsfristEnde` das Ende einer Tagesfrist dieser Länge (`Bevollmaechtigte34.tagesfristEnde`, mit dem Neubeginn 2020).

## Nicht modelliert

* Alles, was `ZPO/VersaeumungWiedereinsetzung.lean` nicht modelliert; hier insbesondere die Rechtzeitigkeit des Antrags (`antragRechtzeitig`: Einlangen beim richtigen Gericht), die Reihenfolge mit einem Rechtsmittel
  (`zuerstRechtsmittel`) und § 147 (Zurückweisung, Abweisung); sie stehen im Diagramm nicht als Knoten, sondern nur als Beschriftung der Frist.
* Das Diagramm ist eine Darstellung, keine zweite Prüfung: Gerechnet wird in `wiedereinsetzungPflicht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wiedereinsetzung (§§ 146, 148 ZPO) als Diagramm mit der Antragsfrist von 14 Tagen und dem dreiwertigen Entscheidungsbaum von `VersaeumungWiedereinsetzung.wiedereinsetzungPflicht`, Links auf Code und RIS | `weg_endet_im_ergebnis`, `weg_antworten`, `weg_folgt_kanten`, `endknoten_erreichbar`, `antragsfrist_diagramm`, `wiedereinsetzung_verlinkt`

namespace AustrianLawLean.ZPO.DiagrammWiedereinsetzung

open Grundlagen.Diagramm Grundlagen.DiagrammLinks Grundlagen.Wertung VersaeumungWiedereinsetzung
open Grundlagen.Fristende (Fristkalender)
open AVG.Fristen (Tag)
open Prozessfaehigkeit (Ausgang)

/-- Ein Knoten mit Link auf eine Deklaration von `VersaeumungWiedereinsetzung` und auf die Bestimmung im RIS. -/
private def kn (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } `AustrianLawLean.ZPO.VersaeumungWiedereinsetzung decl nor

/-- Die Länge der Frist für den Antrag auf Wiedereinsetzung in Tagen (§ 148 Abs 2). -/
def wiedereinsetzungsfristTage : Nat := 14

/-- **Satz (die Frist des Diagramms ist die der Funktion):** Das Ende der Frist ist für jeden Kalender und jeden Tag des Wegfalls das Ende einer Tagesfrist von
    `wiedereinsetzungsfristTage` Tagen (mit dem Neubeginn am 1. Mai 2020 nach § 1 1. COVID-19-JuBG); die Beschriftung der Kante nennt genau diese Zahl. -/
theorem antragsfrist_diagramm (k : Fristkalender) (wegfall : Tag) :
    wiedereinsetzungsfristEnde k wegfall =
      AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.letzterTag (fun a => Bevollmaechtigte34.tagesfristEnde k a wiedereinsetzungsfristTage) wegfall := rfl

/-- Die Kennung des Endknotens zu einem Ausgang. -/
def Ausgang.knotenId : Ausgang → String
  | .besteht => "besteht"
  | .ausgeschlossen => "ausgeschlossen"
  | .nichtGeregelt => "nichtGeregelt"
  | .offen => "offen"

/-- Das Diagramm der Wiedereinsetzung (drei Entscheidungsknoten, ein Anfang, vier Endknoten, acht Kanten), aus `wiedereinsetzungPflicht`. -/
def wiedereinsetzungDiagramm : Diagramm where
  titel := "Wiedereinsetzung in den vorigen Stand (§§ 146, 148 ZPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "wegfall" "Hindernis weggefallen\n(Versäumung war eingetreten)" .anfang ``VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde "NOR12020281",
      kn "unzureichend" "Antrag nur auf Umstände gestützt, die\ndas Gericht schon für unzureichend befand?\n(§ 146 Abs 2)" .zwischen
        ``VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag.ausschliesslichAufBereitsUnzureichendeUmstaendeGestuetzt "NOR12020279",
      kn "voraussetzung" "Partei verhindert, Ausschluss als Folge,\nGesetz bestimmt nichts anderes?\n(§ 146 Abs 1 Satz 1)" .zwischen
        ``VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag.verhindert "NOR12020279",
      kn "wertung" "unvorhergesehenes oder unabwendbares Ereignis\nund Verschulden hindert nicht?\n(Wertungen, § 146 Abs 1 Satz 1 und 2)" .zwischen
        ``VersaeumungWiedereinsetzung.verschuldenHindertNicht "NOR12020279",
      kn "besteht" "besteht:\nWiedereinsetzung zu bewilligen" .erfuellt ``VersaeumungWiedereinsetzung.wiedereinsetzungPflicht "NOR12020279",
      kn "ausgeschlossen" "ausgeschlossen:\nnicht zu bewilligen (Abs 2)" .verletzt ``VersaeumungWiedereinsetzung.wiedereinsetzungPflicht "NOR12020279",
      kn "nichtGeregelt" "nicht geregelt:\nAbs 1 ordnet nichts an" .ende ``VersaeumungWiedereinsetzung.wiedereinsetzungPflicht "NOR12020279",
      kn "offen" "offen:\nhängt von den Wertungen ab" .offen ``VersaeumungWiedereinsetzung.wiedereinsetzungPflicht "NOR12020279" ]
  kanten :=
    [ { von := "wegfall", nach := "unzureichend", beschriftung := s!"Antrag binnen {wiedereinsetzungsfristTage} Tagen\n(§ 148 Abs 2)", frist := true,
        url := docs `AustrianLawLean.ZPO.VersaeumungWiedereinsetzung ``VersaeumungWiedereinsetzung.wiedereinsetzungsfristEnde },
      { von := "unzureichend", nach := "ausgeschlossen", beschriftung := "ja" },
      { von := "unzureichend", nach := "voraussetzung", beschriftung := "nein" },
      { von := "voraussetzung", nach := "nichtGeregelt", beschriftung := "nein" },
      { von := "voraussetzung", nach := "wertung", beschriftung := "ja" },
      { von := "wertung", nach := "besteht", beschriftung := "ja" },
      { von := "wertung", nach := "nichtGeregelt", beschriftung := "nein" },
      { von := "wertung", nach := "offen", beschriftung := "offen" } ]

/-- Der Weg durch `wiedereinsetzungDiagramm` für einen Antrag: die Kennungen der Knoten, in der Reihenfolge der Prüfung. Er folgt dem Fallunterschied von `wiedereinsetzungPflicht`. -/
def weg (a : Wiedereinsetzungsantrag) : List String :=
  if a.ausschliesslichAufBereitsUnzureichendeUmstaendeGestuetzt then ["wegfall", "unzureichend", "ausgeschlossen"]
  else if a.gesetzBestimmtAnderes || !a.verhindert || !a.ausschlussAlsFolge then ["wegfall", "unzureichend", "voraussetzung", "nichtGeregelt"]
  else match Wertung.und a.ereignis (verschuldenHindertNicht a.verschulden) with
    | .ja => ["wegfall", "unzureichend", "voraussetzung", "wertung", "besteht"]
    | .nein => ["wegfall", "unzureichend", "voraussetzung", "wertung", "nichtGeregelt"]
    | .offen => ["wegfall", "unzureichend", "voraussetzung", "wertung", "offen"]

/-- **Satz (der Weg endet im Ergebnis):** Das letzte Element von `weg a` ist der Endknoten des Ausgangs von `wiedereinsetzungPflicht a`, für jeden Antrag. -/
theorem weg_endet_im_ergebnis (a : Wiedereinsetzungsantrag) :
    (weg a).getLast? = some (Ausgang.knotenId (wiedereinsetzungPflicht a)) := by
  unfold weg wiedereinsetzungPflicht
  split <;> try rfl
  split <;> try rfl
  generalize Wertung.und a.ereignis (verschuldenHindertNicht a.verschulden) = w
  cases w <;> rfl

/-- Der Text einer Wertung als Beschriftung der Kante (‚ja‘, ‚nein‘, ‚offen‘). -/
def wertungText : Wertung → String
  | .ja => "ja"
  | .nein => "nein"
  | .offen => "offen"

/-- Die Antworten auf die Fragen der Knoten entlang des Weges, aus den Bedingungen der Funktion: ‚ja‘ bei `unzureichend` heißt ausgeschlossen; bei `voraussetzung` führt ‚ja‘ weiter zur Wertung, ‚nein‘ zu
    ‚nicht geregelt‘; die Wertung selbst ist dreiwertig. -/
def antworten (a : Wiedereinsetzungsantrag) : List String :=
  if a.ausschliesslichAufBereitsUnzureichendeUmstaendeGestuetzt then ["ja"]
  else if a.gesetzBestimmtAnderes || !a.verhindert || !a.ausschlussAlsFolge then ["nein", "nein"]
  else ["nein", "ja", wertungText (Wertung.und a.ereignis (verschuldenHindertNicht a.verschulden))]

/-- **Satz (‚ja‘, ‚nein‘ und ‚offen‘ stehen an der richtigen Kante):** Die Beschriftungen ‚ja‘, ‚nein‘ und ‚offen‘ der Kanten auf dem Weg, aus dem Diagramm gelesen, sind genau die Antworten auf die Bedingungen von
    `wiedereinsetzungPflicht` (`antworten`); die Frist an der ersten Kante ist keine Antwort. Der Text der Frage im Knoten ist nicht gebunden (nur über den Link zur Prüfung). -/
theorem weg_antworten (a : Wiedereinsetzungsantrag) : antwortenAufWeg wiedereinsetzungDiagramm (weg a) = antworten a := by
  unfold weg antworten
  split <;> try decide
  split <;> try decide
  cases Wertung.und a.ereignis (verschuldenHindertNicht a.verschulden) <;> decide

/-- **Satz (der Weg ist ein Weg im Diagramm):** Für jeden Antrag ist jedes aufeinanderfolgende Paar von `weg a` eine Kante von `wiedereinsetzungDiagramm`. -/
theorem weg_folgt_kanten (a : Wiedereinsetzungsantrag) : folgtKanten wiedereinsetzungDiagramm (weg a) = true := by
  unfold weg
  split <;> try decide
  split <;> try decide
  split <;> decide

/-- Jedes Ergebnis hat einen Endknoten im Diagramm. -/
theorem ausgang_endknoten (a : Ausgang) : Ausgang.knotenId a ∈ wiedereinsetzungDiagramm.endknoten.map (·.id) := by
  cases a <;> decide

/-- Ein Antrag, bei dem alle Voraussetzungen vorliegen: verhindert, Ausschluss als Folge, das Ereignis steht fest, kein Verschulden (Wertungen als `ja` angenommen, Beispiel). -/
def muster : Wiedereinsetzungsantrag :=
  { verhindert := true, ausschlussAlsFolge := true, ereignis := .ja, verschulden := .keines,
    gesetzBestimmtAnderes := false, ausschliesslichAufBereitsUnzureichendeUmstaendeGestuetzt := false }

/-- Vier Anträge, einer je Endknoten. -/
def belege : List Wiedereinsetzungsantrag :=
  [ muster,
    { muster with ausschliesslichAufBereitsUnzureichendeUmstaendeGestuetzt := true },
    { muster with verhindert := false },
    { muster with ereignis := .offen } ]

/-- **Jeder Endknoten ist erreichbar:** Die vier Anträge von `belege` enden in den vier verschiedenen Endknoten des Diagramms. -/
theorem endknoten_erreichbar :
    belege.map (fun a => (weg a).getLast?) = (wiedereinsetzungDiagramm.endknoten.map (·.id)).map some := by decide

/-- Die Wertung allein führt auch zu `nichtGeregelt`: Steht das Ereignis nicht fest (`nein`), ist es der Knoten `nichtGeregelt`, nie `besteht`. -/
theorem wertung_nein_nicht_geregelt :
    (weg { muster with ereignis := .nein }).getLast? = some "nichtGeregelt" ∧
    (weg { muster with verschulden := .hoehererGrad }).getLast? = some "offen" := by decide

/-- **Satz (jeder Knoten ist ein Link):** Jeder Knoten von `wiedereinsetzungDiagramm` hat einen Link, und die Kante der Frist ebenso. -/
theorem wiedereinsetzung_verlinkt :
    alleKnotenVerlinkt wiedereinsetzungDiagramm = true ∧
    (wiedereinsetzungDiagramm.kanten.filter (·.frist)).all (fun e => !e.url.isEmpty) = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem wiedereinsetzungDiagramm_wohlgeformt : wiedereinsetzungDiagramm.Wohlgeformt := by decide

/-- **Das Diagramm in Zahlen:** acht Knoten (vier Endknoten), acht Kanten; die DOT-Datei hat 6 + 8 + 8 = 22 Zeilen. -/
theorem wiedereinsetzungDiagramm_zaehlen :
    wiedereinsetzungDiagramm.knoten.length = 8 ∧ wiedereinsetzungDiagramm.endknoten.length = 4 ∧
    wiedereinsetzungDiagramm.kanten.length = 8 ∧ wiedereinsetzungDiagramm.zeilen.length = 22 := by decide +kernel

/-- Das Diagramm zum Beispiel: Ist das Ereignis nicht entschieden (`offen`), endet der Weg bei ‚offen‘. -/
def beispiel : Diagramm := markiere wiedereinsetzungDiagramm (weg { muster with ereignis := .offen })

end AustrianLawLean.ZPO.DiagrammWiedereinsetzung
