import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbaum ‚Gilt das Mietrechtsgesetz, und wie hoch darf die Miete sein?‘

Drei Bilder: (1) Geltungsbereich (§ 1 MRG, `NOR40105099`); (2) Höchstzins einer Wohnung im Vollanwendungsbereich (§§ 15a, 16 MRG, `NOR40268862`, `NOR40273694`);
(3) Frist für die Überprüfung (§ 16 Abs 8, § 27 Abs 3 MRG). Stand 29. Dezember 2026. Die Regeln kommen aus `MRG.Anwendungsbereich`, `MRG.Mietzins` und `RichtWG.Richtwert`.

## Befunde

* **Befund:** Das erste Bild ist für jede Wohnung gleich dem Modell des Anwendungsbereichs (`geltung_wie_modell`).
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
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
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
  nurJa "ausnahme" "Haus mit höchstens zwei Wohnungen,\nDienstwohnung, Heim oder betreutes\nWohnen, oder reine Ferienwohnung\nneben dem Hauptwohnsitz?" (fun l => l.ausnahme = .ja) "NOR40105099" (linkG `vollausnahmeGilt) (.blatt .ausnahme)
    (nurJa "keine" "Sind Sie sicher, dass nichts davon\nzutrifft?" (fun l => l.ausnahme = .nein) "NOR40105099" (linkG `vollausnahmeGilt)
      (nurJa "gbv" "Ist es eine Genossenschafts- oder\ngemeinnützige Wohnung?" (fun l => l.gbv = .ja) "NOR40105099" (linkG `bereich) (.blatt .gbv)
        (nurJa "teil" "Neubau ohne Förderung nach Juni 1953,\nDachbodenausbau nach 2001, Zubau nach\nSeptember 2006, oder Eigentumswohnung\nin einem Haus nach Mai 1945?" (fun l => l.teil = .ja) "NOR40105099" (linkG `teilanwendung) (.blatt .teil)
          (nurJa "teil-n" "Sind Sie sicher, dass nichts davon\nzutrifft (zum Beispiel Altbau, nicht\nEigentumswohnung)?" (fun l => l.teil = .nein) "NOR40105099" (linkG `teilanwendung) (.blatt .voll) (.blatt .unklar))))
      (.blatt .unklar))

def BlattG.kasten : BlattG → Kasten
  | .gbv => ⟨"g-gbv", "Offen: Für gemeinnützige Wohnungen\nrichtet sich das Entgelt nach eigenen\nRegeln. Das Entgelt kann man\nprüfen lassen, etwa bei der\nSchlichtungsstelle.", .ende, "NOR40244831", linkG `bereich⟩
  | .ausnahme => ⟨"g-aus", "Das Mietrechtsgesetz gilt nicht. Es\ngilt, was im Vertrag steht, ohne die\nGrenzen dieses Gesetzes. Ungewöhnlich\nhohe Miete trotzdem prüfen lassen.", .ende, "NOR40105099", linkG `vollausnahmeGilt⟩
  | .teil => ⟨"g-teil", "Teilbereich: Keine gesetzliche\nMietgrenze wie im Altbau. Aber\nKündigungsschutz und Befristungsregeln\ngelten. Ungewöhnlich hohe Miete\ntrotzdem prüfen lassen.", .ende, "NOR40105099", linkG `teilanwendung⟩
  | .voll => ⟨"g-voll", "Vollanwendung: Die Miete ist meist\nbegrenzt. Weiter im zweiten Bild.", .ende, "NOR40105099", linkG `bereich⟩
  | .unklar => ⟨"g-unklar", "Offen: Fragen Sie den Vermieter nach\nder Baubewilligung oder sehen Sie im\nGrundbuch nach. Die Mietberatung\nklärt, welches Recht gilt.", .ende, "NOR40105099", linkG `bereich⟩

/-! ## Zweites Bild: Wie hoch darf die Miete sein? -/

inductive BlattH where
  | alt
  | altOffen
  | frei
  | kategorieDBrauchbar
  | kategorieDSchlecht
  | kategorieDAlt
  | richtwertBefristet
  | richtwertUnbefristet
  | richtwertOffen
  deriving DecidableEq, Repr

def hoeheBaum : Baum Lage BlattH :=
  nurJa "alt" "Wurde die Miete vor März 1994\nvereinbart?" (fun l => l.alt = .ja) "NOR40273694" (linkZ `fristbeginnAbs8) (.blatt .alt)
    (nurJa "alt-n" "Sicher ab März 1994?" (fun l => l.alt = .nein) "NOR40273694" (linkZ `fristbeginnAbs8)
      (nurJa "frei" "Neubau nach Mai 1945, Denkmal mit\nviel Geld des Vermieters, sehr große\nTop-Wohnung (über 130 m²) oder unbefristet\nnach einem Jahr neu schriftlich fixiert?" (fun l => l.frei = .ja) "NOR40273694" (linkZ `freiVereinbart) (.blatt .frei)
        (nurJa "kd" "Fehlt in der Wohnung Wasser oder WC?" (fun l => l.substandard = .ja) "NOR40268862" (linkZ `kategorie)
          (nurJa "kd-neu" "Seit April 2026 vereinbart?" (fun l => l.abApril2026 = .ja) "NOR40273694" (linkZ `kategorieDJeQm)
            (nurJa "kd-br" "Ist die Wohnung in brauchbarem\nZustand?" (fun l => l.brauchbar = .ja) "NOR40273694" (linkZ `kategorieDJeQm) (.blatt .kategorieDBrauchbar) (.blatt .kategorieDSchlecht))
            (.blatt .kategorieDAlt))
          (nurJa "bef" "Ist der Vertrag befristet?" (fun l => l.befristet = .ja) "NOR40273694" (linkZ `befristungsabschlag) (.blatt .richtwertBefristet)
            (nurJa "bef-n" "Sicher unbefristet?" (fun l => l.befristet = .nein) "NOR40273694" (linkZ `befristungsabschlag) (.blatt .richtwertUnbefristet) (.blatt .richtwertOffen)))))
      (.blatt .altOffen))

def BlattH.kasten : BlattH → Kasten
  | .alt => ⟨"h-alt", "Offen: Für so alte Vereinbarungen\ngelten andere Regeln. Lassen Sie den\nVertrag prüfen.", .ende, "NOR40273694", linkZ `fristbeginnAbs8⟩
  | .altOffen => ⟨"h-datum", "Offen: Suchen Sie, wann die Miete\nvereinbart wurde.", .ende, "NOR40273694", linkZ `fristbeginnAbs8⟩
  | .frei => ⟨"h-frei", "Offen: Dann darf die Miete meist\nangemessen sein, ohne feste Zahl.\nOb Ihr Fall passt, ist oft streitig.\nPrüfen lassen.", .ende, "NOR40273694", linkZ `freiVereinbart⟩
  | .kategorieDBrauchbar => ⟨"h-kd-br", "Ohne Wasser oder WC, brauchbar:\nhöchstens 2,25 Euro je m² und Monat\n(befristet 25 % weniger). Mehr können\nSie zurückverlangen (Bild 3).", .ende, "NOR40273694", linkZ `kategorieDJeQm⟩
  | .kategorieDSchlecht => ⟨"h-kd-s", "Ohne Wasser oder WC, nicht brauchbar:\nhöchstens 1,13 Euro je m² und Monat\n(befristet 25 % weniger). Mehr können\nSie zurückverlangen (Bild 3).", .ende, "NOR40273694", linkZ `kategorieDJeQm⟩
  | .kategorieDAlt => ⟨"h-kd-a", "Offen: Sehr niedrige Höchstbeträge,\nvor April 2026 andere Zahlen als heute.\nLassen Sie den Betrag nachrechnen.", .ende, "NOR40273694", linkZ `kategorieDJeQm⟩
  | .richtwertBefristet => ⟨"h-bef", "Grundlage ist der Richtwert Ihres\nBundeslandes (Tabelle unten), mit Zu-\nschlägen und Abstrichen. Befristet:\n25 % weniger. Ob Ihre Miete zu hoch\nist, lassen Sie ausrechnen (Bild 3).", .ende, "NOR40273694", linkRW⟩
  | .richtwertUnbefristet => ⟨"h-unbef", "Grundlage ist der Richtwert Ihres\nBundeslandes (Tabelle unten), mit Zu-\nschlägen und Abstrichen. Ob Ihre Miete\nzu hoch ist, lassen Sie ausrechnen\n(Bild 3).", .ende, "NOR40273694", linkRW⟩
  | .richtwertOffen => ⟨"h-off", "Offen: Schauen Sie im Vertrag, ob er\nbefristet ist. Befristet darf die Miete\nnur 75 % betragen. Richtwert siehe\nTabelle unten.", .ende, "NOR40273694", linkRW⟩

/-! ## Drittes Bild: Bis wann überprüfen lassen? -/

inductive BlattF where
  | befristet
  | befristetOffen
  | rechtzeitig
  | spaet
  deriving DecidableEq, Repr

def fristBaum : Baum Lage BlattF :=
  nurJa "bef" "Ist eine Befristung vereinbart,\nauch eine ungültige?" (fun l => l.befristet = .ja) "NOR40273694" (linkZ `geltendmachungRechtzeitig) (.blatt .befristet)
    (nurJa "bef-n" "Sicher gar keine Befristung?" (fun l => l.befristet = .nein) "NOR40273694" (linkZ `geltendmachungRechtzeitig)
      (nurJa "drei" "Ist die Mietvereinbarung sicher noch\nkeine drei Jahre her?" (fun l => l.unterDrei = .ja) "NOR40273694" (linkZ `geltendmachungRechtzeitig) (.blatt .rechtzeitig) (.blatt .spaet))
      (.blatt .befristetOffen))

def BlattF.kasten : BlattF → Kasten
  | .befristet => ⟨"f-bef", "Meist haben Sie mindestens drei Jahre\nund jedenfalls bis sechs Monate nach\ndem Ende. Trotzdem jetzt handeln:\nSchlichtungsstelle oder Gericht.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩
  | .befristetOffen => ⟨"f-offen", "Offen: Ob Ihr Vertrag befristet ist,\nentscheidet die Frist. Lassen Sie ihn\nrasch prüfen und warten Sie nicht.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩
  | .rechtzeitig => ⟨"f-recht", "Noch in der Frist. Stellen Sie den\nAntrag bei der Schlichtungsstelle Ihrer\nGemeinde, sonst beim Bezirksgericht,\nund zwar vor Ablauf der drei Jahre.\nBestätigung aufheben.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩
  | .spaet => ⟨"f-spaet", "Offen: Nach drei Jahren ist es meist\nzu spät. Ausnahmen: die Miete wurde\nspäter erhöht, oder etwas hat die\nFrist angehalten. Prüfen lassen, bevor\nSie aufgeben.", .ende, "NOR40273694", linkZ `geltendmachungRechtzeitig⟩

def geltungDiagramm : Diagramm := zeichnen "Gilt das Mietrechtsgesetz? (Wohnung)" BlattG.kasten geltungBaum
def hoeheDiagramm : Diagramm := zeichnen "Wie hoch darf die Miete sein? (Vollanwendung)" BlattH.kasten hoeheBaum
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
    simp [auswerten, geltungBaum, nurJa, vonBool, blattAus]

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

/-- **Befund:** Jedes Blatt aller drei Bäume ist erreichbar. -/
theorem miethoehe_jedes_blatt :
    [({ ausnahme := .ja } : Lage), { ausnahme := .nein, gbv := .ja }, { ausnahme := .nein, teil := .ja }, { ausnahme := .nein, teil := .nein }, { ausnahme := .nein }].map (auswerten · geltungBaum) =
      [.ausnahme, .gbv, .teil, .voll, .unklar] ∧
    [({ alt := .ja } : Lage), {}, { alt := .nein, frei := .ja }, { alt := .nein, substandard := .ja, abApril2026 := .ja, brauchbar := .ja },
      { alt := .nein, substandard := .ja, abApril2026 := .ja }, { alt := .nein, substandard := .ja }, { alt := .nein, befristet := .ja },
      { alt := .nein, befristet := .nein }, { alt := .nein }].map (auswerten · hoeheBaum) =
      [.alt, .altOffen, .frei, .kategorieDBrauchbar, .kategorieDSchlecht, .kategorieDAlt, .richtwertBefristet, .richtwertUnbefristet, .richtwertOffen] ∧
    [({ befristet := .ja } : Lage), {}, { befristet := .nein, unterDrei := .ja }, { befristet := .nein }].map (auswerten · fristBaum) =
      [.befristet, .befristetOffen, .rechtzeitig, .spaet] := by
  decide

theorem miethoehe_anfang :
    (geltungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ausnahme"] ∧
    (hoeheDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["alt"] ∧
    (fristDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["bef"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem miethoehe_offen_sichtbar :
    offeneGezeichnet BlattG.kasten [geltungBaum] = true ∧ offeneGezeichnet BlattH.kasten [hoeheBaum] = true ∧ offeneGezeichnet BlattF.kasten [fristBaum] = true := by decide +kernel

theorem miethoehe_verlinkt :
    alleKnotenVerlinkt geltungDiagramm = true ∧ alleKnotenVerlinkt hoeheDiagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true := by
  decide +kernel

theorem miethoehe_wohlgeformt : geltungDiagramm.Wohlgeformt ∧ hoeheDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem miethoehe_pfeile_eindeutig :
    (geltungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (hoeheDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.MRG.DiagrammMiethoehe
