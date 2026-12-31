import AustrianLawLean.StmkGPVG.Versammlung
import AustrianLawLean.StmkGPVG.Mitwirkung
import AustrianLawLean.StmkGPVG.Ausschuss
import AustrianLawLean.StmkGPVG.Freistellung
import AustrianLawLean.StmkGPVG.Wahlverfahren

/-!
# Fragen: Alltag der Personalvertretung in steirischen Gemeinden

Beispielfragen zum Gemeinde-Personalvertretungsgesetz 1994 (Steiermark): Versammlung, Mitwirkung, Ausschuss, Freistellung und Wahl.
Die Antworten gelten für die Fassung vom 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PersonalvertretungGemeindeBetrieb

open AustrianLawLean.StmkGPVG
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ihre Dienststelle in einer steirischen Gemeinde hat 100 Stimmberechtigte, und die Dienststellenversammlung ist zur Enthebung
    der Personalvertreter einberufen. Kann sie das Vertrauen entziehen, wenn nur 40 Personen kommen und alle dafür stimmen?
    **Antwort:** Nein. Nötig sind zwei Drittel der abgegebenen Stimmen und außerdem die Stimmen mindestens der Hälfte aller
    Stimmberechtigten, hier also 50. Das gilt auch in der neu einberufenen Versammlung (§ 8 Abs 7 und 8 des
    Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_enthebung :
    Versammlung.enthebungBeschlossen 40 40 40 100 .neuerlich = some false ∧
    Versammlung.enthebungBeschlossen 40 40 40 100 .zumBeginn = some false ∧
    Versammlung.enthebungBeschlossen 50 50 50 100 .zumBeginn = some true := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** Sie sind im Dienststellenausschuss einer steirischen Gemeinde ohne Zentralausschuss. Die Gemeinde hat dem Ausschuss am
    1. März 2027 eine Versetzung mitgeteilt, die nicht sofort getroffen werden muss. Kann der Ausschuss am 16. März 2027 noch
    wirksam Einspruch erheben?
    **Antwort:** Nein. Ein begründeter Einspruch ist innerhalb von zwei Wochen ab der Mitteilung zu erheben, hier bis 15. März. Nur ein
    rechtzeitiger, begründeter Einspruch muss dem Organ der Gemeinde vorgelegt werden, das entscheidet (§ 10 Abs 6 des
    Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_einspruch :
    Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .ja .nein = .nein ∧
    Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .ja .nein = .ja := by
  decide

/-- **Frage:** Ihre steirische Gemeinde muss wegen drohender Gefahr sofort die Diensteinteilung ändern. Muss sie vorher versuchen, sich mit
    der Personalvertretung zu einigen?
    **Antwort:** Nein. Bei Maßnahmen, die sofort getroffen werden müssen, gilt das Verfahren nicht. Die Personalvertretung ist aber
    unverzüglich zu verständigen (§ 10 Abs 8 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_sofort : Mitwirkung.einvernehmenVorher 4 .ja .ja = some .nein := by
  decide

/-- **Frage:** Sie sind in der Personalvertretung einer steirischen Gemeinde und vom 1. März bis 31. Mai 2027 in Karenzurlaub. Ruht Ihre
    Funktion in dieser Zeit?
    **Antwort:** Nicht sicher. Wegen Karenzurlaubs ruht die Funktion bei mehr als drei Monaten; das sind genau drei Monate. Das Gesetz
    lässt sie aber auch bei einem Urlaub von mehr als sechs Wochen ruhen und sagt nicht, ob das für die Karenz gilt. Klären Sie das vorher
    mit dem Ausschuss (§ 19 Abs 1 und 6 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_karenz : Ausschuss.ruhtBeiKarenzOderDienst ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ = .offen := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** Sie sind in der Personalvertretung einer steirischen Gemeinde, arbeiten fünf Tage pro Woche und haben in dieser
    Funktionsperiode noch keine Bildungsfreistellung genommen (auch nicht die Person, für die Sie nachgerückt sind). Haben Sie Anspruch auf
    15 Tage für eine geeignete Schulung?
    **Antwort:** Ja, bezahlt, bis zu drei Wochen. Weitere Tage bis insgesamt fünf Wochen kann der Dienstgeber nur in Ausnahmefällen und bei
    Interesse an einer besonderen Ausbildung gewähren. Teilen Sie die Freistellung mindestens vier Wochen vorher mit, für einen Beginn am
    28. Mai 2027 also bis 30. April (§ 39 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_bildung :
    Freistellung.bildungsfreistellung 5 0 15 .ja .nein = some (.tage 15 0 0 .nein) ∧
    Freistellung.bildungsfreistellung 5 0 16 .ja .ja = some (.tage 15 1 0 .ja) ∧
    Freistellung.mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 4, 30⟩ = .ja ∧
    Freistellung.mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 1⟩ = .nein := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** Das Ergebnis der Personalvertretungswahl in Ihrer steirischen Gemeinde wurde am 7. Juni 2027 kundgemacht. Ihre
    Wählergruppe hat sich beteiligt. Können Sie die Wahl am 22. Juni 2027 noch anfechten?
    **Antwort:** Nein. Die Anfechtung ist nur binnen zwei Wochen nach der Kundmachung möglich, hier bis 21. Juni. Außerdem muss eine
    wesentliche Vorschrift verletzt sein, und das muss das Ergebnis beeinflusst haben können. Endet die Frist an einem Wochenende, zählt der
    nächste Werktag (§§ 36 und 36a des Gemeinde-Personalvertretungsgesetzes 1994, § 33 Abs 2 des Allgemeinen
    Verwaltungsverfahrensgesetzes 1991). -/
theorem frage_stmk_gemeinde_anfechtung :
    Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ ⟨.ja, .ja, .ja⟩ = .nein ∧
    Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .ja⟩ = .ja ∧
    Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 5⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .ja⟩ = .ja ∧
    Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .nein⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungGemeindeBetrieb
