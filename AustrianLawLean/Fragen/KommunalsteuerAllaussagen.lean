import AustrianLawLean.KommStG.SteuerAllaussagen

/-!
# Fragen: Kommunalsteuer (§ 9 KommStG 1993) für jede Bemessungsgrundlage

Stand: § 9 seit 1. Jänner 2027 ohne Freibetrag (`NOR40282828`); die Jahre bis 2026 rechnet die Vorfassung.

Beispielfragen an das Modul `KommStG.SteuerAllaussagen`. Die Antworten gelten im Modell (Abrundung auf volle
Cent, siehe dort). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: KommStG: drei Fragen (steuerfrei bis 1 095,33 Euro (2026), Sprung bei 1 460 Euro (2026), Aufteilung auf zwei Unternehmen) | `frage_steuerfrei`, `frage_sprung`, `frage_aufteilung`

namespace AustrianLawLean.Fragen.KommunalsteuerAllaussagen

open KommStG.Kommunalsteuer

/-- **Frage:** Mein Unternehmen zahlt im Monat 1 095 Euro Löhne. Muss ich Kommunalsteuer zahlen?
**Antwort:** 2026 nein, ab 2027 ja: 32,85 Euro. Bis 2026 ist die Steuer im Modell (§ 9 KommStG der Vorfassung,
Abrundung auf volle Cent) bis 1 095,33 Euro Bemessungsgrundlage null, schon ein Cent mehr (1 095,34 Euro) ergibt einen
Cent Steuer. Ab 1. Jänner 2027 gibt es keinen Freibetrag mehr. Annahme: Die Löhne sind die Bemessungsgrundlage des
Unternehmens im Kalendermonat. -/
theorem frage_steuerfrei :
    (∀ b : Nat, b ≤ 109500 → steuer 2026 b = 0) ∧ steuer 2026 109533 = 0 ∧ steuer 2026 109534 = 1 ∧
    steuer 2027 109500 = 3285 :=
  ⟨fun b h => bis_1095_steuerfrei 2026 b (by decide) h, by decide⟩

/-- **Frage:** Springt meine Kommunalsteuer bei 1 460,01 Euro Löhnen im Monat auf 43,80 Euro, obwohl sie
bei 1 460 Euro 10,95 Euro beträgt?
**Antwort:** 2026 ja, ab 2027 nein. Bis 2026 liegt die Steuer im Modell für jede Bemessungsgrundlage höchstens bei
10,95 Euro oder mindestens bei 43,80 Euro; ein Wert dazwischen kommt nicht vor. Ab 2027 sind es bei 1 460 Euro schon
43,80 Euro. -/
theorem frage_sprung :
    steuer 2026 146000 = 1095 ∧ steuer 2026 146001 = 4380 ∧ steuer 2027 146000 = 4380 ∧
    ∀ b : Nat, steuer 2026 b ≤ 1095 ∨ 4380 ≤ steuer 2026 b :=
  ⟨by decide, by decide, by decide, fun b => steuer_luecke 2026 b (by decide)⟩

/-- **Frage:** Kann die Aufteilung der Löhne auf zwei Unternehmen die Kommunalsteuer senken, und kann sie sie erhöhen?
**Antwort:** Im Modell erhöhen nie; spürbar senken nur bis 2026. Die Summe der beiden Steuern ist für jede Aufteilung höchstens so hoch wie die
Steuer auf die zusammengerechnete Bemessungsgrundlage (der Allsatz `aufteilung` steht im Typ); bei zweimal 1 460 Euro war sie 2026 mit 21,90 Euro gegen
87,60 Euro deutlich niedriger. Ab 2027 ohne Freibetrag bleibt nur ein Unterschied aus der Abrundung. Ob eine Aufteilung steuerlich anzuerkennen ist (etwa Missbrauch, § 22 BAO),
ist nicht modelliert; das ist keine Anleitung. -/
theorem frage_aufteilung :
    (∀ jahr a b : Nat, steuer jahr a + steuer jahr b ≤ steuer jahr (a + b)) ∧
    steuer 2026 146000 + steuer 2026 146000 = 2190 ∧ steuer 2026 292000 = 8760 ∧
    steuer 2027 146000 + steuer 2027 146000 = 8760 :=
  ⟨aufteilung, by decide⟩

end AustrianLawLean.Fragen.KommunalsteuerAllaussagen
