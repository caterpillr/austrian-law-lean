/-!
# ÖH-Beitrag (§ 38 HSG 2014)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Hochschülerinnen- und
Hochschülerschaftsgesetz 2014, § 38 (`NOR40256629`).

Zitate:
* **§ 38 Abs 2 HSG 2014:** „Die ordentlichen Mitglieder der Österreichischen Hochschülerinnen- und
  Hochschülerschaft sind verpflichtet, einen Studierendenbeitrag an die Österreichische
  Hochschülerinnen- und Hochschülerschaft zu entrichten. Der Studierendenbeitrag beträgt pro
  Semester 18,00 Euro.“
* **§ 38 Abs 3 HSG 2014 (Auszug):** „Der Studierendenbeitrag erhöht sich je Studienjahr um die
  gültige Steigerungsrate des Verbraucherpreisindex 2010. […] Der sich daraus ergebende Betrag ist
  auf halbe oder ganze Euro aufzurunden. Den Ausgangswert bildet der Wert des Verbraucherpreisindex
  2010 für Juni 2014. Die oder der Vorsitzende der Bundesvertretung hat die Höhe des
  Studierendenbeitrages für das folgende Studienjahr bis längstens 1. Mai jedes Jahres in geeigneter
  Form bekanntzugeben.“
* **§ 38 Abs 4 Satz 1 HSG 2014:** „Die Zulassung zum Studium und die Meldung der Fortsetzung des
  Studiums an den Universitäten und Pädagogischen Hochschulen setzt die Entrichtung des
  Studierendenbeitrages einschließlich allfälliger Sonderbeiträge (Abs. 6) für das betreffende
  Semester voraus.“
* **§ 38 Abs 5 HSG 2014:** „Ermäßigungen oder Befreiungen von der Bezahlung des
  Studierendenbeitrages können im Hinblick auf die soziale Lage der Studierenden von den
  Hochschulvertretungen auf Grund allgemeiner Richtlinien, die die Bundesvertretung zu beschließen
  hat, bewilligt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine.

## Befunde

* **Der ÖH-Beitrag hängt nicht am Studienbeitrag (`oeh_unabhaengig`):** Auch wer vom Studienbeitrag
  befreit ist (Toleranzsemester, Studienbeihilfe), zahlt den ÖH-Beitrag, solange keine Hochschulvertretung
  ihn ermäßigt oder erlässt. Der Studienbeitragserlass nach § 92 UG erfasst ihn nicht
  (siehe `UG/Studienbeitrag.lean`).
* **Aufrunden auf halbe Euro (`valorisiert_nie_kleiner`):** Die jährliche Anpassung kann den Beitrag
  nie senken, solange die Steigerungsrate nicht negativ ist.

**Annahmen:** (1) Der tatsächliche Betrag ist ein Parameter. Der Betrag ergibt sich aus 18 Euro
(Ausgangswert Juni 2014) und der jährlich bekannt gegebenen Anpassung; die Höhe für das Studienjahr
2026/27 steht in diesem Gesetzestext nicht und wird nicht erfunden. (2) Die Anpassung ist als
Kettenrechnung mit dem Vorjahresbetrag angelegt: Ob das Gesetz vom Betrag des Vorjahres oder
vom Ausgangswert rechnet, ist eine Auslegungsfrage (Lesart). (3) Die Steigerungsrate ist in Promille
übergeben.

## Nicht modelliert

* Sonderbeiträge (Abs 6), Weiterleitung der Beiträge (Abs 4 Satz 2 bis 4), Verteilung (§ 39), die
  Versicherung der Studierenden und alle anderen Teile des HSG 2014 (Organisation, Wahlen).
* Der Studierendenbeitrag an Fachhochschulen und Privatuniversitäten (nur der Wortlaut für alle
  ordentlichen Mitglieder; das Modell nimmt keine Unterscheidung vor).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HSG.Beitrag

/-- § 38 Abs 2: Grundbetrag pro Semester in Cent (18,00 Euro, Ausgangswert Juni 2014). -/
def grundbetragCent : Nat := 1800

/-- § 38 Abs 3: Aufrunden auf halbe oder ganze Euro (Vielfache von 50 Cent). `x` ist ein Betrag in
    Tausendstel Cent (also Cent mal 1000), damit die Promille-Rechnung ganzzahlig bleibt. -/
def aufHalbeEuroAufrunden (tausendstelCent : Nat) : Nat :=
  (tausendstelCent + 49999) / 50000 * 50

/-- § 38 Abs 3: Anpassung des Beitrags (in Cent) um die Steigerungsrate `promille` (zum Beispiel
    35 für 3,5 %), aufgerundet auf halbe oder ganze Euro. Kettenrechnung vom Vorjahresbetrag
    (Lesart). -/
def valorisiert (beitragCent promille : Nat) : Nat :=
  aufHalbeEuroAufrunden (beitragCent * (1000 + promille))

/-- Beispiele: 18,00 Euro bei 3 % ergeben 18,54, aufgerundet 19,00 Euro; bei 0 % bleibt es bei
    18,00; 25,00 Euro bei 2,5 % ergeben 25,625, aufgerundet 26,00. -/
example :
    valorisiert 1800 30 = 1900 ∧
    valorisiert 1800 0 = 1800 ∧
    valorisiert 2500 25 = 2600 := by
  decide

/-- Befund: Die Anpassung macht den Beitrag nie kleiner (die Steigerungsrate ist eine natürliche
    Zahl, also nicht negativ). -/
theorem valorisiert_nie_kleiner (b p : Nat) : b ≤ valorisiert b p := by
  unfold valorisiert aufHalbeEuroAufrunden
  have h : 1000 * b ≤ b * (1000 + p) := by
    rw [Nat.mul_add, Nat.mul_comm 1000 b]
    omega
  generalize b * (1000 + p) = x at h
  omega

/-- Ergebnis für ein Semester: zu zahlender ÖH-Beitrag. -/
inductive Pflicht where
  /-- Ermäßigung oder Befreiung durch die Hochschulvertretung nach § 38 Abs 5 (Parameter). -/
  | befreit
  /-- Beitrag in Cent. -/
  | zuZahlen (cent : Nat)
  deriving DecidableEq, Repr

/-- § 38 Abs 2 und 5: Jedes ordentliche Mitglied zahlt, außer die Hochschulvertretung hat den
    Beitrag ermäßigt oder erlassen. `betrag` ist der für das Semester bekannt gegebene Beitrag (siehe
    `valorisiert`). -/
def pflicht (betrag : Nat) (befreitVonHochschulvertretung : Bool) : Pflicht :=
  if befreitVonHochschulvertretung then .befreit else .zuZahlen betrag

/-- § 38 Abs 4: Zulassung und Meldung der Fortsetzung setzen die Entrichtung voraus. -/
def vorausgesetztErfuellt (p : Pflicht) (bezahlt : Bool) : Bool :=
  match p with
  | .befreit => true
  | .zuZahlen _ => bezahlt

/-- Beispiele: beide Ausgänge. -/
example :
    pflicht 2500 false = .zuZahlen 2500 ∧ pflicht 2500 true = .befreit ∧
    vorausgesetztErfuellt (.zuZahlen 2500) false = false ∧
    vorausgesetztErfuellt (.zuZahlen 2500) true = true ∧
    vorausgesetztErfuellt .befreit false = true := by
  decide

/-- Befund: Ohne Befreiung der Hochschulvertretung ist der ÖH-Beitrag immer zu zahlen, unabhängig
    von Studienbeitrag, Studienbeihilfe oder Studiendauer. -/
theorem oeh_unabhaengig (betrag : Nat) :
    pflicht betrag false = .zuZahlen betrag := by
  simp [pflicht]

end AustrianLawLean.HSG.Beitrag
