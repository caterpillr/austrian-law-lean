import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Pflichtschulorganisationsgesetz 1992: Schulerhaltungsbeiträge der Gemeinden (§§ 51 und 52)

Keine Rechtsauskunft. Siehe README.

Fassung: § 51 (`LOO40020801`), § 52 (`LOO40019174`), Gesetzesnummer `10000353`. Stand der Abfrage 30. Dezember 2026; zu den Tagen
siehe „Geltungsbeginn“.

§ 51 Abs 2 teilt den nicht gedeckten laufenden Schulerhaltungsaufwand des Vorjahres „durch die Gesamtzahl der Schüler dieser
Schule“ (Kopfquote); Abs 3 verlangt die Zahlungsaufforderung bis zum 1. Juni, gibt zwei Wochen für den Einspruch und macht die
Beiträge zwei Wochen nach Zustellung fällig; Abs 4 sieht vierteljährliche Vorauszahlungen vor.

## Lesarten (nicht im Wortlaut entschieden)

* **Keine Rundung.** Geht ein Betrag nicht in ganzen Cent auf, ist er `none`.
* **Rundung der Anteile.** Das Modell rechnet die Kopfquote nicht als eigenen Cent-Betrag, sondern den Anteil der Gemeinde
  (Netto mal deren Schülerzahl durch die Gesamtzahl); nur dieser muss aufgehen.
* **Fälligkeit (Abs 3 Satz 5 und 6).** Die Beiträge sind zwei Wochen nach Zustellung der Zahlungsaufforderung oder des
  Bescheides fällig; sind aus Billigkeitsrücksichten andere Bedingungen festgesetzt, gilt der dort genannte Tag. Verzugszinsen
  ‚können‘ nach Ablauf des Fälligkeitstages berechnet werden; am freien Fälligkeitstag und bis zum nächsten Werktag ist offen.
* **Freie Tage und Frühjahr 2020.** Das Ende des 1. Juni und der Einspruchsfrist rechnet `GrundverkehrFrist.antragsfrist`: Fällt
  es auf einen freien Tag, kann es rücken; im Frühjahr 2020 ist eine Verspätung `offen`.

## Geltungsbeginn

§ 51 in der gerechneten Fassung seit 1. September 2020, § 52 seit 1. Jänner 2019 (Daten des RIS). Vorher geben die Funktionen mit
Stichtag `none`. Die Vorfassungen (§ 51 ab 2019, ab 2014 und älter) sind nicht gelesen.

## Rechtsprechung

* VwGH 14. Juni 2012, 2010/10/0174 (ECLI:AT:VWGH:2012:2010100174.X01): Durch Kreditaufnahme zugeflossene Mittel sind
  »nicht um Einnahmen in diesem Sinne«; ein Kredit mindert die Kopfquote nicht (`netto`).
* VwGH 29. November 2011, 2010/10/0006 (ECLI:AT:VWGH:2011:2010100006.X02): Die Beiträge »werden binnen zwei Wochen nach
  Zustellung der Zahlungsaufforderung bzw. des Bescheides fällig«.

## Befunde

* **Wer die Zahlungsaufforderung erst nach Ablauf des Vorauszahlungsjahres vorlegt, kann keine höhere Kopfquote ansetzen** als die
  der Vorauszahlung (`verspaetet_nie_hoeher`, ausgewiesen: entfaltet nur die Definition).
* **Für Berufsschulen heben oberösterreichische Gemeinden nur die Hälfte ein** (§ 52 Abs 1).

## Nicht modelliert

* § 51 Abs 5 (Pauschalsatz bei abweichenden Sprengeln) und Abs 6 (gemeinsame Kopfquote): keine Zahl außer dem Aufwand.
* Welche Zahlungsbedingungen aus Billigkeit festzusetzen sind (Abs 3 Satz 5): Ermessen; der Tag ist Eingabe.
* § 52 Abs 2 Z 2, 4 und 5 (Zählweise nach Betriebsstätte und Lehrgängen) und Abs 3 (Bau- und Einrichtungsbeiträge).
* § 64 Abs 1 (neue Schulen: Schätzung im ersten Jahr, Ausgleich der Differenz im nächsten).
* Wer beitragspflichtig ist (§ 51 Abs 1) und der Stichtag 15. Oktober für die Schülerzahlen: Die Zahlen sind Eingaben.
* § 52 Abs 2 Z 3 (bei nicht internatsmäßig geführten Berufsschulen zählt der 1. Dezember statt des 15. Oktober) und die
  Zurechnung der Schülerinnen und Schüler zur Wohnsitzgemeinde der Eltern (§ 51 Abs 2).
* Der Postlauf beim Einspruch: `tag` ist der Tag, an dem er erhoben ist.
* § 54 Abs 2 (Gebietskörperschaften anderer Länder zahlen nach diesem Gesetz, an das Land nur das Bundesland; die Hälfte nach
  § 52 Abs 1 gilt nur für oberösterreichische Gemeinden), § 35 Abs 2 (sinngemäß für Schülerheime). Praxisschulen sind vom Gesetz
  ausgenommen (§ 1 Abs 2).
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 10000353/p51@LOO40020801/abs1: Wer beitragspflichtig ist; Folge: die Funktionen setzen die Beitragspflicht voraus.
@nicht-modelliert 10000353/p51@LOO40020801/abs2/satz3: Stichtag 15. Oktober für die Schülerzahlen; die Zahlen sind Eingaben.
@nicht-modelliert 10000353/p51@LOO40020801/abs2/satz4-5: Novellenvermerk des RIS, kein Normtext.
@nicht-modelliert 10000353/p51@LOO40020801/abs3/satz7-8: Novellenvermerk des RIS, kein Normtext.
@nicht-modelliert 10000353/p51@LOO40020801/abs4/satz3-4: Novellenvermerk des RIS, kein Normtext.
@nicht-modelliert 10000353/p51@LOO40020801/abs5: Pauschalsatz bei abweichenden Sprengeln, von der Bildungsdirektion bestimmt;
Folge: für einzelne Unterrichtsgegenstände gibt es keine Zahl.
@nicht-modelliert 10000353/p51@LOO40020801/abs6: Gemeinsame Kopfquote mehrerer Schulen; Folge: die Schülerzahlen sind Eingaben.
@nicht-modelliert 10000353/p52@LOO40019174/abs1/satz1-2: Beitragspflicht und Arten der Beiträge; ohne Rechenwert.
@nicht-modelliert 10000353/p52@LOO40019174/abs2: Sinngemäße Anwendung des § 51 auf Berufsschulen mit eigenen Stichtagen und
Schülerzahlen (Z 1 bis 5); Folge: die Zahlen sind Eingaben, für Berufsschulen ist nur die Hälfte (Abs 1) gerechnet.
@nicht-modelliert 10000353/p52@LOO40019174/abs3: Bau- und Einrichtungsbeiträge nach Schülerzahl; nicht gerechnet, Folge: keine
Zahl für sie.
-/

-- Modultabelle: §§ 51, 52 Oö. POG 1992: Kopfquote, Zahlungsaufforderung, Einspruch, Vorauszahlungen | `vier_vorauszahlungen_ergeben_jahr`, `alle_schueler_alles`

namespace AustrianLawLean.OOePflichtschulorgG.Erhaltungsbeitraege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung `LOO40020801`. -/
def giltAb : Datum := ⟨2020, 9, 1⟩

/-- Der ungedeckte laufende Aufwand des Vorjahres in Cent. Kreditmittel sind keine Einnahmen (VwGH 2010/10/0174) und
    werden deshalb nicht abgezogen. `none`, wenn Zuwendungen und Einnahmen den Aufwand übersteigen. -/
def netto (aufwand zuwendungen einnahmen : Nat) : Option Nat :=
  if aufwand < zuwendungen + einnahmen then none else some (aufwand - zuwendungen - einnahmen)

/-- Abs 2: der Anteil der Gemeinde: Kopfquote mal Zahl ihrer Schülerinnen und Schüler.
    @key 10000353/p51@LOO40020801/abs2/satz1
    @key 10000353/p51@LOO40020801/abs2/satz2 -/
def beitrag (nettoCent gemeinde gesamt : Nat) : Option Nat :=
  if gesamt = 0 ∨ gesamt < gemeinde ∨ nettoCent * gemeinde % gesamt ≠ 0 then none
  else some (nettoCent * gemeinde / gesamt)

/-- Fassung `LOO40019174` des § 52. -/
def berufsschuleGiltAb : Datum := ⟨2019, 1, 1⟩

/-- § 52 Abs 1: Bei Berufsschulen heben oö. Gemeinden die Hälfte ein.
    @key 10000353/p52@LOO40019174/abs1/satz3 -/
def berufsschulBeitrag (stichtag : Datum) (voll : Nat) : Option Nat :=
  if Datum.lt stichtag berufsschuleGiltAb ∨ voll % 2 ≠ 0 then none else some (voll / 2)

/-- Abs 3: Ist die Zahlungsaufforderung am Tag `tag` „bis zum“ 1. Juni nach dem Kalenderjahr `jahr` bekanntgegeben? Eine
    Folge der Verspätung nennt der Text nicht.
    @key 10000353/p51@LOO40020801/abs3/satz1 -/
def aufforderungRechtzeitig (stichtag : Datum) (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else some (GrundverkehrFrist.antragsfrist ⟨jahr + 1, 1, 1⟩ ⟨jahr + 1, 6, 1⟩ tag)

/-- Abs 3: Ist der Einspruch, am Tag `tag` erhoben, rechtzeitig (zwei Wochen ab Zustellung)?
    @key 10000353/p51@LOO40020801/abs3/satz2 -/
def einspruchRechtzeitig (stichtag zustellung tag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else some (GrundverkehrFrist.antragsfrist zustellung (Datum.plusTage zustellung 14) tag)

/-- Abs 3 Satz 5 und 6: Darf am Tag `tag` wegen Verzugs Zinsen berechnet werden, weil der Fälligkeitstag abgelaufen ist?
    `zustellung` ist der Tag der Zustellung der Zahlungsaufforderung bzw. des Bescheides; `abweichend` ist der aus
    Billigkeitsrücksichten festgesetzte andere Fälligkeitstag, `none`, wenn nichts anderes festgesetzt ist. `ja` heißt nur,
    dass Zinsen ‚können‘.
    @key 10000353/p51@LOO40020801/abs3/satz5
    @key 10000353/p51@LOO40020801/abs3/satz6 -/
def ooeVerzugszinsenZulaessig (stichtag zustellung tag : Datum) (abweichend : Option Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else some (GrundverkehrFrist.behoerdenfrist zustellung (abweichend.getD (Datum.plusTage zustellung 14)) tag).nicht

/-- Wer setzt nach Abs 3 die Beiträge fest? -/
inductive Festsetzung where
  | vereinbarung
  | nachAufforderung
  | bescheidBildungsdirektion
  | offen
deriving DecidableEq, Repr

/-- Abs 3: Folge eines Einspruchs (`none`: keiner erhoben). Besteht eine Vereinbarung, gilt sie (VwGH 2010/10/0006).
    @key 10000353/p51@LOO40020801/abs3/satz3
    @key 10000353/p51@LOO40020801/abs3/satz4 -/
def festsetzung (vereinbart : Bool) (einspruch : Option Wertung) : Festsetzung :=
  if vereinbart then .vereinbarung else
  match einspruch with
  | none => .nachAufforderung
  | some .ja => .bescheidBildungsdirektion
  | some .nein => .nachAufforderung
  | some .offen => .offen

/-- Abs 4: Solange weder Vereinbarung noch unbeeinspruchte Aufforderung noch rechtskräftiger Bescheid für das Jahr vorliegen,
    ist am 15. Jänner, 15. April, 15. Juli und 15. Oktober je ein Viertel des zuletzt vorgeschriebenen (bei Vereinbarung: des
    vereinbarten) Jahresbeitrags vorauszuzahlen.
    @key 10000353/p51@LOO40020801/abs4/satz1 -/
def vorauszahlung (jahresbeitrag : Nat) : Option Nat :=
  if jahresbeitrag % 4 = 0 then some (jahresbeitrag / 4) else none

/-- Abs 4 letzter Satz: Die Kopfquote (in Cent), die der Nachverrechnung zugrunde liegen darf. `verspaetet`: die
    Zahlungsaufforderung kommt erst nach Ablauf des Jahres der Vorauszahlungen.
    @key 10000353/p51@LOO40020801/abs4/satz2 -/
def kopfquoteHoechst (neu voraus : Nat) (verspaetet : Bool) : Nat := if verspaetet then min neu voraus else neu

/-- Eine verspätete Nachverrechnung setzt nie eine höhere Kopfquote an als die Vorauszahlung. Ausgewiesen: entfaltet nur die
    Definition. -/
theorem verspaetet_nie_hoeher (neu voraus : Nat) : kopfquoteHoechst neu voraus true ≤ voraus := by
  simp [kopfquoteHoechst, Nat.min_le_right]

/-- Die vier Vorauszahlungen ergeben zusammen den Jahresbeitrag. -/
theorem vier_vorauszahlungen_ergeben_jahr (b v : Nat) (h : vorauszahlung b = some v) : 4 * v = b := by
  unfold vorauszahlung at h
  split at h
  · next h4 => cases h; omega
  · cases h

/-- Der Anteil aller Schülerinnen und Schüler ist der ganze Nettoaufwand. -/
theorem alle_schueler_alles (n g : Nat) (hg : 0 < g) : beitrag n g g = some n := by
  unfold beitrag
  rw [ite_eq_right, Nat.mul_div_cancel _ hg]
  simp [Nat.mul_mod_left, Nat.ne_of_gt hg]

example : kopfquoteHoechst 500000 400000 true ≤ 400000 := verspaetet_nie_hoeher 500000 400000
example : kopfquoteHoechst 500000 400000 true = 400000 ∧ kopfquoteHoechst 300000 400000 true = 300000 ∧
    kopfquoteHoechst 500000 400000 false = 500000 := by decide
example : beitrag 12000000 25 25 = some 12000000 := alle_schueler_alles _ _ (by decide)
example : vorauszahlung 100000 = some 25000 ∧ vorauszahlung 100001 = none := by decide
example : 4 * 25000 = 100000 := vier_vorauszahlungen_ergeben_jahr 100000 25000 (by decide)
example : netto 20000000 3000000 1000000 = some 16000000 ∧ netto 100 60 41 = none ∧ netto 100 60 40 = some 0 := by decide
example : beitrag 16000000 30 200 = some 2400000 ∧ beitrag 100 1 3 = none ∧ beitrag 100 4 3 = none ∧
    beitrag 100 0 0 = none := by decide
example : berufsschulBeitrag ⟨2027, 1, 1⟩ 2400000 = some 1200000 ∧ berufsschulBeitrag ⟨2027, 1, 1⟩ 3 = none ∧
    berufsschulBeitrag ⟨2018, 12, 31⟩ 2400000 = none := by decide
-- Zustellung 1. März 2027: zwei Wochen enden am Montag, 15. März.
example : einspruchRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    einspruchRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel
-- Zustellung 6. März 2027: der 20. März ist ein Samstag, der Einspruch am Montag ist noch rechtzeitig.
example : einspruchRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = some .ja := by decide +kernel
example : einspruchRechtzeitig ⟨2020, 8, 31⟩ ⟨2020, 8, 1⟩ ⟨2020, 8, 2⟩ = none := by decide +kernel
example : aufforderungRechtzeitig ⟨2027, 1, 1⟩ 2026 ⟨2027, 6, 1⟩ = some .ja ∧
    aufforderungRechtzeitig ⟨2027, 1, 1⟩ 2026 ⟨2027, 6, 2⟩ = some .nein := by decide +kernel
-- Zustellung 1. März 2027: fällig am 15. März (Montag), Zinsen erst danach.
example : ooeVerzugszinsenZulaessig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none = some .nein ∧
    ooeVerzugszinsenZulaessig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none = some .ja ∧
    ooeVerzugszinsenZulaessig ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ (some ⟨2027, 4, 1⟩) = some .nein ∧
    ooeVerzugszinsenZulaessig ⟨2027, 1, 1⟩ ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ none = some .offen ∧
    ooeVerzugszinsenZulaessig ⟨2020, 8, 31⟩ ⟨2020, 8, 1⟩ ⟨2020, 9, 1⟩ none = none := by decide +kernel
example : festsetzung false none = .nachAufforderung ∧ festsetzung false (some .ja) = .bescheidBildungsdirektion ∧
    festsetzung false (some .nein) = .nachAufforderung ∧ festsetzung false (some .offen) = .offen ∧
    festsetzung true (some .ja) = .vereinbarung := by decide

-- Am ersten Tag der modellierten Fassung gibt es schon eine Antwort.
example : ooeVerzugszinsenZulaessig ⟨2020, 9, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none = some .ja := by decide +kernel

end AustrianLawLean.OOePflichtschulorgG.Erhaltungsbeitraege
