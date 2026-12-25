import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beirat und Ausschuss für Mediation (§§ 4 bis 7 ZivMediatG)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 4 (`NOR40041409`), § 5 (`NOR40041410`), § 6 (`NOR40041411`), § 7 (`NOR40041412`), § 33
(`NOR40240417`).

Zitate:
* **§ 4 Abs 2 Satz 1 und 2 ZivMediatG:** „Die Mitglieder und Ersatzmitglieder des Beirats hat der Bundesminister für Justiz für die Dauer von fünf Jahren zu ernennen. Eine wiederholte Ernennung ist möglich.“
* **§ 6 Abs 2 Satz 2 und 3 ZivMediatG:** „Er ist beschlussfähig, wenn mindestens die Hälfte der Mitglieder anwesend ist. Dem Vorsitzenden kommt kein Stimmrecht zu.“
* **§ 6 Abs 3 Satz 1 und 2 ZivMediatG:** „Beschlüsse fasst der Beirat mit einfacher Mehrheit. Bei Stimmengleichheit ist ein Vorschlag oder Antrag abgelehnt.“
* **§ 7 Abs 2 Satz 2 ZivMediatG:** „§ 6 Abs. 2 erster und zweiter Satz sowie Abs. 3 gelten entsprechend.“
* **§ 33 Abs 2 ZivMediatG:** „Der II. Abschnitt tritt an dem auf die Kundmachung folgenden Tag in Kraft.“

## Geltungsbeginn

II. Abschnitt seit dem Tag nach der Kundmachung (§ 33 Abs 2), das ist der 7. Juni 2003; unveränderte Fassung.

## Lesarten

* **Zahl der Mitglieder:** § 4 Abs 2 sagt, für wie viele Sitze Vorschläge einzuholen sind (zwölf, dazu je ein Mitglied für dreizehn
  genannte Stellen und zwei aus Wissenschaft und Lehre). Das ergibt 27 (`vorschlaege_summe`). Dass der Beirat genau so viele Mitglieder
  hat, sagt der Text nicht; die Mitgliederzahl ist bei Beschlussfähigkeit und Mehrheit eine Eingabe.
* **„Mindestens die Hälfte“:** Bei ungerader Zahl ist aufzurunden (von 27 müssen 14 anwesend sein).
* **„Einfache Mehrheit“** (§ 6 Abs 3): mehr Ja- als Nein-Stimmen, Gleichstand abgelehnt. Ob Enthaltungen für die Mehrheit zählen, sagt
  der Text nicht: Hat der Antrag mehr Ja als Nein, aber nicht mehr als die Hälfte der Anwesenden, ist das Ergebnis `offen`.
* **Vorsitz im Ausschuss:** § 7 Abs 2 übernimmt § 6 Abs 2 erster und zweiter Satz, nicht den dritten (kein Stimmrecht des
  Vorsitzenden). Ob der Vorsitzende des Ausschusses mitstimmt, ordnet der Text also nicht an; das Modell zählt nur abgegebene Stimmen.

## Rechtsprechung

Abgefragt am 25. 12. 2026: VwGH zu `ZivMediatG 2003 §4` (0) und `§7` (1: Ra 2020/03/0048 L01, zur Befassung des Ausschusses im
Verfahren nach § 13; siehe `ZivMediatG.Eintragung`).

## Befunde

* **Vorschläge für 27 Sitze** (`vorschlaege_summe`).
* **Stimmengleichheit lehnt ab** (`gleichstand_abgelehnt_mediat`).

## Nicht modelliert

* § 4 Abs 1, Abs 3 und Abs 4 (Aufgabe, Begriff der repräsentativen Vereinigung, Auswahlhinweise): Wertungen ohne Rechenregel.
* § 7 Abs 1 (Wahl, fünf Mitglieder, Ende der Funktionsperiode mit der Bestellung eines neuen Ausschusses): ohne Rechenregel.
* § 5 (Aufgabenliste), § 6 Abs 1 und 4 (Vorsitz und Einberufung, Ehrenamt, Reisegebühren), § 30 (Vergütung durch Verordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 7 ZivMediatG | `vorschlaege_summe`, `beschlussfaehig_grenzen_mediat`, `gleichstand_abgelehnt_mediat`

namespace AustrianLawLean.ZivMediatG.Gremien

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Stellen, für die § 4 Abs 2 Vorschläge einholen lässt: zwölf von repräsentativen Vereinigungen (Z 1), je eine für die
    Stellen der Z 2 lit a (drei), lit b (vier Ministerien), lit c (sechs Kammern) und zwei aus Wissenschaft und Lehre (Z 3). -/
def vorschlagsGruppen : List Nat := [12, 3, 4, 6, 2]

/-- **Vorschläge für 27 Sitze** (ausgewiesen: Zählung der Gruppen). -/
theorem vorschlaege_summe : vorschlagsGruppen.sum = 27 := by decide

/-- § 4 Abs 2 Satz 1: Ende der fünfjährigen Funktionsdauer, gerechnet vom Tag der Ernennung (§ 902 Abs 2 ABGB, `plusJahre`; **Lesart**:
    die Ernennung ist das Ereignis, mit dem die Frist zu laufen beginnt). Vor dem Inkrafttreten des II. Abschnitts am 7. Juni 2003
    (§ 33 Abs 2) gibt es keine Ernennung (`none`). -/
def funktionsende (ernennung : Datum) : Option Datum :=
  if Datum.lt ernennung ⟨2003, 6, 7⟩ then none else some (Datum.plusJahre ernennung 5)

theorem funktionsende_beispiele :
    funktionsende ⟨2026, 3, 1⟩ = some ⟨2031, 3, 1⟩ ∧ funktionsende ⟨2024, 2, 29⟩ = some ⟨2029, 2, 28⟩ ∧
    funktionsende ⟨2003, 6, 6⟩ = none ∧ funktionsende ⟨2003, 6, 7⟩ = some ⟨2008, 6, 7⟩ := by decide

/-- § 6 Abs 2 Satz 2 (beim Ausschuss über § 7 Abs 2): beschlussfähig, wenn mindestens die Hälfte der Mitglieder anwesend ist. -/
def beschlussfaehig (mitglieder anwesend : Nat) : Bool := decide (mitglieder ≤ 2 * anwesend)

/-- **Grenzen:** Von 27 reichen 14, 13 nicht; von 5 (Ausschuss) reichen 3, 2 nicht; von 12 genau 6. -/
theorem beschlussfaehig_grenzen_mediat :
    beschlussfaehig 27 14 = true ∧ beschlussfaehig 27 13 = false ∧ beschlussfaehig 5 3 = true ∧ beschlussfaehig 5 2 = false ∧
    beschlussfaehig 12 6 = true ∧ beschlussfaehig 12 5 = false := by decide

/-- § 6 Abs 2 und 3: Kommt ein Beschluss zustande? Ohne Beschlussfähigkeit `nein`, bei nicht mehr Ja als Nein `nein`, mit mehr Ja als
    der Hälfte der Anwesenden `ja`, dazwischen (Enthaltungen) `offen`. Die Stimmen sind die der Stimmberechtigten. `none` bei
    unmöglichen Zahlen (mehr Anwesende als Mitglieder, mehr Stimmen als Anwesende). -/
def beschlossen (mitglieder anwesend ja nein : Nat) : Option Wertung :=
  if mitglieder < anwesend ∨ anwesend < ja + nein then none
  else if !beschlussfaehig mitglieder anwesend then some .nein
  else if ja ≤ nein then some .nein
  else if anwesend < 2 * ja then some .ja
  else some .offen

/-- **Gleichstand ergibt nie eine Annahme** (bei möglichen Zahlen: Ablehnung). -/
theorem gleichstand_abgelehnt_mediat (m a s : Nat) (h : a ≤ m) (hs : s + s ≤ a) : beschlossen m a s s = some .nein := by
  unfold beschlossen
  rw [ite_eq_right (by omega)]
  split <;> simp

/-- Beispiele: 14 von 27 anwesend, 8 zu 6 ist angenommen; 7 zu 6 mit einer Enthaltung `offen`; ohne Quorum nicht; 20 Stimmen
    bei 14 Anwesenden gibt es nicht. -/
theorem beschluss_beispiele_mediat :
    beschlossen 27 14 8 6 = some .ja ∧ beschlossen 27 14 7 6 = some .offen ∧ beschlossen 27 14 6 8 = some .nein ∧
    beschlossen 27 13 13 0 = some .nein ∧ beschlossen 5 3 2 1 = some .ja ∧ beschlossen 27 14 20 0 = none ∧
    beschlossen 27 28 9 0 = none := by decide

end AustrianLawLean.ZivMediatG.Gremien
