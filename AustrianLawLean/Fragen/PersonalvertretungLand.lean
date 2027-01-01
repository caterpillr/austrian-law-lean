import AustrianLawLean.StmkLPVG.Freistellung

/-!
# Fragen: Personalvertretung der Landesbediensteten (Steiermark)

Beispielfragen an das Modul `StmkLPVG.Freistellung` (§ 22 Abs 3 bis 5 des Steiermärkischen Landespersonalvertretungsgesetzes 1999).
Die Antworten gelten im Modell, Stand 1. Jänner 2027; Zahl der Bediensteten und Mandate sind Eingaben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PersonalvertretungLand

open AustrianLawLean.StmkLPVG.Freistellung AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Müssen in der Steiermark bei einer Landesverwaltung mit 5 001 Bediensteten auf Antrag der Landespersonalvertretung vier Mitglieder zur Gänze vom Dienst freigestellt werden?
    **Antwort:** Ja. Bis 5 000 Bedienstete sind es drei, und für jede weitere angefangene Tausenderzahl kommt ein Mitglied hinzu (§ 22 Abs 3). Die Stufe ist eine Lesart des Wortlauts, siehe Kopf des Moduls. -/
theorem frage_stmklpvg_vier_ab_5001 : landesFreigestellt 5001 = 4 := by
  decide

/-- **Frage:** Bekommt in der Steiermark bei 5 000 Bediensteten und einem Antrag die Fraktion mit 20 Mandaten zwei der drei Freistellungen, die mit 10 Mandaten eine?
    **Antwort:** Ja. Beide Fraktionen bekommen nach § 22 Abs 4 zunächst eine Freistellung; die dritte geht nach dem d'Hondtschen Verfahren des § 22 Abs 5 an die größere Fraktion. -/
theorem frage_stmklpvg_zwei_drei :
    freistellungen ⟨2027, 1, 1⟩ 5000 .ja [20, 10] = some [2, 1] := by
  decide

/-- **Frage:** Ist in der Steiermark bei zwei Fraktionen mit je 12 Mandaten und 5 000 Bediensteten die Verteilung der dritten Freistellung entschieden?
    **Antwort:** Das ist offen. Bei Gleichstand entscheidet das Los des an Jahren jüngsten anwesenden Mitglieds (§ 22 Abs 5 Z 3); das Modul rechnet das Los nicht nach und gibt `none` zurück. -/
theorem frage_stmklpvg_gleichstand_offen :
    freistellungen ⟨2027, 1, 1⟩ 5000 .ja [12, 12] = none := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungLand
