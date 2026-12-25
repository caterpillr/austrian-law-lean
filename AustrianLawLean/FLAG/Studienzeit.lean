import AustrianLawLean.FLAG.Familienbeihilfe
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Studienzeit und Studienerfolg für die Familienbeihilfe (§ 2 Abs 1 lit b FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. FLAG 1967 § 2 (`NOR40280887`, Gesetzesnummer 10008220).

Zitate:
* **§ 2 Abs 1 lit b:** „Wird ein Studienabschnitt in der vorgesehenen Studienzeit absolviert, kann einem weiteren Studienabschnitt ein
  Semester zugerechnet werden. Die Studienzeit wird durch ein unvorhergesehenes oder unabwendbares Ereignis (zB Krankheit) oder
  nachgewiesenes Auslandsstudium verlängert. Dabei bewirkt eine Studienbehinderung von jeweils drei Monaten eine Verlängerung der
  Studienzeit um ein Semester.“
* **§ 2 Abs 1 lit b (Vertretung, Hemmung):** „Zeiten als Studentenvertreterin oder Studentenvertreter nach dem
  Hochschülerschaftsgesetz 1998, BGBl. I Nr. 22/1999, sind unter Berücksichtigung der Funktion und der zeitlichen Inanspruchnahme bis
  zum Höchstausmaß von vier Semestern nicht in die zur Erlangung der Familienbeihilfe vorgesehene höchstzulässige Studienzeit
  einzurechnen.“
* **§ 2 Abs 1 lit b (Mutterschutz):** „Zeiten des Mutterschutzes sowie die Pflege und Erziehung eines eigenen Kindes bis zur
  Vollendung des zweiten Lebensjahres hemmen den Ablauf der Studienzeit.“
* **§ 2 Abs 1 lit b (Nachweis):** „die Ablegung einer Teilprüfung der ersten Diplomprüfung oder des ersten Rigorosums oder von
  Prüfungen aus Pflicht- und Wahlfächern des betriebenen Studiums im Gesamtumfang von acht Semesterwochenstunden oder im Ausmaß von
  16 ECTS-Punkten nachgewiesen wird; Gleiches gilt, wenn alle Lehrveranstaltungen und Prüfungen der Studieneingangs- und
  Orientierungsphase nach § 66 des Universitätsgesetzes 2002, BGBl. I Nr. 120/2002, erfolgreich absolviert wurden, sofern diese mit
  mindestens 14 ECTS-Punkten bewertet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen rechnen mit dem Wortlaut ab dem 1. Juni 2022 (Fassung dieses Pakets); `inDerStudienzeit` und `ueberschreitungFuerAusbildung` geben davor `none`. Die
Sätze zum Nachweis über die Studieneingangsphase gelten nach § 55 Abs 27 lit a ab dem Studienjahr 2013/2014; `nachweisErbracht` hat keinen Zeitparameter und setzt ein Studienjahr seither voraus.

## Rechtsprechung

* **VwGH Ra 2023/16/0067, 21. 4. 2026** (`ECLI:AT:VWGH:2026:RA2023160067.L03`), Rechtssatz: »Eine Studienbehinderung bewirkt nur dann eine
  Verlängerung der Studienzeit, wenn die Studienbehinderung während der gesetzlich festgelegten Studiendauer, für die ein Anspruch auf
  Familienbeihilfe besteht, vorgelegen ist«.
* **VwGH Ro 2023/16/0020, 1. 2. 2024** (`ECLI:AT:VWGH:2024:RO2023160020.J03`): Bachelor- und Masterstudium sind eigenständige
  Studien.

## Lesarten

* Die vier Semester Höchstausmaß deckeln die Nichteinrechnung; wie viele Semester die Funktion rechtfertigt, ist eine Eingabe.
* Mehrere Studienbehinderungen: ob die Monate zusammengezählt werden oder jede für sich volle drei Monate erreichen muss, sagt der Text
  nicht („von jeweils drei Monaten“). Gehen beide Rechnungen auseinander, ist das Ergebnis `offen`.
* Wie weit ein Auslandsstudium verlängert, nennt das Gesetz nicht (nur „verlängert“): Kommt es darauf an, ist das Ergebnis `offen`.
* „kann … zugerechnet werden“ ist eine Befugnis; ob sie ausgeübt wurde, ist Eingabe (`zugerechnet`).

## Befunde

* **Zusätzliche Behinderung schadet nie (`mehr_behinderung_nie_schlechter`):** Ein weiterer Behinderungszeitraum während der
  Studiendauer macht ein `ja` nie zu etwas anderem. Monate danach liest das Modell nach Ra 2023/16/0067 nicht.
* **Zwei halbe Quartale (`zweimal_zwei_monate_offen`):** Zweimal zwei Monate Studienbehinderung ergeben je nach Lesart null oder ein
  Semester.

## Nicht modelliert

* Die Verordnung zur Nichteinrechnung der Vertretungszeiten, der Studienwechsel nach § 17 StudFG, die Verlängerung des Nachweiszeitraums
  (sinngemäß) und die Ausbildungsjahre bei anderen Ausbildungen.
* Die Verlängerung nach § 2 Abs 9 lit b (COVID-19, ein Semester; VwGH Ro 2024/16/0007).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 1 lit b FLAG 1967: Verlängerung der Studienzeit (Behinderung, Vertretung, Mutterschutz, Zurechnung), Studiennachweis | `zweimal_zwei_monate_offen`, `mehr_behinderung_nie_schlechter`

namespace AustrianLawLean.FLAG.Studienzeit

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FLAG.Familienbeihilfe

/-- Angaben zur Überschreitung eines Studienabschnitts, in Semestern. -/
structure Studienlauf where
  /-- Semester über der vorgesehenen Studienzeit, ohne jede Verlängerung. -/
  ueberschreitung : Nat
  /-- Ein früherer Abschnitt wurde in der vorgesehenen Zeit absolviert und diesem ein Semester zugerechnet. -/
  zugerechnet : Bool
  /-- Studienbehinderungen während der gesetzlichen Studiendauer, jeweils in vollen Monaten. -/
  behinderungenInDerDauer : List Nat
  /-- Studienbehinderungen nach Ablauf der gesetzlichen Studiendauer (VwGH Ra 2023/16/0067: ohne Wirkung). -/
  behinderungenDanach : List Nat
  nachgewiesenesAuslandsstudium : Bool
  /-- Nach Funktion und Inanspruchnahme nicht einzurechnende Semester als Studentenvertretung oder Heimvertretung. -/
  vertretungSemester : Nat
  /-- Durch Mutterschutz und Pflege eines eigenen Kindes bis 2 gehemmte Semester. -/
  gehemmtSemester : Nat

/-- Verlängerungssemester, wenn alle Behinderungsmonate zusammengezählt werden. -/
def behinderungSumme (ms : List Nat) : Nat := ms.sum / 3

/-- Verlängerungssemester, wenn jede Behinderung für sich drei Monate erreichen muss. -/
def behinderungEinzeln (ms : List Nat) : Nat := (ms.map (· / 3)).sum

/-- Semester, die neben der Behinderung von der Überschreitung abzuziehen sind: Zurechnung, Vertretung (höchstens vier), Hemmung. -/
def festeAbzuege (s : Studienlauf) : Nat :=
  (if s.zugerechnet then 1 else 0) + min s.vertretungSemester 4 + s.gehemmtSemester

/-- Verbleibende Überschreitung mit `beh` Verlängerungssemestern aus der Behinderung. -/
def rest (s : Studienlauf) (beh : Nat) : Nat := s.ueberschreitung - (festeAbzuege s + beh)

/-- § 2 Abs 1 lit b Satz 2 ff. FLAG: Ist die Studienzeit um nicht mehr als ein Semester überschritten? `ja` nach beiden Lesarten der
    Behinderungsmonate, `nein` nach beiden ohne Auslandsstudium, sonst `offen`. -/
def studienzeit (s : Studienlauf) : Wertung :=
  if rest s (behinderungEinzeln s.behinderungenInDerDauer) ≤ 1 then .ja
  else if s.nachgewiesenesAuslandsstudium then .offen
  else if rest s (behinderungSumme s.behinderungenInDerDauer) ≤ 1 then .offen
  else .nein

/-- `studienzeit` für den Tag `stichtag`: `none` vor dem 1. Juni 2022. -/
def inDerStudienzeit (stichtag : Datum) (s : Studienlauf) : Option Wertung :=
  if stichtag.lt ⟨2022, 6, 1⟩ then none else some (studienzeit s)

/-- Die Überschreitung als Eingabe für `FLAG.Familienbeihilfe.Ausbildung.ueberschreitungSemester`; `none`, wenn offen. -/
def ueberschreitungFuerAusbildung (stichtag : Datum) (s : Studienlauf) : Option Nat :=
  match inDerStudienzeit stichtag s with
  | some .ja => some (rest s (behinderungEinzeln s.behinderungenInDerDauer))
  | some .nein => some (rest s (behinderungSumme s.behinderungenInDerDauer))
  | _ => none

/-- § 2 Abs 1 lit b FLAG: Nachweis für das vorhergehende Studienjahr: Teilprüfung, acht Semesterwochenstunden, 16 ECTS oder die
    vollständige Studieneingangs- und Orientierungsphase mit mindestens 14 ECTS. -/
def nachweisErbracht (teilpruefung : Bool) (semesterwochenstunden ects : Nat) (steopVollstaendig : Bool) (steopEcts : Nat) : Bool :=
  teilpruefung || decide (8 ≤ semesterwochenstunden) || decide (16 ≤ ects) || (steopVollstaendig && decide (14 ≤ steopEcts))

/-! ## Sätze -/

/-- Ausgewiesen (folgt aus der Definition): Behinderungen nach Ablauf der gesetzlichen Studiendauer werden nicht gelesen. -/
theorem nach_der_dauer_zaehlt_nicht (s : Studienlauf) (ms : List Nat) :
    studienzeit { s with behinderungenDanach := ms } = studienzeit s := rfl

/-- **Befund (zweimal zwei Monate):** Ein Studium drei Semester über der Zeit mit zwei Behinderungen von je zwei Monaten und
    einem zugerechneten Semester: nach der Summe (vier Monate) ein Verlängerungssemester, nach der einzelnen Betrachtung keines. -/
theorem zweimal_zwei_monate_offen :
    studienzeit ⟨3, true, [2, 2], [], false, 0, 0⟩ = .offen ∧
    behinderungSumme [2, 2] = 1 ∧ behinderungEinzeln [2, 2] = 0 := by
  decide

/-- **Satz:** Eine zusätzliche Behinderung während der Studiendauer macht ein `ja` nie zu etwas anderem. -/
theorem mehr_behinderung_nie_schlechter (s : Studienlauf) (m : Nat) (h : studienzeit s = .ja) :
    studienzeit { s with behinderungenInDerDauer := m :: s.behinderungenInDerDauer } = .ja := by
  have h1 : rest s (behinderungEinzeln s.behinderungenInDerDauer) ≤ 1 := by
    apply Decidable.byContradiction
    intro hn
    unfold studienzeit at h
    rw [ite_eq_right hn] at h
    split at h
    · simp at h
    · split at h <;> simp at h
  have h2 : rest { s with behinderungenInDerDauer := m :: s.behinderungenInDerDauer }
      (behinderungEinzeln (m :: s.behinderungenInDerDauer)) ≤ 1 := by
    have he : behinderungEinzeln (m :: s.behinderungenInDerDauer)
        = m / 3 + behinderungEinzeln s.behinderungenInDerDauer := by
      simp [behinderungEinzeln]
    simp only [rest, festeAbzuege] at h1 ⊢
    rw [he]
    omega
  unfold studienzeit
  rw [ite_eq_left h2]

/-- Beispiele: ein Semester über der Zeit ohne Grund ja, zwei nein; zwei Semester mit drei Monaten Krankheit ja, mit zwei Monaten nein;
    vier Semester Vertretung werden abgezogen, ein fünftes nicht; mit Auslandsstudium offen; Krankheit nach der Studiendauer hilft
    nicht. -/
example :
    studienzeit ⟨1, false, [], [], false, 0, 0⟩ = .ja ∧
    studienzeit ⟨2, false, [], [], false, 0, 0⟩ = .nein ∧
    studienzeit ⟨2, false, [3], [], false, 0, 0⟩ = .ja ∧
    studienzeit ⟨2, false, [2], [], false, 0, 0⟩ = .nein ∧
    studienzeit ⟨2, false, [], [6], false, 0, 0⟩ = .nein ∧
    studienzeit ⟨2, true, [], [], false, 0, 0⟩ = .ja ∧
    studienzeit ⟨5, false, [], [], false, 4, 0⟩ = .ja ∧
    studienzeit ⟨6, false, [], [], false, 5, 0⟩ = .nein ∧
    studienzeit ⟨3, false, [], [], false, 0, 2⟩ = .ja ∧
    studienzeit ⟨2, false, [], [], true, 0, 0⟩ = .offen ∧
    ueberschreitungFuerAusbildung ⟨2026, 10, 1⟩ ⟨2, false, [3], [], false, 0, 0⟩ = some 1 ∧
    ueberschreitungFuerAusbildung ⟨2026, 10, 1⟩ ⟨2, false, [], [], false, 0, 0⟩ = some 2 ∧
    ueberschreitungFuerAusbildung ⟨2026, 10, 1⟩ ⟨2, false, [], [], true, 0, 0⟩ = none ∧
    ueberschreitungFuerAusbildung ⟨2022, 5, 31⟩ ⟨1, false, [], [], false, 0, 0⟩ = none ∧
    inDerStudienzeit ⟨2022, 6, 1⟩ ⟨1, false, [], [], false, 0, 0⟩ = some .ja := by
  decide

/-- Beispiele zum Nachweis an den Grenzen: 16 ECTS oder 8 Semesterwochenstunden; die Eingangsphase mit 14 ECTS vollständig. -/
example :
    nachweisErbracht false 0 16 false 0 = true ∧ nachweisErbracht false 0 15 false 0 = false ∧
    nachweisErbracht false 8 0 false 0 = true ∧ nachweisErbracht false 7 15 false 0 = false ∧
    nachweisErbracht false 0 14 true 14 = true ∧ nachweisErbracht false 0 13 true 13 = false ∧
    nachweisErbracht false 0 14 false 14 = false ∧ nachweisErbracht true 0 0 false 0 = true := by
  decide

end AustrianLawLean.FLAG.Studienzeit
