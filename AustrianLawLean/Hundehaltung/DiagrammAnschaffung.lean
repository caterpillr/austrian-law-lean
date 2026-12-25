import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.Hundehaltung.Uebersicht

/-!
# Entscheidungsbaum: Ich will einen Hund anschaffen, was brauche ich?

Zwei kleine Bäume, damit die Bilder am Handy lesbar bleiben. Der erste (`kursDiagramm`) fragt nach dem
Theoriekurs des Bundes (2. Tierhaltungsverordnung § 2a) und ist ein Wert: `auswerten` folgt ihm, und der Satz
`baum_wie_befreit` zeigt, dass dabei dasselbe herauskommt wie bei `TSchG.Hundehaltung.kursBefreit`. Der zweite
(`landDiagramm`) fragt nach dem Bundesland und, wo es zählt, nach der Rasse; der Satz `land_blaetter_stimmen`
prüft jedes Ende gegen die Fachfunktionen, aus denen auch die Tabellen der Übersichtsseite entstehen. Zahlen
in den Kästen kommen aus diesen Funktionen.

## Rechtsprechung

Siehe die eingebundenen Module.

## Befunde

* **Der Kursbaum rechnet die Befreiung (`baum_wie_befreit`):** Für jede Aufnahme und alle Angaben endet der
  Baum bei dem Ergebnis, das `kursBefreit` liefert; bleibt die Frage nach den übrigen Ausnahmen offen, ist auch
  das Ergebnis offen.
* **Jedes Land-Ende passt zum Land (`land_blaetter_stimmen`):** Wo ein Ende einen Landeskurs, eine
  Versicherung, den Hundeführschein oder keinen Kurs nennt, sagt das die Funktion des Landes auch.

Vereinfacht: Die Frage nach dem Alter und die Wortlaute in den Kästen sind von Hand gesetzt. Die
Mindestalter, die nur für auffällige oder gefährliche Hunde gelten, Befreiungen von den Landeskursen und
Gemeindeverordnungen stehen nicht im Bild.

## Nicht modelliert

Alles, was die eingebundenen Module nicht modellieren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zur Anschaffung eines Hundes als Diagramm | `baum_wie_befreit`, `land_blaetter_stimmen`

set_option autoImplicit false

namespace AustrianLawLean.Hundehaltung.DiagrammAnschaffung

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs hatKante alleKnotenVerlinkt risUrl)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.TSchG.Hundehaltung (Datum Haltung kursBefreit haltungGenuegt)
open AustrianLawLean.Hundehaltung.Uebersicht (stichtag)

/-! ## Erster Baum: der Kurs des Bundes -/

/-- Die Angaben zur Person. -/
structure Angaben where
  /-- Wurde ihr schon ein Hund behördlich abgenommen? -/
  abgenommen : Bool
  /-- Hält sie schon einen gemeldeten Hund? -/
  haelt : Bool
  /-- Eine frühere, gemeldete Haltung (`none`: keine). -/
  frueher : Option Haltung
  /-- Trifft eine der übrigen Ausnahmen zu? -/
  uebrige : Wertung

/-- Die vier Fragen des Baums. -/
inductive Frage where
  /-- Behördliche Abnahme. -/
  | abnahme
  /-- Schon ein gemeldeter Hund. -/
  | haelt
  /-- Früher ein gemeldeter Hund. -/
  | frueher
  /-- Übrige Ausnahmen. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Antwort auf eine Frage. -/
def antwort (aufnahme : Datum) (a : Angaben) : Frage → Wertung
  | .abnahme => Wertung.ofBool a.abgenommen
  | .haelt => Wertung.ofBool a.haelt
  | .frueher => Wertung.ofBool (match a.frueher with | some h => haltungGenuegt aufnahme h | none => false)
  | .andere => a.uebrige

/-- Der Baum: ein Ergebnis (befreit: ja, nein, offen) oder eine Frage mit drei Teilbäumen. -/
inductive Baum where
  /-- Ende. -/
  | blatt (befreit : Wertung)
  /-- Frage. -/
  | frage (f : Frage) (ja nein unbekannt : Baum)

/-- Den Fragen folgen. -/
def auswerten (aufnahme : Datum) (a : Angaben) : Baum → Wertung
  | .blatt e => e
  | .frage f j n u => match antwort aufnahme a f with
    | .ja => auswerten aufnahme a j
    | .nein => auswerten aufnahme a n
    | .offen => auswerten aufnahme a u

/-- Der Baum zum Theoriekurs. -/
def kursBaum : Baum :=
  .frage .abnahme (.blatt .nein)
    (.frage .haelt (.blatt .ja)
      (.frage .frueher (.blatt .ja) (.frage .andere (.blatt .ja) (.blatt .nein) (.blatt .offen)) (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

/-- **Satz (Baum und Prüfer):** Der gezeichnete Baum liefert dasselbe wie `kursBefreit`. -/
theorem baum_wie_befreit (aufnahme : Datum) (a : Angaben) :
    auswerten aufnahme a kursBaum = kursBefreit aufnahme a.haelt a.frueher a.uebrige a.abgenommen := by
  obtain ⟨ab, h, f, u⟩ := a
  cases ab
  · cases h
    · cases f with
      | none => cases u <;> rfl
      | some x =>
        cases hx : haltungGenuegt aufnahme x <;> cases u <;>
          simp [kursBaum, auswerten, antwort, kursBefreit, hx, Wertung.ofBool]
    · rfl
  · rfl

/-- Adresse eines Landesgesetzes im RIS. -/
def risLand (dok : String) : String :=
  "https://www.ris.bka.gv.at/Dokumente/Landesnormen/" ++ dok ++ "/" ++ dok ++ ".html"

/-- Ein Knoten mit Link auf eine Deklaration und, wenn genannt, auf den Text im RIS. -/
def knoten (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (ris : String := "") : Knoten :=
  { id, beschriftung, art, url := docs modul decl, ris }

/-- Die Knoten des Kursbaums samt der Altersfrage davor. -/
def kursKnoten : List Knoten :=
  [ knoten "alter" "Sind Sie unter 16?" .anfang `AustrianLawLean.TSchG.Hundehaltung
      `AustrianLawLean.TSchG.Hundehaltung.abgabeVerstoss (risUrl "NOR40245985"),
    knoten "jung" ("Ohne Einwilligung der\nErziehungsberechtigten\nbekommen Sie keinen Hund.\nOberösterreich: halten erst\nab " ++
        toString OoeHHG.Hundehaltung.mindestalterHalter ++ ". Eine erwachsene Person\nsoll den Hund halten.") .ende
      `AustrianLawLean.TSchG.Hundehaltung `AustrianLawLean.TSchG.Hundehaltung.abgabeVerstoss (risUrl "NOR40245985"),
    knoten "abnahme" "Hat Ihnen die Behörde\nschon einmal einen Hund\nabgenommen?" .zwischen `AustrianLawLean.TSchG.Hundehaltung
      `AustrianLawLean.TSchG.Hundehaltung.kursBefreit (risUrl "NOR40278569"),
    knoten "haelt" "Haben Sie jetzt schon\neinen gemeldeten Hund?" .zwischen `AustrianLawLean.TSchG.Hundehaltung
      `AustrianLawLean.TSchG.Hundehaltung.kursBefreit (risUrl "NOR40278569"),
    knoten "frueher" "Hatten Sie einen gemeldeten\nHund mindestens 2 Jahre,\nund das endete vor höchstens\n2 Jahren?" .zwischen
      `AustrianLawLean.TSchG.Hundehaltung `AustrianLawLean.TSchG.Hundehaltung.haltungGenuegt (risUrl "NOR40278569"),
    knoten "andere" "Sind Sie vom Fach\n(etwa Tierärztin,\nHundetrainer,\nDiensthundeführerin)?" .zwischen
      `AustrianLawLean.TSchG.Hundehaltung `AustrianLawLean.TSchG.Hundehaltung.kursBefreit (risUrl "NOR40278569"),
    knoten "frei" "Kein Bundeskurs nötig.\nDer Kurs Ihres Landes\nkann trotzdem gelten." .erfuellt
      `AustrianLawLean.TSchG.Hundehaltung `AustrianLawLean.TSchG.Hundehaltung.kursBefreit (risUrl "NOR40278569"),
    knoten "kurs" ("Bundeskurs vor der\nAnschaffung machen\n(" ++ toString TSchG.Hundehaltung.mindestEinheiten ++
        " Einheiten).\nAb 6 Monaten: dazu\nPraxis mit dem Hund.") .ende `AustrianLawLean.TSchG.Hundehaltung `AustrianLawLean.TSchG.Hundehaltung.sachkunde
      (risUrl "NOR40263309"),
    knoten "offen" "OFFEN\nVor der Anschaffung beim\nKursanbieter nachfragen." .offen `AustrianLawLean.TSchG.Hundehaltung
      `AustrianLawLean.TSchG.Hundehaltung.kursBefreit (risUrl "NOR40278569") ]

/-- Der erste Baum als Bild. -/
def kursDiagramm : Diagramm where
  titel := "Brauche ich den Kurs\ndes Bundes?"
  richtung := .obenUnten
  knoten := kursKnoten
  kanten :=
    [ { von := "alter", nach := "jung", beschriftung := "ja" },
      { von := "alter", nach := "abnahme", beschriftung := "nein" },
      { von := "abnahme", nach := "kurs", beschriftung := "ja" },
      { von := "abnahme", nach := "haelt", beschriftung := "nein" },
      { von := "haelt", nach := "frei", beschriftung := "ja" },
      { von := "haelt", nach := "frueher", beschriftung := "nein" },
      { von := "frueher", nach := "frei", beschriftung := "ja" },
      { von := "frueher", nach := "andere", beschriftung := "nein" },
      { von := "andere", nach := "frei", beschriftung := "ja" },
      { von := "andere", nach := "kurs", beschriftung := "nein" },
      { von := "andere", nach := "offen", beschriftung := "weiß nicht" } ]

/-- Kennung des Endes zu einem Ergebnis. -/
def kursEnde : Wertung → String
  | .ja => "frei"
  | .nein => "kurs"
  | .offen => "offen"

/-- Kennung eines Teilbaums. -/
def Baum.kennung : Baum → String
  | .blatt e => kursEnde e
  | .frage .abnahme _ _ _ => "abnahme"
  | .frage .haelt _ _ _ => "haelt"
  | .frage .frueher _ _ _ => "frueher"
  | .frage .andere _ _ _ => "andere"

/-- Alle Teilbäume. -/
def Baum.teilbaeume : Baum → List Baum
  | .blatt e => [.blatt e]
  | .frage f j n u => .frage f j n u :: (j.teilbaeume ++ n.teilbaeume ++ u.teilbaeume)

/-- **Satz (Bild und Baum):** Zu jeder Frage führt für ‚ja‘ und ‚nein‘ (bei den übrigen Ausnahmen auch für
    ‚weiß nicht‘) ein Pfeil zum Teilbaum, mit dem der Prüfer weiterrechnet. -/
theorem kurs_antworten_haben_pfeile :
    (kursBaum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f j n u => hatKante kursDiagramm t.kennung j.kennung && hatKante kursDiagramm t.kennung n.kennung &&
          (f != .andere || hatKante kursDiagramm t.kennung u.kennung)) = true := by
  decide +kernel

/-! ## Zweiter Baum: was das Land dazu verlangt -/

/-- Die Enden des zweiten Baums. -/
inductive Blatt where
  /-- Wien, Listenhund. -/
  | wienListe
  /-- Wien, anderer Hund. -/
  | wien
  /-- Niederösterreich, Listenhund. -/
  | noeListe
  /-- Niederösterreich, anderer Hund. -/
  | noe
  /-- Oberösterreich, Listen- oder großer Hund. -/
  | ooeGross
  /-- Oberösterreich, kleiner Hund ohne Liste. -/
  | ooe
  /-- Vorarlberg, Kampfhund. -/
  | vbgListe
  /-- Vorarlberg, anderer Hund. -/
  | vbg
  /-- Länder mit Kurs, ohne Rassenliste. -/
  | mitKurs
  /-- Länder ohne Kurs für gewöhnliche Hunde. -/
  | ohneKurs
  deriving DecidableEq, Repr

/-- Ein Land fragt entweder nach dem Hund (mit zwei Enden) oder hat ein Ende. -/
inductive Zweig where
  /-- Ein Ende. -/
  | ende (b : Blatt)
  /-- Frage nach dem Hund. -/
  | hund (ja nein : Blatt)
  deriving DecidableEq, Repr

/-- Der Zweig je Land. -/
def zweig : Bundesland → Zweig
  | .wien => .hund .wienListe .wien
  | .niederoesterreich => .hund .noeListe .noe
  | .oberoesterreich => .hund .ooeGross .ooe
  | .vorarlberg => .hund .vbgListe .vbg
  | .salzburg | .steiermark | .tirol => .ende .mitKurs
  | .kaernten | .burgenland => .ende .ohneKurs

/-- Das Ende zu Land und Hund (`besonders`: Liste, in Oberösterreich auch groß). -/
def auswertenLand (l : Bundesland) (besonders : Bool) : Blatt :=
  match zweig l with
  | .ende b => b
  | .hund j n => if besonders then j else n

/-- Passt das Ende zu dem, was die Funktionen des Landes liefern? -/
def stimmt (l : Bundesland) : Blatt → Bool
  | .wienListe => Hundehaltung.listenhundNachweis l == some .hundefuehrscheinPruefung &&
      Hundehaltung.listenhundVerstoss l false true == some true && Hundehaltung.listenhundVerstoss l true true == some false
  | .wien => Uebersicht.sachkunde l == .vorAnschaffung
  | .noeListe => Hundehaltung.listenhundNachweis l == some .erweiterteSachkunde &&
      Hundehaltung.listenhundVerstoss l false true == some true
  | .noe => Uebersicht.sachkunde l == .stunden NOeHHG.Fuehren.allgemeineSachkundeStunden
  | .ooeGross => OoeHHG.Hundehaltung.grosserHund { OoeHHG.Hundehaltung.gewoehnlich with widerristCm := 40 } &&
      Uebersicht.sachkunde l == .stunden OoeHHG.Hundehaltung.sachkundeStunden
  | .ooe => !OoeHHG.Hundehaltung.grosserHund OoeHHG.Hundehaltung.gewoehnlich &&
      Uebersicht.sachkunde l == .stunden OoeHHG.Hundehaltung.sachkundeStunden
  | .vbgListe => VbgLSG.Hundehaltung.kampfhundBewilligungNoetig && Uebersicht.rassen l != 0
  | .vbg => Uebersicht.sachkunde l == .nichtGeregelt
  | .mitKurs =>
      (match Uebersicht.sachkunde l with | .stunden _ => true | .einheiten _ => true | _ => false) &&
      (match Uebersicht.haftpflicht l with | .summe _ => true | .ohneSumme => true | _ => false) &&
      Uebersicht.meldung l != .nichtGeregelt && Uebersicht.rassen l == 0
  | .ohneKurs =>
      (match Uebersicht.sachkunde l with | .nichtGeregelt => true | .nurAuffaellig => true | _ => false) &&
      (match Uebersicht.haftpflicht l with | .nichtGeregelt => true | .nurAuffaellig _ => true | _ => false) &&
      Uebersicht.meldung l != .nichtGeregelt && Uebersicht.rassen l == 0

/-- **Satz (jedes Ende stimmt):** Für jedes Land und beide Antworten passt das Ende zu den Funktionen. -/
theorem land_blaetter_stimmen : ∀ (l : Bundesland) (besonders : Bool), stimmt l (auswertenLand l besonders) = true := by
  intro l besonders
  cases l <;> cases besonders <;> decide +kernel

/-- Kennung eines Endes. -/
def Blatt.kennung : Blatt → String
  | .wienListe => "wienListe"
  | .wien => "wien"
  | .noeListe => "noeListe"
  | .noe => "noe"
  | .ooeGross => "ooeGross"
  | .ooe => "ooe"
  | .vbgListe => "vbgListe"
  | .vbg => "vbg"
  | .mitKurs => "mitKurs"
  | .ohneKurs => "ohneKurs"

/-- Die Kästen der Enden. -/
def Blatt.knoten : Blatt → Knoten
  | .wienListe => DiagrammAnschaffung.knoten "wienListe"
      "Hundeführschein machen,\nversichern, anmelden.\nDraußen Leine und Maulkorb." .ende
      `AustrianLawLean.Hundehaltung `AustrianLawLean.Hundehaltung.listenhundNachweis (risLand "LWI40016668")
  | .wien => DiagrammAnschaffung.knoten "wien"
      "Vorher Sachkunde nachweisen,\nversichern, anmelden." .ende
      `AustrianLawLean.WrTHG.Sachkunde `AustrianLawLean.WrTHG.Sachkunde.nachweisNoetig (risLand "LWI40016667")
  | .noeListe => DiagrammAnschaffung.knoten "noeListe"
      (s!"Kurs {NOeHHG.Fuehren.allgemeineSachkundeStunden} Stunden und\n{NOeHHG.Fuehren.erweiterteSachkundeStunden}" ++
        " Stunden mit dem Hund,\nversichern, sofort melden.\nIm Ort Leine und Maulkorb.") .ende
      `AustrianLawLean.Hundehaltung `AustrianLawLean.Hundehaltung.listenhundNachweis (risLand "LNO40062823")
  | .noe => DiagrammAnschaffung.knoten "noe"
      s!"Kurs {NOeHHG.Fuehren.allgemeineSachkundeStunden} Stunden,\nversichern, sofort melden." .ende
      `AustrianLawLean.NOeHHG.Fuehren `AustrianLawLean.NOeHHG.Fuehren.allgemeineSachkundeStunden (risLand "LNO40062823")
  | .ooeGross => DiagrammAnschaffung.knoten "ooeGross"
      (s!"Kurs {OoeHHG.Hundehaltung.sachkundeStunden} Stunden, versichern,\nbinnen {OoeHHG.Hundehaltung.meldefristWerktage}" ++
        " Werktagen melden,\nPrüfung mit dem Hund.\nListenrasse ab 12 Monaten:\nLeine und Maulkorb.") .ende
      `AustrianLawLean.OoeHHG.Hundehaltung `AustrianLawLean.OoeHHG.Hundehaltung.grosserHund (risLand "LOO40025294")
  | .ooe => DiagrammAnschaffung.knoten "ooe"
      (s!"Kurs {OoeHHG.Hundehaltung.sachkundeStunden} Stunden, versichern,\nbinnen {OoeHHG.Hundehaltung.meldefristWerktage}" ++
        " Werktagen melden.") .ende
      `AustrianLawLean.OoeHHG.Hundehaltung `AustrianLawLean.OoeHHG.Hundehaltung.sachkundeStunden (risLand "LOO40025292")
  | .vbgListe => DiagrammAnschaffung.knoten "vbgListe"
      "Vor der Anschaffung\nbraucht es eine Bewilligung\nder Gemeinde." .ende
      `AustrianLawLean.VbgLSG.Hundehaltung `AustrianLawLean.VbgLSG.Hundehaltung.kampfhundBewilligungNoetig
      (risLand "LVB40003466")
  | .vbg => DiagrammAnschaffung.knoten "vbg"
      "Kein Landeskurs im Gesetz.\nBei der Gemeinde nach\nMeldung und Regeln fragen." .offen
      `AustrianLawLean.VbgLSG.Hundehaltung `AustrianLawLean.VbgLSG.Hundehaltung.sachkunde (risLand "LVB40003455")
  | .mitKurs => DiagrammAnschaffung.knoten "mitKurs"
      "Kurs des Landes,\nversichern, melden." .ende
      `AustrianLawLean.Hundehaltung.Uebersicht `AustrianLawLean.Hundehaltung.Uebersicht.sachkunde
  | .ohneKurs => DiagrammAnschaffung.knoten "ohneKurs"
      "Kein Landeskurs für\ngewöhnliche Hunde.\nBei der Gemeinde melden." .ende
      `AustrianLawLean.Hundehaltung.Uebersicht `AustrianLawLean.Hundehaltung.Uebersicht.sachkunde

/-- Name eines Landes im Bild. -/
def landName : Bundesland → String
  | .wien => "Wien"
  | .niederoesterreich => "Niederösterreich"
  | .oberoesterreich => "Oberösterreich"
  | .vorarlberg => "Vorarlberg"
  | .salzburg => "Salzburg"
  | .steiermark => "Steiermark"
  | .tirol => "Tirol"
  | .kaernten => "Kärnten"
  | .burgenland => "Burgenland"

/-- Kennung der Frage nach dem Hund in einem Land. -/
def frageId (l : Bundesland) : String := "frage " ++ landName l

/-- Die Frage nach dem Hund. -/
def hundFrage (l : Bundesland) : Knoten :=
  let text := match l with
    | .oberoesterreich => "Listenrasse, oder ab\n40 cm oder 20 kg?"
    | .vorarlberg => "Kampfhunderasse?"
    | _ => "Listenhund?"
  DiagrammAnschaffung.knoten (frageId l) text .zwischen `AustrianLawLean.Hundehaltung.DiagrammAnschaffung
    `AustrianLawLean.Hundehaltung.DiagrammAnschaffung.zweig

/-- Die Länder mit eigener Frage. -/
def fragende : List Bundesland := [.wien, .niederoesterreich, .oberoesterreich, .vorarlberg]

/-- Der zweite Baum als Bild. -/
def landDiagramm : Diagramm where
  titel := "Was verlangt mein Bundesland?"
  richtung := .linksRechts
  knoten :=
    knoten "land" "In welchem\nBundesland wohnen Sie?" .anfang `AustrianLawLean.Hundehaltung.DiagrammAnschaffung
        `AustrianLawLean.Hundehaltung.DiagrammAnschaffung.zweig ::
      fragende.map hundFrage ++
      [ .wienListe, .wien, .noeListe, .noe, .ooeGross, .ooe, .vbgListe, .vbg, .mitKurs, .ohneKurs ].map Blatt.knoten
  kanten :=
    fragende.map (fun l => { von := "land", nach := frageId l, beschriftung := landName l }) ++
      [ { von := "land", nach := "mitKurs", beschriftung := "Salzburg, Steiermark,\nTirol" },
        { von := "land", nach := "ohneKurs", beschriftung := "Kärnten,\nBurgenland" } ] ++
      fragende.flatMap (fun l => match zweig l with
        | .hund j n => [ { von := frageId l, nach := j.kennung, beschriftung := "ja" },
                         { von := frageId l, nach := n.kennung, beschriftung := "nein" } ]
        | .ende _ => [])

/-- **Satz (Bild und Zweige):** Zu jedem Land und jeder Antwort führt der Weg im Bild zum Ende von
    `auswertenLand`. -/
theorem land_wege : ∀ (l : Bundesland) (besonders : Bool),
    (match zweig l with
      | .ende b => hatKante landDiagramm "land" b.kennung
      | .hund _ _ => hatKante landDiagramm "land" (frageId l) &&
          hatKante landDiagramm (frageId l) (auswertenLand l besonders).kennung) = true := by
  intro l besonders
  cases l <;> cases besonders <;> decide +kernel

/-- **Welches Ende zu welchem Land gehört**, ohne und mit besonderem Hund. -/
theorem land_enden : ([.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol,
      .vorarlberg, .wien] : List Bundesland).map (fun l => (l, auswertenLand l false, auswertenLand l true)) =
    [ (.burgenland, .ohneKurs, .ohneKurs), (.kaernten, .ohneKurs, .ohneKurs), (.niederoesterreich, .noe, .noeListe),
      (.oberoesterreich, .ooe, .ooeGross), (.salzburg, .mitKurs, .mitKurs), (.steiermark, .mitKurs, .mitKurs),
      (.tirol, .mitKurs, .mitKurs), (.vorarlberg, .vbg, .vbgListe), (.wien, .wien, .wienListe) ] := by
  decide +kernel

/-- **Alle Pfeile des Länderbildes.** -/
theorem land_pfeile : landDiagramm.kanten.map (fun k => (k.von, k.nach, k.beschriftung)) =
    [ ("land", "frage Wien", "Wien"), ("land", "frage Niederösterreich", "Niederösterreich"),
      ("land", "frage Oberösterreich", "Oberösterreich"), ("land", "frage Vorarlberg", "Vorarlberg"),
      ("land", "mitKurs", "Salzburg, Steiermark,\nTirol"), ("land", "ohneKurs", "Kärnten,\nBurgenland"),
      ("frage Wien", "wienListe", "ja"), ("frage Wien", "wien", "nein"),
      ("frage Niederösterreich", "noeListe", "ja"), ("frage Niederösterreich", "noe", "nein"),
      ("frage Oberösterreich", "ooeGross", "ja"), ("frage Oberösterreich", "ooe", "nein"),
      ("frage Vorarlberg", "vbgListe", "ja"), ("frage Vorarlberg", "vbg", "nein") ] := by
  decide +kernel

/-- **Beide Bilder sind verlinkt und wohlgeformt.** -/
theorem anschaffung_verlinkt :
    alleKnotenVerlinkt kursDiagramm = true ∧ alleKnotenVerlinkt landDiagramm = true := by decide +kernel

/-- Die Bilder sind wohlgeformt. -/
theorem anschaffung_wohlgeformt : kursDiagramm.Wohlgeformt ∧ landDiagramm.Wohlgeformt := by
  constructor <;> decide +kernel

/-- **Die Bilder in Zahlen:** 9 und 15 Knoten. -/
theorem anschaffung_zaehlen : kursDiagramm.knoten.length = 9 ∧ landDiagramm.knoten.length = 15 := by
  decide +kernel

/-- **Alle Pfeile des Kursbildes.** -/
theorem kurs_pfeile : kursDiagramm.kanten.map (fun k => (k.von, k.nach, k.beschriftung)) =
    [ ("alter", "jung", "ja"), ("alter", "abnahme", "nein"), ("abnahme", "kurs", "ja"), ("abnahme", "haelt", "nein"),
      ("haelt", "frei", "ja"), ("haelt", "frueher", "nein"), ("frueher", "frei", "ja"), ("frueher", "andere", "nein"),
      ("andere", "frei", "ja"), ("andere", "kurs", "nein"), ("andere", "offen", "weiß nicht") ] := by
  decide +kernel

/-- **Die Altersfrage** passt zum Gesetz: Unter 16 braucht die Abgabe die Einwilligung; Oberösterreich
    verlangt für das Halten 16. -/
theorem altersfrage : TSchG.Hundehaltung.abgabeVerstoss 15 false = true ∧
    TSchG.Hundehaltung.abgabeVerstoss 16 false = false ∧ OoeHHG.Hundehaltung.mindestalterHalter = 16 := by
  decide

end AustrianLawLean.Hundehaltung.DiagrammAnschaffung
