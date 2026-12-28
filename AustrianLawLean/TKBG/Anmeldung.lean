import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Anmeldung (§ 22d)

Wortlaut aus dem RIS, Fassung vom 27. Dezember 2026 (Gesetzesnummer 20000439), CC BY 4.0.

§ 22d Abs 1, Dokumentnummer LTI40056467:

„Die Aufnahme in eine Kinderbetreuungseinrichtung bedarf der Anmeldung des Kindes für jedes Kinderbetreuungsjahr
durch die Eltern. Die Anmeldung hat unter Angabe der gewünschten Tages- und Wochenbetreuungszeiten a) digital über
die Vermittlungsplattform (§ 22c), b) schriftlich bei der Gemeinde, in der sich der Hauptwohnsitz des Kindes
befindet, oder c) schriftlich bei einem privaten Erhalter einer Kinderbetreuungseinrichtung zu erfolgen;“

„Besteht bereits ein aufrechter Betreuungsvertrag mit einem Erhalter, so bedarf es keiner weiteren Anmeldung für
das kommende Kinderbetreuungsjahr. Lediglich die beabsichtigte Beendigung des Betreuungsverhältnisses oder eine
beabsichtigte Änderung des Betreuungsausmaßes im kommenden Kinderbetreuungsjahr sind zu melden (Änderungs- bzw.
Abmeldung).“

§ 22d Abs 2 und 3, Dokumentnummer LTI40056467:

„Eine Anmeldung oder eine Änderungs- bzw. Abmeldung nach Abs. 1 hat jeweils für das kommende
Kinderbetreuungsjahr in der Zeit vom 1. Dezember bis zum 31. Jänner des vorangehenden Kinderbetreuungsjahres zu
erfolgen; soweit eine solche Meldung für einen Hortplatz erfolgt, verlängert sich dieser Zeitraum bis zum 30.
April des vorangehenden Kinderbetreuungsjahres.“

„Eine Anmeldung oder eine Änderungs- bzw. Abmeldung nach Abs. 1 im laufenden Kinderbetreuungsjahr ist auch
außerhalb der im Abs. 2 genannten Frist zulässig.“

Das Kinderbetreuungsjahr läuft vom 1. September bis zum 31. August (§ 2 Abs 16, `LTI40049360`). Ein
Kinderbetreuungsjahr heißt hier nach dem Jahr, in dem es beginnt (`jahr = 2027` ist 2027/28).

## Geltungsbeginn

§ 22d gilt seit 1. Dezember 2025 (LGBl. Nr. 71/2025, Art. II Abs 1). Die erste Zeit zur Anmeldung nach dieser
Bestimmung war damit die für 2026/27; für frühere Kinderbetreuungsjahre antwortet das Modell `nichtGeregelt`.
Die Verlängerung für Hortplätze steht erst seit 19. Dezember 2026 im Text (LGBl. Nr. 97/2026, Art. I Z 2; Art. II:
in Kraft mit Ablauf des Tages der Kundmachung am 18. Dezember 2026; davor `LTI40053200`). Die Novelle hat keine
Übergangsbestimmung. Für 2027/28 lief die Zeit zur Anmeldung beim Inkrafttreten noch.
**Anwendung:** Das Modell wendet die Verlängerung auf 2027/28 und später an, auf 2026/27 (Ende am 31. Jänner 2026)
nicht.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Entscheidungstexten (`ris.py judikatur`, Suchworte ‚Kinderbetreuungsgesetz UND
Tirol‘): LVwG 16 Treffer, VwGH 2, VfGH und ordentliche Gerichte keiner. Die Treffer sind nach Normenangabe und Auszügen
gesichtet, die Erwägungen nur bei der folgenden Entscheidung gelesen.

Unter den gesichteten Treffern ist keine Entscheidung zur Anmeldung nach § 22d.

## Lesart

* **Ende an einem freien Tag.** Weder das Gesetz noch ein Rechtssatz sagt, ob das Ende der Zeit (31. Jänner 2027
  ist ein Sonntag) auf den nächsten Werktag rückt. Bis zum genannten Tag ist die Meldung rechtzeitig, nach dem
  nächsten Werktag nicht, dazwischen `offen`.
* **Vor dem 1. Dezember.** Die Zeit beginnt am 1. Dezember. Was für eine frühere Meldung gilt, sagt der Text nicht;
  sie heißt hier `vorBeginn`, ohne Rechtsfolge.
* **Aufrechter Vertrag** (Abs 1): gemeint ist der Vertrag über dieses Betreuungsverhältnis, der das kommende Jahr
  erfasst. Ein Kindergartenvertrag erspart nach dieser Lesart nicht die Anmeldung für den Hort.

## Befunde

* **Hort bis 30. April.** Eine Meldung für einen Hortplatz für 2027/28 am 30. April 2027 liegt noch in der Zeit, für
  einen anderen Platz nicht (`hort_und_andere`).
* **Zwischen dem Ende der Zeit und dem 1. September** steht keine Regel im Text: Abs 3 erlaubt Meldungen nur ‚im
  laufenden Kinderbetreuungsjahr‘ außerhalb der Frist. Eine Meldung im März 2027 für 2027/28 heißt hier `nachEnde`;
  das Modell sagt nicht, dass sie unwirksam ist (`maerz_nach_ende`).

## Nicht modelliert

* § 1 Abs 2 (Ausnahmen vom Geltungsbereich, etwa Praxiskindergärten, der Betreuungsteil ganztägiger Schulen,
  Schülerheime): Vorausgesetzt ist eine Einrichtung, für die das Gesetz gilt.
* § 22d Abs 4 (Abfrage des Hauptwohnsitzes im Zentralen Melderegister): Befugnis der Gemeinde.
* Die Angabe der gewünschten Betreuungszeiten und die Verordnung über Ablauf und Arbeitsprozesse (§ 22c Abs 2).
* Die Fassungen der Anmeldung vor dem 1. Dezember 2025.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22d TKBG (Tirol): Anmeldung für das Kinderbetreuungsjahr, Zeitfenster, Hortplätze, Meldewege | `hort_und_andere`, `maerz_nach_ende`

namespace AustrianLawLean.TKBG.Anmeldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erstes Kinderbetreuungsjahr, für das nach § 22d in der Fassung ab 1. Dezember 2025 angemeldet wurde. -/
def geltungsbeginnJahr : Nat := 2026

/-- @key 20000439/p22d/abs2
    Die Zeit endet für Hortplätze ab dem Kinderbetreuungsjahr 2027/28 am 30. April, sonst am 31. Jänner des Jahres, in
    dem das Kinderbetreuungsjahr beginnt. `none` vor 2026/27 (§ 22d galt noch nicht). -/
def fensterEnde (jahr : Nat) (hort : Bool) : Option Datum :=
  if jahr < geltungsbeginnJahr then none
  else if hort && decide (2027 ≤ jahr) then some ⟨jahr, 4, 30⟩
  else some ⟨jahr, 1, 31⟩

/-- § 22d Abs 2: Beginn der Zeit, der 1. Dezember des vorangehenden Jahres. -/
def fensterBeginn (jahr : Nat) : Datum := ⟨jahr - 1, 12, 1⟩

/-- Was gemeldet wird (§ 22d Abs 1). -/
inductive Art where
  | anmeldung
  | aenderung
  | abmeldung
  deriving DecidableEq, Repr

/-- Die Tatsachen einer Meldung. -/
structure Meldung where
  /-- Beginnjahr des Kinderbetreuungsjahres, für das gemeldet wird. -/
  jahr : Nat
  /-- Tag der Meldung. -/
  tag : Datum
  /-- Für einen Hortplatz. -/
  hort : Bool
  art : Art
  /-- Besteht über dieses Betreuungsverhältnis ein aufrechter Vertrag, der das kommende Jahr erfasst (§ 22d Abs 1,
      **Lesart**)? Ein Kindergartenvertrag zählt nicht für die Anmeldung zum Hort. -/
  vertragAufrecht : Bool

/-- Wie eine Meldung zeitlich liegt. -/
inductive Lage where
  /-- Kinderbetreuungsjahr vor 2026/27: nicht modelliert. § 22d Abs 3 galt für Meldungen im laufenden Jahr 2025/26
      seit 1. Dezember 2025 schon; diese beantwortet das Modell nicht. -/
  | nichtGeregelt
  /-- Bei aufrechtem Vertrag braucht es keine neue Anmeldung (§ 22d Abs 1). -/
  | nichtErforderlich
  /-- Vor dem 1. Dezember; der Text nennt keine Folge. -/
  | vorBeginn
  /-- In der Zeit des Abs 2. -/
  | imFenster
  /-- Zwischen dem genannten Ende und dem nächsten Werktag. -/
  | endeOffen
  /-- Nach dem Ende, vor Beginn des Kinderbetreuungsjahres. -/
  | nachEnde
  /-- Im laufenden Kinderbetreuungsjahr (§ 22d Abs 3). -/
  | laufendesJahr
  /-- Nach Ende des Kinderbetreuungsjahres. -/
  | vorbei
  deriving DecidableEq, Repr

/-- @key 20000439/p22d/abs1
    @key 20000439/p22d/abs3
    @nicht-modelliert 20000439/p22d/abs4: Befugnis der Gemeinde zur Abfrage des Melderegisters, ohne Zahl oder Frist.
    § 22d Abs 1 bis 3: die zeitliche Lage einer Meldung. -/
def lage (m : Meldung) : Lage :=
  match fensterEnde m.jahr m.hort with
  | none => .nichtGeregelt
  | some ende =>
    if m.art == .anmeldung && m.vertragAufrecht then .nichtErforderlich
    else if Datum.lt m.tag (fensterBeginn m.jahr) then .vorBeginn
    else if Datum.lt ⟨m.jahr + 1, 8, 31⟩ m.tag then .vorbei
    else if Datum.le ⟨m.jahr, 9, 1⟩ m.tag then .laufendesJahr
    else match Fristende.rechtzeitigMitOderOhneVerschiebung ende m.tag with
      | .ja => .imFenster
      | .offen => .endeOffen
      | .nein => .nachEnde

/-- Wie die Meldung eingebracht wird (§ 22d Abs 1 lit a bis c). -/
inductive Weg where
  | plattform
  /-- Schriftlich bei einer Gemeinde; `hauptwohnsitz`: die Gemeinde des Hauptwohnsitzes des Kindes. -/
  | gemeinde (hauptwohnsitz : Bool)
  | privaterErhalter
  /-- Mündlich oder telefonisch. -/
  | muendlich
  deriving DecidableEq, Repr

/-- @key 20000439/p22d/abs1
    Ist der Weg einer der drei des § 22d Abs 1? Die Gemeinde ist nur die des Hauptwohnsitzes.
    Gilt für Meldungen ab dem 1. Dezember 2025 (LGBl. Nr. 71/2025). -/
def wegVorgesehen : Weg → Bool
  | .plattform => true
  | .gemeinde hws => hws
  | .privaterErhalter => true
  | .muendlich => false

/-- § 22d Abs 1 Halbsatz 2: Wer eine Meldung nach lit b oder c bekommt, hat sie in die Vermittlungsplattform zu
    übertragen. Gilt für Meldungen ab dem 1. Dezember 2025 (LGBl. Nr. 71/2025). -/
def inPlattformZuUebertragen : Weg → Bool
  | .gemeinde hws => hws
  | .privaterErhalter => true
  | .plattform => false
  | .muendlich => false

/-! ## Grenzen -/

/-- § 22d Abs 2: Hort 2027/28 und später bis 30. April, 2026/27 noch bis 31. Jänner; davor nicht geregelt. -/
theorem ende_beispiele_tkbg :
    fensterEnde 2027 true = some ⟨2027, 4, 30⟩ ∧ fensterEnde 2027 false = some ⟨2027, 1, 31⟩ ∧
      fensterEnde 2026 true = some ⟨2026, 1, 31⟩ ∧ fensterEnde 2025 true = none := by
  decide

/-- Ab 2027/28 endet die Zeit für Hortplätze für jedes Jahr am 30. April. -/
theorem hort_ende_ab_2027 (j : Nat) (h : 2027 ≤ j) : fensterEnde j true = some ⟨j, 4, 30⟩ := by
  have h' : ¬ j < geltungsbeginnJahr := by unfold geltungsbeginnJahr; omega
  simp [fensterEnde, h', h]

example : fensterEnde 2031 true = some ⟨2031, 4, 30⟩ := hort_ende_ab_2027 2031 (by decide)

/-- Am 30. April 2027 ist eine Meldung für den Hort in der Zeit, für einen anderen Platz nach dem Ende. Der 30. April
    2027 ist ein Freitag, das Ende rückt nicht: am 1. Mai ist auch die Meldung für den Hort nach dem Ende. -/
theorem hort_und_andere :
    lage ⟨2027, ⟨2027, 4, 30⟩, true, .anmeldung, false⟩ = .imFenster ∧
      lage ⟨2027, ⟨2027, 4, 30⟩, false, .anmeldung, false⟩ = .nachEnde ∧
      lage ⟨2027, ⟨2027, 5, 1⟩, true, .anmeldung, false⟩ = .nachEnde := by
  decide +kernel

/-- Der 31. Jänner 2027 ist ein Sonntag: am 1. Februar offen, am 2. Februar nach dem Ende; der 1. Dezember 2026 liegt in
    der Zeit, der 30. November 2026 davor. -/
theorem januar_grenze :
    lage ⟨2027, ⟨2027, 1, 31⟩, false, .anmeldung, false⟩ = .imFenster ∧
      lage ⟨2027, ⟨2027, 2, 1⟩, false, .anmeldung, false⟩ = .endeOffen ∧
      lage ⟨2027, ⟨2027, 2, 2⟩, false, .anmeldung, false⟩ = .nachEnde ∧
      lage ⟨2027, ⟨2026, 12, 1⟩, false, .anmeldung, false⟩ = .imFenster ∧
      lage ⟨2027, ⟨2026, 11, 30⟩, false, .anmeldung, false⟩ = .vorBeginn := by
  decide +kernel

/-- Eine Meldung im März 2027 für 2027/28 liegt nach dem Ende; ab 1. September 2027 ist sie im laufenden Jahr
    zulässig, nach dem 31. August 2028 ist das Jahr vorbei. -/
theorem maerz_nach_ende :
    lage ⟨2027, ⟨2027, 3, 15⟩, false, .anmeldung, false⟩ = .nachEnde ∧
      lage ⟨2027, ⟨2027, 8, 31⟩, false, .anmeldung, false⟩ = .nachEnde ∧
      lage ⟨2027, ⟨2027, 9, 1⟩, false, .anmeldung, false⟩ = .laufendesJahr ∧
      lage ⟨2027, ⟨2028, 8, 31⟩, false, .anmeldung, false⟩ = .laufendesJahr ∧
      lage ⟨2027, ⟨2028, 9, 1⟩, false, .anmeldung, false⟩ = .vorbei := by
  decide +kernel

/-- § 22d Abs 1: Bei aufrechtem Vertrag braucht es keine neue Anmeldung; Änderung und Abmeldung sind aber in der Zeit
    zu melden. -/
theorem vertrag_beispiele :
    lage ⟨2027, ⟨2027, 1, 10⟩, false, .anmeldung, true⟩ = .nichtErforderlich ∧
      lage ⟨2027, ⟨2027, 1, 10⟩, false, .aenderung, true⟩ = .imFenster ∧
      lage ⟨2027, ⟨2027, 3, 10⟩, false, .abmeldung, true⟩ = .nachEnde ∧
      lage ⟨2025, ⟨2025, 1, 10⟩, false, .anmeldung, false⟩ = .nichtGeregelt := by
  decide +kernel

example : wegVorgesehen .plattform = true ∧ wegVorgesehen (.gemeinde true) = true ∧ wegVorgesehen (.gemeinde false) = false ∧
    wegVorgesehen .privaterErhalter = true ∧ wegVorgesehen .muendlich = false := by decide

example : inPlattformZuUebertragen (.gemeinde true) = true ∧ inPlattformZuUebertragen .privaterErhalter = true ∧
    inPlattformZuUebertragen .plattform = false ∧ inPlattformZuUebertragen .muendlich = false ∧
    inPlattformZuUebertragen (.gemeinde false) = false := by decide

end AustrianLawLean.TKBG.Anmeldung
