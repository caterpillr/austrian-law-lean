import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.StudFG.Antrag
import AustrianLawLean.StudFG.Beihilfe
import AustrianLawLean.StudFG.Studienwechsel
import AustrianLawLean.StudFG.Meldung

/-!
# Entscheidungsbaum ‚Studienbeihilfe: Bekomme ich sie, was passiert beim Studienwechsel?‘

Bilder: (1a, 1b) Gehöre ich dazu, (2a bis 2c) schon ein Studium abgeschlossen, (3) Altersgrenze, (4a bis 4h) Studienerfolg und Anspruchsdauer, (5a bis 5d) Studienwechsel, (6) Antrag und Frist, (7a bis 7f) Zuverdienst, Meldung, Rückzahlung.
Die Bilder prüfen nicht, ob jemand sozial bedürftig ist (§§ 7 bis 12): Das rechnet die Stipendienstelle.

Fassung: RIS, Studienförderungsgesetz 1992 (Gesetzesnummer `10009824`), geltende Fassung am 30. Dezember 2026: § 3 (`NOR40244257`), § 4 (`NOR40244258`), § 6 (`NOR40244259`), § 13 (`NOR40181975`), § 15 (`NOR40244261`), § 16 (`NOR40244262`), § 17 (`NOR40244263`), § 18 (`NOR40244264`), § 19 (`NOR40244265`), § 20 (`NOR40244266`), § 26 (`NOR40244267`), § 29 (`NOR40244270`), § 31 (`NOR40247564`), § 39 (`NOR40244275`), § 48 (`NOR40244308`), § 49 (`NOR40244281`), § 50 (`NOR40244309`), § 51 (`NOR40244283`).
Verordnungen, gelesen am 30. Dezember 2026: Privathochschul-Studienförderungsverordnung (§§ 1 bis 4, `NOR40259641`), Studienberechtigungsprüfungsförderungsverordnung (§§ 1 und 2, `NOR40275548`, `NOR40275549`), Verordnung über Studienbeihilfe für Zusatzprüfungen zum Fachhochschul-Bachelor (§§ 1 und 2, `NOR40164919`), Studienförderung an Konservatorien (§§ 1 und 2, `NOR40126011`) und in Südtirol (§§ 1 bis 3, `NOR40024892`), Studienbeihilfe für Studierende mit Behinderungen (§ 1, `NOR40266250`), Verlängerung für Studierendenvertretungen (§§ 1 bis 4, `NOR40174663`).
Zum 1. Jänner 2027 und zum 1. September 2027 sind die Paragraphen unverändert.
Studienbeihilfen-Valorisierungsverordnung 2026 (BGBl. II Nr. 221/2026): Beträge für das Studienjahr 2026/27 ab 1. September 2026 und Zuverdienstgrenze 2026.

## Rechtsprechung

Siehe `StudFG/Studienwechsel.lean` (VwGH Ra 2022/16/0036, Ro 2023/10/0024, Ra 2024/16/0076). Die Bilder stützen sich darauf für den Studienwechsel.

## Befunde

* **Befund:** Eine versäumte Antragsfrist kostet nur die Monate davor (§ 39 Abs 2 Satz 3).
* **Befund:** Nach einem verspäteten Studienwechsel endet die Sperre nach so vielen Semestern, wie man im alten Studium war (§ 17 Abs 3).
* **Befund:** Ein Wechsel nach der Matura zählt nur dann nicht, wenn das Studium schon während der Schulzeit betrieben wurde (§ 17 Abs 2 Z 3); ein zweiter Master ist ein Studienwechsel und bei abgeschlossenem Master nicht gefördert (§ 6 Z 2, § 15 Abs 2).

## Zweifel

* Wie die Grenze von drei Semestern über der Studienzeit (§ 15 Abs 2 Z 2) bei Unterbrechungen zählt, hängt an Abs 5; die Bilder lassen das offen.
* Ob ein Master ab dem sechsten Semester 90 ECTS braucht (§ 20 Abs 1 Z 4) oder 20 genügen: Z 5 weicht nur von Z 2 ab. Bild 4f lässt das offen.
* Ob die Zuverdienstgrenze 2027 geändert wird, steht noch nicht fest.

## Nicht modelliert

* Die soziale Bedürftigkeit (§§ 7 bis 12) und die Höhe der Beihilfe im Einzelfall (§§ 26 bis 32).
* Pädagogische Hochschulen und Konservatorien im Studienerfolg (§§ 21 bis 24), Studienabschlussstipendium, Fahrtkostenzuschuss, Familienbeihilfe.
* Die Diplomprüfung je Abschnitt (§ 20 Abs 1 Z 3), die Dauer der Verlängerung aus wichtigem Grund im Einzelnen (§ 19 Abs 3 und 4) und die Studienunterstützung in Südtirol.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Studienbeihilfe (StudFG) als Entscheidungsbaum | `abschluss_wie_modell`, `doktorat_wie_modell`, `alter_wie_modell`, `erfolg_wie_modell`, `abschnitt_wie_modell`, `diplom_wie_modell`, `wechsel_wie_modell`, `ausnahme_wie_modell`, `rueckzahlung_wie_modell`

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
  | weiter1b
  | suedtirol
  | vorbereitung
  | einrichtungNein
  | einrichtungOffen
  | weiter2
  | gleichOffen
  | eweNein
  | drittNein
  | gleichFrage
  /- Bild 2 -/
  | weiter2b
  | weiter2c
  | weiter3
  | zweitNein
  | masterMonate
  | masterSemester
  | doktMonate
  | doktSemester
  | abschlussOffen
  /- Bild 3 -/
  | weiter4
  | grenzeSteigt
  | zuAlt
  | alterOffen
  /- Bild 4 -/
  | weiter4b
  | andereErfolg
  | weiter4c
  | diplomZuSpaet
  | vorstudiumNein
  | weiter4d
  | weiter4e
  | weiter4f
  | weiter4g
  | zulassung
  | erbracht
  | ectsNein
  | kombiSpaet
  | doktoratSpaet
  | erfolgOffen
  /- Bild 4h -/
  | weiter5
  | verlaengern
  | belastung
  | dauerKeine
  | dauerOffen
  /- Bild 5 -/
  | weiter5a2
  | weiter6
  | keinWechsel
  | ereignisOffen
  | weiter5b
  | weiter5c
  | weiter5d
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
  | weiter7d
  | weiter7e
  | weiter7f
  | rueckzahlung
  | keineRueckzahlung
  | entfaelltWenn
  | rueckOffen
  deriving DecidableEq, Repr

/-- Setzt an die Stelle eines Blatts ein Teilbild. -/
def einsetzen {L : Type} (b : Baum L Blatt) (s : Blatt → Option (Baum L Blatt)) : Baum L Blatt :=
  match b with
  | .blatt x => (s x).getD (.blatt x)
  | .frage f ast => .frage f fun i => einsetzen (ast i) s

/-! ## Bild 1: Gehöre ich dazu? -/

structure Lage1 where
  /-- Ordentliches Studium an Uni, FH, PH oder Theologischer Lehranstalt in Österreich (§ 3 Abs 1 Z 1 bis 5). -/
  einrichtung : Wertung
  /-- 0 Privatuniversität oder -hochschule der Verordnung oder gefördertes Konservatoriums-Studium, 1 Südtirol,
      2 Vorbereitung auf Studienberechtigung oder FH-Zusatzprüfungen, 3 nichts davon. -/
  andere : Option Nat
  oesterreich : Wertung
  ewr : Wertung
  verbindung : Wertung
  dritt : Wertung

/-- Bild 1a: Einrichtung. -/
def bild1a : Baum Lage1 Blatt :=
  .fragen3 "einr" "Ordentliches Studium an\nöffentlicher Universität,\nFachhochschule,\nPädagogischer Hochschule\noder Theologischer\nLehranstalt in Österreich?" Lage1.einrichtung "NOR40244257" linkG
    (.blatt .weiter1b)
    (.frage (anzahlFrage "andere" "Was davon trifft zu?" ["Privatuni oder\nKonservatorium,\ngefördertes Studium", "Uni/FH in\nSüdtirol", "Vorbereitung auf\nStudienberechtigung oder\nFH-Zusatzprüfung", "nichts davon"] Lage1.andere "NOR40244257" linkG) fun i =>
      match i.val with
      | 0 => .blatt .weiter1b
      | 1 => .blatt .suedtirol
      | 2 => .blatt .vorbereitung
      | 3 => .blatt .einrichtungNein
      | _ => .blatt .einrichtungOffen)
    (.blatt .einrichtungOffen)

/-- Bild 1b: Österreich, EU, EWR oder Drittstaat. -/
def bild1b : Baum Lage1 Blatt :=
  .fragen3 "oest" "Österreichische\nStaatsbürgerschaft oder\nanerkannter Flüchtling?" Lage1.oesterreich "NOR40244258" linkG
    (.blatt .weiter2)
    (.fragen3 "ewr" "Staatsbürgerschaft eines\nEU- oder EWR-Landes?" Lage1.ewr "NOR40244258" linkG
      (.fragen3 "verb" "Arbeiten Sie oder Ihre\nFamilie in Österreich,\nhaben Sie hier das\nDaueraufenthaltsrecht oder\neine echt enge Verbindung\nzu Österreich?" Lage1.verbindung "NOR40244258" linkG
        (.blatt .weiter2) (.blatt .eweNein) (.blatt .gleichOffen))
      (.fragen3 "dritt" "Aufenthaltstitel\n„Daueraufenthalt-EU“,\noder Familie eines\nÖsterreichers oder eines\nin Österreich arbeitenden\nEU-Bürgers?" Lage1.dritt "NOR40244258" linkG
        (.blatt .weiter2) (.blatt .drittNein) (.blatt .gleichOffen))
      (.blatt .gleichFrage))
    (.blatt .gleichFrage)

def bild1 : Baum Lage1 Blatt := einsetzen bild1a fun | .weiter1b => some bild1b | _ => none

/-! ## Bild 2: Schon ein Studium abgeschlossen? -/

structure Lage2 where
  abgeschlossen : Wertung
  /-- 0 Master, 1 Doktorat, 2 etwas anderes. -/
  art : Option Nat
  /-- Vor dem Master: 0 noch keinen Master und kein Diplom, 1 schon einen Master, 2 schon ein Diplomstudium. -/
  schonMaster : Option Nat
  schonDoktorat : Wertung
  monate : Wertung
  semester : Wertung

def bild2a : Baum Lage2 Blatt :=
  .fragen3 "abschl" "Haben Sie schon ein\nStudium oder eine\ngleichwertige Ausbildung\nabgeschlossen?" Lage2.abgeschlossen "NOR40244259" (linkB `Antrag)
    (.frage (anzahlFrage "art" "Was wollen Sie jetzt studieren?" ["Master (auch\nkombiniert mit\nDoktorat)", "Doktorat", "etwas anderes"] Lage2.art "NOR40244261" (linkA `masterTrotzBachelor)) fun i =>
      match i.val with
      | 0 => .blatt .weiter2b
      | 1 => .blatt .weiter2c
      | 2 => .blatt .zweitNein
      | _ => .blatt .abschlussOffen)
    (.blatt .weiter3)
    (.blatt .abschlussOffen)

def bild2b : Baum Lage2 Blatt :=
  .frage (anzahlFrage "schonM" "Haben Sie schon einen\nMaster oder ein\nDiplomstudium abgeschlossen?" ["nein", "Master", "Diplom"] Lage2.schonMaster "NOR40244261" (linkA `masterTrotzBachelor)) fun i =>
    match i.val with
    | 0 => .fragen3 "monM" "Den Master spätestens 30\nMonate nach dem Abschluss\n(Bachelor oder gleichwertig)\nbegonnen?" Lage2.monate "NOR40244261" (linkA `masterTrotzBachelor)
        (.fragen3 "semM" "Dieses Vorstudium höchstens\n3 Semester über der\nStudienzeit abgeschlossen?" Lage2.semester "NOR40244261" (linkA `masterTrotzBachelor)
          (.blatt .weiter3) (.blatt .masterSemester) (.blatt .abschlussOffen))
        (.blatt .masterMonate) (.blatt .abschlussOffen)
    | 1 => .blatt .zweitNein
    | _ => .blatt .abschlussOffen

def bild2c : Baum Lage2 Blatt :=
  .fragen3 "schonD" "Haben Sie schon ein\nDoktorat abgeschlossen?" Lage2.schonDoktorat "NOR40244261" (linkA `doktoratTrotzAbschluss)
    (.blatt .zweitNein)
    (.fragen3 "monD" "Das Doktorat spätestens 24\nMonate nach dem letzten\nAbschluss begonnen?" Lage2.monate "NOR40244261" (linkA `doktoratTrotzAbschluss)
      (.fragen3 "semD2" "Davor höchstens 3 Semester\nüber der Studienzeit (Diplom\nab 2. Abschnitt oder\nBachelor) und höchstens 2\nbeim Master?" Lage2.semester "NOR40244261" (linkA `doktoratTrotzAbschluss)
        (.blatt .weiter3) (.blatt .doktSemester) (.blatt .abschlussOffen))
      (.blatt .doktMonate) (.blatt .abschlussOffen))
    (.blatt .abschlussOffen)

def bild2 : Baum Lage2 Blatt := einsetzen bild2a fun | .weiter2b => some bild2b | .weiter2c => some bild2c | _ => none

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
  /-- Universität, Fachhochschule, Theologie oder Privatuniversität der Verordnung. -/
  uni : Wertung
  /-- Jetzt oder früher ein Diplomstudium mit Studienabschnitten. -/
  diplom : Wertung := .offen
  /-- § 20 Abs 2: erste Diplomprüfung in der Frist (oder die Frist läuft noch). -/
  ersteRechtzeitig : Wertung := .offen
  /-- § 15 Abs 4: Beihilfe für den zweiten oder dritten Abschnitt eines Vorstudiums bezogen. -/
  vorBezug : Wertung := .offen
  /-- § 17 Abs 2: Der Wechsel zählt nicht als Studienwechsel. -/
  vorAusnahme : Wertung := .offen
  /-- 0 Bachelor oder Diplom ohne Abschnitte, 1 Diplom mit Abschnitten, 2 Master, 3 Doktorat. -/
  art : Option Nat := none
  /-- Bachelor: 0: 0 oder 1, 1: 2 bis 5, 2: 6 oder 7, 3: 8 oder mehr. Abschnitte und Doktorat: 0, 1: 2 bis 5, 2: 6 oder mehr. -/
  semesterStufe : Option Nat := none
  /-- Master: 0: 0 oder 1, 1: 2 bis 5, 2: 6 oder mehr. -/
  masterStufe : Option Nat := none
  /-- Erster Studienabschnitt mit mindestens sechs Semestern Studienzeit. -/
  sechs : Wertung := .offen
  e30 : Wertung := .offen
  e90 : Wertung := .offen
  e120 : Wertung := .offen
  e20 : Wertung := .offen
  e12 : Wertung := .offen

def bild4a : Baum Lage4 Blatt :=
  .fragen3 "uni" "Universität,\nFachhochschule,\nTheologische Lehranstalt\noder Privatuni aus der\nFörderliste?" Lage4.uni "NOR40244266" (linkB `nachweisFuer)
    (.blatt .weiter4b)
    (.blatt .andereErfolg)
    (.blatt .erfolgOffen)

/-- Bild 4b: Diplomstudium jetzt oder früher. -/
def bild4b : Baum Lage4 Blatt :=
  .fragen3 "dip" "Ist oder war eines Ihrer\nStudien ein Diplomstudium\nmit Studienabschnitten?" Lage4.diplom "NOR40244266" (linkB `diplomFristEingehalten)
    (.fragen3 "erste" "Erste Diplomprüfung (dort\noder hier) binnen der\ndoppelten Studienzeit plus\n1 Semester bestanden, oder\nläuft diese Zeit noch?" Lage4.ersteRechtzeitig "NOR40244266" (linkB `diplomFristEingehalten)
      (.fragen3 "vorB" "Für den 2. oder 3.\nAbschnitt eines früheren\nStudiums schon\nStudienbeihilfe bekommen?" Lage4.vorBezug "NOR40244261" (linkA `vorstudiumAbschnittErlaubt)
        (.fragen3 "vorA" "Zählt Ihr Wechsel nicht als\nStudienwechsel (Bild 5a)?" Lage4.vorAusnahme "NOR40244261" (linkA `vorstudiumAbschnittErlaubt)
          (.blatt .weiter4c) (.blatt .vorstudiumNein) (.blatt .erfolgOffen))
        (.blatt .weiter4c) (.blatt .erfolgOffen))
      (.blatt .diplomZuSpaet) (.blatt .erfolgOffen))
    (.blatt .weiter4c)
    (.blatt .erfolgOffen)

/-- Bild 4c: Welches Studium. -/
def bild4c : Baum Lage4 Blatt :=
  .frage (anzahlFrage "art" "Welches Studium?" ["Bachelor, oder\nDiplom ohne\nAbschnitte", "Diplom mit\nAbschnitten", "Master (auch\nkombiniert mit\nDoktorat)", "Doktorat"] Lage4.art "NOR40244266" (linkB `nachweisFuer)) fun i =>
    match i.val with
    | 0 => .blatt .weiter4d
    | 1 => .blatt .weiter4e
    | 2 => .blatt .weiter4f
    | 3 => .blatt .weiter4g
    | _ => .blatt .erfolgOffen

/-- Bild 4d: Bachelor und Diplom ohne Abschnitte. -/
def bild4d : Baum Lage4 Blatt :=
  .frage (anzahlFrage "sem" "Wie viele Semester in\ndiesem Studium haben Sie\nschon hinter sich?" ["0 oder 1", "2 bis 5", "6 oder 7", "8 oder mehr"] Lage4.semesterStufe "NOR40244266" (linkB `nachweisFuer)) fun j =>
    match j.val with
    | 0 => .blatt .zulassung
    | 1 => .fragen3 "e30" "Zeugnisse über mindestens\n30 ECTS aus diesem Studium?\n(Wechsel nach dem 1.\nSemester: je zur Hälfte\naus beiden)" Lage4.e30 "NOR40244266" (linkB `studienerfolgNachgewiesen)
          (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen)
    | 2 => .fragen3 "e90" "Zeugnisse über mindestens\n90 ECTS aus diesem\nStudium?" Lage4.e90 "NOR40244266" (linkB `studienerfolgNachgewiesen)
          (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen)
    | 3 => .fragen3 "e120" "Zeugnisse über mindestens\n120 ECTS aus diesem\nStudium?" Lage4.e120 "NOR40244266" (linkB `studienerfolgNachgewiesen)
          (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen)
    | _ => .blatt .erfolgOffen

/-- Bild 4e: Diplom mit Abschnitten. -/
def bild4e : Baum Lage4 Blatt :=
  .frage (anzahlFrage "semA" "Semester in diesem Studium\nschon hinter sich?" ["0 oder 1", "2 bis 5", "6 oder mehr"] Lage4.semesterStufe "NOR40244266" (linkB `nachweisAbschnitt)) fun j =>
    match j.val with
    | 0 => .blatt .zulassung
    | 1 => .fragen3 "a30" "Zeugnisse über mindestens\n30 ECTS aus diesem Studium?\n(Wechsel nach dem 1.\nSemester: je zur Hälfte\naus beiden)" Lage4.e30 "NOR40244266" (linkB `nachweisAbschnitt)
          (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen)
    | 2 => .fragen3 "sechs" "Hat der erste Abschnitt\nmindestens 6 Semester\nStudienzeit?" Lage4.sechs "NOR40244266" (linkB `nachweisAbschnitt)
          (.fragen3 "a90" "Zeugnisse über mindestens\n90 ECTS aus diesem\nStudium?" Lage4.e90 "NOR40244266" (linkB `nachweisAbschnitt)
            (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen))
          (.fragen3 "a30b" "Zeugnisse über mindestens\n30 ECTS aus diesem\nStudium?" Lage4.e30 "NOR40244266" (linkB `nachweisAbschnitt)
            (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen))
          (.blatt .erfolgOffen)
    | _ => .blatt .erfolgOffen

/-- Bild 4f: Master. -/
def bild4f : Baum Lage4 Blatt :=
  .frage (anzahlFrage "semM4" "Semester in diesem Master\nschon hinter sich?" ["0 oder 1", "2 bis 5", "6 oder mehr"] Lage4.masterStufe "NOR40244266" (linkB `nachweisFuer)) fun j =>
    match j.val with
    | 0 => .blatt .zulassung
    | 1 => .fragen3 "e20" "Zeugnisse über mindestens\n20 ECTS aus dem Master?" Lage4.e20 "NOR40244266" (linkB `studienerfolgNachgewiesen)
          (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen)
    | 2 => .blatt .kombiSpaet
    | _ => .blatt .erfolgOffen

/-- Bild 4g: Doktorat. -/
def bild4g : Baum Lage4 Blatt :=
  .frage (anzahlFrage "semD" "Semester im Doktorat schon\nhinter Ihnen?" ["0 oder 1", "2 bis 5", "6 oder mehr"] Lage4.semesterStufe "NOR40244266" (linkB `nachweisFuer)) fun j =>
    match j.val with
    | 0 => .blatt .zulassung
    | 1 => .fragen3 "e12" "Zeugnisse über mindestens\n12 ECTS aus dem Doktorat?" Lage4.e12 "NOR40244266" (linkB `studienerfolgNachgewiesen)
          (.blatt .erbracht) (.blatt .ectsNein) (.blatt .erfolgOffen)
    | 2 => .blatt .doktoratSpaet
    | _ => .blatt .erfolgOffen

def bild4 : Baum Lage4 Blatt :=
  einsetzen bild4a fun
    | .weiter4b => some (einsetzen bild4b fun
        | .weiter4c => some (einsetzen bild4c fun
            | .weiter4d => some bild4d
            | .weiter4e => some bild4e
            | .weiter4f => some bild4f
            | .weiter4g => some bild4g
            | _ => none)
        | _ => none)
    | _ => none

/-! ## Bild 4h: Anspruchsdauer -/

structure Lage4h where
  vorbei : Wertung
  grund : Wertung
  belastung : Wertung

def bild4h : Baum Lage4h Blatt :=
  .fragen3 "dauer" "Ist die Anspruchsdauer\nvorbei? Studienzeit laut\nStudienplan plus 1 Semester\n(je Abschnitt; im 2.\nAbschnitt noch eines mehr,\nwenn die 1. Diplomprüfung\npünktlich war). Semester mit\nfristgerechter Beurlaubung\noder Abmeldung zählen nicht,\nanerkannte Vorstudien\nverkürzen." Lage4h.vorbei "NOR40244264" (linkB `anspruchsdauerAbschnitt)
    (.fragen3 "wg" "Ein Grund wie Krankheit,\nSchwangerschaft,\nunvorhergesehenes Ereignis,\nKind unter 6, Behinderung\nab 50 %, Dienst,\nUnterhaltsverfahren oder\nStudierendenvertretung?" Lage4h.grund "NOR40244265" (linkB `anspruchsdauer)
      (.blatt .verlaengern)
      (.fragen3 "bel" "Studium im Ausland, sehr\naufwendige\nwissenschaftliche Arbeit\noder ähnliche\naußergewöhnliche Belastung?" Lage4h.belastung "NOR40244265" (linkB `anspruchsdauer)
        (.blatt .belastung) (.blatt .dauerKeine) (.blatt .dauerOffen))
      (.blatt .dauerOffen))
    (.blatt .weiter5)
    (.blatt .dauerOffen)

/-! ## Bild 5: Studienwechsel -/

structure Lage5 where
  gewechselt : Wertung
  /-- § 17 Abs 2 Z 1: ganze Studienzeit angerechnet. -/
  voll : Wertung
  /-- Z 3: Studium aus der Schulzeit, gleich nach der Matura gewechselt, nie Beihilfe dafür. -/
  matura : Wertung
  /-- Z 4: erster Master nach Abschluss, § 15 Abs 2. -/
  master : Wertung
  /-- Z 5: Doktorat nach Abschluss, § 15 Abs 3. -/
  doktorat : Wertung
  /-- Z 2: unabwendbares Ereignis. -/
  ereignis : Wertung

def bild5a : Baum Lage5 Blatt :=
  .fragen3 "gew" "Haben Sie das Studium\ngewechselt (auch die\nEinrichtung)?" Lage5.gewechselt "NOR40244263" (linkW `gruende)
    (.fragen3 "voll" "Wird die ganze Zeit des\nalten Studiums für die\nAnspruchsdauer des neuen\nangerechnet?" Lage5.voll "NOR40244263" (linkW `Ausnahmen.liegtVorW)
      (.blatt .keinWechsel)
      (.fragen3 "mat" "Das alte Studium schon\nwährend der Schulzeit\nbetrieben, gleich nach der\nMatura gewechselt und dafür\nnie Beihilfe bekommen?" Lage5.matura "NOR40244263" (linkW `Ausnahmen.liegtVorW)
        (.blatt .keinWechsel) (.blatt .weiter5a2) (.blatt .wechselOffen))
      (.blatt .wechselOffen))
    (.blatt .weiter6)
    (.blatt .wechselOffen)

/-- Bild 5a, zweiter Teil: Master, Doktorat, unabwendbares Ereignis. -/
def bild5a2 : Baum Lage5 Blatt :=
  .fragen3 "mst" "Ist es Ihr erster Master\n(auch kombiniert) nach dem\nVorstudium, und hielten Sie\ndie Fristen aus Bild 2b\nein?" Lage5.master "NOR40244261" (linkA `masterTrotzBachelor)
    (.blatt .keinWechsel)
    (.fragen3 "dr" "Ist es ein Doktorat nach\neinem Abschluss, und\nhielten Sie die Fristen aus\nBild 2c ein?" Lage5.doktorat "NOR40244261" (linkA `doktoratTrotzAbschluss)
      (.blatt .keinWechsel)
      (.fragen3 "ereignis" "War der Wechsel durch ein\nunabwendbares Ereignis\nohne Ihr Verschulden\nerzwungen?" Lage5.ereignis "NOR40244263" (linkW `Ausnahmen.liegtVorW)
        (.blatt .ereignisOffen) (.blatt .weiter5b) (.blatt .ereignisOffen))
      (.blatt .wechselOffen))
    (.blatt .wechselOffen)

def bild5 : Baum Lage5 Blatt := einsetzen bild5a fun | .weiter5a2 => some bild5a2 | _ => none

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
  .fragen3 "oft" "War das mindestens Ihr\ndritter Studienwechsel?\n(Wechsel, die nach Bild 5a\nnicht zählen, nicht\nmitrechnen)" Lage5b.dritter "NOR40244263" (linkW `gruende)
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
  abbruch : Wertung := .offen
  sieben : Wertung := .offen
  halbe : Wertung := .offen
  spaetVorgelegt : Wertung := .offen
  spaeter : Wertung := .offen

def bild7c : Baum Lage7c Blatt :=
  .fragen3 "rueck" "Studienbeihilfe im 1. oder\n2. Semester bekommen (auch\nim Master oder Doktorat)?" Lage7c.erhalten "NOR40244283" (linkW `rueckzahlungErsteSemester)
    (.fragen3 "abbr" "Nach dem 1. Semester\naufgehört oder\nunterbrochen?" Lage7c.abbruch "NOR40244283" (linkW `rueckzahlungNachAbbruch)
      (.blatt .weiter7d) (.blatt .weiter7e) (.blatt .rueckOffen))
    (.blatt .keineRueckzahlung)
    (.blatt .rueckOffen)

/-- Bild 7d: Abbruch nach dem ersten Semester. -/
def bild7d : Baum Lage7c Blatt :=
  .fragen3 "sieben" "Bis zur folgenden\nAntragsfrist mindestens 7\nECTS nachgewiesen?" Lage7c.sieben "NOR40244308" (linkW `mindestNachweisAbbruch)
    (.blatt .keineRueckzahlung) (.blatt .weiter7f) (.blatt .rueckOffen)

/-- Bild 7e: Zwei Semester. -/
def bild7e : Baum Lage7c Blatt :=
  .fragen3 "halb" "Bis zur folgenden\nAntragsfrist die Hälfte des\nNachweises vorgelegt\n(Bachelor/Diplom 15, Master\n10, Doktorat 6 ECTS)?" Lage7c.halbe "NOR40244308" (linkW `mindestNachweisRueckzahlung)
    (.blatt .keineRueckzahlung) (.blatt .weiter7f) (.blatt .rueckOffen)

/-- Bild 7f: Verspätet vorgelegt, später nachholen. -/
def bild7f : Baum Lage7c Blatt :=
  .fragen3 "vorl" "Hatten Sie diese Nachweise\nrechtzeitig erworben und nur\nzu spät vorgelegt?" Lage7c.spaetVorgelegt "NOR40244283" (linkW `rueckzahlungNachVorlage)
    (.blatt .keineRueckzahlung)
    (.fragen3 "spaeter" "Studieren Sie weiter und\nschaffen Sie den vollen\nErfolg bis zur Antragsfrist\ndes 5. Semesters?" Lage7c.spaeter "NOR40244283" (linkW `rueckzahlungErsteSemester)
      (.blatt .entfaelltWenn) (.blatt .rueckzahlung) (.blatt .rueckOffen))
    (.blatt .rueckOffen)

def bild7cg : Baum Lage7c Blatt :=
  einsetzen bild7c fun
    | .weiter7d => some (einsetzen bild7d fun | .weiter7f => some bild7f | _ => none)
    | .weiter7e => some (einsetzen bild7e fun | .weiter7f => some bild7f | _ => none)
    | _ => none

/-! ## Die Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

def Blatt.kasten : Blatt → Kasten
  | .weiter1b => k "k-weiter1b" "Weiter mit Bild 1b." "NOR40244258" linkG
  | .suedtirol => k "k-suedtirol" "Für Studien in\nSüdtirol gibt es\neine\nStudienunterstützung\nmit eigenen Regeln,\nohne Rechtsanspruch.\nFragen Sie bei der\nStipendienstelle." "NOR40244257" linkG
  | .vorbereitung => k "k-vorbereitung" "Auch die\nVorbereitung wird\ngefördert: 1\nSemester, bei mehr\nals 2\nPrüfungsfächern\nhöchstens 2. Fragen\nSie die\nStipendienstelle und\nbeantragen Sie\nfristgerecht." "NOR40244257" linkG
  | .einrichtungNein => k "k-einr-nein" "Keine\nStudienbeihilfe nach\ndiesem Gesetz. Für\nLehrlinge, Schüler\nund andere\nAusbildungen gibt es\neigene Förderungen." "NOR40244257" linkG
  | .einrichtungOffen => k "k-einr-offen" "Offen: Fragen Sie\nbei der\nStipendienstelle, ob\nIhr Studium\ngefördert wird." "NOR40244257" linkG
  | .weiter2 => k "k-weiter2" "Weiter mit Bild 2a." "NOR40244259" (linkB `Antrag)
  | .gleichOffen => k "k-gleich-offen" "Offen: Ob Sie\ngleichgestellt sind,\nentscheidet die\nStipendienstelle. Stellen\nSie den Antrag trotzdem." "NOR40244258" linkG
  | .eweNein => k "k-ewr-nein" "Wahrscheinlich nicht\ngleichgestellt. Fragen Sie\ndennoch bei der\nStipendienstelle: Verträge\nder EU können mehr\ngewähren." "NOR40244258" linkG
  | .drittNein => k "k-dritt-nein" "Wahrscheinlich nicht\ngleichgestellt. Abkommen\nkönnen anderes vorsehen.\nFragen Sie bei der\nStipendienstelle." "NOR40244258" linkG
  | .gleichFrage => k "k-gleich-frage" "Offen: Fragen Sie mit\nIhrem Pass und\nAufenthaltstitel bei der\nStipendienstelle." "NOR40244258" linkG
  | .weiter2b => k "k-weiter2b" "Weiter mit Bild 2b." "NOR40244261" (linkA `masterTrotzBachelor)
  | .weiter2c => k "k-weiter2c" "Weiter mit Bild 2c." "NOR40244261" (linkA `doktoratTrotzAbschluss)
  | .weiter3 => k "k-weiter3" "Weiter mit Bild 3." "NOR40244259" (linkB `altersgrenzeEingehalten)
  | .zweitNein => k "k-zweit-nein" "Keine\nStudienbeihilfe für\nein weiteres\nStudium: nach einem\nAbschluss nur noch\nfür den ersten\nMaster oder ein\nDoktorat (ein\nzweiter Master oder\nein zweites Doktorat\nnicht)." "NOR40244259" (linkB `Antrag)
  | .masterMonate => k "k-master-fristen" "Offen: Präsenz-,\nAusbildungs-, Zivil-\nund\nFreiwilligendienst,\nMutterschutz und\nwichtige Gründe\n(Krankheit,\nSchwangerschaft,\nunvorhergesehenes\nEreignis) zählen\nnicht mit. Fragen\nSie. Ohne solchen\nGrund: keine\nBeihilfe." "NOR40244261" (linkA `masterTrotzBachelor)
  | .masterSemester => k "k-master-semester" "Offen: Dienste,\nMutterschutz und\nwichtige Gründe\nzählen nicht mit.\nAußerdem kann die\nÜberschreitung auf\nAntrag nachgesehen\nwerden (etwa\nAusland, Kind,\nBehinderung,\nKrankheit). Fragen\nSie, sonst keine\nBeihilfe." "NOR40244265" (linkA `masterTrotzBachelor)
  | .doktMonate => k "k-dokt-fristen" "Offen: Präsenz-,\nAusbildungs-, Zivil-\nund\nFreiwilligendienst,\nMutterschutz und\nwichtige Gründe\n(Krankheit,\nSchwangerschaft,\nunvorhergesehenes\nEreignis) zählen\nnicht mit. Fragen\nSie. Ohne solchen\nGrund: keine\nBeihilfe." "NOR40244261" (linkA `doktoratTrotzAbschluss)
  | .doktSemester => k "k-dokt-semester" "Offen: Dienste,\nMutterschutz und\nwichtige Gründe\nzählen nicht mit.\nAußerdem kann die\nÜberschreitung auf\nAntrag nachgesehen\nwerden (etwa\nAusland, Kind,\nBehinderung,\nKrankheit). Fragen\nSie, sonst keine\nBeihilfe." "NOR40244265" (linkA `doktoratTrotzAbschluss)
  | .abschlussOffen => k "k-abschluss-offen" "Offen: Fragen Sie\nbei der\nStipendienstelle (ob\nIhr Diplom zählt)\nund stellen Sie den\nAntrag fristgerecht\n(Bild 6)." "NOR40244261" (linkA `masterTrotzBachelor)
  | .weiter4 => k "k-weiter4" "Weiter mit Bild 4a." "NOR40244266" (linkB `studienerfolgNachgewiesen)
  | .grenzeSteigt => k "k-grenze" "Offen: Die Grenze steigt\n(Selbsterhalt: je Jahr\nüber 4 ein Jahr, höchstens\n5; Kind, Behinderung,\nMaster: je 5). Rechnen Sie\nnach und fragen Sie." "NOR40244259" (linkB `grundgrenze)
  | .zuAlt => k "k-zu-alt" "Keine Studienbeihilfe: Das\nStudium wurde nach\nVollendung der\nAltersgrenze begonnen." "NOR40244259" (linkB `altersgrenzeEingehalten)
  | .alterOffen => k "k-alter-offen" "Offen: Rechnen Sie das\nAlter beim Studienbeginn\nnach und fragen Sie bei\nder Stipendienstelle." "NOR40244259" (linkB `altersgrenzeEingehalten)
  | .weiter4b => k "k-weiter4b" "Weiter mit Bild 4b." "NOR40244266" (linkB `diplomFristEingehalten)
  | .andereErfolg => k "k-andere-erfolg" "Offen: An Pädagogischen\nHochschulen und\nKonservatorien gelten\neigene Nachweise. Fragen\nSie dort." "NOR40244262" (linkB `Studienart)
  | .weiter4c => k "k-weiter4c" "Weiter mit Bild 4c." "NOR40244266" (linkB `nachweisFuer)
  | .diplomZuSpaet => k "k-diplom-spaet" "Offen: Ohne Nachsicht kein\nAnspruch. Auf Antrag kann\ndie Überschreitung\nnachgesehen werden, wenn\nwichtige Gründe (etwa\nKrankheit, Kind,\nBehinderung, Ausland) sie\nüberwiegend verursacht\nhaben. Fragen Sie." "NOR40244265" (linkB `diplomFristEingehalten)
  | .vorstudiumNein => k "k-vorstudium-nein" "Keine Studienbeihilfe: Für\nden 2. oder 3. Abschnitt\neines Vorstudiums wurde\nschon Beihilfe bezogen und\nder Wechsel zählt als\nStudienwechsel. Fragen Sie\nbei der Stipendienstelle." "NOR40244261" (linkA `vorstudiumAbschnittErlaubt)
  | .weiter4d => k "k-weiter4d" "Weiter mit Bild 4d." "NOR40244266" (linkB `nachweisFuer)
  | .weiter4e => k "k-weiter4e" "Weiter mit Bild 4e." "NOR40244266" (linkB `nachweisAbschnitt)
  | .weiter4f => k "k-weiter4f" "Weiter mit Bild 4f." "NOR40244266" (linkB `nachweisFuer)
  | .weiter4g => k "k-weiter4g" "Weiter mit Bild 4g." "NOR40244266" (linkB `nachweisFuer)
  | .zulassung => k "k-zulassung" "Die Zulassung genügt\nals Studienerfolg.\nAusnahme: Nach einem\nWechsel braucht es in\nBachelor und Diplom\n30 ECTS, sobald Sie\ninsgesamt 2 Semester\nstudiert haben.\nWeiter mit Bild 4h." "NOR40244266" (linkB `studienerfolgNachgewiesen)
  | .erbracht => k "k-weiter4h" "Studienerfolg erbracht.\n(Mit Abschnitten auch die\nPrüfung je Abschnitt.)\nWeiter mit Bild 4h." "NOR40244266" (linkB `studienerfolgNachgewiesen)
  | .ectsNein => k "k-ects-nein" "Für dieses Semester kein\ngünstiger Studienerfolg.\nBis Ende der Antragsfrist\nnachholen zählt noch. Sonst\nim folgenden Semester mit\ngenug ECTS neu ansuchen." "NOR40244262" (linkB `studienerfolgNachgewiesen)
  | .kombiSpaet => k "k-kombi-spaet" "Offen: Ob ab hier\n20 ECTS genügen oder\n90 nötig sind, ist\nnicht klar geregelt.\nKombiniert mit\nDoktorat: nach dem 8.\nund 10. Semester\nBestätigung des\nBetreuers. Fragen Sie\nbei der\nStipendienstelle." "NOR40244266" (linkB `nachweisFuer)
  | .doktoratSpaet => k "k-dokt-spaet" "Offen: Nach dem 6. und 8.\nSemester braucht es eine\nBestätigung des Betreuers\nüber den Fortgang der\nDissertation. Fragen Sie\nbei der Stipendienstelle." "NOR40244266" (linkB `nachweisFuer)
  | .erfolgOffen => k "k-erfolg-offen" "Offen: Sammeln Sie Ihre\nZeugnisse und fragen Sie\nbei der Stipendienstelle.\nAntragsfrist beachten\n(Bild 6)." "NOR40244266" (linkB `nachweisFuer)
  | .weiter5 => k "k-weiter5" "Weiter mit Bild 5a." "NOR40244263" (linkW `gruende)
  | .verlaengern => k "k-verlaengern" "Offen: Dann wird die\nAnspruchsdauer verlängert,\nmeist um ein Semester\n(Kind: höchstens 2 je\nKind). Nachweise sammeln,\ndie Stipendienstelle\nentscheidet. Der\nStudienerfolg muss\ntrotzdem erbracht werden." "NOR40244265" (linkB `anspruchsdauer)
  | .belastung => k "k-belastung" "Offen: Ein weiteres\nSemester gibt es auf\nAntrag. Er muss in der\nAntragsfrist des ersten\nSemesters nach der\nAnspruchsdauer gestellt\nwerden, sonst wird er\nzurückgewiesen. Sofort\nstellen." "NOR40244265" (linkB `anspruchsdauer)
  | .dauerKeine => k "k-dauer-nein" "Nach diesen Angaben keine\nBeihilfe, bis die\nAbschlussprüfung abgelegt\nist. Fragen Sie trotzdem\nbei der Stipendienstelle." "NOR40244264" (linkB `anspruchsdauer)
  | .dauerOffen => k "k-dauer-offen" "Offen: Zählen Sie die\nSemester des Studienplans\nund fragen Sie. Ein Antrag\nwegen Auslandsstudium oder\nBelastung hat eine Frist\n(Antragsfrist des folgenden\nSemesters)." "NOR40244264" (linkB `anspruchsdauer)
  | .weiter5a2 => k "k-weiter5a2" "Weiter mit Bild 5a, Teil 2." "NOR40244263" (linkW `gruende)
  | .weiter6 => k "k-weiter6" "Weiter mit Bild 6." "NOR40244275" (linkA `inAntragsfrist)
  | .keinWechsel => k "k-kein-wechsel" "Das zählt nicht als\nStudienwechsel. Weiter mit\nBild 6." "NOR40244263" (linkW `Ausnahmen.liegtVorW)
  | .ereignisOffen => k "k-ereignis-offen" "Offen: Ob das Ereignis\nzählt, prüft die\nStipendienstelle. Belege\nsammeln. Für alle Fälle\nBild 5b ansehen." "NOR40244263" (linkW `Ausnahmen.liegtVorW)
  | .weiter5b => k "k-weiter5b" "Weiter mit Bild 5b." "NOR40244263" (linkW `gruende)
  | .weiter5c => k "k-weiter5c" "Weiter mit Bild 5c." "NOR40244263" (linkW `wartezeit)
  | .weiter5d => k "k-weiter5d" "Weiter mit Bild 5d." "NOR40244263" (linkW `gruende)
  | .zuOft => k "k-zu-oft" "Keine Studienbeihilfe:\nmehr als zweimal das\nStudium gewechselt\n(Wechsel, die nicht zählen,\nnicht mitgerechnet)." "NOR40244263" (linkW `gruende)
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
  | .weiter7d => k "k-weiter7d" "Weiter mit Bild 7d." "NOR40244308" (linkW `mindestNachweisAbbruch)
  | .weiter7e => k "k-weiter7e" "Weiter mit Bild 7e." "NOR40244308" (linkW `mindestNachweisRueckzahlung)
  | .weiter7f => k "k-weiter7f" "Weiter mit Bild 7f." "NOR40244283" (linkW `rueckzahlungNachVorlage)
  | .rueckzahlung => k "k-rueckzahlung" "Die Beihilfe der\nbetroffenen Semester ist\nzurückzuzahlen. Stundung\nund Raten sind möglich,\nnicht bei erschlichener\nBeihilfe." "NOR40244283" (linkW `rueckzahlungErsteSemester)
  | .keineRueckzahlung => k "k-keine-rueck" "Aus diesem Grund keine\nRückforderung der\nersten Semester." "NOR40244283" (linkW `rueckzahlungNachVorlage)
  | .entfaelltWenn => k "k-entfaellt-wenn" "Keine Rückforderung, wenn\nSie bis zur Antragsfrist des\n5. Semesters wieder günstigen\nStudienerfolg nachweisen.\nSchaffen Sie das nicht,\nmüssen Sie zurückzahlen." "NOR40244283" (linkW `rueckzahlungErsteSemester)
  | .rueckOffen => k "k-rueck-offen" "Offen: Zählen Sie die ECTS\nund fragen Sie bei der\nStipendienstelle." "NOR40244283" (linkW `rueckzahlungErsteSemester)

/-! ## Die Zeichnungen -/

def diagramm1 : Diagramm := zeichnen "Bild 1a: Gehöre ich dazu?" Blatt.kasten bild1a
def diagramm1b : Diagramm := zeichnen "Bild 1b: Staatsbürgerschaft" Blatt.kasten bild1b
def diagramm2 : Diagramm := zeichnen "Bild 2a: Schon ein Studium abgeschlossen?" Blatt.kasten bild2a
def diagramm2b : Diagramm := zeichnen "Bild 2b: Master nach einem Abschluss" Blatt.kasten bild2b
def diagramm2c : Diagramm := zeichnen "Bild 2c: Doktorat nach einem Abschluss" Blatt.kasten bild2c
def diagramm3 : Diagramm := zeichnen "Bild 3: Altersgrenze" Blatt.kasten bild3
def diagramm4 : Diagramm := zeichnen "Bild 4a: Studienerfolg" Blatt.kasten bild4a
def diagramm4b : Diagramm := zeichnen "Bild 4b: Diplomstudium jetzt oder früher" Blatt.kasten bild4b
def diagramm4c : Diagramm := zeichnen "Bild 4c: Welches Studium?" Blatt.kasten bild4c
def diagramm4d : Diagramm := zeichnen "Bild 4d: Bachelor, Diplom ohne Abschnitte" Blatt.kasten bild4d
def diagramm4e : Diagramm := zeichnen "Bild 4e: Diplom mit Abschnitten" Blatt.kasten bild4e
def diagramm4f : Diagramm := zeichnen "Bild 4f: Master" Blatt.kasten bild4f
def diagramm4g : Diagramm := zeichnen "Bild 4g: Doktorat" Blatt.kasten bild4g
def diagramm4h : Diagramm := zeichnen "Bild 4h: Anspruchsdauer" Blatt.kasten bild4h
def diagramm5 : Diagramm := zeichnen "Bild 5a: Studienwechsel" Blatt.kasten bild5a
def diagramm5a2 : Diagramm := zeichnen "Bild 5a, Teil 2: Master, Doktorat, Ereignis" Blatt.kasten bild5a2
def diagramm5b : Diagramm := zeichnen "Bild 5b: Zählt der Wechsel gegen mich?" Blatt.kasten bild5bb
def diagramm5c : Diagramm := zeichnen "Bild 5c: Wartezeit" Blatt.kasten bild5c
def diagramm5d : Diagramm := zeichnen "Bild 5d: Nachweis aus dem Vorstudium" Blatt.kasten bild5d
def diagramm6 : Diagramm := zeichnen "Bild 6: Antrag und Frist" Blatt.kasten bild6
def diagramm7 : Diagramm := zeichnen "Bild 7a: Zuverdienst" Blatt.kasten bild7
def diagramm7b : Diagramm := zeichnen "Bild 7b: Melden" Blatt.kasten bild7b
def diagramm7c : Diagramm := zeichnen "Bild 7c: Rückzahlung: Start" Blatt.kasten bild7c
def diagramm7d : Diagramm := zeichnen "Bild 7d: Nach dem 1. Semester aufgehört" Blatt.kasten bild7d
def diagramm7e : Diagramm := zeichnen "Bild 7e: Nach zwei Semestern" Blatt.kasten bild7e
def diagramm7f : Diagramm := zeichnen "Bild 7f: Später vorgelegt oder nachgeholt" Blatt.kasten bild7f

/-! ## Vergleich mit dem Modell -/

open Beihilfe Studienwechsel

/-- **Satz (§ 15 Abs 2):** Bild 2b führt bei einem Vorstudium ohne Master und Diplom genau dann weiter, wenn `masterTrotzBachelor` das bejaht. -/
theorem abschluss_wie_modell (m s : Nat) :
    auswerten { abgeschlossen := .ja, art := some 0, schonMaster := some 0, schonDoktorat := .offen, monate := .ofBool (decide (m ≤ 30)), semester := .ofBool (decide (s ≤ 3)) } bild2 =
      (if Antrag.masterTrotzBachelor m s then .weiter3 else if decide (m ≤ 30) then .masterSemester else .masterMonate) := by
  unfold Antrag.masterTrotzBachelor
  by_cases h1 : m ≤ 30 <;> by_cases h2 : s ≤ 3 <;> simp [h1, h2, bild2, bild2a, bild2b, bild2c, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]

/-- **Satz (§ 15 Abs 3):** Bild 2c führt ohne abgeschlossenes Doktorat genau dann weiter, wenn `doktoratTrotzAbschluss` das bejaht (Überschreitungen innerhalb der Grenzen oder nicht); mit Doktorat nie. -/
theorem doktorat_wie_modell (m d t : Nat) :
    auswerten { abgeschlossen := .ja, art := some 1, schonMaster := none, schonDoktorat := .nein, monate := .ofBool (decide (m ≤ 24)), semester := .ofBool (decide (d ≤ 3) && decide (t ≤ 2)) } bild2 =
      (if Antrag.doktoratTrotzAbschluss m d t then .weiter3 else if decide (m ≤ 24) then .doktSemester else .doktMonate) ∧
    auswerten { abgeschlossen := .ja, art := some 1, schonMaster := none, schonDoktorat := .ja, monate := .ja, semester := .ja } bild2 = .zweitNein ∧
    auswerten { abgeschlossen := .ja, art := some 0, schonMaster := some 1, schonDoktorat := .nein, monate := .ja, semester := .ja } bild2 = .zweitNein := by
  refine ⟨?_, rfl, rfl⟩
  unfold Antrag.doktoratTrotzAbschluss
  by_cases h1 : m ≤ 24 <;> by_cases h2 : d ≤ 3 <;> by_cases h3 : t ≤ 2 <;> simp [h1, h2, h3, bild2, bild2a, bild2b, bild2c, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]

/-- **Satz (§ 6 Z 4):** Wer vor dem 33. Geburtstag begonnen hat, kommt in Bild 3 weiter; das Modell hält die Grenze dann ebenfalls ein, und ab 33 ohne Grund der Erhöhung nicht. -/
theorem alter_wie_modell :
    (∀ n < 33, altersgrenzeEingehalten {} n none = true) ∧ altersgrenzeEingehalten {} 33 none = false ∧
    auswerten { vor33 := .ja, grund := .nein } bild3 = .weiter4 ∧ auswerten { vor33 := .nein, grund := .nein } bild3 = .zuAlt ∧
    auswerten { vor33 := .nein, grund := .ja } bild3 = .grenzeSteigt := by
  refine ⟨?_, by decide, rfl, rfl, rfl⟩
  intro n h
  simp [altersgrenzeEingehalten, grundgrenze]; omega

/-- Die Antworten in Bild 4 für Bachelor oder Diplom ohne Abschnitte, ohne Diplomstudium, mit `s` abgeschlossenen Semestern und `e` ECTS. -/
def lage4 (s e : Nat) : Lage4 :=
  { uni := .ja, diplom := .nein, art := some 0, semesterStufe := some (if s < 2 then 0 else if s < 6 then 1 else if s < 8 then 2 else 3),
    e30 := .ofBool (decide (30 ≤ e)), e90 := .ofBool (decide (90 ≤ e)), e120 := .ofBool (decide (120 ≤ e)) }

/-- **Satz (§ 20):** Für jede Semesterzahl und jede ECTS-Zahl sagt Bild 4 bei Bachelor und Diplom ohne Abschnitte dasselbe wie `studienerfolgNachgewiesen`. -/
theorem erfolg_wie_modell (s e : Nat) :
    studienerfolgNachgewiesen .bachelorOderDiplom s e =
      some (decide (auswerten (lage4 s e) bild4 = .zulassung ∨ auswerten (lage4 s e) bild4 = .erbracht)) := by
  unfold studienerfolgNachgewiesen nachweisFuer lage4
  by_cases h1 : s < 2
  · simp [h1, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  by_cases h2 : s < 6
  · by_cases he : 30 ≤ e <;> simp [h1, h2, he, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  by_cases h3 : s < 8
  · by_cases he : 90 ≤ e <;> simp [h1, h2, h3, he, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  · by_cases he : 120 ≤ e <;> simp [h1, h2, h3, he, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]

/-- Die Antworten in Bild 4 für ein Diplomstudium mit Abschnitten; `a` Semester im ersten Abschnitt. -/
def lage4a (a s e : Nat) : Lage4 :=
  { uni := .ja, diplom := .ja, ersteRechtzeitig := .ja, vorBezug := .nein, art := some 1, semesterStufe := some (if s < 2 then 0 else if s < 6 then 1 else 2),
    sechs := .ofBool (decide (6 ≤ a)), e30 := .ofBool (decide (30 ≤ e)), e90 := .ofBool (decide (90 ≤ e)) }

/-- **Satz (§ 20 Abs 1 Z 2 und 4):** Mit Abschnitten sagt Bild 4 für jede Semester- und ECTS-Zahl dasselbe wie `nachweisAbschnitt`. -/
theorem abschnitt_wie_modell (a s e : Nat) :
    (decide (auswerten (lage4a a s e) bild4 = .zulassung ∨ auswerten (lage4a a s e) bild4 = .erbracht)) =
      (match nachweisAbschnitt a s with | .zulassungGenuegt => true | .ects n => decide (n ≤ e) | .nichtModelliert => false) := by
  unfold nachweisAbschnitt lage4a
  by_cases h1 : s < 2
  · simp [h1, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  by_cases h2 : s < 6
  · have h3 : ¬ (6 ≤ s) := by omega
    by_cases he : 30 ≤ e <;> simp [h1, h2, h3, he, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  have h3 : 6 ≤ s := by omega
  by_cases ha : 6 ≤ a
  · by_cases he : 90 ≤ e <;> simp [h1, h2, h3, ha, he, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]
  · by_cases he : 30 ≤ e <;> simp [h1, h2, h3, ha, he, bild4, bild4a, bild4b, bild4c, bild4d, bild4e, bild4f, bild4g, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, Wertung.ofBool]

/-- **Satz (§ 20 Abs 2, § 15 Abs 4):** Die beiden Fragen zum Diplomstudium schließen genau das aus, was das Modell ausschließt. -/
theorem diplom_wie_modell : ∀ rechtzeitig bezogen ausnahme : Bool,
    auswerten { uni := .ja, diplom := .ja, ersteRechtzeitig := .ofBool rechtzeitig, vorBezug := .ofBool bezogen, vorAusnahme := .ofBool ausnahme } bild4b =
      (if !rechtzeitig then .diplomZuSpaet else if Antrag.vorstudiumAbschnittErlaubt bezogen ausnahme then .weiter4c else .vorstudiumNein) ∧
    diplomFristEingehalten 8 17 = true ∧ diplomFristEingehalten 8 18 = false := by
  decide

/-- **Satz (§ 17):** Bei feststehender Sachlage (Wechsel ohne Ausnahme) führt Bild 5b genau dann zu ‚Weiter‘ oder ‚Wechsel zählt nicht mehr‘, wenn `gruende` keine Gründe findet. -/
theorem wechsel_wie_modell : ∀ (dritter drei vorbei nachweis : Bool),
    let l : Lage5b := { dritter := .ofBool dritter, abDrei := .ofBool drei, wartezeitVorbei := .ofBool vorbei, nachweisAlt := .ofBool nachweis }
    let w : Wechsel := ⟨(if dritter then 2 else 0), (if drei then 3 else 2), (if vorbei then 3 else 0), 0, nachweis, false, { unabwendbaresEreignis := .nein }⟩
    (drei = false ∨ nachweis = true) → ((auswerten l bild5b = .weiter6 ∨ auswerten l bild5b = .wartezeitVorbei) ↔ gruende w = some []) := by
  decide

/-- **Satz (§ 17 Abs 2):** Bild 5a sagt ‚zählt nicht‘ genau bei den Ausnahmen Z 1, 3, 4 und 5, ein behauptetes Ereignis führt zu ‚offen‘, sonst geht es zu Bild 5b; wie `Ausnahmen.liegtVorW`. -/
theorem ausnahme_wie_modell : ∀ voll mat mst dok ereignis : Bool,
    let l : Lage5 := { gewechselt := .ja, voll := .ofBool voll, matura := .ofBool mat, master := .ofBool mst, doktorat := .ofBool dok, ereignis := .ofBool ereignis }
    let a : Ausnahmen := { gleichwertig := voll, unabwendbaresEreignis := .ofBool ereignis, nachReifepruefung := mat, master := mst, doktorat := dok }
    (auswerten l bild5 = .keinWechsel ↔ (voll || mat || mst || dok) = true) ∧
    (auswerten l bild5 = .ereignisOffen ↔ (voll || mat || mst || dok) = false ∧ ereignis = true) ∧
    (auswerten l bild5 = .weiter5b ↔ a.liegtVorW = .nein) := by
  decide

/-- **Satz (§ 39):** Die Fristen in Bild 6 sind die des Modells. -/
theorem frist_wie_modell :
    Antrag.inAntragsfrist ⟨2026, 9, 20⟩ = true ∧ Antrag.inAntragsfrist ⟨2026, 12, 15⟩ = true ∧ Antrag.inAntragsfrist ⟨2027, 2, 20⟩ = true ∧ Antrag.inAntragsfrist ⟨2027, 5, 15⟩ = true ∧
    Antrag.wirkung false = .abAntragsmonat ∧ auswerten { inFrist := .nein } bild6 = .antragSpaet ∧ auswerten { inFrist := .ja } bild6 = .antragJetzt := by
  decide

/-- **Satz (§§ 29, 48):** Die Grenze 17 677 Euro und die Zwei-Wochen-Frist der Meldung stimmen mit den Modellen. -/
theorem zuverdienst_wie_modell :
    Antrag.zuverdienstgrenze2026 12 = 17677 ∧ Meldung.meldeFrist true false false = some (.wochen 2) := by
  decide

/-- **Satz (§§ 48, 51):** Nach zwei Semestern führt Bild 7c bei feststehenden Antworten genau dann zur Rückzahlung, wenn `rueckzahlungNachVorlage` das sagt (hier Bachelor, Hälfte 15 ECTS), nach Abbruch genau dann, wenn `rueckzahlungNachAbbruch` das sagt. -/
theorem rueckzahlung_wie_modell : ∀ vorgelegt spaeter halbe : Bool,
    auswerten { erhalten := .ja, abbruch := .nein, halbe := .ofBool halbe, spaetVorgelegt := .ofBool vorgelegt, spaeter := .ofBool spaeter } bild7cg =
      (if halbe || vorgelegt then .keineRueckzahlung else if spaeter then .entfaelltWenn else .rueckzahlung) ∧
    rueckzahlungNachVorlage 30 (if halbe then 15 else 14) vorgelegt spaeter = (!halbe && !vorgelegt && !spaeter) ∧
    auswerten { erhalten := .ja, abbruch := .ja, sieben := .ofBool halbe, spaetVorgelegt := .ofBool vorgelegt, spaeter := .ofBool spaeter } bild7cg =
      (if halbe || vorgelegt then .keineRueckzahlung else if spaeter then .entfaelltWenn else .rueckzahlung) ∧
    rueckzahlungNachAbbruch (if halbe then 7 else 6) vorgelegt spaeter = (!halbe && !vorgelegt && !spaeter) := by
  decide

/-! ## Alle Ergebnisse, Form -/

/-- **Satz:** Jedes Ergebnis jedes Bildes ist durch Antworten erreichbar. -/
theorem studium_jedes_blatt :
    (([⟨.ja, none, .nein, .nein, .nein, .nein⟩, ⟨.nein, some 1, .nein, .nein, .nein, .nein⟩, ⟨.nein, some 2, .nein, .nein, .nein, .nein⟩, ⟨.nein, some 3, .nein, .nein, .nein, .nein⟩, ⟨.offen, none, .nein, .nein, .nein, .nein⟩] : List Lage1).map (auswerten · bild1a)) =
      [.weiter1b, .suedtirol, .vorbereitung, .einrichtungNein, .einrichtungOffen] ∧
    (([⟨.ja, none, .ja, .nein, .nein, .nein⟩, ⟨.ja, none, .nein, .ja, .nein, .nein⟩, ⟨.ja, none, .nein, .ja, .ja, .nein⟩, ⟨.ja, none, .nein, .ja, .offen, .nein⟩, ⟨.ja, none, .nein, .nein, .nein, .nein⟩, ⟨.ja, none, .nein, .offen, .nein, .nein⟩] : List Lage1).map (auswerten · bild1b)) =
      [.weiter2, .eweNein, .weiter2, .gleichOffen, .drittNein, .gleichFrage] ∧
    (([⟨.ja, some 0, none, .nein, .nein, .nein⟩, ⟨.ja, some 1, none, .nein, .nein, .nein⟩, ⟨.ja, some 2, none, .nein, .nein, .nein⟩, ⟨.nein, none, none, .nein, .nein, .nein⟩, ⟨.offen, none, none, .nein, .nein, .nein⟩] : List Lage2).map (auswerten · bild2a)) =
      [.weiter2b, .weiter2c, .zweitNein, .weiter3, .abschlussOffen] ∧
    (([⟨.ja, some 0, some 0, .nein, .ja, .ja⟩, ⟨.ja, some 0, some 0, .nein, .ja, .nein⟩, ⟨.ja, some 0, some 0, .nein, .nein, .nein⟩, ⟨.ja, some 0, some 1, .nein, .nein, .nein⟩, ⟨.ja, some 0, some 2, .nein, .nein, .nein⟩] : List Lage2).map (auswerten · bild2b)) =
      [.weiter3, .masterSemester, .masterMonate, .zweitNein, .abschlussOffen] ∧
    (([⟨.ja, some 1, none, .ja, .nein, .nein⟩, ⟨.ja, some 1, none, .nein, .ja, .ja⟩, ⟨.ja, some 1, none, .nein, .ja, .nein⟩, ⟨.ja, some 1, none, .nein, .nein, .nein⟩, ⟨.ja, some 1, none, .offen, .nein, .nein⟩] : List Lage2).map (auswerten · bild2c)) =
      [.zweitNein, .weiter3, .doktSemester, .doktMonate, .abschlussOffen] ∧
    (([⟨.ja, .nein⟩, ⟨.nein, .ja⟩, ⟨.nein, .nein⟩, ⟨.nein, .offen⟩] : List Lage3).map (auswerten · bild3)) =
      [.weiter4, .grenzeSteigt, .zuAlt, .alterOffen] ∧
    (([{ uni := .ja }, { uni := .nein }, { uni := .offen }] : List Lage4).map (auswerten · bild4a)) = [.weiter4b, .andereErfolg, .erfolgOffen] ∧
    (([{ uni := .ja, diplom := .nein }, { uni := .ja, diplom := .ja, ersteRechtzeitig := .nein }, { uni := .ja, diplom := .ja, ersteRechtzeitig := .ja, vorBezug := .ja, vorAusnahme := .nein }] : List Lage4).map (auswerten · bild4b)) =
      [.weiter4c, .diplomZuSpaet, .vorstudiumNein] ∧
    (([{ uni := .ja, art := some 0 }, { uni := .ja, art := some 1 }, { uni := .ja, art := some 2 }, { uni := .ja, art := some 3 }, { uni := .ja }] : List Lage4).map (auswerten · bild4c)) =
      [.weiter4d, .weiter4e, .weiter4f, .weiter4g, .erfolgOffen] ∧
    (([{ uni := .ja, semesterStufe := some 0 }, { uni := .ja, semesterStufe := some 1, e30 := .ja }, { uni := .ja, semesterStufe := some 1, e30 := .nein }, { uni := .ja }] : List Lage4).map (auswerten · bild4d)) =
      [.zulassung, .erbracht, .ectsNein, .erfolgOffen] ∧
    (([{ uni := .ja, semesterStufe := some 0 }, { uni := .ja, semesterStufe := some 2, sechs := .ja, e90 := .ja }, { uni := .ja, semesterStufe := some 2, sechs := .nein, e30 := .nein }] : List Lage4).map (auswerten · bild4e)) =
      [.zulassung, .erbracht, .ectsNein] ∧
    (([{ uni := .ja, masterStufe := some 0 }, { uni := .ja, masterStufe := some 1, e20 := .ja }, { uni := .ja, masterStufe := some 2 }, { uni := .ja }] : List Lage4).map (auswerten · bild4f)) =
      [.zulassung, .erbracht, .kombiSpaet, .erfolgOffen] ∧
    (([{ uni := .ja, semesterStufe := some 1, e12 := .nein }, { uni := .ja, semesterStufe := some 2 }] : List Lage4).map (auswerten · bild4g)) = [.ectsNein, .doktoratSpaet] ∧
    (([⟨.ja, .ja, .nein⟩, ⟨.ja, .nein, .ja⟩, ⟨.ja, .nein, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.offen, .nein, .nein⟩] : List Lage4h).map (auswerten · bild4h)) =
      [.verlaengern, .belastung, .dauerKeine, .weiter5, .dauerOffen] ∧
    (([⟨.ja, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .offen, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩] : List Lage5).map (auswerten · bild5a)) =
      [.keinWechsel, .weiter5a2, .wechselOffen, .weiter6] ∧
    (([⟨.ja, .nein, .nein, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩] : List Lage5).map (auswerten · bild5a2)) =
      [.keinWechsel, .ereignisOffen, .weiter5b] ∧
    (([⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .ja, .ja, .nein⟩, ⟨.nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .offen⟩, ⟨.nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein⟩] : List Lage5b).map (auswerten · bild5b)) =
      [.zuOft, .wartezeitVorbei, .sperre, .wechselOffen, .weiter6, .erfolgAlt] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage6).map (auswerten · bild6)) = [.antragJetzt, .antragSpaet, .antragOffen] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage7).map (auswerten · bild7)) = [.rueckforderung, .zuverdienstOk, .zuverdienstOffen] ∧
    (([⟨.ja⟩, ⟨.nein⟩, ⟨.offen⟩] : List Lage7b).map (auswerten · bild7b)) = [.melden, .weiter7c, .meldenOffen] ∧
    (([{ erhalten := .nein }, { erhalten := .ja, abbruch := .ja }, { erhalten := .ja, abbruch := .nein }, { erhalten := .offen }] : List Lage7c).map (auswerten · bild7c)) =
      [.keineRueckzahlung, .weiter7d, .weiter7e, .rueckOffen] ∧
    (([{ erhalten := .ja, sieben := .nein }, { erhalten := .ja, sieben := .ja }] : List Lage7c).map (auswerten · bild7d)) = [.weiter7f, .keineRueckzahlung] ∧
    (([{ erhalten := .ja, halbe := .nein }, { erhalten := .ja, halbe := .ja }] : List Lage7c).map (auswerten · bild7e)) = [.weiter7f, .keineRueckzahlung] ∧
    (([{ erhalten := .ja, spaetVorgelegt := .ja }, { erhalten := .ja, spaetVorgelegt := .nein, spaeter := .ja }, { erhalten := .ja, spaetVorgelegt := .nein, spaeter := .nein }, { erhalten := .ja, spaetVorgelegt := .offen }] : List Lage7c).map (auswerten · bild7f)) =
      [.keineRueckzahlung, .entfaelltWenn, .rueckzahlung, .rueckOffen] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘, zu dem eine Antwort führt, steht in einem Bild. -/
theorem studium_offen_sichtbar : offeneGezeichnet Blatt.kasten [bild1a] = true ∧ offeneGezeichnet Blatt.kasten [bild1b] = true ∧ offeneGezeichnet Blatt.kasten [bild2a] = true ∧ offeneGezeichnet Blatt.kasten [bild2b] = true ∧ offeneGezeichnet Blatt.kasten [bild2c] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true ∧ offeneGezeichnet Blatt.kasten [bild4a] = true ∧ offeneGezeichnet Blatt.kasten [bild4b] = true ∧ offeneGezeichnet Blatt.kasten [bild4c] = true ∧ offeneGezeichnet Blatt.kasten [bild4d] = true ∧ offeneGezeichnet Blatt.kasten [bild4e] = true ∧ offeneGezeichnet Blatt.kasten [bild4f] = true ∧ offeneGezeichnet Blatt.kasten [bild4g] = true ∧ offeneGezeichnet Blatt.kasten [bild4h] = true ∧ offeneGezeichnet Blatt.kasten [bild5a] = true ∧ offeneGezeichnet Blatt.kasten [bild5a2] = true ∧ offeneGezeichnet Blatt.kasten [bild5bb] = true ∧ offeneGezeichnet Blatt.kasten [bild5c] = true ∧ offeneGezeichnet Blatt.kasten [bild5d] = true ∧ offeneGezeichnet Blatt.kasten [bild6] = true ∧ offeneGezeichnet Blatt.kasten [bild7] = true ∧ offeneGezeichnet Blatt.kasten [bild7b] = true ∧ offeneGezeichnet Blatt.kasten [bild7c] = true ∧ offeneGezeichnet Blatt.kasten [bild7d] = true ∧ offeneGezeichnet Blatt.kasten [bild7e] = true ∧ offeneGezeichnet Blatt.kasten [bild7f] = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem studium_verlinkt : [diagramm1, diagramm1b, diagramm2, diagramm2b, diagramm2c, diagramm3, diagramm4, diagramm4b, diagramm4c, diagramm4d, diagramm4e, diagramm4f, diagramm4g, diagramm4h, diagramm5, diagramm5a2, diagramm5b, diagramm5c, diagramm5d, diagramm6, diagramm7, diagramm7b, diagramm7c, diagramm7d, diagramm7e, diagramm7f].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Alle Bilder sind wohlgeformt. -/
theorem studium_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm1b.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm2b.Wohlgeformt ∧ diagramm2c.Wohlgeformt ∧ diagramm3.Wohlgeformt ∧ diagramm4.Wohlgeformt ∧ diagramm4b.Wohlgeformt ∧ diagramm4c.Wohlgeformt ∧ diagramm4d.Wohlgeformt ∧ diagramm4e.Wohlgeformt ∧ diagramm4f.Wohlgeformt ∧ diagramm4g.Wohlgeformt ∧ diagramm4h.Wohlgeformt ∧ diagramm5.Wohlgeformt ∧ diagramm5a2.Wohlgeformt ∧ diagramm5b.Wohlgeformt ∧ diagramm5c.Wohlgeformt ∧ diagramm5d.Wohlgeformt ∧ diagramm6.Wohlgeformt ∧ diagramm7.Wohlgeformt ∧ diagramm7b.Wohlgeformt ∧ diagramm7c.Wohlgeformt ∧ diagramm7d.Wohlgeformt ∧ diagramm7e.Wohlgeformt ∧ diagramm7f.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem studium_anfang : [diagramm1, diagramm1b, diagramm2, diagramm2b, diagramm2c, diagramm3, diagramm4, diagramm4b, diagramm4c, diagramm4d, diagramm4e, diagramm4f, diagramm4g, diagramm4h, diagramm5, diagramm5a2, diagramm5b, diagramm5c, diagramm5d, diagramm6, diagramm7, diagramm7b, diagramm7c, diagramm7d, diagramm7e, diagramm7f].map (fun d => (d.knoten.filter (fun x => decide (x.art = .anfang))).map (·.id)) =
    [["einr"], ["oest"], ["abschl"], ["schonM"], ["schonD"], ["vor33"], ["uni"], ["dip"], ["art"], ["sem"], ["semA"], ["semM4"], ["semD"], ["dauer"], ["gew"], ["mst"], ["oft"], ["warte"], ["alt"], ["frist"], ["zuv"], ["meld"], ["rueck"], ["sieben"], ["halb"], ["vorl"]] := by
  decide +kernel

end AustrianLawLean.StudFG.DiagrammStudienbeihilfe
