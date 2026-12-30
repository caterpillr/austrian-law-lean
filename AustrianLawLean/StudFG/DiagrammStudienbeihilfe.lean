import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.StudFG.Antrag
import AustrianLawLean.StudFG.Beihilfe
import AustrianLawLean.StudFG.Studienwechsel
import AustrianLawLean.StudFG.Meldung

/-!
# Entscheidungsbaum ‚Studienbeihilfe: Bekomme ich sie, was passiert beim Studienwechsel?‘

Bilder: (1) Gehöre ich dazu, (2) schon ein Studium abgeschlossen, (3) Altersgrenze, (4) Studienerfolg und Anspruchsdauer, (5) Studienwechsel, (6) Antrag und Frist, (7) Zuverdienst, Meldung, Rückzahlung.
Die Bilder prüfen nicht, ob jemand sozial bedürftig ist (§§ 7 bis 12): Das rechnet die Stipendienstelle.

Fassung: RIS, Studienförderungsgesetz 1992 (Gesetzesnummer `10009824`), geltende Fassung am 30. Dezember 2026: § 3 (`NOR40244257`), § 4 (`NOR40244258`), § 6 (`NOR40244259`), § 13 (`NOR40181975`), § 15 (`NOR40244261`), § 16 (`NOR40244262`), § 17 (`NOR40244263`), § 18 (`NOR40244264`), § 19 (`NOR40244265`), § 20 (`NOR40244266`), § 26 (`NOR40244267`), § 29 (`NOR40244270`), § 31 (`NOR40247564`), § 39 (`NOR40244275`), § 48 (`NOR40244308`), § 49 (`NOR40244281`), § 50 (`NOR40244309`), § 51 (`NOR40244283`).
Zum 1. Jänner 2027 und zum 1. September 2027 sind die Paragraphen unverändert.
Studienbeihilfen-Valorisierungsverordnung 2026 (BGBl. II Nr. 221/2026): Beträge für das Studienjahr 2026/27 ab 1. September 2026 und Zuverdienstgrenze 2026.

## Rechtsprechung

Siehe `StudFG/Studienwechsel.lean` (VwGH Ra 2022/16/0036, Ro 2023/10/0024, Ra 2024/16/0076). Die Bilder stützen sich darauf für den Studienwechsel.

## Befunde

* **Befund:** Eine versäumte Antragsfrist kostet nur die Monate davor (§ 39 Abs 2 Satz 3).
* **Befund:** Nach einem verspäteten Studienwechsel endet die Sperre nach so vielen Semestern, wie man im alten Studium war (§ 17 Abs 3).

## Zweifel

* Wie die Grenze von drei Semestern über der Studienzeit (§ 15 Abs 2 Z 2) bei Unterbrechungen zählt, hängt an Abs 5; die Bilder lassen das offen.
* Ob die Zuverdienstgrenze 2027 geändert wird, steht noch nicht fest.

## Nicht modelliert

* Die soziale Bedürftigkeit (§§ 7 bis 12) und die Höhe der Beihilfe im Einzelfall (§§ 26 bis 32).
* Pädagogische Hochschulen und Konservatorien im Studienerfolg (§§ 21 bis 24), Studienabschlussstipendium, Fahrtkostenzuschuss, Familienbeihilfe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Studienbeihilfe (StudFG) als Entscheidungsbaum | `abschluss_wie_modell`, `alter_wie_modell`, `erfolg_wie_modell`, `wechsel_wie_modell`, `frist_wie_modell`, `zuverdienst_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.StudFG.DiagrammStudienbeihilfe

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkB (n : Lean.Name) : String := docs `AustrianLawLean.StudFG.Beihilfe (`AustrianLawLean.StudFG.Beihilfe ++ n)
def linkW (n : Lean.Name) : String := docs `AustrianLawLean.StudFG.Studienwechsel (`AustrianLawLean.StudFG.Studienwechsel ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.StudFG.Antrag (`AustrianLawLean.StudFG.Antrag ++ n)
def linkM : String := docs `AustrianLawLean.StudFG.Meldung `AustrianLawLean.StudFG.Meldung.meldeFrist
def linkG : String := docs `AustrianLawLean.StudFG.DiagrammStudienbeihilfe `AustrianLawLean.StudFG.DiagrammStudienbeihilfe.Lage1

/-- Frage mit der Zahl als Antwort; die letzte Antwort gilt für alle größeren Zahlen. -/
def anzahlFrage {L : Type} (id text : String) (labels : List String) (wert : L → Option Nat) (nor url : String) : Frage L :=
  { id, text, nor, url, zahl := labels.length + 1
    antwort := fun i => labels.getD i.val "unklar"
    wert := fun l => ⟨match wert l with | some n => min n (labels.length - 1) | none => labels.length, by
      split <;> omega⟩
    sichtbar := fun _ => true }

/-- Die Ergebnisse aller Bilder. -/
inductive Blatt where
  /- Bild 1 -/
  | einrichtungNein
  | einrichtungOffen
  | weiter2
  | gleichOffen
  | eweNein
  | drittNein
  | gleichFrage
  /- Bild 2 -/
  | weiter3
  | zweitNein
  | masterFristen
  | doktoratFristen
  | abschlussOffen
  /- Bild 3 -/
  | weiter4
  | grenzeSteigt
  | zuAlt
  | alterOffen
  /- Bild 4 -/
  | andereErfolg
  | zulassung
  | weiter4b
  | ectsNein
  | doktoratSpaet
  | erfolgOffen
  /- Bild 4b -/
  | weiter5
  | verlaengern
  | dauerOffen
  /- Bild 5 -/
  | weiter6
  | keinWechsel
  | ereignisOffen
  | weiter5b
  | zuOft
  | sperre
  | erfolgAlt
  | wartezeitVorbei
  | wechselOffen
  /- Bild 6 -/
  | antragJetzt
  | antragSpaet
  | antragOffen
  /- Bild 7 -/
  | rueckforderung
  | zuverdienstOk
  | zuverdienstOffen
  | melden
  | meldenOffen
  | weiter7c
  | weiter1b
  | weiter4c
  | weiter4d
  | weiter4e
  | weiter5c
  | weiter5d
  | rueckzahlung
  | keineRueckzahlung
  | rueckOffen
  deriving DecidableEq, Repr

/-- Setzt an die Stelle eines Blatts ein Teilbild. -/
def einsetzen {L : Type} (b : Baum L Blatt) (s : Blatt → Option (Baum L Blatt)) : Baum L Blatt :=
  match b with
  | .blatt x => (s x).getD (.blatt x)
  | .frage f ast => .frage f fun i => einsetzen (ast i) s

/-! ## Bild 1: Gehöre ich dazu? -/

structure Lage1 where
  einrichtung : Wertung
  oesterreich : Wertung
  ewr : Wertung
  verbindung : Wertung
  dritt : Wertung

/-- Bild 1b: EU, EWR oder Drittstaat. -/
def bild1b : Baum Lage1 Blatt :=
  .fragen3 "ewr" "Staatsbürgerschaft eines\nEU- oder EWR-Landes?" Lage1.ewr "NOR40244258" linkG
        (.fragen3 "verb" "Arbeiten Sie oder Ihre\nFamilie in Österreich,\nhaben Sie hier das\nDaueraufenthaltsrecht oder\neine echt enge Verbindung\nzu Österreich?" Lage1.verbindung "NOR40244258" linkG
          (.blatt .weiter2) (.blatt .eweNein) (.blatt .gleichOffen))
        (.fragen3 "dritt" "Aufenthaltstitel\n„Daueraufenthalt-EU“,\noder Familie eines\nÖsterreichers oder eines\nin Österreich arbeitenden\nEU-Bürgers?" Lage1.dritt "NOR40244258" linkG
          (.blatt .weiter2) (.blatt .drittNein) (.blatt .gleichOffen))
        (.blatt .gleichFrage)

/-- Bild 1a: Einrichtung, Österreich. -/
def bild1a : Baum Lage1 Blatt :=
  .fragen3 "einr" "Ordentliches Studium an\nUni, Fachhochschule,\nPädagogischer Hochschule,\nPrivatuni, Theologie oder\nKonservatorium in\nÖsterreich (oder\nSüdtiroler Uni/FH)?" Lage1.einrichtung "NOR40244257" linkG
    (.fragen3 "oest" "Österreichische\nStaatsbürgerschaft oder\nanerkannter Flüchtling?" Lage1.oesterreich "NOR40244258" linkG
      (.blatt .weiter2)
      (.blatt .weiter1b)
      (.blatt .gleichFrage))
    (.blatt .einrichtungNein)
    (.blatt .einrichtungOffen)

def bild1 : Baum Lage1 Blatt := einsetzen bild1a fun | .weiter1b => some bild1b | _ => none

/-! ## Bild 2: Schon ein Studium abgeschlossen? -/

structure Lage2 where
  abgeschlossen : Wertung
  /-- 0 Master, 1 Doktorat, 2 etwas anderes. -/
  art : Option Nat
  masterFrist : Wertung
  doktoratFrist : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "abschl" "Haben Sie schon ein\nStudium oder eine\ngleichwertige Ausbildung\nabgeschlossen?" Lage2.abgeschlossen "NOR40244259" (linkB `Antrag)
    (.frage (anzahlFrage "art" "Was wollen Sie jetzt studieren?" ["Master", "Doktorat", "etwas anderes"] Lage2.art "NOR40244261" (linkA `masterTrotzBachelor)) fun i =>
      match i.val with
      | 0 => .fragen3 "master" "Master spätestens 30\nMonate nach dem Bachelor\nbegonnen, und der Bachelor\nhöchstens 3 Semester über\nder Studienzeit?" Lage2.masterFrist "NOR40244261" (linkA `masterTrotzBachelor)
            (.blatt .weiter3) (.blatt .masterFristen) (.blatt .abschlussOffen)
      | 1 => .fragen3 "dokt" "Doktorat spätestens 24\nMonate nach dem Abschluss\nbegonnen, und davor\nhöchstens 3 Semester\n(Diplom oder Bachelor) und\n2 (Master) über der\nStudienzeit?" Lage2.doktoratFrist "NOR40244261" (linkA `doktoratTrotzAbschluss)
            (.blatt .weiter3) (.blatt .doktoratFristen) (.blatt .abschlussOffen)
      | 2 => .blatt .zweitNein
      | _ => .blatt .abschlussOffen)
    (.blatt .weiter3)
    (.blatt .abschlussOffen)

/-! ## Bild 3: Altersgrenze -/

structure Lage3 where
  vor33 : Wertung
  grund : Wertung

def bild3 : Baum Lage3 Blatt :=
  .fragen3 "vor33" "Haben Sie dieses Studium\nvor Ihrem 33. Geburtstag\nbegonnen?" Lage3.vor33 "NOR40244259" (linkB `altersgrenzeEingehalten)
    (.blatt .weiter4)
    (.fragen3 "grund" "Mehr als 4 Jahre selbst\nerhalten, Pflege eines\nKindes, Behinderung, oder\nMaster nach einem\nBachelor, der unter der\nGrenze begonnen wurde?" Lage3.grund "NOR40244259" (linkB `grundgrenze)
      (.blatt .grenzeSteigt) (.blatt .zuAlt) (.blatt .alterOffen))
    (.blatt .alterOffen)

/-! ## Bild 4: Studienerfolg -/

structure Lage4 where
  /-- Universität, Fachhochschule oder Theologie. -/
  uni : Wertung
  /-- 0 Bachelor oder Diplom, 1 Master, 2 Doktorat. -/
  art : Option Nat
  /-- 0: 0 oder 1, 1: 2 bis 5, 2: 6 oder 7, 3: 8 oder mehr abgeschlossene Semester. -/
  semesterStufe : Option Nat
  semesterZwei : Wertung
  e30 : Wertung
  e90 : Wertung
  e120 : Wertung
  e20 : Wertung
  e12 : Wertung

/-- Bild 4c: Bachelor und Diplom. -/
def bild4c : Baum Lage4 Blatt :=
  .frage (anzahlFrage "sem" "Wie viele Semester in\ndiesem Studium haben Sie\nschon hinter sich?" ["0 oder 1", "2 bis 5", "6 oder 7", "8 oder mehr"] Lage4.semesterStufe "NOR40244266" (linkB `nachweisFuer)) fun j =>
            match j.val with
            | 0 => .blatt .zulassung
            | 1 => .fragen3 "e30" "Zeugnisse über mindestens\n30 ECTS aus diesem\nStudium?" Lage4.e30 "NOR40244266" (linkB `studienerfolgNachgewiesen)
                  (.blatt .weiter4b) (.blatt .ectsNein) (.blatt .erfolgOffen)
            | 2 => .fragen3 "e90" "Zeugnisse über mindestens\n90 ECTS aus diesem\nStudium?" Lage4.e90 "NOR40244266" (linkB `studienerfolgNachgewiesen)
                  (.blatt .weiter4b) (.blatt .ectsNein) (.blatt .erfolgOffen)
            | 3 => .fragen3 "e120" "Zeugnisse über mindestens\n120 ECTS aus diesem\nStudium?" Lage4.e120 "NOR40244266" (linkB `studienerfolgNachgewiesen)
                  (.blatt .weiter4b) (.blatt .ectsNein) (.blatt .erfolgOffen)
            | _ => .blatt .erfolgOffen

/-- Bild 4d: Master. -/
def bild4d : Baum Lage4 Blatt :=
  .fragen3 "zwei" "Schon zwei Semester im\nMaster hinter sich?" Lage4.semesterZwei "NOR40244266" (linkB `nachweisFuer)
            (.fragen3 "e20" "Zeugnisse über mindestens\n20 ECTS aus dem Master?" Lage4.e20 "NOR40244266" (linkB `studienerfolgNachgewiesen)
              (.blatt .weiter4b) (.blatt .ectsNein) (.blatt .erfolgOffen))
            (.blatt .zulassung) (.blatt .erfolgOffen)

/-- Bild 4e: Doktorat. -/
def bild4e : Baum Lage4 Blatt :=
  .frage (anzahlFrage "semD" "Semester im Doktorat schon\nhinter Ihnen?" ["0 oder 1", "2 bis 5", "6 oder mehr"] Lage4.semesterStufe "NOR40244266" (linkB `nachweisFuer)) fun j =>
            match j.val with
            | 0 => .blatt .zulassung
            | 1 => .fragen3 "e12" "Zeugnisse über mindestens\n12 ECTS aus dem Doktorat?" Lage4.e12 "NOR40244266" (linkB `studienerfolgNachgewiesen)
                  (.blatt .weiter4b) (.blatt .ectsNein) (.blatt .erfolgOffen)
            | 2 => .blatt .doktoratSpaet
            | _ => .blatt .erfolgOffen

/-- Bild 4a: Welches Studium. -/
def bild4a : Baum Lage4 Blatt :=
  .fragen3 "uni" "Universität,\nFachhochschule oder\nTheologische Lehranstalt?" Lage4.uni "NOR40244266" (linkB `nachweisFuer)
    (.frage (anzahlFrage "art" "Welches Studium?" ["Bachelor/Diplom", "Master", "Doktorat"] Lage4.art "NOR40244266" (linkB `nachweisFuer)) fun i =>
      match i.val with
      | 0 => .blatt .weiter4c
      | 1 => .blatt .weiter4d
      | 2 => .blatt .weiter4e
      | _ => .blatt .erfolgOffen)
    (.blatt .andereErfolg)
    (.blatt .erfolgOffen)

def bild4 : Baum Lage4 Blatt := einsetzen bild4a fun | .weiter4c => some bild4c | .weiter4d => some bild4d | .weiter4e => some bild4e | _ => none

/-! ## Bild 4b: Anspruchsdauer -/

structure Lage4b where
  vorbei : Wertung

def bild4b : Baum Lage4b Blatt :=
  .fragen3 "dauer" "Ist die Anspruchsdauer\nvorbei? (Studienzeit laut\nStudienplan plus ein\nSemester, je Abschnitt)" Lage4b.vorbei "NOR40244264" (linkB `anspruchsdauer)
    (.blatt .verlaengern)
    (.blatt .weiter5)
    (.blatt .dauerOffen)

/-! ## Bild 5: Studienwechsel -/

structure Lage5 where
  gewechselt : Wertung
  /-- § 17 Abs 2 Z 1, 3, 4, 5: feststehende Ausnahmen. -/
  feste : Wertung
  /-- § 17 Abs 2 Z 2: unabwendbares Ereignis. -/
  ereignis : Wertung

def bild5 : Baum Lage5 Blatt :=
  .fragen3 "gew" "Haben Sie das Studium\ngewechselt (auch die\nEinrichtung)?" Lage5.gewechselt "NOR40244263" (linkW `gruende)
    (.fragen3 "fest" "Master oder Doktorat\nbegonnen, oder gleich nach\nder Matura (ohne Beihilfe\nvorher) gewechselt, oder\nwird die ganze alte\nStudienzeit angerechnet?" Lage5.feste "NOR40244263" (linkW `Ausnahmen.liegtVorW)
      (.blatt .keinWechsel)
      (.fragen3 "ereignis" "War der Wechsel durch ein\nunabwendbares Ereignis\nohne Ihr Verschulden\nerzwungen?" Lage5.ereignis "NOR40244263" (linkW `Ausnahmen.liegtVorW)
        (.blatt .ereignisOffen) (.blatt .weiter5b) (.blatt .ereignisOffen))
      (.blatt .wechselOffen))
    (.blatt .weiter6)
    (.blatt .wechselOffen)

structure Lage5b where
  dritter : Wertung
  /-- Im alten Studium schon drei Semester oder mehr. -/
  abDrei : Wertung
  /-- Danach schon so viele Semester wie im alten (anerkannte Prüfungen verkürzen). -/
  wartezeitVorbei : Wertung
  nachweisAlt : Wertung

/-- Bild 5c: Wartezeit. -/
def bild5c : Baum Lage5b Blatt :=
  .fragen3 "warte" "Haben Sie im neuen Studium\nschon so viele Semester\nwie im alten (anerkannte\nPrüfungen verkürzen,\naufrunden)?" Lage5b.wartezeitVorbei "NOR40244263" (linkW `wartezeit)
        (.blatt .wartezeitVorbei) (.blatt .sperre) (.blatt .wechselOffen)

/-- Bild 5d: Nachweis aus dem alten Studium. -/
def bild5d : Baum Lage5b Blatt :=
  .fragen3 "alt" "Aus dem alten oder schon\naus dem neuen Studium\nausreichend Prüfungen\nnachgewiesen?" Lage5b.nachweisAlt "NOR40244263" (linkW `gruende)
        (.blatt .weiter6) (.blatt .erfolgAlt) (.blatt .wechselOffen)

/-- Bild 5b: Wie oft, wie spät. -/
def bild5bb : Baum Lage5b Blatt :=
  .fragen3 "oft" "War das mindestens Ihr\ndritter Studienwechsel?" Lage5b.dritter "NOR40244263" (linkW `gruende)
    (.blatt .zuOft)
    (.fragen3 "spaet" "Waren Sie im alten Studium\nschon drei Semester oder\nlänger?" Lage5b.abDrei "NOR40244263" (linkW `zuSpaetBeachtlich)
      (.blatt .weiter5c)
      (.blatt .weiter5d)
      (.blatt .wechselOffen))
    (.blatt .wechselOffen)

def bild5b : Baum Lage5b Blatt := einsetzen bild5bb fun | .weiter5c => some bild5c | .weiter5d => some bild5d | _ => none

/-! ## Bild 6: Antrag -/

structure Lage6 where
  inFrist : Wertung

def bild6 : Baum Lage6 Blatt :=
  .fragen3 "frist" "Ist heute Antragsfrist?\nWintersemester: 20.\nSeptember bis 15.\nDezember. Sommersemester:\n20. Februar bis 15. Mai." Lage6.inFrist "NOR40244275" (linkA `inAntragsfrist)
    (.blatt .antragJetzt)
    (.blatt .antragSpaet)
    (.blatt .antragOffen)

/-! ## Bild 7: Zuverdienst, Meldung, Rückzahlung -/

structure Lage7 where
  zuViel : Wertung

def bild7 : Baum Lage7 Blatt :=
  .fragen3 "zuv" "Verdienen Sie im Jahr 2026\nmehr als 17 677 Euro\n(Bemessungsgrundlage; bei\nBezug nur einen Teil des\nJahres anteilig)?" Lage7.zuViel "NOR40244270" (linkA `zuverdienstgrenze2026)
    (.blatt .rueckforderung)
    (.blatt .zuverdienstOk)
    (.blatt .zuverdienstOffen)

structure Lage7b where
  ereignis : Wertung

def bild7b : Baum Lage7b Blatt :=
  .fragen3 "meld" "Ist etwas passiert, das\ndie Beihilfe ruhen lässt,\nkürzt oder beendet (etwa\nAbbruch, Wechsel, Präsenz-\noder Zivildienst)?" Lage7b.ereignis "NOR40244308" linkM
    (.blatt .melden)
    (.blatt .weiter7c)
    (.blatt .meldenOffen)

structure Lage7c where
  erhalten : Wertung
  halbe : Wertung
  spaeter : Wertung

def bild7c : Baum Lage7c Blatt :=
  .fragen3 "rueck" "Haben Sie in den ersten\nzwei Semestern\nStudienbeihilfe bekommen?" Lage7c.erhalten "NOR40244283" (linkW `rueckzahlungErsteSemester)
    (.fragen3 "halb" "Mindestens die Hälfte des\nNachweises erbracht\n(Bachelor: 15 ECTS)?" Lage7c.halbe "NOR40244308" (linkW `mindestNachweisRueckzahlung)
      (.blatt .keineRueckzahlung)
      (.fragen3 "spaeter" "Studieren Sie weiter und\nholen den vollen Erfolg\nbis zur Antragsfrist des\n5. Semesters nach?" Lage7c.spaeter "NOR40244283" (linkW `rueckzahlungErsteSemester)
        (.blatt .keineRueckzahlung) (.blatt .rueckzahlung) (.blatt .rueckOffen))
      (.blatt .rueckOffen))
    (.blatt .keineRueckzahlung)
    (.blatt .rueckOffen)

/-! ## Die Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

def Blatt.kasten : Blatt → Kasten
  | .weiter1b => k "k-weiter1b" "Weiter mit Bild 1b." "NOR40244258" linkG
  | .weiter4c => k "k-weiter4c" "Weiter mit Bild 4c." "NOR40244266" (linkB `nachweisFuer)
  | .weiter4d => k "k-weiter4d" "Weiter mit Bild 4d." "NOR40244266" (linkB `nachweisFuer)
  | .weiter4e => k "k-weiter4e" "Weiter mit Bild 4e." "NOR40244266" (linkB `nachweisFuer)
  | .weiter5c => k "k-weiter5c" "Weiter mit Bild 5c." "NOR40244263" (linkW `wartezeit)
  | .weiter5d => k "k-weiter5d" "Weiter mit Bild 5d." "NOR40244263" (linkW `gruende)
  | .einrichtungNein => k "k-einr-nein" "Keine Studienbeihilfe nach\ndiesem Gesetz. Für\nLehrlinge, Schüler und\nandere Ausbildungen gibt\nes eigene Förderungen." "NOR40244257" linkG
  | .einrichtungOffen => k "k-einr-offen" "Offen: Fragen Sie bei der\nStipendienstelle, ob Ihr\nStudium gefördert wird." "NOR40244257" linkG
  | .weiter2 => k "k-weiter2" "Weiter mit Bild 2." "NOR40244259" (linkB `Antrag)
  | .gleichOffen => k "k-gleich-offen" "Offen: Ob Sie\ngleichgestellt sind,\nentscheidet die\nStipendienstelle. Stellen\nSie den Antrag trotzdem." "NOR40244258" linkG
  | .eweNein => k "k-ewr-nein" "Wahrscheinlich nicht\ngleichgestellt. Fragen Sie\ndennoch bei der\nStipendienstelle: Verträge\nder EU können mehr\ngewähren." "NOR40244258" linkG
  | .drittNein => k "k-dritt-nein" "Wahrscheinlich nicht\ngleichgestellt. Abkommen\nkönnen anderes vorsehen.\nFragen Sie bei der\nStipendienstelle." "NOR40244258" linkG
  | .gleichFrage => k "k-gleich-frage" "Offen: Fragen Sie mit\nIhrem Pass und\nAufenthaltstitel bei der\nStipendienstelle." "NOR40244258" linkG
  | .weiter3 => k "k-weiter3" "Weiter mit Bild 3." "NOR40244259" (linkB `altersgrenzeEingehalten)
  | .zweitNein => k "k-zweit-nein" "Keine Studienbeihilfe für\nein zweites Studium, das\nkein Master oder Doktorat\nist." "NOR40244259" (linkB `Antrag)
  | .masterFristen => k "k-master-fristen" "Offen: Präsenz-,\nZivildienst, Krankheit,\nSchwangerschaft oder Kind\nverlängern die Fristen.\nOhne solchen Grund keine\nBeihilfe." "NOR40244261" (linkA `masterTrotzBachelor)
  | .doktoratFristen => k "k-dokt-fristen" "Offen: Manche Gründe\nverlängern die Fristen\n(etwa Dienst oder Kind).\nOhne solchen Grund keine\nBeihilfe." "NOR40244261" (linkA `doktoratTrotzAbschluss)
  | .abschlussOffen => k "k-abschluss-offen" "Offen: Fragen Sie bei der\nStipendienstelle und\nstellen Sie den Antrag\nfristgerecht (Bild 6)." "NOR40244261" (linkA `masterTrotzBachelor)
  | .weiter4 => k "k-weiter4" "Weiter mit Bild 4." "NOR40244266" (linkB `studienerfolgNachgewiesen)
  | .grenzeSteigt => k "k-grenze" "Offen: Die Grenze steigt\n(Selbsterhalt: je Jahr\nüber 4 ein Jahr, höchstens\n5; Kind, Behinderung,\nMaster: je 5). Rechnen Sie\nnach und fragen Sie." "NOR40244259" (linkB `grundgrenze)
  | .zuAlt => k "k-zu-alt" "Keine Studienbeihilfe: Das\nStudium wurde nach\nVollendung der\nAltersgrenze begonnen." "NOR40244259" (linkB `altersgrenzeEingehalten)
  | .alterOffen => k "k-alter-offen" "Offen: Rechnen Sie das\nAlter beim Studienbeginn\nnach und fragen Sie bei\nder Stipendienstelle." "NOR40244259" (linkB `altersgrenzeEingehalten)
  | .andereErfolg => k "k-andere-erfolg" "Offen: An Pädagogischen\nHochschulen und\nKonservatorien gelten\neigene Nachweise. Fragen\nSie dort." "NOR40244262" (linkB `Studienart)
  | .zulassung => k "k-zulassung" "Die Zulassung genügt als\nStudienerfolg. Weiter mit\nBild 4b." "NOR40244266" (linkB `studienerfolgNachgewiesen)
  | .weiter4b => k "k-weiter4b" "Studienerfolg erbracht.\n(Mit Abschnitten auch die\nPrüfung je Abschnitt.)\nWeiter mit Bild 4b." "NOR40244266" (linkB `studienerfolgNachgewiesen)
  | .ectsNein => k "k-ects-nein" "Für dieses Semester kein\ngünstiger Studienerfolg.\nBis Ende der Antragsfrist\nnachholen zählt noch." "NOR40244262" (linkB `studienerfolgNachgewiesen)
  | .doktoratSpaet => k "k-dokt-spaet" "Offen: Ab dem 6. Semester\ngelten im Doktorat andere\nNachweise. Fragen Sie bei\nder Stipendienstelle." "NOR40244266" (linkB `nachweisFuer)
  | .erfolgOffen => k "k-erfolg-offen" "Offen: Sammeln Sie Ihre\nZeugnisse und fragen Sie\nbei der Stipendienstelle.\nAntragsfrist beachten\n(Bild 6)." "NOR40244266" (linkB `nachweisFuer)
  | .weiter5 => k "k-weiter5" "Weiter mit Bild 5." "NOR40244263" (linkW `gruende)
  | .verlaengern => k "k-verlaengern" "Offen: Aus wichtigem Grund\nwird verlängert\n(Krankheit,\nSchwangerschaft, Kind,\nBehinderung, Dienst).\nSonst bis zur Prüfung\nkeine Beihilfe." "NOR40244265" (linkB `anspruchsdauer)
  | .dauerOffen => k "k-dauer-offen" "Offen: Zählen Sie die\nSemester des Studienplans\nund fragen Sie." "NOR40244264" (linkB `anspruchsdauer)
  | .weiter6 => k "k-weiter6" "Weiter mit Bild 6." "NOR40244275" (linkA `inAntragsfrist)
  | .keinWechsel => k "k-kein-wechsel" "Das zählt nicht als\nStudienwechsel. Weiter mit\nBild 6." "NOR40244263" (linkW `Ausnahmen.liegtVorW)
  | .ereignisOffen => k "k-ereignis-offen" "Offen: Ob das Ereignis\nzählt, prüft die\nStipendienstelle. Belege\nsammeln. Für alle Fälle\nBild 5b ansehen." "NOR40244263" (linkW `Ausnahmen.liegtVorW)
  | .weiter5b => k "k-weiter5b" "Weiter mit Bild 5b." "NOR40244263" (linkW `gruende)
  | .zuOft => k "k-zu-oft" "Keine Studienbeihilfe:\nmehr als zweimal das\nStudium gewechselt." "NOR40244263" (linkW `gruende)
  | .sperre => k "k-sperre" "Derzeit keine\nStudienbeihilfe. Wenn Sie\nso viele Semester wie im\nalten Studium im neuen\nhinter sich haben, können\nSie wieder ansuchen." "NOR40244263" (linkW `wartezeit)
  | .erfolgAlt => k "k-erfolg-alt" "Derzeit keine\nStudienbeihilfe, bis Sie\neinen Studienerfolg aus\ndem neuen Studium\nnachweisen." "NOR40244263" (linkW `gruende)
  | .wartezeitVorbei => k "k-warte-vorbei" "Der Wechsel zählt nicht\nmehr. Auch den Nachweis\naus dem alten Studium\nprüfen, dann Bild 6." "NOR40244263" (linkW `wartezeit)
  | .wechselOffen => k "k-wechsel-offen" "Offen: Fragen Sie bei der\nStipendienstelle, bevor\nSie weiter wechseln, und\nmelden Sie jeden Wechsel\nbinnen 2 Wochen." "NOR40244263" (linkW `gruende)
  | .antragJetzt => k "k-antrag-jetzt" "Jetzt bei der\nStipendienstelle\nbeantragen. Ob Sie\nbedürftig sind, rechnet\ndie Stelle. Der Antrag\ngilt weiter, solange der\nAnspruch ununterbrochen\nbesteht." "NOR40244275" (linkA `wirkung)
  | .antragSpaet => k "k-antrag-spaet" "Trotzdem stellen: Nach\nFristende gibt es die\nBeihilfe ab dem\nAntragsmonat (vor der\nFrist: ab Fristbeginn).\nBei Versäumnis auch\nWiedereinsetzung möglich." "NOR40244275" (linkA `wirkung)
  | .antragOffen => k "k-antrag-offen" "Offen: Stellen Sie den\nAntrag sofort. Poststempel\nam letzten Tag gilt als\nrechtzeitig." "NOR40244275" (linkA `inAntragsfrist)
  | .rueckforderung => k "k-rueckforderung" "Der Betrag darüber\nwird nach der\nAbrechnung\nzurückgefordert,\nhöchstens die\nBeihilfe des Jahres.\nWeiter mit Bild 7b." "NOR40244270" (linkA `zuverdienstgrenze2026)
  | .zuverdienstOk => k "k-zuv-ok" "Keine Rückforderung wegen\ndes Zuverdiensts. Weiter\nmit Bild 7b." "NOR40244270" (linkA `zuverdienstgrenze2026)
  | .zuverdienstOffen => k "k-zuv-offen" "Offen: Rechnen Sie\nIhre Einkünfte\nzusammen. Die Grenze\nfür 2027 steht noch\nnicht fest. Weiter\nmit Bild 7b." "NOR40244270" (linkA `zuverdienstgrenze2026)
  | .melden => k "k-melden" "Binnen 2 Wochen ab\nKenntnis bei der\nStudienbeihilfenbehörde\nmelden. Zu viel Gezahltes\nmuss zurück. Weiter mit\nBild 7c." "NOR40244308" linkM
  | .meldenOffen => k "k-melden-offen" "Offen: Im Zweifel melden,\nbinnen 2 Wochen. Weiter\nmit Bild 7c." "NOR40244308" linkM
  | .weiter7c => k "k-weiter7c" "Weiter mit Bild 7c." "NOR40244283" (linkW `rueckzahlungErsteSemester)
  | .rueckzahlung => k "k-rueckzahlung" "Die Beihilfe der ersten\nzwei Semester ist\nzurückzuzahlen. Raten und\nStundung sind möglich." "NOR40244283" (linkW `rueckzahlungErsteSemester)
  | .keineRueckzahlung => k "k-keine-rueck" "Keine Rückzahlung wegen\ndes Studienerfolgs der\nersten zwei Semester." "NOR40244283" (linkW `rueckzahlungErsteSemester)
  | .rueckOffen => k "k-rueck-offen" "Offen: Zählen Sie die ECTS\nund fragen Sie bei der\nStipendienstelle." "NOR40244283" (linkW `rueckzahlungErsteSemester)

/-! ## Die Zeichnungen -/

def diagramm1 : Diagramm := zeichnen "Bild 1a: Gehöre ich dazu?" Blatt.kasten bild1a
def diagramm1b : Diagramm := zeichnen "Bild 1b: EU, EWR oder Drittstaat" Blatt.kasten bild1b
def diagramm2 : Diagramm := zeichnen "Bild 2: Schon ein Studium abgeschlossen?" Blatt.kasten bild2
def diagramm3 : Diagramm := zeichnen "Bild 3: Altersgrenze" Blatt.kasten bild3
def diagramm4 : Diagramm := zeichnen "Bild 4a: Studienerfolg" Blatt.kasten bild4a
def diagramm4c : Diagramm := zeichnen "Bild 4c: Bachelor oder Diplom" Blatt.kasten bild4c
def diagramm4d : Diagramm := zeichnen "Bild 4d: Master" Blatt.kasten bild4d
def diagramm4e : Diagramm := zeichnen "Bild 4e: Doktorat" Blatt.kasten bild4e
def diagramm4b : Diagramm := zeichnen "Bild 4b: Anspruchsdauer" Blatt.kasten bild4b
def diagramm5 : Diagramm := zeichnen "Bild 5a: Studienwechsel" Blatt.kasten bild5
def diagramm5b : Diagramm := zeichnen "Bild 5b: Zählt der Wechsel gegen mich?" Blatt.kasten bild5bb
def diagramm5c : Diagramm := zeichnen "Bild 5c: Wartezeit" Blatt.kasten bild5c
def diagramm5d : Diagramm := zeichnen "Bild 5d: Nachweis aus dem Vorstudium" Blatt.kasten bild5d
def diagramm6 : Diagramm := zeichnen "Bild 6: Antrag und Frist" Blatt.kasten bild6
def diagramm7 : Diagramm := zeichnen "Bild 7a: Zuverdienst" Blatt.kasten bild7
def diagramm7b : Diagramm := zeichnen "Bild 7b: Melden" Blatt.kasten bild7b
def diagramm7c : Diagramm := zeichnen "Bild 7c: Rückzahlung nach dem Start" Blatt.kasten bild7c

/-! ## Vergleich mit dem Modell -/

open Beihilfe Studienwechsel

/-- **Satz (§ 15 Abs 2):** Bild 2 führt nach einem Abschluss genau dann weiter zum Master, wenn `masterTrotzBachelor` das bejaht. -/
theorem abschluss_wie_modell (m s : Nat) :
    auswerten { abgeschlossen := .ja, art := some 0, masterFrist := .ofBool (Antrag.masterTrotzBachelor m s), doktoratFrist := .offen } bild2 =
      (if Antrag.masterTrotzBachelor m s then .weiter3 else .masterFristen) := by
  cases Antrag.masterTrotzBachelor m s <;> rfl

/-- **Satz (§ 6 Z 4):** Wer vor dem 33. Geburtstag begonnen hat, kommt in Bild 3 weiter; das Modell hält die Grenze dann ebenfalls ein, und ab 33 ohne Grund der Erhöhung nicht. -/
theorem alter_wie_modell :
    (∀ n < 33, altersgrenzeEingehalten {} n none = true) ∧ altersgrenzeEingehalten {} 33 none = false ∧
    auswerten { vor33 := .ja, grund := .nein } bild3 = .weiter4 ∧ auswerten { vor33 := .nein, grund := .nein } bild3 = .zuAlt ∧
    auswerten { vor33 := .nein, grund := .ja } bild3 = .grenzeSteigt := by
  refine ⟨?_, by decide, rfl, rfl, rfl⟩
  intro n h
  simp [altersgrenzeEingehalten, grundgrenze]; omega

/-- Die Antworten in Bild 4 für Bachelor oder Diplom mit `s` abgeschlossenen Semestern und `e` ECTS. -/
def lage4 (s e : Nat) : Lage4 :=
  { uni := .ja, art := some 0, semesterStufe := some (if s < 2 then 0 else if s < 6 then 1 else if s < 8 then 2 else 3), semesterZwei := .offen,
    e30 := .ofBool (decide (30 ≤ e)), e90 := .ofBool (decide (90 ≤ e)), e120 := .ofBool (decide (120 ≤ e)), e20 := .offen, e12 := .offen }

/-- **Satz (§ 20):** Für jede Semesterzahl und jede ECTS-Zahl sagt Bild 4 bei Bachelor und Diplom dasselbe wie `studienerfolgNachgewiesen`. -/
theorem erfolg_wie_modell (s e : Nat) :
    studienerfolgNachgewiesen .bachelorOderDiplom s e =
      some (decide (auswerten (lage4 s e) bild4 = .zulassung ∨ auswerten (lage4 s e) bild4 = .weiter4b)) := by
  unfold studienerfolgNachgewiesen nachweisFuer lage4
  by_cases h1 : s < 2
  · simp [h1, bild4, bild4a, bild4c, bild4d, bild4e, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  by_cases h2 : s < 6
  · by_cases he : 30 ≤ e <;> simp [h1, h2, he, bild4, bild4a, bild4c, bild4d, bild4e, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  by_cases h3 : s < 8
  · by_cases he : 90 ≤ e <;> simp [h1, h2, h3, he, bild4, bild4a, bild4c, bild4d, bild4e, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  · by_cases he : 120 ≤ e <;> simp [h1, h2, h3, he, bild4, bild4a, bild4c, bild4d, bild4e, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]

/-- **Satz (§ 17):** Bei feststehender Sachlage (Wechsel ohne Ausnahme) führt Bild 5b genau dann zu ‚Weiter‘ oder ‚Wechsel zählt nicht mehr‘, wenn `gruende` keine Gründe findet. -/
theorem wechsel_wie_modell : ∀ (dritter drei vorbei nachweis : Bool),
    let l : Lage5b := { dritter := .ofBool dritter, abDrei := .ofBool drei, wartezeitVorbei := .ofBool vorbei, nachweisAlt := .ofBool nachweis }
    let w : Wechsel := ⟨(if dritter then 2 else 0), (if drei then 3 else 2), (if vorbei then 3 else 0), 0, nachweis, false, { unabwendbaresEreignis := .nein }⟩
    (drei = false ∨ nachweis = true) → ((auswerten l bild5b = .weiter6 ∨ auswerten l bild5b = .wartezeitVorbei) ↔ gruende w = some []) := by
  decide

/-- **Satz (§ 17 Abs 2):** Eine feststehende Ausnahme führt in Bild 5 zu ‚zählt nicht‘, ein behauptetes Ereignis zu ‚offen‘, sonst zu Bild 5b. -/
theorem ausnahme_wie_modell :
    auswerten { gewechselt := .ja, feste := .ja, ereignis := .offen } bild5 = .keinWechsel ∧ gruende { semesterImVorstudium := 3, ausnahmen := { master := true } } = some [] ∧
    auswerten { gewechselt := .ja, feste := .nein, ereignis := .ja } bild5 = .ereignisOffen ∧ auswerten { gewechselt := .ja, feste := .nein, ereignis := .nein } bild5 = .weiter5b := by
  decide

/-- **Satz (§ 39):** Die Fristen in Bild 6 sind die des Modells. -/
theorem frist_wie_modell :
    Antrag.inAntragsfrist ⟨2026, 9, 20⟩ = true ∧ Antrag.inAntragsfrist ⟨2026, 12, 15⟩ = true ∧ Antrag.inAntragsfrist ⟨2027, 2, 20⟩ = true ∧ Antrag.inAntragsfrist ⟨2027, 5, 15⟩ = true ∧
    Antrag.wirkung false = .abAntragsmonat ∧ auswerten { inFrist := .nein } bild6 = .antragSpaet ∧ auswerten { inFrist := .ja } bild6 = .antragJetzt := by
  decide

/-- **Satz (§§ 29, 48, 51):** Die Grenze 17 677 Euro, die Zwei-Wochen-Frist der Meldung und die Rückzahlung bei weniger als 15 ECTS stimmen mit den Modellen. -/
theorem zuverdienst_wie_modell :
    Antrag.zuverdienstgrenze2026 12 = 17677 ∧ Meldung.meldeFrist true false false = some (.wochen 2) ∧
    rueckzahlungErsteSemester 30 14 false = true ∧ rueckzahlungErsteSemester 30 15 false = false ∧
    auswerten { erhalten := .ja, halbe := .nein, spaeter := .nein } bild7c = .rueckzahlung ∧
    auswerten { erhalten := .ja, halbe := .ja, spaeter := .nein } bild7c = .keineRueckzahlung := by
  decide

/-! ## Alle Ergebnisse, Form -/

/-- **Satz:** Jedes Ergebnis jedes Bildes ist durch Antworten erreichbar. -/
theorem studium_jedes_blatt :
    (([⟨.ja, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .offen⟩, ⟨.ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .offen, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein⟩] : List Lage1).map (auswerten · bild1)) =
      [.weiter2, .eweNein, .gleichOffen, .drittNein, .gleichFrage, .einrichtungNein, .einrichtungOffen] ∧
    (([⟨.nein, some 0, .nein, .nein⟩, ⟨.ja, some 0, .nein, .nein⟩, ⟨.ja, some 0, .offen, .nein⟩, ⟨.ja, some 1, .nein, .nein⟩, ⟨.ja, some 2, .nein, .nein⟩] : List Lage2).map (auswerten · bild2)) =
      [.weiter3, .masterFristen, .abschlussOffen, .doktoratFristen, .zweitNein] ∧
    (([⟨.ja, .nein⟩, ⟨.nein, .ja⟩, ⟨.nein, .nein⟩, ⟨.nein, .offen⟩] : List Lage3).map (auswerten · bild3)) =
      [.weiter4, .grenzeSteigt, .zuAlt, .alterOffen] ∧
    (([⟨.ja, some 0, some 0, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, some 0, some 1, .nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, some 0, some 1, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, some 0, some 1, .nein, .offen, .nein, .nein, .nein, .nein⟩, ⟨.ja, some 2, some 2, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, some 0, some 0, .nein, .nein, .nein, .nein, .nein, .nein⟩] : List Lage4).map (auswerten · bild4)) =
      [.zulassung, .weiter4b, .ectsNein, .erfolgOffen, .doktoratSpaet, .andereErfolg] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage4b).map (auswerten · bild4b)) =
      [.verlaengern, .weiter5, .dauerOffen] ∧
    (([⟨.ja, .ja, .nein⟩, ⟨.ja, .nein, .ja⟩, ⟨.ja, .nein, .nein⟩, ⟨.ja, .offen, .nein⟩, ⟨.nein, .nein, .nein⟩] : List Lage5).map (auswerten · bild5)) =
      [.keinWechsel, .ereignisOffen, .weiter5b, .wechselOffen, .weiter6] ∧
    (([⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .ja, .ja, .nein⟩, ⟨.nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .offen⟩, ⟨.nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein⟩] : List Lage5b).map (auswerten · bild5b)) =
      [.zuOft, .wartezeitVorbei, .sperre, .wechselOffen, .weiter6, .erfolgAlt] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage6).map (auswerten · bild6)) =
      [.antragJetzt, .antragSpaet, .antragOffen] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage7).map (auswerten · bild7)) =
      [.rueckforderung, .zuverdienstOk, .zuverdienstOffen] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage7b).map (auswerten · bild7b)) =
      [.melden, .weiter7c, .meldenOffen] ∧
    (([⟨.nein, .nein, .nein⟩, ⟨.ja, .nein, .nein⟩, ⟨.ja, .nein, .offen⟩] : List Lage7c).map (auswerten · bild7c)) =
      [.keineRueckzahlung, .rueckzahlung, .rueckOffen] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘, zu dem eine Antwort führt, steht in einem Bild. -/
theorem studium_offen_sichtbar : offeneGezeichnet Blatt.kasten [bild1a] = true ∧ offeneGezeichnet Blatt.kasten [bild1b] = true ∧ offeneGezeichnet Blatt.kasten [bild2] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true ∧ offeneGezeichnet Blatt.kasten [bild4a] = true ∧ offeneGezeichnet Blatt.kasten [bild4c] = true ∧ offeneGezeichnet Blatt.kasten [bild4d] = true ∧ offeneGezeichnet Blatt.kasten [bild4e] = true ∧ offeneGezeichnet Blatt.kasten [bild4b] = true ∧ offeneGezeichnet Blatt.kasten [bild5] = true ∧ offeneGezeichnet Blatt.kasten [bild5bb] = true ∧ offeneGezeichnet Blatt.kasten [bild5c] = true ∧ offeneGezeichnet Blatt.kasten [bild5d] = true ∧ offeneGezeichnet Blatt.kasten [bild6] = true ∧ offeneGezeichnet Blatt.kasten [bild7] = true ∧ offeneGezeichnet Blatt.kasten [bild7b] = true ∧ offeneGezeichnet Blatt.kasten [bild7c] = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem studium_verlinkt : [diagramm1, diagramm1b, diagramm2, diagramm3, diagramm4, diagramm4c, diagramm4d, diagramm4e, diagramm4b, diagramm5, diagramm5b, diagramm5c, diagramm5d, diagramm6, diagramm7, diagramm7b, diagramm7c].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Alle Bilder sind wohlgeformt. -/
theorem studium_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm1b.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm3.Wohlgeformt ∧ diagramm4.Wohlgeformt ∧ diagramm4c.Wohlgeformt ∧ diagramm4d.Wohlgeformt ∧ diagramm4e.Wohlgeformt ∧ diagramm4b.Wohlgeformt ∧ diagramm5.Wohlgeformt ∧ diagramm5b.Wohlgeformt ∧ diagramm5c.Wohlgeformt ∧ diagramm5d.Wohlgeformt ∧ diagramm6.Wohlgeformt ∧ diagramm7.Wohlgeformt ∧ diagramm7b.Wohlgeformt ∧ diagramm7c.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem studium_anfang : [diagramm1, diagramm1b, diagramm2, diagramm3, diagramm4, diagramm4c, diagramm4d, diagramm4e, diagramm4b, diagramm5, diagramm5b, diagramm5c, diagramm5d, diagramm6, diagramm7, diagramm7b, diagramm7c].map (fun d => (d.knoten.filter (fun x => decide (x.art = .anfang))).map (·.id)) =
    [["einr"], ["ewr"], ["abschl"], ["vor33"], ["uni"], ["sem"], ["zwei"], ["semD"], ["dauer"], ["gew"], ["oft"], ["warte"], ["alt"], ["frist"], ["zuv"], ["meld"], ["rueck"]] := by
  decide +kernel

end AustrianLawLean.StudFG.DiagrammStudienbeihilfe
