import AustrianLawLean.FLAG.Ueberbrueckung
import AustrianLawLean.FLAG.Studienzeit
import AustrianLawLean.FLAG.Ausschluss

/-!
# Fragen: Familienbeihilfe in Lücken, über 24 hinaus und bei Krankheit im Studium

Beispielfragen an `FLAG/Verlaengerung.lean`, `FLAG/Ueberbrueckung.lean`, `FLAG/Studienzeit.lean` und `FLAG/Ausschluss.lean`. Die
Antworten gelten im Modell, mit dem Stand vom 25. Dezember 2026 (siehe Dateikopf der Module); Wohnsitz, Haushalt und Einkommen sind
als erfüllt angenommen, das Kind ist keine Vollwaise, eine COVID-19-Verlängerung kommt nicht in Betracht,
und es greift kein Ausschluss nach § 3 oder § 5 Abs 2 bis 4 FLAG. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienbeihilfeVerlaengerung

open AustrianLawLean.Grundlagen AustrianLawLean.FLAG.Kalender AustrianLawLean.FLAG.Verlaengerung

open FLAG.Ueberbrueckung in
/-- **Frage:** Ihr Sohn ist 19, lebt bei Ihnen und hat am 15. Juni 2026 maturiert. Er weiß noch nicht, was er macht. Bekommen Sie
    im Oktober 2026 noch Familienbeihilfe?
    **Antwort:** Ja, denn nach der Schule gibt es sie noch vier Monate, hier bis einschließlich Oktober 2026. Ab November bekommen
    Sie sie nur, wenn er eine weitere Ausbildung so früh wie möglich beginnt. -/
theorem frage_nach_der_matura :
    let l (s : Datum) : Lage := ⟨.amGeburtstag, ⟨2007, 3, 15⟩, s, false⟩
    litD (l ⟨2026, 10, 1⟩) false (some ⟨2026, 6, 15⟩) .keine = some .ja ∧
    litD (l ⟨2026, 11, 1⟩) false (some ⟨2026, 6, 15⟩) .keine = some .nein ∧
    litD (l ⟨2026, 11, 1⟩) false (some ⟨2026, 6, 15⟩) (.begonnen ⟨2027, 10, 1⟩ .ja) = some .ja := by decide

open FLAG.Ueberbrueckung in
/-- **Frage:** Ihr Sohn ist 22, lebt bei Ihnen und beendet den Zivildienst am 30. Juni 2026. Am 1. Oktober 2026 beginnt er so früh
    wie möglich zu studieren. Bekommen Sie für Juni Familienbeihilfe?
    **Antwort:** Nein, für Juni nicht, weil der Dienst am letzten Tag des Monats endet. Sie bekommen die Beihilfe dann ab Juli bis
    Oktober. Endet der Dienst schon am 29. Juni, zählt auch der Juni. -/
theorem frage_zivildienst_ende_juni :
    let l (s : Datum) : Lage := ⟨.amGeburtstag, ⟨2004, 3, 15⟩, s, false⟩
    litE (l ⟨2026, 6, 30⟩) ⟨2026, 6, 30⟩ (.begonnen ⟨2026, 10, 1⟩ .ja) = some .nein ∧
    litE (l ⟨2026, 7, 1⟩) ⟨2026, 6, 30⟩ (.begonnen ⟨2026, 10, 1⟩ .ja) = some .ja ∧
    litE (l ⟨2026, 10, 1⟩) ⟨2026, 6, 30⟩ (.begonnen ⟨2026, 10, 1⟩ .ja) = some .ja ∧
    litE (l ⟨2026, 6, 30⟩) ⟨2026, 6, 29⟩ (.begonnen ⟨2026, 10, 1⟩ .ja) = some .ja := by decide

/-- **Frage:** Sie sind 24, haben vorher Zivildienst geleistet und kein Freiwilligenjahr gemacht. Sie studieren in der vorgesehenen
    Studiendauer. Wird die Familienbeihilfe für Ihr Studium verlängert?
    **Antwort:** Ja, weil Sie nach dem Zivildienst studieren und im Rahmen der Studiendauer sind. Das gilt längstens bis zum Monat
    Ihres 25. Geburtstags. Dass Sie schon beim 24. Geburtstag studiert haben, ist nicht nötig. -/
theorem frage_nach_zivildienst_ueber_24 :
    let f : Dienstfall := ⟨some ⟨2024, 10, 1⟩, false, .ja, true, .ja, false, false⟩
    litG ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 1⟩, false⟩ f = some .ja ∧
    litG ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2027, 4, 1⟩, false⟩ f = some .nein ∧
    litG ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 1⟩, false⟩ { f with inStudiendauer := .nein } = some .nein := by decide

/-- **Frage:** Sie sind 24 und studieren Medizin mit zwölf vorgeschriebenen Semestern. Begonnen haben Sie 2021, im Jahr Ihres 19.
    Geburtstags, und Sie sind noch in dieser Zeit. Gibt es noch Familienbeihilfe?
    **Antwort:** Ja, weil Sie früh genug begonnen haben und das Studium mindestens zehn Semester dauert. Sie bekommen die Beihilfe
    längstens bis zum Monat Ihres 25. Geburtstags oder bis zum ersten möglichen Abschluss. Ein Studium mit weniger als zehn
    Semestern zählt dafür nicht. -/
theorem frage_medizin_mit_24 :
    let l : Lage := ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 1⟩, false⟩
    litJ l ⟨2021, 12, false, ⟨2027, 9, 30⟩, .ja⟩ = some .ja ∧ litJ l ⟨2021, 9, false, ⟨2027, 9, 30⟩, .ja⟩ = some .nein ∧
    litJ l ⟨2022, 12, false, ⟨2027, 9, 30⟩, .ja⟩ = some .nein ∧ litJ l ⟨2021, 12, false, ⟨2026, 10, 31⟩, .ja⟩ = some .nein ∧
    litJ { l with stichtag := ⟨2027, 4, 1⟩ } ⟨2021, 12, false, ⟨2027, 9, 30⟩, .ja⟩ = some .nein := by decide

open FLAG.Studienzeit in
/-- **Frage:** Sie studieren mit 22 und waren während der vorgesehenen Studienzeit drei Monate durch Krankheit gehindert. Jetzt
    brauchen Sie zwei Semester länger, Ihren Studienerfolg haben Sie nachgewiesen. Verlieren Sie die Familienbeihilfe?
    **Antwort:** Nein, denn die drei Monate verlängern die Zeit um ein Semester, und ein weiteres Semester darüber ist erlaubt. Zwei
    Monate würden nicht reichen. Eine Krankheit erst nach Ablauf der Studiendauer zählt nicht. -/
theorem frage_drei_monate_krank :
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨2, false, [3], [], false, 0, 0⟩ = some .ja ∧
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨2, false, [2], [], false, 0, 0⟩ = some .nein ∧
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨2, false, [], [3], false, 0, 0⟩ = some .nein := by decide

open FLAG.Studienzeit in
/-- **Frage:** Sie waren zweimal je zwei Monate schwer krank und sind drei Semester über der vorgesehenen Studienzeit. Ein weiteres
    Semester zählt aus anderen Gründen nicht mit. Zählen Ihre vier Monate zusammen?
    **Antwort:** Offen, denn das Gesetz spricht „von jeweils drei Monaten“ und sagt nicht, ob getrennte Zeiten zusammenzählen. -/
theorem frage_zweimal_zwei_monate :
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨3, true, [2, 2], [], false, 0, 0⟩ = some .offen := by decide

open FLAG.Ausschluss in
/-- **Frage:** Sie leben mit Ihrem nicht behinderten Kind seit 2025 in der Grundversorgung und haben bisher Familienbeihilfe
    bekommen. Gibt es sie noch für November 2026?
    **Antwort:** Nein, seit 17. Oktober 2026 schließt die Grundversorgung die Beihilfe aus; sie läuft noch bis Ende Oktober. Ist Ihr
    Kind oder ein anderes Ihrer Kinder erheblich behindert, ist es offen. Ob das Unionsrecht für Schutzberechtigte oder Vertriebene
    anderes verlangt, ist nicht geprüft. -/
theorem frage_grundversorgung :
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, false, false, true⟩ = .ja ∧
    grundversorgungSchliesstAus ⟨2026, 10, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, false, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, true, false, true⟩ = .offen ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, false, true, true⟩ = .offen := by decide

open FLAG.Ausschluss in
/-- **Frage:** Ihr 14-jähriges Kind hat bei Ihnen gewohnt und lebt jetzt wegen eines Leidens dauerhaft in einer Anstalt. Sie zahlen
    150 Euro im Monat zum Unterhalt. Gehört es noch zu Ihrem Haushalt?
    **Antwort:** Nein, dafür müssten Sie 2026 mindestens 171,80 Euro beitragen, so viel wie die Familienbeihilfe für ein Kind dieses
    Alters. Das heißt noch nicht, dass Sie keine Familienbeihilfe bekommen. Tragen Sie die Unterhaltskosten überwiegend, können Sie
    sie bekommen, wenn niemand wegen eines gemeinsamen Haushalts mit dem Kind Anspruch hat. Hat das Kind steuerfreie Einkünfte,
    müssen Sie dafür ebenfalls mindestens 171,80 Euro zahlen. -/
theorem frage_anstaltspflege_150_euro :
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 15000) = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 17180) = some .ja ∧
    traegtUeberwiegend ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja 15000 = some .nein ∧
    traegtUeberwiegend ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja 17180 = some .ja := by decide

end AustrianLawLean.Fragen.FamilienbeihilfeVerlaengerung
