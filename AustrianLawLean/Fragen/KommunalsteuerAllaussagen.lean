import AustrianLawLean.KommStG.SteuerAllaussagen

/-!
# Fragen: Kommunalsteuer (§ 9 KommStG 1993) für jede Bemessungsgrundlage

Beispielfragen an das Modul `KommStG.SteuerAllaussagen`. Die Antworten gelten im Modell (Abrundung auf volle
Cent, siehe dort). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: KommStG: drei Fragen (steuerfrei bis 1 095,33 Euro, Sprung bei 1 460 Euro, Aufteilung auf zwei Unternehmen) | `frage_steuerfrei`, `frage_sprung`, `frage_aufteilung`

namespace AustrianLawLean.Fragen.KommunalsteuerAllaussagen

open KommStG.Kommunalsteuer

/-- **Frage:** Mein Unternehmen zahlt im Monat 1 095 Euro Löhne. Muss ich Kommunalsteuer zahlen?
**Antwort:** Nein. Im Modell (§ 9 KommStG, Abrundung auf volle Cent) ist die Steuer bis 1 095,33 Euro
Bemessungsgrundlage null, schon ein Cent mehr (1 095,34 Euro) ergibt einen Cent Steuer. Annahme:
Die Löhne sind die Bemessungsgrundlage des Unternehmens im Kalendermonat. -/
theorem frage_steuerfrei :
    (∀ b : Nat, b ≤ 109500 → steuer b = 0) ∧ steuer 109533 = 0 ∧ steuer 109534 = 1 :=
  ⟨bis_1095_steuerfrei, by decide⟩

/-- **Frage:** Springt meine Kommunalsteuer bei 1 460,01 Euro Löhnen im Monat auf 43,80 Euro, obwohl sie
bei 1 460 Euro 10,95 Euro beträgt?
**Antwort:** Ja. Im Modell liegt die Steuer außerdem für jede Bemessungsgrundlage höchstens bei 10,95 Euro oder
mindestens bei 43,80 Euro; ein Wert dazwischen kommt nicht vor. -/
theorem frage_sprung :
    steuer 146000 = 1095 ∧ steuer 146001 = 4380 ∧
    ∀ b : Nat, steuer b ≤ 1095 ∨ 4380 ≤ steuer b :=
  ⟨by decide, by decide, steuer_luecke⟩

/-- **Frage:** Kann ich die Kommunalsteuer erhöhen, indem ich die Löhne auf zwei Unternehmen aufteile?
**Antwort:** Nein. Im Modell ist die Summe der beiden Steuern für jede Aufteilung höchstens so hoch wie die
Steuer auf die zusammengerechnete Bemessungsgrundlage; bei zweimal 1 460 Euro ist sie mit 21,90 Euro gegen
87,60 Euro deutlich niedriger, in manchen Fällen gleich hoch. Ob eine Aufteilung steuerlich anzuerkennen ist,
sagt das Modell nicht. -/
theorem frage_aufteilung :
    (∀ a b : Nat, steuer a + steuer b ≤ steuer (a + b)) ∧
    steuer 146000 + steuer 146000 = 2190 ∧ steuer 292000 = 8760 :=
  ⟨aufteilung, by decide⟩

end AustrianLawLean.Fragen.KommunalsteuerAllaussagen
