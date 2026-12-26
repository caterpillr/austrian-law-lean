import AustrianLawLean.SpaltG.Spaltungsplan
import AustrianLawLean.ABGB.VerjaehrungKlage
import AustrianLawLean.UGB.FirmenbuchFuehrung
import AustrianLawLean.GmbHG.Stammeinlagen61
import AustrianLawLean.UmwG.Umwandlung

/-!
# Spaltung: Austritt gegen Barabfindung (§§ 9 und 11 SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 9 (`NOR40078510`), § 11 (`NOR40130170`).

* **Werden die Anteile anders verteilt als bisher,** kann jeder aussteigen, der nicht zugestimmt hat. Er bekommt Geld für seine Anteile.
* **Wechselt die Rechtsform,** etwa von der AG zur GmbH, braucht es dafür einen Widerspruch zu Protokoll.
* **Zwei Monate** ab der Bekanntmachung der Eintragung kann man das Angebot annehmen. Weitere zwei Monate später ist das Geld fällig.
* **Ist das Angebot zu niedrig,** setzt das Gericht auf Antrag einen höheren Betrag fest. Den Antrag kann nur stellen, wer das Angebot angenommen hat.
* **Den Beschluss anfechten** kann man wegen der Höhe nicht.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **VfGH G 129/04** (16. Juni 2005): Eine Mindestbeteiligung für den Antrag auf Überprüfung war verfassungswidrig.
* **OGH RS0120152** (6 Ob 161/05b): Auch wer nur ganz wenige Aktien hat, kann den Antrag stellen (`ueberpruefungBeantragen` fragt nicht nach der Beteiligung).
* **OGH RS0113262** (6 Ob 31/00b, 6 Ob 170/01w, 6 Ob 161/05b): Nach altem Recht brauchte es immer einen Widerspruch; siehe Spannungen.

**Materialien** (1334 BlgNR XXII. GP, Erläuterungen zu BGBl. I Nr. 75/2006): Der Widerspruch soll für die Barabfindung ‚nicht mehr erforderlich sein‘. Ist eine Spaltung beides zugleich, gelten die für die Gesellschafter günstigeren Regeln des § 9. Wer das Angebot nicht annimmt, hat von einer Erhöhung durch das Gericht nichts.

## Befunde

* **Wer überprüfen lassen will, muss sich früher entscheiden** (`spaltg_antrag_vor_ende`): Der Antrag geht nur einen Monat lang und setzt die Annahme voraus. Die zwei Monate Bedenkzeit hat man dann nicht.
* **Nicht zustimmen genügt, aber nicht überall** (`spaltg_widerspruch`): Beim bloßen Wechsel der Rechtsform verliert sein Recht, wer nur dagegen stimmt und nicht widerspricht.

## Spannungen

### Seit 2006 braucht es für die Barabfindung keinen Widerspruch mehr
**Art:** Novelle

**Wortlaut:** § 9 Abs 1 SpaltG gibt das Recht seit 20. Mai 2006 jedem, der „einer nicht verhältniswahrenden Spaltung nicht zugestimmt hat“ (`NOR40078510`).

**Rechtsprechung:** OGH RS0113262 (6 Ob 31/00b), 9. März 2000, räumt das Recht nur Gesellschaftern ein, die »dem Spaltungsbeschluss in der Gesellschafterversammlung nicht zugestimmt, sondern Widerspruch zur Niederschrift erklärt haben«.

**Modell:** Der Rechtssatz betrifft den alten Text. `austrittsrecht` folgt für Beschlüsse ab 20. Mai 2006 dem neuen Wortlaut (`spaltg_widerspruch`).

## Auslegung

* **§ 9 Abs 1 Satz 2:** Wer überall im selben Verhältnis beteiligt bleibt, hat kein Austrittsrecht. Das gilt hier nur für § 9 und nicht für den Wechsel der Rechtsform, weil § 11 sonst bei gleicher Verteilung nie wirken würde.
* **§ 9 Abs 1 Satz 4:** Es zählt der Tag, an dem die Annahme ankommt. Endet die Frist an einem Samstag, ist der nächste Werktag `offen`.
* **§ 9 Abs 1 Satz 5:** Der Satz sagt nur, die Zahlung „ist binnen zwei Monaten ab Zugang der Annahmeerklärung fällig und verjährt in drei Jahren“ (`NOR40078510`). Ab wann die drei Jahre laufen, steht nicht da. Für die Fälligkeit sprechen § 1478 ABGB und die Umwandlung: Dort beginnt nach den Erläuterungen (32 BlgNR XX. GP) mit der Fälligkeit ‚zugleich‘ die Verjährung (`UmwG.Umwandlung`). Für den Zugang der Annahme spricht, dass nur er im Satz als Beginn genannt ist. In den zwei Monaten dazwischen ist das Ergebnis `offen`. Fällt die Fälligkeit auf einen Samstag, Sonntag oder Feiertag und darf deshalb später gezahlt werden, gilt das wie bei der Umwandlung auch für die Tage bis dorthin (`UmwG.Umwandlung.letzterZahltag`). Umwandlung und Gesellschafterausschluss haben einen anderen Satzbau: Dort verjährt „der Anspruch“ in einem eigenen Halbsatz ohne genannten Beginn, und das Modell rechnet ab der Fälligkeit und dem letzten Zahltag.
* **§ 11 Abs 1 Satz 2 gegen § 9 Abs 2:** Bei einem Wechsel der Rechtsform steht das Antragsrecht „nur denjenigen Anteilsinhabern zu, die gegen den Spaltungsbeschluss Widerspruch zur Niederschrift erklärt haben“ (`NOR40130170`). Werden zugleich die Anteile anders verteilt, passt auch § 9, der keinen Widerspruch verlangt. Der Wortlaut des § 11 schließt diesen Fall nicht aus. Das Modell folgt den Erläuterungen (1334 BlgNR XXII. GP), nach denen dann die günstigeren Regeln des § 9 gelten: Der Antrag geht auch ohne Widerspruch (`spaltg_ueberpruefung`).
* **§ 9 Abs 2 Satz 2:** Der Antrag setzt eine schon erklärte Annahme voraus.
* **§ 9 Abs 2 Satz 3:** Hat ein anderer rechtzeitig einen Antrag gestellt, beginnt ab dessen Bekanntmachung ein weiterer Monat für alle, die vom Beschluss bis zum Antrag Gesellschafter waren. Das verlangt § 9 Abs 2 Satz 2 ohnehin. Bei allen anderen ist es `offen`.
* **§ 9 Abs 2 Satz 4:** Läuft ein Verfahren zur Überprüfung, kann man das Angebot bis einen Monat nach der letzten Bekanntmachung des Ergebnisses annehmen.

## Zeitlicher Bereich

`austrittsrecht`, `annahmeRechtzeitig` und `verjaehrt` rechnen ab 20. Mai 2006, `ueberpruefungRechtzeitig` für Eintragungen ab 1. August 2009; davor kein Ergebnis. Für Eintragungen bis 30. November 2022 braucht es den Tag der Bekanntmachung in der Ediktsdatei. Die übrigen Funktionen haben kein Datum.

## Nicht modelliert

* @nicht-modelliert p9/abs1/satz3: Erwerb eigener Anteile durch die GmbH nach den Regeln für Aktien.
* Was angemessen ist; das Verfahren der Überprüfung nach den §§ 225d bis 225m AktG (`AktG.Ueberpruefung225c`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 und 11 SpaltG, OGH RS0120152, RS0113262, VfGH G 129/04 (Austritt gegen Barabfindung bei anderer Verteilung der Anteile oder Wechsel der Rechtsform, Annahme in zwei Monaten, Fälligkeit und Verjährung, gerichtliche Überprüfung, Ausschluss der Anfechtung) | `spaltg_widerspruch`, `spaltg_austritt`, `spaltg_annahme`, `spaltg_zahlung`, `spaltg_ueberpruefung`, `spaltg_antrag_vor_ende`, `spaltg_anfechtungsgruende`

namespace AustrianLawLean.SpaltG.Barabfindung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.UGB.FirmenbuchFuehrung (bekanntmachungstag10)

/-! ## Wer aussteigen kann (§ 9 Abs 1, § 11 Abs 1) -/

/-- Welche Besonderheit die Spaltung hat. -/
structure Spaltung where
  /-- Die Anteile werden anders verteilt als bisher (§ 8 Abs 3). -/
  nichtVerhaeltniswahrend : Bool
  /-- Die neue Gesellschaft hat eine andere Rechtsform. -/
  andereRechtsform : Bool
  deriving DecidableEq, Repr

/-- Ein Gesellschafter der übertragenden Gesellschaft. -/
structure Gesellschafter where
  zugestimmt : Bool
  /-- Er hat gegen den Beschluss Widerspruch zu Protokoll erklärt. -/
  widerspruch : Bool
  /-- Er ist an allen Gesellschaften im selben Verhältnis beteiligt wie bisher. -/
  ueberallGleichBeteiligt : Bool
  /-- Er war vom Beschluss an durchgehend Gesellschafter. -/
  durchgehend : Wertung
  deriving DecidableEq, Repr

/-- Hat er nach § 9 oder nach § 11 ein Recht auszusteigen, wenn man von der Dauer der Beteiligung absieht? -/
def grundsaetzlich (s : Spaltung) (g : Gesellschafter) : Bool :=
  (s.nichtVerhaeltniswahrend && !g.zugestimmt && !g.ueberallGleichBeteiligt) || (s.andereRechtsform && g.widerspruch)

/-- **§ 9 Abs 1 Satz 1 und 2, § 11 Abs 1:** Kann der Gesellschafter eine angemessene Barabfindung verlangen? Beschluss vor dem 20. Mai 2006 oder jemand hat zugestimmt und zugleich widersprochen: kein Ergebnis.
    * @key p9/abs1/satz1
    * @key p9/abs1/satz2
    * @key p11/abs1/satz1
    * @key p11/abs1/satz2 -/
def austrittsrecht (beschluss : Datum) (s : Spaltung) (g : Gesellschafter) : Option Ausgang :=
  if Datum.lt beschluss ⟨2006, 5, 20⟩ || (g.zugestimmt && g.widerspruch) then none
  else some (if grundsaetzlich s g then GmbHG.Stammeinlagen61.ausWertung61 g.durchgehend else .ausgeschlossen)

/-! ## Annahme und Zahlung (§ 9 Abs 1 und Abs 2 letzter Satz) -/

/-- Ob jemand die Höhe der Barabfindung gerichtlich überprüfen lässt. -/
inductive Verfahren where
  | keines
  | laeuft
  /-- Beendet; letzte Bekanntmachung des Ergebnisses (§ 225k Abs 1 AktG) an diesem Tag. -/
  | beendet (bekanntgemacht : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 9 Abs 1 Satz 4, Abs 2 Satz 4:** Kommt die Annahme des Angebots am Tag `annahme` rechtzeitig an? Eintragung vor dem 20. Mai 2006 oder Annahme oder Verfahrensende vor der Bekanntmachung der Eintragung: kein Ergebnis. Endet das Verfahren so früh, dass der Monat danach vor den zwei Monaten abläuft, ist der Rest `offen`.
    * @key p9/abs1/satz4
    * @key p9/abs2/satz4 -/
def annahmeRechtzeitig (k : Fristkalender) (eintragung : KalenderTag) (ediktsdatei : Option KalenderTag) (v : Verfahren) (annahme : KalenderTag) : Option Wertung :=
  if Datum.lt eintragung.1 ⟨2006, 5, 20⟩ then none
  else (bekanntmachungstag10 eintragung.1 (ediktsdatei.map (·.1))).bind fun b =>
    if Datum.lt annahme.1 b || (match v with | .beendet e => Datum.lt e.1 b | _ => false) then none
    else
      let bis := fun (d : Datum) => (GmbHG.Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k d.toTag).rechtzeitig annahme.1.toTag
      some (match v with
        | .keines => bis (b.plusMonate 2)
        | .laeuft => .ja
        | .beendet e => if bis (e.1.plusMonate 1) = .nein && bis (b.plusMonate 2) != .nein then .offen else bis (e.1.plusMonate 1))

/-- **§ 9 Abs 1 Satz 5:** Wann ist die Barabfindung fällig? Zwei Monate, nachdem die Annahme angekommen ist.
    * @key p9/abs1/satz5 -/
def faellig (annahme : KalenderTag) : Datum := annahme.1.plusMonate 2

/-- **§ 9 Abs 1 Satz 5:** Ist die Barabfindung verjährt, wenn am Tag `klage` geklagt wird? Drei Jahre. Das Gesetz sagt nicht, ab wann: Gerechnet wird ab dem Zugang der Annahme und ab dem letzten Zahltag, der Fälligkeit zwei Monate später oder dem nächsten Werktag; wo das nicht übereinstimmt, ist es `offen`. `hemmungBehauptet`: Es gab etwas, das die Frist anhält oder neu beginnen lässt. Beschluss vor dem 20. Mai 2006, Annahme vor dem Beschluss oder Klage vor der Annahme: kein Ergebnis.
    * @key p9/abs1/satz5 -/
def verjaehrt (k : Fristkalender) (beschluss annahme klage : KalenderTag) (hemmungBehauptet : Bool) : Option Wertung :=
  if Datum.lt beschluss.1 ⟨2006, 5, 20⟩ || Datum.lt annahme.1 beschluss.1 || Datum.lt klage.1 annahme.1 then none
  else
    let ab := fun (beginn : Datum) => ABGB.VerjaehrungKlage.verjaehrtBeiKlage k beginn (beginn.plusJahre 3) klage.1 hemmungBehauptet
    let zahltag := Datum.ofTag (UmwG.Umwandlung.letzterZahltag k annahme.1).spaet
    some (if ab annahme.1 = ab zahltag then ab annahme.1 else .offen)

/-- Was außer der Abfindung selbst geschuldet ist. -/
inductive Nebenpflicht where
  /-- Die Kosten der Übertragung trägt, wer die Anteile erwirbt. -/
  | uebertragungskosten
  /-- Für Abfindung und Kosten ist Sicherheit zu leisten. -/
  | sicherheit
  deriving DecidableEq, Repr

/-- Wen man in Anspruch nehmen kann. -/
inductive Schuldner where
  | erwerber
  /-- Jede beteiligte Gesellschaft, für den ganzen Betrag. -/
  | beteiligteGesellschaft
  deriving DecidableEq, Repr

/-- **§ 9 Abs 1 Satz 6 bis 8:** Muss diese Person für die Abfindung selbst (`none`) oder die Nebenpflicht einstehen? Wer die Sicherheit leisten muss, sagt das Gesetz nicht.
    * @key p9/abs1/satz6
    * @key p9/abs1/satz7
    * @key p9/abs1/satz8 -/
def schuldet : Schuldner → Option Nebenpflicht → Ausgang
  | .erwerber, some .uebertragungskosten => .besteht
  | .beteiligteGesellschaft, none => .besteht
  | _, some .sicherheit => .offen
  | .erwerber, none => .nichtGeregelt
  | .beteiligteGesellschaft, some .uebertragungskosten => .nichtGeregelt

/-! ## Überprüfung durch das Gericht (§ 9 Abs 2) -/

/-- **§ 9 Abs 2 Satz 2, § 11 Abs 1 Satz 2:** Kann der Gesellschafter am Tag `antrag` eine höhere Barabfindung beantragen, soweit es nicht auf die Frist ankommt? Er muss das Recht auf Barabfindung haben und das Angebot schon angenommen haben.
    * @key p9/abs2/satz2
    * @key p11/abs1/satz2 -/
def ueberpruefungBeantragen (beschluss : Datum) (s : Spaltung) (g : Gesellschafter) (angenommen : Option KalenderTag) (antrag : KalenderTag) : Option Ausgang :=
  (austrittsrecht beschluss s g).map fun a => if angenommen.any (fun t => Datum.le t.1 antrag.1) then a else .ausgeschlossen

/-- **§ 9 Abs 2 Satz 3 mit § 225e Abs 2 AktG:** Kommt der Antrag rechtzeitig? Ein Monat ab der Bekanntmachung der Eintragung, bei einem fremden Antrag (`andererAntrag`) auch ein Monat ab dessen Bekanntmachung.
    * @key p9/abs2/satz3 -/
def ueberpruefungRechtzeitig (k : Fristkalender) (eintragung : KalenderTag) (ediktsdatei andererAntrag : Option KalenderTag) (durchgehend : Bool) (aufgabe einlangen : KalenderTag) (richtigesGericht : Bool) : Option Wertung :=
  AktG.Ueberpruefung225c.antragRechtzeitig225e k eintragung ediktsdatei andererAntrag (if durchgehend then .ja else .offen) aufgabe.1.toTag einlangen.1.toTag richtigesGericht

/-- Womit jemand den Beschluss bekämpfen will. -/
inductive Anfechtungsgrund where
  /-- Das Umtauschverhältnis oder die Zuzahlung ist unangemessen. -/
  | umtauschverhaeltnis
  /-- Die Anteile sind unangemessen aufgeteilt. -/
  | aufteilung
  /-- Die Barabfindung ist zu niedrig. -/
  | barabfindung
  /-- Diese Punkte sind in den Berichten schlecht erklärt. -/
  | erlaeuterungen
  /-- Etwas anderes, etwa ein Fehler bei der Einberufung. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 9 Abs 2 Satz 1:** Kann eine Klage gegen den Spaltungsbeschluss darauf gestützt werden? Über andere Gründe sagt diese Stelle nichts.
    * @key p9/abs2/satz1 -/
def anfechtbarWegen : Anfechtungsgrund → Ausgang
  | .anderes => .nichtGeregelt
  | _ => .ausgeschlossen

/-! ## Beispiele und Sätze -/

/-- **§ 9 Abs 1, § 11 Abs 1:** Wer nicht zustimmt, aber auch nicht widerspricht, kann aussteigen, wenn die Anteile anders verteilt werden. Wechselt nur die Rechtsform, kann er es nicht. Vor der Änderung 2006 gibt es hier kein Ergebnis. -/
theorem spaltg_widerspruch :
    austrittsrecht ⟨2026, 3, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ = some .besteht ∧ austrittsrecht ⟨2026, 3, 2⟩ ⟨false, true⟩ ⟨false, false, false, .ja⟩ = some .ausgeschlossen ∧
    austrittsrecht ⟨2026, 3, 2⟩ ⟨false, true⟩ ⟨false, true, true, .ja⟩ = some .besteht ∧ austrittsrecht ⟨2026, 3, 2⟩ ⟨false, true⟩ ⟨true, true, true, .ja⟩ = none ∧ austrittsrecht ⟨2026, 3, 2⟩ ⟨true, true⟩ ⟨false, false, false, .ja⟩ = some .besteht ∧
    austrittsrecht ⟨2006, 5, 20⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ = some .besteht ∧ austrittsrecht ⟨2006, 5, 19⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ = none := by
  decide

/-- **§ 9 Abs 1 Satz 1 und 2:** Kein Austrittsrecht hat, wer zugestimmt hat, wer überall gleich beteiligt bleibt oder wer erst nach dem Beschluss Gesellschafter wurde. -/
theorem spaltg_austritt :
    austrittsrecht ⟨2026, 3, 2⟩ ⟨true, false⟩ ⟨true, false, false, .ja⟩ = some .ausgeschlossen ∧ austrittsrecht ⟨2026, 3, 2⟩ ⟨true, false⟩ ⟨false, true, true, .ja⟩ = some .ausgeschlossen ∧
    austrittsrecht ⟨2026, 3, 2⟩ ⟨true, false⟩ ⟨false, true, false, .nein⟩ = some .ausgeschlossen ∧ austrittsrecht ⟨2026, 3, 2⟩ ⟨true, false⟩ ⟨false, true, false, .offen⟩ = some .offen ∧
    austrittsrecht ⟨2026, 3, 2⟩ ⟨false, false⟩ ⟨false, true, false, .ja⟩ = some .ausgeschlossen := by
  decide

/-- **§ 9 Abs 1 Satz 4, Abs 2 Satz 4:** Ist die Spaltung am 2. März 2026 eingetragen, kann das Angebot bis 2. Mai 2026 angenommen werden. Das ist ein Samstag; ob auch Montag, 4. Mai, noch genügt, ist `offen`. Läuft ein Verfahren zur Höhe, bleibt es offen bis einen Monat nach der Bekanntmachung des Ergebnisses. -/
theorem spaltg_annahme :
    annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .keines (kt 2026 5 2) = some .ja ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .keines (kt 2026 5 4) = some .offen ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .keines (kt 2026 5 5) = some .nein ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .laeuft (kt 2026 12 1) = some .ja ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2027 2 1)) (kt 2027 3 1) = some .ja ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2027 2 1)) (kt 2027 3 2) = some .nein ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2026 3 16)) (kt 2026 4 16) = some .ja ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2026 3 16)) (kt 2026 4 17) = some .offen ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2026 3 16)) (kt 2026 5 5) = some .nein ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2026 3 1)) (kt 2026 3 3) = none ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none (.beendet (kt 2026 3 2)) (kt 2026 4 2) = some .ja ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .keines (kt 2026 3 1) = none ∧ annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .keines (kt 2026 3 2) = some .ja ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2006 5 19) (some (kt 2006 5 22)) .keines (kt 2006 6 1) = none ∧ annahmeRechtzeitig (argKalender .offen) (kt 2006 5 20) (some (kt 2006 5 22)) .keines (kt 2006 6 1) = some .ja ∧
    annahmeRechtzeitig (argKalender .offen) (kt 2022 11 30) none .keines (kt 2022 12 5) = none := by
  decide +kernel

/-- **§ 9 Abs 1 Satz 5 bis 8:** Kommt die Annahme am 1. April 2026 an, ist am 1. Juni 2026 zu zahlen. Klagen kann man sicher bis Dienstag, 3. April 2029, weil der 1. April der Ostersonntag ist. Nach dem 1. Juni 2029 ist es zu spät. Dazwischen ist es `offen`. Kommt sie am 2. März 2026 an, ist am Samstag, 2. Mai, zu zahlen, vielleicht erst am Montag: Auch der 3. und 4. Mai 2029 sind dann `offen`. Schuldner ist jede beteiligte Gesellschaft für den ganzen Betrag. -/
theorem spaltg_zahlung :
    let zuSpaet := verjaehrt (argKalender .offen) (kt 2026 2 2)
    faellig (kt 2026 4 1) = ⟨2026, 6, 1⟩ ∧ zuSpaet (kt 2026 4 1) (kt 2029 4 3) false = some .nein ∧ zuSpaet (kt 2026 4 1) (kt 2029 4 4) false = some .offen ∧ zuSpaet (kt 2026 4 1) (kt 2029 6 1) false = some .offen ∧ zuSpaet (kt 2026 4 1) (kt 2029 6 2) false = some .ja ∧ zuSpaet (kt 2026 4 1) (kt 2029 6 2) true = some .offen ∧
    zuSpaet (kt 2026 3 2) (kt 2029 5 3) false = some .offen ∧ zuSpaet (kt 2026 3 2) (kt 2029 5 4) false = some .offen ∧ zuSpaet (kt 2026 3 2) (kt 2029 5 5) false = some .ja ∧
    zuSpaet (kt 2026 2 1) (kt 2026 6 1) false = none ∧ zuSpaet (kt 2026 4 1) (kt 2026 3 31) false = none ∧ zuSpaet (kt 2026 2 2) (kt 2026 2 2) false = some .nein ∧ verjaehrt (argKalender .offen) (kt 2006 5 19) (kt 2006 8 1) (kt 2006 9 1) false = none ∧ verjaehrt (argKalender .offen) (kt 2006 5 20) (kt 2006 8 1) (kt 2006 9 1) false = some .nein ∧
    schuldet .beteiligteGesellschaft none = .besteht ∧ schuldet .erwerber none = .nichtGeregelt ∧ schuldet .erwerber (some .uebertragungskosten) = .besteht ∧ schuldet .beteiligteGesellschaft (some .uebertragungskosten) = .nichtGeregelt ∧
    schuldet .beteiligteGesellschaft (some .sicherheit) = .offen ∧ schuldet .erwerber (some .sicherheit) = .offen := by
  decide +kernel

/-- **§ 9 Abs 2 Satz 2 und 3:** Eingetragen am 2. März 2026: Der Antrag auf eine höhere Abfindung muss bis 2. April 2026 bei Gericht sein, und das Angebot muss schon angenommen sein. Ob es genügt, ihn an diesem Tag abzuschicken, ist `offen`. -/
theorem spaltg_ueberpruefung :
    ueberpruefungBeantragen ⟨2026, 2, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ (some (kt 2026 3 30)) (kt 2026 3 30) = some .besteht ∧ ueberpruefungBeantragen ⟨2026, 2, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ (some (kt 2026 3 31)) (kt 2026 3 30) = some .ausgeschlossen ∧
    ueberpruefungBeantragen ⟨2026, 2, 2⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ none (kt 2026 3 30) = some .ausgeschlossen ∧ ueberpruefungBeantragen ⟨2026, 2, 2⟩ ⟨false, true⟩ ⟨false, false, false, .ja⟩ (some (kt 2026 3 30)) (kt 2026 3 30) = some .ausgeschlossen ∧
    ueberpruefungBeantragen ⟨2026, 2, 2⟩ ⟨true, true⟩ ⟨false, false, false, .ja⟩ (some (kt 2026 3 30)) (kt 2026 3 30) = some .besteht ∧
    ueberpruefungBeantragen ⟨2006, 5, 19⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ none (kt 2026 3 30) = none ∧ ueberpruefungBeantragen ⟨2006, 5, 20⟩ ⟨true, false⟩ ⟨false, false, false, .ja⟩ none (kt 2026 3 30) = some .ausgeschlossen ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none true (kt 2026 4 2) (kt 2026 4 2) true = some .ja ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none true (kt 2026 4 2) (kt 2026 4 7) true = some .offen ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none true (kt 2026 4 2) (kt 2026 4 7) false = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) true (kt 2026 6 2) (kt 2026 6 2) true = some .ja ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none (some (kt 2026 5 4)) false (kt 2026 6 2) (kt 2026 6 2) true = some .offen ∧
    ueberpruefungRechtzeitig (argKalender .offen) (kt 2009 7 31) (some (kt 2009 8 3)) none true (kt 2009 8 4) (kt 2009 8 4) true = none := by
  decide +kernel

/-- **§ 9 Abs 1 Satz 4 und Abs 2 Satz 2:** Eingetragen am 2. März 2026. Am 20. April kann man das Angebot noch annehmen, aber nicht mehr überprüfen lassen, solange niemand anderer einen Antrag gestellt hat. -/
theorem spaltg_antrag_vor_ende :
    annahmeRechtzeitig (argKalender .offen) (kt 2026 3 2) none .keines (kt 2026 4 20) = some .ja ∧ ueberpruefungRechtzeitig (argKalender .offen) (kt 2026 3 2) none none true (kt 2026 4 20) (kt 2026 4 20) true = some .nein := by
  decide +kernel

/-- **§ 9 Abs 2 Satz 1:** Wegen der Höhe, der Aufteilung oder schlechter Erklärungen dazu kann niemand anfechten. -/
theorem spaltg_anfechtungsgruende (g : Anfechtungsgrund) : anfechtbarWegen g = .ausgeschlossen ↔ g ≠ .anderes := by
  cases g <;> decide

end AustrianLawLean.SpaltG.Barabfindung
