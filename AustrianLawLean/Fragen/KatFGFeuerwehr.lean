import AustrianLawLean.KatFG.Feuerwehr2024

/-!
# Fragen: Katastrophenfonds, Feuerwehr-Aufstockung ab 2024

Beispielfragen an `KatFG.Feuerwehr2024` (§ 5 Abs 2b KatFG 1996). Die Antworten gelten im Modell; die Lesarten stehen im Dateikopf des Moduls. Die Summe ist eine Eingabe, das Modell rechnet sie nicht aus den Aufkommen nach.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KatFGFeuerwehr

open AustrianLawLean.KatFG.Feuerwehr2024

/-- **Frage:** Die Feuerschutzsteuer-Überweisungen und die Anteile nach § 3 Z 2 ergeben im Jahr 2024 zusammen 130 Millionen Euro. Muss der Katastrophenfonds die Feuerwehr-Mittel aufstocken, und wie viel?
    **Antwort:** Ja, nach § 5 Abs 2b KatFG um 10 Millionen Euro, weil die Summe die Grenze von 140 Millionen Euro unterschreitet. Ob der Betrag aus der Rücklage bezahlt werden kann, hängt von der Rücklage ab (Lesart 2): Mit einer Rücklage von 5 Millionen Euro bleibt die Erhöhung bei 5 Millionen Euro. -/
theorem frage_aufstockung_130 :
    erhoehung ⟨2024, 6, 1⟩ 9000000000 4000000000 = 1000000000 ∧
    erhoehungAusRuecklage ⟨2024, 6, 1⟩ 9000000000 4000000000 500000000 = 500000000 := by decide

/-- **Frage:** Dieselben 130 Millionen Euro fallen in das Jahr 2023. Gibt es dann eine Aufstockung?
    **Antwort:** Nein, die Regel gilt „ab dem Jahr 2024“; für 2023 sagt der Wortlaut nichts von einer Erhöhung, das Modell gibt 0 aus. Ob für frühere Jahre eine andere Regel galt, ist nicht geprüft („Nicht modelliert“). -/
theorem frage_2023_keine_aufstockung :
    erhoehung ⟨2023, 6, 1⟩ 9000000000 4000000000 = 0 := by decide

/-- **Frage:** Die Summe erreicht 140 Millionen Euro genau. Gibt es eine Aufstockung? Und einen Cent darunter?
    **Antwort:** Nein, bei genau 140 Millionen Euro gibt es 0 Euro, weil die Summe die Grenze nicht unterschreitet. Einen Cent darunter ist die Erhöhung genau ein Cent. -/
theorem frage_grenze_genau :
    erhoehung ⟨2024, 1, 1⟩ 14000000000 0 = 0 ∧ erhoehung ⟨2024, 1, 1⟩ 13999999999 0 = 1 := by decide

end AustrianLawLean.Fragen.KatFGFeuerwehr
