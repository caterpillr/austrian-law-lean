import AustrianLawLean.StmkLSRG.Landessanitaetsrat

/-!
# Fragen: Landessanitätsrat (Steiermark)

Beispielfragen an `StmkLSRG/Landessanitaetsrat.lean` (Steiermärkisches Landessanitätsratsgesetz, Gesetzesnummer 20001466 im RIS).
Wo der Text schweigt oder eine Lesart nötig ist, steht das in der Antwort.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandessanitaetsratSteiermark

open AustrianLawLean.StmkLSRG.Landessanitaetsrat
open AustrianLawLean.Grundlagen

/-! ## Steiermark: Landessanitätsrat -/

/-- **Frage:** In der Steiermark sind bei einer Sitzung des Landessanitätsrates sechs der elf Mitglieder anwesend, aber weder die Vorsitzende noch ihre Stellvertretung. Ist der Rat beschlussfähig?
    **Antwort:** Nein. Die Hälfte der Mitglieder muss anwesend sein, und darunter müssen die Vorsitzende oder ihre Stellvertretung sein (§ 7 Abs 1 Steiermärkisches Landessanitätsratsgesetz). Mit Vorsitz wären sechs genug. -/
theorem frage_stmk_beschlussfaehig :
    beschlussfaehig 6 false = false ∧ beschlussfaehig 6 true = true := by
  decide

/-- **Frage:** Bei einer Sitzung des steirischen Landessanitätsrates sind acht Mitglieder anwesend, die Vorsitzende darunter. Vier stimmen dafür, darunter die Vorsitzende, die zuletzt stimmt, und vier dagegen. Ist der Antrag angenommen?
    **Antwort:** Ja. Bei Gleichstand gibt die Stimme der Vorsitzenden den Ausschlag (§ 7 Abs 2 und 3 Steiermärkisches Landessanitätsratsgesetz). Ein Antrag braucht sonst die Mehrheit der Anwesenden. -/
theorem frage_stmk_beschluss_gleichstand :
    beschlossen true 8 4 true = some true ∧ beschlossen true 8 4 false = some false := by
  decide

/-- **Frage:** Kann der Landessanitätsrat in der Steiermark einen Beschluss im Umlaufweg fassen, wenn zehn von elf Mitgliedern ihre Stimme abgegeben haben?
    **Antwort:** Nein. Ein Umlaufbeschluss kommt nur zustande, wenn alle Mitglieder ihre Stimme abgegeben haben (§ 7 Abs 5 Steiermärkisches Landessanitätsratsgesetz). -/
theorem frage_stmk_umlauf :
    umlaufBeschlossen true 10 10 true = some false ∧ umlaufBeschlossen true 11 10 true = some true := by
  decide

/-- **Frage:** In der Steiermark ist die Gesetzgebungsperiode des Landtages am 30. Juni 2026 zu Ende. Wie lange bleibt ein bestelltes Mitglied des Landessanitätsrates ohne Neubestellung im Amt, und wie lange, wenn die neuen Mitglieder am 1. Oktober 2026 bestellt sind?
    **Antwort:** Ohne Neubestellung bis zum 30. Dezember 2026, also höchstens sechs Monate; ab dem 31. Dezember nicht mehr. Sind die Nachfolger am 1. Oktober 2026 bestellt, endet die Funktion schon mit ihrer Bestellung an diesem Tag (§ 3 Abs 1 Satz 3 Steiermärkisches Landessanitätsratsgesetz). -/
theorem frage_stmk_weiterausueben :
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 30 } false = some true ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 31 } false = some false ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 10, tag := 1 } true = some false := by
  decide

end AustrianLawLean.Fragen.LandessanitaetsratSteiermark
