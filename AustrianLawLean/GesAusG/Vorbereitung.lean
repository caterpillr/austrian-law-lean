import AustrianLawLean.GesAusG.Voraussetzungen

/-!
# Gesellschafterausschluss: Vorbereitung und Sicherheit (§ 2 Abs 3 und § 3 GesAusG)

Fassung: RIS, Gesellschafter-Ausschlussgesetz (Gesetzesnummer `20004778`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 2 (`NOR40109031`), § 3 (`NOR40109032`).

* **Das Geld muss vorher da sein.** Noch bevor eingeladen wird, liegt die Abfindung bei einem Treuhänder, bar oder als Bankgarantie.
* **Sitzt der Hauptgesellschafter außerhalb des EWR,** braucht es noch eine Garantie über die Hälfte des Betrags dazu.
* **Zwei Berichte und eine Prüfung:** Gesellschaft und Hauptgesellschafter erklären gemeinsam, warum der Preis passt. Ein vom Gericht bestellter Prüfer schaut nach, und ein Aufsichtsrat auch, wenn es einen gibt.
* **Die Unterlagen** liegen bei der AG einen Monat vorher auf. Bei der GmbH werden sie geschickt, mindestens 14 Tage vor dem Beschluss.
* **Verzichten alle,** entfällt das alles.

Zum Vergleich mit früher dient § 3 (`NOR40078147`), in Geltung bis Juli 2009.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 11 GesAusG (Justiz, VwGH), gelesen als Rechtssätze. VfGH G 30/2017 steht in `GesAusG.Voraussetzungen`.

* **OGH RS0124450** (6 Ob 91/08p, 6 Ob 210/12v): Die Liste der Unterlagen in § 3 Abs 5 ist abschließend. Jahresabschlüsse gehören nur dazu, wenn sie schon da sind oder da sein müssten.
* **OGH RS0132653** (6 Ob 209/18f): Müsste die GmbH einen Aufsichtsrat haben und hat sie keinen, kann der Beschluss angefochten werden, weil dessen Bericht fehlt.
* **OGH RS0133133** (6 Ob 56/20h): Der Prüfer sagt, ob die Abfindung angemessen ist. Er setzt sie nicht fest.

**Materialien** (1334 BlgNR XXII. GP, Erläuterungen zu BGBl. I Nr. 75/2006): Die zusätzliche Garantie soll helfen, wenn ein Gericht die Abfindung erhöht und der Hauptgesellschafter außerhalb des EWR lebt.

## Befunde

* **Ein Verweis auf nichts** (`site/fehler/gesausg-3-abs-4-verweis-abs-6.md`): Die Einladung muss auf die Rechte nach Abs 5 und 6 hinweisen. Abs 6 ist seit August 2009 aufgehoben. Er gab jedem Aktionär eine kostenlose Abschrift.
* **Alle heißt alle** (`gesausg_verzicht`): Ein einziger Gesellschafter, der nicht verzichtet, erhält die ganze Vorbereitung am Leben.

## Auslegung

* **§ 2 Abs 3 Satz 2 und 3:** Auch die Bankgarantie muss vor der Einberufung übergeben sein, weil sie an die Stelle des Geldes tritt.
* **§ 2 Abs 3 Satz 3 und 6:** Wann voraussichtlich ausgezahlt oder bekannt gemacht wird, ist eine Eingabe.
* **§ 3 Abs 2:** Den Antrag auf Bestellung des Prüfers stellen Aufsichtsrat und Hauptgesellschafter. Gibt es keinen Aufsichtsrat, sagt das Gesetz nicht, wer für die Gesellschaft handelt (`offen`).
* **§ 3 Abs 4:** Das Modell verlangt nur den Hinweis auf die Rechte nach Abs 5, weil es Abs 6 nicht mehr gibt.
* **§ 3 Abs 10:** Verzichten alle, entfallen § 2 Abs 3 und § 3 Abs 1 bis 9. Jede Funktion dazu fragt deshalb zuerst nach dem Verzicht (`alleVerzichten`). Was dann nicht mehr nötig ist, steht dem Ausschluss nicht im Weg (`ja`, leere Liste) oder ist `nichtGeregelt`.
* **§ 3 Abs 9 Satz 4:** Auskunft bekommt man bei der GmbH ab der Einberufung, auch ohne Versammlung.

## Zeitlicher Bereich

`unterlagenRechtzeitig` gilt für Versammlungen, die ab 1. August 2009 einberufen oder deren Unterlagen ab dann übersendet wurden; davor kein Ergebnis. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p2/abs1/satz1: Wie hoch eine angemessene Abfindung ist, ist eine Frage der Bewertung.
* @nicht-modelliert p2/abs1/satz2: Bewertet wird zum Tag des Beschlusses.
* @nicht-modelliert p2/abs1/satz3: Entzogene Sonderrechte sind bei der Bewertung zu berücksichtigen.
* @nicht-modelliert p3/abs1/satz1: Den Bericht stellen Vorstand oder Geschäftsführung und Hauptgesellschafter gemeinsam auf; zu rechnen ist nichts.
* @nicht-modelliert p3/abs1/satz3: Geheimes muss nicht in den Bericht (§ 118 Abs 3 AktG).
* @nicht-modelliert p3/abs2/satz1: Was der Prüfer prüft: ob der Bericht stimmt und die Abfindung angemessen ist.
* @nicht-modelliert p3/abs2/satz3: Bericht und Auskunftsrecht des Prüfers nach § 220b Abs 3 bis 5 AktG.
* @nicht-modelliert p3/abs3/satz2: Geheimes im Bericht des Aufsichtsrats.
* @nicht-modelliert p3/abs6: Aufgehoben seit 1. August 2009.
* @nicht-modelliert p3/abs7/satz2: Vorstand und Hauptgesellschafter erläutern den Bericht mündlich; zu rechnen ist nichts.
* @nicht-modelliert p3/abs9/satz3: Bei der GmbH braucht es weder Veröffentlichung noch Auflegung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 3, 3 GesAusG, OGH RS0124450, RS0132653, RS0133133 (Treuhänder, Bankgarantie, zusätzliche Garantie außerhalb des EWR, Bericht, Prüfer, Aufsichtsrat, Unterlagen einen Monat oder 14 Tage vorher, Auskunft, Verzicht aller) | `gesausg_treuhaender`, `gesausg_garantie`, `gesausg_zusatzgarantie`, `gesausg_abrufen`, `gesausg_bericht`, `gesausg_pruefer`, `gesausg_aufsichtsrat`, `gesausg_unterlagen`, `gesausg_frist_unterlagen`, `gesausg_auskunft`, `gesausg_verzicht`

namespace AustrianLawLean.GesAusG.Vorbereitung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Verzicht (§ 3 Abs 10) -/

/-- **§ 3 Abs 10:** Müssen Treuhänder, Berichte, Prüfung und Unterlagen sein? Nicht, wenn alle Gesellschafter schriftlich oder in der Niederschrift verzichten.
    * @key p3/abs10 -/
def vorbereitungNoetig (alleVerzichten : Bool) : Bool := !alleVerzichten

/-! ## Treuhänder und Garantie (§ 2 Abs 3) -/

/-- Was der Treuhänder in der Hand hat (Beträge in Cent). -/
inductive Sicherung where
  /-- Geld. -/
  | geld (betrag : Nat)
  /-- Bankgarantie, gültig bis zum Tag `bis`. `bankZugelassen`: im EWR tätige Bank nach dem Bankwesengesetz; `eigenmittel` der Bank. -/
  | garantie (betrag : Nat) (bis : KalenderTag) (bankZugelassen : Bool) (eigenmittel : Nat)
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 Satz 4:** Taugt die Bank als Garantin? Mindestens 18,2 Millionen Euro Eigenmittel.
    * @key p2/abs3/satz4 -/
def bankTauglich (zugelassen : Bool) (eigenmittel : Nat) : Bool := zugelassen && decide (1820000000 ≤ eigenmittel)

/-- **§ 2 Abs 3 Satz 2:** Hat der Treuhänder das Geld „vor Einberufung“? Am Tag davor sicher. Am selben Tag kommt es auf die Stunde an (`offen`).
    * @key p2/abs3/satz2 -/
def vorEinberufung (uebergeben einberufung : KalenderTag) : Wertung :=
  if Datum.lt uebergeben.1 einberufung.1 then .ja else if uebergeben.1 = einberufung.1 then .offen else .nein

/-- **§ 2 Abs 3 Satz 1 bis 4:** Genügt die Sicherung der Abfindung? Ein Treuhänder im EWR hat vor der Einberufung das ganze Geld oder eine Garantie in dieser Höhe, die bis zur voraussichtlichen Auszahlung läuft. Haben alle verzichtet, braucht es keine Sicherung (`ja`).
    * @key p2/abs3/satz1
    * @key p2/abs3/satz2
    * @key p2/abs3/satz3 -/
def sicherungGenuegt (alleVerzichten treuhaenderImEWR : Bool) (abfindung : Nat) (uebergeben einberufung auszahlung : KalenderTag) (s : Sicherung) : Wertung :=
  if !vorbereitungNoetig alleVerzichten then .ja else Wertung.und (vorEinberufung uebergeben einberufung) (Wertung.ofBool (treuhaenderImEWR && match s with
    | .geld b => decide (abfindung ≤ b)
    | .garantie b bis zugelassen mittel => decide (abfindung ≤ b) && Datum.le auszahlung.1 bis.1 && bankTauglich zugelassen mittel))

/-- **§ 2 Abs 3 Satz 5:** Ist die zusätzliche Garantie in Ordnung? Sitzt der Hauptgesellschafter außerhalb des EWR, muss sie die Hälfte der Abfindung decken und zwei Monate über die voraussichtliche Bekanntmachung der Eintragung hinaus gelten. Haben alle verzichtet, braucht es sie nicht.
    * @key p2/abs3/satz5 -/
def zusatzgarantie (alleVerzichten hauptgesellschafterImEWR : Bool) (abfindung : Nat) (bekanntmachung : KalenderTag) (betrag : Nat) (bis : KalenderTag) (bankTaugt : Bool) : Bool :=
  !vorbereitungNoetig alleVerzichten || hauptgesellschafterImEWR || (decide (abfindung ≤ 2 * betrag) && Datum.le (bekanntmachung.1.plusMonate 2) bis.1 && bankTaugt)

/-- Warum der Treuhänder die Garantie abrufen könnte. -/
inductive Anlass where
  /-- Die Laufzeit endet, bevor die Abfindung fällig ist. -/
  | laufzeitEndetVorher
  /-- Zusätzliche Garantie: Bis zum Ende der Laufzeit wurde die Überprüfung der Abfindung beantragt. -/
  | ueberpruefungEingeleitet
  /-- Nichts davon. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 2 Abs 3 Satz 3 und 6:** Muss der Treuhänder die Garantie abrufen, sich also das Geld holen? Nicht, wenn er eine neue bekommt. Haben alle auf den Treuhänder verzichtet, ist nichts geregelt.
    * @key p2/abs3/satz3
    * @key p2/abs3/satz6 -/
def abrufen (alleVerzichten : Bool) (a : Anlass) (neueGarantie : Bool) : Ausgang :=
  if !vorbereitungNoetig alleVerzichten || a = .keiner then .nichtGeregelt else if neueGarantie then .ausgeschlossen else .besteht

/-! ## Berichte und Prüfung (§ 3 Abs 1 bis 3) -/

/-- Was der gemeinsame Bericht enthalten muss. -/
inductive Berichtspunkt where
  /-- Dass die Voraussetzungen des Ausschlusses vorliegen. -/
  | voraussetzungen
  | angemessenheit
  /-- Besondere Schwierigkeiten bei der Bewertung. -/
  | bewertungsschwierigkeiten
  /-- Dass jedem eine angemessene Abfindung zusteht. -/
  | hinweisAbfindung
  /-- Dass man die Abfindung in einem Monat überprüfen lassen kann, auch wenn man zustimmt. -/
  | hinweisUeberpruefung
  deriving DecidableEq, Repr

/-- **§ 3 Abs 1:** Welche der im Gesetz genannten Punkte fehlen im gemeinsamen Bericht des Vorstands und des Hauptgesellschafters? Das Gesetz nennt sie als Mindestinhalt („zumindest“). Ob sie gut begründet sind, prüft das nicht. Haben alle verzichtet, fehlt nichts.
    * @key p3/abs1/satz2
    * @key p3/abs1/satz4 -/
def berichtFehlt (alleVerzichten besondereSchwierigkeiten : Bool) (enthalten : List Berichtspunkt) : List Berichtspunkt :=
  if !vorbereitungNoetig alleVerzichten then [] else [Berichtspunkt.voraussetzungen, .angemessenheit, .bewertungsschwierigkeiten, .hinweisAbfindung, .hinweisUeberpruefung].filter fun p =>
    (p != .bewertungsschwierigkeiten || besondereSchwierigkeiten) && !enthalten.contains p

/-- **§ 3 Abs 2 Satz 2:** Bestellt das Gericht den Prüfer? Nur auf gemeinsamen Antrag des Aufsichtsrats und des Hauptgesellschafters. Gibt es keinen Aufsichtsrat, ist `offen`, wer für die Gesellschaft handelt. Ohne diesen Antrag oder nach einem Verzicht aller sieht das Gesetz keine Bestellung vor (`nichtGeregelt`).
    * @key p3/abs2/satz2 -/
def prueferBestellen (alleVerzichten hauptgesellschafterBeantragt aufsichtsratVorhanden aufsichtsratBeantragt : Bool) : Ausgang :=
  if !vorbereitungNoetig alleVerzichten || !hauptgesellschafterBeantragt then .nichtGeregelt else if !aufsichtsratVorhanden then .offen else folgeWenn (Wertung.ofBool aufsichtsratBeantragt)

/-- Was für den Bericht des Aufsichtsrats gilt. -/
inductive AufsichtsratFolge where
  | berichtNoetig
  /-- Kein Aufsichtsrat und auch keiner vorgeschrieben, oder alle haben verzichtet. -/
  | keinBericht
  /-- Ein vorgeschriebener Aufsichtsrat fehlt: Der Beschluss kann angefochten werden. -/
  | anfechtbar
  deriving DecidableEq, Repr

/-- **§ 3 Abs 3 Satz 1, OGH RS0132653:** Braucht es einen schriftlichen Bericht des Aufsichtsrats?
    * @key p3/abs3/satz1 -/
def aufsichtsrat (alleVerzichten vorhanden vorgeschrieben : Bool) : AufsichtsratFolge :=
  if !vorbereitungNoetig alleVerzichten then .keinBericht else if vorhanden then .berichtNoetig else if vorgeschrieben then .anfechtbar else .keinBericht

/-! ## Unterlagen (§ 3 Abs 4, 5, 7 und 9) -/

/-- Unterlagen nach § 3 Abs 5. -/
inductive Unterlage where
  /-- Z 1. -/
  | beschlussantrag
  /-- Z 2: gemeinsamer Bericht. -/
  | bericht
  /-- Z 2: Bericht des Prüfers. -/
  | pruefungsbericht
  /-- Z 2: Bericht des Aufsichtsrats. -/
  | aufsichtsratsbericht
  /-- Z 3: Gutachten zur Höhe der Abfindung. -/
  | gutachten
  /-- Z 4: Jahresabschluss und Lagebericht eines der letzten drei Jahre. -/
  | jahresabschluss
  deriving DecidableEq, Repr

/-- **§ 3 Abs 5 Z 1 bis 4 und Abs 7 Satz 1, OGH RS0124450:** Welche Unterlagen müssen die Gesellschafter bekommen? Haben alle verzichtet, keine. `gutachten`: Es gibt eines, und sein Inhalt ist nicht geheim. `abschluesse`: So viele der letzten drei liegen vor oder müssten vorliegen.
    * @key p3/abs5/z1
    * @key p3/abs5/z2
    * @key p3/abs5/z3
    * @key p3/abs5/z4
    * @key p3/abs7/satz1 -/
def unterlagen (alleVerzichten aufsichtsratVorhanden gutachten : Bool) (abschluesse : Nat) : List Unterlage :=
  if !vorbereitungNoetig alleVerzichten then [] else [.beschlussantrag, .bericht, .pruefungsbericht] ++ (if aufsichtsratVorhanden then [.aufsichtsratsbericht] else []) ++ (if gutachten then [.gutachten] else []) ++ List.replicate (min 3 abschluesse) .jahresabschluss

/-- Wie die Gesellschafter die Unterlagen bekommen. -/
inductive Uebermittlung where
  /-- AG: Unterlagen bereitgestellt am Tag `bereit`, Hinweis auf die Versammlung veröffentlicht am Tag `hinweis`. -/
  | ag (bereit hinweis : KalenderTag) (rechteGenannt : Bool)
  /-- GmbH: am Tag `post` abgeschickt; `auskunftsrechtGenannt`: Die Einladung weist auf das Recht auf Auskunft hin. -/
  | gmbh (post : KalenderTag) (auskunftsrechtGenannt : Bool)
  deriving DecidableEq, Repr

/-- **§ 3 Abs 4, Abs 5 und Abs 9 Satz 1, 2 und 5:** Haben die Gesellschafter die Unterlagen früh genug und mit den nötigen Hinweisen? AG: ein Monat vor der Versammlung. GmbH: mindestens 14 Tage zwischen Absendung und Beschluss. Haben alle verzichtet, ist nichts einzuhalten (`ja`). Einberufung oder Absendung vor August 2009: kein Ergebnis.
    * @key p3/abs4/satz1
    * @key p3/abs4/satz2
    * @key p3/abs5/satz1
    * @key p3/abs9/satz1
    * @key p3/abs9/satz2
    * @key p3/abs9/satz5 -/
def unterlagenRechtzeitig (k : Fristkalender) (alleVerzichten : Bool) (einberufung beschluss : KalenderTag) (u : Uebermittlung) : Option Wertung :=
  let vorher := AktG.HauptversammlungVerschmelzung221.einMonatVorher221a k beschluss
  let post := match u with | .ag .. => none | .gmbh p _ => some p
  if Voraussetzungen.neueFassung2009 einberufung post != some true then none
  else if !vorbereitungNoetig alleVerzichten then some .ja
  else some (match u with
    | .ag bereit hinweis rechte => Wertung.und (Wertung.ofBool rechte) (Wertung.und (vorher bereit) (vorher hinweis))
    | .gmbh post rechte => Wertung.und (Wertung.ofBool rechte) (GmbHG.Verschmelzung96.beschlussRechtzeitig97 k post beschluss))

/-! ## Auskunft (§ 3 Abs 7 bis 9) -/

/-- **§ 3 Abs 7 Satz 3:** Muss der Vorstand vor dem Beschluss über Änderungen informieren? Ja, über jede wesentliche Änderung bei Vermögen, Ertrag oder den Plänen des Hauptgesellschafters seit dem Bericht. Haben alle verzichtet, ist nichts geregelt.
    * @key p3/abs7/satz3 -/
def aenderungMitteilen (alleVerzichten : Bool) (wesentlich : Wertung) : Ausgang := folgeWenn (Wertung.und (Wertung.ofBool (vorbereitungNoetig alleVerzichten)) wesentlich)

/-- Wer wann fragt. -/
inductive Frage where
  /-- Aktionärin oder Aktionär in der Hauptversammlung. -/
  | inHauptversammlung
  /-- Aktionärin oder Aktionär vor der Hauptversammlung. -/
  | aktionaerVorher
  /-- Gesellschafter einer GmbH; `einberufen`: Die Versammlung ist schon einberufen. -/
  | gmbh (einberufen : Bool)
  deriving DecidableEq, Repr

/-- **§ 3 Abs 8 und Abs 9 Satz 4:** Bekommt diese Person Auskunft über Wesentliches beim Hauptgesellschafter? `verweigerungsgrund`: Die Auskunft würde etwa schaden oder wäre strafbar (§ 118 Abs 3 AktG). Nach einem Verzicht aller sagt dieses Gesetz dazu nichts; andere Auskunftsrechte bleiben.
    * @key p3/abs8/satz1
    * @key p3/abs8/satz2
    * @key p3/abs9/satz4 -/
def auskunft (alleVerzichten : Bool) (f : Frage) (wesentlich verweigerungsgrund : Wertung) : Ausgang :=
  if !vorbereitungNoetig alleVerzichten then .nichtGeregelt else match f with
  | .aktionaerVorher | .gmbh false => .nichtGeregelt
  | .inHauptversammlung | .gmbh true => folgeWenn (Wertung.und wesentlich (Wertung.nicht verweigerungsgrund))

/-! ## Beispiele und Sätze -/

/-- **§ 2 Abs 3:** Eine Million Euro Abfindung, eingeladen wird am 2. März 2026: Mit dem ganzen Geld beim Treuhänder am 1. März ist man sicher. Am 2. März kommt es auf die Stunde an, am 3. ist es zu spät. -/
theorem gesausg_treuhaender :
    sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.geld 100000000) = .ja ∧ sicherungGenuegt false true 100000000 (kt 2026 3 2) (kt 2026 3 2) (kt 2026 7 1) (.geld 100000000) = .offen ∧ sicherungGenuegt false true 100000000 (kt 2026 3 3) (kt 2026 3 2) (kt 2026 7 1) (.geld 100000000) = .nein ∧
    sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.geld 99999999) = .nein ∧ sicherungGenuegt false false 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.geld 100000000) = .nein := by
  decide

/-- **§ 2 Abs 3 Satz 3 und 4:** Die Garantie muss bis zur Auszahlung laufen und von einer Bank mit 18,2 Millionen Euro Eigenmitteln kommen. -/
theorem gesausg_garantie :
    sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.garantie 100000000 (kt 2026 7 1) true 1820000000) = .ja ∧ sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.garantie 100000000 (kt 2026 6 30) true 1820000000) = .nein ∧
    sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.garantie 99999999 (kt 2026 7 1) true 1820000000) = .nein ∧ sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.garantie 100000000 (kt 2026 7 1) true 1819999999) = .nein ∧
    sicherungGenuegt false true 100000000 (kt 2026 3 1) (kt 2026 3 2) (kt 2026 7 1) (.garantie 100000000 (kt 2026 7 1) false 1820000000) = .nein := by
  decide

/-- **§ 2 Abs 3 Satz 5:** Eine Hauptgesellschafterin aus der Schweiz braucht bei einer Million Euro Abfindung eine Garantie über weitere 500.000 Euro, eine aus Deutschland nicht. -/
theorem gesausg_zusatzgarantie :
    zusatzgarantie false false 100000000 (kt 2026 5 4) 50000000 (kt 2026 7 4) true = true ∧ zusatzgarantie false false 100000000 (kt 2026 5 4) 49999999 (kt 2026 7 4) true = false ∧ zusatzgarantie false false 100000000 (kt 2026 5 4) 50000000 (kt 2026 7 3) true = false ∧
    zusatzgarantie false false 100000000 (kt 2026 5 4) 50000000 (kt 2026 7 4) false = false ∧ zusatzgarantie false true 100000000 (kt 2026 5 4) 0 (kt 2026 5 4) false = true := by
  decide

/-- **§ 2 Abs 3 Satz 3 und 6:** Droht die Garantie abzulaufen, muss der Treuhänder das Geld holen, außer er bekommt eine neue. -/
theorem gesausg_abrufen (n : Bool) :
    abrufen false .laufzeitEndetVorher false = .besteht ∧ abrufen false .laufzeitEndetVorher true = .ausgeschlossen ∧ abrufen false .ueberpruefungEingeleitet false = .besteht ∧ abrufen false .ueberpruefungEingeleitet true = .ausgeschlossen ∧ abrufen false .keiner n = .nichtGeregelt := by
  cases n <;> decide

/-- **§ 3 Abs 1:** Vier Punkte braucht jeder Bericht, einen fünften, wenn die Bewertung schwierig war. -/
theorem gesausg_bericht :
    berichtFehlt false false [] = [.voraussetzungen, .angemessenheit, .hinweisAbfindung, .hinweisUeberpruefung] ∧ berichtFehlt false true [] = [.voraussetzungen, .angemessenheit, .bewertungsschwierigkeiten, .hinweisAbfindung, .hinweisUeberpruefung] ∧
    berichtFehlt false true [.voraussetzungen, .angemessenheit, .hinweisAbfindung] = [.bewertungsschwierigkeiten, .hinweisUeberpruefung] := by
  decide

/-- **§ 3 Abs 2:** Der Hauptgesellschafter kann den Prüfer nicht allein bestellen lassen. -/
theorem gesausg_pruefer :
    prueferBestellen false true true true = .besteht ∧ prueferBestellen false true true false = .nichtGeregelt ∧ prueferBestellen false false true true = .nichtGeregelt ∧ prueferBestellen false true false false = .offen ∧ prueferBestellen false false false false = .nichtGeregelt := by
  decide

/-- **§ 3 Abs 3, OGH RS0132653:** Fehlt ein vorgeschriebener Aufsichtsrat, ist der Beschluss anfechtbar. -/
theorem gesausg_aufsichtsrat : aufsichtsrat false true false = .berichtNoetig ∧ aufsichtsrat false true true = .berichtNoetig ∧ aufsichtsrat false false true = .anfechtbar ∧ aufsichtsrat false false false = .keinBericht := by
  decide

/-- **§ 3 Abs 5:** Ist die Gesellschaft erst zwei Jahre alt, gibt es zwei Jahresabschlüsse. Mehr als drei braucht es nie. -/
theorem gesausg_unterlagen :
    unterlagen false true true 5 = [.beschlussantrag, .bericht, .pruefungsbericht, .aufsichtsratsbericht, .gutachten, .jahresabschluss, .jahresabschluss, .jahresabschluss] ∧
    unterlagen false false false 2 = [.beschlussantrag, .bericht, .pruefungsbericht, .jahresabschluss, .jahresabschluss] := by
  decide

/-- **§ 3 Abs 4, 5 und 9:** Beschluss am 30. April 2026: Bei der AG muss alles am 30. März bereit sein, samt Hinweis auf die Rechte. Bei der GmbH genügt die Post vom 2. April, bis 15. April ist man sicher. Bei Post vom 16. April liegen 13 volle Tage dazwischen, das ist `offen`; am 17. ist es zu spät. Fällt der Monat der AG auf den 1. Mai zurück, ist man am 30. April sicher. -/
theorem gesausg_frist_unterlagen :
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 3 30) (kt 2026 4 30) (.ag (kt 2026 3 30) (kt 2026 3 30) true) = some .ja ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2026 3 30) (kt 2026 4 30) (.ag (kt 2026 3 31) (kt 2026 3 30) true) = some .nein ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 3 30) (kt 2026 4 30) (.ag (kt 2026 3 30) (kt 2026 3 31) true) = some .nein ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2026 3 30) (kt 2026 4 30) (.ag (kt 2026 3 30) (kt 2026 3 30) false) = some .nein ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 2) true) = some .ja ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 20) true) = some .nein ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 15) true) = some .ja ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 16) true) = some .offen ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 17) true) = some .nein ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 6 1) (.ag (kt 2026 4 30) (kt 2026 4 30) true) = some .ja ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 6 1) (.ag (kt 2026 5 1) (kt 2026 4 30) true) = some .offen ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 6 1) (.ag (kt 2026 5 2) (kt 2026 4 30) true) = some .nein ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 2) false) = some .nein ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2009 7 31) (kt 2009 9 30) (.ag (kt 2009 8 3) (kt 2009 8 3) true) = none ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2009 7 31) (kt 2009 9 30) (.gmbh (kt 2009 7 31) true) = none ∧
    unterlagenRechtzeitig (argKalender .offen) false (kt 2009 7 20) (kt 2009 9 30) (.gmbh (kt 2009 8 3) true) = none ∧ unterlagenRechtzeitig (argKalender .offen) false (kt 2009 8 3) (kt 2009 9 30) (.gmbh (kt 2009 7 20) true) = none := by
  decide +kernel

/-- **§ 3 Abs 7 bis 9:** Bei der GmbH darf man ab der Einberufung fragen, bei der AG in der Versammlung. Über Fragen davor sagt das Gesetz bei der AG nichts. -/
theorem gesausg_auskunft :
    auskunft false .inHauptversammlung .ja .nein = .besteht ∧ auskunft false .inHauptversammlung .ja .ja = .nichtGeregelt ∧ auskunft false .inHauptversammlung .nein .nein = .nichtGeregelt ∧ auskunft false .inHauptversammlung .offen .nein = .offen ∧
    auskunft false .aktionaerVorher .ja .nein = .nichtGeregelt ∧ auskunft false (.gmbh true) .ja .nein = .besteht ∧ auskunft false (.gmbh false) .ja .nein = .nichtGeregelt ∧ aenderungMitteilen false .ja = .besteht ∧ aenderungMitteilen false .nein = .nichtGeregelt := by
  decide

/-- **§ 3 Abs 10:** Verzichten alle, braucht es weder Treuhänder noch Berichte, Prüfer, Unterlagen oder Auskunft, auch wenn sonst alles fehlt. Verzichtet nur einer nicht, bleibt es bei allem. -/
theorem gesausg_verzicht :
    vorbereitungNoetig true = false ∧ vorbereitungNoetig false = true ∧ sicherungGenuegt true false 100000000 (kt 2026 3 3) (kt 2026 3 2) (kt 2026 7 1) (.geld 0) = .ja ∧
    zusatzgarantie true false 100000000 (kt 2026 5 4) 0 (kt 2026 5 4) false = true ∧ abrufen true .laufzeitEndetVorher false = .nichtGeregelt ∧ berichtFehlt true true [] = [] ∧ prueferBestellen true true true true = .nichtGeregelt ∧
    aufsichtsrat true false true = .keinBericht ∧ aufsichtsrat true true true = .keinBericht ∧ unterlagen true true true 3 = [] ∧ unterlagenRechtzeitig (argKalender .offen) true (kt 2026 4 2) (kt 2026 4 30) (.gmbh (kt 2026 4 29) false) = some .ja ∧
    unterlagenRechtzeitig (argKalender .offen) true (kt 2009 7 31) (kt 2009 9 30) (.ag (kt 2009 8 3) (kt 2009 8 3) true) = none ∧
    aenderungMitteilen true .ja = .nichtGeregelt ∧ auskunft true .inHauptversammlung .ja .nein = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.GesAusG.Vorbereitung
