import AustrianLawLean.PartG.MeldungFristen

/-!
# Fragen: Meldefristen der Parteien an den Rechnungshof

Beispielfragen an `PartG.MeldungFristen` (Vertiefung zu den Fristen des Parteiengesetzes 2012). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienMeldung

/-! ## Rechenschaftsbericht und Spendenmeldung -/

open Grundlagen PartG.Meldung PartG.MeldungFristen in
/-- **Frage:** Der Rechnungshof gewährt einer Partei für den Rechenschaftsbericht des Jahres 2026 eine Nachfrist. Kann er sie so lang machen, dass der Bericht erst im Jänner 2028 fällig wird?
    **Antwort:** Nein, das Gesetz erlaubt eine Nachfrist von „bis zu drei Monaten“ (§ 5 Abs 7 Satz 3 PartG), also höchstens bis 30. Dezember 2027; selbst eine längere Zusage ändert im Modell nichts (die Nachfrist wird bei drei Monaten gedeckelt), und das gilt für jede gewährte Dauer. Die Veröffentlichung erfolgt am 1. Jänner 2028 (§ 10 Abs 3 PartG). -/
theorem frage_nachfrist_bis_jaenner :
    (∀ m, (rechenschaftsberichtFristMitNachfrist 2026 m).le ⟨2027, 12, 30⟩ = true) ∧
    rechenschaftsberichtFristMitNachfrist 2026 3 = ⟨2027, 12, 30⟩ := by
  refine ⟨fun m => ?_, by decide⟩
  rw [frist_nachfrist_form]
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  exact Or.inr ⟨trivial, by omega⟩

open Grundlagen PartG.Meldung PartG.MeldungFristen in
/-- **Frage:** Eine Partei hat im Jahr 2028 (einem Schaltjahr) Einzelspenden über der Meldeschwelle erhalten. Muss sie diese dem Rechnungshof bis zum 28. Jänner 2029 melden, oder verschiebt das Schaltjahr die Frist?
    **Antwort:** Ja, bis 28. Jänner 2029, vier Wochen nach Ablauf des Kalenderjahres (§ 6 Abs 2 Satz 1 PartG, in der Fassung ab 1. Juli 2025). Der 28. Jänner ist in jedem Kalenderjahr ab 2000 der Stichtag; ob das Jahr ein Schaltjahr ist, ändert daran nichts. -/
theorem frage_spendenmeldung_schaltjahr :
    spendenmeldungFrist 2028 = ⟨2029, 1, 28⟩ :=
  spendenmeldungFrist_allgemein 2028 (by decide)

end AustrianLawLean.Fragen.ParteienMeldung
