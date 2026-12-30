import AustrianLawLean.StmkLSRG.Landessanitaetsrat

/-!
# Fragen: Landessanitätsrat (Steiermark)

Beispielfragen an `StmkLSRG/Landessanitaetsrat.lean` (Steiermärkisches Landessanitätsratsgesetz, LGBl. Nr. 20001466 im RIS).
Wo der Text schweigt oder eine Lesart nötig ist, steht das in der Antwort.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandessanitaetsratSteiermark

open AustrianLawLean.StmkLSRG.Landessanitaetsrat

/-! ## Steiermark: Landessanitätsrat -/

/-- **Frage:** In der Steiermark sind bei einer Sitzung des Landessanitätsrates sechs Mitglieder anwesend, aber weder die Vorsitzende noch ihre Stellvertretung. Ist der Rat beschlussfähig?
    **Antwort:** Nein. Die Hälfte der Mitglieder muss anwesend sein, und darunter müssen die Vorsitzende oder ihre Stellvertretung sein (§ 7 Abs 1 Steiermärkisches Landessanitätsratsgesetz). Mit Vorsitz wären sechs genug. -/
theorem frage_stmk_beschlussfaehig :
    beschlussfaehig 6 false = false ∧ beschlussfaehig 6 true = true := by
  decide

/-- **Frage:** In der Steiermark stimmen bei einer Sitzung mit acht Anwesenden vier Mitglieder dafür und vier dagegen. Die Vorsitzende stimmt dafür. Ist der Antrag angenommen?
    **Antwort:** Ja. Bei Gleichstand gibt die Stimme der Vorsitzenden den Ausschlag (§ 7 Abs 2 und 3 Steiermärkisches Landessanitätsratsgesetz). Die Vorsitzende zählt dabei zu den Anwesenden; das ist eine Lesart des Gesetzes. -/
theorem frage_stmk_beschluss_gleichstand :
    beschlossen 8 4 true = true ∧ beschlossen 8 4 false = false := by
  decide

/-- **Frage:** Kann der Landessanitätsrat in der Steiermark einen Beschluss im Umlaufweg fassen, wenn zehn von elf Mitgliedern ihre Stimme abgegeben haben?
    **Antwort:** Nein. Ein Umlaufbeschluss kommt nur zustande, wenn alle Mitglieder ihre Stimme abgegeben haben (§ 7 Abs 5 Steiermärkisches Landessanitätsratsgesetz). -/
theorem frage_stmk_umlauf :
    umlaufBeschlossen 10 10 true = false ∧ umlaufBeschlossen 11 10 true = true := by
  decide

/-- **Frage:** In der Steiermark ist die Gesetzgebungsperiode des Landtages zu Ende. Wie lange bleibt ein Mitglied des Landessanitätsrates im Amt, wenn am letzten Tag der Gesetzgebungsperiode, dem 30. Juni 2026, noch niemand Neues bestellt ist? (Ein Beispieldatum.)
    **Antwort:** Die bisherigen Mitglieder bleiben höchstens sechs Monate im Amt, bis die neuen bestellt sind (§ 3 Abs 1 Steiermärkisches Landessanitätsratsgesetz). Nach sechs Monaten endet die Weiterausübung, auch wenn niemand bestellt ist. -/
theorem frage_stmk_weiterausueben :
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 30 } = some true ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 31 } = some false := by
  decide

end AustrianLawLean.Fragen.LandessanitaetsratSteiermark
