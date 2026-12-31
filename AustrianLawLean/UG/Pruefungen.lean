import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.UG.Studium

/-!
# Prüfungen und Wiederholungen (§§ 76, 77 UG; § 66 Abs 4, § 68 Abs 1 Z 3 UG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Universitätsgesetz 2002. § 76
(`NOR40237382`), § 77 (`NOR40232368`), § 66 (`NOR40261568`), § 68 (`NOR40261569`).

Zitate:
* **§ 76 Abs 3 Satz 1 UG:** „Für Prüfungen, die in Form eines einzigen Prüfungsvorganges durchgeführt
  werden, sind Prüfungstermine jedenfalls drei Mal in jedem Semester anzusetzen, […]“
* **§ 76 Abs 4 Satz 2 UG:** „Den Studierenden, die unter den geänderten Rahmenbedingungen nicht mehr
  teilnehmen wollen, ist jedenfalls das Recht einzuräumen, sich von der betreffenden
  Lehrveranstaltung oder Prüfung abzumelden, ohne dass eine Anrechnung auf die Gesamtzahl der
  zulässigen Prüfungsantritte erfolgt.“
* **§ 77 Abs 1 Satz 1 und 2 UG:** „Die Studierenden sind berechtigt, positiv beurteilte Prüfungen
  bis zwölf Monate nach der Ablegung, jedoch längstens bis zum Abschluss des betreffenden
  Studienabschnittes oder bis zum Abschluss des betreffenden Studiums einmal zu wiederholen. Die
  positiv beurteilte Prüfung wird mit dem Antreten zur Wiederholungsprüfung nichtig.“
* **§ 77 Abs 2 UG:** „Die Studierenden sind berechtigt, negativ beurteilte Prüfungen dreimal zu
  wiederholen. Auf die Zahl der zulässigen Prüfungsantritte sind alle Antritte für dieselbe Prüfung
  an derselben Universität und bei gemeinsam eingerichteten Studien an allen beteiligten
  Bildungseinrichtungen anzurechnen. In der Satzung ist festzulegen, ob und wie viele weitere
  Prüfungswiederholungen zulässig sind. Bei negativer Beurteilung der letzten Wiederholung der
  letzten Prüfung des Studiums sind die Studierenden berechtigt, diese ein weiteres Mal zu
  wiederholen.“
* **§ 77 Abs 3 UG:** „Ab der dritten Wiederholung einer Prüfung ist diese kommissionell abzuhalten,
  wenn die Prüfung in Form eines einzigen Prüfungsvorganges durchgeführt wird. Auf Antrag der oder
  des Studierenden gilt dies auch ab der zweiten Wiederholung.“
* **§ 77 Abs 5 UG:** „Die Festlegung von Fristen und die Verpflichtung zur Ablegung von
  Lehrveranstaltungsprüfungen als Voraussetzung für die Wiederholung von Prüfungen sind
  unzulässig.“
* **§ 66 Abs 4 UG:** „Die Zulassung zum Studium erlischt, wenn die oder der Studierende bei einer
  für sie oder ihn im Rahmen der Studieneingangs- und Orientierungsphase vorgeschriebenen Prüfung
  auch bei der letzten Wiederholung negativ beurteilt wurde.“
* **§ 68 Abs 1 Z 3 UG:** „[…] 3. bei einer für ihr oder sein Studium vorgeschriebenen Prüfung auch
  bei der letzten zulässigen Wiederholung negativ beurteilt wurde und diese Prüfung nicht gemäß § 79
  Abs. 1 aufgehoben worden ist, wobei sich die Zahl der zulässigen Wiederholungen nach den
  Prüfungsantritten an der jeweiligen Universität und bei gemeinsam eingerichteten Studien nach den
  Prüfungsantritten an den beteiligten Bildungseinrichtungen in allen Studien bemisst […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Vier Antritte, nicht drei (`grundregel_vier_antritte`):** „Dreimal wiederholen“ heißt vier
  Antritte insgesamt: der erste und drei Wiederholungen. Erst der vierte negative Antritt beendet
  nach der Grundregel das Studium (§ 68 Abs 1 Z 3); die Satzung kann mehr erlauben.
* **Letzte Prüfung des Studiums: ein Antritt mehr (`letzte_pruefung_ein_antritt_mehr`).**
* **Antritte gelten je Universität, nicht je Studium (`antritte_nur_an_derselben_universitaet`,
  `studienwechsel_behaelt_antritte`):** Wer das Studium wechselt, aber dieselbe Prüfung an derselben
  Universität weiter ablegen muss (etwa ein gemeinsames Fach), nimmt die bisherigen Antritte mit.
  Antritte an einer anderen Universität zählen nicht (außer bei gemeinsam eingerichteten Studien,
  nicht modelliert).
* **Kommission ab der dritten Wiederholung, auf Antrag ab der zweiten (`kommission_nach_zahl`).**
  Das gilt nur bei Prüfungen in einem einzigen Prüfungsvorgang (§ 77 Abs 3), nicht bei
  Lehrveranstaltungen mit fortlaufender Leistungsbeurteilung.
* **Mehr Spielraum nie weniger (`mehr_satzung_nie_frueher_erloschen`):** Je mehr weitere
  Wiederholungen die Satzung zulässt, desto später erlischt die Zulassung.

**Annahmen:** (1) Die Satzung wirkt nur als Zahl `weitere` zusätzlicher Wiederholungen. (2) Die
Zahl der Antritte wird vom Aufrufer als Zahl der bisherigen negativen Antritte übergeben; die
Abmeldung nach § 76 Abs 4 zählt nicht mit. (3) Die Aufhebung der Prüfung nach § 79 Abs 1 ist ein
Parameter der Lage (`aufgehoben`).

## Nicht modelliert

* @nicht-modelliert 20002128/p76/abs1: Lehrveranstaltungsverzeichnis, Pflicht der Universität.
* @nicht-modelliert 20002128/p76/abs2: Ankündigungen vor Semesterbeginn, Pflicht der Lehrveranstaltungsleitung.
* @nicht-modelliert 20002128/p76/abs3/satz2: Bedachtnahme bei der Terminplanung, ohne Kriterium.
* @nicht-modelliert 20002128/p76/abs4/satz1: Bekanntgabe geänderter Rahmenbedingungen, Informationspflicht.
* @nicht-modelliert 20002128/p76/abs4/satz2: Abmeldung ohne Anrechnung: der Aufrufer übergibt eine solche Abmeldung nicht als Antritt.
* @nicht-modelliert 20002128/p76/abs5: Aufbau der pädagogisch-praktischen Studien.
* @nicht-modelliert 20002128/p77/abs5: Unzulässigkeit von Fristen und Prüfungsvoraussetzungen, Vorgabe für die Satzung.

* Gemeinsam eingerichtete Studien (Antritte an allen beteiligten Einrichtungen), § 79 (Aufhebung
  von Prüfungen wegen schwerer Mängel oder Täuschung), § 78 (Anerkennung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 77 UG, § 66 Abs 4, § 68 Abs 1 Z 3 UG | `grundregel_vier_antritte`, `letzte_pruefung_ein_antritt_mehr`, `antritte_nur_an_derselben_universitaet`, `kommission_nach_zahl`

namespace AustrianLawLean.UG.Pruefungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## Zulässige Antritte -/

/-- Die Satzung der Universität (§ 77 Abs 2 Satz 3): Zahl weiterer zulässiger Wiederholungen über
    die drei des Gesetzes hinaus. Parameter, nicht aus dem Gesetz. -/
structure Satzung where
  weitere : Nat := 0
  deriving DecidableEq, Repr

/-- § 77 Abs 2 Satz 1, 3 und 4: Zulässige Wiederholungen einer negativ beurteilten Prüfung: drei,
    plus weitere nach der Satzung, plus eine für die letzte Prüfung des Studiums.
    * @key 20002128/p77/abs2/satz1
    * @key 20002128/p77/abs2/satz3
    * @key 20002128/p77/abs2/satz4 -/
def zulaessigeWiederholungen (s : Satzung) (letztePruefung : Bool) : Nat :=
  3 + s.weitere + (if letztePruefung then 1 else 0)

/-- Zulässige Antritte insgesamt: der erste und alle Wiederholungen. -/
def zulaessigeAntritte (s : Satzung) (letztePruefung : Bool) : Nat :=
  1 + zulaessigeWiederholungen s letztePruefung

/-! ## Antritte zählen (§ 77 Abs 2 Satz 2) -/

/-- Ein Antritt zu einer Prüfung. -/
structure Antritt where
  /-- Nummer der Universität (die Zahl ist nur eine Kennung). -/
  universitaet : Nat
  negativ : Bool
  deriving DecidableEq, Repr

/-- § 77 Abs 2 Satz 2: Zahl der negativen Antritte für dieselbe Prüfung an derselben Universität.
    Abmeldungen nach § 76 Abs 4 werden vom Aufrufer nicht als Antritt übergeben.
    * @key 20002128/p77/abs2/satz2 -/
def negativeAntritte (uni : Nat) (l : List Antritt) : Nat :=
  (l.filter fun a => a.negativ && decide (a.universitaet = uni)).length

/-! ## Kommission (§ 77 Abs 3) -/

/-- Ob die nächste Wiederholung kommissionell abzuhalten ist. -/
inductive Kommission where
  /-- § 77 Abs 3 greift nicht (erste Wiederholung, oder keine Prüfung in einem einzigen
      Prüfungsvorgang). -/
  | nichtVorgeschrieben
  /-- Ab der zweiten Wiederholung auf Antrag der oder des Studierenden. -/
  | aufAntrag
  /-- Ab der dritten Wiederholung zwingend. -/
  | zwingend
  deriving DecidableEq, Repr

/-- § 77 Abs 3: Kommission für die nächste Wiederholung, wenn bisher `n` negative Antritte
    vorliegen (die nächste Wiederholung ist die `n`-te). `einzigerVorgang`: die Prüfung wird in einem
    einzigen Prüfungsvorgang durchgeführt.
    * @key 20002128/p77/abs3/satz1
    * @key 20002128/p77/abs3/satz2 -/
def kommission (einzigerVorgang : Bool) (n : Nat) : Kommission :=
  if !einzigerVorgang then .nichtVorgeschrieben
  else if 3 ≤ n then .zwingend
  else if n = 2 then .aufAntrag
  else .nichtVorgeschrieben

/-! ## Lage nach einer negativen Beurteilung -/

/-- Folge einer negativen Beurteilung. -/
inductive Lage where
  /-- Eine weitere Wiederholung ist zulässig, mit Angabe zur Kommission. -/
  | wiederholungMoeglich (k : Kommission)
  /-- Alle zulässigen Antritte sind verbraucht: Die Zulassung zum Studium erlischt
      (§ 68 Abs 1 Z 3, bei der StEOP § 66 Abs 4), sofern die Prüfung nicht nach § 79 Abs 1
      aufgehoben ist. -/
  | zulassungErloschen
  /-- Die Prüfung wurde nach § 79 Abs 1 aufgehoben; die Antritte zählen nicht
      (nicht modelliert, nur der Ausgang). -/
  | aufgehoben
  deriving DecidableEq, Repr

/-- § 77 Abs 2 mit § 68 Abs 1 Z 3 und § 66 Abs 4: Lage, wenn `n` negative Antritte vorliegen
    (der letzte ist die aktuelle negative Beurteilung).
    * @key 20002128/p66/abs4
    * @key 20002128/p68/abs1/z3 -/
def nachNegativ (s : Satzung) (letztePruefung einzigerVorgang aufgehoben : Bool) (n : Nat) : Lage :=
  if aufgehoben then .aufgehoben
  else if n < zulaessigeAntritte s letztePruefung then
    .wiederholungMoeglich (kommission einzigerVorgang n)
  else .zulassungErloschen

/-- Positiv beurteilte Prüfung: Wiederholung nach § 77 Abs 1 „bis zwölf Monate nach der Ablegung“, längstens bis zum Abschluss des Studienabschnittes oder
    des Studiums, einmal. `ablegung` ist der Tag der Prüfung, `antritt` der Tag des Wiederholungsantritts. Bis zum Tag, der der Ablegung zwölf Monate
    später entspricht, `ja`; ob ein Ende an einem freien Tag rückt, sagt das UG nicht (`offen` bis zum spätesten Ende der Verschiebung).
    * @key 20002128/p77/abs1/satz1 -/
def positiveWiederholbar (k : Fristkalender) (ablegung antritt : Datum) (abgeschlossen schonWiederholt : Bool) : Wertung :=
  Wertung.und (inFristVerschiebungOffen k (ablegung.plusMonate 12) antritt) (Wertung.ofBool (!abgeschlossen && !schonWiederholt))

/-- § 77 Abs 1 Satz 2: Mit dem Antreten zur Wiederholungsprüfung wird die positiv beurteilte Prüfung nichtig. Ohne
    Antreten sagt Satz 2 nichts (`offen`).
    * @key 20002128/p77/abs1/satz2 -/
def erstePruefungNichtig (angetreten : Bool) : Wertung := if angetreten then .ja else .offen

/-! ## Praktika im Lehramt und zentrales künstlerisches Fach (§ 77 Abs 1 und 4) -/

/-- § 77 Abs 4 Satz 3: Antrag samt Nachweisen binnen zwei Wochen ab der Beurteilung. Bis zum 14. Tag `ja`, an einem
    freien Ende danach `offen`, dann `nein`. Die Fristenunterbrechung 2020 (COVID-19) ist nicht abgebildet; die Funktion
    meint die heutige Fassung.
    * @key 20002128/p77/abs4/satz3 -/
def praktikumAntragFrist (beurteilung antrag : Datum) : Wertung :=
  if Datum.lt antrag beurteilung then .offen
  else rechtzeitigMitOderOhneVerschiebung (beurteilung.plusTage 14) antrag

/-- Recht zur Wiederholung eines negativ beurteilten Praktikums. -/
inductive Praktikumsrecht where
  /-- Kein im Curriculum gekennzeichnetes, negativ beurteiltes Praktikum: Abs 4 sagt nichts. -/
  | nichtGeregelt
  | einmal
  | zweimal
  /-- Einmal jedenfalls; ob ein zweites Mal, hängt von Offenem ab. -/
  | zweiteOffen
  deriving DecidableEq, Repr

/-- § 77 Abs 4 Satz 1 bis 3: Ein im Curriculum gekennzeichnetes, negativ beurteiltes Praktikum der
    pädagogisch-praktischen Studien darf einmal wiederholt werden; ein weiteres Mal, wenn die negative Beurteilung der
    Wiederholung auf unverschuldetes Versäumen des Praktikums oder von Teilen zurückgeht (`entschuldigt`) und binnen zwei
    Wochen ab dieser Beurteilung ein Antrag (`antrag`: Tag, `none` ohne Antrag) samt Nachweisen (`nachweise`)
    eingebracht ist.
    * @key 20002128/p77/abs4/satz1
    * @key 20002128/p77/abs4/satz2 -/
def praktikumWiederholungen (gekennzeichnet negativ : Bool) (entschuldigt : Wertung) (beurteilung : Datum)
    (antrag : Option Datum) (nachweise : Bool) : Praktikumsrecht :=
  if !gekennzeichnet || !negativ then .nichtGeregelt
  else
    let antragOk := match antrag with
      | none => Wertung.nein
      | some a => Wertung.und (praktikumAntragFrist beurteilung a) (Wertung.ofBool nachweise)
    match Wertung.und entschuldigt antragOk with
    | .ja => .zweimal
    | .nein => .einmal
    | .offen => .zweiteOffen

/-- § 77 Abs 1 Satz 3: Für die im Curriculum von Lehramtsstudien gekennzeichneten Praktika gilt das Recht, eine positiv
    beurteilte Leistung zu wiederholen (Satz 1 und 2), auch. Sonst sagt Satz 3 nichts (`offen`).
    * @key 20002128/p77/abs1/satz3 -/
def praktikumPositivWiederholbar (k : Fristkalender) (gekennzeichnet : Bool) (ablegung antritt : Datum)
    (abgeschlossen schonWiederholt : Bool) : Wertung :=
  if !gekennzeichnet then .offen else positiveWiederholbar k ablegung antritt abgeschlossen schonWiederholt

/-- § 77 Abs 1 Satz 4: An den Universitäten nach § 6 Abs 1 Z 16 bis 21 dürfen zwei positiv beurteilte
    Lehrveranstaltungsprüfungen aus dem zentralen künstlerischen Fach während der gesamten Studiendauer je einmal
    wiederholt werden. `bisherWiederholtePruefungen` zählt die schon wiederholten anderen Prüfungen. Die Antwort
    `nein` heißt nur: nicht nach Satz 4; Satz 1 steht daneben.
    * @key 20002128/p77/abs1/satz4 -/
def wiederholbarNachSatz4 (kunstuniversitaet zentralesFach lehrveranstaltungspruefung positivBeurteilt
    diesePruefungSchonWiederholt : Bool) (bisherWiederholtePruefungen : Nat) : Wertung :=
  if !kunstuniversitaet || !zentralesFach || !lehrveranstaltungspruefung || !positivBeurteilt then .offen
  else Wertung.ofBool (!diesePruefungSchonWiederholt && decide (bisherWiederholtePruefungen < 2))

/-- Befund: Die zweite Wiederholung eines Praktikums gibt es nur, wenn das Versäumnis entschuldigt und der Antrag
    rechtzeitig samt Nachweisen eingebracht ist. -/
theorem praktikum_zweite_wiederholung_gdw (e : Wertung) (b : Datum) (a : Option Datum) (n : Bool) :
    praktikumWiederholungen true true e b a n = .zweimal ↔
      e = .ja ∧ ∃ d, a = some d ∧ praktikumAntragFrist b d = .ja ∧ n = true := by
  cases a with
  | none => cases e <;> simp [praktikumWiederholungen, Wertung.und]
  | some d =>
      cases e <;> cases h : praktikumAntragFrist b d <;> cases n <;>
        simp [praktikumWiederholungen, h, Wertung.und, Wertung.ofBool]

/-- Beispiele zu Praktika und zentralem künstlerischem Fach: Beurteilung am 1. März 2027. -/
example :
    praktikumWiederholungen true true .ja ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) true = .zweimal ∧
    praktikumWiederholungen true true .ja ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) true = .einmal ∧
    praktikumWiederholungen true true .ja ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) false = .einmal ∧
    praktikumWiederholungen true true .ja ⟨2027, 3, 1⟩ none true = .einmal ∧
    praktikumWiederholungen true true .nein ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) true = .einmal ∧
    praktikumWiederholungen true true .offen ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) true = .zweiteOffen ∧
    praktikumWiederholungen false true .ja ⟨2027, 3, 1⟩ none true = .nichtGeregelt ∧
    praktikumWiederholungen true false .ja ⟨2027, 3, 1⟩ none true = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu positiven Praktika und zum zentralen künstlerischen Fach. -/
example :
    praktikumPositivWiederholbar argKalender true ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ false false = .ja ∧
    praktikumPositivWiederholbar argKalender true ⟨2027, 3, 10⟩ ⟨2028, 3, 11⟩ false false = .nein ∧
    praktikumPositivWiederholbar argKalender false ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ false false = .offen ∧
    erstePruefungNichtig true = .ja ∧ erstePruefungNichtig false = .offen ∧
    wiederholbarNachSatz4 true true true true false 1 = .ja ∧ wiederholbarNachSatz4 true true true true false 2 = .nein ∧
    wiederholbarNachSatz4 true true true true true 0 = .nein ∧ wiederholbarNachSatz4 false true true true false 0 = .offen ∧
    wiederholbarNachSatz4 true false true true false 0 = .offen ∧ wiederholbarNachSatz4 true true false true false 0 = .offen ∧
    wiederholbarNachSatz4 true true true false false 0 = .offen := by
  decide +kernel

/-- Beispiele zur Frist für den Antrag: Beurteilung am Montag, 1. März 2027. -/
example :
    praktikumAntragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ praktikumAntragFrist ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    praktikumAntragFrist ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ praktikumAntragFrist ⟨2027, 3, 6⟩ ⟨2027, 3, 20⟩ = .ja ∧
    praktikumAntragFrist ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = .offen ∧ praktikumAntragFrist ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = .nein := by
  decide +kernel

/-- Prüfungstermine nach § 76 Abs 3: mindestens drei je Semester bei einzigem
    Prüfungsvorgang.
    * @key 20002128/p76/abs3/satz1 -/
def termineAusreichend (n : Nat) : Bool := decide (3 ≤ n)

/-- Beispiele: Ohne Satzungsregel hat man vier Antritte; nach dem dritten negativen Antritt ist die
    nächste (dritte) Wiederholung zwingend kommissionell, auf Antrag schon die zweite; nach dem
    vierten erlischt die Zulassung; bei der letzten Prüfung gibt es einen weiteren Antritt; mit
    Satzung (zwei weitere) sechs Antritte; Aufhebung nach § 79 Abs 1 verhindert das Erlöschen. -/
example :
    zulaessigeAntritte {} false = 4 ∧
    zulaessigeAntritte {} true = 5 ∧
    zulaessigeAntritte { weitere := 2 } false = 6 ∧
    nachNegativ {} false true false 1 = .wiederholungMoeglich .nichtVorgeschrieben ∧
    nachNegativ {} false true false 2 = .wiederholungMoeglich .aufAntrag ∧
    nachNegativ {} false true false 3 = .wiederholungMoeglich .zwingend ∧
    nachNegativ {} false false false 3 = .wiederholungMoeglich .nichtVorgeschrieben ∧
    nachNegativ {} false true false 4 = .zulassungErloschen ∧
    nachNegativ {} true true false 4 = .wiederholungMoeglich .zwingend ∧
    nachNegativ {} true true false 5 = .zulassungErloschen ∧
    nachNegativ { weitere := 2 } false true false 5 = .wiederholungMoeglich .zwingend ∧
    nachNegativ {} false true true 4 = .aufgehoben := by
  decide

/-- Beispiele für die Nebenregeln: positive Prüfung zwölf Monate lang einmal wiederholbar; drei
    Termine je Semester. -/
example :
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ false false = .ja ∧
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2028, 3, 11⟩ false false = .nein ∧
    positiveWiederholbar argKalender ⟨2027, 3, 11⟩ ⟨2028, 3, 13⟩ false false = .offen ∧
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ true false = .nein ∧
    positiveWiederholbar argKalender ⟨2027, 3, 10⟩ ⟨2027, 9, 10⟩ false true = .nein ∧
    termineAusreichend 3 = true ∧ termineAusreichend 2 = false := by
  decide

/-- Befund: Nach der Grundregel (keine weiteren Wiederholungen laut Satzung, nicht die letzte
    Prüfung) sind es vier Antritte: Nach drei negativen Antritten ist noch eine Wiederholung
    möglich, nach dem vierten erlischt die Zulassung. -/
theorem grundregel_vier_antritte (einzig : Bool) :
    nachNegativ {} false einzig false 3 ≠ .zulassungErloschen ∧
    nachNegativ {} false einzig false 4 = .zulassungErloschen := by
  cases einzig <;> decide

/-- Befund: Für die letzte Prüfung des Studiums gibt es immer genau einen Antritt mehr
    (§ 77 Abs 2 Satz 4). -/
theorem letzte_pruefung_ein_antritt_mehr (s : Satzung) :
    zulaessigeAntritte s true = zulaessigeAntritte s false + 1 := by
  simp [zulaessigeAntritte, zulaessigeWiederholungen]
  omega

/-- Befund: Antritte an einer anderen Universität zählen nicht
    (§ 77 Abs 2 Satz 2, außer bei gemeinsam eingerichteten Studien). -/
theorem antritte_nur_an_derselben_universitaet (u v : Nat) (h : u ≠ v) (l : List Antritt) :
    negativeAntritte u ({ universitaet := v, negativ := true } :: l) = negativeAntritte u l := by
  simp [negativeAntritte, Ne.symm h]

/-- Befund: Wechselt jemand das Studium und muss dieselbe Prüfung an derselben Universität
    weiter ablegen, zählt der neue Antritt zu den alten (er sieht in der Zahl wie ein weiterer
    Antritt des Altstudiums aus). -/
theorem studienwechsel_behaelt_antritte (u : Nat) (l : List Antritt) :
    negativeAntritte u ({ universitaet := u, negativ := true } :: l) = negativeAntritte u l + 1 := by
  simp [negativeAntritte]

/-- Beispiel zu `studienwechsel_behaelt_antritte`: Drei negative Antritte an Universität 1 und ein
    Antritt an Universität 2 ergeben für Universität 1 drei Antritte. -/
example :
    negativeAntritte 1 [⟨1, true⟩, ⟨1, true⟩, ⟨1, true⟩, ⟨2, true⟩, ⟨1, false⟩] = 3 ∧
    negativeAntritte 2 [⟨1, true⟩, ⟨1, true⟩, ⟨1, true⟩, ⟨2, true⟩, ⟨1, false⟩] = 1 := by
  decide

/-- Befund (Kommission): Bei einem einzigen Prüfungsvorgang ist die Wiederholung ab dem dritten
    negativen Antritt zwingend kommissionell (§ 77 Abs 3), bei weniger Antritten nie zwingend. -/
theorem kommission_nach_zahl (n : Nat) :
    (kommission true n = .zwingend ↔ 3 ≤ n) := by
  unfold kommission
  simp
  split <;> simp <;> omega

/-- Befund: Je mehr weitere Wiederholungen die Satzung zulässt, desto weniger früh erlischt die
    Zulassung: Erlischt sie bei Satzung mit `w'` weiteren, dann auch bei `w ≤ w'` weiteren. -/
theorem mehr_satzung_nie_frueher_erloschen (w w' n : Nat) (letzte einzig : Bool) (h : w ≤ w')
    (h' : nachNegativ { weitere := w' } letzte einzig false n = .zulassungErloschen) :
    nachNegativ { weitere := w } letzte einzig false n = .zulassungErloschen := by
  cases letzte <;>
  simp only [nachNegativ, zulaessigeAntritte, zulaessigeWiederholungen] at h' ⊢ <;>
  simp at h' ⊢ <;> omega

/-- Randbeispiel: Antrag am Tag der Beurteilung. -/
example : praktikumAntragFrist ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .ja := by
  decide +kernel

end AustrianLawLean.UG.Pruefungen
