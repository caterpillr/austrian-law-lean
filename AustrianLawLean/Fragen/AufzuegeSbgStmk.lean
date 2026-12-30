import AustrianLawLean.SbgHebV.Pruefintervalle
import AustrianLawLean.StmkHebAG.Pruefintervalle

/-!
# Fragen: Prüffristen von Aufzügen in Salzburg und der Steiermark

Beispielfragen an die Module `SbgHebV.Pruefintervalle` und `StmkHebAG.Pruefintervalle`. Die Antworten gelten für die Fassungen
am 30. Dezember 2026. Die Frist für die Erstprüfung in Salzburg (§ 8 Abs 2) hängt am Baujahr und an einem Umbau.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufzuegeSbgStmk

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgHebV.Pruefintervalle
open AustrianLawLean.StmkHebAG.Pruefintervalle

/-- **Frage:** Sie wohnen in Salzburg, und in Ihrem Haus fährt ein Personenaufzug. Muss er jedes Jahr geprüft werden?
    **Antwort:** Ja. Die Salzburger Hebeanlagenverordnung verlangt eine regelmäßige Überprüfung mindestens einmal jährlich (§ 5 Abs 1).
    Bis drei Monate nach dem Stichtag bleibt die Überprüfung rechtzeitig (§ 5 Abs 3). Vereinbaren Sie den Termin vor dem Stichtag. -/
theorem frage_slbg_jaehrlich :
    SbgHebV.Pruefintervalle.intervallMonate .jaehrlich = some 12 ∧
    SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja ∧
    SbgHebV.Pruefintervalle.rechtzeitig .jaehrlich ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihr Aufzug in Salzburg wurde 1983 gebaut, ist kein CE-Aufzug, wurde nie umgebaut und nie sicherheitstechnisch geprüft.
    Ist eine Prüfung heute noch rechtzeitig?
    **Antwort:** Nein. Die Frist war zwei Jahre ab dem 20. Oktober 2016 (§ 8 Abs 2 und § 17 Abs 1) und ist in jedem Fall verstrichen.
    Betrauen Sie sofort eine Prüfstelle, denn sonst hat die Inspektionsstelle nach einer Nachfrist die Behörde zu befassen (§ 10 Abs 2). -/
theorem frage_slbg_erstpruefung :
    SbgHebV.Pruefintervalle.erstpruefungRechtzeitig 1983 false true ⟨2026, 12, 29⟩ = .nein ∧
    SbgHebV.Pruefintervalle.erstpruefungRechtzeitig 1983 false true ⟨2018, 10, 21⟩ = .offen := by
  decide +kernel

/-- **Frage:** Sie haben in Salzburg den Prüfbericht zur sicherheitstechnischen Prüfung Ihres Aufzugs bekommen. Bis wann müssen Sie die
    Abhilfemaßnahmen planen?
    **Antwort:** Spätestens sechs Monate nach Aushändigung des Prüfberichts, bei einem kürzeren Zeitrahmen im Bericht schon früher (§ 10
    Abs 1 Z 3 der Salzburger Hebeanlagenverordnung). Informieren Sie dabei die Inspektionsstelle nachweislich. -/
theorem frage_slbg_abhilfe :
    SbgHebV.Pruefintervalle.planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2026, 9, 2⟩ = .ja ∧
    SbgHebV.Pruefintervalle.planungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 1, 4⟩ ⟨2026, 9, 3⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ihr Aufzug in der Steiermark hängt nur an einem Tragmittel. Muss er alle sechs Monate überprüft werden?
    **Antwort:** Ja (§ 9 Abs 2 des Steiermärkischen Hebeanlagengesetzes 2015). Die jährliche Frist des § 9 Abs 1 gilt daneben;
    beide sagen „zumindest“, und die kürzere Frist erfüllt beide. -/
theorem frage_stmk_tragmittel :
    StmkHebAG.Pruefintervalle.intervallMonate (.aufzug true) = some 6 ∧
    StmkHebAG.Pruefintervalle.intervallMonate (.aufzug false) = some 12 := by
  decide

/-- **Frage:** Ihr Kleingüteraufzug in der Steiermark hatte den Stichtag 10. August 2026. Ist eine Überprüfung am 11. August 2026
    noch rechtzeitig?
    **Antwort:** Nein. Der Abstand beträgt drei Jahre (§ 9 Abs 3 des Steiermärkischen Hebeanlagengesetzes 2015). Eine Verlängerung um
    drei Monate gibt es dafür nicht (§ 9 Abs 4), und zu spät ist die Überprüfung strafbar (§ 23 Abs 1 Z 6). Lassen Sie die Überprüfung
    rasch nachholen. -/
theorem frage_stmk_gueter :
    StmkHebAG.Pruefintervalle.intervallMonate (.gueterNichtBetretbar true) = some 36 ∧
      StmkHebAG.Pruefintervalle.rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = .ja ∧
      StmkHebAG.Pruefintervalle.rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Sicherheitsprüfung Ihres Aufzugs in der Steiermark ergab die Risikostufe „hoch“. Bis wann müssen Sie nachrüsten?
    **Antwort:** Spätestens fünf Jahre nach der Sicherheitsprüfung (§ 20 Abs 5 des Steiermärkischen Hebeanlagengesetzes 2015). Bei
    Stufe „mittel“ sind es sieben Jahre; bei „niedrig“ nennt das Gesetz keinen Tag. Sie selbst sind dafür verantwortlich (§ 20 Abs 6). -/
theorem frage_stmk_nachruestung :
    StmkHebAG.Pruefintervalle.nachruestungRechtzeitig .hoch ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
    StmkHebAG.Pruefintervalle.nachruestungRechtzeitig .hoch ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = .nein ∧
    StmkHebAG.Pruefintervalle.nachruestungRechtzeitig .mittel ⟨2021, 3, 2⟩ ⟨2028, 3, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.AufzuegeSbgStmk
