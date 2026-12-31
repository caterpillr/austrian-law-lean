import AustrianLawLean.StmkGPVG.Versammlung
import AustrianLawLean.StmkGPVG.Mitwirkung
import AustrianLawLean.StmkGPVG.Ausschuss
import AustrianLawLean.StmkGPVG.Freistellung
import AustrianLawLean.StmkGPVG.Wahlverfahren

/-!
# Fragen: Alltag der Personalvertretung in steirischen Gemeinden

Beispielfragen zum Gemeinde-Personalvertretungsgesetz 1994 (Steiermark): Versammlung, Umlage, Mitwirkung, Ausschuss, Freistellung und Wahl.
Die Antworten gelten für die Fassung vom 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PersonalvertretungGemeindeBetrieb

open AustrianLawLean.StmkGPVG
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie arbeiten in einer steirischen Gemeinde und verdienen 3.000 Euro im Monat. Werden Ihnen für die Personalvertretung 6 Euro
im Monat abgezogen, solange die Umlage nicht angehoben wurde?
**Antwort:** Ja. Die Umlage beträgt monatlich 0,2 Prozent des Monatsgehalts, also 6 Euro. Wurde sie auf 0,5 Prozent angehoben, sind es 15 Euro
(§ 45 Abs 1 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_umlage :
    Versammlung.umlageCent 300000 false = some 600 ∧ Versammlung.umlageCent 300000 true = some 1500 := by
  decide

/-- **Frage:** Ihre Dienststelle in einer steirischen Gemeinde hat 100 Stimmberechtigte. Kann die Dienststellenversammlung den
Personalvertretern das Vertrauen entziehen, wenn nur 40 Personen kommen und alle dafür stimmen?
**Antwort:** Nein. Für die Enthebung braucht es zwei Drittel der abgegebenen Stimmen und außerdem die Stimmen mindestens der Hälfte aller
Stimmberechtigten, hier also 50. Das gilt auch in der neu einberufenen zweiten Versammlung (§ 8 Abs 7 und 8 des
Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_enthebung :
    Versammlung.enthebungBeschlossen 40 40 40 100 .neuerlich = some false := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** Ihre steirische Gemeinde will Sie versetzen und hat das dem Dienststellenausschuss am 1. März 2027 mitgeteilt. Kann der
Ausschuss am 16. März 2027 noch wirksam Einspruch erheben? (Einen Zentralausschuss gibt es in Ihrer Gemeinde nicht.)
**Antwort:** Nein. Ein begründeter Einspruch ist innerhalb von zwei Wochen zu erheben, gerechnet ab der Mitteilung also bis 15. März. Ein
rechtzeitiger Einspruch muss dem Organ der Gemeinde vorgelegt werden, das entscheidet (§ 10 Abs 6 des Gemeinde-Personalvertretungsgesetzes
1994). -/
theorem frage_stmk_gemeinde_einspruch : Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .ja .nein = .nein := by
  decide

/-- **Frage:** Ihre steirische Gemeinde muss wegen drohender Gefahr sofort die Diensteinteilung ändern. Muss sie vorher versuchen, sich mit
der Personalvertretung zu einigen?
**Antwort:** Nein. Bei Maßnahmen, die sofort getroffen werden müssen, gilt das Verfahren nicht. Die Personalvertretung ist aber unverzüglich
zu verständigen (§ 10 Abs 8 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_sofort : Mitwirkung.einvernehmenVorher 4 .ja .ja = some .nein := by
  decide

/-- **Frage:** Sie sind Personalvertreterin in einer steirischen Gemeinde und vom 1. März bis 31. Mai 2027 in Karenzurlaub. Ruht Ihre
Funktion in dieser Zeit?
**Antwort:** Das ist offen. Wegen Karenzurlaubs ruht die Funktion bei mehr als drei Monaten, und das sind genau drei Monate. Das Gesetz lässt
sie aber auch bei einem Urlaub von mehr als sechs Wochen ruhen, ohne zu sagen, ob das für die Karenz gilt (§ 19 Abs 1 und 6 des
Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_karenz : Ausschuss.ruhtBeiKarenzOderDienst ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ = .offen := by
  decide

/-- **Frage:** Sie wurden in einer steirischen Gemeinde zur Personalvertretung gewählt und arbeiten fünf Tage pro Woche. Haben Sie in einer
Funktionsperiode Anspruch auf 15 Tage Bildungsfreistellung für eine geeignete Schulung?
**Antwort:** Ja. Der Anspruch reicht bis zu drei Wochen, bezahlt und mindestens vier Wochen vorher anzukündigen. Bis zu fünf Wochen kann der
Dienstgeber nur in Ausnahmefällen und bei Interesse an einer besonderen Ausbildung gewähren (§ 39 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_bildung : Freistellung.bildungsfreistellung 5 0 15 .ja .nein = some .anspruch := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** Das Ergebnis der Personalvertretungswahl in Ihrer steirischen Gemeinde wurde am 7. Juni 2027 kundgemacht. Kann eine
Wählergruppe die Wahl am 22. Juni 2027 noch anfechten?
**Antwort:** Nein. Die Anfechtung ist nur binnen zwei Wochen nach der Kundmachung möglich, hier bis 21. Juni. Nötig ist außerdem eine
wesentliche Verletzung, die das Ergebnis beeinflussen könnte (§ 36 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_anfechtung :
    Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ ⟨.ja, .ja, .ja⟩ = .nein := by
  decide

/-- **Frage:** Eine steirische Gemeinde hat 701 Bedienstete. Müssen auf Antrag der Personalvertretung zwei Personalvertreter vom Dienst
freigestellt werden?
**Antwort:** Ja. Bei mehr als 700 Bediensteten sind es zwei, bei mehr als 150 einer und bei mehr als 3.000 drei. Die Freigestellten bekommen
ihr Gehalt weiter (§ 38 Abs 4 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_gemeinde_dienstfrei : Freistellung.dienstfreiGestellt 701 = 2 := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungGemeindeBetrieb
