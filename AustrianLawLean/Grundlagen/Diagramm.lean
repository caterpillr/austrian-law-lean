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
* **Links (seit 17. 12. 2026, Seite „Zivilprozess (ZPO)“):** Ein Knoten hat ein Feld `url` (Link auf eine Seite der Webseite, in DOT das Attribut `URL`) und
  ein Feld `ris` (zweiter Link auf den Text im RIS, in DOT ein Attribut `ris`, das Graphviz nicht zeichnet; die Seite liest es für ihre Verweistabelle), eine
  Kante ein Feld `url`. Alle drei sind voreingestellt leer, und **leer schreibt nichts in die DOT-Zeile**: Alle bisherigen DOT-Dateien bleiben Byte für Byte
  gleich (`knoten_zeile_ohne_link`, `kante_linkTeil_leer`; geprüft von `tools/dot_export.sh --pruefen`). Die Adresse ist relativ zur Wurzel der Webseite; die Seite
  setzt beim Einbetten die Basis davor (`site/build.py`).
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
* **Jede DOT-Zeile ist einzeilig, und die Ränder entsprechen den Feldern (`maskiere_kein_zeilenumbruch`, `zeilen_kein_zeilenumbruch`,
  `knoten_zeile_endzustand_rand`, `knoten_zeile_aktuell_rand`):** `maskiere` erzeugt keinen rohen Zeilenumbruch, sodass kein Eintrag in
  `Diagramm.zeilen` einen Zeilenumbruch enthält (damit zählt `zeilen_laenge` tatsächliche Textzeilen). `Knoten.zeile` trägt den
  doppelten Rand (`peripheries=2`) genau bei Endzuständen und den dicken Rand (`penwidth=3`) genau beim aktuellen Zustand.

* **Links stehen im Text (`linkTeil_beginnt_mit_url`, `kante_zeile_mit_url`):** Hat ein Knoten oder eine Kante einen Link, steht er (maskiert) als Attribut `URL` in
  der Zeile, dazu ein Hinweistext (`tooltip`, die Beschriftung in einer Zeile: `einzeilig`); `linkTeil_kein_zeilenumbruch` hält die Zeilen auch mit Link einzeilig.

## Nicht modelliert

* Ob ein Link auf eine vorhandene Seite zeigt, prüft kein Satz hier, sondern `verify/check_links.sh` an der gebauten Webseite.
* Die Zeichnung selbst (Anordnung, Linienführung) macht `dot`; ob das Ergebnis gut lesbar ist, prüft kein Satz.
* Kein Parser für DOT und kein Beweis, dass `dot` den Text akzeptiert; `site/dot/*.svg` entsteht aus den Texten mit `dot` (siehe
  `tools/dot_export.sh`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Diagramme (Knoten, beschriftete Kanten, Endzustände) und ihr Export als DOT-Text; Seite „Abläufe als Diagramme“ | `farbe_injektiv`, `zeilen_laenge`, `zeile_knoten_enthalten`, `zeile_kante_enthalten`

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
  /-- Link des Knotens (`URL` in DOT, in der SVG-Datei ein Link; relativ zur Wurzel der Webseite, die Seite setzt die Basis davor). Leer: kein Link,
      und die DOT-Zeile bleibt wie ohne dieses Feld. -/
  url : String := ""
  /-- Zweiter Link, auf den Text im RIS (nur ein Attribut `ris` in der DOT-Zeile, das Graphviz nicht zeichnet; die Seite liest es für ihre Verweistabelle).
      Leer: nichts. -/
  ris : String := ""
  deriving Repr

/-- Verlauf einer Kante: `.hauptweg` läuft möglichst gerade (`weight=20` in DOT), das hält lange Ketten schmal. -/
inductive Verlauf where
  /-- Graphviz führt die Kante, wie es passt (Voreinstellung). -/
  | frei
  /-- Die Kante läuft möglichst gerade. -/
  | hauptweg
  deriving Repr, DecidableEq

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
  /-- Link der Kante und ihrer Beschriftung (`URL` in DOT). Leer: kein Link, und die DOT-Zeile bleibt wie ohne dieses Feld. -/
  url : String := ""
  /-- Verlauf der Kante. Bei `.frei` bleibt die DOT-Zeile wie ohne dieses Feld. -/
  verlauf : Verlauf := .frei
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

/-- Ein Text in einer Zeile: jeder Zeilenumbruch wird zu einem Leerzeichen (für den Hinweistext, den der Browser über einem Link zeigt). -/
def einzeilig (s : String) : String :=
  s.map fun c => if c == '\n' then ' ' else c

/-- Die Link-Attribute eines Knotens, direkt hinter der Beschriftung: `, URL="…", tooltip="…"` bei nichtleerem `url` (der Hinweistext ist die Beschriftung in einer
    Zeile), `, ris="…"` bei nichtleerem `ris`; beide leer: der leere Text (die Zeile ist dann die bisherige). -/
@[irreducible] def Knoten.linkTeil (k : Knoten) : String :=
  (if k.url.isEmpty then "" else s!", URL=\"{maskiere k.url}\", tooltip=\"{maskiere (einzeilig k.beschriftung)}\"") ++
    (if k.ris.isEmpty then "" else s!", ris=\"{maskiere k.ris}\"")

/-- Die DOT-Zeile eines Knotens: Beschriftung, Link (falls vorhanden), Füllfarbe nach Art, doppelter Rand für Endzustände, dicker Rand für den aktuellen
    Zustand. -/
def Knoten.zeile (k : Knoten) : String :=
  let rand := if k.art.istEnde then ", peripheries=2" else ""
  let dick := if k.aktuell then ", penwidth=3" else ""
  let farbe := k.fuellung.getD k.art.farbe
  s!"  \"{maskiere k.id}\" [label=\"{maskiere k.beschriftung}\"{k.linkTeil}, fillcolor=\"{maskiere farbe}\"{rand}{dick}];"

/-- Der Anfang der DOT-Zeile einer Kante bis vor das Link-Attribut: Beschriftung, gestrichelt bei einer Frist oder Linienart gestrichelt, punktiert
    bei Linienart punktiert, dazu je nach Feldern ohne Pfeilspitze, Farbe, lose, Rahmen von und zu Gruppen und Verlauf. -/
@[irreducible] def Kante.vorLink (e : Kante) : String :=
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
  let gew := if e.verlauf == .hauptweg then ", weight=20" else ""
  s!"  \"{maskiere e.von}\" -> \"{maskiere e.nach}\" [label=\"{maskiere e.beschriftung}\"{stil}{pfeil}{farbe}{lose}{vonG}{nachG}{gew}"

/-- Das Link-Attribut einer Kante: `, URL="…", tooltip="…"` bei nichtleerem `url` (Hinweistext: die Beschriftung in einer Zeile), sonst der leere Text. -/
@[irreducible] def Kante.linkTeil (e : Kante) : String :=
  if e.url.isEmpty then "" else s!", URL=\"{maskiere e.url}\", tooltip=\"{maskiere (einzeilig e.beschriftung)}\""

/-- Die DOT-Zeile einer Kante: `Kante.vorLink`, das Link-Attribut (falls vorhanden) und das Ende. Mit den Voreinstellungen entsteht die bisherige Zeile. -/
def Kante.zeile (e : Kante) : String :=
  s!"{e.vorLink}{e.linkTeil}];"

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

private theorem maskiere_foldl_kein_zeilenumbruch (cs : List Char) (acc : String)
    (hacc : '\n' ∉ acc.toList) :
    '\n' ∉ (cs.foldl (fun acc c =>
      if c == '"' then acc ++ "\\\""
      else if c == '\\' then acc ++ "\\\\"
      else if c == '\n' then acc ++ "\\n"
      else acc.push c) acc).toList := by
  induction cs generalizing acc with
  | nil => exact hacc
  | cons c cs ih =>
    apply ih
    dsimp only
    split
    · simp only [String.toList_append, List.mem_append, not_or]
      exact ⟨hacc, by decide⟩
    · split
      · simp only [String.toList_append, List.mem_append, not_or]
        exact ⟨hacc, by decide⟩
      · split
        · simp only [String.toList_append, List.mem_append, not_or]
          exact ⟨hacc, by decide⟩
        · rename_i h1 h2 h3
          simp only [String.toList_push, List.mem_append, List.mem_singleton, not_or]
          exact ⟨hacc, fun h => h3 (by simp [h.symm])⟩

/-- **Satz (keine rohen Zeilenumbrüche nach Maskierung):** `maskiere` liefert nie einen Zeilenumbruch in der Ausgabe. -/
theorem maskiere_kein_zeilenumbruch (s : String) : '\n' ∉ (maskiere s).toList := by
  unfold maskiere
  rw [String.foldl_eq_foldl_toList]
  exact maskiere_foldl_kein_zeilenumbruch s.toList "" (by decide)

/-- **Beispiele zur Maskierung:** Anführungszeichen, Backslash und Zeilenumbruch werden für DOT maskiert, gewöhnlicher Text bleibt
    unverändert. -/
theorem maskiere_beispiele :
    maskiere "a\"b" = "a\\\"b" ∧
    maskiere "a\\b" = "a\\\\b" ∧
    maskiere "a\nb" = "a\\nb" ∧
    maskiere "a\nb\"c\\d" = "a\\nb\\\"c\\\\d" ∧
    maskiere "einfach" = "einfach" := by
  simp only [maskiere, String.foldl_eq_foldl_toList]
  decide

private theorem not_mem_append {a b : String} (ha : '\n' ∉ a.toList) (hb : '\n' ∉ b.toList) :
    '\n' ∉ (a ++ b).toList := by
  rw [String.toList_append, List.mem_append]
  exact fun h => h.elim ha hb

private theorem string_join_kein_zeilenumbruch (xs : List String) (h : ∀ x ∈ xs, '\n' ∉ x.toList) :
    '\n' ∉ (String.join xs).toList := by
  induction xs with
  | nil => rw [String.join_nil]; decide
  | cons x xs ih =>
    rw [String.join_cons]
    exact not_mem_append (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

private theorem ite_kein_zeilenumbruch (c : Prop) [Decidable c] {a b : String} (ha : '\n' ∉ a.toList)
    (hb : '\n' ∉ b.toList) : '\n' ∉ (if c then a else b).toList := by
  split <;> assumption

/-- **Satz (Link-Attribute einzeilig):** `Knoten.linkTeil` enthält keinen Zeilenumbruch. -/
theorem linkTeil_kein_zeilenumbruch (k : Knoten) : '\n' ∉ k.linkTeil.toList := by
  unfold Knoten.linkTeil
  apply not_mem_append
  · apply ite_kein_zeilenumbruch _ (by decide)
    simp only [toString]
    exact not_mem_append (not_mem_append (not_mem_append (not_mem_append (by decide) (maskiere_kein_zeilenumbruch _)) (by decide))
      (maskiere_kein_zeilenumbruch _)) (by decide)
  · apply ite_kein_zeilenumbruch _ (by decide)
    simp only [toString]
    exact not_mem_append (not_mem_append (by decide) (maskiere_kein_zeilenumbruch _)) (by decide)

/-- **Satz (Knotenzeile einzeilig):** Eine von `Knoten.zeile` erzeugte DOT-Zeile enthält keinen Zeilenumbruch. -/
theorem knoten_zeile_kein_zeilenumbruch (k : Knoten) : '\n' ∉ k.zeile.toList := by
  unfold Knoten.zeile
  simp only [toString]
  repeat' apply not_mem_append
  all_goals first
    | exact maskiere_kein_zeilenumbruch _
    | exact linkTeil_kein_zeilenumbruch _
    | (split <;> decide)
    | decide

/-- **Satz (Kantenzeile einzeilig):** Eine von `Kante.zeile` erzeugte DOT-Zeile enthält keinen Zeilenumbruch. -/
theorem kante_zeile_kein_zeilenumbruch (e : Kante) : '\n' ∉ e.zeile.toList := by
  have hvor : '\n' ∉ e.vorLink.toList := by
    unfold Kante.vorLink
    simp only [toString]
    repeat' apply not_mem_append
    all_goals first
      | exact maskiere_kein_zeilenumbruch _
      | (split <;> (try split) <;> (repeat' apply not_mem_append) <;>
          all_goals first | exact maskiere_kein_zeilenumbruch _ | decide)
      | decide
  have hlink : '\n' ∉ e.linkTeil.toList := by
    unfold Kante.linkTeil
    apply ite_kein_zeilenumbruch _ (by decide)
    simp only [toString]
    exact not_mem_append (not_mem_append (not_mem_append (not_mem_append (by decide) (maskiere_kein_zeilenumbruch _)) (by decide))
      (maskiere_kein_zeilenumbruch _)) (by decide)
  unfold Kante.zeile
  simp only [toString]
  exact not_mem_append (not_mem_append hvor hlink) (by decide)

/-- **Satz (Gruppenzeile einzeilig):** Eine von `Gruppe.zeile` erzeugte DOT-Zeile enthält keinen Zeilenumbruch. -/
theorem gruppe_zeile_kein_zeilenumbruch (g : Gruppe) : '\n' ∉ g.zeile.toList := by
  have hknoten : '\n' ∉ (String.join (g.knoten.map fun k => s!" \"{maskiere k}\";")).toList := by
    apply string_join_kein_zeilenumbruch
    intro x hx
    simp only [List.mem_map] at hx
    rcases hx with ⟨k, _, rfl⟩
    simp only [toString]
    exact not_mem_append (not_mem_append (by decide) (maskiere_kein_zeilenumbruch k)) (by decide)
  unfold Gruppe.zeile
  simp only [toString]
  repeat' apply not_mem_append
  all_goals first
    | exact maskiere_kein_zeilenumbruch _
    | exact hknoten
    | (split <;> decide)
    | decide

/-- **Satz (alle DOT-Zeilen einzeilig):** Kein Listenelement von `Diagramm.zeilen` enthält einen Zeilenumbruch; damit entspricht
    `zeilen_laenge` (bzw. `zeilen_laenge_mit_gruppen`) der tatsächlichen Zahl der Textzeilen in `Diagramm.toDot`. -/
theorem zeilen_kein_zeilenumbruch (d : Diagramm) (z : String) (hz : z ∈ d.zeilen) :
    '\n' ∉ z.toList := by
  simp only [Diagramm.zeilen, List.mem_append, List.mem_map] at hz
  rcases hz with (((hz | ⟨k, _, rfl⟩) | hz) | ⟨e, _, rfl⟩) | hz
  · unfold Diagramm.kopf at hz
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · simp only [toString]
      repeat' apply not_mem_append
      all_goals first | exact maskiere_kein_zeilenumbruch _ | decide
    · simp only [toString]
      repeat' apply not_mem_append
      all_goals first | (cases d.richtung <;> decide) | decide
    · decide
    · decide
    · simp only [toString]
      repeat' apply not_mem_append
      all_goals first | exact maskiere_kein_zeilenumbruch _ | decide
  · exact knoten_zeile_kein_zeilenumbruch k
  · unfold Diagramm.gruppenZeilen at hz
    split at hz
    · cases hz
    · simp only [List.mem_cons, List.mem_map] at hz
      rcases hz with rfl | ⟨g, _, rfl⟩
      · decide
      · exact gruppe_zeile_kein_zeilenumbruch g
  · exact kante_zeile_kein_zeilenumbruch e
  · simp only [List.mem_singleton] at hz
    subst hz
    decide

private theorem not_suffix_of_tail_ne {p q r t : List Char}
    (h : q ++ r <:+ p ++ t) (hlen : r.length = t.length) (hne : r ≠ t) : False := by
  rcases h with ⟨pre, hpre⟩
  rw [← List.append_assoc] at hpre
  have hlenp : (pre ++ q).length = p.length := by
    have := congrArg List.length hpre
    simp only [List.length_append] at this ⊢
    omega
  exact hne (List.append_inj hpre hlenp).2

private theorem knoten_zeile_toList (k : Knoten) :
    k.zeile.toList =
      ("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
       "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++
      '"' :: ((if k.art.istEnde then ", peripheries=2" else "").toList ++
              (if k.aktuell then ", penwidth=3" else "").toList ++ "];".toList) := by
  unfold Knoten.zeile
  simp only [toString, String.toList_append, List.append_assoc]
  rfl

/-- **Satz (dicker Rand genau beim aktuellen Zustand):** `Knoten.zeile` endet genau dann mit dem Attribut für den dicken Rand
    (`penwidth=3`), wenn `Knoten.aktuell` wahr ist. -/
theorem knoten_zeile_aktuell_rand (k : Knoten) :
    ", penwidth=3];".toList <:+ k.zeile.toList ↔ k.aktuell = true := by
  rw [knoten_zeile_toList]
  cases ha : k.aktuell
  · constructor
    · intro h
      exfalso
      cases he : k.art.istEnde
      · simp only [he, Bool.false_eq_true, ↓reduceIte] at h
        have h1 : ", penwidth=".toList ++ "3];".toList <:+
            ("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
             "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++ "\"];".toList := by
          simpa [List.append_assoc] using h
        exact not_suffix_of_tail_ne h1 rfl (by decide)
      · simp only [he, ↓reduceIte] at h
        have h1 : ", penwidth=".toList ++ "3];".toList <:+
            (("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
              "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++
             "\", peripheries=".toList) ++ "2];".toList := by
          simpa [List.append_assoc] using h
        exact not_suffix_of_tail_ne h1 rfl (by decide)
    · intro h; cases h
  · constructor
    · intro _; rfl
    · intro _
      refine ⟨("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
        "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++
        '"' :: (if k.art.istEnde then ", peripheries=2" else "").toList, ?_⟩
      simp [List.append_assoc]

/-- **Satz (doppelter Rand genau bei Endzuständen):** `Knoten.zeile` trägt das Attribut für den doppelten Rand (`peripheries=2`, mit oder
    ohne nachgestelltes `penwidth=3`) genau dann, wenn `Knotenart.istEnde` für die Knotenart wahr ist. -/
theorem knoten_zeile_endzustand_rand (k : Knoten) :
    (", peripheries=2];".toList <:+ k.zeile.toList ∨
     ", peripheries=2, penwidth=3];".toList <:+ k.zeile.toList) ↔ k.art.istEnde = true := by
  rw [knoten_zeile_toList]
  cases he : k.art.istEnde
  · constructor
    · intro h
      exfalso
      cases ha : k.aktuell
      · simp only [ha, Bool.false_eq_true, ↓reduceIte] at h
        rcases h with h | h
        · have h1 : ", peripheries=".toList ++ "2];".toList <:+
              ("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
               "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++ "\"];".toList := by
            simpa [List.append_assoc] using h
          exact not_suffix_of_tail_ne h1 rfl (by decide)
        · have h1 : ", peripheries=2, penwidth=".toList ++ "3];".toList <:+
              ("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
               "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++ "\"];".toList := by
            simpa [List.append_assoc] using h
          exact not_suffix_of_tail_ne h1 rfl (by decide)
      · simp only [ha, ↓reduceIte] at h
        rcases h with h | h
        · have h1 : ", peripheries=".toList ++ "2];".toList <:+
              (("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
                "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++
               "\", penwidth=".toList) ++ "3];".toList := by
            simpa [List.append_assoc] using h
          exact not_suffix_of_tail_ne h1 rfl (by decide)
        · have h1 : ", peripheries=".toList ++ "2, penwidth=3];".toList <:+
              ("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
               "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++ "\", penwidth=3];".toList := by
            simpa [List.append_assoc] using h
          exact not_suffix_of_tail_ne h1 rfl (by decide)
    · intro h; cases h
  · constructor
    · intro _; rfl
    · intro _
      cases ha : k.aktuell
      · left
        refine ⟨("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
          "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++ ['"'], ?_⟩
        simp [List.append_assoc]
      · right
        refine ⟨("  \"" ++ maskiere k.id ++ "\" [label=\"" ++ maskiere k.beschriftung ++
          "\"" ++ k.linkTeil ++ ", fillcolor=\"" ++ maskiere (k.fuellung.getD k.art.farbe)).toList ++ ['"'], ?_⟩
        simp [List.append_assoc]

/-- **Satz (ohne Link bleibt die Zeile, wie sie war):** Haben `url` und `ris` ihre Voreinstellung (leer), ist `linkTeil` leer und die Knotenzeile
    genau die Zeile ohne Link-Felder. Darum bleiben alle bisherigen DOT-Dateien gleich (`tools/dot_export.sh --pruefen`). -/
theorem knoten_zeile_ohne_link (k : Knoten) (h1 : k.url = "") (h2 : k.ris = "") :
    k.linkTeil = "" ∧
    k.zeile = s!"  \"{maskiere k.id}\" [label=\"{maskiere k.beschriftung}\", fillcolor=\"{maskiere (k.fuellung.getD k.art.farbe)}\"{if k.art.istEnde then ", peripheries=2" else ""}{if k.aktuell then ", penwidth=3" else ""}];" := by
  have h : k.linkTeil = "" := by
    unfold Knoten.linkTeil
    simp [h1, h2]
  refine ⟨h, ?_⟩
  unfold Knoten.zeile
  simp only [h, toString, String.append_empty, String.append_assoc]
  rfl

/-- **Satz (der Link steht im Knoten):** Ist `url` nicht leer, beginnt `linkTeil` mit dem Attribut `URL` und dem maskierten Link. -/
theorem linkTeil_beginnt_mit_url (k : Knoten) (h : k.url.isEmpty = false) :
    (", URL=\"" ++ maskiere k.url ++ "\"").toList <+: k.linkTeil.toList := by
  unfold Knoten.linkTeil
  simp only [h, Bool.false_eq_true, ↓reduceIte, toString, String.toList_append]
  exact ⟨(", tooltip=\"" ++ maskiere (einzeilig k.beschriftung) ++ "\"" ++
    (if k.ris.isEmpty then "" else s!", ris=\"{maskiere k.ris}\"")).toList, by simp [List.append_assoc, toString]⟩

/-- **Satz (der Link steht in der Kante):** Ist `url` nicht leer, endet die Kantenzeile mit dem Attribut `URL`, dem maskierten Link und dem Hinweistext; ist sie leer, ist das
    Link-Attribut leer (`kante_linkTeil_leer`), und die Zeile ist die bisherige. -/
theorem kante_zeile_mit_url (e : Kante) (h : e.url.isEmpty = false) :
    (", URL=\"" ++ maskiere e.url ++ "\", tooltip=\"" ++ maskiere (einzeilig e.beschriftung) ++ "\"];").toList <:+ e.zeile.toList := by
  have hl : e.linkTeil = ", URL=\"" ++ maskiere e.url ++ "\", tooltip=\"" ++ maskiere (einzeilig e.beschriftung) ++ "\"" := by
    unfold Kante.linkTeil
    simp [h, toString]
  unfold Kante.zeile
  simp only [toString, hl, String.toList_append]
  exact ⟨e.vorLink.toList, by simp [List.append_assoc]⟩

/-- **Satz (Kante ohne Link):** Ist `url` leer, ist das Link-Attribut der Kante leer und die Zeile `Kante.vorLink` und das Ende; sie hat dann keinen Link. -/
theorem kante_linkTeil_leer (e : Kante) (h : e.url = "") : e.linkTeil = "" ∧ e.zeile = e.vorLink ++ "];" := by
  have hl : e.linkTeil = "" := by
    unfold Kante.linkTeil
    simp [h]
  refine ⟨hl, ?_⟩
  unfold Kante.zeile
  simp [hl, toString]

/-- **Beispiele zu den Knotenrändern:** Alle vier Kombinationen aus Endzustand und aktuellem Zustand erzeugen die erwartete DOT-Zeile. -/
theorem knoten_zeile_raender_beispiele :
    ({ id := "a", beschriftung := "A", art := .anfang, aktuell := false } : Knoten).zeile =
      "  \"a\" [label=\"A\", fillcolor=\"#dbe9f7\"];" ∧
    ({ id := "b", beschriftung := "B", art := .zwischen, aktuell := true } : Knoten).zeile =
      "  \"b\" [label=\"B\", fillcolor=\"#f2f2f2\", penwidth=3];" ∧
    ({ id := "c", beschriftung := "C", art := .erfuellt, aktuell := false } : Knoten).zeile =
      "  \"c\" [label=\"C\", fillcolor=\"#c7e9c0\", peripheries=2];" ∧
    ({ id := "d", beschriftung := "D", art := .verletzt, aktuell := true } : Knoten).zeile =
      "  \"d\" [label=\"D\", fillcolor=\"#f4b6b6\", peripheries=2, penwidth=3];" := by
  simp only [Knoten.zeile, Knoten.linkTeil, Knotenart.istEnde, Knotenart.farbe, Option.getD, maskiere, String.foldl_eq_foldl_toList]
  decide

end AustrianLawLean.Grundlagen.Diagramm
