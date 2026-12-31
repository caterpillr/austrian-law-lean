import AustrianLawLean.SbgSUVW.Wohnen
import AustrianLawLean.VbgSKZG.Zuschuss

/-!
# Fragen: Wohnkosten in der Salzburger Sozialunterstützung und Stromkostenzuschuss in Vorarlberg

Beispielfragen an die Module `SbgSUVW.Wohnen` (Sozialunterstützungsverordnung-Wohnen, Salzburg) und `VbgSKZG.Zuschuss`
(Landes-Stromkostenzuschussgesetz, Vorarlberg). Die Antworten gelten im Modell nach dem Stand des RIS vom 31. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialunterstuetzung2

open AustrianLawLean.SbgSUVW.Wohnen AustrianLawLean.VbgSKZG.Zuschuss

/-- **Frage:** Ich lebe allein in einer vollständig ausgestatteten Wohnung in der Stadt Salzburg und zahle 800 Euro Miete. Erkennt das Land mehr als 660 Euro als Wohnbedarf an, wenn ich keine Wohnbeihilfe bekomme?
    **Antwort:** Nein. Für eine Person in der Stadt Salzburg sind höchstens 660 Euro anrechenbar (§ 1 Abs 2 Sozialunterstützungsverordnung-Wohnen Salzburg). Das gilt für Bedarfsmonate ab Jänner 2023. Eine Ausnahme gibt es nach dem Tod oder der Heimunterbringung des Partners, wenn ein Wohnungswechsel unzumutbar ist (§ 4 Abs 2); das prüft das Modell nicht. -/
theorem frage_salzburg_stadt_eine_person :
    hoechstWohnungsaufwand .stadtSalzburg 1 ⟨2025, 1, 1⟩ true false 0 = some 66000 ∧
      anrechenbareWohnkosten 80000 66000 0 = some 66000 := by
  decide

/-- **Frage:** Ich lebe allein in Hallein in einer Wohnung ohne eigenes WC. Liegt mein Höchstsatz bei 638 Euro?
    **Antwort:** Nein. Fehlt eine der vier Ausstattungen (Zimmer, Küche, Baderaum, Toilette), sinkt der Satz für eine Person um die Hälfte auf 319 Euro (§ 1 Abs 3 Z 1 Sozialunterstützungsverordnung-Wohnen Salzburg). -/
theorem frage_salzburg_hallein_ohne_wc :
    hoechstWohnungsaufwand .hallein 1 ⟨2025, 1, 1⟩ false false 0 = some 31900 := by
  decide

/-- **Frage:** Meine Miete in Salzburg wurde durch eine Vertragsänderung erhöht, der die Bezirksverwaltungsbehörde nicht zugestimmt hat. Zahlt das Land den Mehrbetrag?
    **Antwort:** Nein, wenn die Änderung vom bisherigen Vertrag oder von einer Wertsicherungsvereinbarung abweicht. Dann gibt es für den Mehraufwand keine höhere Leistung (§ 5 Sozialunterstützungsverordnung-Wohnen Salzburg). Eine vertragsgemäße Wertsicherung fällt nicht darunter. -/
theorem frage_salzburg_mietzins_ohne_zustimmung :
    mehraufwandAusgeschlossenFestgestellt true true true = true ∧
      mehraufwandAusgeschlossenFestgestellt true false true = false := by
  decide

/-- **Frage:** Ich habe in Vorarlberg im Juni 2024 250 Kilowattstunden Strom verbraucht und gebe nichts davon weiter. Bekomme ich den Stromkostenzuschuss?
    **Antwort:** Ja, wenn Sie in Vorarlberg mit einem Lastprofil H0, HA oder HF Strom beziehen, die Stromkosten selbst zahlen und nichts weitergeben. Dann sind es für 250 Kilowattstunden 7,50 Euro (3 Cent je Kilowattstunde, § 4 Abs 2 Landes-Stromkostenzuschussgesetz Vorarlberg). Einen Rechtsanspruch gibt es nicht (§ 1 Abs 2). -/
theorem frage_vorarlberg_juni_2024 :
    zuschussCent 250000 = some 750 ∧
      voraussetzungen true (zeitraumWertung ⟨2024, 6, 1⟩ ⟨2024, 6, 30⟩) false .offen = .ja := by
  decide

/-- **Frage:** Ich habe in Vorarlberg im Mai 2025 Strom verbraucht. Bekomme ich dafür noch einen Stromkostenzuschuss?
    **Antwort:** Nein. Der Verbrauchszeitraum endete am 31. März 2025 (§ 4 Abs 1 Landes-Stromkostenzuschussgesetz Vorarlberg). -/
theorem frage_vorarlberg_mai_2025 :
    zeitraumWertung ⟨2025, 5, 1⟩ ⟨2025, 5, 31⟩ = .nein := by
  decide

/-- **Frage:** Gilt das Vorarlberger Landes-Stromkostenzuschussgesetz am 1. Jänner 2027 noch?
    **Antwort:** Nein. Das Gesetz tritt mit Ablauf des 31. Dezember 2026 außer Kraft (§ 8 Abs 3 Landes-Stromkostenzuschussgesetz Vorarlberg). Was danach an Auszahlung oder Rückerstattung noch geschieht, regelt es nicht; das ist offen. -/
theorem frage_vorarlberg_2027 :
    geltungAm ⟨2027, 1, 1⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.Sozialunterstuetzung2
