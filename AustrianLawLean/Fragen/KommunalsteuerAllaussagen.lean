import AustrianLawLean.KommStG.SteuerAllaussagen

/-!
# Fragen: Kommunalsteuer (§ 9 KommStG 1993) für jede Bemessungsgrundlage

Beispielfragen an das Modul `KommStG.SteuerAllaussagen`. Die Antworten gelten im Modell (Abrundung auf volle
Cent, siehe dort). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KommunalsteuerAllaussagen

open KommStG.Kommunalsteuer

/-- **Frage:** Mein Unternehmen zahlt im Monat 1 095 Euro Löhne. Muss ich Kommunalsteuer zahlen?
**Antwort:** Nein. Im Modell (§ 9 KommStG, Abrundung auf volle Cent) ist die Steuer bis 1 095,33 Euro
Bemessungsgrundlage null, schon ein Cent mehr (1 095,34 Euro) ergibt einen Cent Steuer. Annahme:
Die Löhne sind die Bemessungsgrundlage des Unternehmens im Kalendermonat. -/
theorem frage_steuerfrei :
    (∀ b : Nat, b ≤ 109500 → steuer b = 0) ∧ steuer 109533 = 0 ∧ steuer 109534 = 1 :=
  ⟨bis_1095_steuerfrei, by decide⟩

/-- **Frage:** Kann es sein, dass meine Kommunalsteuer bei 1 460 Euro Löhnen im Monat 10,95 Euro und
bei 1 460,01 Euro schon 43,80 Euro beträgt, und gibt es Löhne dazwischen, bei denen ich 20 Euro zahle?
**Antwort:** Ja zum Sprung, Nein zu 20 Euro: Im Modell liegt die Steuer für jede Bemessungsgrundlage
höchstens bei 10,95 Euro oder mindestens bei 43,80 Euro; dazwischen liegt kein Wert. -/
theorem frage_sprung :
    steuer 146000 = 1095 ∧ steuer 146001 = 4380 ∧
    ∀ b : Nat, steuer b ≤ 1095 ∨ 4380 ≤ steuer b :=
  ⟨by decide, by decide, steuer_luecke⟩

/-- **Frage:** Zwei Unternehmen mit je 1 460 Euro Löhnen im Monat zahlen zusammen weniger
Kommunalsteuer, als wenn dieselben Löhne in einem Unternehmen anfielen. Gilt das immer?
**Antwort:** Im Modell ja für jede Aufteilung der Bemessungsgrundlage auf zwei Unternehmen: Die Summe
der beiden Steuern ist nie höher als die Steuer auf die zusammengerechnete Bemessungsgrundlage
(Beispiel 21,90 Euro gegen 87,60 Euro). Ob eine solche Aufteilung steuerlich anzuerkennen ist, sagt
das Modell nicht. -/
theorem frage_aufteilung :
    (∀ a b : Nat, steuer a + steuer b ≤ steuer (a + b)) ∧
    steuer 146000 + steuer 146000 = 2190 ∧ steuer 292000 = 8760 :=
  ⟨aufteilung, by decide⟩

end AustrianLawLean.Fragen.KommunalsteuerAllaussagen
