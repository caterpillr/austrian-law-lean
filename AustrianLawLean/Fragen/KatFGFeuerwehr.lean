import AustrianLawLean.KatFG.Feuerwehr2024

/-!
# Fragen: Katastrophenfonds, Feuerwehr-Aufstockung ab 2024

Beispielfragen an `KatFG.Feuerwehr2024` (§ 5 Abs 2b KatFG 1996). Die Antworten gelten im Modell; die Lesart und das Offene (Rücklage) stehen im Dateikopf des Moduls, ebenso die Grenzen der Fassung. Die Summe ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KatFGFeuerwehr

open AustrianLawLean.KatFG.Feuerwehr2024

/-- **Frage:** Sie rechnen für Österreich im Jahr 2024 mit 130 Millionen Euro aus Feuerschutzsteuer-Überweisungen und Anteilen. Um wie viel muss der Katastrophenfonds die Feuerwehrmittel aufstocken?
    **Antwort:** Um 10 Millionen Euro, weil die Summe in Österreich unter 140 Millionen Euro liegt. Ob die Rücklage dafür reicht, ist offen. -/
theorem frage_aufstockung_130 :
    erhoehung ⟨2024, 6, 1⟩ 9000000000 4000000000 = some 1000000000 := by decide

/-- **Frage:** Ihre 130 Millionen Euro fallen in Österreich in das Jahr 2023. Stockt der Katastrophenfonds die Feuerwehrmittel dann auf?
    **Antwort:** Offen. Die Grenze von 140 Millionen Euro gilt in Österreich erst ab 2024. Für 2023 galt eine frühere Grenze von 95 Millionen Euro. -/
theorem frage_2023_nicht_modelliert :
    erhoehung ⟨2023, 6, 1⟩ 9000000000 4000000000 = none := by decide

/-- **Frage:** Ihre Summe für Österreich beträgt im Jahr 2024 genau 140 Millionen Euro. Stockt der Katastrophenfonds die Feuerwehrmittel auf?
    **Antwort:** Nein. In Österreich stockt er nur auf, wenn die Summe unter 140 Millionen Euro liegt. -/
theorem frage_grenze_genau :
    erhoehung ⟨2024, 1, 1⟩ 14000000000 0 = some 0 ∧ erhoehung ⟨2024, 1, 1⟩ 13999999999 0 = some 1 := by
  decide

end AustrianLawLean.Fragen.KatFGFeuerwehr
