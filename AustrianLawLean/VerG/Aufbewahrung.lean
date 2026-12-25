import AustrianLawLean.UGB.GeschaefteAufbewahrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verein: Wann die Aufbewahrungsfrist des UGB gilt (§ 22 Abs 1 VerG, § 212 UGB)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Vereinsgesetz 2002 (VerG), Gesetzesnummer `20001917`: § 22 (`NOR40167773`).

Zitate:
* **§ 22 Abs 1 Satz 1 VerG 2002:** „Das Leitungsorgan eines Vereins, dessen gewöhnliche Einnahmen oder gewöhnliche Ausgaben in zwei aufeinander folgenden Rechnungsjahren jeweils höher als eine Million Euro waren, hat ab dem folgenden Rechnungsjahr an Stelle der Einnahmen- und Ausgabenrechnung einen Jahresabschluss (Bilanz, Gewinn- und Verlustrechnung) aufzustellen.“
* **§ 22 Abs 1 Satz 2 VerG 2002:** „§ 21 und die §§ 190 bis 193 Abs. 1 und 193 Abs. 3 bis 216 UGB sind sinngemäß anzuwenden.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz, Rechtssätze zu ‚VerG §22‘: keine Treffer.

## Befunde

* **Befund:** Für große Vereine gilt sinngemäß § 212 UGB, also sieben Jahre (`grosser_verein_sieben_jahre`). § 21 VerG, der für alle Vereine eine
  Einnahmen- und Ausgabenrechnung verlangt, nennt keine Aufbewahrungsdauer.

## Nicht modelliert

* Der Wegfall der Pflicht (§ 22 Abs 1 Satz 3), der erweiterte Jahresabschluss (Abs 2), Rechnungskreise öffentlicher Förderungen (Abs 3).
* Die Aufbewahrung nach Steuerrecht (§ 132 BAO), die für jeden Verein mit Aufzeichnungspflichten gilt.
* Ob ‚jeweils‘ verlangt, dass dieselbe Größe (Einnahmen oder Ausgaben) in beiden Jahren über der Grenze liegt, sagt der Text nicht; das Modell
  lässt den gemischten Fall offen.
* @nicht-modelliert p22/abs1/satz3: Ende der Pflicht zum Jahresabschluss beim Unterschreiten; die Seite behandelt nur die Aufbewahrung.
* @nicht-modelliert p22/abs2: Erweiterte Rechnungslegung und Abschlussprüfung der noch größeren Vereine; keine Aufbewahrungsregel.
* @nicht-modelliert p22/abs3: Prüfung durch öffentliche Subventionsgeber; keine Aufbewahrungsregel.
* @nicht-modelliert p22/abs4: Wer Abschlussprüfer sein kann; keine Aufbewahrungsregel.
* @nicht-modelliert p22/abs5: Mitteilung des Abschlussprüfers an die Vereinsbehörde; keine Aufbewahrungsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 VerG (große Vereine, UGB-Aufbewahrung) | `grosser_verein_sieben_jahre`, `million_genau_nicht`

namespace AustrianLawLean.VerG.Aufbewahrung

open AustrianLawLean.Grundlagen.Wertung

/-- Grenze des § 22 Abs 1: höher als eine Million Euro, in Cent. -/
def grenzeCent : Nat := 100000000

/-- § 22 Abs 1 Satz 1: Waren die gewöhnlichen Einnahmen oder Ausgaben in zwei aufeinander folgenden Rechnungsjahren jeweils höher als eine
    Million Euro? `ja`: dieselbe Größe in beiden Jahren; `offen`: nur einmal die Einnahmen und einmal die Ausgaben (Wortlaut lässt das offen).
    @key 20001917/p22/abs1/satz1 -/
def grosserVerein (einnahmen1 ausgaben1 einnahmen2 ausgaben2 : Nat) : Wertung :=
  if (grenzeCent < einnahmen1 ∧ grenzeCent < einnahmen2) ∨ (grenzeCent < ausgaben1 ∧ grenzeCent < ausgaben2) then .ja
  else if (grenzeCent < einnahmen1 ∨ grenzeCent < ausgaben1) ∧ (grenzeCent < einnahmen2 ∨ grenzeCent < ausgaben2) then .offen
  else .nein

/-- § 22 Abs 1 Satz 2 mit § 212 Abs 1 UGB: Jahre der Aufbewahrung nach den Vereinsregeln; `none`: Das VerG nennt keine (kleiner Verein) oder die
    Einordnung ist offen.
    @key 20001917/p22/abs1/satz2 -/
def aufbewahrungsjahre (gross : Wertung) : Option Nat :=
  match gross with
  | .ja => BAO.AufzeichnungenUndKasse.fristjahr (.ugbBuch 0)
  | _ => none

/-- **Befund:** Ein großer Verein hebt sieben Jahre auf. -/
theorem grosser_verein_sieben_jahre :
    aufbewahrungsjahre (grosserVerein 200000000 0 200000000 0) = some 7 ∧ aufbewahrungsjahre (grosserVerein 100 100 100 100) = none := by
  decide

/-- **Befund (Grenze):** Genau eine Million ist nicht ‚höher‘; ein Cent mehr in beiden Jahren genügt. -/
theorem million_genau_nicht :
    grosserVerein 100000000 100000000 100000000 100000000 = .nein ∧ grosserVerein 100000001 0 100000001 0 = .ja ∧
    grosserVerein 0 100000001 0 100000001 = .ja ∧ grosserVerein 100000001 0 0 100000001 = .offen ∧
    grosserVerein 100000000 0 100000001 0 = .nein ∧ grosserVerein 100000001 0 100000000 0 = .nein ∧
    grosserVerein 0 100000000 0 100000001 = .nein ∧ grosserVerein 0 100000001 0 100000000 = .nein ∧
    grosserVerein 100000000 0 0 100000001 = .nein ∧ grosserVerein 0 100000000 100000001 0 = .nein ∧
    grosserVerein 100000001 0 0 100000000 = .nein ∧ grosserVerein 0 100000001 100000000 0 = .nein := by
  decide

end AustrianLawLean.VerG.Aufbewahrung
