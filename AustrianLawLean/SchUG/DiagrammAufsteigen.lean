import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.SchUG.AufsteigenSonderfaelle
import AustrianLawLean.SchUG.Wiederholen
import AustrianLawLean.SchUG.Schuldauer
import AustrianLawLean.SchUG.Widerspruch
import AustrianLawLean.SchUG.Entscheidungsfristen

/-!
# Entscheidungsbaum ‚Nicht genügend im Zeugnis: Darf ich aufsteigen, muss ich wiederholen?‘

Sieben Teile, jeder in ein oder mehrere Bilder geteilt, damit sie auf den Schirm passen: (1) Welche Schule und Sonderfälle, (2) das Jahreszeugnis, (3) die semestrierte Oberstufe, (4) Wiederholungs- und Semesterprüfung, (5) Wiederholen, wenn man nicht aufsteigen darf,
(6) freiwillig wiederholen, (7) Widerspruch und Beschwerde.
Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), Stand 30. Dezember 2026: § 1 (`NOR40136221`), § 20 (`NOR40247612`), § 22 (`NOR40275507`), § 23 (`NOR40281990`), § 23a (`NOR40244999`), § 25 (`NOR40275512`), § 26 (`NOR40212063`), § 27 (`NOR40245004`),
§ 32 (`NOR40212102`), § 33 (`NOR40247615`), § 70 (`NOR40264633`), § 71 (`NOR40256599`), § 73 (`NOR40273733`), § 74 (`NOR12124161`), § 82a (`NOR40185164`) SchUG.

Fassung: RIS, Leistungsbeurteilungsverordnung (Gesetzesnummer `10009375`), Stand 30. Dezember 2026: § 22 (`NOR40189095`).

Am 1. Jänner 2027 sind alle unverändert. Ab 1. September 2027 ändern sich §§ 18, 20 (nur Abs 1, 4 und 2), 32 und 33 (nur der Wegfall der Aufbaugymnasien) und 71 (nur Abs 7a, Ausgleichsprüfung nach § 30 Abs 6).

## Rechtsprechung

VwGH 12. 2. 2024, Ra 2023/10/0437 (im Volltext gelesen): Wer nur die Wiederholungsprüfung ablegt und die Entscheidung der Klassenkonferenz vom Juni nicht mit Widerspruch bekämpft, bleibt an deren Begründung gebunden.
Darauf stützt sich der Rat in den Bildern 2 und 4, auch mit Wiederholungsprüfung Widerspruch zu erheben.

## Befunde

* **Befund:** Ein „Nicht genügend“ im höheren Leistungsniveau hindert das Aufsteigen nicht (`zeugnis_hoeheres_niveau`).
* **Befund:** Bei Minderjährigen erheben die Eltern Widerspruch und Beschwerde (§ 68 SchUG zählt abschließend auf, was Schüler selbst tun dürfen; `Handlungsfaehigkeit.aufsteigen_nur_eltern`). Die Kästen in Bild 7 sagen das.
* **Befund:** Die Frist für den Widerspruch ist fünf Tage, für die Beschwerde zwei Wochen, nach einer Wiederholungsprüfung nur fünf Tage (`widerspruch_fristen_wie_modell`).

## Zweifel

* Die Berechtigung nach § 25 Abs 10 Z 2 ein zweites Mal: Das Gesetz sagt nur „einmalige Möglichkeit“; offen.
* Ungerechtfertigt versäumte Wiederholungsprüfung: Die Verordnung regelt nur die gerechtfertigte Verhinderung; offen.
* Mehrere „Nicht genügend“ neben einem im höheren Niveau: offen (§ 25 Abs 5 sagt es nicht).

## Nicht modelliert

* Die Schulstufen-Regeln der Sonderschule (§ 25 Abs 4 und 6), das Berufsvorbereitungsjahr (Abs 5b) und der häusliche Unterricht (Abs 7) stehen nicht in eigenen Bildern.
* Die Leistungsbeurteilung selbst (§§ 18 bis 21): Ob eine Note richtig ist, klärt der Widerspruch.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Aufsteigen und Wiederholen (SchUG) als Entscheidungsbaum | `eingang_praktikum_wie_modell`, `zeugnis_wie_modell`, `semester_wie_modell`, `pruefung_wie_modell`, `wiederholen_wie_modell`, `freiwillig_wie_modell`, `widerspruch_fristen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.SchUG.DiagrammAufsteigen

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkA (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.Aufsteigen (`AustrianLawLean.SchUG.Aufsteigen ++ n)
def linkS (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.AufsteigenSonderfaelle (`AustrianLawLean.SchUG.AufsteigenSonderfaelle ++ n)
def linkP (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.Wiederholungspruefung (`AustrianLawLean.SchUG.Wiederholungspruefung ++ n)
def linkW (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.Wiederholen (`AustrianLawLean.SchUG.Wiederholen ++ n)
def linkD (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.Schuldauer (`AustrianLawLean.SchUG.Schuldauer ++ n)
def linkF (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.Widerspruch (`AustrianLawLean.SchUG.Widerspruch ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.SchUG.Entscheidungsfristen (`AustrianLawLean.SchUG.Entscheidungsfristen ++ n)

/-- Eine Frage nach einer Zahl: Antwort 0 ist die erste Beschriftung, die letzte gilt für alle größeren Zahlen. Unbekannt (`none`) hat keinen Pfeil; die Überschrift sagt, was dann gilt. -/
def anzahlFrage {L : Type} (id text : String) (labels : List String) (wert : L → Option Nat) (nor url : String) : Frage L :=
  { id, text, nor, url, zahl := labels.length + 1
    antwort := fun i => labels.getD i.val "unklar"
    wert := fun l => ⟨match wert l with | some n => min n (labels.length - 1) | none => labels.length, by
      split <;> omega⟩
    sichtbar := fun _ => true }

/-- Die Ergebnisse aller Bilder. -/
inductive Blatt where
  /- Weiter in ein Teilbild -/
  | w1b
  | w2b
  | w2c
  | w3b
  | w3c
  | w4b
  | w4c
  | w5b
  | w7b
  /- Bild 1 -/
  | andereSchule
  | schuleOffen
  | anfang
  | deutsch
  | sonder
  | praktikum
  | praktikumOffen
  | ausland
  | weiterSemester
  | weiterZeugnis
  | semesterOffen
  /- Bild 2 -/
  | zeugnisOffen
  | nachtrag
  | nichtBeurteilt
  | hoeher
  | hoeherOffen
  | ja
  | zwei
  | jaWiederholer
  | neinVorjahr
  | neinFach
  | konferenz
  /- Bild 3 -/
  | sFestlegung
  | sJa
  | sEinsJa
  | sNein
  | sKonferenz
  | sDrei
  | sOffen
  /- Bild 4 -/
  | semesterPruefung
  | keineInKlasse
  | keinFuenfer
  | wuebertritt
  | wzuViele
  | wNachtrag
  | wNachtragOffen
  | neuerTermin
  | unentschuldigt
  | wMatura
  | wJa
  | wOffen
  /- Bild 5 -/
  | zuBild6
  | vier
  | vierOffen
  | pflichtschule
  | darfWiederholen
  | verlaengern
  | nichtWiederholen
  | wdhOffen
  /- Bild 6 -/
  | fwNein
  | fwKeinAnspruch
  | fwJa
  | fwOffen
  /- Bild 7 -/
  | andereEntscheidung
  | beschwerde5
  | beschwerde2
  | warten
  | widersprechen
  | spaet
  | wOffen7
  deriving DecidableEq, Repr

/-- Setzt an die Stelle eines Blatts ein Teilbild. Die Teilbilder werden einzeln gezeichnet, verglichen wird der zusammengesetzte Baum. -/
def einsetzen {L : Type} (b : Baum L Blatt) (s : Blatt → Option (Baum L Blatt)) : Baum L Blatt :=
  match b with
  | .blatt x => (s x).getD (.blatt x)
  | .frage f ast => .frage f fun i => einsetzen (ast i) s

/-! ## Bild 1: Welche Schule, und gibt es eine Sonderregel? -/

structure Lage1 where
  /-- Schule, für die das SchUG gilt (§ 1): öffentlich oder mit Öffentlichkeitsrecht, keine in Semester gegliederte Sonderform. Land- und forstwirtschaftliche Schulen nur als höhere Lehranstalten, Fachschulen des Bundes und Forstfachschule (§ 1 Abs 2), nicht die Berufs- und Landesfachschulen. -/
  schug : Wertung
  /-- 1. oder 2. Schulstufe. -/
  stufe12 : Wertung
  /-- War in einer Deutschförderklasse oder einem Deutschförderkurs (nur gefragt in der 1. und 2. Stufe). -/
  deutsch : Wertung
  /-- Sonderschule, sonderpädagogischer Förderbedarf oder Deutschförderung (ab der 3. Stufe). -/
  sonder : Wertung
  praktikumFehlt : Wertung
  /-- Keine Stelle oder unverschuldet verhindert, und keine Pflegeanstalt. -/
  befreit : Wertung
  ausland : Wertung
  semestriert : Wertung

/-- Bild 1b: Praktikum, Auslandsjahr, Semester. -/
def bild1b : Baum Lage1 Blatt :=
  .fragen3 "praktikum" "Berufsbildende Schule,\nund ein\nvorgeschriebenes\nPflichtpraktikum\nfehlt?" Lage1.praktikumFehlt "NOR40275512" (linkS `praktikum)
          (.fragen3 "befreit" "Trotz Bemühen keine\nStelle oder\nnachweislich\nverhindert (und keine\nLehranstalt für Pflege\nund Sozialbetreuung)?" Lage1.befreit "NOR40275512" (linkS `praktikum)
            (.fragen3 "ausland" "War dieses Jahr ein\nnachgewiesener\nfremdsprachiger\nSchulbesuch im Ausland\nvon 5 Monaten bis 1\nJahr?" Lage1.ausland "NOR40275512" (linkS `auslandZaehlt)
              (.blatt .ausland)
              (.fragen3 "semester" "Semestrierte\nOberstufe: ab der 10.\nSchulstufe ein Zeugnis\nnach jedem Semester?" Lage1.semestriert "NOR40275512" (linkS `semestriert)
                (.blatt .weiterSemester) (.blatt .weiterZeugnis) (.blatt .semesterOffen)) (.blatt .schuleOffen))
            (.blatt .praktikum) (.blatt .praktikumOffen))
          (.fragen3 "ausland" "War dieses Jahr ein\nnachgewiesener\nfremdsprachiger\nSchulbesuch im Ausland\nvon 5 Monaten bis 1\nJahr?" Lage1.ausland "NOR40275512" (linkS `auslandZaehlt)
            (.blatt .ausland)
            (.fragen3 "semester" "Semestrierte\nOberstufe: ab der 10.\nSchulstufe ein Zeugnis\nnach jedem Semester?" Lage1.semestriert "NOR40275512" (linkS `semestriert)
              (.blatt .weiterSemester) (.blatt .weiterZeugnis) (.blatt .semesterOffen)) (.blatt .schuleOffen))
          (.blatt .praktikumOffen)

/-- Bild 1a: Welche Schule. -/
def bild1a : Baum Lage1 Blatt :=
  .fragen3 "schug" "Öffentliche Schule\noder Schule mit\nÖffentlichkeitsrecht?\nUnd weder für\nBerufstätige (in\nSemestern) noch eine\nland- oder\nforstwirtschaftliche\nBerufsschule oder\nLandesfachschule?\n(Höhere Land- und\nForstschulen,\nFachschulen des\nBundes und die\nForstfachschule: ja)" Lage1.schug "NOR40136221" (linkA `aufsteigen)
    (.fragen2 "stufe12" "1. oder 2. Schulstufe?\n(meist 1. oder 2.\nKlasse Volksschule)" Lage1.stufe12 "NOR40275512" (linkS `volksschulanfang) .schuleOffen
      (.fragen3 "deutsch" "War das Kind in einer\nDeutschförderklasse\noder in einem\nDeutschförderkurs?" Lage1.deutsch "NOR40275512" (linkS `nachDeutschfoerderung)
        (.blatt .deutsch) (.blatt .anfang) (.blatt .deutsch))
      (.fragen3 "sonder" "Sonderschule,\nsonderpädagogischer\nFörderbedarf,\nDeutschförderklasse\noder\nDeutschförderkurs?" Lage1.sonder "NOR40275512" (linkS `mitFoerderbedarf)
        (.blatt .sonder)
        (.blatt .w1b)
        (.blatt .sonder))
      )
    (.blatt .andereSchule) (.blatt .schuleOffen)


def bild1 : Baum Lage1 Blatt := einsetzen bild1a fun | .w1b => some bild1b | _ => none

/-! ## Bild 2: Das Jahreszeugnis -/

structure Lage2 where
  /-- In allen Pflichtgegenständen eine Beurteilung (§ 25 Abs 1). -/
  beurteilt : Wertung
  nachtragOffen : Wertung
  hoeheresNiveau : Wertung
  /-- Zahl der „Nicht genügend“ in Pflichtgegenständen. -/
  anzahl : Option Nat
  wdhBefriedigend : Wertung
  vorjahr : Wertung
  /-- § 25 Abs 2 lit b: Berufsschule oder Fach in höherer Stufe. -/
  hoehereStufe : Wertung

/-- Bild 2c: ein „Nicht genügend“. -/
def bild2c : Baum Lage2 Blatt :=
  .fragen3 "wdh" "Wiederholen Sie gerade\ndiese Stufe, und war\ndas Fach vor dem\nWiederholen mindestens\n„Befriedigend“?" Lage2.wdhBefriedigend "NOR40275512" (linkA `abs1Satz3)
              (.blatt .jaWiederholer)
              (.fragen2 "vorjahr" "Stand schon im\nJahreszeugnis des\nVorjahres im selben\nFach ein „Nicht\ngenügend“?" Lage2.vorjahr "NOR40275512" (linkA `abs2) .zeugnisOffen
                (.blatt .neinVorjahr)
                (.fragen2 "hoehere" "Berufsschule, oder\nkommt das Fach in\neiner höheren\nSchulstufe noch vor\n(laut Lehrplan)?" Lage2.hoehereStufe "NOR40275512" (linkA `abs2) .zeugnisOffen
                  (.blatt .konferenz) (.blatt .neinFach))) (.blatt .zeugnisOffen)

/-- Bild 2b: Niveau und Zahl. -/
def bild2b : Baum Lage2 Blatt :=
  .fragen3 "hoeher" "Steht ein „Nicht\ngenügend“ im höheren\nLeistungsniveau (etwa\nMittelschule: Deutsch,\nMathematik,\nFremdsprache)?" Lage2.hoeheresNiveau "NOR40275512" (linkS `fuenferImHoeherenNiveau)
      (.blatt .hoeher)
      (.frage (anzahlFrage "anzahl" "Wie viele „Nicht\ngenügend“ in\nPflichtfächern stehen\nim Zeugnis?" ["keines", "eines", "zwei oder mehr"] Lage2.anzahl "NOR40275512" (linkA `aufsteigen)) fun i =>
        match i.val with
        | 0 => .blatt .ja
        | 1 => .blatt .w2c
        | 2 => .blatt .zwei
        | _ => .blatt .zeugnisOffen)
      (.blatt .hoeherOffen)

/-- Bild 2a: Ist alles beurteilt? -/
def bild2a : Baum Lage2 Blatt :=
  .fragen3 "beurteilt" "Hat jedes Pflichtfach\neine Note, steht also\nnirgends „nicht\nbeurteilt“? (Befreit\nist in Ordnung.)" Lage2.beurteilt "NOR40275512" (linkA `aufsteigen)
    (.blatt .w2b)
    (.fragen2 "nachtrag" "Ist für dieses Fach\nnoch eine Prüfung\noffen (Nachtrags- oder\nPraxisprüfung)?" Lage2.nachtragOffen "NOR40247612" (linkA `alleBeurteilt) .zeugnisOffen
      (.blatt .nachtrag) (.blatt .nichtBeurteilt))
    (.blatt .zeugnisOffen)


def bild2 : Baum Lage2 Blatt := einsetzen bild2a fun | .w2b => some (einsetzen bild2b fun | .w2c => some bild2c | _ => none) | _ => none

/-! ## Bild 3: Semestrierte Oberstufe -/

structure Lage3 where
  festlegung : Wertung
  /-- Zahl der „Nicht genügend“ und Nichtbeurteilungen in den beiden Semesterzeugnissen. -/
  anzahl : Option Nat
  /-- Alle betroffenen Fächer kommen höher vor und waren in der vorigen Stufe beurteilt und positiv. -/
  fachOk : Wertung

/-- Bild 3b: ein betroffenes Fach. -/
def bild3b : Baum Lage3 Blatt :=
  .fragen3 "fach1" "Kommt das Fach in\neiner höheren Stufe\nvor, und war es in der\nvorigen Schulstufe\nbeurteilt und positiv?" Lage3.fachOk "NOR40275512" (linkS `semestriert)
            (.blatt .sEinsJa) (.blatt .sNein) (.blatt .sOffen)

/-- Bild 3c: zwei betroffene Fächer. -/
def bild3c : Baum Lage3 Blatt :=
  .fragen3 "fach2" "Kommen alle\nbetroffenen Fächer\nhöher vor, und waren\nsie in der vorigen\nSchulstufe beurteilt\nund positiv?" Lage3.fachOk "NOR40275512" (linkS `semestriert)
            (.blatt .sKonferenz) (.blatt .sNein) (.blatt .sOffen)

/-- Bild 3a: Sonderregel und Zahl. -/
def bild3a : Baum Lage3 Blatt :=
  .fragen3 "festlegung" "Gilt an Ihrer Schule:\nZur Matura nur mit\nlauter positiven\nSemesterzeugnissen\n(fragen Sie in der\nSchule)?" Lage3.festlegung "NOR40275512" (linkS `semestriertMitFestlegung)
    (.blatt .sFestlegung)
    (.frage (anzahlFrage "anzahl" "Wie viele „Nicht\ngenügend“ oder „nicht\nbeurteilt“ stehen\nzusammen in beiden\nSemesterzeugnissen\ndieser Stufe?" ["keine", "eine", "zwei", "drei oder mehr"] Lage3.anzahl "NOR40275512" (linkS `semestriert)) fun i =>
      match i.val with
      | 0 => .blatt .sJa
      | 1 => .blatt .w3b
      | 2 => .blatt .w3c
      | 3 => .blatt .sDrei
      | _ => .blatt .sOffen)
    (.blatt .sFestlegung)


def bild3 : Baum Lage3 Blatt := einsetzen bild3a fun | .w3b => some bild3b | .w3c => some bild3c | _ => none

/-! ## Bild 4: Wiederholungsprüfung, Semesterprüfung -/

structure Lage4 where
  semestriert : Wertung
  grundschule : Wertung
  /-- Zahl der zählenden „Nicht genügend“. -/
  anzahl : Option Nat
  /-- § 23 Abs 2: Es gibt ein Hindernis für einen geplanten Wechsel oder den Abschluss der 8. Stufe, und es sind höchstens zwei Fünfer. -/
  uebertritt : Wertung
  nachtrag : Wertung
  verhindert : Wertung
  guterGrund : Wertung
  matura : Wertung

/-- Bild 4c: Letzte Klasse. -/
def bild4c : Baum Lage4 Blatt :=
  .fragen3 "matura" "Letzte Klasse einer\nSchule mit Matura oder\nAbschlussprüfung?" Lage4.matura "NOR40281990" (linkP `vorKlausurMoeglich)
                  (.blatt .wMatura) (.blatt .wJa) (.blatt .wOffen)

/-- Bild 4b: Nachtragsprüfung, Verhinderung, Termin. -/
def bild4b : Baum Lage4 Blatt :=
  .fragen3 "nachtrag" "Kommt die Note in\ndiesem Fach aus einer\nNachtragsprüfung?" Lage4.nachtrag "NOR40281990" (linkP `fachMoeglich)
              (.blatt .wNachtrag)
              (.fragen3 "verhindert" "Können Sie am\nPrüfungstag nicht\nantreten?" Lage4.verhindert "NOR40189095" (linkP `neuerTerminZulaessig)
                (.fragen2 "grund" "Gibt es einen guten\nGrund (etwa Krankheit,\nmit Nachweis)?" Lage4.guterGrund "NOR40189095" (linkP `neuerTerminZulaessig) .unentschuldigt
                  (.blatt .neuerTermin) (.blatt .unentschuldigt))
                (.blatt .w4c)
                (.blatt .wOffen))
              (.blatt .wNachtragOffen)

/-- Bild 4a: Wer darf antreten? -/
def bild4a : Baum Lage4 Blatt :=
  .fragen3 "semOb" "Semestrierte Oberstufe\n(ab der 10.\nSchulstufe)?" Lage4.semestriert "NOR40244999" (linkP `Antritte.nochEiner)
    (.blatt .semesterPruefung)
    (.fragen3 "gs" "1. bis 4. Stufe\nVolksschule, oder\nSonderschule mit\nKlassenlehrer?" Lage4.grundschule "NOR40281990" (linkP `zulassung)
      (.blatt .keineInKlasse)
      (.frage (anzahlFrage "zahl" "Wie viele „Nicht\ngenügend“ in\nPflichtfächern?\n(Höheres Niveau zählt\nnur in der letzten\nKlasse der Schulart.)" ["keines", "1 oder 2", "3 oder mehr"]
          (fun l => l.anzahl.map fun n => if n = 0 then 0 else if n ≤ 2 then 1 else 2) "NOR40281990" (linkP `zulassung)) fun i =>
        match i.val with
        | 0 => .blatt .keinFuenfer
        | 1 => .blatt .w4b
        | 2 => .fragen3 "ueb" "Planen Sie einen\nWechsel der Schulart,\noder brauchen Sie den\nAbschluss der 8.\nStufe, und stehen dem\nnur 1 oder 2 dieser\nFünfer im Weg?" Lage4.uebertritt "NOR40281990" (linkP `zulassung)
              (.blatt .wuebertritt) (.blatt .wzuViele) (.blatt .wOffen)
        | _ => .blatt .wOffen)
      (.blatt .wOffen))
    (.blatt .wOffen)


def bild4 : Baum Lage4 Blatt := einsetzen bild4a fun | .w4b => some (einsetzen bild4b fun | .w4c => some bild4c | _ => none) | _ => none

/-! ## Bild 5: Wiederholen, wenn man nicht aufsteigen darf -/

structure Lage5 where
  berechtigt : Wertung
  /-- § 33 Abs 2 lit f: erste Stufe einer berufsbildenden mittleren oder höheren Schule mit vier oder mehr „Nicht genügend“. -/
  vierErste : Wertung
  platz : Wertung
  pflichtschule : Wertung
  ueberschritten : Wertung
  verlaengerbar : Wertung

/-- Bild 5b: Höchstdauer. -/
def bild5b : Baum Lage5 Blatt :=
  .fragen3 "ueberschritten" "Wäre mit dem\nWiederholen die\nHöchstdauer\nüberschritten? (Regeln\nunter dem Bild)" Lage5.ueberschritten "NOR40212102" (linkD `hoechstdauer)
          (.fragen2 "verl" "Grund wie Krankheit\noder freiwilliges\nWiederholen, und\nmittlere oder höhere\nSchule mit mindestens\n3 Stufen?" Lage5.verlaengerbar "NOR40212102" (linkD `verlaengerungMoeglich) .wdhOffen
            (.blatt .verlaengern) (.blatt .nichtWiederholen))
          (.blatt .darfWiederholen) (.blatt .wdhOffen)

/-- Bild 5a: Muss oder darf ich? -/
def bild5a : Baum Lage5 Blatt :=
  .fragen2 "berechtigt" "Dürfen Sie\naufsteigen (auch\nnach der\nWiederholungsprüfung)?" Lage5.berechtigt "NOR40245004" (linkA `wiederholung) .wdhOffen
    (.blatt .zuBild6)
    (.fragen3 "vier" "Erste Klasse einer\nberufsbildenden\nmittleren oder\nhöheren Schule, und\n4 oder mehr „Nicht\ngenügend“?" Lage5.vierErste "NOR40247615" (linkD `endetNachErsterStufe)
      (.fragen3 "platz" "Bekommen an dieser\nSchule alle\nBewerber für die 1.\nKlasse einen Platz?" Lage5.platz "NOR40185164" (linkD `endetNachErsterStufe)
        (.blatt .w5b)
        (.blatt .vier)
        (.blatt .vierOffen))
      (.fragen3 "pflicht" "Volksschule,\nMittelschule,\nPolytechnische,\nSonderschule oder\nBerufsschule?" Lage5.pflichtschule "NOR40212102" (linkD `pflichtschuleInHoechstdauer)
        (.blatt .pflichtschule)
        (.blatt .w5b)
        (.blatt .wdhOffen))
      (.blatt .wdhOffen))


def bild5 : Baum Lage5 Blatt := einsetzen bild5a fun | .w5b => some bild5b | _ => none

/-! ## Bild 6: Freiwillig wiederholen -/

structure Lage6 where
  semestriert : Wertung
  /-- Semestrierte Oberstufe: Rückstand aufholen, Einordnung, Unterricht folgen, Höchstdauer gewahrt. -/
  semesterBedingungen : Wertung
  /-- Schon einmal freiwillig wiederholt, oder letzte Stufe einer Schulart (ausgenommen 4. Volksschule und Sonderschule). -/
  grenze : Wertung
  grund : Wertung
  folgenUndDauer : Wertung

def bild6 : Baum Lage6 Blatt :=
  .fragen3 "sem" "Semestrierte Oberstufe\n(ab der 10.\nSchulstufe)?" Lage6.semestriert "NOR40245004" (linkW `Freiwillig.bewilligen)
    (.fragen2 "semB" "Aufholen eines\nRückstands, Einordnung\nin die Klasse zu\nerwarten, Sie können\ndem Unterricht folgen,\nund die Höchstdauer\nbleibt gewahrt?" Lage6.semesterBedingungen "NOR40245004" (linkW `Freiwillig.bewilligen) .fwOffen
      (.blatt .fwJa) (.blatt .fwKeinAnspruch))
    (.fragen2 "grenze" "Schon einmal\nfreiwillig wiederholt,\noder letzte Klasse\neiner Schulart (außer\n4. Volksschule und\nletzte Klasse der\nSonderschule)?" Lage6.grenze "NOR40245004" (linkW `Freiwillig.bewilligen) .fwOffen
      (.blatt .fwNein)
      (.fragen2 "grund" "Rückstand aus\nEntwicklung, Umfeld\noder Gesundheit, den\nSie aufholen wollen?" Lage6.grund "NOR40245004" (linkW `Freiwillig.bewilligen) .fwOffen
        (.fragen2 "folgen" "Passen Sie in die neue\nKlasse, können dem\nUnterricht folgen, und\nbleibt die Höchstdauer\ngewahrt?" Lage6.folgenUndDauer "NOR40245004" (linkW `Freiwillig.bewilligen) .fwOffen
          (.blatt .fwJa) (.blatt .fwKeinAnspruch))
        (.blatt .fwKeinAnspruch)))
    (.blatt .fwOffen)

/-! ## Bild 7: Widerspruch und Beschwerde -/

structure Lage7 where
  /-- Es geht um Nichtaufsteigen oder den nicht erfolgreichen Abschluss der letzten Stufe. -/
  nichtAufsteigen : Wertung
  bescheid : Wertung
  nachPruefung : Wertung
  schonEingebracht : Wertung
  fuenfTage : Wertung

/-- Bild 7b: Widerspruch. -/
def bild7b : Baum Lage7 Blatt :=
  .fragen3 "schon" "Haben Sie binnen 5\nTagen schriftlich\n(nicht per E-Mail)\nWiderspruch bei der\nSchule eingebracht\n(unter 18: die\nEltern)?" Lage7.schonEingebracht "NOR40256599" (linkF `zulaessigkeit)
        (.blatt .warten)
        (.fragen3 "frist" "Höchstens 5 Tage seit\nVerkündung oder\nZustellung (unter 18:\nan die Eltern)? Der\nTag selbst zählt\nnicht. Ende Sa, So,\nFeiertag: nächster\nWerktag. Ferien zählen\nmit." Lage7.fuenfTage "NOR40256599" (linkF `fristende)
          (.blatt .widersprechen) (.blatt .spaet) (.blatt .widersprechen))
        (.fragen3 "frist" "Höchstens 5 Tage seit\nVerkündung oder\nZustellung (unter 18:\nan die Eltern)? Der\nTag selbst zählt\nnicht. Ende Sa, So,\nFeiertag: nächster\nWerktag. Ferien zählen\nmit." Lage7.fuenfTage "NOR40256599" (linkF `fristende)
          (.blatt .widersprechen) (.blatt .spaet) (.blatt .widersprechen))

/-- Bild 7a: Entscheidung und Bescheid. -/
def bild7a : Baum Lage7 Blatt :=
  .fragen2 "gegen" "Geht es darum, dass\nSie nicht aufsteigen\noder die letzte Klasse\nder Schule nicht\ngeschafft haben?" Lage7.nichtAufsteigen "NOR40256599" (linkF `anfechtbar) .andereEntscheidung
    (.fragen3 "bescheid" "Haben Sie schon einen\nBescheid der\nBildungsdirektion\nbekommen?" Lage7.bescheid "NOR40273733" (linkE `beschwerdefrist)
      (.fragen2 "nachwh" "Ging es darum, ob Sie\nnach ein oder zwei\nWiederholungsprüfungen\naufsteigen?" Lage7.nachPruefung "NOR40273733" (linkE `beschwerdefrist) .beschwerde5
        (.blatt .beschwerde5) (.blatt .beschwerde2))
      (.blatt .w7b)
      (.blatt .wOffen7))
    (.blatt .andereEntscheidung)


def bild7 : Baum Lage7 Blatt := einsetzen bild7a fun | .w7b => some bild7b | _ => none

/-! ## Die Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

def Blatt.kasten : Blatt → Kasten
  | .w1b => k "k-w1b" "Weiter mit Bild 1b." "NOR40275512" (linkS `praktikum)
  | .w2b => k "k-w2b" "Weiter mit Bild 2b." "NOR40275512" (linkA `aufsteigen)
  | .w2c => k "k-w2c" "Weiter mit Bild 2c." "NOR40275512" (linkA `abs2)
  | .w3b => k "k-w3b" "Weiter mit Bild 3b." "NOR40275512" (linkS `semestriert)
  | .w3c => k "k-w3c" "Weiter mit Bild 3c." "NOR40275512" (linkS `semestriert)
  | .w4b => k "k-w4b" "Weiter mit Bild 4b." "NOR40281990" (linkP `fachMoeglich)
  | .w4c => k "k-w4c" "Weiter mit Bild 4c." "NOR40281990" (linkP `vorKlausurMoeglich)
  | .w5b => k "k-w5b" "Weiter mit Bild 5b." "NOR40212102" (linkD `hoechstdauer)
  | .w7b => k "k-w7b" "Weiter mit Bild 7b." "NOR40256599" (linkF `zulaessigkeit)
  | .andereSchule => k "k-andere" "Nicht in diesem Baum.\nFür Schulen für\nBerufstätige und\nKollegs gilt ein\neigenes Gesetz.\nPrivate Schulen ohne\nÖffentlichkeitsrecht\nsowie land- und\nforstwirtschaftliche\nBerufs- und\nLandesfachschulen\nhaben eigene Regeln.\nFragen Sie dort." "NOR40136221" (linkA `aufsteigen)
  | .schuleOffen => k "k-schule-offen" "Offen: Fragen Sie in\nder Schule und lassen\nSie sich die Regel\nzeigen. Bei einer\nEntscheidung gegen\nSie: Widerspruch\nbinnen 5 Tagen (Bild\n7)." "NOR40275512" (linkA `aufsteigen)
  | .anfang => k "k-anfang" "Aufsteigen: nach der\n1. Stufe immer. Nach\nder 2. Stufe mit zwei\noder mehr „Nicht\ngenügend“ nur, wenn\ndie Schulkonferenz\nfeststellt, dass das\nKind mithält und nicht\nüberfordert ist.\n(Sonderschule mit\nerhöhtem Förderbedarf:\ndie Schulkonferenz\nentscheidet.)" "NOR40275512" (linkS `volksschulanfang)
  | .deutsch => k "k-deutsch" "Offen: Nach\nDeutschförderklasse\noder -kurs gelten\neigene Regeln. Nach\neinem Kurs mit lauter\npositiven Noten: meist\naufsteigen. Sonst\nentscheidet die\nKlassen- oder\nSchulkonferenz.\nFragen." "NOR40275512" (linkS `nachDeutschfoerderung)
  | .sonder => k "k-sonder" "Offen: Hier gelten\neigene, oft günstigere\nRegeln. Mit\nFörderbedarf an einer\nallgemeinen Schule\ndarf man auch mit\nmehreren Fünfern\naufsteigen, wenn das\nfür die Entwicklung\nbesser ist. Bei Nein:\nWiderspruch in 5 Tagen\n(Bild 7)." "NOR40275512" (linkS `mitFoerderbedarf)
  | .praktikum => k "k-praktikum" "Kein Aufsteigen und\nkein Abschluss der\nletzten Klasse ohne\ndas Praktikum. An der\nLehranstalt für Pflege\nendet sogar der\nSchulbesuch.\nWiderspruch in 5 Tagen\n(Bild 7)." "NOR40275512" (linkS `praktikum)
  | .praktikumOffen => k "k-praktikum-offen" "Offen: Sammeln Sie\nBewerbungen und\nNachweise und fragen\nSie in der Schule. Bei\nNein: Widerspruch\nbinnen 5 Tagen (Bild\n7)." "NOR40275512" (linkS `praktikum)
  | .ausland => k "k-ausland" "Dieser Schulbesuch\nzählt wie ein\nerfolgreicher in\nÖsterreich: Sie dürfen\naufsteigen. Wie Noten\naus einem Teil des\nJahres in Österreich\nzählen, fragen Sie." "NOR40275512" (linkS `auslandZaehlt)
  | .weiterSemester => k "k-weiter-semester" "Weiter mit Bild 3a\n(semestrierte\nOberstufe)." "NOR40275512" (linkS `semestriert)
  | .weiterZeugnis => k "k-weiter-zeugnis" "Weiter mit Bild 2a\n(Jahreszeugnis)." "NOR40275512" (linkA `aufsteigen)
  | .semesterOffen => k "k-semester-offen" "Offen: Steht auf dem\nZeugnis\n„Semesterzeugnis“?\nDann Bild 3, sonst\nBild 2. Fragen Sie in\nder Schule." "NOR40275512" (linkS `semestriert)
  | .zeugnisOffen => k "k-zeugnis-offen" "Offen: Sehen Sie im\nZeugnis (und im\nVorjahreszeugnis) nach\noder fragen Sie den\nKlassenvorstand. Die 5\nTage für den\nWiderspruch laufen\ntrotzdem (Bild 7)." "NOR40275512" (linkA `aufsteigen)
  | .nachtrag => k "k-nachtrag" "Offen: Noch ist nichts\nentschieden. Nach der\nPrüfung kommt das\nZeugnis. Nachtrags-\nprüfung nicht\nbestanden:\nWiederholung binnen 2\nWochen, Antrag bis zum\n3. Tag danach. Bei\neiner Praxisprüfung\nin der Schule fragen." "NOR40247612" (linkA `alleBeurteilt)
  | .nichtBeurteilt => k "k-nichtbeurteilt" "Nicht erfolgreich\nabgeschlossen: kein\nAufsteigen mit diesem\nZeugnis. Widerspruch\nbinnen 5 Tagen (Bild\n7). Wiederholen: Bild\n5." "NOR40275512" (linkA `aufsteigen)
  | .hoeher => k "k-hoeher" "Letzte Klasse der\nSchulart: Dieser\nFünfer hindert den\nAbschluss,\nWiederholungsprüfung\n(Bild 4). Sonst\nhindert er nicht: In\ndem Fach kommen Sie\nins niedrigere\nNiveau. Weitere\n„Nicht genügend“?\nDann offen:\nWiderspruch prüfen\n(Bild 7)." "NOR40275512" (linkS `fuenferImHoeherenNiveau)
  | .hoeherOffen => k "k-hoeher-offen" "Offen: Sehen Sie im\nZeugnis nach, ob das\nLeistungsniveau\ndabeisteht. Die 5 Tage\nfür den Widerspruch\nlaufen (Bild 7)." "NOR40275507" (linkS `fuenferImHoeherenNiveau)
  | .ja => k "k-ja" "Sie dürfen aufsteigen.\n(Ausnahme: Höchstdauer\nder Schule, Bild 5.)" "NOR40275512" (linkA `aufsteigen)
  | .zwei => k "k-zwei" "Mit diesem Zeugnis\ndürfen Sie nicht\naufsteigen.\nWiederholungsprüfung\nprüfen (Bild 4),\nWiderspruch binnen 5\nTagen (Bild 7),\nWiederholen (Bild 5)." "NOR40275512" (linkA `aufsteigen)
  | .jaWiederholer => k "k-ja-wdh" "Sie dürfen aufsteigen:\nDie Stufe gilt als\nerfolgreich\nabgeschlossen." "NOR40275512" (linkA `abs1Satz3)
  | .neinVorjahr => k "k-nein-vorjahr" "Mit diesem Zeugnis\ndürfen Sie nicht\naufsteigen (zweimal\ndasselbe Fach).\nWiederholungsprüfung\n(Bild 4) und\nWiderspruch binnen 5\nTagen (Bild 7)." "NOR40275512" (linkA `abs2)
  | .neinFach => k "k-nein-fach" "Mit diesem Zeugnis\ndürfen Sie nicht\naufsteigen (das Fach\nkommt nicht mehr vor).\nWiederholungsprüfung\n(Bild 4) und\nWiderspruch binnen 5\nTagen (Bild 7)." "NOR40275512" (linkA `abs2)
  | .konferenz => k "k-konferenz" "Offen: Aufsteigen\ndürfen Sie, wenn die\nKlassenkonferenz\nfeststellt, dass Sie\nin den anderen Fächern\nmithalten. Sagt sie\nNein: Widerspruch\nbinnen 5 Tagen (Bild\n7), auch wenn Sie die\nWiederholungsprüfung\nmachen. Sonst bleibt\ndas Nein stehen." "NOR40275512" (linkA `abs2)
  | .sFestlegung => k "k-s-fest" "Offen: Mit der\nSonderregel steigt man\nauf, wenn je Fach\nhöchstens eine und\ninsgesamt höchstens\nzwei Beurteilungen\noffen sind (diese oder\nvorige Stufe). Schule\nfragen. Bei Nein:\nWiderspruch (Bild 7)." "NOR40275512" (linkS `semestriertMitFestlegung)
  | .sJa => k "k-s-ja" "Sie dürfen aufsteigen.\n(Ausnahme: Höchstdauer\nder Schule, Bild 5.)" "NOR40275512" (linkS `semestriert)
  | .sEinsJa => k "k-s-eins" "Sie dürfen aufsteigen." "NOR40275512" (linkS `semestriert)
  | .sNein => k "k-s-nein" "Mit diesem Stand\nnicht. Semesterprüfung\nablegen (Bild 4): Eine\nneue Note zählt.\nWiderspruch binnen 5\nTagen (Bild 7)." "NOR40275512" (linkS `semestriert)
  | .sKonferenz => k "k-s-konferenz" "Offen: Nur wenn die\nKlassenkonferenz die\nBerechtigung erteilt.\nDas Gesetz nennt das\neine einmalige\nMöglichkeit; ob es ein\nzweites Mal geht, ist\noffen. Bei Nein:\nWiderspruch binnen 5\nTagen (Bild 7)." "NOR40275512" (linkS `semestriert)
  | .sDrei => k "k-s-drei" "Mit diesem Stand\nnicht. Bringen Sie mit\nSemesterprüfungen die\nZahl auf höchstens\nzwei (Bild 4).\nWiderspruch: Bild 7." "NOR40275512" (linkS `semestriert)
  | .sOffen => k "k-s-offen" "Offen: Zählen Sie in\nbeiden\nSemesterzeugnissen\nnach oder fragen Sie\nin der Schule.\nWiderspruchsfrist: 5\nTage (Bild 7)." "NOR40275512" (linkS `semestriert)
  | .semesterPruefung => k "k-semester-pruefung" "Statt\nWiederholungsprüfung:\nSemesterprüfung auf\nAntrag. Pflichtfach: 2\nAntritte, meist\nhöchstens\n„Befriedigend“. Erster\nAntritt bis zu den\nPrüfungstagen im\nHerbst, zweiter 2 bis\n4 Wochen danach.\n(Letzte Stufe u. a.:\nandere Termine.)" "NOR40244999" (linkP `Antritte.nochEiner)
  | .keineInKlasse => k "k-gs" "Keine\nWiederholungsprüfung\nin Pflichtfächern.\nOffen ist nur ein\nWechsel der Schulart\nmit mehr als 2\nFünfern: Fragen Sie in\nder Schule." "NOR40281990" (linkP `zulassung)
  | .keinFuenfer => k "k-keinfuenfer" "Keine Wiederholungs-\nprüfung in Pflicht-\nfächern: Es zählt kein\n„Nicht genügend“. Ein\nFünfer im höheren\nNiveau hindert das\nAufsteigen nicht (Bild\n2). In Freigegenständen\nist eine möglich." "NOR40281990" (linkP `zulassung)
  | .wuebertritt => k "k-uebertritt" "Sie dürfen in diesen\nFächern antreten, für\nden Wechsel (mit\nVermerk im Zeugnis)\noder den Abschluss\nder 8. Stufe. Sofort\nin der Schule\nanmelden." "NOR40281990" (linkP `zulassung)
  | .wzuViele => k "k-zuviele" "Keine Wiederholungs-\nprüfung in Pflicht-\nfächern: mehr als zwei\n„Nicht genügend“.\nWiederholen (Bild 5)\noder Widerspruch (Bild\n7). Steht kein Fünfer\neinem Wechsel der\nSchulart im Weg,\nbraucht der Übertritt\nkeine solche Prüfung:\nin der Schule fragen." "NOR40281990" (linkP `zulassung)
  | .wNachtrag => k "k-nachtrag-nein" "In diesem Fach keine\nWiederholungsprüfung.\nEin anderes Fach mit\nFünfer dürfen Sie\ntrotzdem nachholen." "NOR40281990" (linkP `fachMoeglich)
  | .wNachtragOffen => k "k-nachtrag-unsicher" "Offen: Fragen Sie in\nder Schule, ob die\nNote aus einer\nNachtragsprüfung\nstammt." "NOR40281990" (linkP `fachMoeglich)
  | .neuerTermin => k "k-neuer-termin" "Sofort melden: Sie\nbekommen einen neuen\nTermin, spätestens am\n30. November danach\n(Lehrgänge: erste\nWoche der nächsten\nStufe). Bis dahin\ndürfen Sie den\nUnterricht der höheren\nStufe besuchen." "NOR40189095" (linkP `neuerTerminZulaessig)
  | .unentschuldigt => k "k-unentschuldigt" "Offen: Ein neuer\nTermin ist nur bei\ngutem Grund\nvorgesehen. Rechnen\nSie damit, dass die\nChance sonst weg ist.\nUnbedingt hingehen." "NOR40189095" (linkP `neuerTerminZulaessig)
  | .wMatura => k "k-matura" "Sie dürfen antreten:\nauf Antrag in bis zu 2\nFächern noch vor der\nKlausur, dort noch\neinmal im Herbst.\nSonst an den ersten 2\nSchultagen im Herbst." "NOR40281990" (linkP `vorKlausurMoeglich)
  | .wJa => k "k-wh-ja" "Sie dürfen antreten:\nan den ersten zwei\nSchultagen im Herbst\n(Schule kann Do und Fr\ndavor beschließen;\nBerufsschule anders).\nNicht bestanden: keine\nzweite Prüfung. Hat\ndie Konferenz schon\nNein zum Aufsteigen\ngesagt: auch\nWiderspruch (Bild 7)." "NOR40281990" (linkP `pruefungstage)
  | .wOffen => k "k-wh-offen" "Offen: Fragen Sie\nsofort in der Schule,\nob und wann Sie\nantreten dürfen. Die 5\nTage für den\nWiderspruch laufen\n(Bild 7)." "NOR40281990" (linkP `zulassung)
  | .zuBild6 => k "k-zu-bild6" "Sie müssen nicht\nwiederholen.\nFreiwillig\nwiederholen: Bild\n6." "NOR40245004" (linkA `wiederholung)
  | .vier => k "k-vier" "Der Schulbesuch\ndort endet. Eine\nSchule derselben\nFachrichtung darf\nSie nicht\naufnehmen, eine\nandere Fachrichtung\nschon.\nSchulpflichtige\nbleiben\nschulpflichtig." "NOR40247615" (linkD `endetNachErsterStufe)
  | .vierOffen => k "k-vier-offen" "Offen: Fragen Sie\nin der Schule, ob\nalle Bewerber für\ndie 1. Klasse einen\nPlatz bekommen. Nur\ndann dürfen Sie\nwiederholen." "NOR40185164" (linkD `endetNachErsterStufe)
  | .pflichtschule => k "k-pflicht" "Offen: Wie lange Sie\nbleiben dürfen:\nPflichtschule meist\nbis zum Ende des\nJahres nach der\nSchulpflicht (mit\nFörderbedarf oder\nohne Abschluss auch\nlänger), Berufsschule\nbis zum Ende der\nLehre. Ob Sie\nwiederholen, fragen\nSie in der Schule." "NOR40212102" (linkD `pflichtschuleInHoechstdauer)
  | .darfWiederholen => k "k-wdh-ja" "Sie dürfen diese Stufe wiederholen." "NOR40245004" (linkA `wiederholung)
  | .verlaengern => k "k-verlaengern" "Offen: Auf Ansuchen\nkann die Schulleitung\nein weiteres Jahr\nbewilligen (nicht über\ndie 2 Jahre für die 1.\nKlasse hinaus). Jetzt\nansuchen." "NOR40212102" (linkD `verlaengerungMoeglich)
  | .nichtWiederholen => k "k-nicht" "Nicht wiederholen: Die\nHöchstdauer wäre\nüberschritten, der\nSchulbesuch endet.\nLassen Sie die Zählung\nprüfen (Ausnahmen bei\nÜbertritt aus anderen\nSchulen)." "NOR40247615" (linkD `hoechstdauerReicht)
  | .wdhOffen => k "k-wdh-offen" "Offen: Fragen Sie\nin der Schule. Wer\nnoch nicht\nentschieden hat:\nauch gegen das\nNicht-Aufsteigen\nkann man in 5 Tagen\nWiderspruch erheben\n(Bild 7)." "NOR40245004" (linkA `wiederholung)
  | .fwNein => k "k-fw-nein" "Nicht möglich:\nFreiwillig wiederholen\ngeht nur einmal und\nnicht in der letzten\nKlasse einer Schulart." "NOR40245004" (linkW `Freiwillig.bewilligen)
  | .fwKeinAnspruch => k "k-fw-kein" "Kein Anspruch auf eine\nBewilligung. Fragen\nSie trotzdem in der\nSchule, welche Wege es\nnoch gibt." "NOR40245004" (linkW `Freiwillig.bewilligen)
  | .fwJa => k "k-fw-ja" "Sie können ansuchen:\nDie Klassenkonferenz\nmuss bewilligen. Sie\ndürfen trotzdem auch\naufsteigen.\n(Höchstdauer\nbeachten.)" "NOR40245004" (linkW `Freiwillig.bewilligen)
  | .fwOffen => k "k-fw-offen" "Offen: Sprechen Sie\nmit dem\nKlassenvorstand und\nstellen Sie das\nAnsuchen. Die\nKlassenkonferenz\nentscheidet." "NOR40245004" (linkW `Freiwillig.bewilligen)
  | .andereEntscheidung => k "k-andere-entscheidung" "Offen: Gegen manche\nanderen Entscheidungen\ngibt es auch den\nWiderspruch (5 Tage),\ngegen andere nicht.\nSofort in der Schule\nfragen und schriftlich\nbei der Schule\neinbringen." "NOR40256599" (linkF `anfechtbar)
  | .beschwerde5 => k "k-b5" "Beschwerde beim\nVerwaltungsgericht\nbinnen 5 Tagen ab\nZustellung, bei der\nBehörde, die den\nBescheid erlassen hat.\nSofort! Unter 18 durch\ndie Eltern. Bis zur\nEntscheidung dürfen\nSie in die nächste\nStufe." "NOR40273733" (linkE `beschwerdefrist)
  | .beschwerde2 => k "k-b2" "Beschwerde beim\nVerwaltungsgericht\nbinnen 2 Wochen ab\nZustellung, bei der\nBehörde, die den\nBescheid erlassen hat.\nUnter 18 durch die\nEltern. Bis zur\nEntscheidung dürfen\nSie in die nächste\nStufe." "NOR40273733" (linkE `beschwerdefrist)
  | .warten => k "k-warten" "Gilt nur bei einem\nrechtzeitigen und\nrichtigen Widerspruch:\nDie Entscheidung der\nSchule gilt nicht\nmehr. Sie dürfen die\nnächste Stufe\nbesuchen. Die Behörde\nsoll in 2 Wochen mit\nBescheid entscheiden.\nDann läuft eine kurze\nFrist für die\nBeschwerde: aufpassen." "NOR40273733" (linkE `behoerdenfrist)
  | .widersprechen => k "k-widersprechen" "Sofort schriftlich\nWiderspruch bei der\nSchule, nicht per\nE-Mail, mit\nBestätigung des\nEingangs. Unter 18\nbringen ihn die Eltern\nein. Sie dürfen dann\ndie nächste Stufe\nbesuchen, bis\nentschieden ist." "NOR40256599" (linkF `zulaessigkeit)
  | .spaet => k "k-spaet" "Wahrscheinlich zu\nspät. Trotzdem sofort\neinbringen, wenn die\nSchule eine längere\nFrist genannt hat, der\n5. Tag ein Karfreitag\nwar, die Eltern (bei\nunter 18) nichts\nNachweisliches\nbekommen haben (App\nzählt nicht) oder Sie\neine Ausfertigung\nverlangt haben (ob\ndann neu gerechnet\nwird, offen)." "NOR40256599" (linkF `zulaessigkeit)
  | .wOffen7 => k "k-w-offen" "Offen: Fragen Sie\nsofort in der Schule\noder bei der\nBildungsdirektion, was\nSie schon bekommen\nhaben. Die Frist\nläuft." "NOR40273733" (linkE `beschwerdefrist)

/-! ## Die Zeichnungen -/

def diagramm1a : Diagramm := zeichnen "Bild 1a: Welche Schule?\nUnsicher bei Ausland? Weiter und in der Schule fragen." Blatt.kasten bild1a
def diagramm1b : Diagramm := zeichnen "Bild 1b: Praktikum, Ausland, Semester\nUnsicher bei Ausland? Weiter und nachfragen." Blatt.kasten bild1b
def diagramm2a : Diagramm := zeichnen "Bild 2a: Jahreszeugnis\nUnsicher? Zeugnis ansehen, im Zweifel fragen." Blatt.kasten bild2a
def diagramm2b : Diagramm := zeichnen "Bild 2b: Niveau und Zahl der Fünfer\nUnsicher? Zeugnis ansehen." Blatt.kasten bild2b
def diagramm2c : Diagramm := zeichnen "Bild 2c: Ein „Nicht genügend“\nUnsicher? Im Zweifel in der Schule fragen." Blatt.kasten bild2c
def diagramm3a : Diagramm := zeichnen "Bild 3a: Semestrierte Oberstufe\nSchon abgelegte Semesterprüfungen mitzählen." Blatt.kasten bild3a
def diagramm3b : Diagramm := zeichnen "Bild 3b: Ein betroffenes Fach\nUnsicher? In der Schule fragen." Blatt.kasten bild3b
def diagramm3c : Diagramm := zeichnen "Bild 3c: Zwei betroffene Fächer\nUnsicher? In der Schule fragen." Blatt.kasten bild3c
def diagramm4a : Diagramm := zeichnen "Bild 4a: Wiederholungsprüfung\nUnsicher? Sofort in der Schule fragen." Blatt.kasten bild4a
def diagramm4b : Diagramm := zeichnen "Bild 4b: Antritt und Termin\nUnsicher? Sofort in der Schule fragen." Blatt.kasten bild4b
def diagramm4c : Diagramm := zeichnen "Bild 4c: Letzte Klasse\nUnsicher? Sofort in der Schule fragen." Blatt.kasten bild4c
def diagramm5a : Diagramm := zeichnen "Bild 5a: Muss oder darf ich wiederholen?\nUnsicher? In der Schule fragen." Blatt.kasten bild5a
def diagramm5b : Diagramm := zeichnen "Bild 5b: Höchstdauer\nRegeln unter den Bildern." Blatt.kasten bild5b
def diagramm6 : Diagramm := zeichnen "Bild 6: Freiwillig wiederholen\n(wer aufsteigen darf)\nUnsicher? Ansuchen und nachfragen." Blatt.kasten bild6
def diagramm7a : Diagramm := zeichnen "Bild 7a: Entscheidung und Beschwerde\nUnter 18 bringen die Eltern alles ein." Blatt.kasten bild7a
def diagramm7b : Diagramm := zeichnen "Bild 7b: Widerspruch\nUnsicher bei der Frist? Sofort einbringen." Blatt.kasten bild7b

/-! ## Vergleich mit dem Modell -/

open Aufsteigen AufsteigenSonderfaelle

/-- Die Lage in Bild 1 für eine allgemeine Schule ab der 3. Stufe ohne Deutschförderung oder Förderbedarf: nur Praktikum, Auslandsaufenthalt und Semester zählen. -/
def lage1 (pflege nachgewiesen befreit ausl semester : Bool) : Lage1 :=
  { schug := .ja, stufe12 := .nein, deutsch := .nein, sonder := .nein,
    praktikumFehlt := .ofBool (!nachgewiesen), befreit := .ofBool (befreit && !pflege), ausland := .ofBool ausl, semestriert := .ofBool semester }

/-- **Satz (Praktikum):** Bild 1 endet genau dann bei ‚kein Aufsteigen‘, wenn § 25 Abs 8 das Aufsteigen verneint. Sonst führt es zum Auslandsjahr oder weiter. -/
theorem eingang_praktikum_wie_modell : ∀ pflege nachgewiesen befreit ausl semester : Bool,
    auswerten (lage1 pflege nachgewiesen befreit ausl semester) bild1 =
      if praktikum pflege nachgewiesen befreit = .keine then (if ausl then .ausland else if semester then .weiterSemester else .weiterZeugnis) else .praktikum := by
  decide

/-- **Satz (Volksschule):** In den ersten beiden Stufen ohne Deutschförderung endet Bild 1 bei ‚Aufsteigen‘, mit den Bedingungen für die zweite Stufe, die das Modell rechnet; mit Deutschförderung bleibt es offen. -/
theorem eingang_volksschule_wie_modell (d : Bool) :
    auswerten { lage1 false true false false false with stufe12 := .ja, deutsch := .ofBool d } bild1 = (if d then .deutsch else .anfang) ∧
    volksschulanfang .erste false 3 .nein .nein = some .ja ∧ volksschulanfang .zweite false 2 .nein .ja = some .nein ∧ volksschulanfang .erste true 3 .nein .nein = none := by
  cases d <;> decide

/-- Die Antworten in Bild 2 zu einem Jahreszeugnis, das keine Sonderregel hat. -/
def lage2 (ctx : Kontext) (z : Zeugnis) : Lage2 :=
  { beurteilt := .ofBool (alleBeurteilt z), nachtragOffen := .nein, hoeheresNiveau := .nein, anzahl := some (anzahlNG z)
    wdhBefriedigend := .ofBool (match nichtGenuegend z with | [g] => ctx.wiederholt && g.vorWiederholungMindestensBefriedigend | _ => false)
    vorjahr := .ofBool (match nichtGenuegend z with | [g] => g.ngImVorjahr | _ => false)
    hoehereStufe := .ofBool (match nichtGenuegend z with | [g] => g.inHoehererStufe || ctx.berufsschule | _ => false) }

/-- Das Ergebnis von Bild 2 sagt dasselbe wie `aufsteigen` mit und ohne Zustimmung der Klassenkonferenz. -/
def passt2 (ctx : Kontext) (z : Zeugnis) : Blatt → Prop
  | .ja => aufsteigen ctx z false = .erfolgreich
  | .jaWiederholer => aufsteigen ctx z false = .berechtigtTrotzNGWiederholer
  | .konferenz => aufsteigen ctx z false = .nichtBerechtigt ∧ aufsteigen ctx z true = .berechtigtMitEinemNG
  | .nichtBeurteilt | .zwei | .neinVorjahr | .neinFach => aufsteigen ctx z true = .nichtBerechtigt
  | _ => False

/-- Antwort mit null „Nicht genügend“. -/
private theorem anzahlNG_nil (z : Zeugnis) (h : nichtGenuegend z = []) : anzahlNG z = 0 := by simp [anzahlNG, h]

/-- **Satz:** Für jedes Jahreszeugnis einer gedeckten Schulform (Volksschule 3 und 4 oder ganzjährige Sekundarstufe ohne Leistungsniveaus) sagt Bild 2 dasselbe wie das Modell. -/
theorem zeugnis_wie_modell (ctx : Kontext) (z : Zeugnis) (hf : ctx.gedeckt = true) : passt2 ctx z (auswerten (lage2 ctx z) bild2) := by
  by_cases hb : alleBeurteilt z = true
  · match h : nichtGenuegend z with
    | [] =>
      have h0 := anzahlNG_nil z h
      simp [lage2, hb, h, h0, bild2, bild2a, bild2b, bild2c, einsetzen, auswerten, Baum.fragen2, Baum.fragen3, drei, stelle, Frage.janein, Frage.dreifach, anzahlFrage, passt2, aufsteigen, hf, Wertung.ofBool]
    | [g] =>
      have h1 : anzahlNG z = 1 := by simp [anzahlNG, h]
      generalize hw : (ctx.wiederholt && g.vorWiederholungMindestensBefriedigend) = w
      generalize hv : g.ngImVorjahr = v
      generalize hh : (g.inHoehererStufe || ctx.berufsschule) = s
      have hl : lage2 ctx z = { beurteilt := .ja, nachtragOffen := .nein, hoeheresNiveau := .nein, anzahl := some 1, wdhBefriedigend := .ofBool w, vorjahr := .ofBool v, hoehereStufe := .ofBool s } := by
        simp [lage2, hb, h, h1, hw, hv, hh, Wertung.ofBool]
      have e1 : abs1Satz3 ctx z = w := by simp [abs1Satz3, h, hb, hw]
      have e2 : ∀ k, abs2 ctx z k = (!v && s && k) := by intro k; simp [abs2, h, hb, hv, hh]
      rw [hl]
      cases w <;> cases v <;> cases s <;>
        simp [bild2, bild2a, bild2b, bild2c, einsetzen, auswerten, Baum.fragen2, Baum.fragen3, drei, stelle, Frage.janein, Frage.dreifach, anzahlFrage, passt2, aufsteigen, hf, hb, h, e1, e2, Wertung.ofBool]
    | a :: b :: r =>
      have h2 : anzahlNG z = r.length + 2 := by simp [anzahlNG, h]
      have hm : min (r.length + 2) 2 = 2 := by omega
      simp [lage2, hb, h2, bild2, bild2a, bild2b, bild2c, einsetzen, auswerten, Baum.fragen2, Baum.fragen3, drei, stelle, Frage.janein, Frage.dreifach, anzahlFrage, passt2, aufsteigen, abs1Satz3, abs2, hf, h, Wertung.ofBool, hm]
  · have hb' : alleBeurteilt z = false := by cases e : alleBeurteilt z <;> simp_all
    simp [lage2, hb', bild2, bild2a, bild2b, bild2c, einsetzen, auswerten, Baum.fragen2, Baum.fragen3, drei, stelle, Frage.janein, Frage.dreifach, passt2, aufsteigen, abs1Satz3, abs2, hf, Wertung.ofBool]

/-- **Satz (höheres Niveau):** Bei einem „Nicht genügend“ im höheren Niveau endet Bild 2 bei ‚hindert nicht‘, und ohne weitere Fünfer steigt man nach dem Modell auf. -/
theorem zeugnis_hoeheres_niveau :
    auswerten { lage2 ahs lauterGenuegend with hoeheresNiveau := .ja } bild2 = .hoeher ∧ fuenferImHoeherenNiveau ahs lauterGenuegend false = .ja ∧
    fuenferImHoeherenNiveau ahs einFuenfer true = .offen := by
  decide

/-- Die Antworten in Bild 3 zu den Fächern der semestrierten Oberstufe. -/
def lage3 (fs : List Semesterfach) : Lage3 :=
  { festlegung := .nein, anzahl := some ((fs.map Semesterfach.negative).sum)
    fachOk := .ofBool ((fs.filter (fun f => decide (0 < f.negative))).all fun f => f.inHoehererStufe && !f.vorigesJahrNegativ) }

/-- **Satz:** Für alle Fächerlisten sagt Bild 3 dasselbe wie § 25 Abs 10: ‚darf‘ heißt `ja`, was immer die Konferenz sagt, ‚nicht‘ heißt `nein`, die Konferenzfrage heißt: nur mit Zustimmung. -/
theorem semester_wie_modell (fs : List Semesterfach) (k : Wertung) (einmal : Bool) :
    (match auswerten (lage3 fs) bild3 with
      | .sJa | .sEinsJa => semestriert fs k einmal = .ja
      | .sNein | .sDrei => semestriert fs k einmal = .nein
      | .sKonferenz => semestriert fs .ja false = .ja ∧ semestriert fs .nein false = .nein
      | _ => False) := by
  generalize hn : (fs.map Semesterfach.negative).sum = n
  generalize hm : ((fs.filter (fun f => decide (0 < f.negative))).all fun f => f.inHoehererStufe && !f.vorigesJahrNegativ) = m
  have hs : ∀ (k : Wertung) (e : Bool), semestriert fs k e =
      (if n = 0 then .ja else if !m || decide (2 < n) then .nein else if n = 1 then .ja else Wertung.und k (if e then .offen else .ja)) := by
    intro k e
    simp only [semestriert, hn, hm]
  have hl : lage3 fs = { festlegung := .nein, anzahl := some n, fachOk := .ofBool m } := by simp [lage3, hn, hm]
  rw [hl]
  match n with
  | 0 => cases m <;> simp [bild3, bild3a, bild3b, bild3c, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, hs, Wertung.ofBool]
  | 1 => cases m <;> simp [bild3, bild3a, bild3b, bild3c, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, hs, Wertung.ofBool]
  | 2 => cases m <;> cases k <;> simp [bild3, bild3a, bild3b, bild3c, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, hs, Wertung.ofBool, Wertung.und]
  | n + 3 =>
    have hmin : min (n + 3) 3 = 3 := by omega
    cases m <;> simp [bild3, bild3a, bild3b, bild3c, einsetzen, auswerten, Baum.fragen3, drei, stelle, Frage.dreifach, anzahlFrage, hs, Wertung.ofBool, hmin]

/-! ### Bild 4 -/

open Wiederholungspruefung

/-- **Satz:** Die Blätter von Bild 4 zur Zulassung stimmen mit § 23: ein oder zwei zählende Fünfer `ja`, drei oder mehr nur mit hinderndem Wechsel, Grundschule keine, Nachtragsprüfung sperrt das Fach. -/
theorem pruefung_wie_modell (l u : Bool) :
    zulassung .andere l u [beispielFuenfer] = .ja ∧ zulassung .andere l u [beispielFuenfer, beispielFuenfer] = .ja ∧
    zulassung .andere l false [beispielFuenfer, beispielFuenfer, beispielFuenfer] = .zuVieleFuenfer ∧
    zulassung .andere false true [beispielFuenfer, beispielFuenfer, { beispielFuenfer with hindertUebertritt := false }] = .nurFuerUebertritt ∧
    zulassung .grundschule l false [beispielFuenfer] = .nichtInDieserKlasse ∧
    fachMoeglich l .ja { beispielFuenfer with ausNachtragspruefung := true } = .nein ∧
    (auswerten { semestriert := .nein, grundschule := .nein, anzahl := some 2, uebertritt := .nein, nachtrag := .nein, verhindert := .nein, guterGrund := .nein, matura := .nein } bild4 = .wJa) ∧
    (auswerten { semestriert := .nein, grundschule := .nein, anzahl := some 3, uebertritt := .nein, nachtrag := .nein, verhindert := .nein, guterGrund := .nein, matura := .nein } bild4 = .wzuViele) := by
  cases l <;> cases u <;> decide

/-- **Satz:** Der neue Termin bei gerechtfertigter Verhinderung liegt höchstens am 30. November des Folgejahres, wie der Kasten sagt. -/
theorem neuer_termin_bis_november :
    neuerTerminZulaessig .ja false 2027 ⟨2027, 11, 30⟩ = .ja ∧ neuerTerminZulaessig .ja false 2027 ⟨2027, 12, 1⟩ = .nein ∧
    neuerTerminZulaessig .nein false 2027 ⟨2027, 11, 30⟩ = .offen ∧ neuerTerminZulaessig .ja true 2027 ⟨2027, 11, 30⟩ = .offen ∧
    auswerten { semestriert := .nein, grundschule := .nein, anzahl := some 1, uebertritt := .nein, nachtrag := .nein, verhindert := .ja, guterGrund := .ja, matura := .nein } bild4 = .neuerTermin := by
  decide +kernel

/-! ### Bild 5 und 6 -/

open Wiederholen Schuldauer

/-- **Satz:** Bild 5 folgt § 27 Abs 1 und 3, § 33 Abs 2 lit f und § 82a: vier Fünfer in der ersten Klasse enden nur mit freien Plätzen nicht, sonst darf wiederholt werden, solange die Höchstdauer reicht. -/
theorem wiederholen_wie_modell (platz ueber : Bool) :
    auswerten { berechtigt := .nein, vierErste := .ja, platz := .ofBool platz, pflichtschule := .nein, ueberschritten := .ofBool ueber, verlaengerbar := .nein } bild5 =
      (if endetNachErsterStufe true true 4 (.ofBool platz) = .ja then .vier else if ueber then .nichtWiederholen else .darfWiederholen) ∧
    wiederholung .nichtBerechtigt ueber = (if ueber then .verbotenHoechstdauer else .darfWiederholen) ∧
    auswerten { berechtigt := .ja, vierErste := .nein, platz := .nein, pflichtschule := .nein, ueberschritten := .nein, verlaengerbar := .nein } bild5 = .zuBild6 := by
  cases platz <;> cases ueber <;> decide

/-- **Satz:** Bild 6 sagt ‚Ansuchen mit Anspruch‘ genau dann, wenn § 27 Abs 2 die Bewilligung verlangt (außerhalb der semestrierten Oberstufe und bei berechtigtem Aufsteigen, Höchstdauer gewahrt). -/
theorem freiwillig_wie_modell : ∀ letzte schon grund folgen : Bool,
    (auswerten { semestriert := .nein, semesterBedingungen := .nein, grenze := .ofBool (letzte || schon), grund := .ofBool grund, folgenUndDauer := .ofBool folgen } bild6 = .fwJa) ↔
      Freiwillig.bewilligen ⟨true, false, .ofBool folgen, .ofBool grund, .ofBool folgen, .ofBool folgen, letzte, schon, !folgen⟩ = .ja ∧ grund = true := by
  decide

/-- **Satz:** In der semestrierten Oberstufe zählen weder der Grund des Rückstands noch die letzte Klasse noch eine frühere freiwillige Wiederholung. -/
theorem freiwillig_semestriert :
    auswerten { semestriert := .ja, semesterBedingungen := .ja, grenze := .ja, grund := .nein, folgenUndDauer := .nein } bild6 = .fwJa ∧
    Freiwillig.bewilligen ⟨true, true, .ja, .nein, .ja, .ja, true, true, false⟩ = .ja := by
  decide

/-! ### Bild 7 -/

open Widerspruch Entscheidungsfristen

/-- **Satz:** Die Fristen im Bild stammen aus dem Modell: fünf Tage Widerspruch (§ 71 Abs 1), Beschwerde zwei Wochen, nach Wiederholungsprüfungen fünf Tage (§ 73 Abs 5), Behörde zwei Wochen (Abs 4). -/
theorem widerspruch_fristen_wie_modell (d : Grundlagen.Datum) :
    fristende d = Grundlagen.Fristende.Regel.art5.ende Grundlagen.Fristende.argKalender (d.toTag + 5) ∧
    beschwerdefrist (.schule .nichtAufsteigenKonferenz) = .wochen 2 ∧ beschwerdefrist (.schule .nichtAufsteigenNachWH) = .tage 5 ∧
    behoerdenfrist (.widerspruch (.schule .nichtAufsteigenKonferenz)) = .wochen 2 := by
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> decide

/-- **Satz:** Ein nicht angefochtener oder verspäteter Widerspruch: Wer in der Frist ist, landet bei ‚sofort widersprechen‘, wer unsicher ist, ebenfalls. -/
theorem widerspruch_weg :
    auswerten ⟨.ja, .nein, .nein, .nein, .ja⟩ bild7 = .widersprechen ∧ auswerten ⟨.ja, .nein, .nein, .nein, .offen⟩ bild7 = .widersprechen ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ bild7 = .spaet ∧ auswerten ⟨.ja, .nein, .nein, .ja, .nein⟩ bild7 = .warten ∧
    auswerten ⟨.ja, .ja, .ja, .nein, .nein⟩ bild7 = .beschwerde5 ∧ auswerten ⟨.ja, .ja, .nein, .nein, .nein⟩ bild7 = .beschwerde2 := by
  decide

/-- **Satz (§ 71 Abs 1 und 2):** ‚Warten‘ in Bild 7 setzt voraus, was das Modell für einen zulässigen Widerspruch verlangt: rechtzeitig, schriftlich, nicht per E-Mail und bei der Schule. Ein E-Mail oder ein verspäteter Eingang ist nicht zulässig. -/
theorem warten_wie_modell :
    zulaessigkeit .nichtAufsteigenKonferenz { beginn := ⟨2026, 7, 3⟩, eingang := ⟨2026, 7, 6⟩ } = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenKonferenz { beginn := ⟨2026, 7, 3⟩, eingang := ⟨2026, 7, 6⟩, perEMail := true } = .formfehler ∧
    zulaessigkeit .nichtAufsteigenKonferenz { beginn := ⟨2026, 7, 3⟩, eingang := ⟨2026, 7, 14⟩ } = .verfristet ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .nein⟩ bild7 = .warten ∧ auswerten ⟨.ja, .nein, .nein, .offen, .offen⟩ bild7 = .widersprechen := by
  decide +kernel

/-! ## Die Zeichnung -/

/-- **Satz:** Jedes Ergebnis jedes Bildes ist durch Antworten erreichbar. -/
theorem aufsteigen_jedes_blatt :
    (([⟨.ja, .ja, .ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .offen⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .offen, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja, .offen, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩] : List Lage1).map (auswerten · bild1)) =
      [.deutsch, .anfang, .sonder, .ausland, .weiterSemester, .weiterZeugnis, .semesterOffen, .schuleOffen, .praktikum, .praktikumOffen, .andereSchule] ∧
    (([⟨.ja, .nein, .ja, some 0, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, some 0, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, some 1, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, some 1, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, some 1, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, some 1, .nein, .nein, .nein⟩, ⟨.nein, .offen, .nein, some 0, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, some 2, .nein, .nein, .nein⟩, ⟨.ja, .nein, .offen, some 0, .nein, .nein, .nein⟩, ⟨.nein, .ja, .nein, some 0, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, some 0, .nein, .nein, .nein⟩] : List Lage2).map (auswerten · bild2)) =
      [.hoeher, .ja, .jaWiederholer, .neinVorjahr, .konferenz, .neinFach, .zeugnisOffen, .zwei, .hoeherOffen, .nachtrag, .nichtBeurteilt] ∧
    (([⟨.ja, some 0, .nein⟩, ⟨.nein, some 0, .nein⟩, ⟨.nein, some 1, .ja⟩, ⟨.nein, some 1, .nein⟩, ⟨.nein, some 1, .offen⟩, ⟨.nein, some 2, .ja⟩, ⟨.nein, some 3, .nein⟩] : List Lage3).map (auswerten · bild3)) =
      [.sFestlegung, .sJa, .sEinsJa, .sNein, .sOffen, .sKonferenz, .sDrei] ∧
    (([⟨.ja, .nein, some 0, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .ja, some 0, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, some 0, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, some 1, .nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, some 1, .nein, .nein, .ja, .ja, .nein⟩, ⟨.nein, .nein, some 1, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, some 1, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, some 1, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, some 1, .nein, .nein, .nein, .nein, .offen⟩, ⟨.nein, .nein, some 1, .nein, .offen, .nein, .nein, .nein⟩, ⟨.nein, .nein, some 3, .ja, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, some 3, .nein, .nein, .nein, .nein, .nein⟩] : List Lage4).map (auswerten · bild4)) =
      [.semesterPruefung, .keineInKlasse, .keinFuenfer, .wNachtrag, .neuerTermin, .unentschuldigt, .wMatura, .wJa, .wOffen, .wNachtragOffen, .wuebertritt, .wzuViele] ∧
    (([⟨.ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja, .ja⟩, ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja, .offen⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.nein, .ja, .offen, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein, .nein⟩] : List Lage5).map (auswerten · bild5)) =
      [.zuBild6, .verlaengern, .nichtWiederholen, .wdhOffen, .darfWiederholen, .vier, .vierOffen, .pflichtschule] ∧
    (([⟨.nein, .nein, .nein, .ja, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .offen⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩] : List Lage6).map (auswerten · bild6)) =
      [.fwJa, .fwKeinAnspruch, .fwOffen, .fwNein] ∧
    (([⟨.ja, .ja, .ja, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .offen, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩] : List Lage7).map (auswerten · bild7)) =
      [.beschwerde5, .beschwerde2, .warten, .widersprechen, .spaet, .wOffen7, .andereEntscheidung] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘, zu dem eine Antwort führt, steht in einem Bild. -/
theorem aufsteigen_offen_sichtbar : offeneGezeichnet Blatt.kasten [bild1a] = true ∧
    offeneGezeichnet Blatt.kasten [bild1b] = true ∧
    offeneGezeichnet Blatt.kasten [bild2a] = true ∧
    offeneGezeichnet Blatt.kasten [bild2b] = true ∧
    offeneGezeichnet Blatt.kasten [bild2c] = true ∧
    offeneGezeichnet Blatt.kasten [bild3a] = true ∧
    offeneGezeichnet Blatt.kasten [bild3b] = true ∧
    offeneGezeichnet Blatt.kasten [bild3c] = true ∧
    offeneGezeichnet Blatt.kasten [bild4a] = true ∧
    offeneGezeichnet Blatt.kasten [bild4b] = true ∧
    offeneGezeichnet Blatt.kasten [bild4c] = true ∧
    offeneGezeichnet Blatt.kasten [bild5a] = true ∧
    offeneGezeichnet Blatt.kasten [bild5b] = true ∧
    offeneGezeichnet Blatt.kasten [bild6] = true ∧
    offeneGezeichnet Blatt.kasten [bild7a] = true ∧
    offeneGezeichnet Blatt.kasten [bild7b] = true := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem aufsteigen_verlinkt : [diagramm1a, diagramm1b, diagramm2a, diagramm2b, diagramm2c, diagramm3a, diagramm3b, diagramm3c, diagramm4a, diagramm4b, diagramm4c, diagramm5a, diagramm5b, diagramm6, diagramm7a, diagramm7b].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Alle Bilder sind wohlgeformt. -/
theorem aufsteigen_wohlgeformt : diagramm1a.Wohlgeformt ∧ diagramm1b.Wohlgeformt ∧ diagramm2a.Wohlgeformt ∧ diagramm2b.Wohlgeformt ∧ diagramm2c.Wohlgeformt ∧ diagramm3a.Wohlgeformt ∧ diagramm3b.Wohlgeformt ∧ diagramm3c.Wohlgeformt ∧ diagramm4a.Wohlgeformt ∧ diagramm4b.Wohlgeformt ∧ diagramm4c.Wohlgeformt ∧ diagramm5a.Wohlgeformt ∧ diagramm5b.Wohlgeformt ∧ diagramm6.Wohlgeformt ∧ diagramm7a.Wohlgeformt ∧ diagramm7b.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem aufsteigen_anfang : [diagramm1a, diagramm1b, diagramm2a, diagramm2b, diagramm2c, diagramm3a, diagramm3b, diagramm3c, diagramm4a, diagramm4b, diagramm4c, diagramm5a, diagramm5b, diagramm6, diagramm7a, diagramm7b].map (fun d => (d.knoten.filter (fun x => decide (x.art = .anfang))).map (·.id)) =
    [["schug"], ["praktikum"], ["beurteilt"], ["hoeher"], ["wdh"], ["festlegung"], ["fach1"], ["fach2"], ["semOb"], ["nachtrag"], ["matura"], ["berechtigt"], ["ueberschritten"], ["sem"], ["gegen"], ["schon"]] := by
  decide +kernel

end AustrianLawLean.SchUG.DiagrammAufsteigen
