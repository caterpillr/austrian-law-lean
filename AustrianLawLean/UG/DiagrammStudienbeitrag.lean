import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UG.Studienbeitrag

/-!
# Entscheidungsbaum ‚Muss ich Studienbeitrag zahlen?‘

Bilder: (1a, 1b) Welches Studium, (2a) Beurlaubung, (2b) Staatsangehörigkeit und Aufenthaltstitel, (3) Studienzeit, (4) Erlass für EU, EWR und Gleichgestellte, (5) Erlass mit Aufenthaltsbewilligung „Student“, (6) außerordentliche Studierende,
(7) Zahlen und Fortsetzung melden, (8) Geld zurück.
Der Baum gilt für öffentliche Universitäten nach dem UG. Fachhochschulen, Pädagogische Hochschulen und Privatuniversitäten haben eigene Regeln.

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), gelesen am 30. Dezember 2026: § 61 (`NOR40232349`), § 62 (`NOR40269710`), § 67 (`NOR40232360`), § 68 (`NOR40261569`), § 91 (`NOR40269698`), § 92 (`NOR40269699`).
Zum 1. Jänner 2027 und zum 1. September 2027 sind die § 62, 91 und 92 unverändert.

Fassung: RIS, Studienbeitragsverordnung (Gesetzesnummer `20010724`), gelesen am 30. Dezember 2026: § 2 (`NOR40246753`), § 3 (`NOR40246754`), § 4 (`NOR40246755`), § 4b (`NOR40281338`).

Fassung: RIS, Hochschülerinnen- und Hochschülerschaftsgesetz 2014 (Gesetzesnummer `20008892`), gelesen am 30. Dezember 2026: § 1 (`NOR40256615`), § 2 (`NOR40231946`), § 38 (`NOR40256629`).

## Rechtsprechung

Keine eigene. Siehe `UG/Studienbeitrag.lean`.

## Befunde

* **Befund:** Der ÖH-Beitrag ist auch dann zu zahlen, wenn kein Studienbeitrag anfällt; außerordentliche Studierende an einer Universität in der EU sind ordentliche Mitglieder der ÖH (§ 1 Abs 3 HSG 2014).
* **Befund:** Wer nicht bezahlt, hat die Fortsetzung nicht gemeldet, und die Zulassung erlischt (§ 62 Abs 2, § 68 Abs 1 Z 2 UG).
* **Befund:** Bei einem Wechsel der Universität zählen die Semester an der früheren nicht mit (§ 3 Abs 4 Studienbeitragsverordnung).

## Zweifel

* Ob bei mehreren Studien schon die Überschreitung in einem genügt, ist nicht entschieden. Der Wortlaut des § 91 Abs 1 („eines … Studiums“) spricht dafür.
* Für das Sommersemester 2027 ist für Studierende aus der Ukraine noch nichts geregelt.
* Ob ein Visum allein eine Aufenthaltsberechtigung ist, die wie ein anderer Titel wirkt, ist offen; der Baum führt dann zur offenen Antwort.
* Für die Rückzahlung eines trotz Beurlaubung ab Semesterbeginn gezahlten Beitrags nennt die Verordnung keine eigene Frist; der Kasten nennt vorsichtshalber die Frist der Rückerstattung (Auslegung).

## Nicht modelliert

* Die Zählung der Semester im Einzelfall, die Liste der ärmsten Länder, die Personengruppenverordnung (§ 1, `NOR40213436`) über die in der Frage genannten Gruppen hinaus, die Rückerstattung bei einer Vereinbarung über die Studienleistung (§ 92 Abs 5a), die Befreiung nach § 92 Abs 6, die Nachzahlung nach § 92 Abs 3, die doppelte Zahlung bei falschen Angaben (§ 92 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Studienbeitrag (UG) als Entscheidungsbaum | `beitrag_wie_modell`, `meldung_wie_modell`, `fristen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.UG.DiagrammStudienbeitrag

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open UG.Studienbeitrag

def linkM (n : Lean.Name) : String := docs `AustrianLawLean.UG.Studienbeitrag (`AustrianLawLean.UG.Studienbeitrag ++ n)
def linkS : String := docs `AustrianLawLean.UG.Studium `AustrianLawLean.UG.Studium.nachfristEnde
def linkG : String := docs `AustrianLawLean.UG.DiagrammStudienbeitrag `AustrianLawLean.UG.DiagrammStudienbeitrag.Lage

/-- Die Ergebnisse aller Bilder. -/
inductive Blatt where
  | weiter1b | weiter2 | weiter2b | weiter3 | weiter4 | weiter5 | weiter6
  | nichtUni | lehrgang | artOffen
  | beurlaubt | beurlaubtOffen | gruppeOffen
  | keinBeitrag | zeitOffen
  | erlass | erlassOffen
  | zahlen | zahlenDritt
  | gemeldet | sofortZahlen | erloschen | fristOffen
  | rueck | rueckUrlaubVorab | rueckBeurlaubt | keineRueck | rueckOffen
  deriving DecidableEq, Repr

structure Lage where
  uni : Wertung := .offen
  ordentlich : Wertung := .offen
  einzeln : Wertung := .offen
  beurlaubt : Wertung := .offen
  gleich : Wertung := .offen
  /-- Aufenthaltstitel: 0 Aufenthaltsbewilligung „Student“, 1 anderer Titel, 2 keiner (nur Visum oder Ähnliches). -/
  student : Option Nat := none
  /-- Überschreitung: 0 ja, 1 nur in manchen von mehreren Studien, 2 nein. -/
  ueber : Option Nat := none
  beihilfe : Wertung := .offen
  ausland : Wertung := .offen
  sonst : Wertung := .offen
  ukraine : Wertung := .offen
  gehindert : Wertung := .offen
  behinderung : Wertung := .offen
  rektorat : Wertung := .offen
  bezahlt : Wertung := .offen
  nochZeit : Wertung := .offen
  zuviel : Wertung := .offen
  /-- Beurlaubt und trotzdem bezahlt: 0 ab Semesterbeginn, 1 unerwartet während des Semesters, 2 weder noch. -/
  urlaubArt : Option Nat := none

/-- Ersetzt Blätter eines Baums durch ganze Teilbäume. -/
def einsetzen {L : Type} (b : Baum L Blatt) (s : Blatt → Option (Baum L Blatt)) : Baum L Blatt :=
  match b with
  | .blatt x => (s x).getD (.blatt x)
  | .frage f ast => .frage f fun i => einsetzen (ast i) s

/-- Frage mit der Zahl als Antwort; die letzte Antwort gilt für alle größeren Zahlen. -/
def anzahlFrage {L : Type} (id text : String) (labels : List String) (wert : L → Option Nat) (nor url : String) : Frage L :=
  { id, text, nor, url, zahl := labels.length + 1
    antwort := fun i => labels.getD i.val "unklar"
    wert := fun l => ⟨match wert l with | some n => min n (labels.length - 1) | none => labels.length, by
      split <;> omega⟩
    sichtbar := fun _ => true }

/-! ## Die Bilder -/

/-- Bild 1a: Universität und ordentliches Studium. -/
def bild1 : Baum Lage Blatt :=
  .fragen3 "uni" "Studieren Sie an einer\nöffentlichen Universität\n(nicht FH, PH oder\nPrivatuniversität)?" Lage.uni "NOR40269698" (linkM `studienbeitrag)
    (.fragen3 "ord" "Ordentliches Studium\n(Bachelor, Master, Diplom,\nDoktorat, Erweiterung)?" Lage.ordentlich "NOR40269698" (linkM `Gruppe)
      (.blatt .weiter2) (.blatt .weiter1b) (.blatt .artOffen))
    (.blatt .nichtUni)
    (.blatt .artOffen)

/-- Bild 1b: Außerordentliches Studium. -/
def bild1b : Baum Lage Blatt :=
  .fragen3 "einz" "Außerordentlich, nur für\neinzelne Lehrveranstaltungen?" Lage.einzeln "NOR40269698" (linkM `Gruppe)
    (.blatt .weiter6) (.blatt .lehrgang) (.blatt .artOffen)

/-- Bild 2a: Beurlaubung. -/
def bild2a : Baum Lage Blatt :=
  .fragen3 "url" "Sind Sie in diesem\nSemester beurlaubt?" Lage.beurlaubt "NOR40269699" (linkM `studienbeitrag)
    (.blatt .beurlaubt) (.blatt .weiter2b) (.blatt .beurlaubtOffen)

/-- Bild 2b: Staatsangehörigkeit und Aufenthaltstitel. -/
def bild2b : Baum Lage Blatt :=
  .fragen3 "gleich" "EU oder EWR? Oder gleichgestellt:\nVertrag, Asyl (auch laufendes\nVerfahren) oder subsidiärer\nSchutz, 5 Jahre Hauptwohnsitz hier\nvor der ersten Zulassung (Sie oder\nUnterhaltspflichtige), österr.\nAuslandsschule, Südtiroler Matura,\nStipendium, Diplomat, Journalist?" Lage.gleich "NOR40269698" (linkM `Gruppe)
    (.blatt .weiter3)
    (.frage (anzahlFrage "stud" "Welchen Aufenthaltstitel\nhaben Sie?"
      ["Aufenthaltsbewilligung Student", "anderer Titel", "keiner, nur Visum o. ä."] Lage.student "NOR40269698" (linkM `Gruppe)) fun i =>
      match i.val with
        | 0 => .blatt .weiter5 | 1 => .blatt .weiter3 | 2 => .blatt .gruppeOffen | _ => .blatt .gruppeOffen)
    (.blatt .gruppeOffen)

/-- Bild 3: Studienzeit. -/
def bild3 : Baum Lage Blatt :=
  .frage (anzahlFrage "zeit" "Mehr als zwei Semester über\nder Studienzeit? (Bachelor\nmit 6 Semestern: ab dem 9.,\nDiplom: je Abschnitt)"
      ["ja", "nur in manchen Studien", "nein"] Lage.ueber "NOR40269698" (linkM `ueberschritten)) fun i =>
    match i.val with
      | 0 => .blatt .weiter4 | 1 => .blatt .zeitOffen | 2 => .blatt .keinBeitrag | _ => .blatt .zeitOffen

/-- Eine Frage nach einem Erlassgrund: Ja führt zum Erlass, Nein zur nächsten Frage, Weiß nicht zu ‚offen‘. -/
def grund (id text : String) (wert : Lage → Wertung) (nor url : String) (weiter : Baum Lage Blatt) : Baum Lage Blatt :=
  .fragen3 id text wert nor url (.blatt .erlass) weiter (.blatt .erlassOffen)

def fragBeihilfe (w : Baum Lage Blatt) : Baum Lage Blatt :=
  grund "beih" "Studienbeihilfe im letzten\noder in diesem Semester?" Lage.beihilfe "NOR40269699" (linkM `hatErlassgrund) w

def fragAusland (w : Baum Lage Blatt) : Baum Lage Blatt :=
  grund "ausl" "In diesem Semester im\nAusland: Austauschprogramm\noder Pflicht laut\nStudienplan?" Lage.ausland "NOR40269699" (linkM `Erlass) w

def fragSonst (w : Baum Lage Blatt) : Baum Lage Blatt :=
  grund "sonst" "Aus einem der ärmsten\nLänder (Liste), oder zuletzt\nan einer Partneruni mit\ngegenseitigem Erlass?" Lage.sonst "NOR40269699" (linkM `Erlass) w

def fragUkraine (w : Baum Lage Blatt) : Baum Lage Blatt :=
  grund "ukr" "Ukrainische\nStaatsbürgerschaft, im\nWintersemester 2026/27?" Lage.ukraine "NOR40281338" (linkM `Erlass) w

/-- Bild 4: Erlass für EU, EWR und Gleichgestellte über der Studienzeit. -/
def bild4 : Baum Lage Blatt :=
  fragBeihilfe <|
  grund "krank" "Über 2 Monate gehindert:\nKrankheit, Schwangerschaft,\nKind bis zum 7. Geburtstag\noder späterem Schuleintritt\noder ähnliche Betreuung?" Lage.gehindert "NOR40269699" (linkM `hatErlassgrund) <|
  grund "beh" "Behinderung von mindestens\n50 Prozent festgestellt?" Lage.behinderung "NOR40269699" (linkM `hatErlassgrund) <|
  fragAusland <| fragSonst <| fragUkraine <| .blatt .zahlen

/-- Bild 5: Erlass mit Aufenthaltsbewilligung „Student“. -/
def bild5 : Baum Lage Blatt :=
  fragBeihilfe <| fragAusland <| fragSonst <| fragUkraine <| .blatt .zahlenDritt

/-- Bild 6: Außerordentliche Studierende. -/
def bild6 : Baum Lage Blatt :=
  grund "rekt" "Hat das Rektorat für Sie\neinen Erlassgrund\nfestgelegt, der zutrifft?" Lage.rektorat "NOR40269699" (linkM `studienbeitrag) <|
  fragUkraine <| .blatt .zahlen

/-- Bild 7: Zahlen und Fortsetzung melden. -/
def bild7 : Baum Lage Blatt :=
  .fragen3 "bez" "Sind alle Beiträge schon\nbei der Universität\neingelangt?" Lage.bezahlt "NOR40269710" (linkM `meldungWirksam)
    (.blatt .gemeldet)
    (.fragen3 "noch" "Ist der 31. Oktober (Winter)\noder der 31. März (Sommer)\nnoch nicht vorbei?" Lage.nochZeit "NOR40269710" linkS
      (.blatt .sofortZahlen) (.blatt .erloschen) (.blatt .fristOffen))
    (.blatt .fristOffen)

/-- Bild 8: Geld zurück. -/
def bild8 : Baum Lage Blatt :=
  .fragen3 "zuv" "Studienbeitrag gezahlt,\nobwohl ein Erlassgrund\nbestand?" Lage.zuviel "NOR40246755" (linkM `rueckerstattungAntragBis)
    (.blatt .rueck)
    (.frage (anzahlFrage "spaet" "Beurlaubt und trotzdem\nbezahlt? Unerwartet im\nSemester zählt nur bis\n30. November (Winter) oder\n30. April (Sommer) und für\nmehr als das halbe Semester."
      ["ab Semesterbeginn", "unerwartet im Semester", "weder noch"] Lage.urlaubArt "NOR40269699" (linkM `studienbeitrag)) fun i =>
      match i.val with
        | 0 => .blatt .rueckUrlaubVorab | 1 => .blatt .rueckBeurlaubt | 2 => .blatt .keineRueck | _ => .blatt .rueckOffen)
    (.blatt .rueckOffen)

/-- Das ganze Verfahren bis zum Ergebnis über den Studienbeitrag. -/
def ganz : Baum Lage Blatt :=
  einsetzen bild1 fun
    | .weiter1b => some (einsetzen bild1b fun | .weiter6 => some bild6 | _ => none)
    | .weiter2 => some (einsetzen bild2a fun
        | .weiter2b => some (einsetzen bild2b fun
            | .weiter3 => some (einsetzen bild3 fun | .weiter4 => some bild4 | _ => none)
            | .weiter5 => some bild5
            | _ => none)
        | _ => none)
    | _ => none

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

private def tag (t : UG.Studium.Tag) : String :=
  if t.monat = 2 then "Ende Februar" else if t.monat = 9 then "30. September" else s!"{t.tag}.{t.monat}."

def Blatt.kasten : Blatt → Kasten
  | .weiter1b => k "k-weiter1b" "Weiter mit Bild 1b." "NOR40269698" (linkM `Gruppe)
  | .weiter2b => k "k-weiter2b" "Weiter mit Bild 2b." "NOR40269698" (linkM `Gruppe)
  | .weiter2 => k "k-weiter2" "Weiter mit Bild 2a." "NOR40269698" (linkM `Gruppe)
  | .weiter3 => k "k-weiter3" "Weiter mit Bild 3." "NOR40269698" (linkM `ueberschritten)
  | .weiter4 => k "k-weiter4" "Weiter mit Bild 4." "NOR40269699" (linkM `hatErlassgrund)
  | .weiter5 => k "k-weiter5" "Weiter mit Bild 5." "NOR40269699" (linkM `hatErlassgrund)
  | .weiter6 => k "k-weiter6" "Weiter mit Bild 6." "NOR40269698" (linkM `Gruppe)
  | .nichtUni => k "k-nicht-uni" "Nicht in diesem Baum: FH,\nPH und Privatuniversität\nhaben eigene Regeln.\nFragen Sie dort." "NOR40269698" (linkM `studienbeitrag)
  | .lehrgang => k "k-lehrgang" "Nicht in diesem Baum: Für\nUniversitätslehrgänge und\nandere Lehrgänge gilt ein\neigener Beitrag. Fragen Sie\ndie Universität." "NOR40269698" (linkM `Gruppe)
  | .artOffen => k "k-art-offen" "Offen: Fragen Sie die\nStudienabteilung, wie Sie\nzugelassen sind. Zahlen Sie,\nwas vorgeschrieben ist." "NOR40269698" (linkM `Gruppe)
  | .beurlaubt => k "k-url" "Kein Studienbeitrag. Den\nÖH-Beitrag müssen Sie\ntrotzdem zahlen (26,20 Euro\nim Studienjahr 2026/27).\nSchon bezahlt: Bild 8." "NOR40269699" (linkM `studienbeitrag)
  | .beurlaubtOffen => k "k-url-offen" "Offen: Sehen Sie im Bescheid\nnach. Bis dahin zahlen Sie\ndie Beiträge, sonst erlischt\ndie Zulassung." "NOR40269699" (linkM `studienbeitrag)
  | .gruppeOffen => k "k-gruppe-offen" "Offen: Fragen Sie die\nStudienabteilung. Zahlen Sie\nbis zur Frist, sonst erlischt\ndie Zulassung. Zu viel\nGezahltes: Bild 8." "NOR40269698" (linkM `Gruppe)
  | .keinBeitrag => k "k-kein" "Kein Studienbeitrag. Den\nÖH-Beitrag zahlen Sie trotzdem\n(26,20 Euro, 2026/27).\nWeiter mit Bild 7." "NOR40269698" (linkM `ueberschritten)
  | .zeitOffen => k "k-zeit-offen" "Offen: Fragen Sie die\nStudienabteilung nach Ihrer\nSemesterzahl, bei mehreren\nStudien auch, ob eines\nschon genügt. Zahlen Sie bis\nzur Frist, was die Uni\nvorschreibt." "NOR40269698" (linkM `ueberschritten)
  | .erlass => k "k-erlass" s!"Erlass beantragen, bis\n{tag (erlassAntragBis .winter)} (Winter) oder\n{tag (erlassAntragBis .sommer)} (Sommer), wenn die\nUni nichts anderes sagt, an\njeder Uni getrennt. Nachweise\nzu spät: zahlen, dann\nzurückholen (Bild 8). Den\nÖH-Beitrag zahlen Sie.\nWeiter mit Bild 7." "NOR40246755" (linkM `erlassAntragBis)
  | .erlassOffen => k "k-erlass-offen" "Offen: Beantragen Sie den\nErlass mit Nachweisen, an\njeder Uni getrennt. Ist er\nnicht rechtzeitig bewilligt,\nzahlen Sie und holen den\nBeitrag zurück (Bild 8).\nWeiter mit Bild 7." "NOR40269699" (linkM `hatErlassgrund)
  | .zahlen => k "k-zahlen" "Zahlen: 363,36 Euro je\nSemester, im Voraus, dazu\nden ÖH-Beitrag (26,20 Euro,\n2026/27). Ukraine: Für\nSommer 2027 gibt es noch\nkeine Regel. Vorher prüfen,\nsonst Rückerstattung\nversuchen. Weiter mit Bild 7." "NOR40269698" (linkM `beitragStandardCent)
  | .zahlenDritt => k "k-zahlen-dritt" "Zahlen: 726,72 Euro je\nSemester, im Voraus, dazu\nden ÖH-Beitrag (26,20 Euro,\n2026/27). Ukraine: Für\nSommer 2027 gibt es noch\nkeine Regel. Vorher prüfen,\nsonst Rückerstattung\nversuchen. Weiter mit Bild 7." "NOR40269698" (linkM `beitragDrittstaatCent)
  | .gemeldet => k "k-gemeldet" "Gemeldet, wenn die Frist\neingehalten ist. Prüfen Sie\ndie Studienbestätigung." "NOR40269710" (linkM `meldungWirksam)
  | .sofortZahlen => k "k-sofort" "Sofort zahlen. Das Geld muss\nrechtzeitig ankommen. Fragen\nSie die Universität: Ihre\nFrist kann früher enden." "NOR40269710" (linkM `meldungWirksam)
  | .erloschen => k "k-erloschen" "Die Zulassung erlischt ohne\nMeldung. Sie können sich neu\nzulassen lassen. Fragen Sie\ndie Studienabteilung." "NOR40261569" (linkM `meldungWirksam)
  | .fristOffen => k "k-frist-offen" "Offen: Fragen Sie heute die\nStudienabteilung und zahlen\nSie sofort." "NOR40269710" (linkM `meldungWirksam)
  | .rueck => k "k-rueck" s!"Rückerstattung beantragen, wo\nSie bezahlt haben: bis\n{tag (rueckerstattungAntragBis .winter)} (Winter) oder\n{tag (rueckerstattungAntragBis .sommer)} (Sommer)." "NOR40246755" (linkM `rueckerstattungAntragBis)
  | .rueckUrlaubVorab => k "k-rueck-vorab" s!"Sie schulden keinen\nStudienbeitrag. Verlangen Sie\nihn bei der Uni zurück,\nvorsichtshalber bis\n{tag (rueckerstattungAntragBis .winter)} (Winter) oder\n{tag (rueckerstattungAntragBis .sommer)} (Sommer)." "NOR40269699" (linkM `rueckerstattungAntragBis)
  | .rueckBeurlaubt => k "k-rueck-url" s!"Rückerstattung auf Antrag, bis\n{tag (rueckerstattungAntragBis .winter)} (Winter) oder\n{tag (rueckerstattungAntragBis .sommer)} (Sommer)." "NOR40246755" (linkM `rueckerstattungAntragBis)
  | .keineRueck => k "k-rueck-nein" "Keine Rückerstattung aus\ndiesen Gründen. Eine\nVereinbarung über die\nStudienleistung kann sie\nvorsehen. Fragen Sie die\nUni." "NOR40269699" (linkM `rueckerstattungAntragBis)
  | .rueckOffen => k "k-rueck-offen" "Offen: Stellen Sie den\nAntrag auf\nRückerstattung innerhalb\nder Frist." "NOR40246755" (linkM `rueckerstattungAntragBis)

def diagramm1 : Diagramm := zeichnen "Bild 1a: Welches Studium?" Blatt.kasten bild1
def diagramm1b : Diagramm := zeichnen "Bild 1b: Außerordentlich" Blatt.kasten bild1b
def diagramm2a : Diagramm := zeichnen "Bild 2a: Beurlaubt?" Blatt.kasten bild2a
def diagramm2 : Diagramm := zeichnen "Bild 2b: Staatsangehörigkeit" Blatt.kasten bild2b
def diagramm3 : Diagramm := zeichnen "Bild 3: Studienzeit" Blatt.kasten bild3
def diagramm4 : Diagramm := zeichnen "Bild 4: Erlass (EU, EWR, gleichgestellt)" Blatt.kasten bild4
def diagramm5 : Diagramm := zeichnen "Bild 5: Erlass mit Bewilligung „Student“" Blatt.kasten bild5
def diagramm6 : Diagramm := zeichnen "Bild 6: Außerordentlich" Blatt.kasten bild6
def diagramm7 : Diagramm := zeichnen "Bild 7: Zahlen und melden" Blatt.kasten bild7
def diagramm8 : Diagramm := zeichnen "Bild 8: Geld zurück" Blatt.kasten bild8

/-! ## Vergleich mit dem Modell -/

/-- Was das Ergebnis des Baums nach dem Modell bedeutet. -/
def klasse : Blatt → Option Ergebnis
  | .keinBeitrag => some .keineBeitragspflicht
  | .beurlaubt => some .keineBeitragspflicht
  | .erlass => some .erlassAufAntrag
  | .zahlen => some (.zuZahlen beitragStandardCent)
  | .zahlenDritt => some (.zuZahlen beitragDrittstaatCent)
  | _ => none

/-- **Satz (§§ 91, 92):** Bei feststehenden Antworten liefert der Baum genau das Ergebnis von `studienbeitrag`: für ordentliche Studierende (Bachelor mit sechs Semestern, im achten oder neunten Semester). -/
theorem beitrag_wie_modell : ∀ (url gleich stud ueber beih ausl sonst ukr krank beh : Bool),
    let l : Lage := { uni := .ja, ordentlich := .ja, beurlaubt := .ofBool url, gleich := .ofBool gleich, student := some (if stud then 0 else 1), ueber := some (if ueber then 0 else 2), beihilfe := .ofBool beih, ausland := .ofBool ausl, sonst := .ofBool sonst, ukraine := .ofBool ukr, gehindert := .ofBool krank, behinderung := .ofBool beh }
    let g : Studienbeitrag.Gruppe := if gleich || !stud then .euEwrGleichgestellt else .drittstaatStudierende
    let e : Erlass := { Erlass.keine with mobilitaet := ausl, gehindert := krank, behinderung50 := beh, beihilfe := beih, ldc := sonst, ukraine := ukr }
    klasse (auswerten l ganz) = some (studienbeitrag g 6 (if ueber then 9 else 8) url e) := by
  decide +kernel

/-- **Satz (§ 92 Abs 1, 2a):** Außerordentliche Studierende bekommen den Erlass nur aus einem Grund des Rektorats oder als Ukrainerin oder Ukrainer. -/
theorem ausserordentlich_wie_modell : ∀ (rekt ukr beih : Bool),
    let l : Lage := { uni := .ja, ordentlich := .nein, einzeln := .ja, rektorat := .ofBool rekt, ukraine := .ofBool ukr, beihilfe := .ofBool beih }
    klasse (auswerten l ganz) = some (studienbeitrag .ausserordentlichEinzelne 0 1 false { Erlass.keine with rektoratsgrund := rekt, ukraine := ukr, beihilfe := beih }) := by
  decide

/-- **Satz (§ 62 Abs 2):** Bild 7 sagt ‚gemeldet‘ nur, wenn die Beiträge eingelangt sind, und dann ist die Meldung im Modell wirksam. -/
theorem meldung_wie_modell :
    auswerten { bezahlt := .ja } bild7 = .gemeldet ∧ meldungWirksam (.zuZahlen 36336) false true true (HSG.Beitrag.pflicht 2620 false) = true ∧
    auswerten { bezahlt := .nein, nochZeit := .nein } bild7 = .erloschen ∧ meldungWirksam (.zuZahlen 36336) false false false (HSG.Beitrag.pflicht 2620 false) = false ∧
    auswerten { bezahlt := .nein, nochZeit := .ja } bild7 = .sofortZahlen := by
  decide

/-- **Satz:** Die Fristen in den Kästen sind die des Modells. -/
theorem fristen_wie_modell :
    erlassAntragBis .winter = ⟨9, 30⟩ ∧ erlassAntragBis .sommer = ⟨2, 28⟩ ∧ rueckerstattungAntragBis .winter = ⟨2, 28⟩ ∧ rueckerstattungAntragBis .sommer = ⟨9, 30⟩ ∧
    UG.Studium.nachfristEnde .winter = ⟨10, 31⟩ ∧ UG.Studium.nachfristEnde .sommer = ⟨3, 31⟩ := by
  decide

/-! ## Alle Ergebnisse, Form -/

/-- **Satz:** Jedes Ergebnis ist durch Antworten erreichbar. -/
theorem beitrag_jedes_blatt :
    (([{ uni := .nein }, { uni := .offen }, { uni := .ja, ordentlich := .nein, einzeln := .nein }, { uni := .ja, ordentlich := .offen },
       { uni := .ja, ordentlich := .ja }] : List Lage).map (auswerten · bild1)) =
      [.nichtUni, .artOffen, .weiter1b, .artOffen, .weiter2] ∧
    (([{ einzeln := .ja }, { einzeln := .nein }, { einzeln := .offen }] : List Lage).map (auswerten · bild1b)) = [.weiter6, .lehrgang, .artOffen] ∧
    (([{ beurlaubt := .ja }, { beurlaubt := .nein }, { beurlaubt := .offen }] : List Lage).map (auswerten · bild2a)) = [.beurlaubt, .weiter2b, .beurlaubtOffen] ∧
    (([{ gleich := .ja }, { gleich := .nein, student := some 0 }, { gleich := .nein, student := some 1 }, { gleich := .nein, student := some 2 }, { gleich := .offen }] : List Lage).map (auswerten · bild2b)) = [.weiter3, .weiter5, .weiter3, .gruppeOffen, .gruppeOffen] ∧
    (([{ ueber := some 0 }, { ueber := some 1 }, { ueber := some 2 }, {}] : List Lage).map (auswerten · bild3)) = [.weiter4, .zeitOffen, .keinBeitrag, .zeitOffen] ∧
    (([{ beihilfe := .ja }, { beihilfe := .offen }, { beihilfe := .nein, gehindert := .nein, behinderung := .nein, ausland := .nein, sonst := .nein, ukraine := .nein }] : List Lage).map (auswerten · bild4)) = [.erlass, .erlassOffen, .zahlen] ∧
    auswerten { beihilfe := .nein, ausland := .nein, sonst := .nein, ukraine := .nein } bild5 = .zahlenDritt ∧
    auswerten { rektorat := .nein, ukraine := .nein } bild6 = .zahlen ∧
    (([{ bezahlt := .ja }, { bezahlt := .nein, nochZeit := .ja }, { bezahlt := .nein, nochZeit := .nein }, { bezahlt := .offen }] : List Lage).map (auswerten · bild7)) = [.gemeldet, .sofortZahlen, .erloschen, .fristOffen] ∧
    (([{ zuviel := .ja }, { zuviel := .nein, urlaubArt := some 0 }, { zuviel := .nein, urlaubArt := some 1 }, { zuviel := .nein, urlaubArt := some 2 }, { zuviel := .offen }] : List Lage).map (auswerten · bild8)) = [.rueck, .rueckUrlaubVorab, .rueckBeurlaubt, .keineRueck, .rueckOffen] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘, zu dem eine Antwort führt, steht in einem Bild. -/
theorem beitrag_offen_sichtbar : [bild1, bild1b, bild2a, bild2b, bild3, bild4, bild5, bild6, bild7, bild8].all (fun b => offeneGezeichnet Blatt.kasten [b]) = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem beitrag_verlinkt : [diagramm1, diagramm1b, diagramm2a, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Alle Bilder sind wohlgeformt. -/
theorem beitrag_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm1b.Wohlgeformt ∧ diagramm2a.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm3.Wohlgeformt ∧ diagramm4.Wohlgeformt ∧ diagramm5.Wohlgeformt ∧ diagramm6.Wohlgeformt ∧ diagramm7.Wohlgeformt ∧ diagramm8.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem beitrag_anfang : [diagramm1, diagramm1b, diagramm2a, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6, diagramm7, diagramm8].map (fun d => (d.knoten.filter (fun x => decide (x.art = .anfang))).map (·.id)) =
    [["uni"], ["einz"], ["url"], ["gleich"], ["zeit"], ["beih"], ["beih"], ["rekt"], ["bez"], ["zuv"]] := by
  decide +kernel

end AustrianLawLean.UG.DiagrammStudienbeitrag
