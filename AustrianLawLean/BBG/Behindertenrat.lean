import AustrianLawLean.BBG.Monitoring
import AustrianLawLean.Grundlagen.Fristende

/-!
# Mittel für den Österreichischen Behindertenrat: Betrag, Nachweis, Rückerstattung und Zinsen (§ 50 BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 50 (`NOR40263952`, § 50 Abs 1 rückwirkend seit 1. 1. 2024).

Zitate:
* **§ 50 Abs 1 BBG:** „Der Bundesminister oder die Bundesministerin für Soziales, Gesundheit, Pflege und Konsumentenschutz hat
  dem Österreichischen Behindertenrat aus allgemeinen Budgetmitteln jährlich 870 000 Euro für die ihm durch die Besorgung der
  ihm vom Gesetzgeber zugewiesenen Aufgaben, durch seine koordinierende Tätigkeit auf dem Gebiet der Behindertenpolitik und
  seine sonstige im öffentlichen Interesse gelegene Mitwirkung auf diesem Gebiet entstehenden Aufwand zur Verfügung zu stellen.
  Dieser Betrag ist ausgehend vom Basisjahr 2024 jährlich ab dem Jahr 2025 gemäß § 108f des Bundesgesetzes vom 9. September 1955
  über die Allgemeine Sozialversicherung (Allgemeines Sozialversicherungsgesetz – ASVG), BGBl. Nr. 189/1955, in der jeweils
  geltenden Fassung festgesetzten Anpassungsfaktor zu vervielfachen.“
* **§ 50 Abs 2 BBG:** „Voraussetzung für die Überweisung des Betrages gemäß Abs. 1 ist die Abgabe einer schriftlichen
  Verpflichtungserklärung des Vereins, die Mittel nur zu den in Abs. 1 angeführten Zwecken zu verwenden und über die
  widmungsgemäße Verwendung jährlich bis zum 30. Juni des Folgejahres eine Wirtschaftsprüfer- oder
  Wirtschaftsprüferinnenbestätigung vorzulegen.“
* **§ 50 Abs 4 BBG:** „Im Falle der widmungswidrigen Verwendung der Mittel gemäß Abs. 1 sind diese dem allgemeinen
  Bundeshaushalt der Untergliederung 21 zurückzuerstatten. Im Falle der Einstellung der Vereinstätigkeit oder der Auflösung des
  Vereins sind noch nicht verwendete Mittel dem allgemeinen Bundeshaushalt der Untergliederung 21 zurückzuerstatten. Ein etwaig
  zurückzuzahlender Betrag ist für die Zeit von der Auszahlung bis zur Rückzahlung mit 3 vH über dem jeweils geltenden
  Basiszinssatz gemäß § 1 1. Euro-Justiz-Begleitgesetz, BGBl. I Nr. 125/1998, in der jeweils geltenden Fassung pro Jahr zu
  verzinsen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: zu § 50 BBG (Zuwendung an den Verein) keine Entscheidung gefunden (Justiz und Vwgh).

## Befunde

* **Die Bestätigung des Wirtschaftsprüfers ist bis zum 30. Juni fällig; fällt er auf einen freien Tag, ist offen, ob sich die
  Frist verschiebt (`bestaetigung_samstag`).**
* **Zinsen laufen mit drei Prozentpunkten über dem Basiszinssatz (`zinssatz_ueber_basis`).**

## Geltungsbeginn

§ 50 Abs 1 rückwirkend seit 1. Jänner 2024 (§ 54 Abs 26 BBG), die übrigen Absätze seit 19. Juli 2024 (§ 54 Abs 25). Vor 2024
antwortet `betrag` mit `none`; die Frist 30. Juni ist ab dem Mittelverwendungsjahr 2024 modelliert. `rueckzahlungCent` und
`zinssatzBp` geben nur die Fassung seit 19. Juli 2024 wieder; bis dahin war nach § 50 Abs 2 auch bei verletzten übernommenen
Verpflichtungen zurückzuzahlen (`NOR40263951`).

## Nicht modelliert

* Die schriftliche Verpflichtungserklärung als Voraussetzung der Überweisung (§ 50 Abs 2 Satz 1) ist eine Voraussetzung ohne Rechnung.
* @nicht-modelliert p50/abs2/satz2: Hinwirken auf ausgewogene Verhältnisse in den Organen.
* @nicht-modelliert p50/abs3: Prüfungsrecht des Bundes und Auskunfts- und Einsichtsrechte.
* @nicht-modelliert p50/abs5: jährlicher Tätigkeitsbericht.
* Die Höhe der Zinsen in Euro (die Tageszählung regelt § 50 nicht) und die Höhe des Basiszinssatzes (Eingabe).

## Annahmen

Der Basiszinssatz steht in Basispunkten und kann negativ sein. Der Anpassungsfaktor wie beim Monitoringausschuss.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 50 BBG: Mittel für den Österreichischen Behindertenrat | `bestaetigung_samstag`, `zinssatz_ueber_basis`

namespace AustrianLawLean.BBG.Behindertenrat

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 50 Abs 1: 870 000 Euro in Cent im Basisjahr 2024, ab 2025 mit den Anpassungsfaktoren. @key p50/abs1 -/
def betrag (jahr : Nat) (faktoren : List Nat) : Option (Nat × Nat) := Monitoring.valorisiert 87000000 jahr faktoren

example : betrag 2024 [] = some (87000000, 1) := by decide
example : betrag 2025 [1046] = some (91002000000, 1000) := by decide
example : betrag 2023 [] = none := by decide

/-- § 50 Abs 2 Satz 1: die Bestätigung ist bis zum 30. Juni des Folgejahres vorzulegen. `none` für Jahre vor 2024.
    @key p50/abs2/satz1 -/
def bestaetigungRechtzeitig (mittelJahr : Nat) (vorlage : Datum) : Option Wertung :=
  if mittelJahr < 2024 then none
  else some (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ⟨mittelJahr + 1, 6, 30⟩ vorlage)

/-- Der 30. Juni 2029 ist ein Samstag: der Montag danach ist offen. -/
theorem bestaetigung_samstag : bestaetigungRechtzeitig 2028 ⟨2029, 6, 30⟩ = some .ja ∧
    bestaetigungRechtzeitig 2028 ⟨2029, 7, 2⟩ = some .offen ∧ bestaetigungRechtzeitig 2028 ⟨2029, 7, 3⟩ = some .nein ∧
    bestaetigungRechtzeitig 2023 ⟨2024, 6, 30⟩ = none := by decide +kernel

/-- § 50 Abs 4 Satz 1 und 2: zurückzuzahlender Betrag: die widmungswidrig verwendeten Mittel, bei Einstellung oder Auflösung dazu die
    noch nicht verwendeten (ohne Doppelzählung: beide Beträge sind verschieden). @key p50/abs4/satz1-2 -/
def rueckzahlungCent (widmungswidrig unverwendet : Nat) (eingestelltOderAufgeloest : Bool) : Nat :=
  widmungswidrig + (if eingestelltOderAufgeloest then unverwendet else 0)

theorem ohne_einstellung_bleibt_unverwendet (w u : Nat) : rueckzahlungCent w u false = w := by simp [rueckzahlungCent]

theorem bei_aufloesung_alles (w u : Nat) : rueckzahlungCent w u true = w + u := by simp [rueckzahlungCent]

example : rueckzahlungCent 100 50 true = 150 ∧ rueckzahlungCent 0 50 false = 0 := by decide

/-- § 50 Abs 4 Satz 3: Zinssatz in Basispunkten pro Jahr, 3 vH über dem Basiszinssatz. @key p50/abs4/satz3 -/
def zinssatzBp (basisBp : Int) : Int := basisBp + 300

theorem zinssatz_ueber_basis (b : Int) : zinssatzBp b - b = 300 := by simp [zinssatzBp]; omega

example : zinssatzBp 253 = 553 ∧ zinssatzBp (-62) = 238 := by decide

end AustrianLawLean.BBG.Behindertenrat
