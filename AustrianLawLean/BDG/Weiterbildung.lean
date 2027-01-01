import AustrianLawLean.BDG.Grundausbildung

/-!
# Bundesbeamte: Management-Training für Leitungsfunktionen und Verwaltungsakademie (§§ 32 bis 35 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 32 (`NOR40265546`), § 33 (`NOR40034420`), § 34 (`NOR40274149`), § 35 (`NOR40274150`).
Eine kundgemachte künftige Fassung gibt es nicht.

Ergänzend gelesen (Übergang): § 284 Abs 118 Z 6 BDG (`NOR40277171`).

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1), hier in Leitungsfunktionen. Vertragsbedienstete, Landes- und
Gemeindebeamte und Richter fallen nicht darunter.

Zitate:
* **§ 32 Abs 5 Satz 1 BDG:** „haben innerhalb von fünf Jahren nach Übernahme dieser Funktion ein nach Abs. 3
  ausgestaltetes Management-Trainings-Programm zu absolvieren, das sie in der Ausübung dieser Funktion unterstützen soll,
  sofern sie ein solches noch nicht abgeschlossen haben.“
* **§ 32 Abs 6 BDG:** „Die Frist zur Absolvierung des Management-Trainings-Programms nach Abs. 5 verlängert sich um“ …
  „höchstens drei Jahre“ … „um Zeiten eines Beschäftigungsverbotes nach den §§ 3 bis 5 MSchG und einer Karenz nach dem
  MSchG oder dem VKG,“ … „beim Zusammentreffen von Zeiten nach lit. a mit Zeiten nach Z 2, wobei Zeiten nach Z 2 bis zu
  zwei Jahren berücksichtigt werden dürfen;“ … „höchstens zwei Jahre“ … „um Zeiten der Leistung des Präsenz- oder
  Ausbildungs- oder Zivildienstes,“ … „um Zeiten eines Karenzurlaubes nach § 75a, der zur Ausbildung der Beamtin oder des
  Beamten für ihre oder seine dienstliche Verwendung gewährt worden ist.“
* **§ 284 Abs 118 Z 6 BDG:** „ist auch auf jene Beamtinnen und Beamten, die seit 1. Jänner 2022 auf eine Leitungsfunktion,
  die gemäß Abschnitt II des AusG auszuschreiben ist, oder auf eine gleichwertige Leitungsfunktion in einer
  nachgeordneten Dienststelle ernannt wurden, mit der Maßgabe anzuwenden, dass die Frist zur Absolvierung des
  Management-Trainings-Programms nach Abs. 5 und 6 am 1. Jänner 2025 beginnt“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (§§ 33 bis 35); zu § 32 wurde keine Entscheidung gelesen.

**Wortlautfragen**
* § 32 Abs 5 spricht von Ernannten und von der „Übernahme“ der Funktion; nach § 284 Abs 118 Z 6 läuft die Frist für die
  seit 2022 Ernannten ab 1. Jänner 2025. Für Ernennungen vor 2022 sagt das Gesetz nicht ausdrücklich, ob Abs 5 gilt.

## Befunde

* **Alte Ernennungen: die Frist läuft erst ab 2025 (`bdg_frist_beginnt_fruehestens_2025`):** Wer seit 1. Jänner 2022 in eine
  Leitungsfunktion ernannt wurde, hat die fünf Jahre ab 1. Jänner 2025, später Ernannte ab der Übernahme.

**Annahmen:** Die fünf Jahre und die Verlängerungen zählen nach Monaten; Verlängerungszeiten sind ganze Monate.

**Mutation:** Gleichwertig überleben die Verschiebung der Grenze in `fristBeginn` um einen Tag (am 1. Jänner 2025 ist das Ergebnis dasselbe), `0 ≤` in `verlaengerungMonate` und die Vertauschung in `anrechnungAufTraining`.

## Nicht modelliert

@nicht-modelliert p32/abs1, p32/abs2: wem das Management-Training angeboten wird; Angebot ohne Anspruch auf einen bestimmten Kurs
@nicht-modelliert p32/abs3/satz1, p32/abs3/z1, p32/abs3/z2, p32/abs3/z3, p32/abs3/z4, p32/abs3/z5, p32/abs3/z6, p32/abs3/z7, p32/abs3/z8: Inhalte der Programme
@nicht-modelliert p32/abs4: Eignungstests vor der Teilnahme stehen im Ermessen
@nicht-modelliert p33/abs1, p33/abs2: Sorgepflicht der Dienstbehörde für Fort- und Weiterbildung; ohne Anspruch mit Zahl oder Frist
@nicht-modelliert p34/abs1/satz1, p34/abs1/satz2, p34/abs2/satz1, p34/abs2/satz2, p34/abs3, p34/abs4/satz1, p34/abs4/satz2, p34/abs5/satz1, p34/abs5/satz2: Aufgaben der Verwaltungsakademie; Organisation
@nicht-modelliert p35/t1: jährliche Planungskonferenz; Organisation

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 32 bis 35 BDG (Management-Training in Leitungsfunktionen, Verwaltungsakademie) | `bdg_leitungstraining_beispiele`, `bdg_verlaengerung_beispiele`, `bdg_frist_beginnt_fruehestens_2025`, `bdg_verlaengerung_ein_monat`

namespace AustrianLawLean.BDG.Weiterbildung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-- § 32 Abs 5 mit § 284 Abs 118 Z 6: Besteht die Pflicht zum Management-Training? Für Leitungsfunktionen ja, wenn noch
    keines abgeschlossen ist und die Ernennung seit 1. Jänner 2022 erfolgte; für frühere Ernennungen ist es offen.

    @key p32/abs5/satz1 -/
def leitungstrainingPflicht (leitungsfunktion bereitsAbgeschlossen : Bool) (ernannt : Datum) : Wertung :=
  if !leitungsfunktion || bereitsAbgeschlossen then .nein
  else if le ⟨2022, 1, 1⟩ ernannt then .ja else .offen

/-- § 32 Abs 5 und § 284 Abs 118 Z 6: Ab wann laufen die fünf Jahre? Ab der Übernahme der Funktion, für zwischen 2022 und
    2024 Ernannte ab 1. Jänner 2025. -/
def fristBeginn (uebernahme : Datum) : Datum :=
  if lt uebernahme ⟨2025, 1, 1⟩ then ⟨2025, 1, 1⟩ else uebernahme

/-- § 32 Abs 6: Um wie viele Monate verlängert sich die Frist? Beschäftigungsverbot und Karenz nach MSchG oder VKG
    (`mschgVkg`, höchstens 36 Monate), zusammen mit Präsenz-, Ausbildungs- oder Zivildienst und Bildungs-Karenzurlaub
    nach § 75a (`z2`, höchstens 24 Monate) insgesamt höchstens 36 Monate; ohne MSchG-Zeiten nur `z2`, höchstens 24.

    @key p32/abs6/satz1, p32/abs6/z1/satz1, p32/abs6/z1/lita, p32/abs6/z1/litb, p32/abs6/z2/satz1, p32/abs6/z2/lita, p32/abs6/z2/litb -/
def verlaengerungMonate (mschgVkg z2 : Nat) : Nat :=
  if 0 < mschgVkg then min 36 (mschgVkg + min z2 24) else min z2 24

/-- Der Tag, bis zu dem das Training zu absolvieren ist: 60 Monate ab Fristbeginn zuzüglich Verlängerung. -/
def fristEnde (uebernahme : Datum) (mschgVkg z2 : Nat) : Datum :=
  plusMonate (fristBeginn uebernahme) (60 + verlaengerungMonate mschgVkg z2)

/-- § 32 Abs 5 Satz 2: § 30 gilt mit dem Programm an Stelle der Grundausbildung: Anrechnung möglich bei Gleichwertigkeit
    und Zweckmäßigkeit, ohne Rechtsanspruch.

    @key p32/abs5/satz2 -/
def anrechnungAufTraining (gleichwertig zweckmaessig : Wertung) : Wertung :=
  Grundausbildung.anrechnungMoeglich gleichwertig zweckmaessig

/-- Beispiele: Pflicht, erfüllt, alte Ernennung, Beginn und Verlängerung an beiden Grenzen. -/
theorem bdg_leitungstraining_beispiele :
    leitungstrainingPflicht true false ⟨2022, 1, 1⟩ = .ja ∧ leitungstrainingPflicht true false ⟨2021, 12, 31⟩ = .offen ∧
    leitungstrainingPflicht true true ⟨2026, 1, 1⟩ = .nein ∧ leitungstrainingPflicht false false ⟨2026, 1, 1⟩ = .nein ∧
    fristBeginn ⟨2024, 12, 31⟩ = ⟨2025, 1, 1⟩ ∧ fristBeginn ⟨2025, 1, 2⟩ = ⟨2025, 1, 2⟩ ∧
    fristEnde ⟨2025, 3, 1⟩ 0 0 = ⟨2030, 3, 1⟩ ∧ fristEnde ⟨2023, 6, 15⟩ 12 0 = ⟨2031, 1, 1⟩ ∧
    anrechnungAufTraining .ja .nein = .nein ∧ anrechnungAufTraining .ja .ja = .ja := by
  decide

/-- Beispiele der Deckel des Abs 6: 36 bei MSchG-Zeiten, 24 für die anderen. -/
theorem bdg_verlaengerung_beispiele :
    verlaengerungMonate 0 0 = 0 ∧ verlaengerungMonate 0 24 = 24 ∧ verlaengerungMonate 0 25 = 24 ∧
    verlaengerungMonate 36 0 = 36 ∧ verlaengerungMonate 37 0 = 36 ∧ verlaengerungMonate 10 30 = 34 ∧
    verlaengerungMonate 20 20 = 36 := by
  decide

/-- Befund: Die Frist beginnt nie vor dem 1. Jänner 2025. -/
theorem bdg_frist_beginnt_fruehestens_2025 (d : Datum) : le ⟨2025, 1, 1⟩ (fristBeginn d) = true := by
  unfold fristBeginn
  split
  · decide
  · rename_i h
    simp only [lt, le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
    omega

/-- Schon ein Monat nach dem MSchG hebt den Deckel auf 36 Monate: Zivildienstzeiten zählen dann dazu. -/
theorem bdg_verlaengerung_ein_monat : verlaengerungMonate 1 30 = 25 ∧ verlaengerungMonate 0 30 = 24 := by decide

end AustrianLawLean.BDG.Weiterbildung
