import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.StPO.DiagrammVerweiseDaten

/-!
# Welche Hauptstücke der StPO aufeinander verweisen (Diagramm)

Dieses Modul zitiert keine Norm. Es zeichnet die **Verweise zwischen den Hauptstücken** der StPO als Diagramm (DOT, `Grundlagen/Diagramm.lean`) für die Seite
‚Strafprozess (StPO)‘ der Webseite. Die Daten (`DiagrammVerweiseDaten.lean`) sind **erzeugt** von `tools/stpo_verweise.py`: Welcher Paragraph in welchem Hauptstück
steht, sagen die Überschriften des Gesetzes; welcher Paragraph welchen zitiert, liest `tools/verweisgraph.py` aus dem Text der StPO (nur sichere Verweise). Eine Kante von
`a` nach `b` heißt: Ein Paragraph von `a` zitiert einen Paragraphen von `b`.

Gezeichnet werden nur Kanten mit mindestens `schwelle` verschiedenen Paaren (zitierender, zitierter Paragraph), und keine, die von den Schlussbestimmungen ausgehen
(sie nennen beim Inkrafttreten und den Übergängen Paragraphen aus fast allen Hauptstücken). Die übrigen stehen in den Daten, nicht im Bild. Ein fehlender Pfeil heißt also
**nicht**, dass es keinen Verweis gibt.

## Befunde

* **Die Daten sind in sich stimmig (`verweise_wohlgeformt`, `abschnitte_ohne_doppel`, `verweise_ohne_doppel`):** Jeder Verweis verbindet zwei verschiedene, vorhandene Abschnitte.
* **Das Diagramm zeichnet genau die Verweise ab der Schwelle (`kanten_genau_ab_schwelle`, `jeder_knoten_hat_kante`, `diagramm_wohlgeformt`).**
* **Jeder Knoten ist ein Link (`diagramm_verlinkt`):** auf die Seite der StPO unter ‚Gesetze‘, mit einem zweiten Link auf den ersten Paragraphen im RIS.

## Nicht modelliert

* Verweise auf andere Gesetze und Verweise innerhalb eines Hauptstücks; nicht aufgelöste oder unsichere Verweise (`tools/verweisgraph.py` nennt sie).
* Übergangsartikel.
* Ob die Daten dem heutigen Stand entsprechen, prüft nicht dieses Modul, sondern `python3 tools/stpo_verweise.py --pruefen` (liest den Zwischenspeicher des RIS-Textes).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verweise zwischen den Hauptstücken der StPO als Diagramm (Daten erzeugt aus den Überschriften und den Textverweisen), Links auf die Gesetzesseite und das RIS | `verweise_wohlgeformt`, `kanten_genau_ab_schwelle`, `jeder_knoten_hat_kante`, `diagramm_verlinkt`

namespace AustrianLawLean.StPO.DiagrammVerweise

open Grundlagen.Diagramm Grundlagen.DiagrammLinks DiagrammVerweiseDaten

/-- Die Kennungen aller Abschnitte der Daten. -/
def abschnittNamen : List String := abschnitte.map (·.name)

/-- **Satz (kein Abschnitt doppelt).** -/
theorem abschnitte_ohne_doppel : abschnittNamen.Nodup := by decide +kernel

/-- **Satz (die Verweise sind stimmig):** Jeder Verweis verbindet zwei verschiedene Abschnitte der Daten, und die Zahl der Paare ist mindestens eins. -/
theorem verweise_wohlgeformt :
    verweise.all (fun v => v.von != v.nach && abschnittNamen.contains v.von && abschnittNamen.contains v.nach && decide (0 < v.anzahl)) = true := by decide +kernel

/-- **Satz (kein Paar doppelt):** Zu jedem Paar (von, nach) gibt es höchstens einen Verweis. -/
theorem verweise_ohne_doppel : (verweise.map (fun v => (v.von, v.nach))).Nodup := by decide +kernel

/-- Ab so vielen verschiedenen Paaren wird ein Verweis gezeichnet (Wahl der Darstellung, keine Norm). -/
def schwelle : Nat := 8

/-- Wird ein Verweis gezeichnet? Ab der Schwelle, und nicht von den Schlussbestimmungen (`t6`) aus. -/
def zeichnen (v : Verweis) : Bool := decide (schwelle ≤ v.anzahl) && v.von != "t6"

/-- Die gezeichneten Verweise. -/
def gezeichnet : List Verweis := verweise.filter zeichnen

/-- Die Abschnitte, die an mindestens einem gezeichneten Verweis beteiligt sind. -/
def mitPfeil : List String := ((gezeichnet.map (·.von)) ++ (gezeichnet.map (·.nach))).eraseDups

/-- Der Knoten eines Abschnitts: Link auf die Seite der StPO, zweiter Link auf den ersten Paragraphen im RIS. -/
def Abschnitt.knoten (a : Abschnitt) : Knoten :=
  stelle { id := a.name, beschriftung := a.beschriftung, art := .zwischen } "gesetze/stpo.html" a.nor

/-- Die Kante eines Verweises: beschriftet mit der Zahl der Paare. -/
def Verweis.kante (v : Verweis) : Kante :=
  { von := v.von, nach := v.nach, beschriftung := s!"{v.anzahl}×" }

/-- Das Diagramm: ein Knoten je Abschnitt mit gezeichnetem Verweis, eine Kante je gezeichnetem Verweis. -/
def verweisDiagramm : Diagramm where
  titel := "Verweise zwischen den Hauptstücken der StPO"
  richtung := .linksRechts
  knoten := (abschnitte.filter fun a => mitPfeil.contains a.name).map Abschnitt.knoten
  kanten := gezeichnet.map Verweis.kante

/-- **Satz (genau die Verweise ab der Schwelle):** Ein Verweis der Daten hat seine Kante im Diagramm genau dann, wenn er mindestens `schwelle` Paare zählt und nicht
von den Schlussbestimmungen ausgeht. -/
theorem kanten_genau_ab_schwelle :
    verweise.all (fun v => hatKante verweisDiagramm v.von v.nach == zeichnen v) = true := by decide +kernel

/-- **Satz (jeder Knoten hat eine Kante).** -/
theorem jeder_knoten_hat_kante :
    verweisDiagramm.knoten.all (fun k => verweisDiagramm.kanten.any fun e => e.von == k.id || e.nach == k.id) = true := by decide +kernel

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem diagramm_verlinkt : alleKnotenVerlinkt verweisDiagramm = true := by decide +kernel

/-- **Satz (das Diagramm ist wohlgeformt):** eindeutige Kennungen, jede Kante verbindet vorhandene Knoten. -/
theorem diagramm_wohlgeformt : verweisDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.StPO.DiagrammVerweise
