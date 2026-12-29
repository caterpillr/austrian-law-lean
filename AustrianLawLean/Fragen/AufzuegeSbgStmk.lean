import AustrianLawLean.SbgHebV.Pruefintervalle
import AustrianLawLean.StmkHebAG.Pruefintervalle

/-!
# Fragen: Prüffristen von Aufzügen in Salzburg und der Steiermark

Beispielfragen an die Module `SbgHebV.Pruefintervalle` und `StmkHebAG.Pruefintervalle`. Die Antworten gelten im Modell
(Fassung am 30. Dezember 2026). Die Frist für die Erstprüfung in Salzburg (§ 8 Abs 2) hängt am Baujahr und an einem Umbau.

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
    SbgHebV.Pruefintervalle.intervallMonate .jaehrlich = some 12 ∧
    rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja ∧ rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Salzburg ist mein Aufzug 1983 gebaut worden, er ist kein CE-Aufzug, er wurde nicht umgebaut und nie sicherheitstechnisch geprüft.
    Ist eine Prüfung heute noch rechtzeitig?
    **Antwort:** Nein. Die Frist war zwei Jahre ab dem 20. Oktober 2016 (§ 8 Abs 2 und § 17 Abs 1). Sie endete am Samstag, dem
    20. Oktober 2018; ob sie auf Montag, den 22. Oktober 2018 verschoben wird, sagt der Text nicht. Heute ist sie in jedem Fall
    verstrichen. -/
theorem frage_slbg_erstpruefung :
    erstpruefungRechtzeitig 1983 false true ⟨2026, 12, 29⟩ = .nein ∧ erstpruefungRechtzeitig 1983 false true ⟨2018, 10, 21⟩ = .offen := by
  decide +kernel

/-- **Frage:** Mein Aufzug in der Steiermark hängt nur an einem Tragmittel. Muss er alle sechs Monate überprüft werden?
    **Antwort:** Ja (§ 9 Abs 2 des Steiermärkischen Hebeanlagengesetzes 2015). Die jährliche Frist des § 9 Abs 1 gilt daneben;
    beide sagen „zumindest“, und die kürzere Frist erfüllt beide. -/
theorem frage_stmk_tragmittel :
    intervallMonate (.aufzug true) = some 6 ∧ intervallMonate (.aufzug false) = some 12 := by
  decide

/-- **Frage:** Mein Kleingüteraufzug in der Steiermark hatte den Stichtag 10. August 2026. Ist eine Überprüfung am 11. August 2026
    noch rechtzeitig?
    **Antwort:** Nein. Der Abstand beträgt drei Jahre (§ 9 Abs 3). Eine Verlängerung um drei Monate gibt es dafür nicht (§ 9 Abs 4
    nennt nur Abs 1 und 2), und zu spät ist die Überprüfung nach § 23 Abs 1 Z 6 strafbar. Das Modell setzt voraus, dass die Anlage
    als Kleingüteraufzug eingestuft ist. -/
theorem frage_stmk_gueter :
    intervallMonate (.gueterNichtBetretbar true) = some 36 ∧
      rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = .ja ∧
      rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.AufzuegeSbgStmk
