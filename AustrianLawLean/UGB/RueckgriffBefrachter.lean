import AustrianLawLean.Grundlagen.Wertung

/-!
# Seehandel: Rückgriff auf den Befrachter (§§ 625 bis 627 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 625 (`NOR12022159`), § 626 (`NOR12022160`), § 627 (`NOR12022161`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Pfandrecht und Auslieferung (§§ 621 bis 624). §§ 625 und 626 stehen laut RIS seit 1. 3. 1939, § 627 seit 1. 1. 1940 in Kraft (zuletzt geändert durch dRGBl. I S 2501/1939); frühere Fassungen sind nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. Das Modell rechnet nach dem RIS-Text. Wo der Text schweigt, gibt es keinen Betrag oder `offen`.

Zitate:
* **§ 625 UGB:**
  * § 625 Satz 1: „Hat der Verfrachter die Güter ausgeliefert, so kann er sich wegen der gegen den Empfänger ihm zustehenden Forderungen (§ 614) nicht an dem Befrachter erholen.“
  * § 625 Satz 2: „Nur soweit sich der Befrachter mit dem Schaden des Verfrachters bereichern würde, findet ein Rückgriff statt.“
* **§ 626 UGB:**
  * § 626: „Hat der Verfrachter die Güter nicht ausgeliefert und von dem Rechte des Pfandverkaufs Gebrauch gemacht, jedoch durch den Verkauf seine vollständige Befriedigung nicht erhalten, so kann er sich an dem Befrachter erholen, soweit er wegen seiner Forderungen aus dem zwischen ihm und dem Befrachter abgeschlossenen Frachtvertrage nicht befriedigt ist.“
* **§ 627 UGB:**
  * § 627 Abs 1: „Werden die Güter vom Empfänger nicht abgenommen, so ist der Befrachter verpflichtet, den Verfrachter wegen der Fracht und der übrigen Forderungen dem Frachtvertrage gemäß zu befriedigen.“
  * § 627 Abs 2 Satz 1: „Bei der Abnahme der Güter durch den Befrachter kommen die Vorschriften der §§ 592 bis 624 und der §§ 658 bis 661 mit der Maßgabe zur Anwendung, daß an die Stelle des Empfängers der Befrachter tritt.“
  * § 627 Abs 2 Satz 2: „Insbesondere steht in einem solchen Falle dem Verfrachter wegen seiner Forderungen das Zurückbehaltungs- und Pfandrecht an den Gütern nach den Vorschriften der §§ 623, 624 sowie das im § 615 bezeichnete Recht zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §625‘ bis ‚UGB §627‘ und ‚HGB §625‘ bis ‚HGB §627‘ (je 0 Treffer). VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges. Zu diesen Paragraphen keine Rechtssätze gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 626 setzt Pfandverkauf voraus, § 627 Abs 1 die Nichtabnahme durch den Empfänger. Treffen beide zusammen (nicht abgenommene und verkaufte Güter), sagt der Text nicht, welche Vorschrift vorgeht; das Modell rechnet die Forderungen aus dem Frachtvertrag abzüglich des Erlöses, was beide Vorschriften ergeben. Sind die Güter nicht ausgeliefert und weder verkauft noch feststehend nicht abgenommen, ist nichts geregelt (kein Betrag).
* § 625 Satz 2 sagt ‚soweit sich der Befrachter mit dem Schaden des Verfrachters bereichern würde‘; wie die Bereicherung berechnet wird, sagt der Text nicht. Das Modell nimmt sie als Eingabe und begrenzt den Rückgriff auf die Forderungen gegen den Empfänger.

## Befunde

* **Rückgriff (`rueckgriff_625_627`):** Nach Auslieferung nur bis zur Bereicherung des Befrachters; nach Pfandverkauf ohne volle Befriedigung in der Höhe des Ausfalls; bei Nichtabnahme in voller Höhe.
* **Befrachter als Empfänger (`vorschriften_627_gdw`):** Nimmt der Befrachter ab, gelten die §§ 592 bis 624 und 658 bis 661 mit ihm an der Stelle des Empfängers, darunter Zurückbehaltungs- und Pfandrecht (§§ 623, 624) und das Recht des § 615.

**Annahmen:**
* Beträge in ganzen Cent; die Forderungen gegen den Empfänger (§ 614) und die Forderungen aus dem Frachtvertrag sind getrennte Eingaben.

## Nicht modelliert

* Berechnung der Forderungen und der Bereicherung, Verfahren des Pfandverkaufs.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 625 bis 627 UGB (Seehandel, Frachtgeschäft: Rückgriff des Verfrachters auf den Befrachter nach Auslieferung, Pfandverkauf oder Nichtabnahme; Befrachter an der Stelle des Empfängers) | `rueckgriff_625_627`, `vorschriften_627_gdw`

namespace AustrianLawLean.UGB.RueckgriffBefrachter

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- In welcher Lage der Verfrachter sich an den Befrachter wendet: nach Auslieferung der Güter (mit der Bereicherung des Befrachters, soweit bekannt) oder ohne Auslieferung (mit dem Erlös eines Pfandverkaufs, falls einer stattgefunden hat, und der Angabe, ob der Empfänger nicht abnimmt). -/
inductive Lage627 where
  | ausgeliefert (bereicherungCent : Option Nat)
  | nichtAusgeliefert (pfandverkaufErloesCent : Option Nat) (empfaengerNimmtNichtAb : Wertung)
  deriving DecidableEq, Repr

/-- §§ 625 bis 627: Der Betrag, in dem sich der Verfrachter an dem Befrachter erholen kann. Nach Auslieferung nur, soweit sich der Befrachter mit dem Schaden des Verfrachters bereichern würde (höchstens die Forderungen gegen den Empfänger). Ohne Auslieferung die nicht befriedigten Forderungen aus dem Frachtvertrag, wenn der Empfänger nicht abnimmt oder ein Pfandverkauf sie nicht voll gedeckt hat. Kein Wert, wo nichts geregelt oder der Umfang unbekannt ist.
    @key p625/t1/satz1, p625/t1/satz2, p626/t1, p627/abs1 -/
def rueckgriffCent (lage : Lage627) (forderungenGegenEmpfaengerCent forderungenAusFrachtvertragCent : Nat) : Option Nat :=
  match lage with
  | .ausgeliefert b => b.map (fun x => min x forderungenGegenEmpfaengerCent)
  | .nichtAusgeliefert erloes .ja => some (forderungenAusFrachtvertragCent - erloes.getD 0)
  | .nichtAusgeliefert erloes _ => erloes.map (fun e => forderungenAusFrachtvertragCent - e)

/-- § 627 Abs 2: Nimmt der Befrachter die Güter ab, kommen die Vorschriften der §§ 592 bis 624 und 658 bis 661 mit der Maßgabe zur Anwendung, dass er an die Stelle des Empfängers tritt; das umfasst die Zurückbehaltungs- und Pfandrechte nach §§ 623, 624 und das Recht des § 615. Außerhalb dieser Vorschriften oder ohne feststehende Abnahme sagt Abs 2 nichts (`offen`).
    @key p627/abs2/satz1, p627/abs2/satz2 -/
def vorschriftGiltFuerBefrachter (paragraph : Nat) (befrachterNimmtAb : Wertung) : Wertung :=
  if (592 ≤ paragraph ∧ paragraph ≤ 624 ∨ 658 ≤ paragraph ∧ paragraph ≤ 661) ∧ befrachterNimmtAb = .ja then .ja else .offen

/-- **Befund (§§ 625 bis 627):** Nach Auslieferung höchstens die Bereicherung und höchstens die Forderungen gegen den Empfänger; nach Pfandverkauf der Ausfall; bei Nichtabnahme die vollen Forderungen; ohne Verkauf und ohne feststehende Nichtabnahme kein Betrag. -/
theorem rueckgriff_625_627 (b e f g : Nat) :
    rueckgriffCent (.ausgeliefert (some b)) f g = some (min b f) ∧ rueckgriffCent (.ausgeliefert none) f g = none ∧
    rueckgriffCent (.nichtAusgeliefert (some e) .nein) f g = some (g - e) ∧
    rueckgriffCent (.nichtAusgeliefert (some e) .ja) f g = some (g - e) ∧
    rueckgriffCent (.nichtAusgeliefert (some e) .offen) f g = some (g - e) ∧
    rueckgriffCent (.nichtAusgeliefert none .ja) f g = some g ∧
    rueckgriffCent (.nichtAusgeliefert none .nein) f g = none ∧ rueckgriffCent (.nichtAusgeliefert none .offen) f g = none := by
  simp [rueckgriffCent]

theorem rueckgriff_627_beispiele :
    rueckgriffCent (.ausgeliefert (some 0)) 500 900 = some 0 ∧ rueckgriffCent (.ausgeliefert (some 800)) 500 900 = some 500 ∧
    rueckgriffCent (.nichtAusgeliefert (some 1000) .nein) 500 900 = some 0 ∧ rueckgriffCent (.nichtAusgeliefert (some 300) .nein) 500 900 = some 600 := by decide

/-- **Befund (§ 627 Abs 2):** Die Vorschriften gelten für den Befrachter genau bei Abnahme durch ihn und im genannten Bereich; das Recht des § 615 und das Pfandrecht der §§ 623, 624 liegen darin. -/
theorem vorschriften_627_gdw (p : Nat) (n : Wertung) :
    (vorschriftGiltFuerBefrachter p n = .ja ↔ (592 ≤ p ∧ p ≤ 624 ∨ 658 ≤ p ∧ p ≤ 661) ∧ n = .ja) ∧ vorschriftGiltFuerBefrachter p n ≠ .nein ∧
    vorschriftGiltFuerBefrachter 615 .ja = .ja ∧ vorschriftGiltFuerBefrachter 623 .ja = .ja ∧ vorschriftGiltFuerBefrachter 624 .ja = .ja ∧
    vorschriftGiltFuerBefrachter 591 .ja = .offen ∧ vorschriftGiltFuerBefrachter 625 .ja = .offen ∧
    vorschriftGiltFuerBefrachter 657 .ja = .offen ∧ vorschriftGiltFuerBefrachter 662 .ja = .offen := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩ <;>
    · unfold vorschriftGiltFuerBefrachter
      split <;> simp_all

end AustrianLawLean.UGB.RueckgriffBefrachter
