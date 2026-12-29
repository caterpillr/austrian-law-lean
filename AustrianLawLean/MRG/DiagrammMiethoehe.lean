import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbaum ‚Gilt das Mietrechtsgesetz, und wie hoch darf die Miete sein?‘

Drei Bilder: (1) Geltungsbereich (§ 1 MRG, `NOR40105099`); (2) Höchstzins einer Wohnung im Vollanwendungsbereich (§§ 15a, 16 MRG, `NOR40268862`, `NOR40273694`);
(3) Frist für die Überprüfung (§ 16 Abs 8, § 27 Abs 3 MRG). Stand 29. Dezember 2026. Die Regeln kommen aus `MRG.Anwendungsbereich`, `MRG.Mietzins` und `RichtWG.Richtwert`.

## Befunde

* **Befund:** Bei den Antworten, die das Modell bestimmt, sagt das erste Bild für jede Wohnung dasselbe wie das Modell des Anwendungsbereichs (`geltung_wie_modell`).
* **Befund:** Beim unbefristeten Vertrag ist die Frist drei Jahre ab Vereinbarung; ohne Hemmung zählt nur das (`frist_unbefristet_wie_modell`).
* **Befund:** Die Richtwerte ab 1. April 2026 (`richtwerte_tabelle`).

## Zweifel

* Die Zuschläge und Abstriche, der Lagezuschlag und der angemessene Betrag sind Ermessen; der Baum rechnet sie nicht und sagt deshalb ‚offen‘.
* Bei gemeinnützigen Wohnungen gilt das Entgelt nach dem WGG; die Prüfung ist eigene Regel (§ 22 WGG) und nicht Teil dieses Baums.

## Nicht modelliert

* Geschäftsräume, Untermiete, Mietverträge vor dem 1. März 1994, die Höhe der Kategoriebeträge vor dem 1. Juli 2023, Anhebungen nach §§ 12a, 45, 46 MRG,
  Betriebskosten und die Untermiete.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Geltung des MRG und Miethöhe als Entscheidungsbaum (§§ 1, 15a, 16 MRG) | `geltung_wie_modell`, `frist_unbefristet_wie_modell`, `richtwerte_tabelle`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammMiethoehe

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein gbvText ausnahmeText)
open AustrianLawLean.MRG.Anwendungsbereich (Objekt Bereich bereich vollausnahmeGilt teilanwendung)
open AustrianLawLean.MRG.Mietzins (geltendmachungRechtzeitig kategorieDJeQm Mietende fristbeginnAbs8)
open AustrianLawLean.RichtWG.Richtwert (Bundesland richtwertAb2026)

def linkG (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Anwendungsbereich (`AustrianLawLean.MRG.Anwendungsbereich ++ n)
def linkZ (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Mietzins (`AustrianLawLean.MRG.Mietzins ++ n)
def linkRW : String := docs `AustrianLawLean.RichtWG.Richtwert `AustrianLawLean.RichtWG.Richtwert.richtwertAb2026

/-- Lage zu allen drei Bildern; alles darf unbekannt sein. -/
structure Lage where
  gbv : Wertung := .offen
  /-- Liegt eine Vollausnahme nach § 1 Abs 2 vor? -/
  ausnahme : Wertung := .offen
  /-- Liegt ein Fall der Teilanwendung nach § 1 Abs 4 vor? -/
  teil : Wertung := .offen
  /-- Bild 2: Vertrag vor dem 1. März 1994? -/
  alt : Wertung := .offen
  /-- Bild 2: Liegt ein Fall des § 16 Abs 1 vor? -/
  frei : Wertung := .offen
  /-- Bild 2: Fehlen Wasser oder Klosett in der Wohnung? -/
  substandard : Wertung := .offen
  /-- Befristeter Vertrag (auch ungültig befristet)? -/
  befristet : Wertung := .offen
  /-- Bild 2: Wurde die Miete ab dem 1. April 2026 vereinbart? -/
  abApril2026 : Wertung := .offen
  /-- Bild 2: Ist die Wohnung in brauchbarem Zustand? -/
  brauchbar : Wertung := .offen
  /-- Bild 3: Sind seit der Vereinbarung sicher noch keine drei Jahre vergangen? -/
  unterDrei : Wertung := .offen

/-! ## Erstes Bild: Gilt das Mietrechtsgesetz? -/

inductive BlattG where
  | gbv
  | ausnahme
  | teil
  | voll
  | unklar
  deriving DecidableEq, Repr

def geltungBaum : Baum Lage BlattG :=
  sicherNein "gbv" gbvText Lage.gbv "NOR40244831" (linkG `bereich)
    (sicherNein "ausnahme" ausnahmeText Lage.ausnahme "NOR40105099" (linkG `vollausnahmeGilt)
      (nurJa "teil" "Neubau ohne Förderung nach\nJuni 1953, Dachbodenausbau\nnach 2001, Zubau nach\nSeptember 2006,\nEigentumswohnung in einem Haus\nnach Mai 1945, oder Haus mit\nhöchstens zwei Wohnungen und\nVertrag vor 2002?" (fun l => l.teil = .ja) "NOR40105099" (linkG `teilanwendung) (.blatt .teil)
        (nurJa "teil-n" "Sind Sie sicher, dass nichts\ndavon zutrifft (zum Beispiel\nAltbau, nicht\nEigentumswohnung)?" (fun l => l.teil = .nein) "NOR40105099" (linkG `teilanwendung) (.blatt .voll) (.blatt .unklar)))
      (.blatt .ausnahme))
    (.blatt .gbv)

def BlattG.kasten : BlattG → Kasten
  | .gbv => ⟨"g-gbv", "Offen: Für gemeinnützige\nWohnungen gelten eigene Regeln\nzum Entgelt, der\nKündigungsschutz gilt. Das\nEntgelt kann man prüfen\nlassen, etwa bei der\nSchlichtungsstelle.", .ende, "NOR40244831", linkG `bereich⟩
  | .ausnahme => ⟨"g-aus", "Offen: Trifft eine dieser\nAusnahmen sicher zu, gilt das\nMietrechtsgesetz nicht, die\nMiete richtet sich nach dem\nVertrag. Sind Sie unsicher,\nlassen Sie es klären.\nUngewöhnlich hohe Miete prüfen\nlassen.", .ende, "NOR40105099", linkG `vollausnahmeGilt⟩
  | .teil => ⟨"g-teil", "Teilbereich: Keine gesetzliche\nMietgrenze wie im Altbau. Aber\nKündigungsschutz und\nBefristungsregeln gelten.\nUngewöhnlich hohe Miete\ntrotzdem prüfen lassen.", .ende, "NOR40105099", linkG `teilanwendung⟩
  | .voll => ⟨"g-voll", "Vollanwendung: Die Miete ist\nmeist begrenzt. Weiter im\nzweiten Bild.", .ende, "NOR40105099", linkG `bereich⟩
  | .unklar => ⟨"g-unklar", "Offen: Fragen Sie den\nVermieter nach der\nBaubewilligung oder sehen Sie\nim Grundbuch nach. Die\nMietberatung klärt, welches\nRecht gilt.", .ende, "NOR40105099", linkG `bereich⟩

/-! ## Zweites Bild: Wie hoch darf die Miete sein? -/

inductive BlattH where
  | alt
  | altOffen
  | ohneWasser
  | frei
  | kategorieDBrauchbar
  | kategorieDSchlecht
  | kategorieDAlt
  | kategorieDOffen
  | wasserOffen
  | richtwertBefristet
  | richtwertUnbefristet
  | richtwertOffen
  deriving DecidableEq, Repr

/-- Bild 2b: Höchstbeträge ohne Wasser oder WC (§ 16 Abs 5 MRG iVm § 15a Abs 1 Z 4). -/
def kategorieDBaum : Baum Lage BlattH :=
  nurJa "kd-neu" "Seit April 2026 vereinbart?" (fun l => l.abApril2026 = .ja) "NOR40273694" (linkZ `kategorieDJeQm)
            (.fragen3 "kd-br" "War die Wohnung bei\nVertragsabschluss brauchbar?\n(Ein Mangel zählt nur, wenn\nSie ihn gemeldet haben und er\nnicht in drei Monaten behoben\nwurde.)" Lage.brauchbar "NOR40268862" (linkZ `kategorieDJeQm)
              (.blatt .kategorieDBrauchbar) (.blatt .kategorieDSchlecht) (.blatt .kategorieDOffen))
            (.blatt .kategorieDAlt)

/-- Das erste Teilbild; `zweiter` steht an der Stelle des zweiten. -/
def hoeheKern (zweiter : Baum Lage BlattH) : Baum Lage BlattH :=
  nurJa "alt" "Wurde die Miete vor März 1994\nvereinbart?" (fun l => l.alt = .ja) "NOR40273694" (linkZ `fristbeginnAbs8) (.blatt .alt)
    (nurJa "alt-n" "Sicher ab März 1994?" (fun l => l.alt = .nein) "NOR40273694" (linkZ `fristbeginnAbs8)
      (sicherNein "frei" "Neubau nach Mai 1945 (auch\ndurch Um-, Auf-, Ein- oder\nZubau neu geschaffen), Denkmal\nmit viel Geld des Vermieters,\nTop-Wohnung über 130 m²\n(binnen sechs Monaten neu\nvermietet) oder unbefristet\nnach einem Jahr neu\nschriftlich fixiert?" Lage.frei "NOR40273694" (linkZ `freiVereinbart)
        (.fragen3 "kd" "Fehlt in der Wohnung Wasser oder WC?" Lage.substandard "NOR40268862" (linkZ `kategorie)
          zweiter
          (nurJa "bef" "Ist der Vertrag befristet?" (fun l => l.befristet = .ja) "NOR40273694" (linkZ `befristungsabschlag) (.blatt .richtwertBefristet)
            (nurJa "bef-n" "Sicher unbefristet?" (fun l => l.befristet = .nein) "NOR40273694" (linkZ `befristungsabschlag) (.blatt .richtwertUnbefristet) (.blatt .richtwertOffen)))
          (.blatt .wasserOffen))
        (.blatt .frei))
      (.blatt .altOffen))

/-- Der ganze Baum, den die Sätze auswerten. -/
def hoeheBaum : Baum Lage BlattH := hoeheKern kategorieDBaum

/-- Das Bild: an der Stelle des zweiten Teils steht ein Verweis. -/
def hoeheBildBaum : Baum Lage BlattH := hoeheKern (.blatt .ohneWasser)

def BlattH.kasten : BlattH → Kasten
  | .ohneWasser => ⟨"h-kd", "Weiter mit Bild 2b: Höchstbetrag\nohne Wasser oder WC.", .ende, "NOR40268862", linkZ `kategorie⟩
  | .alt => ⟨"h-alt", "Offen: Für so alte\nVereinbarungen gelten andere\nRegeln. Lassen Sie den Vertrag\nprüfen.", .ende, "NOR40273694", linkZ `fristbeginnAbs8⟩
  | .altOffen => ⟨"h-datum", "Offen: Suchen Sie, wann die\nMiete vereinbart wurde.", .ende, "NOR40273694", linkZ `fristbeginnAbs8⟩
  | .frei => ⟨"h-frei", "Offen: Dann darf die Miete\nmeist angemessen sein, ohne\nfeste Zahl, befristet auch\ndort 25 % weniger. Ob Ihr Fall\npasst, ist oft streitig.\nPrüfen lassen.", .ende, "NOR40273694", linkZ `freiVereinbart⟩
  | .kategorieDBrauchbar => ⟨"h-kd-br", "Ohne Wasser oder WC,\nbrauchbar: höchstens 2,25 Euro\nje m² und Monat (befristet 25\n% weniger). Mehr können Sie\nzurückverlangen (Bild 3).", .ende, "NOR40273694", linkZ `kategorieDJeQm⟩
  | .kategorieDSchlecht => ⟨"h-kd-s", "Ohne Wasser oder WC, nicht\nbrauchbar: höchstens 1,13 Euro\nje m² und Monat (befristet 25\n% weniger). Mehr können Sie\nzurückverlangen (Bild 3).", .ende, "NOR40273694", linkZ `kategorieDJeQm⟩
  | .kategorieDAlt => ⟨"h-kd-a", "Offen: Sehr niedrige\nHöchstbeträge, vor April 2026\nandere Zahlen als heute.\nLassen Sie den Betrag\nnachrechnen.", .ende, "NOR40273694", linkZ `kategorieDJeQm⟩
  | .kategorieDOffen => ⟨"h-kd-off", "Offen: Ob die Wohnung\nbrauchbar war, entscheidet\nüber den Höchstbetrag. Lassen\nSie den Zustand und die Miete\nprüfen.", .ende, "NOR40268862", linkZ `kategorieDJeQm⟩
  | .wasserOffen => ⟨"h-wc-off", "Offen: Fehlen Wasser oder WC\nin der Wohnung, gelten sehr\nniedrige Höchstbeträge. Sehen\nSie nach und lassen Sie die\nMiete prüfen.", .ende, "NOR40268862", linkZ `kategorie⟩
  | .richtwertBefristet => ⟨"h-bef", "Grundlage ist der Richtwert\nIhres Bundeslandes (Tabelle\nunten), mit Zuschlägen und\nAbstrichen. Befristet: 25 %\nweniger. Ob Ihre Miete zu hoch\nist, lassen Sie ausrechnen\n(Bild 3).", .ende, "NOR40273694", linkRW⟩
  | .richtwertUnbefristet => ⟨"h-unbef", "Grundlage ist der Richtwert\nIhres Bundeslandes (Tabelle\nunten), mit Zuschlägen und\nAbstrichen. Ob Ihre Miete zu\nhoch ist, lassen Sie\nausrechnen (Bild 3).", .ende, "NOR40273694", linkRW⟩
  | .richtwertOffen => ⟨"h-off", "Offen: Schauen Sie im Vertrag,\nob er befristet ist. Befristet\ndarf die Miete nur 75 %\nbetragen. Richtwert siehe\nTabelle unten.", .ende, "NOR40273694", linkRW⟩

/-! ## Drittes Bild: Bis wann überprüfen lassen? -/

inductive BlattF where
  | befristet
  | befristetOffen
  | rechtzeitig
  | spaet
  deriving DecidableEq, Repr

def fristBaum : Baum Lage BlattF :=
  nurJa "bef" "Ist eine Befristung\nvereinbart, auch eine\nungültige?" (fun l => l.befristet = .ja) "NOR40273694" (linkZ `geltendmachungRechtzeitig) (.blatt .befristet)
    (nurJa "bef-n" "Sicher gar keine Befristung?" (fun l => l.befristet = .nein) "NOR40273694" (linkZ `geltendmachungRechtzeitig)
      (nurJa "drei" "Ist die Mietvereinbarung\nsicher noch keine drei Jahre\nher?" (fun l => l.unterDrei = .ja) "NOR40273694" (linkZ `geltendmachungRechtzeitig) (.blatt .rechtzeitig) (.blatt .spaet))
      (.blatt .befristetOffen))

def BlattF.kasten : BlattF → Kasten
  | .befristet => ⟨"f-bef", "Meist haben Sie mindestens\ndrei Jahre und jedenfalls bis\nsechs Monate nach dem Ende\noder nachdem der Vertrag\nunbefristet wurde (bei\nungültiger Befristung reicht\ndafür ein Schreiben des\nVermieters). Jetzt handeln:\nSchlichtungsstelle oder\nGericht.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩
  | .befristetOffen => ⟨"f-offen", "Offen: Ob Ihr Vertrag\nbefristet ist, entscheidet die\nFrist. Lassen Sie ihn rasch\nprüfen und warten Sie nicht.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩
  | .rechtzeitig => ⟨"f-recht", "Noch in der Frist. Stellen Sie\nden Antrag bei der\nSchlichtungsstelle Ihrer\nGemeinde, sonst beim\nBezirksgericht, und zwar vor\nAblauf der drei Jahre.\nBestätigung aufheben.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩
  | .spaet => ⟨"f-spaet", "Offen: Nach drei Jahren ist es\nmeist zu spät. Ausnahmen: die\nMiete wurde später erhöht,\noder etwas hat die Frist\nangehalten. Prüfen lassen,\nbevor Sie aufgeben.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩

def geltungDiagramm : Diagramm := zeichnen "Gilt das Mietrechtsgesetz? (Wohnung)" BlattG.kasten geltungBaum
def hoeheDiagramm : Diagramm := zeichnen "Wie hoch darf die Miete sein? (Vollanwendung)" BlattH.kasten hoeheBildBaum
def kategorieDDiagramm : Diagramm := zeichnen "Ohne Wasser oder WC in der Wohnung" BlattH.kasten kategorieDBaum
def fristDiagramm : Diagramm := zeichnen "Bis wann die Miete prüfen lassen?" BlattF.kasten fristBaum

/-! ## Sätze -/

private def vonBool (b : Bool) : Wertung := if b then .ja else .nein

private def lageAus (o : Objekt) : Lage :=
  { ausnahme := vonBool (vollausnahmeGilt o), gbv := vonBool o.gemeinnuetzigeBauvereinigung, teil := vonBool (teilanwendung o) }

private def blattAus : Bereich → BlattG
  | .voll => .voll
  | .teil => .teil
  | .gemeinnuetzig => .gbv
  | .vollausnahme => .ausnahme
  | .nichtImMRG => .unklar
  | .wirtschaftspark => .unklar

/-- **Befund:** Für jede gemietete Wohnung (Raummiete) sagt das erste Bild, was das Modell des Anwendungsbereichs sagt. -/
theorem geltung_wie_modell (o : Objekt) (hr : o.raummiete = true) (hw : o.wohnung = true) :
    auswerten (lageAus o) geltungBaum = blattAus (bereich o) := by
  unfold bereich lageAus
  simp only [hr, hw, Bool.not_true, Bool.false_eq_true, ↓reduceIte, Bool.and_false]
  cases hv : vollausnahmeGilt o <;> cases hg : o.gemeinnuetzigeBauvereinigung <;> cases ht : teilanwendung o <;>
    simp [auswerten, geltungBaum, nurJa, sicherNein, vonBool, blattAus]

/-- **Befund:** Ist sicher keine Befristung vereinbart und keine Hemmung behauptet, ist die Frist des § 16 Abs 8 genau dann gewahrt,
wenn der Antrag innerhalb von drei Jahren ab der Vereinbarung einlangt. -/
theorem frist_unbefristet_wie_modell (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (v a : Datum) (e : Mietende) :
    geltendmachungRechtzeitig k (some false) v e a false =
      AustrianLawLean.Grundlagen.MaterielleFrist.inFrist k (Datum.plusJahre (fristbeginnAbs8 v) 3) a := by
  simp [geltendmachungRechtzeitig, AustrianLawLean.Grundlagen.MaterielleFrist.neinWirdOffen]
  cases AustrianLawLean.Grundlagen.MaterielleFrist.inFrist k (Datum.plusJahre (fristbeginnAbs8 v) 3) a <;> rfl

/-- **Befund:** Die Richtwerte ab 1. April 2026 in Cent je Quadratmeter, in der Reihenfolge Burgenland, Kärnten, Niederösterreich,
Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg, Wien; und die Höchstbeträge ohne Wasser oder WC. -/
theorem richtwerte_tabelle :
    Bundesland.alle.map richtwertAb2026 = [615, 789, 692, 730, 931, 930, 822, 1035, 674] ∧
    kategorieDJeQm true {} = 225 ∧ kategorieDJeQm false {} = 113 := by decide

/-- **Befund:** Die Teilung in zwei Bilder ändert kein Ergebnis: Wo das erste auf das zweite verweist, liefert dieses dasselbe wie der ganze Baum. -/
theorem hoehe_geteilt (l : Lage) :
    auswerten l hoeheBaum = (match auswerten l hoeheBildBaum with
      | .ohneWasser => auswerten l kategorieDBaum
      | b => b) := by
  cases h0 : l.alt <;> cases h1 : l.frei <;> cases h2 : l.substandard <;> cases h3 : l.befristet <;>
    simp [hoeheBaum, hoeheBildBaum, hoeheKern, sicherNein, Baum.fragen3, Frage.dreifach, drei, stelle, nurJa, auswerten, h0, h1, h2, h3]

/-- **Befund:** Jedes Blatt aller drei Bäume ist erreichbar. -/
theorem miethoehe_jedes_blatt :
    [({ gbv := .nein, ausnahme := .ja } : Lage), { gbv := .ja }, { gbv := .nein, ausnahme := .nein, teil := .ja }, { gbv := .nein, ausnahme := .nein, teil := .nein }, { gbv := .nein, ausnahme := .nein }].map (auswerten · geltungBaum) =
      [.ausnahme, .gbv, .teil, .voll, .unklar] ∧
    [({ alt := .ja } : Lage), {}, { alt := .nein }, { alt := .nein, frei := .nein, substandard := .ja, abApril2026 := .ja, brauchbar := .ja },
      { alt := .nein, frei := .nein, substandard := .ja, abApril2026 := .ja, brauchbar := .nein }, { alt := .nein, frei := .nein, substandard := .ja, abApril2026 := .ja },
      { alt := .nein, frei := .nein, substandard := .ja }, { alt := .nein, frei := .nein }, { alt := .nein, frei := .nein, substandard := .nein, befristet := .ja },
      { alt := .nein, frei := .nein, substandard := .nein, befristet := .nein }, { alt := .nein, frei := .nein, substandard := .nein }].map (auswerten · hoeheBaum) =
      [.alt, .altOffen, .frei, .kategorieDBrauchbar, .kategorieDSchlecht, .kategorieDOffen, .kategorieDAlt, .wasserOffen, .richtwertBefristet, .richtwertUnbefristet, .richtwertOffen] ∧
    [({ befristet := .ja } : Lage), {}, { befristet := .nein, unterDrei := .ja }, { befristet := .nein }].map (auswerten · fristBaum) =
      [.befristet, .befristetOffen, .rechtzeitig, .spaet] := by
  decide

theorem miethoehe_anfang :
    (geltungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gbv"] ∧
    (hoeheDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["alt"] ∧
    (kategorieDDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["kd-neu"] ∧
    (fristDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["bef"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem miethoehe_offen_sichtbar :
    offeneGezeichnet BlattG.kasten [geltungBaum] = true ∧ offeneGezeichnet BlattH.kasten [hoeheBildBaum] = true ∧ offeneGezeichnet BlattH.kasten [kategorieDBaum] = true ∧ offeneGezeichnet BlattF.kasten [fristBaum] = true := by decide +kernel

theorem miethoehe_verlinkt :
    alleKnotenVerlinkt geltungDiagramm = true ∧ alleKnotenVerlinkt hoeheDiagramm = true ∧ alleKnotenVerlinkt kategorieDDiagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true := by
  decide +kernel

theorem miethoehe_wohlgeformt : geltungDiagramm.Wohlgeformt ∧ hoeheDiagramm.Wohlgeformt ∧ kategorieDDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem miethoehe_pfeile_eindeutig :
    (geltungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (hoeheDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (kategorieDDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.MRG.DiagrammMiethoehe
