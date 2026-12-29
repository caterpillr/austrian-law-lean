import AustrianLawLean.SbgHebV.Pruefintervalle
import AustrianLawLean.StmkHebAG.Pruefintervalle

/-!
# Fragen: Prüffristen von Aufzügen in Salzburg und der Steiermark

Beispielfragen an die Module `SbgHebV.Pruefintervalle` und `StmkHebAG.Pruefintervalle`. Die Antworten gelten im Modell
(Fassung am 30. Dezember 2026). Die Frist für die Erstprüfung in Salzburg (§ 8 Abs 2) hängt am Baujahr.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufzuegeSbgStmk

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgHebV.Pruefintervalle
open AustrianLawLean.StmkHebAG.Pruefintervalle

/-- **Frage:** Ich wohne in Salzburg, und in meinem Haus fährt ein Personenaufzug. Muss er jedes Jahr geprüft werden?
    **Antwort:** Ja. Die Salzburger Hebeanlagenverordnung verlangt eine regelmäßige Überprüfung mindestens einmal jährlich (§ 5 Abs 1).
    Bis drei Monate nach dem Stichtag bleibt die Überprüfung rechtzeitig (§ 5 Abs 3). -/
theorem frage_slbg_jaehrlich :
    rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja ∧ rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Salzburg ist mein Aufzug 1983 gebaut worden, und er wurde nie sicherheitstechnisch geprüft. Bis wann muss das geschehen?
    **Antwort:** Das ist offen. Die Verordnung verlangt die Prüfung innerhalb von zwei Jahren ab dem 20. Oktober 2016 (§ 8 Abs 2 und § 17 Abs 1),
    das ist Samstag, der 20. Oktober 2018. Ob die Frist auf Montag, den 22. Oktober 2018 verschoben wird, sagt der Text nicht. -/
theorem frage_slbg_erstpruefung :
    erstpruefungRechtzeitig 1983 false ⟨2018, 10, 20⟩ = .ja ∧ erstpruefungRechtzeitig 1983 false ⟨2018, 10, 21⟩ = .offen ∧
      erstpruefungRechtzeitig 1983 false ⟨2018, 10, 23⟩ = .nein := by
  decide +kernel

/-- **Frage:** Mein Aufzug in der Steiermark hängt nur an einem Tragmittel. Wie oft muss er überprüft werden?
    **Antwort:** Alle sechs Monate (§ 9 Abs 2 des Steiermärkischen Hebeanlagengesetzes 2015). Die jährliche Frist des § 9 Abs 1 gilt
    daneben; das Modell nimmt die kürzere, und das ist eine Lesart. -/
theorem frage_stmk_tragmittel :
    intervallMonate (.aufzug true) = some 6 ∧ intervallMonate (.aufzug false) = some 12 := by
  decide

/-- **Frage:** Mein Lastenaufzug in der Steiermark kann nicht betreten werden. Was passiert, wenn die Überprüfung zu spät kommt?
    **Antwort:** Das ist offen. Die Überprüfung ist alle zwei Jahre fällig (§ 9 Abs 3), die Verlängerung um drei Monate gilt aber nur für
    die Fristen der Absätze 1 und 2 (§ 9 Abs 4). Was dann gilt, sagt das Gesetz nicht. -/
theorem frage_stmk_gueter :
    rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = .ja ∧
      rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.AufzuegeSbgStmk
