import AustrianLawLean.KatFG.Feuerwehr2024

/-!
# Fragen: Katastrophenfonds, Feuerwehr-Aufstockung ab 2024

Beispielfragen an `KatFG.Feuerwehr2024` (§ 5 Abs 2b KatFG 1996). Die Antworten gelten im Modell; die Lesart und das Offene (Rücklage) stehen im Dateikopf des Moduls. Die Summe ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KatFGFeuerwehr

open AustrianLawLean.KatFG.Feuerwehr2024

/-- **Frage:** Die Feuerschutzsteuer-Überweisungen und die Anteile nach § 3 Z 2 ergeben im Jahr 2024 zusammen 130 Millionen Euro. Muss der Katastrophenfonds die Feuerwehr-Mittel aufstocken, und wie viel?
    **Antwort:** Ja, nach § 5 Abs 2b KatFG um 10 Millionen Euro, weil die Summe die Grenze von 140 Millionen Euro unterschreitet. Ob die Rücklage diesen Betrag deckt, ist offen (Dateikopf, „Nicht modelliert“). -/
theorem frage_aufstockung_130 :
    erhoehung ⟨2024, 6, 1⟩ 9000000000 4000000000 = some 1000000000 := by decide

/-- **Frage:** Dieselben 130 Millionen Euro fallen in das Jahr 2023. Gibt es dann eine Aufstockung?
    **Antwort:** Nicht geregelt: Die Regel gilt „ab dem Jahr 2024“, und das Modell sagt für 2023 nichts (`none`). Ob für 2023 eine frühere Regel galt, ist nicht abgefragt. -/
theorem frage_2023_nicht_geregelt :
    erhoehung ⟨2023, 6, 1⟩ 9000000000 4000000000 = none := by decide

/-- **Frage:** Die Summe erreicht 140 Millionen Euro genau. Gibt es eine Aufstockung? Und einen Cent darunter?
    **Antwort:** Nein, bei genau 140 Millionen Euro gibt es keine Erhöhung (0 Euro), weil die Summe die Grenze nicht unterschreitet. Einen Cent darunter ist die Erhöhung genau ein Cent. -/
theorem frage_grenze_genau :
    erhoehung ⟨2024, 1, 1⟩ 14000000000 0 = some 0 ∧ erhoehung ⟨2024, 1, 1⟩ 13999999999 0 = some 1 := by
  decide

end AustrianLawLean.Fragen.KatFGFeuerwehr
