import AustrianLawLean.Grundlagen.Diagramm
import AustrianLawLean.EMRK.Eingriff

/-!
# Die Eingriffsprüfung (Art 8, 10, 11 EMRK) als Diagramm

Dieses Modul **ändert `EMRK/Eingriff.lean` nicht**. Es zeichnet die dortige Prüfung `Eingriff.pruefe` als Ablaufdiagramm (DOT, `Grundlagen/Diagramm.lean`)
und rechnet für einen Sachverhalt den Weg durch das Diagramm aus. Der Rechtstext (Art 8 bis 11 EMRK, Abs 1 und 2, `NOR12016939`, `NOR12016941`, `NOR12016942`,
RIS, Fassung 12. Dezember 2026) und die Rechtsprechung stehen in `EMRK/Eingriff.lean`; hier kommt keine neue Rechtsquelle hinzu und keine Rechtsfolge, die
dort nicht schon steht.

Anders als bei den Fristen (`Grundlagen/Pflichtschablone.lean`) gibt es hier keine Zeit: Die Prüfung ist eine **Folge von Stufen** (Schutzbereich, Eingriff,
feststehender Mangel, offene Stufe). Das Diagramm hat darum vier Entscheidungsknoten und elf Endknoten (die möglichen Ausgänge von `Ergebnis`, wobei
„verletzt“ und „offen“ nach dem Grund beziehungsweise der Stufe aufgeteilt sind):

* `start` (Schutzbereich eröffnet?): `nein` führt nach `nichtBetroffen`, `offen` nach `offenSchutzbereich`, `ja` zum Knoten `eingriff`.
* `eingriff` (liegt ein Eingriff vor?): nein führt nach `keinEingriff`, offen nach `offenEingriff` (seit AP 204: `Sachverhalt.eingriff` ist eine Wertung), ja zum Knoten `mangel`.
* `mangel` (steht ein Mangel fest?): gesetzliche Grundlage `nein` führt nach `verletztGrundlage`; Ziel nicht im Katalog oder nicht verfolgt nach
  `verletztZiel`; Abwägung `nein` nach `verletztVerhaeltnis`; kein feststehender Mangel zum Knoten `offenStufe`.
* `offenStufe` (ist eine Stufe offen?): die erste offene Stufe führt nach `offenGrundlage`, `offenZiel` oder `offenVerhaeltnis`; sind alle `ja`, nach `gerechtfertigt`.

## Wertungen (AGENTS.md 3.2)

Das Modul rechnet keine neue Wertung. Der Weg (`pfad`) folgt genau dem Fallunterschied von `Eingriff.pruefe`; `offen` ist ein eigener Endknoten (gelb, auch am Eingriff), nie
„gerechtfertigt“ und nie „verletzt“. `nichtBetroffen` und `keinEingriff` sind Endknoten ohne Wertung (grau): Sie sagen nur, dass dieses Grundrecht nicht
berührt wird, nicht, dass die Maßnahme erlaubt wäre (so schon `Eingriff.Ergebnis`).

## Befunde

* **Der Weg endet im Ergebnis (`pfad_endet_im_ergebnis`):** Das letzte Element von `pfad g s` ist `knotenId (pruefe g s)`, für jeden Sachverhalt und jedes Schema.
* **Der Weg ist ein Weg im Diagramm (`pfad_folgt_kanten`):** Jedes aufeinanderfolgende Paar von `pfad g s` ist eine Kante von `diagramm`. Beim Fall
  „Zielverfolgung offen“ ist das nicht trivial: `erstOffen` gibt nie `schutzbereich` oder `eingriff` zurück (`erstOffen_ne_frueh`), sonst gäbe es
  einen Weg von `offenStufe` nach `offenSchutzbereich` oder `offenEingriff`, den das Diagramm nicht hat.
* **Jedes Ergebnis hat einen Endknoten (`knotenId_endknoten`)** und **jeder Endknoten ist erreichbar (`endknoten_erreichbar`, mit `art8`)**: das Diagramm zeichnet
  nichts, was die Prüfung nicht liefert, und lässt nichts aus.
* **Das Diagramm ist wohlgeformt (`diagramm_wohlgeformt`):** eindeutige Knotenkennungen, alle Kanten verbinden vorhandene Knoten; vier Entscheidungsknoten, elf Endknoten
  und 14 Kanten (`diagramm_zaehlen`).
* **Der markierte Weg (`pfadDiagramm`):** Die Knoten auf dem Weg sind markiert (`pfadDiagramm_aktuell_iff`), die Kanten bleiben gleich.

## Nicht modelliert

* Alles, was `EMRK/Eingriff.lean` nicht modelliert (Katalog der Ziele je Artikel als Liste, die StGG-Rechte nur über `Schema`, Beurteilungsspielraum und Fallgruppen
  der Rechtsprechung im Einzelnen).
* Die Kanten tragen keine Wertung, nur die Beschriftung der Stufe; das Diagramm ist eine Darstellung, keine zweite Prüfung: Gerechnet wird in `Eingriff.pruefe`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.EingriffAblauf

open Grundlagen.Wertung Grundlagen.Diagramm EMRK.Eingriff

/-- Die Kennung des Endknotens zu einem Ergebnis der Prüfung. -/
def Ergebnis.knotenId : Ergebnis → String
  | .nichtBetroffen => "nichtBetroffen"
  | .keinEingriff => "keinEingriff"
  | .verletzt .keineGesetzlicheGrundlage => "verletztGrundlage"
  | .verletzt .keinLegitimesZiel => "verletztZiel"
  | .verletzt .unverhaeltnismaessig => "verletztVerhaeltnis"
  | .gerechtfertigt => "gerechtfertigt"
  | .offen .schutzbereich => "offenSchutzbereich"
  | .offen .eingriff => "offenEingriff"
  | .offen .gesetzlicheGrundlage => "offenGrundlage"
  | .offen .ziel => "offenZiel"
  | .offen .verhaeltnismaessigkeit => "offenVerhaeltnis"

/-- Das Diagramm der Eingriffsprüfung (vier Entscheidungsknoten, elf Endknoten, 14 Kanten). -/
def diagramm : Diagramm where
  titel := "Eingriffsprüfung (Art 8, 10, 11 EMRK)"
  knoten :=
    [ { id := "start", beschriftung := "Schutzbereich\neröffnet? (Abs 1)", art := .anfang },
      { id := "eingriff", beschriftung := "Eingriff\nin die Ausübung?", art := .zwischen },
      { id := "mangel", beschriftung := "Mangel steht fest?\n(Grundlage, Ziel, Abwägung)", art := .zwischen },
      { id := "offenStufe", beschriftung := "Stufe offen?", art := .zwischen },
      { id := "nichtBetroffen", beschriftung := "nicht betroffen", art := .ende },
      { id := "keinEingriff", beschriftung := "kein Eingriff", art := .ende },
      { id := "verletztGrundlage", beschriftung := "verletzt:\nkeine gesetzliche Grundlage", art := .verletzt },
      { id := "verletztZiel", beschriftung := "verletzt:\nkein legitimes Ziel", art := .verletzt },
      { id := "verletztVerhaeltnis", beschriftung := "verletzt:\nunverhältnismäßig", art := .verletzt },
      { id := "offenSchutzbereich", beschriftung := "offen:\nSchutzbereich", art := .offen },
      { id := "offenEingriff", beschriftung := "offen:\nEingriff", art := .offen },
      { id := "offenGrundlage", beschriftung := "offen:\ngesetzliche Grundlage", art := .offen },
      { id := "offenZiel", beschriftung := "offen:\nZielverfolgung", art := .offen },
      { id := "offenVerhaeltnis", beschriftung := "offen:\nVerhältnismäßigkeit", art := .offen },
      { id := "gerechtfertigt", beschriftung := "gerechtfertigt", art := .erfuellt } ]
  kanten :=
    [ { von := "start", nach := "nichtBetroffen", beschriftung := "nein" },
      { von := "start", nach := "offenSchutzbereich", beschriftung := "offen" },
      { von := "start", nach := "eingriff", beschriftung := "ja" },
      { von := "eingriff", nach := "keinEingriff", beschriftung := "nein" },
      { von := "eingriff", nach := "offenEingriff", beschriftung := "offen" },
      { von := "eingriff", nach := "mangel", beschriftung := "ja" },
      { von := "mangel", nach := "verletztGrundlage", beschriftung := "Grundlage nein" },
      { von := "mangel", nach := "verletztZiel", beschriftung := "Ziel nicht im Katalog\noder nicht verfolgt" },
      { von := "mangel", nach := "verletztVerhaeltnis", beschriftung := "Abwägung nein" },
      { von := "mangel", nach := "offenStufe", beschriftung := "kein Mangel" },
      { von := "offenStufe", nach := "offenGrundlage", beschriftung := "Grundlage offen" },
      { von := "offenStufe", nach := "offenZiel", beschriftung := "Zielverfolgung offen" },
      { von := "offenStufe", nach := "offenVerhaeltnis", beschriftung := "Abwägung offen" },
      { von := "offenStufe", nach := "gerechtfertigt", beschriftung := "alle ja" } ]

/-- Das Diagramm ist wohlgeformt: eindeutige Kennungen, alle Kanten verbinden vorhandene Knoten. -/
theorem diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide

/-- **Das Diagramm in Zahlen:** vier Entscheidungsknoten (Anfang oder Zwischenknoten), elf Endknoten, 14 Kanten; die DOT-Datei hat 6 + 15 + 14 = 35 Zeilen. -/
theorem diagramm_zaehlen :
    diagramm.knoten.length = 15 ∧ diagramm.endknoten.length = 11 ∧ diagramm.kanten.length = 14 ∧
    diagramm.zeilen.length = 35 := by decide +kernel

/-- Der Weg durch das Diagramm für einen Sachverhalt: die Kennungen der Knoten, in der Reihenfolge der Prüfung. Er folgt dem Fallunterschied von `Eingriff.pruefe`. -/
def pfad {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : List String :=
  match s.schutzbereich with
  | .nein => ["start", "nichtBetroffen"]
  | .offen => ["start", "offenSchutzbereich"]
  | .ja =>
    match s.eingriff with
    | .nein => ["start", "eingriff", "keinEingriff"]
    | .offen => ["start", "eingriff", "offenEingriff"]
    | .ja =>
      match mangel? g s with
      | some m => ["start", "eingriff", "mangel", Ergebnis.knotenId (.verletzt m)]
      | none => match erstOffen s with
        | some st => ["start", "eingriff", "mangel", "offenStufe", Ergebnis.knotenId (.offen st)]
        | none => ["start", "eingriff", "mangel", "offenStufe", "gerechtfertigt"]

/-- **Satz (der Weg endet im Ergebnis):** Das letzte Element von `pfad g s` ist der Endknoten des Ergebnisses von `pruefe g s`, für jeden Sachverhalt. -/
theorem pfad_endet_im_ergebnis {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    (pfad g s).getLast? = some (Ergebnis.knotenId (pruefe g s)) := by
  cases hs : s.schutzbereich with
  | nein => simp [pfad, pruefe, hs, Ergebnis.knotenId]
  | offen => simp [pfad, pruefe, hs, Ergebnis.knotenId]
  | ja =>
    cases he : s.eingriff with
    | nein => simp [pfad, pruefe, hs, he, Ergebnis.knotenId]
    | offen => simp [pfad, pruefe, hs, he, Ergebnis.knotenId]
    | ja =>
      cases hm : mangel? g s with
      | some m => simp [pfad, pruefe, hs, he, hm, Ergebnis.knotenId]
      | none =>
        cases he2 : erstOffen s with
        | some st => simp [pfad, pruefe, hs, he, hm, he2, Ergebnis.knotenId]
        | none => simp [pfad, pruefe, hs, he, hm, he2, Ergebnis.knotenId]

/-- `erstOffen` gibt nie die Stufen `schutzbereich` und `eingriff` zurück (er prüft nur Grundlage, Ziel und Abwägung). -/
theorem erstOffen_ne_frueh {Z : Type} (s : Sachverhalt Z) (st : Stufe) (h : erstOffen s = some st) :
    st ≠ .schutzbereich ∧ st ≠ .eingriff := by
  unfold erstOffen at h
  split at h
  · cases h; exact ⟨fun h' => (nomatch h'), fun h' => (nomatch h')⟩
  · split at h
    · cases h; exact ⟨fun h' => (nomatch h'), fun h' => (nomatch h')⟩
    · split at h
      · cases h; exact ⟨fun h' => (nomatch h'), fun h' => (nomatch h')⟩
      · cases h

/-- Gibt es im Diagramm eine Kante von `a` nach `b`? -/
def hatKante (d : Diagramm) (a b : String) : Bool :=
  d.kanten.any fun k => k.von == a && k.nach == b

/-- Folgt jedes aufeinanderfolgende Paar der Liste einer Kante des Diagramms? -/
def folgtKanten (d : Diagramm) : List String → Bool
  | a :: b :: rest => hatKante d a b && folgtKanten d (b :: rest)
  | _ => true

/-- **Satz (der Weg ist ein Weg im Diagramm):** Für jedes Schema und jeden Sachverhalt ist jedes aufeinanderfolgende Paar von `pfad g s` eine Kante von `diagramm`. -/
theorem pfad_folgt_kanten {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    folgtKanten diagramm (pfad g s) = true := by
  cases hs : s.schutzbereich with
  | nein => simp only [pfad, hs]; decide
  | offen => simp only [pfad, hs]; decide
  | ja =>
    simp only [pfad, hs]
    split
    · decide
    · decide
    · split
      · rename_i m _
        cases m <;> decide
      · split
        · rename_i st hst
          obtain ⟨hne, hne2⟩ := erstOffen_ne_frueh s st hst
          cases st
          · exact absurd rfl hne
          · exact absurd rfl hne2
          all_goals decide
        · decide

/-- Jedes Ergebnis der Prüfung hat einen Endknoten im Diagramm. -/
theorem knotenId_endknoten (e : Ergebnis) :
    Ergebnis.knotenId e ∈ diagramm.endknoten.map (·.id) := by
  cases e with
  | verletzt m => cases m <;> decide
  | offen st => cases st <;> decide
  | _ => decide

/-- Elf Sachverhalte, einer je Endknoten (Art 8, Ziel „Gesundheit“; Abwandlungen von `Eingriff.vollstaendig`). -/
def belege : List (Sachverhalt Ziel) :=
  [ { vollstaendig .gesundheit with schutzbereich := .nein },
    { vollstaendig .gesundheit with eingriff := .nein },
    { vollstaendig .gesundheit with gesetzlicheGrundlage := .nein },
    { vollstaendig .gesundheit with ziel := none },
    { vollstaendig .gesundheit with verhaeltnismaessig := .nein },
    { vollstaendig .gesundheit with schutzbereich := .offen },
    { vollstaendig .gesundheit with eingriff := .offen },
    { vollstaendig .gesundheit with gesetzlicheGrundlage := .offen },
    { vollstaendig .gesundheit with zielVerfolgt := .offen },
    { vollstaendig .gesundheit with verhaeltnismaessig := .offen },
    vollstaendig .gesundheit ]

/-- **Jeder Endknoten ist erreichbar:** Die elf Sachverhalte von `belege` enden (nach Art 8) in den elf verschiedenen Endknoten des Diagramms. -/
theorem endknoten_erreichbar :
    belege.map (fun s => (pfad art8 s).getLast?) =
      (diagramm.endknoten.map (·.id)).map some := by decide

/-- Das Diagramm mit dem Weg eines Sachverhalts: Die Knoten auf dem Weg sind markiert (`aktuell`), die Kanten bleiben gleich. -/
def pfadDiagramm {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Diagramm :=
  { diagramm with knoten := diagramm.knoten.map fun k => { k with aktuell := (pfad g s).contains k.id } }

/-- **Satz (Markierung):** Ein Knoten von `pfadDiagramm g s` ist markiert genau dann, wenn seine Kennung auf dem Weg liegt. -/
theorem pfadDiagramm_aktuell_iff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) (k : Knoten)
    (hk : k ∈ (pfadDiagramm g s).knoten) : k.aktuell = true ↔ k.id ∈ pfad g s := by
  simp only [pfadDiagramm, List.mem_map] at hk
  obtain ⟨k0, _, rfl⟩ := hk
  simp

/-- Die Kanten ändern sich durch die Markierung nicht. -/
theorem pfadDiagramm_kanten {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    (pfadDiagramm g s).kanten = diagramm.kanten := rfl

/-- Der Beispielsachverhalt: Art 8, Gesundheit, alles bestanden außer der Abwägung, die offen ist. -/
def beispiel : Sachverhalt Ziel := { vollstaendig .gesundheit with verhaeltnismaessig := .offen }

/-- Das Diagramm zum Beispielsachverhalt: Der Weg führt über `eingriff`, `mangel` und `offenStufe` nach `offenVerhaeltnis`. -/
def pfadBeispiel : Diagramm := pfadDiagramm art8 beispiel

/-- **Der Beispielweg:** Weg und Ergebnis sind `offen` an der Verhältnismäßigkeit, nie „gerechtfertigt“. -/
theorem beispiel_pfad :
    pfad art8 beispiel = ["start", "eingriff", "mangel", "offenStufe", "offenVerhaeltnis"] ∧
    pruefe art8 beispiel = .offen .verhaeltnismaessigkeit ∧
    ((pfadBeispiel.knoten.filter (·.aktuell)).map (·.id)) =
      ["start", "eingriff", "mangel", "offenStufe", "offenVerhaeltnis"] := by decide

end AustrianLawLean.EMRK.EingriffAblauf
