import AustrianLawLean.StmkZLG.Zusammenlegung

/-!
# Fragen: Zusammenlegung in der Steiermark (Zusammenlegungsgesetz 1982)

Beispielfragen an das Modul `StmkZLG.Zusammenlegung`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls); die
Fassungen sind die vom 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkZusammenlegung

open AustrianLawLean.StmkZLG.Zusammenlegung in
/-- **Frage:** Ihre Zusammenlegungsgemeinschaft in der Steiermark hat neun Mitglieder. Zur Vollversammlung kommen vier,
darunter der Obmann. Ist die Vollversammlung beschlussfähig?
    **Antwort:** Nein. Mindestens die Hälfte der Mitglieder muss anwesend sein, also fünf (§ 14 Abs 2). -/
theorem frage_stmk_beschlussfaehig_vier : beschlussfaehigJetzt ⟨2027, 1, 5⟩ 9 4 true false false = .nein := by
  decide

open AustrianLawLean.StmkZLG.Zusammenlegung in
/-- **Frage:** In der Steiermark stimmen in der Vollversammlung Ihrer Zusammenlegungsgemeinschaft drei Mitglieder dafür, zwei dagegen und eines enthält sich, der Obmann
stimmt mit. Ist der Antrag angenommen?
    **Antwort:** Nein. Eine Stimmenthaltung gilt als Ablehnung (§ 14 Abs 3); die Ja-Stimmen müssen die Nein-Stimmen und die
    Enthaltungen übersteigen. Ob das die einzige Lesart ist, steht im Modul. -/
theorem frage_stmk_enthaltung_abgelehnt : beschlussAngenommen ⟨2027, 1, 5⟩ 3 2 1 = .nein := by
  decide

open AustrianLawLean.StmkZLG.Zusammenlegung in
/-- **Frage:** In der Steiermark ist Ihr Anspruch auf Abfindung nach der Berechnung (ohne Abzug für gemeinsame Anlagen) 10 000 wert, Ihre Grundabfindung 10 500. Ist der
Unterschied zulässig?
    **Antwort:** Ja. Der Unterschied darf fünf vom Hundert des Anspruchs nicht übersteigen, hier sind es genau fünf
    vom Hundert (§ 27 Abs 7). Bei 10 501 wäre er nicht zulässig. -/
theorem frage_stmk_abfindung_fuenf_prozent :
    fuenfVonHundert ⟨2027, 1, 5⟩ 10000 10000 10500 = .ja := by
  decide

open AustrianLawLean.StmkZLG.Zusammenlegung in
/-- **Frage:** In der Steiermark wurde Ihr Grundstück am 15. März 2027 übernommen. Am 16. Mai 2027 wollen Sie vom früheren Eigentümer einen
Wertausgleich verlangen. Ihr Grundstück hat dadurch dauernd an Wert verloren. Ist das noch rechtzeitig?
    **Antwort:** Ja. Die Frist von zwei Monaten endet am 15. Mai 2027, einem Samstag, und verschiebt sich auf Dienstag, den
    18. Mai, weil der Montag ein Feiertag ist (§ 37 Abs 1). Gibt es eine Neubewertung, entfällt der Ausgleich. -/
theorem frage_stmk_wertausgleich_samstag :
    wertausgleichBegehrbar ⟨2027, 3, 15⟩ ⟨2027, 5, 16⟩ true false = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.StmkZusammenlegung
