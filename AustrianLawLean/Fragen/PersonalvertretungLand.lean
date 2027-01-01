import AustrianLawLean.StmkLPVG.Freistellung

/-!
# Fragen: Personalvertretung der Landesbediensteten (Steiermark)

Beispielfragen an das Modul `StmkLPVG.Freistellung` (§ 22 Abs 3 bis 5 des Steiermärkischen Landespersonalvertretungsgesetzes 1999).
Stand 1. Jänner 2027. Die Zahl der Bediensteten und die Mandate je Fraktion stehen in der Frage.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PersonalvertretungLand

open AustrianLawLean.StmkLPVG.Freistellung AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Müssen in der Steiermark bei einer Landesverwaltung mit 5 001 Bediensteten auf Antrag der Landespersonalvertretung vier Mitglieder zur Gänze vom Dienst freigestellt werden?
    **Antwort:** Ja. Bis 5 000 Bedienstete sind es drei, und für jede weitere angefangene Tausenderzahl kommt ein Mitglied hinzu (§ 22 Abs 3 LPVG 1999). -/
theorem frage_stmklpvg_vier_ab_5001 : landesFreigestellt 5001 = 4 := by
  decide

/-- **Frage:** Werden in der Steiermark Mitglieder der Landespersonalvertretung auch ohne Antrag zur Gänze vom Dienst freigestellt?
    **Antwort:** Nein. Das Gesetz stellt nur auf Antrag der Landespersonalvertretung frei (§ 22 Abs 3 LPVG 1999). -/
theorem frage_stmklpvg_ohne_antrag :
    freistellungen ⟨2027, 1, 1⟩ 5000 .nein [10, 5] = some [0, 0] := by
  decide

/-- **Frage:** Ist in der Steiermark bei zwei Fraktionen mit je 8 Mandaten und 5 000 Bediensteten die Verteilung der dritten Freistellung entschieden?
    **Antwort:** Nein, das steht erst nach dem Los fest. Bei Gleichstand zieht es das an Jahren jüngste anwesende Mitglied (§ 22 Abs 5 Z 3 LPVG 1999). -/
theorem frage_stmklpvg_gleichstand_offen :
    freistellungen ⟨2027, 1, 1⟩ 5000 .ja [8, 8] = none := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungLand
