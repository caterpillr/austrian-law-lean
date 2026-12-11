/-!
# Diagramm: Zustände und Übergänge als DOT-Text

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist reine Technik und liefert den Export für die Seite „Abläufe als
Diagramme“ der Webseite (AP 200): ein kleines Diagramm aus **Knoten** (Zustände) und **Kanten** (Übergänge, beschriftet mit einem
Ereignis oder einer Frist) und eine Funktion, die daraus einen Text im Format **DOT** (Graphviz) erzeugt. Das Programm `dot` zeichnet
den Text; das Repository enthält die fertigen SVG-Dateien (`site/dot/`), damit die Webseite beim Bau kein Graphviz braucht.

## Was modelliert ist

* **`Diagramm`:** Titel, Knotenliste, Kantenliste. Ein Knoten hat eine Kennung, eine Beschriftung und eine Knotenart (`Knotenart`:
  Anfang, Zwischenzustand, Endzustand erfüllt, verletzt, offen oder ohne Wertung); eine Kante hat Anfang, Ziel und Beschriftung und
  kann als Frist (gestrichelt) gekennzeichnet sein.
* **Erweiterungen (Stufenbau-Seite, rückwärtskompatibel):** Alle neuen Felder haben Voreinstellungen, die den bisherigen DOT-Text
  unverändert lassen. Ein Knoten kann eine eigene Füllfarbe haben (`Knoten.fuellung`), eine Kante eine Linienart (durchgezogen,
  gestrichelt, punktiert), eine Farbe, keine Pfeilspitze (`Spitze`) und „lose“ sein (`Halt`: bestimmt die Ebenen nicht, `constraint=false`) und von einer
  oder zu einer Gruppe führen (`vonGruppe`, `nachGruppe`). Ein Diagramm kann **Gruppen** haben (`Gruppe`: ein Rahmen mit Titel um
  Knoten, in DOT ein `cluster`) und eine Zeichenrichtung (`Richtung`, voreingestellt links nach rechts).
* **Export (`Diagramm.toDot`):** Eine Zeile je Knoten (`Knoten.zeile`, mit Füllfarbe nach Knotenart: Endzustände grün, rot, gelb, grau;
  doppelter Rand für jeden Endzustand; dicker Rand für den aktuellen Zustand), bei Gruppen eine Zeile `compound=true;` und eine Zeile je Gruppe
  (`Gruppe.zeile`) und eine Zeile je Kante (`Kante.zeile`). Anführungszeichen,
  Backslash und Zeilenumbruch in Beschriftungen werden maskiert (`maskiere`).
* **Wohlgeformt (`Diagramm.Wohlgeformt`):** Die Kennungen der Knoten sind verschieden, und jede Kante verbindet zwei vorhandene Knoten.

## Befunde

* **Der Export enthält jeden Knoten und jede Kante (`zeile_knoten_enthalten`, `zeile_kante_enthalten`, `zeilen_laenge`):** Die Zeilenliste
  hat genau 6 + Zahl der Knoten + Zahl der Kanten Zeilen (ohne Gruppen; mit Gruppen kommen ihre Zeilen dazu, `zeilen_laenge_mit_gruppen`,
  und jede Gruppe steht im Text, `zeile_gruppe_enthalten`).
* **Endzustände sind unterscheidbar gefärbt (`farbe_injektiv`):** Zwei Knotenarten haben genau dann dieselbe Füllfarbe, wenn sie gleich
  sind; erfüllt, verletzt, offen und „ohne Wertung“ sehen verschieden aus.

## Nicht modelliert

* Die Zeichnung selbst (Anordnung, Linienführung) macht `dot`; ob das Ergebnis gut lesbar ist, prüft kein Satz.
* Kein Parser für DOT und kein Beweis, dass `dot` den Text akzeptiert; `site/dot/*.svg` entsteht aus den Texten mit `dot` (siehe
  `tools/dot_export.sh`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen.Diagramm

/-- Die Art eines Knotens: Anfang, Zwischenzustand oder einer von vier Endzuständen (erfüllt, verletzt, offen, ohne Wertung). -/
inductive Knotenart where
  /-- Ausgangszustand. -/
  | anfang
  /-- Zustand, der weiterführt. -/
  | zwischen
  /-- Endzustand: erfüllt. -/
  | erfuellt
  /-- Endzustand: verletzt. -/
  | verletzt
  /-- Endzustand: nicht entschieden (offen). -/
  | offen
  /-- Endzustand ohne Wertung (etwa „nicht betroffen“): weder erfüllt noch verletzt noch offen. -/
  | ende
  deriving DecidableEq, Repr

/-- Ein Endzustand ist erfüllt, verletzt, offen oder ohne Wertung. -/
def Knotenart.istEnde : Knotenart → Bool
  | .erfuellt => true
  | .verletzt => true
  | .offen => true
  | .ende => true
  | .anfang => false
  | .zwischen => false

/-- Füllfarbe eines Knotens (helle Töne, dunkle Schrift): Anfang blau, Zwischenzustand hellgrau, erfüllt grün, verletzt rot, offen gelb,
    Endzustand ohne Wertung dunkleres Grau. -/
def Knotenart.farbe : Knotenart → String
  | .anfang => "#dbe9f7"
  | .zwischen => "#f2f2f2"
  | .erfuellt => "#c7e9c0"
  | .verletzt => "#f4b6b6"
  | .offen => "#ffe9a8"
  | .ende => "#d0d0d0"

/-- **Satz (Farben unterscheiden die Arten):** Haben zwei Knotenarten dieselbe Füllfarbe, sind sie gleich. -/
theorem farbe_injektiv (a b : Knotenart) (h : a.farbe = b.farbe) : a = b := by
  cases a <;> cases b <;> first | rfl | (exfalso; revert h; decide)

/-- Zeichenrichtung des Diagramms: von links nach rechts (Voreinstellung) oder von oben nach unten. -/
inductive Richtung where
  /-- Von links nach rechts (`rankdir=LR`). -/
  | linksRechts
  /-- Von oben nach unten (`rankdir=TB`). -/
  | obenUnten
  deriving DecidableEq, Repr

/-- Der DOT-Wert der Richtung. -/
def Richtung.dot : Richtung → String
  | .linksRechts => "LR"
  | .obenUnten => "TB"

/-- Linienart einer Kante (zusätzlich zu `Kante.frist`, die gestrichelt zeichnet). -/
inductive Linie where
  /-- Durchgezogen (Voreinstellung). -/
  | durchgezogen
  /-- Gestrichelt. -/
  | gestrichelt
  /-- Punktiert. -/
  | punktiert
  deriving DecidableEq, Repr

/-- Pfeilspitze einer Kante: mit (Voreinstellung) oder ohne (eine Beziehung ohne Richtung). -/
inductive Spitze where
  /-- Mit Pfeilspitze. -/
  | mit
  /-- Ohne Pfeilspitze (`dir=none`). -/
  | ohne
  deriving DecidableEq, Repr

/-- Ob eine Kante die Ebenen der Zeichnung bestimmt (Voreinstellung) oder lose danebensteht (`constraint=false`). -/
inductive Halt where
  /-- Die Kante bestimmt die Ebenen (Voreinstellung). -/
  | haltend
  /-- Die Kante bestimmt die Ebenen nicht. -/
  | lose
  deriving DecidableEq, Repr

/-- Ein Knoten: Kennung (im DOT-Text der Name), Beschriftung (Zeilenumbruch mit `\n`), Art; `aktuell` markiert den Zustand, in dem
    sich ein Ablauf zum Stichtag befindet (dicker Rand). -/
structure Knoten where
  /-- Kennung, eindeutig im Diagramm. -/
  id : String
  /-- Text im Knoten. -/
  beschriftung : String
  /-- Art des Knotens. -/
  art : Knotenart
  /-- Ist das der Zustand zum Stichtag? -/
  aktuell : Bool := false
  /-- Eigene Füllfarbe (HTML-Farbe); ohne Angabe gilt die Farbe der Knotenart. -/
  fuellung : Option String := none
  deriving Repr

/-- Eine Kante: Übergang von `von` nach `nach`, beschriftet mit dem Ereignis oder der Frist; `frist` zeichnet sie gestrichelt. -/
structure Kante where
  /-- Kennung des Ausgangsknotens. -/
  von : String
  /-- Kennung des Zielknotens. -/
  nach : String
  /-- Text an der Kante. -/
  beschriftung : String
  /-- Ist der Übergang der Ablauf einer Frist (gestrichelt)? -/
  frist : Bool := false
  /-- Linienart (gestrichelt und punktiert zeichnen die Kante entsprechend; `frist` zeichnet ebenfalls gestrichelt). -/
  linie : Linie := .durchgezogen
  /-- Pfeilspitze. -/
  spitze : Spitze := .mit
  /-- Eigene Farbe der Kante und ihrer Beschriftung (HTML-Farbe). -/
  farbe : Option String := none
  /-- Haltend oder lose: Eine lose Kante bestimmt die Ebenen der Zeichnung nicht (`constraint=false`). -/
  halt : Halt := .haltend
  /-- Die Kante beginnt am Rahmen dieser Gruppe (`ltail`; setzt Gruppen im Diagramm voraus). -/
  vonGruppe : Option String := none
  /-- Die Kante endet am Rahmen dieser Gruppe (`lhead`). -/
  nachGruppe : Option String := none
  deriving Repr

/-- Eine Gruppe: ein Rahmen mit Titel um eine Auswahl von Knoten (in DOT ein `cluster`). `knoten` sind Kennungen. -/
structure Gruppe where
  /-- Kennung der Gruppe (im DOT-Text mit dem Vorsatz `cluster_`). -/
  id : String
  /-- Titel des Rahmens. -/
  beschriftung : String
  /-- Kennungen der Knoten im Rahmen. -/
  knoten : List String
  /-- Farbe des Rahmens (HTML-Farbe). -/
  farbe : String := "#888888"
  /-- Linienart des Rahmens (gestrichelt und punktiert zeichnen entsprechend). -/
  rahmen : Linie := .durchgezogen
  deriving Repr

/-- Ein Diagramm: Titel, Knoten, Kanten. -/
structure Diagramm where
  /-- Überschrift der Zeichnung. -/
  titel : String
  /-- Die Zustände. -/
  knoten : List Knoten
  /-- Die Übergänge. -/
  kanten : List Kante
  /-- Rahmen um Knoten (Voreinstellung: keine). -/
  gruppen : List Gruppe := []
  /-- Zeichenrichtung (Voreinstellung: von links nach rechts). -/
  richtung : Richtung := .linksRechts
  deriving Repr

/-- Maskiert einen Text für ein Zeichenketten-Literal in DOT: Anführungszeichen, Backslash und Zeilenumbruch. -/
def maskiere (s : String) : String :=
  s.foldl (fun acc c =>
    if c == '"' then acc ++ "\\\""
    else if c == '\\' then acc ++ "\\\\"
    else if c == '\n' then acc ++ "\\n"
    else acc.push c) ""

/-- Die DOT-Zeile eines Knotens: Beschriftung, Füllfarbe nach Art, doppelter Rand für Endzustände, dicker Rand für den aktuellen
    Zustand. -/
def Knoten.zeile (k : Knoten) : String :=
  let rand := if k.art.istEnde then ", peripheries=2" else ""
  let dick := if k.aktuell then ", penwidth=3" else ""
  let farbe := k.fuellung.getD k.art.farbe
  s!"  \"{maskiere k.id}\" [label=\"{maskiere k.beschriftung}\", fillcolor=\"{maskiere farbe}\"{rand}{dick}];"

/-- Die DOT-Zeile einer Kante: Beschriftung, gestrichelt bei einer Frist oder Linienart gestrichelt, punktiert bei Linienart punktiert,
    dazu je nach Feldern ohne Pfeilspitze, Farbe, lose und Rahmen von und zu Gruppen. Mit den Voreinstellungen entsteht die bisherige Zeile. -/
def Kante.zeile (e : Kante) : String :=
  let stil := if e.frist || e.linie == .gestrichelt then ", style=dashed" else if e.linie == .punktiert then ", style=dotted" else ""
  let pfeil := if e.spitze == .ohne then ", dir=none" else ""
  let farbe := match e.farbe with
    | none => ""
    | some c => s!", color=\"{maskiere c}\", fontcolor=\"{maskiere c}\""
  let lose := if e.halt == .lose then ", constraint=false" else ""
  let vonG := match e.vonGruppe with
    | none => ""
    | some g => s!", ltail=\"cluster_{maskiere g}\""
  let nachG := match e.nachGruppe with
    | none => ""
    | some g => s!", lhead=\"cluster_{maskiere g}\""
  s!"  \"{maskiere e.von}\" -> \"{maskiere e.nach}\" [label=\"{maskiere e.beschriftung}\"{stil}{pfeil}{farbe}{lose}{vonG}{nachG}];"

/-- Die DOT-Zeile einer Gruppe: ein `subgraph cluster_…` mit Titel, Rahmenfarbe und den Knoten, in einer Zeile. -/
def Gruppe.zeile (g : Gruppe) : String :=
  let stil := match g.rahmen with
    | .durchgezogen => "rounded"
    | .gestrichelt => "rounded,dashed"
    | .punktiert => "rounded,dotted"
  let knoten := String.join (g.knoten.map fun k => s!" \"{maskiere k}\";")
  s!"  subgraph \"cluster_{maskiere g.id}\" \{ label=\"{maskiere g.beschriftung}\"; style=\"{stil}\"; color=\"{maskiere g.farbe}\"; fontname=\"Helvetica\";{knoten} }"

/-- Kopf des DOT-Textes (fünf Zeilen: Graph mit Namen, Richtung von links nach rechts, Voreinstellungen für Knoten und Kanten,
    Überschrift). -/
def Diagramm.kopf (d : Diagramm) : List String :=
  [s!"digraph \"{maskiere d.titel}\" \{",
   s!"  rankdir={d.richtung.dot};",
   "  node [shape=box, style=\"rounded,filled\", fontname=\"Helvetica\", fontsize=11];",
   "  edge [fontname=\"Helvetica\", fontsize=10];",
   s!"  label=\"{maskiere d.titel}\"; labelloc=t; fontname=\"Helvetica\";"]

/-- Die Zeilen der Gruppen: keine, wenn es keine Gruppen gibt; sonst `compound=true;` (damit Kanten am Rahmen enden können) und je eine
    Zeile je Gruppe. -/
def Diagramm.gruppenZeilen (d : Diagramm) : List String :=
  if d.gruppen.isEmpty then [] else "  compound=true;" :: d.gruppen.map Gruppe.zeile

/-- Alle Zeilen des DOT-Textes: Kopf, je eine Zeile je Knoten, die Zeilen der Gruppen, je eine Zeile je Kante, schließende Klammer. -/
def Diagramm.zeilen (d : Diagramm) : List String :=
  d.kopf ++ d.knoten.map Knoten.zeile ++ d.gruppenZeilen ++ d.kanten.map Kante.zeile ++ ["}"]

/-- Der DOT-Text: die Zeilen, getrennt und beendet durch Zeilenumbruch. Ausgabe: `dot -Tsvg` zeichnet ihn. -/
def Diagramm.toDot (d : Diagramm) : String :=
  "\n".intercalate d.zeilen ++ "\n"

/-- Die Endzustände eines Diagramms (erfüllt, verletzt, offen, ohne Wertung). -/
def Diagramm.endknoten (d : Diagramm) : List Knoten :=
  d.knoten.filter (fun k => k.art.istEnde)

/-- Wohlgeformt: verschiedene Kennungen, und jede Kante verbindet zwei vorhandene Knoten. -/
def Diagramm.Wohlgeformt (d : Diagramm) : Prop :=
  (d.knoten.map (·.id)).Nodup ∧ ∀ e ∈ d.kanten, e.von ∈ d.knoten.map (·.id) ∧ e.nach ∈ d.knoten.map (·.id)

instance (d : Diagramm) : Decidable d.Wohlgeformt := by unfold Diagramm.Wohlgeformt; infer_instance

/-- **Satz (Zeilenzahl mit Gruppen):** Der DOT-Text hat sechs Zeilen (fünf Kopfzeilen und die schließende Klammer) plus eine Zeile je Knoten plus
    eine Zeile je Kante plus die Zeilen der Gruppen. -/
theorem zeilen_laenge_mit_gruppen (d : Diagramm) :
    d.zeilen.length = 6 + d.knoten.length + d.kanten.length + d.gruppenZeilen.length := by
  simp only [Diagramm.zeilen, Diagramm.kopf, List.length_append, List.length_map, List.length_cons, List.length_nil]
  omega

/-- **Satz (Zeilenzahl):** Ohne Gruppen hat der DOT-Text sechs Zeilen (fünf Kopfzeilen und die schließende Klammer) plus eine Zeile je Knoten plus
    eine Zeile je Kante. -/
theorem zeilen_laenge (d : Diagramm) (h : d.gruppen = []) : d.zeilen.length = 6 + d.knoten.length + d.kanten.length := by
  have := zeilen_laenge_mit_gruppen d
  simp [Diagramm.gruppenZeilen, h] at this
  omega

/-- **Satz (kein Knoten geht verloren):** Die Zeile jedes Knotens steht im DOT-Text. -/
theorem zeile_knoten_enthalten (d : Diagramm) (k : Knoten) (h : k ∈ d.knoten) : k.zeile ∈ d.zeilen := by
  simp only [Diagramm.zeilen, List.mem_append, List.mem_map]
  exact Or.inl (Or.inl (Or.inl (Or.inr ⟨k, h, rfl⟩)))

/-- **Satz (keine Kante geht verloren):** Die Zeile jeder Kante steht im DOT-Text. -/
theorem zeile_kante_enthalten (d : Diagramm) (e : Kante) (h : e ∈ d.kanten) : e.zeile ∈ d.zeilen := by
  simp only [Diagramm.zeilen, List.mem_append, List.mem_map]
  exact Or.inl (Or.inr ⟨e, h, rfl⟩)

/-- **Satz (keine Gruppe geht verloren):** Die Zeile jeder Gruppe steht im DOT-Text. -/
theorem zeile_gruppe_enthalten (d : Diagramm) (g : Gruppe) (h : g ∈ d.gruppen) : g.zeile ∈ d.zeilen := by
  have hne : d.gruppen.isEmpty = false := by
    cases hg : d.gruppen with
    | nil => simp [hg] at h
    | cons _ _ => rfl
  have hg : g.zeile ∈ d.gruppenZeilen := by
    simp only [Diagramm.gruppenZeilen, hne]
    exact List.mem_cons_of_mem _ (List.mem_map_of_mem h)
  unfold Diagramm.zeilen
  exact List.mem_append_left _ (List.mem_append_left _ (List.mem_append_right _ hg))

end AustrianLawLean.Grundlagen.Diagramm
