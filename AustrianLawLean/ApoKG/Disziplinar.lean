import AustrianLawLean.Kammern.Disziplinarfristen
import AustrianLawLean.TAeKG.Disziplinar

/-!
# Verfolgungsverjährung und Tilgung der Disziplinarstrafen der Apothekerkammer (§§ 40, 67 ApoKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Apothekerkammergesetz 2001 (ApoKG, Gesetzesnummer 20001533), geltende Fassung am 31. Dezember 2026. Dokumentnummern:
§ 40 (`NOR40179682`, Fassung vom 18. Jänner 2016), § 67 (`NOR40023386`, Fassung vom 1. September 2001; das RIS führt dafür keine
spätere Fassung). Frühere Fassungen von § 40 (bis 17. Jänner 2016) sind nicht modelliert; die datierten Funktionen geben dafür `none`.

Zitate (wörtlich, Auszug):
* § 40 Abs 1 Z 3: „innerhalb von zehn Jahren nach der Beendigung eines disziplinären Verhaltens kein Disziplinarerkenntnis gefällt worden ist“
* § 40 Abs 1, Schlussteil (zu allen Punkten davor): „Ist ein zum Tatbestand gehörender Erfolg erst nach Beendigung des disziplinären Verhaltens eingetreten, läuft die Frist erst ab diesem Zeitpunkt.“
* § 67 Abs 4 Z 1: „bei einem schriftlichen Verweis zwei Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 67 Abs 4 Z 3: „bei befristeter Entziehung des Rechtes auf Ausbildung von Aspiranten, des aktiven oder passiven Wahlrechtes zur Apothekerkammer oder des Rechtes zur Leitung einer Apotheke fünf Jahre ab Rechtskraft des Disziplinarerkenntnisses“
* § 67 Abs 4 Z 4: „bei Verbot der Ausübung des Apothekerberufes 15 Jahre ab Rechtskraft des Disziplinarerkenntnisses“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 40 gilt in der geltenden Fassung seit 18. Jänner 2016; Abs 5 (Hemmung durch das Ausscheiden) ist dort seit diesem Tag in
Kraft (§ 82 Abs 15 ApoKG). § 67 gilt seit 1. September 2001 (§ 82 Abs 1 ApoKG, Kundmachung). Die datierten Funktionen (`…Am`)
geben für frühere Tage `none`, ebenso für Verfolgungen und Strafen, deren Beginn vor dem Tag der jeweiligen Fassung liegt
(Übergang: § 82 Abs 7 ApoKG, anhängige Verfahren nach dem Apothekerkammergesetz 1947, nur für die Verfahrensbestimmungen).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: Justiz, VwGH, VfGH und LVwG zu *Apothekerkammergesetz 2001* (Rechtssätze und
Entscheidungstexte) und zu „ApoKG“ und „Apothekerkammer“ mit „Disziplinar“ oder „Verjährung“: je 0 Treffer. Der Zwischenspeicher
des Gesetzes enthält keine Entscheidung zu § 40 oder § 67; die Treffer zur Verjährung betreffen das VStG. Die Modelle folgen dem
Wortlaut.

## Fristen des Verfahrens (§ 70 Abs 1 ApoKG)

§ 70 Abs 1 ApoKG erklärt für die Berechnung von Fristen die Bestimmungen der Strafprozessordnung sinngemäß für anwendbar. Die
Verschiebung auf den nächsten Werktag nach § 84 Abs 1 Z 5 StPO ist deshalb die Regel `Regel.zpo126` der Bausteine. Ob sie
die Verjährung nach § 40 und die Tilgung nach § 67 erfasst, ist Lesart (Annahme 2 der Bausteine): zwischen dem rechnerischen und
dem verschobenen Tag gibt das Modell `offen`. § 70 Abs 3 nennt außerdem das AVG sinngemäß; das ist hier nicht gerechnet.

## Befunde

* **Ein Schlussteil, der nur für den Beginn zählt (`beginnMitErfolg`):** Tritt der Erfolg nach der Beendigung ein, beginnt die Frist
  der Z 2 und Z 3 erst dann (Beispiel: Beendigung 1. März 2016, Erfolg 1. Juni 2016; der Einleitungsbeschluss am 1. April 2021 ist
  rechtzeitig, ohne den Schlussteil wäre er es nicht, `z2`).
* **Hemmung je Frist:** Die Z 1 beginnt mit der Kenntnis, die Z 2 und Z 3 mit der Beendigung oder dem Erfolg; ein Verfahren hemmt
  nur die Frist, in deren Lauf es fällt (`apo_hemmung_je_frist`). Ohne längere strafrechtliche Frist und ohne neues Vergehen ist verfolgbar nur,
  wer in allen drei Fristen steht (`apo_verfolgbar_gdw`, `apo_nein_nur_wenn_ausgeschlossen`).
* **Ein Erkenntnis, zwei Strafen, ein Jahr Zuschlag:** § 67 Abs 5 verlängert nach der Zahl der Verurteilungen, nicht der Strafen
  (`apo_ein_erkenntnis_zwei_strafen`).
* **Verweis: zwei Jahre Tilgung, anders als in der Tierärztekammer:** § 67 Abs 4 Z 1 nennt zwei Jahre, § 65 Abs 2 Z 1 TÄKG ein
  Jahr (`AustrianLawLean.TAeKG.Disziplinar.Strafe.jahre`).
* **Wahlrecht- und Ausbildungsentzug mit fünf Jahren, Verbot mit fünfzehn Jahren:** Die Fristen sind nicht die Fristen des TÄKG
  (dort Untersagung zehn Jahre, Streichung fünfzehn Jahre); die Kammergesetze sind nicht gleich gebaut.
* **Hemmung durch die Mitgliedschaft:** Eine Unterbrechung der Mitgliedschaft hemmt nach Abs 2 nur Z 1 und Z 2; nach Abs 5 hemmt
  das Ausscheiden die Verjährung (`verfolgbarApo`: Z 3 nur bei Ausscheiden).

## Annahmen (Lesarten)

(1) Die Fristen rechnen nach den gemeinsamen Bausteinen (`Kammern/Disziplinarfristen`, Annahme 1). (2) Die Verschiebung nach
§ 84 StPO über § 70 Abs 1 ApoKG ist eine Lesart, wie oben. (3) Der Schlussteil gilt, wie sein Wortlaut sagt, für alle Punkte davor.
Für Z 1 ist der Beginn die Kenntnis des Disziplinaranwalts, die hier als Eingabe steht; ob der Schlussteil auch den Beginn der Z 1
verschiebt, ist eine Lesart, die das Modell nicht trifft (Z 1 läuft ab der Kenntnis). (4) Die Hemmung steht je Frist (`Hemmung`):
Tage eines Verfahrens und Tage ohne Mitgliedschaft, jeweils nur im Lauf dieser Frist, ohne Doppelzählung; der Aufrufer ermittelt
sie. (5) Abs 5 (Ausscheiden) gilt nach seinem Wortlaut für „die
Verjährung“; das Modell wendet das auch auf Z 3 an. Gegenlesart: Abs 2 Satz 2 nennt nur Z 1 und Z 2 für die Unterbrechung der
Mitgliedschaft, und Abs 5 könnte auf Z 1 und Z 2 beschränkt sein. Wo beide Lesarten verschieden ausgehen, ist die Antwort in
`verfolgbarApo` die mit dem Ausscheiden. (6) Gezählt werden für den Zuschlag die Verurteilungen, nicht die Strafen (§ 67 Abs 5);
die Eingabe ist eine Liste der noch nicht getilgten Verurteilungen mit ihren Strafen. Ist eine Geldstrafe weder bezahlt noch
uneinbringlich, ist nichts getilgt (`getilgtAm`: `nein`). (7) COVID-19 (22. März bis 30. April 2020): nicht geprüft, offen (Annahme 5 der Bausteine).

## Nicht modelliert

* § 40 Abs 3 und 4: Ob die strafrechtliche Frist länger ist (StGB) und ob neuerlich ein Disziplinarvergehen begangen wurde, sind
  Eingaben (`strafrecht2`, `strafrecht3`, `neuesVergehen` in `verfolgbarApo`); gerechnet werden sie nicht.
* § 41 Abs 2 bis 5: bedingte Strafnachsicht und ihr Widerruf.
* § 41 Strafarten und Höchstbeträge; § 67 Abs 3: der Feststellungsantrag beim Disziplinarrat; § 67 Abs 2: Verwertungsverbot getilgter
  Strafen (als Hinweis, nicht als Frist).
* § 41 Abs 1 Z 3 bis 5, soweit die Entziehung (Ausbildung, Wahlrecht, Leitung) dauernd ist: § 67 Abs 4 nennt dafür keine
  Tilgungsfrist; die Strafart fehlt im Modell, und die gemeinsame Tilgung nach Abs 5 ist für sie nicht berechnet.
* Frühere Fassung von § 40 (bis 17. Jänner 2016).

## Lean

Die gemeinsamen Bausteine stehen in `AustrianLawLean.Kammern.Disziplinarfristen`; hier stehen nur die Fristen des ApoKG.
-/

-- Modultabelle: §§ 40 und 67 ApoKG (Verjährung, Tilgung der Disziplinarstrafen) | `apo_verfolgbar_gdw`, `apo_nein_nur_wenn_ausgeschlossen`, `apo_hemmung_je_frist`, `apo_ein_erkenntnis_zwei_strafen`

namespace AustrianLawLean.ApoKG.Disziplinar

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Kammern.Disziplinarfristen

/-- § 40 gilt seit dem 18. Jänner 2016 in der geltenden Fassung. -/
def fassungVerjaehrungAb : Datum := ⟨2016, 1, 18⟩

/-- § 67 gilt seit dem 1. September 2001 in der geltenden Fassung. -/
def fassungTilgungAb : Datum := ⟨2001, 9, 1⟩

/-- Die Verschiebungsregel: § 84 Abs 1 Z 5 StPO über § 70 Abs 1 ApoKG (Annahme 2). -/
def regel : Fristende.Regel := .zpo126

/-! ## Verfolgungsverjährung (§ 40 Abs 1 bis 5) -/

/-- § 40 Abs 1 Z 1: Frist ein Jahr ab Kenntnis des Disziplinaranwalts; `hemmung` sind die Hemmungstage im Lauf dieser Frist. -/
def z1 (kenntnis : Datum) (hemmung : Nat) (verfolgung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde kenntnis 1 hemmung) verfolgung heute

/-- § 40 Abs 1 Z 2: Frist fünf Jahre ab der Beendigung, mit dem Schlussteil ab einem späteren Erfolg (`beginn`). -/
def z2 (beginn : Datum) (hemmung : Nat) (einleitung : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde beginn 5 hemmung) einleitung heute

/-- § 40 Abs 1 Z 3: Frist zehn Jahre ab der Beendigung (mit dem Schlussteil); das Ereignis ist das Disziplinarerkenntnis. -/
def z3 (beginn : Datum) (hemmung : Nat) (erkenntnis : Option Datum) (heute : Datum) : Wertung :=
  rechtzeitig regel (fristEnde beginn 10 hemmung) erkenntnis heute

/-- Die Hemmung einer Frist (§ 40 Abs 2 und 5), nur Tage in ihrem Lauf: `verfahren` (Abs 2 Satz 1) und `mitgliedschaft`
    (Tage ohne Mitgliedschaft, die nicht schon als Verfahrenstage gezählt sind). -/
structure Hemmung where
  verfahren : Nat
  mitgliedschaft : Nat
  deriving DecidableEq, Repr

/-- § 40 Abs 1 bis 5: Die Verfolgung ist ausgeschlossen, wenn Z 1, Z 2 oder Z 3 eintritt, außer Abs 3 oder Abs 4 halten sie offen.
    `strafrecht2` und `strafrecht3` (Abs 3) sind die Wertungen, ob das Vergehen zugleich gerichtlich strafbar ist, die
    strafrechtliche Verjährungsfrist länger ist als die Fristen der Z 2 und 3 und der Einleitungsbeschluss (Z 2) bzw. das
    Erkenntnis (Z 3) noch in sie fällt; sie ersetzen nur Z 2 und Z 3, nicht Z 1. `neuesVergehen` (Abs 4) ist die Wertung, ob
    innerhalb der Verjährungsfrist neuerlich ein Disziplinarvergehen (nicht notwendig ein gleichartiges) begangen wurde, dessen
    Verjährungsfrist noch läuft; sie hält auch Z 1 offen. `h1`, `h2`, `h3` sind die Hemmungen im Lauf der Z 1, Z 2 und Z 3. Die
    Mitgliedschaftstage hemmen Z 1 und Z 2 (Abs 2), die Z 3 nur, wenn das Mitglied ausgeschieden ist (Abs 5; Lesart, Annahme 5).
@key 20001533/p40/abs1
@key 20001533/p40/abs2
@key 20001533/p40/abs3
@key 20001533/p40/abs4
@key 20001533/p40/abs5 -/
def verfolgbarApo (kenntnis beendigung : Datum) (erfolg : Option Datum) (h1 h2 h3 : Hemmung)
    (ausgeschieden : Bool) (verfolgung einleitung erkenntnis : Option Datum)
    (strafrecht2 strafrecht3 neuesVergehen : Wertung) (heute : Datum) : Wertung :=
  let beginn := beginnMitErfolg beendigung erfolg
  Wertung.oder
    (Wertung.und
      (Wertung.und (z1 kenntnis (h1.verfahren + h1.mitgliedschaft) verfolgung heute)
        (Wertung.oder (z2 beginn (h2.verfahren + h2.mitgliedschaft) einleitung heute) strafrecht2))
      (Wertung.oder (z3 beginn (h3.verfahren + (if ausgeschieden then h3.mitgliedschaft else 0)) erkenntnis heute) strafrecht3))
    neuesVergehen

/-- § 40 Abs 1: ohne die Umstände der Abs 3 und 4 verfolgbar genau dann, wenn Z 1, Z 2 und Z 3 eingehalten sind. -/
theorem apo_verfolgbar_gdw (kenntnis beendigung : Datum) (erfolg : Option Datum) (h1 h2 h3 : Hemmung)
    (ausgeschieden : Bool) (verfolgung einleitung erkenntnis : Option Datum) (heute : Datum) :
    verfolgbarApo kenntnis beendigung erfolg h1 h2 h3 ausgeschieden verfolgung einleitung erkenntnis .nein .nein .nein heute
        = .ja ↔
      z1 kenntnis (h1.verfahren + h1.mitgliedschaft) verfolgung heute = .ja ∧
      z2 (beginnMitErfolg beendigung erfolg) (h2.verfahren + h2.mitgliedschaft) einleitung heute = .ja ∧
      z3 (beginnMitErfolg beendigung erfolg) (h3.verfahren + (if ausgeschieden then h3.mitgliedschaft else 0))
        erkenntnis heute = .ja := by
  simp only [verfolgbarApo]
  generalize z1 kenntnis _ verfolgung heute = a
  generalize z2 _ _ einleitung heute = b
  generalize z3 _ _ erkenntnis heute = c
  cases a <;> cases b <;> cases c <;> simp [Wertung.und, Wertung.oder]

/-- § 40 Abs 3 und 4: `nein` gibt es nur, wenn ein neues Vergehen ausgeschlossen ist (Abs 4) und die Z 1 abgelaufen ist oder die
    längere strafrechtliche Frist (Abs 3) für die abgelaufene Z 2 oder Z 3 ausgeschlossen ist. -/
theorem apo_nein_nur_wenn_ausgeschlossen (kenntnis beendigung : Datum) (erfolg : Option Datum) (h1 h2 h3 : Hemmung)
    (ausgeschieden : Bool) (verfolgung einleitung erkenntnis : Option Datum)
    (strafrecht2 strafrecht3 neuesVergehen : Wertung) (heute : Datum)
    (h : verfolgbarApo kenntnis beendigung erfolg h1 h2 h3 ausgeschieden verfolgung einleitung erkenntnis
      strafrecht2 strafrecht3 neuesVergehen heute = .nein) :
    neuesVergehen = .nein ∧
      (z1 kenntnis (h1.verfahren + h1.mitgliedschaft) verfolgung heute = .nein ∨ strafrecht2 = .nein ∨ strafrecht3 = .nein) := by
  simp only [verfolgbarApo] at h
  revert h
  generalize z1 kenntnis _ verfolgung heute = a
  generalize z2 _ _ einleitung heute = b
  generalize z3 _ _ erkenntnis heute = c
  cases a <;> cases b <;> cases c <;> cases strafrecht2 <;> cases strafrecht3 <;> cases neuesVergehen <;>
    simp [Wertung.und, Wertung.oder]

/-- § 40 Abs 3 und 4: Ein Fall, in dem Z 2 und Z 3 abgelaufen sind, bleibt mit offener strafrechtlicher Frist oder offenem neuen
    Vergehen `offen`; mit beiden strafrechtlichen Fristen noch laufend ist er `ja`; eine einzelne laufende hilft nur für ihre Frist;
    die abgelaufene Z 1 hebt Abs 3 nicht auf. -/
theorem apo_abs3_abs4_halten_offen :
    verfolgbarApo ⟨2024, 1, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2024, 2, 1⟩) (some ⟨2024, 2, 1⟩) none
      .offen .offen .nein ⟨2026, 6, 1⟩ = .offen ∧
    verfolgbarApo ⟨2024, 1, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2024, 2, 1⟩) (some ⟨2024, 2, 1⟩) none
      .ja .ja .nein ⟨2026, 6, 1⟩ = .ja ∧
    verfolgbarApo ⟨2024, 1, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2024, 2, 1⟩) (some ⟨2024, 2, 1⟩) none
      .ja .nein .nein ⟨2026, 6, 1⟩ = .nein ∧
    verfolgbarApo ⟨2024, 1, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2024, 2, 1⟩) (some ⟨2024, 2, 1⟩) none
      .nein .nein .offen ⟨2026, 6, 1⟩ = .offen ∧
    verfolgbarApo ⟨2020, 1, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false none (some ⟨2016, 6, 1⟩) none
      .ja .ja .nein ⟨2026, 6, 1⟩ = .nein := by
  decide +kernel

/-- Beispiel zum Satz: alle drei Fristen eingehalten. -/
example : verfolgbarApo ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2026, 3, 3⟩) (some ⟨2026, 3, 3⟩)
    (some ⟨2026, 3, 3⟩) .nein .nein .nein ⟨2026, 3, 3⟩ = .ja := by decide +kernel

/-- § 40 Abs 2: Beendigung 1. 1. 2021, Verfahren nach der StPO vom 1. 2. 2021 bis 1. 2. 2022 (365 Tage, im Lauf der Z 2 und
    Z 3), Kenntnis erst am 1. 1. 2023, erste Verfolgungshandlung am 3. 6. 2024: Die Z 1 ist abgelaufen. -/
theorem apo_hemmung_je_frist :
    verfolgbarApo ⟨2023, 1, 1⟩ ⟨2021, 1, 1⟩ none ⟨0, 0⟩ ⟨365, 0⟩ ⟨365, 0⟩ false (some ⟨2024, 6, 3⟩) (some ⟨2024, 6, 3⟩)
      (some ⟨2024, 6, 3⟩) .nein .nein .nein ⟨2024, 6, 3⟩ = .nein ∧
    z1 ⟨2023, 1, 1⟩ 365 (some ⟨2024, 6, 3⟩) ⟨2024, 6, 3⟩ = .ja := by decide +kernel

/-- Die Antwort zur Verfolgung für den Tag `stichtag`; `none`, wenn Kenntnis oder Beendigung vor dem 18. Jänner 2016 liegen
    oder der Stichtag davor liegt (Übergang, siehe Kopf). -/
def verfolgbarAm (stichtag kenntnis beendigung : Datum) (erfolg : Option Datum) (h1 h2 h3 : Hemmung)
    (ausgeschieden : Bool) (verfolgung einleitung erkenntnis : Option Datum)
    (strafrecht2 strafrecht3 neuesVergehen : Wertung) (heute : Datum) : Option Wertung :=
  if Datum.le fassungVerjaehrungAb kenntnis && Datum.le fassungVerjaehrungAb beendigung then
    inFassung fassungVerjaehrungAb stichtag
      (verfolgbarApo kenntnis beendigung erfolg h1 h2 h3 ausgeschieden verfolgung einleitung erkenntnis
        strafrecht2 strafrecht3 neuesVergehen heute)
  else none
/-- Beispiel (Schlussteil): Beendigung am 1. März 2016, Einleitungsbeschluss am 1. April 2021. Ohne Erfolg nach der Beendigung
    endet die Z 2 am 1. März 2021, der Beschluss ist zu spät. -/
example : z2 ⟨2016, 3, 1⟩ 0 (some ⟨2021, 4, 1⟩) ⟨2021, 4, 1⟩ = .nein := by decide +kernel

/-- Beispiel (Schlussteil): Tritt der Erfolg am 1. Juni 2016 ein, beginnt die Z 2 erst dann, und der Beschluss vom 1. April 2021
    ist rechtzeitig. -/
example : z2 (beginnMitErfolg ⟨2016, 3, 1⟩ (some ⟨2016, 6, 1⟩)) 0 (some ⟨2021, 4, 1⟩) ⟨2021, 4, 1⟩ = .ja := by decide +kernel

/-- Beispiel (Wochenende): Das Ende der Z 3 fällt auf den Sonntag, 1. März 2026; am Montag, 2. März, ist die Antwort `offen`. -/
example : z3 ⟨2016, 3, 1⟩ 0 none ⟨2026, 3, 2⟩ = .offen := by decide +kernel

/-- Beispiel (Hemmung): Ohne Hemmung wäre die Z 1 am 3. März 2027 verstrichen; mit 30 Hemmungstagen endet sie am 2. April 2027. -/
example : z1 ⟨2026, 3, 3⟩ 30 (some ⟨2027, 4, 2⟩) ⟨2027, 4, 2⟩ = .ja := by decide +kernel

/-- Beispiel (Hemmung Z 3): Beendigung am 1. März 2016, Erkenntnis am 1. Juni 2026, 200 Tage ohne Mitgliedschaft im Lauf der Z 3
    (nicht im Lauf der Z 1 und Z 2). Scheidet das Mitglied aus (Abs 5), hemmt das auch die Z 3, und das Erkenntnis ist rechtzeitig. Ohne Ausscheiden endet
    die Z 3 am Sonntag, 1. März 2026 (verschoben: Montag, 2. März); das Erkenntnis am 1. Juni 2026 ist zu spät: `nein`. -/
example : verfolgbarApo ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 200⟩ true (some ⟨2016, 6, 1⟩) (some ⟨2016, 6, 1⟩)
    (some ⟨2026, 6, 1⟩) .nein .nein .nein ⟨2026, 6, 1⟩ = .ja := by
  decide +kernel

example : verfolgbarApo ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 200⟩ false (some ⟨2016, 6, 1⟩) (some ⟨2016, 6, 1⟩)
    (some ⟨2026, 6, 1⟩) .nein .nein .nein ⟨2026, 6, 1⟩ = .nein := by
  decide +kernel

/-- Beispiel: Vor dem 18. Jänner 2016 gibt es keine Antwort. -/
example : verfolgbarAm ⟨2016, 1, 17⟩ ⟨2016, 1, 1⟩ ⟨2016, 1, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false none none none .nein .nein .nein ⟨2016, 1, 17⟩ = none := by
  decide +kernel

/-- Beispiel (am Geltungsbeginn): ab dem 18. Jänner 2016 gibt es eine Antwort. -/
example : verfolgbarAm ⟨2016, 1, 18⟩ ⟨2016, 1, 18⟩ ⟨2016, 1, 18⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false (some ⟨2016, 1, 18⟩)
    (some ⟨2016, 1, 18⟩) (some ⟨2016, 1, 18⟩) .nein .nein .nein ⟨2016, 1, 18⟩ = some .ja := by decide +kernel

/-! ## Tilgung der Disziplinarstrafen (§ 67 Abs 4 und 5) -/

/-- Die Disziplinarstrafen nach § 41 ApoKG, soweit § 67 Abs 4 sie als Tilgungsfrist nennt. -/
inductive Strafe where
  /-- Schriftlicher Verweis: Tilgung nach zwei Jahren (§ 67 Abs 4 Z 1). -/
  | verweis
  /-- Geldstrafe: Tilgung nach fünf Jahren ab vollständiger Zahlung (§ 67 Abs 4 Z 2). -/
  | geldstrafe
  /-- Befristete Entziehung von Ausbildungsrecht, Wahlrecht oder Leitungsrecht: fünf Jahre (§ 67 Abs 4 Z 3). -/
  | entziehung
  /-- Verbot der Ausübung des Apothekerberufs: fünfzehn Jahre (§ 67 Abs 4 Z 4). -/
  | verbot
  deriving DecidableEq, Repr

/-- Die Tilgungsfrist in Jahren nach § 67 Abs 4 Z 1 bis 4. -/
def Strafe.jahre : Strafe → Nat
  | .verweis => 2
  | .geldstrafe => 5
  | .entziehung => 5
  | .verbot => 15

/-- Rechnerisches Tilgungsende der noch nicht getilgten Verurteilungen (§ 67 Abs 4 und 5); der Beginn ist die Rechtskraft, bei
    einer Geldstrafe die vollständige Zahlung oder die Feststellung der Uneinbringlichkeit. `none`, wenn ein Beginn fehlt.
@key 20001533/p67/abs4
@key 20001533/p67/abs5
@nicht-modelliert 20001533/p67/abs2: Verbot, getilgte Strafen zu berücksichtigen; Verwertungsverbot ohne Rechenregel.
@nicht-modelliert 20001533/p67/abs3: Feststellungsantrag beim Disziplinarrat; Verfahren ohne Frist. -/
def tilgungsEndeApo (verurteilungen : List (Verurteilung Strafe)) : Option Datum :=
  tilgungsEnde Strafe.jahre verurteilungen

/-- Die Tilgung am Tag `tag` (`Kammern.Disziplinarfristen.tilgungsStand`): `nein`, solange eine Geldstrafe weder bezahlt noch
    uneinbringlich ist; `none` vor dem 1. September 2001 (Übergang, siehe Kopf) oder bei unvollständiger Eingabe.
@key 20001533/p67/abs1 -/
def getilgtAm (stichtag tag : Datum) (verurteilungen : List (Verurteilung Strafe)) : Option Wertung :=
  tilgungsStand Strafe.jahre (· == .geldstrafe) regel fassungTilgungAb stichtag tag verurteilungen

/-- Beispiel: Ein Verweis, rechtskräftig am 6. September 2021 (Montag), ist am 6. September 2023 noch nicht getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2023, 9, 6⟩ [[(.verweis, some ⟨2021, 9, 6⟩)]] = some .nein := by decide +kernel

/-- Beispiel: Am 8. September 2023 (Freitag) ist der Verweis getilgt. -/
example : getilgtAm ⟨2026, 1, 1⟩ ⟨2023, 9, 8⟩ [[(.verweis, some ⟨2021, 9, 6⟩)]] = some .ja := by decide +kernel

/-- Beispiel: Die Verbotsfrist ist fünfzehn Jahre. -/
example : tilgungsEndeApo [[(.verbot, some ⟨2020, 5, 4⟩)]] = some ⟨2035, 5, 4⟩ := by decide +kernel

/-- Beispiel (Abs 5): Ein Verweis und ein Verbot aus zwei Verurteilungen: das späteste Einzelende 2035 plus zwei Jahre. -/
example : tilgungsEndeApo [[(.verweis, some ⟨2020, 5, 4⟩)], [(.verbot, some ⟨2020, 5, 4⟩)]] = some ⟨2037, 5, 4⟩ := by
  decide +kernel

/-- § 67 Abs 5 mit § 41 Abs 2: Ein Erkenntnis mit Verweis (rechtskräftig 4. 5. 2020) und Geldstrafe (bezahlt 1. 6. 2020) wird
    gemeinsam am 1. 6. 2026 fertig (späteste Einzelfrist 2025, ein Jahr für eine Verurteilung); zwei Erkenntnisse ergäben 2027. -/
theorem apo_ein_erkenntnis_zwei_strafen :
    tilgungsEndeApo [[(.verweis, some ⟨2020, 5, 4⟩), (.geldstrafe, some ⟨2020, 6, 1⟩)]] = some ⟨2026, 6, 1⟩ ∧
    tilgungsEndeApo [[(.verweis, some ⟨2020, 5, 4⟩)], [(.geldstrafe, some ⟨2020, 6, 1⟩)]] = some ⟨2027, 6, 1⟩ := by
  decide +kernel

/-- Beispiel: Fällt das Ende des Verbots auf Samstag, 5. Mai 2035, wird es auf Montag, 7. Mai, verschoben: am 6. Mai ist die
    Tilgung `offen`, am 8. Mai `ja`. -/
example : getilgtAm ⟨2036, 1, 1⟩ ⟨2035, 5, 6⟩ [[(.verbot, some ⟨2020, 5, 5⟩)]] = some .offen := by decide +kernel
example : getilgtAm ⟨2036, 1, 1⟩ ⟨2035, 5, 8⟩ [[(.verbot, some ⟨2020, 5, 5⟩)]] = some .ja := by decide +kernel

/-- Beispiel: Vor dem 1. September 2001 gibt es keine Antwort. -/
example : getilgtAm ⟨2001, 8, 31⟩ ⟨2023, 9, 8⟩ [[(.verweis, some ⟨2021, 9, 6⟩)]] = none := by decide +kernel

/-- Beispiel: Fehlt der Zahlungstag einer Geldstrafe, gibt es kein Tilgungsende, und getilgt ist nichts. -/
example : tilgungsEndeApo [[(.geldstrafe, none)], [(.verweis, some ⟨2020, 5, 4⟩)]] = none ∧
    getilgtAm ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ [[(.geldstrafe, none)], [(.verweis, some ⟨2020, 5, 4⟩)]] = some .nein := by
  decide +kernel

/-- Verweis: die Apothekerkammer tilgt nach zwei Jahren, die Tierärztekammer nach einem (§ 65 Abs 2 Z 1 TÄKG). Konstantenvergleich, ausgewiesen. -/
theorem apo_verweis_tilgung_laenger_als_takg :
    AustrianLawLean.TAeKG.Disziplinar.Strafe.jahre .verweis < Strafe.jahre .verweis := by decide +kernel

/-- Geltungsbeginn 18. Jänner 2016 für Kenntnis, Beendigung und Stichtag; Ausscheiden (Abs 5) und die Ereignisse werden
unverändert weitergereicht. -/
theorem apo_fassung_und_weitergabe :
    verfolgbarAm ⟨2026, 6, 1⟩ ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 200⟩ true (some ⟨2016, 6, 1⟩) (some ⟨2016, 6, 1⟩)
      (some ⟨2026, 6, 1⟩) .nein .nein .nein ⟨2026, 6, 1⟩ = some .ja ∧
    verfolgbarAm ⟨2026, 6, 1⟩ ⟨2010, 3, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false none none none .nein .nein .nein ⟨2026, 6, 1⟩ = none ∧
    verfolgbarAm ⟨2026, 6, 1⟩ ⟨2016, 3, 1⟩ ⟨2010, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false none none none .nein .nein .nein ⟨2026, 6, 1⟩ = none ∧
    verfolgbarAm ⟨2010, 6, 1⟩ ⟨2016, 3, 1⟩ ⟨2016, 3, 1⟩ none ⟨0, 0⟩ ⟨0, 0⟩ ⟨0, 0⟩ false none none none .nein .nein .nein ⟨2026, 6, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.ApoKG.Disziplinar
