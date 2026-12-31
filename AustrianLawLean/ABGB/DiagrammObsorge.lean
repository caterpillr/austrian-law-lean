import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.Obsorge
import AustrianLawLean.ABGB.ObsorgeInhalt

/-!
# Entscheidungsbaum Obsorge und Kontakt (§§ 162, 177 bis 180, 187 bis 189 ABGB)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 138 (`NOR40146725`), § 160 (`NOR40146755`), § 162 (`NOR40146757`), § 177 (`NOR40146789`), § 178 (`NOR40251856`), § 179 (`NOR40146791`), § 180 (`NOR40146792`), § 181 (`NOR40192990`), § 183 (`NOR40146795`), § 187 (`NOR40146799`), § 188 (`NOR40192992`), § 189 (`NOR40146801`), § 211 (`NOR40233200`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Außerstreitgesetz (AußStrG, Gesetzesnummer `20003047`): § 46 (`NOR40124991`), § 105 (`NOR40192596`), § 107 (`NOR40254140`), § 107a (`NOR40192599`), § 110, § 108 (`NOR40147056`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Jurisdiktionsnorm (JN, Gesetzesnummer `10001697`): § 109 (`NOR40192657`).

Fünf Bilder: (1) Wer hat die Obsorge? (2) Nach der Trennung (3) Umzug mit dem Kind (4) Umzug bei gemeinsamer Obsorge (5) Kontakt.

## Befunde

* **Kind weg und Gefahr zuerst (Bild 1):** Vor jeder anderen Frage stehen die Frist nach § 107a Abs 1 AußStrG und der Schutz des Kindes.
* **Umzug (Bilder 3 und 4):** Die Regel des § 162 Abs 2 und 3 gilt für obsorgeberechtigte Eltern; ohne gemeinsame Obsorge lässt das Bild den Auslandsfall offen (`verlegungNachObsorge`).
* **Kindeswohl bleibt offen:** Das Bild entscheidet keine Frage nach dem Wohl des Kindes; diese Kästen sagen, dass das Gericht entscheidet.

## Annahmen

* „Erklärung beim Standesamt“ meint die wirksame, nicht binnen acht Wochen widerrufene Bestimmung (§ 177 Abs 2).
* Umzüge im Inland regelt § 162 Abs 3 nicht; das Bild sagt dazu nur, dass Einvernehmen oder das Gericht nötig ist.
* Bei Alleinobsorge des Fragenden bleibt der Auslandsumzug offen; im Inland bestimmt die berechtigte Person den Aufenthalt (§ 162 Abs 1, § 189 Abs 1 Z 1).
* Die Jahresfrist nach Art 12 HKÜ ist nicht gelesen und wird nicht genannt.

## Rechtsprechung

* OGH 5 Ob 52/26x (16. Juni 2026, Volltext gelesen): Der Elternteil mit Hauptbetreuung bestimmt den Wohnort, muss sich aber um die Zustimmung bemühen; ein Ausreiseverbot nach § 107 Abs 3 Z 4 AußStrG verlangt keine Kindeswohlgefährdung, nur dass es zur Sicherung des Kindeswohls nötig ist; es braucht objektive Anhaltspunkte für eine geplante Mitnahme und die Prüfung der Verhältnismäßigkeit (Rz 9).

## Nicht modelliert

* Tod, Verhinderung und Entziehung der Obsorge (§§ 178, 181) über den Hinweis hinaus, Kindesentführung ins Ausland, Unterhalt (siehe Unterhaltsvorschuss).

Mutation: siehe Bericht. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zu Obsorge und Kontakt (ABGB) | `obsorge_geburt_wie_modell`, `obsorge_umzug_wie_modell`, `obsorge_kontakt_wie_modell`, `obsorge_verlinkt`

namespace AustrianLawLean.ABGB.DiagrammObsorge

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.ABGB.Obsorge
open AustrianLawLean.ABGB.ObsorgeInhalt

def lOb (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Obsorge (`AustrianLawLean.ABGB.Obsorge ++ n)
def lIn (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.ObsorgeInhalt (`AustrianLawLean.ABGB.ObsorgeInhalt ++ n)
def lEig : String := docs `AustrianLawLean.ABGB.DiagrammObsorge `AustrianLawLean.ABGB.DiagrammObsorge.werBaum

/-! ## Erstes Bild: Wer hat die Obsorge? -/

structure LageW where
  weg : Wertung
  gefahr : Wertung
  geregelt : Wertung
  verheiratet : Wertung
  erklaerung : Wertung

inductive BlattW where
  | weg
  | gefahr
  | geregelt
  | beide
  | mutter
  | offen
  deriving DecidableEq, Repr

def werBaum : Baum LageW BlattW :=
  .fragen2 "weg" "Ist das Kind weg: im\nAusland behalten oder\nvon der Jugendhilfe\nmitgenommen?" LageW.weg "NOR40192599" lEig .offen
    (.blatt .weg)
    (.fragen3 "gef" "Ist das Kind in\nGefahr?" LageW.gefahr "NOR40192990" lEig
      (.blatt .gefahr)
      (.fragen2 "ger" "Gibt es schon eine\nEntscheidung oder\nVereinbarung vor Gericht?" LageW.geregelt "NOR40146791" (lOb `obsorgeNachAufloesung) .offen
        (.blatt .geregelt)
        (.fragen2 "verh" "Waren die Eltern bei der\nGeburt verheiratet oder\nheirateten sie danach?" LageW.verheiratet "NOR40146789" (lOb `obsorgeNachGeburt) .offen
          (.blatt .beide)
          (.fragen3 "std" "Haben beide beim Standes-\namt gemeinsame Obsorge\nerklärt (nicht widerrufen)?" LageW.erklaerung "NOR40146789" (lOb `obsorgeNachGeburt)
            (.blatt .beide) (.blatt .mutter) (.blatt .offen))))
      (.blatt .gefahr))

def BlattW.kasten : BlattW → Kasten
  | .weg => ⟨"w-weg", "Ausland: sofort zum\nGericht oder Justiz-\nministerium. Jugend-\nhilfe: Antrag binnen\n4 Wochen ab Beginn.", .ende, "NOR40192599", lEig⟩
  | .gefahr => ⟨"w-gef", "Sofort Jugendhilfe,\nPolizei oder Gericht.", .ende, "NOR40233200", lEig⟩
  | .geregelt => ⟨"w-ger", "Sie gilt. Neuer\nBeschluss: Rekurs 14\nTage ab Zustellung.\nEinig? Jederzeit neue\nVereinbarung ans\nGericht.", .ende, "NOR40124991", lOb `obsorgeNachAufloesung⟩
  | .beide => ⟨"w-beide", "Beide haben die\nObsorge.", .ende, "NOR40146789", lOb `obsorgeNachGeburt⟩
  | .mutter => ⟨"w-mut", "Die Mutter allein.\nSteht die Vaterschaft\nfest, kann der Vater\nObsorge beantragen.", .ende, "NOR40146792", lOb `unverheiratet_nur_mutter⟩
  | .offen => ⟨"w-off", "Offen: beim Gericht oder\nbei der Jugendhilfe\nfragen.", .ende, "NOR40146789", lEig⟩

/-! ## Zweites Bild: nach der Trennung -/

structure LageT where
  beide : Wertung
  allein : Wertung
  einigOrt : Wertung
  antrag : Wertung

inductive BlattT where
  | vereinbaren
  | gericht
  | antragAllein
  | andererAntrag
  | bleibt
  | offen
  deriving DecidableEq, Repr

def trennBaum : Baum LageT BlattT :=
  .fragen3 "beide" "Haben beide\ndie Obsorge?" LageT.beide "NOR40146791" (lOb `obsorgeNachAufloesung)
    (.fragen2 "allein" "Will ein Elternteil\ndie Obsorge allein?" LageT.allein "NOR40146792" (lOb `obsorgeNachAufloesung) .offen
      (.blatt .antragAllein)
      (.fragen3 "ort" "Einig, wo das Kind\nhauptsächlich wohnt?" LageT.einigOrt "NOR40146791" (lOb `hauptbetreuungKorrekt)
        (.blatt .vereinbaren) (.blatt .gericht) (.blatt .offen)))
    (.fragen2 "will" "Will der Elternteil\nohne Obsorge sie\nbekommen oder mithaben?" LageT.antrag "NOR40146792" (lOb `obsorgeNachAufloesung) .offen
      (.blatt .andererAntrag) (.blatt .bleibt))
    (.blatt .offen)

def BlattT.kasten : BlattT → Kasten
  | .vereinbaren => ⟨"t-ver", "Obsorge bleibt.\nWohnort vor\nGericht festlegen.", .ende, "NOR40146791", lOb `hauptbetreuungKorrekt⟩
  | .gericht => ⟨"t-ger", "Gericht anrufen.\nVorläufig 6 Monate\nmöglich.", .ende, "NOR40146792", lEig⟩
  | .antragAllein => ⟨"t-all", "Antrag beim Gericht\nmöglich. Schon end-\ngültig geregelt: nur\nbei maßgeblicher\nÄnderung.", .ende, "NOR40146792", lEig⟩
  | .andererAntrag => ⟨"t-ant", "Antrag beim Gericht\nmöglich. Schon end-\ngültig geregelt: nur\nbei maßgeblicher\nÄnderung.", .ende, "NOR40146792", lEig⟩
  | .bleibt => ⟨"t-ble", "Es bleibt so.\nKontakt: Bild 5.", .ende, "NOR40146791", lOb `scheidung_aendert_obsorge_nicht⟩
  | .offen => ⟨"t-off", "Offen: beim Gericht\nfragen.", .ende, "NOR40146791", lEig⟩

/-! ## Drittes Bild: Umzug mit dem Kind -/

inductive Sorge where
  | beide
  | nurIch
  | nurAnderer
  | unklar
  deriving DecidableEq, Repr

structure LageU where
  obsorge : Sorge
  festgelegt : Wertung
  ich : Wertung
  ausland : Wertung

inductive BlattB where
  | ich
  | anderer
  | ausland
  | inland
  | offen
  deriving DecidableEq, Repr

inductive BlattU where
  | beide
  | alleinAusland
  | alleinInland
  | nichtIch
  | offen
  deriving DecidableEq, Repr

def sorgeFrage : Frage LageU :=
  { id := "obs", text := "Wer hat die\nObsorge?", zahl := 4
    antwort := fun i => if i = 0 then "beide" else if i = 1 then "nur ich" else if i = 2 then "nur der\nandere" else "weiß nicht"
    wert := fun l => match l.obsorge with | .beide => 0 | .nurIch => 1 | .nurAnderer => 2 | .unklar => 3
    nor := "NOR40146757", url := lIn `wohnortInsAusland }

def umzugBaum : Baum LageU BlattU :=
  .frage sorgeFrage fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .beide
    | ⟨1, _⟩ => .fragen3 "aus1" "Soll das Kind ins\nAusland ziehen?" LageU.ausland "NOR40146757" (lIn `wohnortInsAusland)
        (.blatt .alleinAusland) (.blatt .alleinInland) (.blatt .offen)
    | ⟨2, _⟩ => .blatt .nichtIch
    | ⟨_, _⟩ => .blatt .offen

def BlattU.kasten : BlattU → Kasten
  | .beide => ⟨"u-bei", "Weiter mit\nBild 4.", .ende, "NOR40146757", lIn `wohnortInsAusland⟩
  | .alleinAusland => ⟨"u-all", "Offen: Fürs Ausland\nsagt der Wortlaut\nnichts Eindeutiges.\nVorher beraten.", .ende, "NOR40146757", lIn `verlegungNachObsorge⟩
  | .alleinInland => ⟨"u-ain", "Sie bestimmen den\nAufenthalt. Den\nanderen rechtzeitig\nverständigen.", .ende, "NOR40146801", lIn `aufenthaltBestimmen⟩
  | .nichtIch => ⟨"u-nic", "Sie dürfen nicht\nallein bestimmen.\nNicht einfach\nmitnehmen.", .ende, "NOR40146757", lIn `aufenthaltBestimmen⟩
  | .offen => ⟨"u-off", "Offen: erst klären,\nnicht umziehen.", .ende, "NOR40146757", lEig⟩

/-! ## Viertes Bild: Umzug bei gemeinsamer Obsorge -/

def umzugBeideBaum : Baum LageU BlattB :=
  .fragen3 "fest" "Vereinbart oder vom\nGericht bestimmt, bei\nwem es hauptsächlich\nlebt? (Dass es so ist,\ngenügt nicht.)" LageU.festgelegt "NOR40146757" (lIn `wohnortInsAusland)
    (.fragen3 "ich" "Sind Sie das?" LageU.ich "NOR40146757" (lIn `wohnortInsAusland)
      (.blatt .ich) (.blatt .anderer) (.blatt .offen))
    (.fragen3 "aus" "Soll das Kind ins\nAusland ziehen?" LageU.ausland "NOR40146757" (lIn `wohnortInsAusland)
      (.blatt .ausland) (.blatt .inland) (.blatt .offen))
    (.blatt .offen)

def BlattB.kasten : BlattB → Kasten
  | .ich => ⟨"b-ich", "Sie bestimmen.\nVorher um Zustimmung\nbemühen. Gericht\nkann Ausreise\nverbieten.", .ende, "NOR40146757", lIn `bemuehungspflicht⟩
  | .anderer => ⟨"b-and", "Der andere Teil\nbestimmt. Gericht\nkann Ausreise\nverbieten.", .ende, "NOR40146757", lIn `verlegung_festgelegter_haushalt⟩
  | .ausland => ⟨"b-aus", "Nur mit beiden\noder Genehmigung\ndes Gerichts.", .ende, "NOR40146757", lIn `verlegung_ohne_zustimmung_unzulaessig⟩
  | .inland => ⟨"b-inl", "Einigen, sonst\nGericht.", .ende, "NOR40146757", lIn `wohnortInsAusland⟩
  | .offen => ⟨"b-off", "Offen: erst klären,\nnicht umziehen.", .ende, "NOR40146757", lEig⟩

/-! ## Fünftes Bild: Kontakt -/

inductive Wer where
  | elternteil
  | grosseltern
  | dritte
  | unklar
  deriving DecidableEq, Repr

structure LageK where
  wer : Wer
  gewalt : Wertung
  beschluss : Wertung
  /-- Kind mindestens 14 und lehnt ausdrücklich ab? -/
  lehntAb : Wertung
  einig : Wertung

inductive BlattK where
  | gross
  | dritte
  | schutz
  | beschluss
  | einig
  | ablehnung
  | antrag
  | offen
  deriving DecidableEq, Repr

def werFrage : Frage LageK :=
  { id := "wer", text := "Wer möchte Kontakt\nmit dem Kind?", zahl := 4
    antwort := fun i => if i = 0 then "Elternteil\noder Kind" else if i = 1 then "Großeltern" else if i = 2 then "andere" else "weiß nicht"
    wert := fun l => match l.wer with | .elternteil => 0 | .grosseltern => 1 | .dritte => 2 | .unklar => 3
    nor := "NOR40146799", url := lOb `kontakt }

def kontaktBaum : Baum LageK BlattK :=
  .frage werFrage fun i =>
    match i with
    | ⟨0, _⟩ => .fragen3 "gew" "Gewalt oder akute\nGefahr für Kind oder\nBezugsperson?" LageK.gewalt "NOR40146799" (lOb `kontakt)
        (.blatt .schutz)
        (.fragen2 "bes" "Gibt es schon einen\nBeschluss oder eine\nVereinbarung vor Gericht?" LageK.beschluss "NOR40124991" lEig .offen
          (.blatt .beschluss)
          (.fragen3 "14" "Kind ab 14 lehnt\nKontakt klar ab?" LageK.lehntAb "NOR40147056" lEig
            (.blatt .ablehnung)
            (.fragen2 "einig" "Einig über die\nKontakte?" LageK.einig "NOR40146799" (lOb `kontakt) .offen
              (.blatt .einig) (.blatt .antrag))
            (.blatt .offen)))
        (.blatt .schutz)
    | ⟨1, _⟩ => .blatt .gross
    | ⟨2, _⟩ => .blatt .dritte
    | ⟨_, _⟩ => .blatt .offen

def BlattK.kasten : BlattK → Kasten
  | .gross => ⟨"k-gro", "Antrag beim\nGericht. Wie\nEltern, aber\neingeschränkt,\nwenn sonst das\nFamilienleben\ngestört wird.", .ende, "NOR40192992", lOb `kontakt⟩
  | .dritte => ⟨"k-dri", "Antrag bei\nnaher Beziehung,\nwenn es dem\nKind dient.", .ende, "NOR40192992", lOb `kontakt⟩
  | .schutz => ⟨"k-sch", "Akute Gefahr:\nPolizei, sofort\nAntrag beim\nGericht, auch\nvorläufig. Das\nGericht schränkt\nein oder verbietet.", .ende, "NOR40146799", lOb `kontaktrecht_gewalt_untersagt⟩
  | .beschluss => ⟨"k-bes", "Er gilt, bis er\ngeändert ist. Neu\nzugestellt: Rekurs\n14 Tage. Nicht\neingehalten:\nGericht kann\ndurchsetzen.", .ende, "NOR40124991", lEig⟩
  | .einig => ⟨"k-ein", "Gemeinsam\nregeln. Durch-\nsetzbar nur, wenn\nvor Gericht\ngeschlossen.", .ende, "NOR40146799", lOb `kontakt⟩
  | .ablehnung => ⟨"k-abl", "Scheitern\nBelehrung und\nEinigungsversuch,\nwird der Antrag\nabgewiesen.", .ende, "NOR40147056", lEig⟩
  | .antrag => ⟨"k-ant", "Antrag beim\nGericht am\nWohnort des\nKindes.", .ende, "NOR40192657", lOb `kontakt⟩
  | .offen => ⟨"k-off", "Offen: Gericht\noder Jugend-\nhilfe.", .ende, "NOR40146799", lEig⟩

/-! ## Die Bilder -/

def werDiagramm : Diagramm := zeichnen "Wer hat die Obsorge?" BlattW.kasten werBaum
def trennDiagramm : Diagramm := zeichnen "Obsorge nach der Trennung" BlattT.kasten trennBaum
def umzugDiagramm : Diagramm := zeichnen "Umzug mit dem Kind" BlattU.kasten umzugBaum
def umzugBeideDiagramm : Diagramm := zeichnen "Umzug: beide haben die Obsorge" BlattB.kasten umzugBeideBaum
def kontaktDiagramm : Diagramm := zeichnen "Kontakt mit dem Kind" BlattK.kasten kontaktBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Ohne Gefahr und ohne gerichtliche Regelung zeigt das erste Bild ‚beide‘ genau dann, wenn das Modell beiden die Obsorge gibt. -/
theorem obsorge_geburt_wie_modell (verh erkl : Bool) :
    (auswerten ⟨.nein, .nein, .nein, .ofBool verh, .ofBool erkl⟩ werBaum = .beide) ↔
      obsorgeNachGeburt verh false erkl false = .beide := by
  cases verh <;> cases erkl <;> decide

/-- **Satz:** Haben beide die Obsorge, will niemand sie allein und sind sie über den Wohnort einig, bleibt sie im Modell bestehen; so
    sagt es auch der Kasten. -/
theorem obsorge_bleibt : obsorgeNachAufloesung .beide .keine = .beide ∧ auswerten ⟨.ja, .nein, .ja, .nein⟩ trennBaum = .vereinbaren := by decide

/-- **Satz:** Bei gemeinsamer Obsorge folgt das dritte Bild dem Modell: Mit festgelegtem Haushalt bestimmt der Domizilelternteil,
    sonst geht es ins Ausland nur mit beiden oder Genehmigung; ohne gemeinsame Obsorge rechnet das Modell keinen Weg, und das Bild
    bleibt für den Auslandsfall offen. -/
theorem obsorge_umzug_wie_modell (fest ich aus z g : Bool) :
    let l : LageU := ⟨.beide, .ofBool fest, .ofBool ich, .ofBool aus⟩
    auswerten l umzugBaum = .beide ∧
    (auswerten l umzugBeideBaum = .ausland ↔ fest = false ∧ aus = true) ∧
    (auswerten l umzugBeideBaum = .ich ↔ fest = true ∧ ich = true) ∧
    verlegungNachObsorge true true z g = some .domizilelternteilAllein ∧ verlegungNachObsorge true false false false = some .unzulaessig ∧
    verlegungNachObsorge false fest z g = none ∧
    auswerten ⟨.nurIch, .ja, .ja, .ja⟩ umzugBaum = .alleinAusland ∧ auswerten ⟨.nurAnderer, .ja, .ja, .ja⟩ umzugBaum = .nichtIch ∧
    auswerten ⟨.unklar, .ja, .ja, .ja⟩ umzugBaum = .offen := by
  cases fest <;> cases ich <;> cases aus <;> cases z <;> cases g <;> decide

/-- **Satz:** Beim Elternteil ohne Beschluss entspricht das vierte Bild dem Modell: Gewalt führt zum Schutz, Einigkeit zum
    Einvernehmen, sonst zum Gericht. -/
theorem obsorge_kontakt_wie_modell (gewalt einig : Bool) :
    let l : LageK := ⟨.elternteil, .ofBool gewalt, .nein, .nein, .ofBool einig⟩
    (auswerten l kontaktBaum = .schutz ↔ kontakt einig gewalt = .eingeschraenktOderUntersagt) ∧
    (auswerten l kontaktBaum = .einig ↔ kontakt einig gewalt = .einvernehmlich) ∧
    (auswerten l kontaktBaum = .antrag ↔ kontakt einig gewalt = .gerichtlicheRegelung) := by
  cases gewalt <;> cases einig <;> decide

theorem obsorge_verlinkt : alleKnotenVerlinkt werDiagramm = true ∧ alleKnotenVerlinkt trennDiagramm = true ∧
    alleKnotenVerlinkt umzugDiagramm = true ∧ alleKnotenVerlinkt umzugBeideDiagramm = true ∧ alleKnotenVerlinkt kontaktDiagramm = true := by decide +kernel

theorem obsorge_wohlgeformt : werDiagramm.Wohlgeformt ∧ trennDiagramm.Wohlgeformt ∧ umzugDiagramm.Wohlgeformt ∧ umzugBeideDiagramm.Wohlgeformt ∧ kontaktDiagramm.Wohlgeformt := by
  decide +kernel

theorem obsorge_offen_sichtbar : offeneGezeichnet BlattW.kasten [werBaum] = true ∧ offeneGezeichnet BlattT.kasten [trennBaum] = true ∧
    offeneGezeichnet BlattU.kasten [umzugBaum] = true ∧ offeneGezeichnet BlattB.kasten [umzugBeideBaum] = true ∧ offeneGezeichnet BlattK.kasten [kontaktBaum] = true := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist in einem Bild erreichbar. -/
theorem obsorge_jedes_blatt :
    werBaum.blaetter.eraseDups.length = 6 ∧ trennBaum.blaetter.eraseDups.length = 6 ∧ umzugBaum.blaetter.eraseDups.length = 5 ∧ umzugBeideBaum.blaetter.eraseDups.length = 5 ∧
    kontaktBaum.blaetter.eraseDups.length = 8 := by decide +kernel

end AustrianLawLean.ABGB.DiagrammObsorge
