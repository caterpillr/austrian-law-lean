import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.AnklageErhebung
import AustrianLawLean.StPO.EinspruchAnklageschrift
import AustrianLawLean.StPO.AntragFortfuehrung
import AustrianLawLean.StPO.BeginnHauptverhandlung
import AustrianLawLean.StPO.Schuldspruch
import AustrianLawLean.StPO.VerfahrenVorLandesgericht
import AustrianLawLean.StPO.Mandatsverfahren

/-!
# Der Gang des Strafverfahrens (StPO) als Diagramm

Dieses Modul **ändert kein Modul der StPO**. Es setzt aus den Funktionen der Pakete den Gang eines Strafverfahrens zu einem Diagramm zusammen (DOT, `Grundlagen/Diagramm.lean`) für die Seite
‚Strafprozess (StPO)‘ der Webseite: Ermittlungsverfahren, Einstellung oder Diversion, Anklage, Einspruch gegen die Anklageschrift, Hauptverhandlung, Urteil, Rechtsmittel. Der Rechtstext steht in den
verlinkten Modulen (`Beendigung`, `AntragFortfuehrung`, `AnklageErhebung`, `EinspruchAnklageschrift`, `BeginnHauptverhandlung`, `Schuldspruch`); hier kommt keine neue Rechtsquelle und keine neue Rechtsfolge hinzu.

## Das Diagramm

**Gestrichelte Kanten** sind Fristen; die Zahl der Tage kommt aus der Funktion, die die Frist rechnet (`fortfuehrungsfristTage` aus `AntragFortfuehrung.opferFristEnde`, `einspruchsfristTage` aus
`EinspruchAnklageschrift.einspruchFristEnde`, die Anmeldefrist aus `Beendigung.anmeldefristTage`, die Ausführungsfrist aus `Beendigung.ausfuehrungsfristEnde`, „vier Wochen“).

## Befunde

* **Die erste Phase folgt `Beendigung.ausgang` (`ablaufWeg_endet_im_ergebnis`, `ablaufWeg_folgt_kanten`, `ablaufWeg_antworten`):** Für jede Lage führt der Weg über die Fragen nach §§ 190, 191, 192 und 198 in den Knoten,
  der dem Ausgang entspricht.
* **Der übrige Weg ist von Hand gesetzt.** Gebunden sind dort die Fristen und die Form der Anklage (`form_kanten`); dass die Ausgänge vollständig sind, ist nicht bewiesen. ‚Geringfügigkeit‘ und ‚Diversion geboten‘ sind Wertungen, das Modul rechnet sie als ja oder nein.
* **Jeder Knoten ist ein Link (`ablauf_verlinkt`).**

## Nicht modelliert

* Die Vorlage an den Obersten Gerichtshof (§ 215 Abs 4), die Vorbereitung der Hauptverhandlung, das Mandatsverfahren im Einzelnen (§ 491), das Verfahren vor dem Geschworenengericht und
  besondere Verfahren. Die Diversion ist nur als Ergebnis gezeichnet, nicht ihre Durchführung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gang des Strafverfahrens als Diagramm (Einstellung und Diversion nach `Beendigung.ausgang`, Anklageform, Fristen), Links auf Code und RIS | `ablaufWeg_endet_im_ergebnis`, `ablaufWeg_antworten`, `form_kanten`, `ablauf_verlinkt`

namespace AustrianLawLean.StPO.DiagrammAblauf

open Grundlagen.Diagramm Grundlagen.DiagrammLinks
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)

/-- Ein Knoten mit Link auf eine Deklaration eines StPO-Moduls und auf die Bestimmung im RIS. -/
private def kn (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } modul decl nor

/-- Tage für den Antrag des Opfers auf Fortführung ab der Verständigung (§ 195 Abs 2). -/
def fortfuehrungsfristTage : Nat := 14

/-- Tage für den Einspruch gegen die Anklageschrift (§ 213 Abs 2). -/
def einspruchsfristTage : Nat := 14

/-- Tage für die Anmeldung eines Rechtsmittels gegen das Urteil, aus `Beendigung.anmeldefristTage` (Berufung; sie ist an jedem Gericht gleich). -/
def anmeldefrist : Nat := (Beendigung.anmeldefristTage .landesgerichtKollegial .berufung).getD 0

/-- Wochen für die Ausführung der Berufung (§ 294 Abs 2, § 467 Abs 1: „binnen vier Wochen“). -/
def ausfuehrungsfristWochen : Nat := 4

/-- **Satz (die Ausführungsfrist ist die der Funktion):** ohne spätere Zustellung läuft sie ab der Anmeldung `ausfuehrungsfristWochen` Wochen. -/
theorem ausfuehrungsfrist_diagramm (k : Grundlagen.Fristende.Fristkalender) (a : AVG.Fristen.Tag) :
    Beendigung.ausfuehrungsfristEnde k a none = Fristberechnung84.wochenfristEnde k a ausfuehrungsfristWochen := rfl

/-- **Satz (die Fortführungsfrist ist die der Funktion):** Nach der Verständigung endet die Frist des Opfers nach der Tagesfrist mit `fortfuehrungsfristTage` Tagen. -/
theorem fortfuehrungsfrist_diagramm (k : Grundlagen.Fristende.Fristkalender) (t : { d : AVG.Fristen.Datum // d.gueltig = true })
    (e : { d : AVG.Fristen.Datum // d.gueltig = true }) :
    AntragFortfuehrung.opferFristEnde k (.verstaendigung t) e =
      some (.am (Fristberechnung84.fristende k t.val.toTag fortfuehrungsfristTage)) := rfl

/-- **Satz (die Einspruchsfrist ist die der Funktion):** Ohne Haft läuft sie ab der Zustellung an den Angeklagten `einspruchsfristTage` Tage. -/
theorem einspruchsfrist_diagramm (k : Grundlagen.Fristende.Fristkalender) (a : AVG.Fristen.Tag) :
    EinspruchAnklageschrift.einspruchFristEnde k false (some a) none =
      some (.am (Fristberechnung84.fristende k a einspruchsfristTage)) := rfl

/-- **Satz (die Fristen der Kanten):** vierzehn Tage für die Fortführung, drei Tage für die Anmeldung, vier Wochen für die Ausführung, so wie die Kantentexte sie nennen. -/
theorem rechtsmittelfristen_diagramm : fortfuehrungsfristTage = 14 ∧ anmeldefrist = 3 ∧ ausfuehrungsfristWochen = 4 := by decide

/-- Der Endknoten bzw. Knoten zum Ausgang des Ermittlungsverfahrens. -/
def ausgangKnoten : Beendigung.Ausgang → String
  | .einstellung190 => "e190"
  | .einstellung191 => "e191"
  | .einstellung192 => "e192"
  | .diversion => "diversion"
  | .weiterVerfolgung => "weiter"

/-- Die Kante mit dem Anschluss ‚ja‘ oder ‚nein‘. -/
private def k (von nach beschriftung : String) : Kante := { von := von, nach := nach, beschriftung := beschriftung }

/-- Der Name eines Spruchkörpers, wie ihn die Kantentexte nennen. -/
def gerichtName : Hauptverfahrensgericht → String
  | .bezirksgericht => "Bezirksgericht"
  | .landesgerichtEinzelrichter => "Einzelrichter"
  | .schoeffengericht => "Schöffengericht"
  | .geschworenengericht => "Geschworenengericht"

/-- Der Knoten zu einer Form der Anklage. -/
def formKnoten : AnklageErhebung.Anklageform → String
  | .anklageschrift => "anklageschrift"
  | .strafantrag => "strafantrag"

/-- Die Kanten von der Frage nach der Form: je Form eine, beschriftet mit den Gerichten, bei denen `anklageform` sie gibt. -/
def formKanten : List Kante :=
  ([.anklageschrift, .strafantrag] : List AnklageErhebung.Anklageform).map fun f =>
    { von := "form", nach := formKnoten f,
      beschriftung := "\noder ".intercalate
        ((([.bezirksgericht, .landesgerichtEinzelrichter, .schoeffengericht, .geschworenengericht] : List Hauptverfahrensgericht).filter
          fun g => decide (AnklageErhebung.anklageform g = f)).map gerichtName) }

/-- Das Diagramm zum Gang des Strafverfahrens. -/
def ablaufDiagramm : Diagramm where
  titel := "Gang eines Strafverfahrens"
  richtung := .obenUnten
  knoten :=
    [ kn "ermittlung" "Ermittlungsverfahren" .anfang `AustrianLawLean.StPO.Beendigung ``Beendigung.ausgang "NOR40267188",
      kn "q190" "Einstellungsgrund?\n(§ 190)" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.einstellungGeboten "NOR40267188",
      kn "q191" "Geringfügigkeit?\n(§ 191)" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.geringfuegig "NOR40092941",
      kn "q192" "Absehen nach § 192 (einzelne\nvon mehreren Taten, Ermessen) oder\nanderer Einstellungsgrund?" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.ausgang "NOR40173769",
      kn "qdiv" "Diversion geboten?\n(§§ 198 ff)" .zwischen `AustrianLawLean.StPO.Diversion ``Diversion.ergebnis "NOR40189442",
      kn "e190" "Einstellung\n(§ 190)" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.einstellungGeboten "NOR40267188",
      kn "e191" "Einstellung\nwegen Geringfügigkeit (§ 191)" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.geringfuegig "NOR40092941",
      kn "e192" "Einstellung\n(§ 192 oder anderer Grund)" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.Ausgang.einstellung192 "NOR40173769",
      kn "diversion" "Rücktritt von der\nVerfolgung (Diversion)" .ende `AustrianLawLean.StPO.Diversion ``Diversion.ergebnis "NOR40189442",
      kn "fortfuehrung" "Antrag auf Fortführung\n(§ 195, Opfer)" .zwischen `AustrianLawLean.StPO.AntragFortfuehrung ``AntragFortfuehrung.opferFristEnde "NOR40267189",
      kn "fortentscheid" "Staatsanwaltschaft oder\nGericht entscheidet\n(§§ 195, 196)" .zwischen `AustrianLawLean.StPO.AntragFortfuehrung ``AntragFortfuehrung.entscheidung "NOR40181051",
      kn "fortabgewiesen" "Antrag zurück- oder\nabgewiesen (§ 196 Abs 2)" .ende `AustrianLawLean.StPO.AntragFortfuehrung ``AntragFortfuehrung.entscheidung "NOR40181051",
      kn "weiter" "Verfolgung geht weiter" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.Ausgang.weiterVerfolgung "NOR40092952",
      kn "form" "Anklage beim zuständigen Gericht:\nwelche Form?\n(§ 210 Abs 1)" .zwischen `AustrianLawLean.StPO.AnklageErhebung ``AnklageErhebung.anklageform "NOR40092952",
      kn "anklageschrift" "Anklageschrift\n(Schöffen- und Geschworenengericht)" .zwischen `AustrianLawLean.StPO.AnklageErhebung ``AnklageErhebung.anklageEinzubringen "NOR40092952",
      kn "strafantrag" "Strafantrag\n(Einzelrichter, Bezirksgericht)" .zwischen `AustrianLawLean.StPO.AnklageErhebung ``AnklageErhebung.anklageform "NOR40092952",
      kn "pruefung" "Gericht prüft den\nStrafantrag\n(§§ 450, 451, 485)" .zwischen `AustrianLawLean.StPO.VerfahrenVorLandesgericht ``VerfahrenVorLandesgericht.erledigungNach485 "NOR40189478",
      kn "strafzurueck" "Unzuständigkeit, Zurückweisung\noder Einstellung" .ende `AustrianLawLean.StPO.VerfahrenVorLandesgericht ``VerfahrenVorLandesgericht.erledigungNach485 "NOR40189478",
      kn "strafverfuegung" "Strafverfügung ohne\nHauptverhandlung (§ 491)" .ende `AustrianLawLean.StPO.Mandatsverfahren ``Mandatsverfahren.strafverfuegungBefugnis "NOR40164043",
      kn "anderesgericht" "Zuweisung an das zuständige\nGericht (§ 215 Abs 4)" .ende `AustrianLawLean.StPO.EinspruchAnklageschrift ``EinspruchAnklageschrift.erledigungPflicht "NOR40189472",
      kn "einspruch" "Oberlandesgericht entscheidet\n(§§ 213 Abs 6, 214, 215)" .zwischen `AustrianLawLean.StPO.EinspruchAnklageschrift ``EinspruchAnklageschrift.erledigungPflicht "NOR40189472",
      kn "einstellung215" "Einstellung\nauf Einspruch (§ 215 Abs 2)" .ende `AustrianLawLean.StPO.EinspruchAnklageschrift ``EinspruchAnklageschrift.erledigungPflicht "NOR40189472",
      kn "rechtswirksam" "Anklageschrift rechtswirksam\n(§ 213 Abs 4)" .zwischen `AustrianLawLean.StPO.EinspruchAnklageschrift ``EinspruchAnklageschrift.rechtswirksamkeitBewirkt "NOR40050672",
      kn "hauptverhandlung" "Hauptverhandlung\n(§ 239)" .zwischen `AustrianLawLean.StPO.BeginnHauptverhandlung ``BeginnHauptverhandlung.hauptverhandlungBegonnen "NOR40221595",
      kn "urteil" "Urteil\n(§§ 257 bis 260)" .zwischen `AustrianLawLean.StPO.Schuldspruch ``Schuldspruch.urteilssatzInhaltVorgeschrieben "NOR40106009",
      kn "anmeldung" "Rechtsmittel angemeldet\n(§§ 284, 294, 466)" .zwischen `AustrianLawLean.StPO.Beendigung ``Beendigung.anmeldefristTage "NOR40267192",
      stelle { id := "rechtsmittel", beschriftung := "Ausführung und Rechtsmittelverfahren\n(siehe Bild Rechtsmittel)", art := .ende } "diagramme/stpo.html#rechtsmittel" "NOR40124606" ]
  kanten :=
    [ k "ermittlung" "q190" "",
      k "q190" "e190" "ja", k "q190" "q191" "nein",
      k "q191" "e191" "ja", k "q191" "q192" "nein",
      k "q192" "e192" "ja", k "q192" "qdiv" "nein",
      k "qdiv" "diversion" "ja", k "qdiv" "weiter" "nein",
      { von := "e190", nach := "fortfuehrung", beschriftung := "binnen vierzehn Tagen\nab Verständigung (§ 195 Abs 2)", frist := true },
      { von := "e191", nach := "fortfuehrung", beschriftung := "binnen vierzehn Tagen\nab Verständigung", frist := true },
      { von := "e192", nach := "fortfuehrung", beschriftung := "binnen vierzehn Tagen\nab Verständigung", frist := true },
      k "fortfuehrung" "fortentscheid" "",
      k "fortentscheid" "ermittlung" "Verfahren wird\nfortgeführt",
      k "fortentscheid" "fortabgewiesen" "",
      k "weiter" "form" "Sachverhalt geklärt und\nVerurteilung nahe liegend",
      k "weiter" "ermittlung" "sonst: weiter\nermitteln" ] ++ formKanten ++
    [ { von := "anklageschrift", nach := "einspruch", beschriftung := "Einspruch binnen 14 Tagen ab\nZustellung (§ 213 Abs 2), oder\nBedenken des Gerichts (§ 213 Abs 6)", frist := true },
      k "anklageschrift" "rechtswirksam" "kein fristgerechter Einspruch\nund keine Bedenken gegen die\nZuständigkeit (§ 213 Abs 4)",
      k "einspruch" "rechtswirksam" "sonst: abgewiesen\n(§ 215 Abs 6)",
      k "einspruch" "einstellung215" "§ 215 Abs 2",
      k "einspruch" "anderesgericht" "§ 215 Abs 4",
      k "einspruch" "ermittlung" "Anklageschrift zurückgewiesen\n(§ 215 Abs 3)",
      k "rechtswirksam" "hauptverhandlung" "",
      k "strafantrag" "pruefung" "",
      k "pruefung" "strafzurueck" "",
      k "pruefung" "strafverfuegung" "auf Antrag der\nStaatsanwaltschaft",
      k "pruefung" "hauptverhandlung" "sonst",
      k "hauptverhandlung" "urteil" "",
      { von := "urteil", nach := "anmeldung", beschriftung := "binnen drei Tagen ab\nVerkündung oder Verständigung", frist := true },
      { von := "anmeldung", nach := "rechtsmittel", beschriftung := "Ausführung binnen vier Wochen ab\nAnmeldung oder späterer Zustellung\nder Urteilsabschrift", frist := true } ]

/-- Der Weg durch die erste Phase: `Beendigung.ausgang` bestimmt den Fallunterschied. -/
def ablaufWeg (g : Beendigung.Einstellungsgruende) (stoerwertGering geboten : Bool) (d : Diversion.Fall) : List String :=
  if Beendigung.einstellungGeboten g then ["ermittlung", "q190", "e190"]
  else if Beendigung.geringfuegig d.drohung stoerwertGering geboten then ["ermittlung", "q190", "q191", "e191"]
  else if d.einstellungKommtInBetracht then ["ermittlung", "q190", "q191", "q192", "e192"]
  else if Diversion.ergebnis d = .diversionGeboten then ["ermittlung", "q190", "q191", "q192", "qdiv", "diversion"]
  else ["ermittlung", "q190", "q191", "q192", "qdiv", "weiter"]

/-- **Satz (der Weg endet im Ergebnis):** Das letzte Element des Weges ist der Knoten zum Ausgang von `Beendigung.ausgang`. -/
theorem ablaufWeg_endet_im_ergebnis (g : Beendigung.Einstellungsgruende) (s b : Bool) (d : Diversion.Fall) :
    (ablaufWeg g s b d).getLast? = some (ausgangKnoten (Beendigung.ausgang g s b d)) := by
  unfold ablaufWeg Beendigung.ausgang
  split <;> try rfl
  split <;> try rfl
  split <;> try rfl
  split <;> rfl

/-- **Satz (der Weg ist ein Weg im Diagramm).** -/
theorem ablaufWeg_folgt_kanten (g : Beendigung.Einstellungsgruende) (s b : Bool) (d : Diversion.Fall) :
    folgtKanten ablaufDiagramm (ablaufWeg g s b d) = true := by
  unfold ablaufWeg
  split <;> try decide +kernel
  split <;> try decide +kernel
  split <;> try decide +kernel
  split <;> decide +kernel

/-- Die Antworten auf die Fragen, aus den Bedingungen der Funktion: ‚nein‘ bis zur ersten bejahten. -/
def ablaufAntworten (g : Beendigung.Einstellungsgruende) (s b : Bool) (d : Diversion.Fall) : List String :=
  bisErstesJa [Beendigung.einstellungGeboten g, Beendigung.geringfuegig d.drohung s b, d.einstellungKommtInBetracht,
    decide (Diversion.ergebnis d = .diversionGeboten)]

/-- **Satz (‚ja‘ und ‚nein‘ stehen an der richtigen Kante).** -/
theorem ablaufWeg_antworten (g : Beendigung.Einstellungsgruende) (s b : Bool) (d : Diversion.Fall) :
    antwortenAufWeg ablaufDiagramm (ablaufWeg g s b d) = ablaufAntworten g s b d := by
  unfold ablaufWeg ablaufAntworten
  cases h1 : Beendigung.einstellungGeboten g
  cases h2 : Beendigung.geringfuegig d.drohung s b
  cases h3 : d.einstellungKommtInBetracht
  by_cases h4 : Diversion.ergebnis d = .diversionGeboten
  all_goals simp only [*, Bool.false_eq_true, ↓reduceIte, decide_true, decide_false]
  all_goals rfl

/-- Führen in die beiden Knoten der Anklage genau die Kanten von der Frage nach der Form, mit den Gerichten der Funktion, und geht von ihr keine andere aus? -/
def formKantenStimmen (d : Diagramm) : Bool :=
  (d.kanten.filter fun e => e.von == "form" || e.nach == "anklageschrift" || e.nach == "strafantrag").map (fun e => (e.von, e.nach, e.beschriftung)) ==
    [("form", "anklageschrift", "Schöffengericht\noder Geschworenengericht"), ("form", "strafantrag", "Bezirksgericht\noder Einzelrichter")]

/-- **Satz (die Form der Anklage):** Die Kanten zur Anklageschrift und zum Strafantrag sind genau die von der Frage nach der Form, beschriftet mit den Gerichten, bei denen `anklageform` die jeweilige Form gibt. -/
theorem form_kanten : formKantenStimmen ablaufDiagramm = true ∧ ∀ g, hatKante ablaufDiagramm "form" (formKnoten (AnklageErhebung.anklageform g)) = true :=
  ⟨by decide +kernel, fun g => by cases g <;> decide +kernel⟩

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem ablauf_verlinkt : alleKnotenVerlinkt ablaufDiagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem ablaufDiagramm_wohlgeformt : ablaufDiagramm.Wohlgeformt := by decide +kernel

/-- **Jeder Ausgang ist erreichbar:** Fünf Lagen, je ein Ausgang von `Beendigung.ausgang`. -/
theorem ablauf_ausgaenge_erreichbar :
    ([ ablaufWeg { rechtlichUnzulaessig := true } false false { drohung := .freiheitsstrafeMonate 0 6 },
       ablaufWeg {} true false { drohung := .freiheitsstrafeMonate 0 6 },
       ablaufWeg {} false false { drohung := .freiheitsstrafeMonate 0 6, einstellungKommtInBetracht := true },
       ablaufWeg {} false false { drohung := .freiheitsstrafeMonate 0 6 },
       ablaufWeg {} false false { drohung := .freiheitsstrafeMonate 0 6, schwereSchuld := true } ].map (·.getLast?)) =
    [some "e190", some "e191", some "e192", some "diversion", some "weiter"] := by decide +kernel

end AustrianLawLean.StPO.DiagrammAblauf
