import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ZPO.DiagrammVerweiseDaten

/-!
# Welche Module der ZPO aufeinander verweisen (Diagramm)

Dieses Modul zitiert keine Norm. Es zeichnet die **Verweise zwischen den Modulen** der ZPO (`AustrianLawLean/ZPO/`) als Diagramm (DOT, `Grundlagen/Diagramm.lean`) für die Seite
‚Zivilprozess (ZPO)‘ der Webseite. Die Daten (`DiagrammVerweiseDaten.lean`) sind **erzeugt** von `tools/zpo_verweise.py`, nicht von Hand geschrieben: Welche Paragraphen ein Modul
modelliert, steht in seiner Zeile `-- Modultabelle:`; welcher Paragraph welchen zitiert, liest `tools/verweisgraph.py` aus dem Text der ZPO (nur sichere Verweise). Eine Kante von `a`
nach `b` heißt: Ein Paragraph, den `a` modelliert, zitiert einen Paragraphen, den `b` modelliert.

Das ist eine Darstellung von **Textverweisen**, keine Aussage über Rechtsfolgen und keine Aussage darüber, welches Lean-Modul welches importiert (die Importe stehen in den Dateien selbst;
sie bilden bei den Paketen der ZPO oft eine Kette, die mit dem Inhalt nichts zu tun hat).

## Befunde

* **Die Daten sind in sich stimmig (`verweise_wohlgeformt`, `module_ohne_doppel`, `verweise_ohne_doppel`):** Jeder Verweis verbindet zwei verschiedene, vorhandene Module; kein Modul und kein Paar kommt doppelt vor.
* **Das Diagramm zeichnet genau diese Daten (`diagramm_zaehlen`, `jeder_knoten_hat_kante`, `diagramm_wohlgeformt`):** Es hat einen Knoten je Modul mit mindestens einem Verweis und eine Kante je Verweis;
  die übrigen Module stehen in `ohneVerweis` (und auf der Seite als Liste).
* **Jeder Knoten ist ein Link (`diagramm_verlinkt`):** auf die Seite des Moduls in der API-Dokumentation, mit einem zweiten Link auf den ersten Paragraphen im RIS.

## Nicht modelliert

* Verweise auf andere Gesetze (JN, EO, ABGB …) und Verweise innerhalb eines Moduls; nicht aufgelöste oder unsichere Verweise (`tools/verweisgraph.py` nennt sie).
* Module ohne Zeile `-- Modultabelle:` (die Diagramm-Module dieser Seite selbst).
* Ob die Daten dem heutigen Stand entsprechen, prüft nicht dieses Modul, sondern `python3 tools/zpo_verweise.py --pruefen` (liest den Zwischenspeicher des RIS-Textes) im Gate.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Verweise zwischen den Modulen der ZPO als Diagramm (Daten erzeugt aus den Modultabellen und den Textverweisen der ZPO), Links auf die Module und das RIS | `verweise_wohlgeformt`, `diagramm_zaehlen`, `jeder_knoten_hat_kante`, `diagramm_verlinkt`

namespace AustrianLawLean.ZPO.DiagrammVerweise

open Grundlagen.Diagramm Grundlagen.DiagrammLinks DiagrammVerweiseDaten

/-- Die Namen aller Module der Daten. -/
def moduleNamen : List String := module.map (·.name)

/-- **Satz (kein Modul doppelt):** Die Namen der Module sind verschieden. -/
theorem module_ohne_doppel : moduleNamen.Nodup := by decide +kernel

/-- **Satz (die Verweise sind stimmig):** Jeder Verweis verbindet zwei verschiedene Module der Daten, und die Zahl der Paare ist mindestens eins. -/
theorem verweise_wohlgeformt :
    verweise.all (fun v => v.von != v.nach && moduleNamen.contains v.von && moduleNamen.contains v.nach && decide (0 < v.anzahl)) = true := by decide +kernel

/-- Kommt jedes Element nur einmal vor? Als `Bool`, weil der Kern das mit viel weniger Speicher rechnet als die Entscheidbarkeit von `List.Nodup`. -/
def paarweiseVerschieden {α : Type} [BEq α] : List α → Bool
  | [] => true
  | a :: l => !l.contains a && paarweiseVerschieden l

private theorem nodup_of_paarweiseVerschieden {α : Type} [BEq α] [LawfulBEq α] (l : List α) (h : paarweiseVerschieden l = true) : l.Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons a l ih =>
    simp only [paarweiseVerschieden, Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem, decide_eq_false_iff_not] at h
    exact List.nodup_cons.mpr ⟨h.1, ih h.2⟩

/-- **Satz (kein Paar doppelt):** Zu jedem Paar (von, nach) gibt es höchstens einen Verweis. -/
theorem verweise_ohne_doppel : (verweise.map (fun v => (v.von, v.nach))).Nodup :=
  nodup_of_paarweiseVerschieden _ (by decide +kernel)

/-- Die Namen der Module, die an mindestens einem Verweis beteiligt sind (zitierend oder zitiert). -/
def mitVerweis : List String :=
  ((verweise.map (·.von)) ++ (verweise.map (·.nach))).eraseDups

/-- Die Module ohne Verweis zu oder von einem anderen Modul der ZPO. -/
def ohneVerweis : List Modul := module.filter fun m => !mitVerweis.contains m.name

/-- Der Link auf die Seite eines Moduls der ZPO in der API-Dokumentation. -/
def modulSeite (name : String) : String := seite (Lean.Name.mkStr `AustrianLawLean.ZPO name)

/-- Der Knoten eines Moduls: Beschriftung (Kurzform der Bestimmungen, Modulname), Link auf die Seite des Moduls, zweiter Link auf den ersten Paragraphen im RIS. -/
def Modul.knoten (m : Modul) : Knoten :=
  { id := m.name, beschriftung := m.kurz ++ "\n" ++ m.name, art := .zwischen, url := modulSeite m.name, ris := risUrl m.nor }

/-- Die Kante eines Verweises: beschriftet mit der Zahl der Paare, wenn es mehr als eines ist. Der Hinweistext des Browsers ist die Beschriftung. -/
def Verweis.kante (v : Verweis) : Kante :=
  { von := v.von, nach := v.nach, beschriftung := if v.anzahl = 1 then v.beispiel else s!"{v.anzahl}×, z. B. {v.beispiel}" }

/-- Das Diagramm: ein Knoten je Modul mit mindestens einem Verweis, eine Kante je Verweis. -/
def verweisDiagramm : Diagramm where
  titel := "Verweise zwischen den Modulen der ZPO"
  richtung := .linksRechts
  knoten := (module.filter fun m => mitVerweis.contains m.name).map Modul.knoten
  kanten := verweise.map Verweis.kante

private theorem filter_add_not {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter fun x => !p x).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : p a <;> simp [List.filter, h] <;> omega

set_option maxRecDepth 20000 in
/-- **Satz (das Diagramm zeichnet die Daten):** Es hat eine Kante je Verweis und einen Knoten je Modul mit Verweis, und mit den Modulen ohne Verweis zusammen sind es alle Module. -/
theorem diagramm_zaehlen :
    verweisDiagramm.kanten.length = verweise.length ∧
    verweisDiagramm.knoten.length + ohneVerweis.length = module.length := by
  refine ⟨by simp [verweisDiagramm], ?_⟩
  simp only [verweisDiagramm, ohneVerweis, List.length_map]
  exact filter_add_not (fun m => mitVerweis.contains m.name) module

/-- **Satz (jeder Knoten hat eine Kante):** Jeder Knoten des Diagramms ist Anfang oder Ende einer Kante (keine Knoten ohne Verweis). -/
theorem jeder_knoten_hat_kante :
    verweisDiagramm.knoten.all (fun k => verweisDiagramm.kanten.any fun e => e.von == k.id || e.nach == k.id) = true := by decide +kernel

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem diagramm_verlinkt : alleKnotenVerlinkt verweisDiagramm = true := by decide +kernel

/-- **Satz (das Diagramm ist wohlgeformt):** eindeutige Kennungen, jede Kante verbindet vorhandene Knoten. -/
theorem diagramm_wohlgeformt : verweisDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.ZPO.DiagrammVerweise
