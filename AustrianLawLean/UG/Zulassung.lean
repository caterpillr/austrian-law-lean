import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.UG.Studienbeitrag
import AustrianLawLean.UG.Studium

/-!
# Zulassung zum Studium, Zulassungsfristen, Meldung der Fortsetzung (§§ 60 bis 62 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026.
§ 60 (`NOR40269921`), § 61 (`NOR40232349`), § 62 (`NOR40269710`).

Fassung: RIS, Universitäts- und Hochschulstatistik- und Bildungsdokumentationsverordnung (Gesetzesnummer `20011989`), § 8
(`NOR40246705`).

Zitate:
* **§ 60 Abs 1 Satz 1 UG:** „Das Rektorat hat Personen, welche die Zulassungsvoraussetzungen erfüllen, auf Grund
  ihres Antrages mit Bescheid zum jeweiligen Studium zuzulassen.“
* **§ 61 Abs 1 Satz 4 UG:** „Für Zulassungen zu Bachelor- oder Diplomstudien endet die allgemeine Zulassungsfrist
  im Wintersemester am 5. September und im Sommersemester am 5. Februar.“
* **§ 61 Abs 2 UG (Auszug):** „Die Zulassung zu einem Bachelor- oder Diplomstudium darf in den folgenden
  Ausnahmefällen im Wintersemester bis längstens 31. Oktober und im Sommersemester bis längstens 31. März
  erfolgen:“
* **§ 8 Abs 2 Satz 1 UHSBV (Auszug):** „Die ordnungsgemäße Einzahlung des vorgeschriebenen Betrages (Studienbeitrag,
  Studierendenbeitrag samt allfälliger Sonderbeiträge) bewirkt an jener Universität oder Pädagogischen Hochschule,
  auf deren Studienbeitragskonto sie erfolgte, die Meldung der Fortsetzung für jedes Studium“
* **§ 62 Abs 1 Satz 4 UG:** „Die Studierenden sind verpflichtet, für das Wintersemester bis 31. Oktober und für das
  Sommersemester bis 31. März der Universität, an der eine Zulassung zum Studium besteht, die Fortsetzung des
  Studiums zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 61 in dieser Fassung steht seit 28. Mai 2021 im RIS, §§ 60 und 62 seit 1. September 2025. Die Fristfunktionen
rechnen für Studienjahre ab 2025/26 (Wintersemester 2025, Sommersemester 2026); für frühere ist das Ergebnis
offen.

## Spannungen

### Wochenende am Fristende (§ 61 Abs 1 Satz 4, § 62 Abs 1 Satz 4)

**Art:** Ergänzung.
**Wortlaut:** Die Frist endet mit einem festen Kalendertag (5. September, 31. Oktober).
**Rechtsprechung:** Hier nicht gelesen.
**Modell:** Ob sich das Ende auf den nächsten Werktag verschiebt (§ 33 Abs 2 AVG), rechnet das Modell in beiden
Lesarten: Fallen beide zusammen, gilt ein klares Ergebnis, sonst offen. Am 5. September 2026 (Samstag) sind die
Tage bis Montag offen.

## Annahmen

* Das Rektorat legt die allgemeine Zulassungsfrist fest (§ 61 Abs 1 Satz 1); den Beginn prüft das Modell nicht, nur
  das Ende. Für Bachelor und Diplom steht das Ende im Gesetz (Satz 4), für Master und Doktorat ist es Eingabe.
* Der Tag einer Fortsetzungsmeldung ist der Tag der Einzahlung (§ 8 Abs 2 UHSBV) oder, wenn nichts einzuzahlen ist,
  der Meldung; studienrechtliche Unzulässigkeit (Satz 1 am Ende) und Universitätslehrgänge bleiben außer Betracht.
  Die Einzahlung wirkt nur an der Universität, auf deren Konto sie ging; an einer anderen ist die Fortsetzung eigens
  zu melden, außer bei gemeinsam eingerichteten Studien (§ 8 Abs 3 UHSBV). Gerechnet wird je Universität.
* Die Personengruppen der Personengruppenverordnung 2018 (etwa fünf Jahre Hauptwohnsitz in Österreich vor dem
  ersten Antrag, anerkannte Flüchtlinge) sind eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 20002128/p60/abs1b: Orientierungsveranstaltungen und -informationen, Organisationspflicht der Universität.
* @nicht-modelliert 20002128/p60/abs1c: Tutorien, Organisationspflicht der Universität.
* @nicht-modelliert 20002128/p60/abs4: Zugehörigkeit und Studierendenausweis, Verwaltung nach der Zulassung.
* @nicht-modelliert 20002128/p60/abs5: Vergabe der Matrikelnummer, Verwaltung.
* @nicht-modelliert 20002128/p60/abs6/satz1: Direkte Zustellung an Einreiseberechtigte, Pflicht der Universität.
* @nicht-modelliert 20002128/p60/abs6/satz2: „können hinwirken“, Ordnungsvorschrift der Vertretungsbehörden.
* @nicht-modelliert 20002128/p60/abs6/satz3: Gelegenheit zu Ergänzungen, ohne eigenes Ergebnis.
* @nicht-modelliert 20002128/p61/abs1/satz1: Festlegung der Zulassungsfrist durch das Rektorat.
* @nicht-modelliert 20002128/p61/abs4: Ermächtigung des Rektorats zu einer besonderen Zulassungsfrist; die festgelegte Frist ist Eingabe.
* @nicht-modelliert 20002128/p62/abs1/satz1: Festlegung der Meldefrist durch das Rektorat.
* @nicht-modelliert 20002128/p62/abs4: Studienbestätigung, Formvorschrift für die Universität.
* @nicht-modelliert 20002128/p62/abs5: Vermerk im Studierendenausweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 61, 62 UG: Zulassungsbescheid, Zulassungsfrist, Nachfrist, Meldung der Fortsetzung | `zulassungsfrist_wintersemester`, `nachfrist_nur_mit_grund`, `meldung_oktober`, `fortsetzung_einzahlung`, `zulassung_auf_antrag`

namespace AustrianLawLean.UG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.UG.Studium (Semesterart)

/-! ## Antrag und Bescheid (§ 60) -/

/-- Was das Rektorat mit dem Antrag zu tun hat. -/
inductive Bescheid where
  /-- Zulassung mit Bescheid ist Pflicht. -/
  | zuzulassen
  /-- Bedingte Zulassung ist erlaubt (Eignungsverfahren läuft noch). -/
  | bedingtMoeglich
  /-- Aus diesem Absatz folgt keine Zulassung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 60 Abs 1 und 1a: Antrag und erfüllte Zulassungsvoraussetzungen ergeben die Pflicht zur Zulassung. Steht bei
    einem Studium mit Eignungsnachweis (§ 63 Abs 1 Z 4, 5 oder Abs 1a) nur noch das Eignungsverfahren aus und sind
    die übrigen Voraussetzungen (`ohneEignung`) erfüllt, ist ein bedingter Bescheid erlaubt.
    * @key 20002128/p60/abs1/satz1
    * @key 20002128/p60/abs1a -/
def zulassungBescheid (antrag : Bool) (voraussetzungen ohneEignung : Wertung) (eignungsstudium verfahrenOffen : Bool) :
    Bescheid :=
  if !antrag then .offen
  else if eignungsstudium && verfahrenOffen then (if ohneEignung = .ja then .bedingtMoeglich else .offen)
  else if voraussetzungen = .ja then .zuzulassen
  else .offen

/-- § 60 Abs 1 Satz 2: Darf das Rektorat die Zahl der Anträge je Zulassungsfrist auf `n` begrenzen? Die Zulassung
    für bis zu fünf Studien muss gesichert bleiben.
    * @key 20002128/p60/abs1/satz2 -/
def antragsgrenzeZulaessig (n : Nat) : Bool := decide (5 ≤ n)

/-- § 60 Abs 2: Braucht eine Urkunde eine Übersetzung durch eine gerichtlich zertifizierte Dolmetscherin oder einen
    solchen Dolmetscher? Nur, soweit sie zur Beurteilung der Voraussetzungen vorgelegt wird und fremdsprachig ist.
    * @key 20002128/p60/abs2 -/
def uebersetzungNoetig (fremdsprachig zurBeurteilung : Bool) : Bool := fremdsprachig && zurBeurteilung

/-- § 60 Abs 3: Darf das Rektorat die Vorlage einer Unterlage nachsehen? Glaubhaft unmögliche oder
    unverhältnismäßig schwierige Beschaffung in angemessener Frist und ausreichende übrige Unterlagen.
    * @key 20002128/p60/abs3 -/
def nachsichtErlaubt (unmoeglich unverhaeltnismaessig ausreichend : Wertung) : Wertung :=
  Wertung.und (Wertung.oder unmoeglich unverhaeltnismaessig) ausreichend

/-- § 60 Abs 3a Satz 1 und Abs 3b Satz 1: Darf das Rektorat die Unterlagen oder Kenntnisse prüfen lassen? Bei
    Zweifeln an Echtheit oder Richtigkeit oder wenn die Unterlagen nicht reichen; bei Zweifeln an der Wertigkeit
    einer ausländischen Qualifikation durch Sachverständige (Näheres in der Satzung).
    * @key 20002128/p60/abs3a/satz1
    * @key 20002128/p60/abs3b -/
def pruefungErlaubt (zweifelEchtheit zweifelRichtigkeit nichtAusreichend zweifelWertigkeit : Bool) : Wertung :=
  if zweifelEchtheit || zweifelRichtigkeit || nichtAusreichend || zweifelWertigkeit then .ja else .offen

/-- § 60 Abs 3a Satz 2: Ist die Kaution zulässig? Höchstens 500 Euro, in Cent. -/
def kautionZulaessig (cent : Nat) : Bool := decide (cent ≤ 50000)

/-- § 60 Abs 3a Satz 2: Ist die Kaution zurückzuzahlen? Wenn die Überprüfung Echtheit und Richtigkeit ergab und die
    Person zugelassen wurde. Sonst sagt der Satz nichts.
    * @key 20002128/p60/abs3a/satz2 -/
def kautionRueckzahlung (echtUndRichtig zugelassen : Bool) : Wertung :=
  if echtUndRichtig && zugelassen then .ja else .offen

/-- Wer den Antrag einer ausländischen Studienwerberin oder eines Studienwerbers vertritt. -/
inductive Vertretung where
  | selbst
  | berufsmaessigerParteienvertreter
  | gesetzlich
  | sonstige
  deriving DecidableEq, Repr

/-- § 60 Abs 6 Satz 4 und 5: Ist der Antrag zurückzuweisen? Vertritt jemand, der weder berufsmäßig noch gesetzlich
    vertretungsbefugt ist, ja.
    * @key 20002128/p60/abs6/satz4
    * @key 20002128/p60/abs6/satz5 -/
def antragZurueckzuweisen : Vertretung → Bool
  | .sonstige => true
  | _ => false

/-! ## Zulassungsfrist (§ 61) -/

/-- § 61 Abs 1 Satz 3 und § 62 Abs 1 Satz 3: Ist die vom Rektorat festgelegte Frist lang genug? Wintersemester
    mindestens acht, Sommersemester mindestens vier Wochen.
    * @key 20002128/p61/abs1/satz3
    * @key 20002128/p62/abs1/satz3 -/
def fristLangGenug (s : Semesterart) (wochen : Nat) : Bool :=
  match s with
  | .winter => decide (8 ≤ wochen)
  | .sommer => decide (4 ≤ wochen)

/-- § 61 Abs 1 Satz 4: Ende der allgemeinen Zulassungsfrist für Bachelor- und Diplomstudien im Semester. Für Master
    und Doktorat legt das Rektorat das Ende fest (Satz 1). Im Studienjahr `jahr` (Beginn) liegt das Sommersemester im
    Kalenderjahr `jahr + 1`. -/
def zulassungsfristDatum (jahr : Nat) : Semesterart → Datum
  | .winter => ⟨jahr, 9, 5⟩
  | .sommer => ⟨jahr + 1, 2, 5⟩

/-- § 61 Abs 2: Letzter Tag der Nachfrist. -/
def nachfristDatum (jahr : Nat) : Semesterart → Datum
  | .winter => ⟨jahr, 10, 31⟩
  | .sommer => ⟨jahr + 1, 3, 31⟩

/-- § 61 Abs 2 Z 1 und 2: Stichtag, nach dem ein Ergebnis oder die Universitätsreife erst vorliegen muss
    (31. August bzw. 31. Jänner). -/
def spaetStichtag (jahr : Nat) : Semesterart → Datum
  | .winter => ⟨jahr, 8, 31⟩
  | .sommer => ⟨jahr + 1, 1, 31⟩

/-- Die Studienarten, die § 61 Abs 1 unterscheidet. -/
inductive Fristart where
  | bachelorOderDiplom
  /-- Master-, Doktorats- oder kombiniertes Studium (Satz 5). -/
  | masterOderDoktorat
  /-- Studium mit besonderem Zulassungs-, Aufnahme- oder Eignungsverfahren (Satz 6, abweichende Frist). -/
  | besonderesVerfahren
  deriving DecidableEq, Repr

/-- § 61 Abs 3: Wer unterliegt der allgemeinen Zulassungsfrist? -/
inductive Antragsteller where
  | oesterreich
  | euEwr
  /-- Personengruppe der Personengruppenverordnung. -/
  | personengruppe
  /-- Anderer Drittstaat oder staatenlos, strebt eine Zulassung von höchstens zwei Semestern an (Mobilität oder nach
      ausländischem Studium). -/
  | befristetStrebend
  /-- Anderer Drittstaat oder staatenlos ohne diese Voraussetzung (§ 61 Abs 4). -/
  | sonstigerDrittstaat
  deriving DecidableEq, Repr

/-- § 61 Abs 3: Gilt die allgemeine Zulassungsfrist?
    * @key 20002128/p61/abs3/satz1
    * @key 20002128/p61/abs3/z1
    * @key 20002128/p61/abs3/z2
    * @key 20002128/p61/abs3/z3
    * @key 20002128/p61/abs3/z4 -/
def allgemeineFristGilt : Antragsteller → Bool
  | .sonstigerDrittstaat => false
  | _ => true

/-- § 61 Abs 1: Sind Antrag und Zahlung bis zum Ende der Frist da? Beide müssen in der Frist sein (Satz 2); ob die
    Frist schon begonnen hat, prüft die Funktion nicht. Für Bachelor und Diplom endet sie nach Satz 4, für Master und
    Doktorat mit dem vom Rektorat festgesetzten Ende (`ende`; ohne Angabe offen), und dort ist eine Zulassung auch
    außerhalb möglich (Satz 5), darum nie `nein`. Für besondere Verfahren und für die sonstigen Drittstaaten
    (Abs 4) gilt eine eigene Frist, dann offen.
    * @key 20002128/p61/abs1/satz2
    * @key 20002128/p61/abs1/satz4
    * @key 20002128/p61/abs1/satz5
    * @key 20002128/p61/abs1/satz6 -/
def antragRechtzeitig (k : Fristkalender) (art : Fristart) (wer : Antragsteller) (jahr : Nat) (s : Semesterart)
    (ende : Option Datum) (antrag zahlung : Datum) : Wertung :=
  if jahr < 2025 then .offen
  else
    let spaet := if Datum.lt antrag zahlung then zahlung else antrag
    match art with
    | .masterOderDoktorat =>
        match ende with
        | some e =>
            if allgemeineFristGilt wer && inFristVerschiebungOffen k e spaet = .ja then .ja else .offen
        | none => .offen
    | .besonderesVerfahren => .offen
    | .bachelorOderDiplom =>
        if allgemeineFristGilt wer then inFristVerschiebungOffen k (zulassungsfristDatum jahr s) spaet else .offen

/-- Die Ausnahmegründe des § 61 Abs 2. -/
structure Ausnahmegrund where
  /-- Z 1: Nichtbestehen eines Aufnahme- oder Zulassungsverfahrens oder der StEOP in einem anderen Studium; Tag, an
      dem das Ergebnis vorliegt. -/
  ergebnisNichtBestanden : Option Datum
  /-- Z 2: Tag, an dem die allgemeine Universitätsreife erlangt wurde. -/
  reifeErlangt : Option Datum
  /-- Z 3: Die Aufenthaltsberechtigung für Studierende (§ 64 NAG) wurde nicht rechtzeitig ausgestellt. -/
  aufenthaltstitelSpaet : Bool
  /-- Z 3: Daran trifft die Person ein Verschulden. -/
  eigenesVerschulden : Bool
  /-- Schlussteil: ein vom Rektorat festgelegter weiterer Ausnahmefall. -/
  vomRektorat : Wertung
  deriving DecidableEq, Repr

/-- § 61 Abs 2: Liegt ein Ausnahmefall vor?
    * @key 20002128/p61/abs2/z1
    * @key 20002128/p61/abs2/z2
    * @key 20002128/p61/abs2/z3
    * @key 20002128/p61/abs2/s1 -/
def ausnahmefall (jahr : Nat) (s : Semesterart) (g : Ausnahmegrund) : Wertung :=
  if g.ergebnisNichtBestanden.any (Datum.lt (spaetStichtag jahr s)) ||
      g.reifeErlangt.any (Datum.lt (spaetStichtag jahr s)) ||
      (g.aufenthaltstitelSpaet && !g.eigenesVerschulden) then .ja
  else g.vomRektorat

/-- § 61 Abs 2 Satz 1: Darf die Zulassung nach der allgemeinen Frist noch erfolgen? Für Bachelor- und Diplomstudien
    nur mit Ausnahmefall; die Zulassung (nicht bloß der Antrag) muss bis 31. Oktober bzw. 31. März erfolgt sein; das
    Rektorat darf, es muss nicht. Nach dem Ende der Nachfrist nein. Für die anderen Studienarten offen (dort gilt
    Abs 1 Satz 5 oder 6).
    * @key 20002128/p61/abs2/satz1 -/
def nachfristErlaubt (k : Fristkalender) (art : Fristart) (jahr : Nat) (s : Semesterart) (g : Ausnahmegrund)
    (zulassung : Datum) : Wertung :=
  if jahr < 2025 || art != .bachelorOderDiplom then .offen
  else Wertung.und (ausnahmefall jahr s g) (inFristVerschiebungOffen k (nachfristDatum jahr s) zulassung)

/-! ## Meldung der Fortsetzung (§ 62) -/

/-- § 62 Abs 1 Satz 2 und 4: Ist die Meldung der Fortsetzung rechtzeitig? Im ersten Semester ist sie nicht
    vorgesehen (Satz 2, dann offen).
    * @key 20002128/p62/abs1/satz2
    * @key 20002128/p62/abs1/satz4 -/
def meldungRechtzeitig (k : Fristkalender) (ersteSemester : Bool) (jahr : Nat) (s : Semesterart)
    (meldung : Datum) : Wertung :=
  if jahr < 2025 || ersteSemester then .offen
  else inFristVerschiebungOffen k (nachfristDatum jahr s) meldung

/-- § 62 Abs 3: Bis wann wirkt die Meldung, solange die Zulassung nicht erloschen ist? Meldung für das
    Wintersemester bis 31. März, für das Sommersemester bis 31. Oktober danach (in `jahr` zählt das Studienjahr).
    * @key 20002128/p62/abs3 -/
def meldungWirktBis (jahr : Nat) : Semesterart → Datum
  | .winter => ⟨jahr + 1, 3, 31⟩
  | .sommer => ⟨jahr + 1, 10, 31⟩

/-- § 62 Abs 1 und 2 mit § 8 Abs 2 UHSBV: Ist die Fortsetzung an dieser Universität rechtzeitig gemeldet und wirksam?
    `tag` ist der Tag der ordnungsgemäßen Einzahlung des vorgeschriebenen Betrags auf ihr Konto (sie bewirkt die
    Meldung). Ist nichts einzuzahlen oder wurde an einer anderen Universität eingezahlt (§ 8 Abs 3), ist es der Tag der
    Meldung. Die Beträge und ihr Eingang rechnet `UG.Studienbeitrag.meldungWirksam` (bis zum Stichtag). Im ersten
    Semester offen. -/
def fortsetzungRechtzeitig (k : Fristkalender) (ersteSemester : Bool) (jahr : Nat) (s : Semesterart) (tag : Datum)
    (sb : UG.Studienbeitrag.Ergebnis) (erlassGewaehrt oehEingelangt sbEingelangt : Bool) (oeh : HSG.Beitrag.Pflicht) :
    Wertung :=
  if jahr < 2025 || ersteSemester then .offen
  else Wertung.und (meldungRechtzeitig k false jahr s tag)
    (Wertung.ofBool (UG.Studienbeitrag.meldungWirksam sb erlassGewaehrt oehEingelangt sbEingelangt oeh))

/-! ## Sätze und Beispiele -/

/-- **Zulassung auf Antrag:** Wer beantragt und die Voraussetzungen erfüllt, ist zuzulassen; steht nur das
    Eignungsverfahren aus, ist ein bedingter Bescheid erlaubt. -/
theorem zulassung_auf_antrag :
    zulassungBescheid true .ja .ja false false = .zuzulassen ∧ zulassungBescheid true .offen .ja false false = .offen ∧
    zulassungBescheid true .nein .ja false false = .offen ∧ zulassungBescheid false .ja .ja false false = .offen ∧
    zulassungBescheid true .offen .ja true true = .bedingtMoeglich ∧
    zulassungBescheid true .nein .nein true true = .offen ∧ zulassungBescheid true .offen .offen true true = .offen ∧
    zulassungBescheid true .ja .ja true false = .zuzulassen ∧ zulassungBescheid true .ja .ja false true = .zuzulassen := by
  decide

example : antragsgrenzeZulaessig 4 = false ∧ antragsgrenzeZulaessig 5 = true ∧
    uebersetzungNoetig true true = true ∧ uebersetzungNoetig false true = false ∧ uebersetzungNoetig true false = false ∧
    nachsichtErlaubt .ja .nein .ja = .ja ∧ nachsichtErlaubt .nein .ja .ja = .ja ∧ nachsichtErlaubt .nein .nein .ja = .nein ∧
    nachsichtErlaubt .ja .ja .nein = .nein ∧ kautionZulaessig 50000 = true ∧ kautionZulaessig 50001 = false ∧
    kautionRueckzahlung true true = .ja ∧ kautionRueckzahlung true false = .offen ∧ kautionRueckzahlung false true = .offen ∧
    pruefungErlaubt true false false false = .ja ∧ pruefungErlaubt false true false false = .ja ∧
    pruefungErlaubt false false true false = .ja ∧ pruefungErlaubt false false false true = .ja ∧
    pruefungErlaubt false false false false = .offen := by decide

example : antragZurueckzuweisen .sonstige = true ∧ antragZurueckzuweisen .selbst = false ∧
    antragZurueckzuweisen .berufsmaessigerParteienvertreter = false ∧ antragZurueckzuweisen .gesetzlich = false ∧
    fristLangGenug .winter 8 = true ∧ fristLangGenug .winter 7 = false ∧ fristLangGenug .sommer 4 = true ∧
    fristLangGenug .sommer 3 = false := by decide

/-- **Zulassungsfrist Wintersemester 2026:** Der 4. September ist rechtzeitig, die Tage ab dem 5. (Samstag) bis
    Montag sind wegen der Verschiebung offen, der 8. ist zu spät. Zählt der spätere von Antrag und Zahlung. -/
theorem zulassungsfrist_wintersemester :
    antragRechtzeitig (argKalender) .bachelorOderDiplom .oesterreich 2026 .winter none ⟨2026, 9, 4⟩ ⟨2026, 9, 4⟩ = .ja ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .oesterreich 2026 .winter none ⟨2026, 9, 7⟩ ⟨2026, 9, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .euEwr 2026 .winter none ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ = .nein ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .oesterreich 2026 .winter none ⟨2026, 9, 8⟩ ⟨2026, 9, 1⟩ = .nein := by
  decide +kernel

example : antragRechtzeitig (argKalender) .bachelorOderDiplom .oesterreich 2026 .sommer none ⟨2027, 2, 5⟩ ⟨2027, 2, 5⟩ = .ja ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .oesterreich 2026 .sommer none ⟨2027, 2, 6⟩ ⟨2027, 2, 5⟩ = .nein ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .personengruppe 2024 .winter none ⟨2024, 9, 1⟩ ⟨2024, 9, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .befristetStrebend 2026 .winter none ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .ja ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .sonstigerDrittstaat 2026 .winter none ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .masterOderDoktorat .oesterreich 2026 .winter none ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .masterOderDoktorat .oesterreich 2026 .winter (some ⟨2026, 9, 30⟩) ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ = .ja ∧
    antragRechtzeitig (argKalender) .masterOderDoktorat .oesterreich 2026 .winter (some ⟨2026, 9, 30⟩) ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .masterOderDoktorat .sonstigerDrittstaat 2026 .winter (some ⟨2026, 9, 30⟩) ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .besonderesVerfahren .oesterreich 2026 .winter none ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .offen ∧
    antragRechtzeitig (argKalender) .bachelorOderDiplom .oesterreich 2025 .winter none ⟨2025, 9, 1⟩ ⟨2025, 9, 1⟩ = .ja := by
  decide +kernel

/-- **Nachfrist nur mit Grund:** Universitätsreife erst am 1. September: bis 31. Oktober 2028 (Dienstag) möglich;
    bis 31. August erworben: kein Ausnahmefall. Ein selbst verschuldeter verspäteter Aufenthaltstitel zählt nicht. -/
theorem nachfrist_nur_mit_grund :
    let g : Ausnahmegrund := ⟨none, some ⟨2028, 9, 1⟩, false, false, .nein⟩
    nachfristErlaubt (argKalender) .bachelorOderDiplom 2028 .winter g ⟨2028, 10, 31⟩ = .ja ∧
    nachfristErlaubt (argKalender) .bachelorOderDiplom 2028 .winter g ⟨2028, 11, 2⟩ = .nein ∧
    nachfristErlaubt (argKalender) .bachelorOderDiplom 2028 .winter { g with reifeErlangt := some ⟨2028, 8, 31⟩ } ⟨2028, 10, 1⟩ = .nein ∧
    ausnahmefall 2028 .winter ⟨some ⟨2028, 9, 1⟩, none, false, false, .nein⟩ = .ja ∧
    ausnahmefall 2028 .winter ⟨some ⟨2028, 8, 31⟩, none, false, false, .nein⟩ = .nein ∧
    ausnahmefall 2028 .sommer ⟨none, some ⟨2029, 2, 1⟩, false, false, .nein⟩ = .ja ∧
    ausnahmefall 2028 .sommer ⟨none, some ⟨2029, 1, 31⟩, false, false, .nein⟩ = .nein ∧
    ausnahmefall 2028 .winter ⟨none, none, true, false, .nein⟩ = .ja ∧
    ausnahmefall 2028 .winter ⟨none, none, true, true, .nein⟩ = .nein ∧
    ausnahmefall 2028 .winter ⟨none, none, false, false, .offen⟩ = .offen := by
  decide +kernel

example : nachfristErlaubt (argKalender) .bachelorOderDiplom 2024 .winter ⟨none, none, false, false, .ja⟩ ⟨2024, 10, 1⟩ = .offen ∧
    nachfristErlaubt (argKalender) .bachelorOderDiplom 2025 .winter ⟨none, none, false, false, .ja⟩ ⟨2025, 10, 1⟩ = .ja ∧
    nachfristErlaubt (argKalender) .bachelorOderDiplom 2027 .sommer ⟨none, none, false, false, .ja⟩ ⟨2028, 3, 31⟩ = .ja ∧
    nachfristErlaubt (argKalender) .bachelorOderDiplom 2027 .sommer ⟨none, none, false, false, .ja⟩ ⟨2028, 4, 4⟩ = .nein := by
  decide +kernel

/-- **Meldung der Fortsetzung:** Für das Wintersemester 2028 endet die Frist am 31. Oktober (Dienstag), für das
    Sommersemester 2029 am 31. März 2029, einem Samstag: bis zum nächsten Werktag offen. -/
theorem meldung_oktober :
    meldungRechtzeitig (argKalender) false 2028 .winter ⟨2028, 10, 31⟩ = .ja ∧
    meldungRechtzeitig (argKalender) false 2028 .winter ⟨2028, 11, 1⟩ = .nein ∧
    meldungRechtzeitig (argKalender) false 2028 .sommer ⟨2029, 3, 30⟩ = .ja ∧
    meldungRechtzeitig (argKalender) false 2028 .sommer ⟨2029, 4, 3⟩ = .offen ∧
    meldungRechtzeitig (argKalender) true 2028 .winter ⟨2028, 10, 1⟩ = .offen ∧
    meldungRechtzeitig (argKalender) false 2024 .winter ⟨2024, 10, 1⟩ = .offen ∧
    meldungRechtzeitig (argKalender) false 2025 .winter ⟨2025, 10, 1⟩ = .ja := by
  decide +kernel

example : meldungWirktBis 2026 .winter = ⟨2027, 3, 31⟩ ∧ meldungWirktBis 2026 .sommer = ⟨2027, 10, 31⟩ := by decide

/-- Außerhalb von Bachelor und Diplom gibt es keine Nachfrist nach Abs 2. -/
example : nachfristErlaubt argKalender .masterOderDoktorat 2028 .winter ⟨none, none, false, false, .ja⟩ ⟨2028, 11, 15⟩ = .offen ∧
    nachfristErlaubt argKalender .besonderesVerfahren 2028 .winter ⟨none, none, false, false, .nein⟩ ⟨2028, 11, 15⟩ = .offen := by
  decide +kernel

/-- **Fortsetzung:** Die Einzahlung bis 31. Oktober 2028 genügt; später, oder ohne eingelangten ÖH-Beitrag, nicht. -/
theorem fortsetzung_einzahlung :
    fortsetzungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .ja ∧
    fortsetzungRechtzeitig argKalender false 2028 .winter ⟨2028, 11, 2⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .nein ∧
    fortsetzungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ .keineBeitragspflicht false false false (.zuZahlen 2500) = .nein ∧
    fortsetzungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ (.zuZahlen 36336) false true false (.zuZahlen 2500) = .nein ∧
    fortsetzungRechtzeitig argKalender true 2028 .winter ⟨2028, 10, 1⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .offen ∧
    fortsetzungRechtzeitig argKalender false 2024 .winter ⟨2024, 10, 1⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .offen ∧
    fortsetzungRechtzeitig argKalender false 2025 .winter ⟨2025, 10, 1⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .ja ∧
    fortsetzungRechtzeitig argKalender false 2024 .winter ⟨2024, 10, 1⟩ .keineBeitragspflicht false false false (.zuZahlen 2500) = .offen ∧
    fortsetzungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ .erlassAufAntrag true true false (.zuZahlen 2500) = .ja ∧
    fortsetzungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ .erlassAufAntrag false true false (.zuZahlen 2500) = .nein := by
  decide +kernel

/-- Randtage: 5. September 2028 (Dienstag) rechtzeitig, der 6. nicht; der 1. April 2028 liegt nach der Nachfrist. -/
example : antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2028 .winter none ⟨2028, 9, 5⟩ ⟨2028, 9, 5⟩ = .ja ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2028 .winter none ⟨2028, 9, 6⟩ ⟨2028, 9, 6⟩ = .nein ∧
    nachfristErlaubt argKalender .bachelorOderDiplom 2027 .sommer ⟨none, none, false, false, .ja⟩ ⟨2028, 4, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.UG.Zulassung
