import AustrianLawLean.PHG.Haftung

/-!
# Fragen: Produkthaftung

Beispielfragen an die Module von AP 78 (Produkthaftungsgesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Produkthaftung

/-! ## Produkthaftung -/

open PHG.Haftung in
/-- **Frage:** Der Akku meines E-Bikes war fehlerhaft und hat meine Garage in Brand gesetzt; der Schaden beträgt 20 000 Euro, die Garage gehört mir als Privatperson. Muss der Hersteller zahlen, auch wenn er beweist, dass er sorgfältig produziert und kontrolliert hat? **Antwort:** Ja, die Produkthaftung ist verschuldensunabhängig (§ 8 PHG; OGH RS0114120). Ersetzt wird der Schaden an der Garage, der 500 Euro übersteigende Teil, also 19 500 Euro (§ 2 Z 2 PHG), wenn er keinen Haftungsausschluss nach § 8 nachweist. -/
theorem frage_hersteller_sorgfaeltig : pruefe akkuBrand = .haftet 1950000 := by decide

open PHG.Haftung in
/-- **Frage:** Der Akku selbst ist durch den Fehler verbrannt (Wert 800 Euro). Bekomme ich diesen Schaden nach dem Produkthaftungsgesetz ersetzt? **Antwort:** Nein, der Schaden am fehlerhaften Produkt selbst ist kein Sachschaden im Sinn des § 1 PHG (OGH RS0111170); dafür bleiben Gewährleistung und Schadenersatz nach dem ABGB (§ 15 Abs 1 PHG). -/
theorem frage_schaden_am_akku :
    pruefe { akkuBrand with art := .schadenAmProduktSelbst, schadenCent := 80000 }
      = .schadenartNichtErfasst := by
  decide

open PHG.Haftung in
/-- **Frage:** Ein Möbelhändler verkauft mir eine Lampe, die einen Wohnungsbrand auslöst. Der Hersteller ist bekannt. Haftet der Händler nach dem Produkthaftungsgesetz? **Antwort:** Nein, der Händler haftet nur, wenn Hersteller (Importeur) nicht festgestellt werden können und er niemanden in angemessener Frist nennt (§ 1 Abs 2 PHG). Anders wäre es, wenn die Lampe seine eigene Marke trüge (§ 3 PHG). -/
theorem frage_haendler_nachrangig :
    haftetAls .haendler true false = false ∧
    haftetAls (rolleVon true false true false) true false = true := by
  decide

open PHG.Haftung in
/-- **Frage:** Ein defekter Wasserkocher richtet an meinem Laminat (Privatwohnung) 1 200 Euro Schaden an. Wie viel bekomme ich nach dem Produkthaftungsgesetz? **Antwort:** Nein, nicht alles: Bei Sachschäden ist ein Selbstbehalt von 500 Euro abzuziehen (§ 2 Z 2 PHG), ersetzt werden 700 Euro. -/
theorem frage_selbstbehalt : sachschadenErsatz 120000 false = 70000 := by decide

open PHG.Haftung in
/-- **Frage:** Ich bin Tischler, und eine fehlerhafte Maschine beschädigt in meiner Werkstatt ein Regal, das ich überwiegend im Betrieb verwende (Schaden 3 000 Euro). Bekomme ich den Sachschaden nach dem Produkthaftungsgesetz ersetzt? **Antwort:** Nein, für Sachen, die ein Unternehmer überwiegend in seinem Unternehmen verwendet, gibt es keinen Ersatz nach dem PHG (§ 2 Z 1 PHG). -/
theorem frage_unternehmer_sachschaden : sachschadenErsatz 300000 true = 0 := by decide

open PHG.Haftung in
/-- **Frage:** In den AGB des Herstellers steht: „Jede Haftung für Produktfehler ist ausgeschlossen.“ Gilt das gegen meinen Anspruch von 19 500 Euro? **Antwort:** Nein, die Ersatzpflicht nach dem PHG kann im Voraus weder ausgeschlossen noch beschränkt werden (§ 9 PHG). -/
theorem frage_haftungsausschluss_in_agb :
    ersatzMitKlausel 1950000 (some .ausschluss) = 1950000 := by
  decide

open PHG.Haftung in
/-- **Frage:** Ein Gerät wurde im Monat 0 in den Verkehr gebracht und verursacht erst nach gut elf Jahren (Monat 135) einen Schaden. Kann ich noch nach dem Produkthaftungsgesetz klagen? **Antwort:** Nein, der Anspruch erlischt zehn Jahre nach dem Inverkehrbringen (§ 13 PHG), obwohl die dreijährige Verjährung des § 1489 ABGB noch nicht abgelaufen wäre. -/
theorem frage_zehn_jahre :
    klagbar 0 ⟨135, some 135, false⟩ 138 = false ∧ erloschen 0 138 = true ∧
    ABGB.Schadenersatz.verjaehrt ⟨135, some 135, false⟩ 138 = false := by
  decide

end AustrianLawLean.Fragen.Produkthaftung
