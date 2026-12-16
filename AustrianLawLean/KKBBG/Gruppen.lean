/-!
# Kärntner Kinderbildungs- und -betreuungsgesetz (K-KBBG): Gruppengröße (§ 10)

Wortlaut aus dem RIS, Fassung vom 14. Dezember 2026 (Gesetzesnummer 20000229; Dokumentnummer des § 10: LKT40020077),
CC BY 4.0. Zitiert ist § 10 Abs 2, mit gekürzten Stellen „[…]“:

„Die Zahl der Kinder in einer Gruppe darf die folgenden Zahlen nicht überschreiten: a) in einem allgemeinen
Kindergarten: 1. in den Kindergartenjahren 2023/24 bis 2026/27 24, 2. im Kindergartenjahr 2027/28 23, 3. im
Kindergartenjahr 2028/29 22, 4. im Kindergartenjahr 2029/30 21, 5. ab dem Kindergartenjahr 2030/31 20; b) in einem
Förderkindergarten zehn; c) in einer alterserweiterten Kindergruppe mit Kindern ab Vollendung des ersten Lebensjahres
bis zum Schuleintritt 20, wobei höchstens sieben Kinder, die zu Beginn des jeweiligen Kindergartenjahres das dritte
Lebensjahr noch nicht vollendet haben, aufgenommen werden dürfen; d) […] e) in einem allgemeinen Hort 20; f) in einem
Förderhort zehn; g) einer Kindertagesstätte 15.“

Lit d (alterserweiterte Kindergruppe ab dem dritten Lebensjahr) hat dieselbe Staffel wie lit a; hier ist die Staffel
mitgerechnet, die Grenze von höchstens neun schulpflichtigen Kindern in lit d ist es nicht.

## Rechtsprechung

Keine. Abgefragt wurde noch nichts; eine Abfrage beim Landesverwaltungsgericht Kärnten steht aus.

## Geltungsdauer

Nach der RIS-Paragrafanzeige (Dokumentnummer LKT40020077) gilt die abgerufene Fassung von § 10 mit den Daten 01.01.2025
und 31.12.2026. Diese Daten stehen nicht im Gesetzestext. Eine Außerkrafttretensnorm, die § 10 Abs 2 lit a Z 2 bis 5
erfasst, ist im Textbestand nicht belegt; die Nachfolgefassung ist beim Reader angefragt. Gültig ist die Staffel
nur bis zum 31. Dezember 2026. Was ab dem 1. Jänner 2027 gilt, ist **nicht geprüft**:
Die Staffel 2027/28 bis 2030/31 im Modell stammt aus dieser auslaufenden Fassung und kann durch eine Nachfolgefassung
ersetzt sein. Die Nachfolgefassung ist offen (RIS-Abfrage ausstehend, siehe Übergabe). Die Sätze über 2027 und
später sind deshalb nur Aussagen über diese Fassung.

## Lesart

* **Kindergartenjahr als Zahl.** Das Modell nennt ein Kindergartenjahr nach seinem Beginnjahr (2026 für 2026/27). Die
  Staffel beginnt im Gesetz mit 2023/24; für frühere Jahre ist das Modell nicht gedacht.
* **Keine Untergrenze.** § 10 Abs 2 nennt nur Obergrenzen („darf … nicht überschreiten“); eine Mindestzahl ist nicht
  geregelt. Das Modell prüft deshalb nur die Obergrenze.
* **Ausnahmen nach Abs 4 nicht berücksichtigt.** Die Genehmigung einer Erhöhung um höchstens zwei Kinder ist eine
  Verwaltungsentscheidung mit eigenen Voraussetzungen und bleibt außerhalb des Modells.

## Befunde

* **Die Obergrenze sinkt von Kindergartenjahr zu Kindergartenjahr nicht steigend (`kindergarten_staffel_fallend`); die
  Tabelle gibt von 2026/27 (24) bis 2030/31 (20) je Jahr eine Stufe weniger, das ist für die Fassung bis 31. Dezember
  2026 aus der Tabelle abgelesen, nicht als Satz bewiesen.
* **Dieselbe Gruppe ist in zwei Jahren verschieden zulässig.** Eine Gruppe mit 22 Kindern ist im Kindergartenjahr 2028/29
  zulässig, im Kindergartenjahr 2029/30 nicht mehr (`zweiundzwanzig_nur_bis_2028`).
* **Kleinkinder sind gesondert begrenzt.** In einer alterserweiterten Gruppe nach lit c dürfen höchstens sieben Kinder sein, die zu Beginn des Kindergartenjahres das dritte Lebensjahr noch nicht vollendet haben; das ist eine zweite Grenze neben der Gesamtzahl 20 (`kleinkind_grenzen`).

## Nicht modelliert

* Abs 3: Kinder mit Behinderung zählen doppelt (höchstens fünf je Gruppe).
* Abs 4: Erhöhung um höchstens zwei Kinder auf Antrag, mit Voraussetzungen zu Anwesenheit, Beruf und Familie.
* Abs 2 lit d: die Grenze von höchstens neun schulpflichtigen Kindern in der alterserweiterten Gruppe ab drei Jahren.
* Abs 5 bis 7 und § 17a (Sonderformen): nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KKBBG.Gruppen

/-- Die Gruppenarten des § 10 Abs 2 (lit a bis g). -/
inductive Gruppenart where
  | allgemeinerKindergarten
  | foerderkindergarten
  | alterserweitertKleinkinder
  | alterserweitertKinder
  | allgemeinerHort
  | foerderhort
  | kindertagesstaette
  deriving DecidableEq, Repr

/-- § 10 Abs 2 lit a und lit d, Obergrenze nach Kindergartenjahr (Beginnjahr `jahr`, also 2026 für 2026/27):
24 bis 2026/27, 23 im Jahr 2027, 22 im Jahr 2028, 21 im Jahr 2029, 20 ab dem Kindergartenjahr 2030/31. -/
def kindergartenHoechstzahl (jahr : Nat) : Nat :=
  if jahr ≤ 2026 then 24
  else if jahr = 2027 then 23
  else if jahr = 2028 then 22
  else if jahr = 2029 then 21
  else 20

/-- § 10 Abs 2: die Obergrenze der Gruppenart im Kindergartenjahr `jahr`. -/
def hoechstzahl (jahr : Nat) : Gruppenart → Nat
  | .allgemeinerKindergarten => kindergartenHoechstzahl jahr
  | .foerderkindergarten => 10
  | .alterserweitertKleinkinder => 20
  | .alterserweitertKinder => kindergartenHoechstzahl jahr
  | .allgemeinerHort => 20
  | .foerderhort => 10
  | .kindertagesstaette => 15

/-- § 10 Abs 2 als Prüfung: Darf eine Gruppe der Art `g` im Kindergartenjahr `jahr` mit `n` Kindern geführt werden? -/
def zulaessig (jahr : Nat) (g : Gruppenart) (n : Nat) : Bool :=
  decide (n ≤ hoechstzahl jahr g)

/-- § 10 Abs 2 lit c: In einer alterserweiterten Kleinkindgruppe dürfen höchstens sieben Kinder aufgenommen werden, die zu Beginn des Kindergartenjahres das dritte Lebensjahr noch nicht vollendet haben; die Gesamtzahl ist 20. `u3` zählt diese Kinder. -/
def kleinkindZulaessig (n u3 : Nat) : Bool :=
  decide (n ≤ 20 ∧ u3 ≤ 7)

/-! ## Grenzen (beidseitig) -/

/-- § 10 Abs 2 lit a, Kindergartenjahr 2026/27: 24 Kinder zulässig, 25 nicht. Kindergartenjahr 2030/31: 20 zulässig, 21
nicht. -/
theorem kindergarten_grenzen :
    zulaessig 2026 .allgemeinerKindergarten 24 = true ∧ zulaessig 2026 .allgemeinerKindergarten 25 = false ∧
      zulaessig 2030 .allgemeinerKindergarten 20 = true ∧ zulaessig 2030 .allgemeinerKindergarten 21 = false := by
  decide

/-- § 10 Abs 2 lit c: Kleinkindgruppe, 20 Kinder insgesamt zulässig, 21 nicht; sieben Kinder unter drei Jahren zulässig,
acht nicht. -/
theorem kleinkind_grenzen :
    kleinkindZulaessig 20 7 = true ∧ kleinkindZulaessig 21 7 = false ∧ kleinkindZulaessig 20 8 = false := by
  decide

/-! ## Staffel und Zeitabhängigkeit -/

/-- § 10 Abs 2 lit a: Die Obergrenze der allgemeinen Kindergartengruppe steigt mit dem Kindergartenjahr nie; sie sinkt
oder bleibt gleich. Beispiel: von 2026/27 (24) bis 2030/31 (20) sinkt sie um vier. -/
theorem kindergarten_staffel_fallend (a b : Nat) (h : a ≤ b) :
    kindergartenHoechstzahl b ≤ kindergartenHoechstzahl a := by
  unfold kindergartenHoechstzahl
  repeat' split
  all_goals first | omega | simp_all

example : kindergartenHoechstzahl 2030 + 4 = kindergartenHoechstzahl 2026 := by decide

/-- Eine Gruppe mit 22 Kindern ist im Kindergartenjahr 2028/29 zulässig, im Kindergartenjahr 2029/30 nicht mehr. -/
theorem zweiundzwanzig_nur_bis_2028 :
    zulaessig 2028 .allgemeinerKindergarten 22 = true ∧ zulaessig 2029 .allgemeinerKindergarten 22 = false := by
  decide

/-- Nicht-Leerheit der Förder- und Hortgrenzen: eine Förderhortgruppe mit zehn Kindern ist zulässig, mit elf nicht;
eine allgemeine Hortgruppe mit zwanzig Kindern ist zulässig. -/
theorem foerder_und_hort_grenzen :
    zulaessig 2026 .foerderhort 10 = true ∧ zulaessig 2026 .foerderhort 11 = false ∧
      zulaessig 2026 .allgemeinerHort 20 = true := by
  decide

end AustrianLawLean.KKBBG.Gruppen
