import AustrianLawLean.Landtag.Mehrheit

/-!
# Steiermark: Beschlüsse des Landtages und der Ausschüsse (GO Landtag § 58, § 34 Abs 2, § 31 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: Geschäftsordnung des Landtages Steiermark 2005 (Gesetzesnummer 20000230). Fassungen (RIS-Text vom 30. 12. 2026):
§ 58 `LST40018542` (seit 16. Juni 2015), § 34 `LST40020262` (seit 19. August 2016), § 31 `LST40027898` (seit 26. Mai 2021),
§ 38 `LST40018811` (seit 16. Juni 2015). Wortlaut im Modell:

* § 58 Abs 1: „Zu einem Beschluss des Landtages ist, soweit bundes- oder landesverfassungsgesetzlich oder in diesem Gesetz
  nicht anderes bestimmt ist, die Anwesenheit von wenigstens der Hälfte der Abgeordneten und die unbedingte Mehrheit der
  abgegebenen Stimmen notwendig.“
* § 58 Abs 2: „Ein Landesverfassungsgesetz kann nur mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen beschlossen
  werden (Art. 27 Abs. 2 L-VG), ebenso die Geschäftsordnung des Landtages (Art. 25 L-VG).“
* § 34 Abs 2: „Der Ausschuss ist beschlussfähig, wenn mehr als die Hälfte der Mitglieder anwesend ist.“
* § 31 Abs 1: „Zur Untersuchung von Angelegenheiten des selbstständigen Wirkungsbereiches des Landes ist auf schriftlichen
  Antrag eines Drittels der Mitglieder des Landtages ein Untersuchungsausschuss einzusetzen.“

## Geltungsbeginn

Die Geschäftsordnung gilt seit Beginn der XV. Gesetzgebungsperiode (§ 82; Novellen nach § 82a). Die Fassungen, die das Modell
nutzt, sind im Kopf genannt; ältere Sitzungen sind nicht modelliert, das Modell gibt dafür keine Auskunft.

**Lesart, Anwesenheit bei Abs 2:** § 58 Abs 2 nennt nur die Mehrheit. Das Modell nimmt an, dass die Anwesenheit des
Abs 1 auch für Verfassungsgesetz und Geschäftsordnung gilt, wie es § 37 Abs 6 der Salzburger Geschäftsordnung ausdrücklich
sagt; ob die Steiermark es ebenso meint, steht im Wortlaut nicht.

**Ausschuss gegen Landtag:** Im Landtag genügt „wenigstens die Hälfte“ (§ 58 Abs 1), im Ausschuss „mehr als die Hälfte“
(§ 34 Abs 2). Der Unterschied gilt bei geraden Zahlen: 3 von 6 reichen im Landtag, im Ausschuss nicht.

## Befunde

* **Ausschuss strenger als Landtag (`ausschuss_strenger`):** Jeder Ausschuss, der mit „mehr als die Hälfte“ beschlussfähig
  ist, ist es auch mit „wenigstens die Hälfte“; die Umkehrung gilt nicht (Beispiel: 6 Mitglieder, 3 anwesend).
* **Untersuchungsausschuss mit einem Drittel der Mitglieder (`untersuchungsEinsetzbar`):** Bei 36 Mitgliedern genügen 12
  Antragsteller, 11 reichen nicht. Das Gesetz sagt „eines Drittels“ ohne Rundung; das Modell rechnet die Grenze genau
  (`m ≤ 3 n`).

* **Ausschuss-Beschluss (`ausschussGueltig`):** Ein Ausschuss mit 6 Mitgliedern und 4 Anwesenden entscheidet 3 zu 1 und nicht 2 zu 2 (§ 34 Abs 11).

## Nicht modelliert

* Wahlen und die Bundesratsmandate: Wahlrecht, nicht hier.
* § 34 Abs 13 (namentliche Abstimmung im Ausschuss): nicht hier.
* Sondermehrheiten von zwei Dritteln der anwesenden Mitglieder: § 34 Abs 8 (Redezeit im Ausschuss), § 37 Abs 2 (Ausschluss
  der Öffentlichkeit), § 39 Abs 5 (Tagesordnung), dazu die Abänderung eines schon gefassten Ausschussbeschlusses.
* § 31 Abs 1 Sperre und Schriftform beim Untersuchungsausschuss: Bedingungen, nicht modelliert.
* § 38 (Beschlussfähigkeit des Hauses bei Abstimmungen und Wahlen): nur der Grundsatz im Kopf; die Stimmabgabe regelt § 59.
* Stimmenthaltung ist nach § 59 Abs 2 unzulässig; Stimmengleichheit gilt als Ablehnung (§ 59 Abs 3).
* Die Mitgliederzahl des Landtages und der Ausschüsse: Eingabe, nicht im Gesetz dieses Moduls festgelegt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: GO Landtag Steiermark § 58, § 34 Abs 2, § 31 Abs 1: Beschluss, Ausschuss und Untersuchungsausschuss | `landtagGueltig`, `ausschussBeschlussfaehig`, `untersuchungsEinsetzbar`

namespace AustrianLawLean.StmkLTGO

open AustrianLawLean.Landtag.Mehrheit

/-- Beschluss des Landtages nach § 58 Abs 1: Anwesenheit der Hälfte, unbedingte Mehrheit der abgegebenen Stimmen. -/
def landtagGueltig (m a ja nein : Nat) : Bool :=
  anwesendMindestensHaelfte m a && mehrheitErreicht .mehrAlsHaelfte ja nein && moeglich m a ja nein

/-- Landesverfassungsgesetz oder Geschäftsordnung nach § 58 Abs 2: zwei Drittel der abgegebenen Stimmen (Lesart: Anwesenheit nach Abs 1). -/
def verfassungGueltig (m a ja nein : Nat) : Bool :=
  anwesendMindestensHaelfte m a && mehrheitErreicht .zweiDrittel ja nein && moeglich m a ja nein

/-- Beschlussfähigkeit des Ausschusses nach § 34 Abs 2: mehr als die Hälfte der Mitglieder anwesend. -/
def ausschussBeschlussfaehig (m a : Nat) : Bool := anwesendMehrAlsHaelfte m a

/-- Untersuchungsausschuss auf Antrag von `n` Mitgliedern des Landtages mit `m` Mitgliedern (§ 31 Abs 1): nur die Drittelgrenze.
    Schriftform und die Sperre für weitere Unterstützungen sind nicht modelliert. -/
def untersuchungsEinsetzbar (m n : Nat) : Bool := mindestensDrittel m n

/-- Verfassungsgesetz oder Geschäftsordnung brauchen mehr als die einfache Mehrheit: jeder Beschluss mit zwei Dritteln
    ist auch ein Beschluss mit der unbedingten Mehrheit. -/
theorem verfassung_impl_landtag (m a ja nein : Nat) (h : verfassungGueltig m a ja nein = true) :
    landtagGueltig m a ja nein = true := by
  unfold verfassungGueltig at h
  unfold landtagGueltig
  simp only [Bool.and_eq_true] at h ⊢
  exact ⟨⟨h.1.1, zweiDrittel_impl_mehrAlsHaelfte ja nein h.1.2⟩, h.2⟩

/-- Der Ausschuss ist strenger: mehr als die Hälfte anwesend heißt wenigstens die Hälfte anwesend. -/
theorem ausschuss_strenger (m a : Nat) (h : ausschussBeschlussfaehig m a = true) :
    anwesendMindestensHaelfte m a = true :=
  mehrAlsHaelfte_anwesend_impl_mindestensHaelfte m a h

/-- Beschluss des Ausschusses nach § 34 Abs 11: Beschlussfähigkeit nach § 34 Abs 2, dann Mehrheit der anwesenden
    Mitglieder, also mehr Ja-Stimmen als die Hälfte der Anwesenden; Stimmengleichheit gilt damit als abgelehnt. -/
def ausschussGueltig (m a ja nein : Nat) : Bool :=
  ausschussBeschlussfaehig m a && decide (a < 2 * ja) && moeglich m a ja nein

-- Beispiele: Grenzfälle auf beiden Seiten.
example : ausschussGueltig 6 4 3 1 = true ∧ ausschussGueltig 6 4 2 2 = false := by decide
example : ausschussGueltig 6 6 1 0 = false ∧ ausschussGueltig 6 6 4 0 = true ∧ ausschussGueltig 6 4 5 0 = false := by decide
example : anwesendMindestensHaelfte 6 3 = true ∧ ausschussBeschlussfaehig 6 3 = false := by decide
example : ausschussBeschlussfaehig 6 4 = true := by decide
example : landtagGueltig 10 5 2 3 = false := by decide
example : landtagGueltig 10 5 3 2 = true := by decide
example : landtagGueltig 10 5 3 1 = true := by decide
example : verfassungGueltig 10 5 2 1 = true := by decide
example : verfassungGueltig 10 5 3 2 = false := by decide
example : untersuchungsEinsetzbar 36 12 = true ∧ untersuchungsEinsetzbar 36 11 = false := by decide

end AustrianLawLean.StmkLTGO
