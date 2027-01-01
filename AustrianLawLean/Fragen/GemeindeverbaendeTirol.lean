import AustrianLawLean.TirBKHGVG.Organe

/-!
# Fragen: Gemeindeverbände der Tiroler Bezirkskrankenhäuser

Beispielfragen an das Modul `TirBKHGVG.Organe` (Fassung seit 29. Dezember 2023). Die Antworten gelten im Modell; Zahlen sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeverbaendeTirol

open AustrianLawLean.TirBKHGVG.Organe

/-- **Frage:** Ich bin Bürgermeister einer Tiroler Gemeinde ohne Bezirkskrankenhaus. Sitze ich im Gemeindeverbandsausschuss, wenn meine Gemeinde im zweiten, dritten und vierten Finanzjahr vor meiner Bestellung im Schnitt 20 Prozent der ungedeckten Kosten des Verbandes getragen hat?
    **Antwort:** Ja, wenn Ihre Gemeinde dort im Schnitt mindestens 20 Prozent getragen hat; dann gehört der Bürgermeister nach § 4 Abs 1 lit b des Bezirkskrankenhäuser-Gemeindeverbände-Gesetzes dem Ausschuss an. Liegt der Schnitt darunter, gilt diese Regel nicht; andere Gründe wie Obmann, Abteilung oder Ambulatorium oder eine Wahl nach lit d bleiben möglich. -/
theorem frage_bkh_buergermeister_ausschuss :
    buergermeisterImAusschuss false (zwanzigProzent 200 200 200) = true ∧
    buergermeisterImAusschuss false (zwanzigProzent 200 200 199) = false := by
  decide

/-- **Frage:** In Tirol sind wir sechs Mitglieder der Versammlung, fünf sind anwesend. Vier stimmen dafür, das Land soll die Anstaltsträgerschaft übernehmen, einer dagegen. Genügt das?
    **Antwort:** Nein. Für die Übertragung an das Land verlangt § 3 Abs 7 die Einstimmigkeit. Für gewöhnliche Beschlüsse reicht die Mehrheit der anwesenden Mitglieder, und die ist hier erreicht. -/
theorem frage_bkh_einstimmigkeit :
    mehrheitAnwesende 4 5 = true ∧ einstimmigAnwesende 4 5 = false := by
  decide

/-- **Frage:** In Tirol: für die Wahl von drei Mitgliedern des Ausschusses in einer Versammlung mit elf Mitgliedern reichen zwei Unterschriften unter dem Wahlvorschlag?
    **Antwort:** Nein. Ein Fünftel von elf Mitgliedern sind mehr als zwei, also braucht der Vorschlag mindestens drei Unterschriften von Mitgliedern. Das allein genügt nicht: Er muss sechs Namen
    enthalten, und alle Vorgeschlagenen müssen unterschreiben (§ 5 Abs 4). -/
theorem frage_bkh_wahlvorschlag :
    wahlvorschlagAnforderung 3 6 2 11 true = false ∧ wahlvorschlagAnforderung 3 6 3 11 true = true := by
  decide

/-- **Frage:** Gibt es in Tirol bei der Wahl des Obmannes nur einen Vorschlag, und erhält er sechs von zehn gültigen Stimmen: ist die Person gewählt?
    **Antwort:** Ja. Erhält der einzige Vorschlag die Mehrheit der gültig abgegebenen Stimmen, ist die Person gewählt (§ 7 Abs 5). Bei fünf von zehn wird die Wahl wiederholt, sofern keine neuen Wahlvorschläge auf Aufforderung des Vorsitzenden eingereicht
    werden; dieser zweite Fall ist hier nicht gerechnet. -/
theorem frage_bkh_obmann_wahl :
    einzelvorschlag 6 10 false = .gewaehlt ∧ einzelvorschlag 5 10 false = .wiederholen := by
  decide

end AustrianLawLean.Fragen.GemeindeverbaendeTirol
