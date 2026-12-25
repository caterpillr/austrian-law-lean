import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.ZPO.Klage226
import AustrianLawLean.ZPO.Klagebeantwortung239
import AustrianLawLean.ZPO.Mahnverfahren245
import AustrianLawLean.ZPO.VorbereitendeTagsatzung257
import AustrianLawLean.ZPO.Beweisaufnahme276
import AustrianLawLean.ZPO.VerhandlungsSchluss193
import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Der Gang des Verfahrens erster Instanz (ZPO) als Diagramm

Dieses Modul **ändert kein Modul der ZPO**. Es setzt aus den Fristfunktionen und Prüffunktionen der Pakete 1 bis 8 den Gang eines Verfahrens erster Instanz zu einem Diagramm zusammen
(DOT, `Grundlagen/Diagramm.lean`) für die Seite ‚Zivilprozess (ZPO)‘ der Webseite: Klage, Mahnverfahren oder Auftrag zur Klagebeantwortung, vorbereitende Tagsatzung, Beweisaufnahme,
Schluss der Verhandlung, Urteil und Berufung. Der Rechtstext und die Rechtsprechung stehen in den verlinkten Modulen (`Klage226`, `Klagebeantwortung239`, `Mahnverfahren245`,
`VorbereitendeTagsatzung257`, `Beweisaufnahme276`, `VerhandlungsSchluss193`, `Verfahrensgang`); hier kommt keine neue Rechtsquelle hinzu und keine Rechtsfolge, die dort nicht schon steht.

## Das Diagramm

`ablaufDiagramm` hat 14 Knoten und 14 Kanten. **Gestrichelte Kanten** sind die Übergänge, die an eine **Frist** geknüpft sind; die Beschriftung nennt die Zahl der Tage, und diese Zahl kommt aus der
Konstanten, die die Fristfunktion des Moduls benutzt:

* **Klagebeantwortung, 28 Tage** (§ 230 Abs 1 Satz 2, `Klage226.beantwortungsfristEnde`, `beantwortungsfristTage`),
* **Einspruch gegen den Zahlungsbefehl, 28 Tage** (§ 248 Abs 2, `Mahnverfahren245.einspruchFristEnde`, `einspruchsfristVorgeschrieben`), und das Ende dieser Frist ohne Einspruch,
* **Vorbereitungsfrist der Tagsatzung, 21 Tage** (§ 257 Abs 1 Satz 2, `vorbereitungsfristGewahrt`, `vorbereitungsfristTage`),
* **Berufung, 28 Tage** (§ 464 Abs 1, `Verfahrensgang.fristEnde`, `fristTage`).

Die Verzweigung nach der Klage ist die Funktion `Verfahrensgang.mahnverfahren`: Zahlungsbefehl (grün), Zahlungsauftrag (grau, nicht modelliert) oder kein Zahlungsbefehl. Dann folgt der Auftrag
zur Klagebeantwortung (§ 230 Abs 1), **außer** der Grund ist ‚Klage zurückzuweisen‘ (§ 244 Abs 2 Z 1): Dann hat der Vorsitzende nach § 230 Abs 2 die Entscheidung des Senates über Auftrag,
Verbesserung oder Zurückweisung einzuholen, und das Bild endet in einem grauen Knoten (nicht modelliert). Der Knoten ‚Zahlungsbefehl zu erlassen?‘ und der Knoten ‚Berufung‘ führen zu den
Entscheidungsbäumen derselben Seite (`DiagrammVerfahrensgang`). ‚Zahlungsbefehl rechtskräftig‘ ist grün (`inRechtskraftOhneEinspruch true false = besteht`); ‚Berufung‘ ist grau: das Ende
des gezeichneten Ablaufs, die Prüfung steht im Berufungsbild.

## Befunde

* **Die Fristen des Diagramms sind die der Funktionen (`beantwortungsfrist_diagramm`, `einspruchsfrist_diagramm`, `vorbereitungsfrist_diagramm`, `berufungsfrist_diagramm`):** Für jeden Kalender und jeden Tag
  ist das Fristende der Funktion das Ende einer Tagesfrist, deren Länge die Konstante ist, die auch in der Beschriftung der Kante steht. Ändert jemand die Frist in einem Modul, bricht der Satz.
  `frist_kanten` zeigt, dass genau die sechs gestrichelten Kanten diese Beschriftung tragen (die Konstante steht in `fristKanten` neben dem Namen der Kante).
* **Die Verzweigung ist die Funktion (`ablaufWeg_endet_im_ergebnis`, `ablaufWeg_folgt_kanten`):** Der Weg der ersten Phase (Klage, Mahnverfahren, dann Zahlungsbefehl, Zahlungsauftrag, Auftrag oder
  Zurückweisung) folgt dem Ausgang von `mahnverfahren`, für jede Klage, und ist ein Weg im Diagramm; kein Zahlungsbefehl aus einem anderen Grund als der Zurückweisung führt zum Auftrag
  (`beantwortungsAuftrag false = besteht`), der Zahlungsbefehl nicht (`beantwortungsAuftrag true = nichtGeregelt`), die Zurückweisung zum grauen Knoten (§ 230 Abs 2).
* **Nur diese erste Phase ist an eine Funktion gebunden, der Rest ist der Hauptweg von Hand:** Die Kanten nach der Tagsatzung (Beweisaufnahme, Schluss, Urteil, Berufung) und der Ablauf ohne Einspruch sind
  nicht aus einer Funktion abgeleitet; gebunden sind dort nur die Fristzahlen (`frist_kanten`), die Bedingung der Tagsatzung (`tagsatzung_nach_beantwortung_oder_einspruch`) und die des Schlusses
  (`schluss_zwei_wertungen`). Die Endknoten ‚Zahlungsbefehl rechtskräftig‘ und ‚Berufung‘ erreicht kein bewiesener Weg.
* **Die vorbereitende Tagsatzung folgt aus Beantwortung oder Einspruch (`tagsatzung_nach_beantwortung_oder_einspruch`):** Nach `vorbereitendeTagsatzungAnzuberaumen` ist sie anzuberaumen, wenn die Beantwortung rechtzeitig kam
  oder Einspruch erhoben wurde; die beiden Kanten ins Diagramm sind genau diese Fälle, ohne beides regelt § 257 nichts (keine Kante).
* **Der Schluss der Verhandlung hängt an zwei Wertungen (`schluss_zwei_wertungen`):** `schlussErklaeren` ist `besteht` nur, wenn beide `ja` sind; ist eine `offen`, bleibt es offen.
* **Jeder Knoten ist ein Link (`ablauf_verlinkt`)** und **das Diagramm ist wohlgeformt (`ablaufDiagramm_wohlgeformt`).**

## Nicht modelliert

* Die Zustellung der Klage und der Ladungen (§§ 87 ff), die Streitverhandlung im Einzelnen, Beweisaufnahme im Ausland (§§ 290 ff), Urkundenbeweis (§§ 292 ff), Unterbrechung, Ruhen, Klagsänderung und -rücknahme, Kosten:
  Sie haben Module (siehe die Seite der Module), stehen aber nicht in diesem Diagramm; es zeigt den Hauptweg.
* Das Urteil selbst (Inhalt, Begründung): Der Knoten ‚Urteil‘ ist der Beginn der Berufungsfrist (§ 464 Abs 2), nicht ein Modell der Entscheidung.
* Die Entscheidung des Senates nach § 230 Abs 2 (Auftrag, Verbesserung oder Zurückweisung bei Mängeln der Gerichtsbarkeit, Zuständigkeit oder Prozessfähigkeit): Der Knoten ‚Klage zurückzuweisen oder
  zu verbessern‘ ist das Ende des gezeichneten Ablaufs. Auch bei den anderen Gründen, aus denen kein Zahlungsbefehl ergeht, kann Abs 2 eingreifen; `beantwortungsAuftrag` kennt die Einschränkung nicht.
* Das Diagramm ist eine Darstellung, keine zweite Prüfung: Gerechnet wird in den verlinkten Funktionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gang des Verfahrens erster Instanz (Klage, Mahnverfahren, Beantwortung, vorbereitende Tagsatzung, Beweisaufnahme, Schluss, Berufung) als Diagramm mit den Fristen aus den Fristfunktionen und Links auf Code und RIS | `beantwortungsfrist_diagramm`, `einspruchsfrist_diagramm`, `vorbereitungsfrist_diagramm`, `ablaufWeg_endet_im_ergebnis`, `tagsatzung_nach_beantwortung_oder_einspruch`

namespace AustrianLawLean.ZPO.DiagrammAblauf

open Grundlagen.Diagramm Grundlagen.DiagrammLinks Grundlagen.Wertung
open Grundlagen.Fristende (Fristkalender)
open AVG.Fristen (Tag)
open Prozessfaehigkeit (Ausgang)

/-- Ein Knoten mit Link auf eine Deklaration eines Moduls der ZPO und auf die Bestimmung im RIS. -/
private def kn (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } modul decl nor

/-- Die Seite dieser Webseite mit den Diagrammen der ZPO, relativ zur Wurzel (für Links zwischen den Diagrammen). -/
def seiteZpo : String := "diagramme/zpo.html"

/-! ## Die Fristen -/

/-- Die Frist zur Klagebeantwortung in Tagen (§ 230 Abs 1 Satz 2: vier Wochen). -/
def beantwortungsfristTage : Nat := 28

/-- **Satz (Frist der Klagebeantwortung):** Für jeden Kalender und jeden Tag der Zustellung ist das Fristende von `beantwortungsfristEnde` das einer gerichtlichen Frist von `beantwortungsfristTage` Tagen. -/
theorem beantwortungsfrist_diagramm (k : Fristkalender) (z : Tag) :
    Klage226.beantwortungsfristEnde k z = Prozessfaehigkeitsmangel.gerichtlicheFristEnde k z beantwortungsfristTage := rfl

/-- **Satz (Frist des Einspruchs):** Das Fristende von `einspruchFristEnde` ist das einer Tagesfrist von `einspruchsfristVorgeschrieben` Tagen (mit dem Neubeginn am 1. Mai 2020 nach § 1 1. COVID-19-JuBG). -/
theorem einspruchsfrist_diagramm (k : Fristkalender) (z : Tag) :
    Mahnverfahren245.einspruchFristEnde k z =
      AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.letzterTag (fun a => Bevollmaechtigte34.tagesfristEnde k a Mahnverfahren245.einspruchsfristVorgeschrieben) z := rfl

/-- **Satz (Vorbereitungsfrist):** Die Frist ist gewahrt, wenn die Tagsatzung mindestens `vorbereitungsfristTage` Tage nach der Zustellung der Ladung liegt. -/
theorem vorbereitungsfrist_diagramm (z t : Tag) :
    VorbereitendeTagsatzung257.vorbereitungsfristGewahrt z t = true ↔ z + VorbereitendeTagsatzung257.vorbereitungsfristTage ≤ t := by
  simp [VorbereitendeTagsatzung257.vorbereitungsfristGewahrt]

/-- **Satz (Berufungsfrist):** `fristEnde` addiert `fristTage` Tage zum Beginn. -/
theorem berufungsfrist_diagramm (beginn : Nat) : Verfahrensgang.fristEnde beginn = beginn + Verfahrensgang.fristTage := rfl

/-! ## Das Diagramm -/

/-- Das Diagramm des Verfahrens erster Instanz (14 Knoten, 14 Kanten). Die Fristen der gestrichelten Kanten stehen als Zahl der Tage aus den Konstanten der Fristfunktionen. -/
def ablaufDiagramm : Diagramm where
  titel := "Gang eines Verfahrens erster Instanz (ZPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "klage" "Klage\n(§§ 226, 227)" .anfang `AustrianLawLean.ZPO.Klage226 ``Klage226.klageinhalt "NOR12020360",
      (stelle { id := "mahn", beschriftung := "Zahlungsbefehl zu erlassen?\n(§ 244, Entscheidungsbaum)", art := .zwischen } (seiteZpo ++ "#mahnverfahren") "NOR40106062"),
      kn "zahlungsbefehl" "bedingter Zahlungsbefehl\n(§§ 245, 246)" .zwischen `AustrianLawLean.ZPO.Mahnverfahren245 ``Mahnverfahren245.mindestinhalt "NOR40030227",
      kn "zahlungsauftrag" "Zahlungsauftrag\n(§§ 555 ff, nicht modelliert)" .ende `AustrianLawLean.ZPO.Verfahrensgang ``Verfahrensgang.Mahnausgang.zahlungsauftrag "NOR40106062",
      kn "rechtskraft" "Zahlungsbefehl rechtskräftig\n(kein Einspruch)" .erfuellt `AustrianLawLean.ZPO.Mahnverfahren245 ``Mahnverfahren245.inRechtskraftOhneEinspruch "NOR40030227",
      kn "einspruch" "Einspruch\n(§§ 248, 249)" .zwischen `AustrianLawLean.ZPO.Mahnverfahren245 ``Mahnverfahren245.einspruchRechtzeitig "NOR40030232",
      kn "zurueckweisung" "Klage zurückzuweisen oder zu verbessern\n(§ 230 Abs 2, nicht modelliert)" .ende `AustrianLawLean.ZPO.Klage226 ``Klage226.beantwortungsAuftrag "NOR40030213",
      kn "auftrag" "Auftrag zur\nKlagebeantwortung\n(§ 230 Abs 1)" .zwischen `AustrianLawLean.ZPO.Klage226 ``Klage226.beantwortungsAuftrag "NOR40030213",
      kn "beantwortung" "Klagebeantwortung\n(§§ 239, 240)" .zwischen `AustrianLawLean.ZPO.Klagebeantwortung239 ``Klagebeantwortung239.beantwortungInhalt "NOR40030218",
      kn "tagsatzung" "Vorbereitende Tagsatzung\n(§ 257)" .zwischen `AustrianLawLean.ZPO.VorbereitendeTagsatzung257 ``VorbereitendeTagsatzung257.vorbereitendeTagsatzungAnzuberaumen "NOR40030237",
      kn "beweis" "Beweisaufnahme\n(§§ 276 ff)" .zwischen `AustrianLawLean.ZPO.Beweisaufnahme276 ``Beweisaufnahme276.aufnahmeInVerhandlung "NOR12020411",
      kn "schluss" "Schluss der Verhandlung\n(§ 193)" .zwischen `AustrianLawLean.ZPO.VerhandlungsSchluss193 ``VerhandlungsSchluss193.schlussErklaeren "NOR40030178",
      kn "urteil" "Urteil erster Instanz\nzugestellt (§ 464 Abs 2)" .zwischen `AustrianLawLean.ZPO.Verfahrensgang ``Verfahrensgang.berufungsfristBeginn "NOR12039811",
      (stelle { id := "berufung", beschriftung := "Berufung\n(§§ 464, 501; Entscheidungsbäume)", art := .ende } (seiteZpo ++ "#rechtsmittel") "NOR12039811") ]
  kanten :=
    [ { von := "klage", nach := "mahn", beschriftung := "Prüfung durch das Gericht" },
      { von := "mahn", nach := "zahlungsbefehl", beschriftung := "ja", url := seiteZpo ++ "#mahnverfahren" },
      { von := "mahn", nach := "zahlungsauftrag", beschriftung := "Zahlungsauftrag\nzu erlassen" },
      { von := "mahn", nach := "zurueckweisung", beschriftung := "nein: Klage\nzurückzuweisen" },
      { von := "mahn", nach := "auftrag", beschriftung := "nein: anderes Hindernis,\nkein Zahlungsbefehl" },
      { von := "zahlungsbefehl", nach := "einspruch", beschriftung := s!"Einspruch binnen\n{Mahnverfahren245.einspruchsfristVorgeschrieben} Tagen (§ 248 Abs 2)", frist := true,
        url := docs `AustrianLawLean.ZPO.Mahnverfahren245 ``Mahnverfahren245.einspruchFristEnde },
      { von := "zahlungsbefehl", nach := "rechtskraft", beschriftung := s!"{Mahnverfahren245.einspruchsfristVorgeschrieben} Tage ohne Einspruch\n(Fristablauf)", frist := true,
        url := docs `AustrianLawLean.ZPO.Mahnverfahren245 ``Mahnverfahren245.inRechtskraftOhneEinspruch },
      { von := "auftrag", nach := "beantwortung", beschriftung := s!"Beantwortung binnen\n{beantwortungsfristTage} Tagen (§ 230 Abs 1)", frist := true,
        url := docs `AustrianLawLean.ZPO.Klage226 ``Klage226.beantwortungsfristEnde },
      { von := "beantwortung", nach := "tagsatzung", beschriftung := s!"rechtzeitig beantwortet; Ladung\nmindestens {VorbereitendeTagsatzung257.vorbereitungsfristTage} Tage vorher (§ 257 Abs 1)", frist := true,
        url := docs `AustrianLawLean.ZPO.VorbereitendeTagsatzung257 ``VorbereitendeTagsatzung257.vorbereitungsfristGewahrt },
      { von := "einspruch", nach := "tagsatzung", beschriftung := s!"Einspruch erhoben; Ladung\nmindestens {VorbereitendeTagsatzung257.vorbereitungsfristTage} Tage vorher (§ 257 Abs 1)", frist := true,
        url := docs `AustrianLawLean.ZPO.VorbereitendeTagsatzung257 ``VorbereitendeTagsatzung257.vorbereitungsfristGewahrt },
      { von := "tagsatzung", nach := "beweis", beschriftung := "Streitverhandlung" },
      { von := "beweis", nach := "schluss", beschriftung := "erörtert und\nentscheidungsreif (Wertungen)",
        url := docs `AustrianLawLean.ZPO.VerhandlungsSchluss193 ``VerhandlungsSchluss193.schlussErklaeren },
      { von := "schluss", nach := "urteil", beschriftung := "Entscheidung, Zustellung" },
      { von := "urteil", nach := "berufung", beschriftung := s!"Berufung binnen\n{Verfahrensgang.fristTage} Tagen (§ 464 Abs 1)", frist := true,
        url := docs `AustrianLawLean.ZPO.Verfahrensgang ``Verfahrensgang.fristEnde } ]

/-- Die Kennung des Knotens, in dem die erste Phase für eine Klage endet: `zahlungsbefehl`, `zahlungsauftrag`, `zurueckweisung` (Klage zurückzuweisen) oder `auftrag`. -/
def Mahnausgang.ablaufKnoten : Verfahrensgang.Mahnausgang → String
  | .zahlungsbefehl => "zahlungsbefehl"
  | .zahlungsauftrag => "zahlungsauftrag"
  | .keinZahlungsbefehl .klageZurueckzuweisen => "zurueckweisung"
  | .keinZahlungsbefehl _ => "auftrag"

/-- Der Weg der ersten Phase für eine Klage: Klage, Prüfung nach § 244, dann der Knoten, den `mahnverfahren` bestimmt. -/
def ablaufWeg (k : Verfahrensgang.Mahnklage) : List String :=
  ["klage", "mahn", Mahnausgang.ablaufKnoten (Verfahrensgang.mahnverfahren k)]

/-- **Satz (die Verzweigung ist die Funktion):** Die erste Phase endet in `zahlungsbefehl` genau dann, wenn `mahnverfahren` den Zahlungsbefehl ergibt, in `zahlungsauftrag` genau beim Zahlungsauftrag
    beim Hindernis ‚Klage zurückzuweisen‘ in `zurueckweisung` (§ 230 Abs 2, nicht modelliert) und sonst im Auftrag zur Klagebeantwortung; für jede Klage. -/
theorem ablaufWeg_endet_im_ergebnis (k : Verfahrensgang.Mahnklage) :
    ((ablaufWeg k).getLast? = some "zahlungsbefehl" ↔ Verfahrensgang.mahnverfahren k = .zahlungsbefehl) ∧
    ((ablaufWeg k).getLast? = some "zahlungsauftrag" ↔ Verfahrensgang.mahnverfahren k = .zahlungsauftrag) ∧
    ((ablaufWeg k).getLast? = some "zurueckweisung" ↔ Verfahrensgang.mahnverfahren k = .keinZahlungsbefehl .klageZurueckzuweisen) ∧
    ((ablaufWeg k).getLast? = some "auftrag" ↔ ∃ h, h ≠ .klageZurueckzuweisen ∧ Verfahrensgang.mahnverfahren k = .keinZahlungsbefehl h) := by
  unfold ablaufWeg
  cases h : Verfahrensgang.mahnverfahren k with
  | zahlungsbefehl => simp [Mahnausgang.ablaufKnoten]
  | zahlungsauftrag => simp [Mahnausgang.ablaufKnoten]
  | keinZahlungsbefehl g => cases g <;> simp [Mahnausgang.ablaufKnoten]

/-- **Satz (der Weg ist ein Weg im Diagramm):** Jedes Paar aufeinanderfolgender Knoten von `ablaufWeg k` ist eine Kante von `ablaufDiagramm`, für jede Klage. -/
theorem ablaufWeg_folgt_kanten (k : Verfahrensgang.Mahnklage) : folgtKanten ablaufDiagramm (ablaufWeg k) = true := by
  unfold ablaufWeg
  cases Verfahrensgang.mahnverfahren k with
  | zahlungsbefehl => decide
  | zahlungsauftrag => decide
  | keinZahlungsbefehl g => cases g <;> simp only [Mahnausgang.ablaufKnoten] <;> decide

/-- **Satz (Auftrag und Zahlungsbefehl):** Ist kein Zahlungsbefehl zu erlassen, trägt der Vorsitzende die Beantwortung auf (`beantwortungsAuftrag false = besteht`); ist einer zu erlassen,
    regelt § 230 Abs 1 Satz 1 den Auftrag nicht (`nichtGeregelt`, nicht ‚ausgeschlossen‘). Der Auftrag-Zweig des Diagramms ist der erste Fall; die Funktion kennt die Einschränkung des
    § 230 Abs 2 nicht, das Diagramm leitet den Grund ‚Klage zurückzuweisen‘ deshalb in den grauen Knoten `zurueckweisung`. -/
theorem auftrag_und_zahlungsbefehl :
    Klage226.beantwortungsAuftrag false = .besteht ∧ Klage226.beantwortungsAuftrag true = .nichtGeregelt := by decide

/-- **Satz (vorbereitende Tagsatzung):** Sie ist anzuberaumen, wenn die Klagebeantwortung rechtzeitig war (Kante `beantwortung` nach `tagsatzung`) oder Einspruch erhoben wurde (Kante `einspruch`
    nach `tagsatzung`); ohne beides regelt § 257 Abs 1 nichts (`nichtGeregelt`): Das Diagramm hat dafür keine Kante. -/
theorem tagsatzung_nach_beantwortung_oder_einspruch :
    VorbereitendeTagsatzung257.vorbereitendeTagsatzungAnzuberaumen true false = .besteht ∧
    VorbereitendeTagsatzung257.vorbereitendeTagsatzungAnzuberaumen false true = .besteht ∧
    VorbereitendeTagsatzung257.vorbereitendeTagsatzungAnzuberaumen false false = .nichtGeregelt ∧
    hatKante ablaufDiagramm "beantwortung" "tagsatzung" = true ∧ hatKante ablaufDiagramm "einspruch" "tagsatzung" = true := by decide

/-- **Satz (Schluss der Verhandlung):** Die Kante von der Beweisaufnahme zum Schluss ist an zwei Wertungen geknüpft: `schlussErklaeren` ist `besteht` nur, wenn beide `ja` sind; ist eine `offen`
    und keine `nein`, ist es `offen`; ist eine `nein`, `nichtGeregelt`. -/
theorem schluss_zwei_wertungen :
    VerhandlungsSchluss193.schlussErklaeren .ja .ja = .besteht ∧
    VerhandlungsSchluss193.schlussErklaeren .ja .offen = .offen ∧
    VerhandlungsSchluss193.schlussErklaeren .offen .ja = .offen ∧
    VerhandlungsSchluss193.schlussErklaeren .nein .ja ≠ .besteht ∧
    VerhandlungsSchluss193.schlussErklaeren .ja .nein ≠ .besteht := by decide

/-- Kommt `teil` als zusammenhängender Text in `text` vor? (Über die Zeichenlisten, damit der Kernel es ausrechnet.) -/
def enthaelt (text teil : String) : Bool :=
  (List.range (text.length + 1)).any fun i => (text.toList.drop i).take teil.length == teil.toList

/-- Die Kanten mit Frist: Anfang, Ziel und die Zahl der Tage aus der Konstanten, die die Fristfunktion benutzt. -/
def fristKanten : List (String × String × Nat) :=
  [ ("zahlungsbefehl", "einspruch", Mahnverfahren245.einspruchsfristVorgeschrieben),
    ("zahlungsbefehl", "rechtskraft", Mahnverfahren245.einspruchsfristVorgeschrieben),
    ("auftrag", "beantwortung", beantwortungsfristTage),
    ("beantwortung", "tagsatzung", VorbereitendeTagsatzung257.vorbereitungsfristTage),
    ("einspruch", "tagsatzung", VorbereitendeTagsatzung257.vorbereitungsfristTage),
    ("urteil", "berufung", Verfahrensgang.fristTage) ]

/-- **Satz (die Fristkanten):** Genau die sechs Kanten von `fristKanten` sind Fristkanten (gestrichelt), und die Beschriftung jeder nennt die Tage der Konstanten
    (`einspruchsfristVorgeschrieben`, `beantwortungsfristTage`, `vorbereitungsfristTage`, `fristTage`) als ‚n Tage‘. -/
theorem frist_kanten :
    (ablaufDiagramm.kanten.filter (·.frist)).map (fun e => (e.von, e.nach)) = fristKanten.map (fun t => (t.1, t.2.1)) ∧
    ∀ t ∈ fristKanten, ∃ e ∈ ablaufDiagramm.kanten, e.frist = true ∧ e.von = t.1 ∧ e.nach = t.2.1 ∧
      enthaelt e.beschriftung (toString t.2.2 ++ " Tage") = true := by decide +kernel

/-- **Satz (jeder Knoten ist ein Link):** Jeder Knoten von `ablaufDiagramm` hat einen Link, und jede gestrichelte Kante ebenso. -/
theorem ablauf_verlinkt :
    alleKnotenVerlinkt ablaufDiagramm = true ∧ (ablaufDiagramm.kanten.filter (·.frist)).all (fun e => !e.url.isEmpty) = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt: eindeutige Kennungen, alle Kanten verbinden vorhandene Knoten. -/
theorem ablaufDiagramm_wohlgeformt : ablaufDiagramm.Wohlgeformt := by decide

/-- **Das Diagramm in Zahlen:** 14 Knoten (vier Endknoten: Zahlungsauftrag, Zurückweisung, Rechtskraft, Berufung), 14 Kanten; die DOT-Datei hat 6 + 14 + 14 = 34 Zeilen. -/
theorem ablaufDiagramm_zaehlen :
    ablaufDiagramm.knoten.length = 14 ∧ ablaufDiagramm.endknoten.length = 4 ∧ ablaufDiagramm.kanten.length = 14 ∧
    ablaufDiagramm.zeilen.length = 34 := by decide +kernel

end AustrianLawLean.ZPO.DiagrammAblauf
