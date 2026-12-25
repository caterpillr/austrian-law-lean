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

Abgefragt am 16.12.2026 (Reader): Landesverwaltungsgericht Kärnten zu den Suchworten Kinderbildungs Kinderbetreuung ohne Treffer; VwGH zu allen drei Ländern ohne Treffer zu K-KBBG § 10 (Suchworte, nicht nach Norm). Keine Rechtssätze zu § 10. Die Suche nach Norm je Paragraph steht aus.

## Geltungsdauer

Zwei Fassungen von § 10: die Dokumentnummer LKT40020077 gilt von 01.01.2025 bis 31.12.2026 (Eintrag im Stand, `stand/`);
die Nachfolgefassung ab 01.01.2027 (Dokumentnummer LKT40020078, im Stand als künftige Fassung vermerkt; Abruf der RIS-Seite am 16.12.2026) hat in
Abs 2 lit a und d denselben Wortlaut der Staffel (24, 23, 22, 21, 20) und in lit c dieselbe Grenze (20, höchstens sieben; Stichtag „zu Beginn des jeweiligen
Kindergartenjahres“). Abs 4 hat in der Nachfolgefassung einen geänderten Wortlaut zur Anwesenheit (Ausnahme für Einrichtungen nach Abs 2 lit a oder d); er steht in `KKBBG.GruppenAusnahmen`. Dieses Modul stützt sich nur auf Abs 2.

## Lesart

* **Kindergartenjahr als Zahl.** Das Modell nennt ein Kindergartenjahr nach seinem Beginnjahr (2026 für 2026/27). Die
  Staffel beginnt im Gesetz mit 2023/24; für frühere Jahre ist nichts geregelt, das Modell gibt dort `none`
  („nicht geregelt“, kein erfundener Wert; `vor_2023_nicht_geregelt`). Die übrigen Grenzen (lit b, c, e, f, g) sind nur in
  der Fassung ab 2025 gelesen und gelten im Modell ebenfalls erst ab dem Kindergartenjahr 2023/24 (Beginn der Staffel).
* **Keine Untergrenze.** § 10 Abs 2 nennt nur Obergrenzen („darf … nicht überschreiten“); eine Mindestzahl ist nicht
  geregelt. Das Modell prüft deshalb nur die Obergrenze.
* **Ausnahmen nach Abs 4 nicht berücksichtigt.** Die Genehmigung einer Erhöhung um höchstens zwei Kinder ist eine
  Verwaltungsentscheidung mit eigenen Voraussetzungen; sie steht in `KKBBG.GruppenAusnahmen`.

## Befunde

* **Die Obergrenze steigt von Kindergartenjahr zu Kindergartenjahr nie** (`kindergarten_staffel_fallend`, für alle
  Jahre ab 2023/24). Von 2026/27 (24) bis 2030/31 (20) sinkt sie um vier (Beispiel unter dem Satz); dass die Staffel in beiden
  Fassungen (bis 2026 und ab 2027) gleich ist, ist aus dem Wortlaut abgelesen, nicht als Satz bewiesen.
* **Dieselbe Gruppe ist in zwei Jahren verschieden zulässig.** Eine Gruppe mit 22 Kindern ist nach der Grundregel in jedem
  Kindergartenjahr von 2023/24 bis 2028/29 zulässig und ab 2029/30 nicht mehr (`zweiundzwanzig_nur_bis_2028`,
  für alle Jahre ab 2023/24; die Ausnahmen der Abs 4 bis 6 sind nicht modelliert).
* **Alle Grenzen sind in einer Tabelle geprüft.** Für jede Gruppenart und jedes Kindergartenjahr 2023/24 bis 2031/32 ist die
  Obergrenze zulässig und die nächste Zahl nicht (`staffel_tabelle` für lit a und d, `feste_grenzen_tabelle` für lit b, c,
  e, f, g). Die Tabelle gibt die Grenzen als Zahlen des Wortlauts an, nicht aus `hoechstzahl` abgeleitet.
* **Kleinkinder sind gesondert begrenzt.** In einer alterserweiterten Gruppe nach lit c dürfen höchstens sieben Kinder sein, die zu Beginn des Kindergartenjahres das dritte Lebensjahr noch nicht vollendet haben; das ist eine zweite Grenze neben der Gesamtzahl 20 (`kleinkind_grenzen`).

## Nicht modelliert

* Eine in der Bewilligung verringerte Höchstzahl (§ 6 Abs 5; sie ist Eingabe in `KKBBG.GruppenAusnahmen`) und Sonderformen
  (§ 17a).
* § 10 Abs 2 lit d (neun schulpflichtige Kinder), Abs 3 bis 6 (Doppelzählung bei Behinderung, Erhöhung, 27 Kinder,
  Hauptferien): in `KKBBG.GruppenAusnahmen`.
* Abs 2 lit c: Mindestalter „ab Vollendung des ersten Lebensjahres“ (vorzeitige Aufnahme nach § 3a siehe
  `KKBBG.Besuchsausnahmen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 K-KBBG (Kärnten): Gruppengrößen, Staffel der Kindergartengruppe bis 2030/31 (Fassungen bis 31. 12. 2026 und ab 1. 1. 2027, Staffel gleich) | `zulaessig`, `kindergarten_grenzen`, `kindergarten_staffel_fallend`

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
24 von 2023/24 bis 2026/27, 23 im Jahr 2027, 22 im Jahr 2028, 21 im Jahr 2029, 20 ab dem Kindergartenjahr 2030/31. Vor
2023/24 nennt das Gesetz keine Staffel: `none` heißt „nicht geregelt“, nicht „unbegrenzt“ und nicht 24. -/
def kindergartenHoechstzahl (jahr : Nat) : Option Nat :=
  if jahr < 2023 then none
  else if jahr ≤ 2026 then some 24
  else if jahr = 2027 then some 23
  else if jahr = 2028 then some 22
  else if jahr = 2029 then some 21
  else some 20

/-- § 10 Abs 2: die Obergrenze der Gruppenart im Kindergartenjahr `jahr`; `none` für Jahre vor dem Kindergartenjahr
2023/24 (nicht geregelt, siehe Kopf). -/
def hoechstzahl (jahr : Nat) (g : Gruppenart) : Option Nat :=
  if jahr < 2023 then none
  else match g with
  | .allgemeinerKindergarten => kindergartenHoechstzahl jahr
  | .foerderkindergarten => some 10
  | .alterserweitertKleinkinder => some 20
  | .alterserweitertKinder => kindergartenHoechstzahl jahr
  | .allgemeinerHort => some 20
  | .foerderhort => some 10
  | .kindertagesstaette => some 15

/-- § 10 Abs 2 als Prüfung der Gesamtzahl: Liegt `n` unter der Obergrenze der Art `g` im Kindergartenjahr `jahr`?
`some true` zulässig, `some false` nach der Grundregel nicht (Abs 4 bis 6 sind nicht modelliert). Abs 3, wonach ein Kind mit
Behinderung doppelt zählt, berücksichtigt diese Funktion nicht: `some true` heißt nur, die Zahl der Köpfe liegt unter der
Höchstzahl (mit Behinderung siehe `KKBBG.GruppenAusnahmen.belegungZulaessig`). `none` für Jahre vor
2023/24 (nicht geregelt, nie als „zulässig“ gelesen). Die Teilgrenze der alterserweiterten Gruppe nach lit c prüft nur
`kleinkindZulaessig`; die neun schulpflichtigen Kinder der lit d sind nicht modelliert. -/
def zulaessig (jahr : Nat) (g : Gruppenart) (n : Nat) : Option Bool :=
  (hoechstzahl jahr g).map (fun h => decide (n ≤ h))

/-- § 10 Abs 2 lit c: In einer alterserweiterten Kleinkindgruppe dürfen höchstens sieben Kinder aufgenommen werden, die zu Beginn des Kindergartenjahres das dritte Lebensjahr noch nicht vollendet haben; die Gesamtzahl ist 20. `u3` zählt diese Kinder.
Die Doppelzählung nach Abs 3 ist nicht berücksichtigt (siehe `KKBBG.GruppenAusnahmen.belegungZulaessig`). -/
def kleinkindZulaessig (n u3 : Nat) : Bool :=
  decide (n ≤ 20 ∧ u3 ≤ 7)

/-! ## Grenzen (beidseitig) -/

/-- § 10 Abs 2 lit a, Kindergartenjahr 2026/27: 24 Kinder zulässig, 25 nach der Grundregel nicht. Kindergartenjahr
2030/31: 20 zulässig, 21 nach der Grundregel nicht. -/
theorem kindergarten_grenzen :
    zulaessig 2026 .allgemeinerKindergarten 24 = some true ∧ zulaessig 2026 .allgemeinerKindergarten 25 = some false ∧
      zulaessig 2030 .allgemeinerKindergarten 20 = some true ∧ zulaessig 2030 .allgemeinerKindergarten 21 = some false := by
  decide

/-- § 10 Abs 2 lit a und d: Tabelle der Staffel (Kindergartenjahr, Obergrenze) für 2023/24 bis 2031/32, jede Zeile beidseitig
geprüft (die Obergrenze zulässig, die nächste Zahl nach der Grundregel nicht), für den allgemeinen Kindergarten (lit a) und
die alterserweiterte Gruppe ab drei Jahren (lit d): 24, 24, 24, 24, 23, 22, 21, 20, 20. Die Zahlen stehen hier als Wortlaut
des Gesetzes, nicht aus `hoechstzahl` abgeleitet. -/
theorem staffel_tabelle :
    [(2023, 24), (2024, 24), (2025, 24), (2026, 24), (2027, 23), (2028, 22), (2029, 21), (2030, 20), (2031, 20)].all
      (fun (j, h) =>
        zulaessig j .allgemeinerKindergarten h == some true && zulaessig j .allgemeinerKindergarten (h + 1) == some false &&
        zulaessig j .alterserweitertKinder h == some true && zulaessig j .alterserweitertKinder (h + 1) == some false) =
      true := by
  decide

/-- § 10 Abs 2 lit b, c, e, f, g: Förderkindergarten 10, alterserweiterte Kleinkindgruppe 20, allgemeiner Hort 20,
Förderhort 10, Kindertagesstätte 15; jede Grenze im Kindergartenjahr 2023/24 bis 2031/32 beidseitig geprüft. -/
theorem feste_grenzen_tabelle :
    [(Gruppenart.foerderkindergarten, 10), (.alterserweitertKleinkinder, 20), (.allgemeinerHort, 20),
      (.foerderhort, 10), (.kindertagesstaette, 15)].all
      (fun (g, h) => (List.range' 2023 9).all
        (fun j => zulaessig j g h == some true && zulaessig j g (h + 1) == some false)) = true := by
  decide

/-- Vor dem Kindergartenjahr 2023/24 ist die Gruppengröße im Modell nicht geregelt: `none`, nie „zulässig“. -/
theorem vor_2023_nicht_geregelt :
    kindergartenHoechstzahl 2022 = none ∧ hoechstzahl 2022 .foerderhort = none ∧
      zulaessig 2022 .allgemeinerKindergarten 24 = none := by
  decide

example : zulaessig 2023 .allgemeinerKindergarten 24 = some true := by decide

/-- § 10 Abs 2 lit c: Kleinkindgruppe, 20 Kinder insgesamt zulässig, 21 nicht; sieben Kinder unter drei Jahren zulässig,
acht nicht. -/
theorem kleinkind_grenzen :
    kleinkindZulaessig 20 7 = true ∧ kleinkindZulaessig 21 7 = false ∧ kleinkindZulaessig 20 8 = false := by
  decide

/-! ## Staffel und Zeitabhängigkeit -/

/-- § 10 Abs 2 lit a: Die Obergrenze der allgemeinen Kindergartengruppe steigt mit dem Kindergartenjahr nie; sie sinkt
oder bleibt gleich. Gilt für alle Kindergartenjahre ab 2023/24 (davor ist nichts geregelt, `none`). Beispiel: von
2026/27 (24) bis 2030/31 (20) sinkt sie um vier. -/
theorem kindergarten_staffel_fallend (a b x y : Nat) (ha : 2023 ≤ a) (h : a ≤ b)
    (hx : kindergartenHoechstzahl a = some x) (hy : kindergartenHoechstzahl b = some y) : y ≤ x := by
  unfold kindergartenHoechstzahl at hx hy
  repeat' split at hx
  all_goals repeat' split at hy
  all_goals simp_all
  all_goals omega

example : kindergartenHoechstzahl 2030 = some 20 ∧ kindergartenHoechstzahl 2026 = some 24 := by decide

/-- Für jedes Kindergartenjahr ab 2023/24 nennt das Modell eine Obergrenze (nicht `none`). -/
theorem kindergarten_staffel_definiert (j : Nat) (hj : 2023 ≤ j) : ∃ x, kindergartenHoechstzahl j = some x := by
  unfold kindergartenHoechstzahl
  repeat' split
  all_goals first | omega | exact ⟨_, rfl⟩

/-- Eine Gruppe mit 22 Kindern ist im allgemeinen Kindergarten für jedes Kindergartenjahr ab 2023/24 nach der Grundregel
genau dann zulässig, wenn das Kindergartenjahr höchstens 2028/29 ist; in den Jahren 2029/30 und danach nicht mehr. -/
theorem zweiundzwanzig_nur_bis_2028 (j : Nat) (hj : 2023 ≤ j) :
    zulaessig j .allgemeinerKindergarten 22 = some (decide (j ≤ 2028)) := by
  unfold zulaessig hoechstzahl kindergartenHoechstzahl
  repeat' split
  all_goals simp_all
  all_goals omega

example : zulaessig 2028 .allgemeinerKindergarten 22 = some true ∧ zulaessig 2029 .allgemeinerKindergarten 22 = some false := by
  decide

/-- Grenzen der Förderhort- und Hortgruppen: eine Förderhortgruppe mit zehn Kindern ist zulässig, mit elf nach der
Grundregel nicht; eine allgemeine Hortgruppe mit zwanzig Kindern ist zulässig, mit 21 nicht (Kindergartenjahr 2026/27;
alle Arten und Jahre stehen in `feste_grenzen_tabelle`). -/
theorem foerder_und_hort_grenzen :
    zulaessig 2026 .foerderhort 10 = some true ∧ zulaessig 2026 .foerderhort 11 = some false ∧
      zulaessig 2026 .allgemeinerHort 20 = some true ∧ zulaessig 2026 .allgemeinerHort 21 = some false := by
  decide

end AustrianLawLean.KKBBG.Gruppen
