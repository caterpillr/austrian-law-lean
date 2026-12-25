import AustrianLawLean.FLAG.Ueberbrueckung
import AustrianLawLean.FLAG.Studienzeit
import AustrianLawLean.FLAG.Ausschluss

/-!
# Fragen: Familienbeihilfe in Lücken, über 24 hinaus und bei Krankheit im Studium

Beispielfragen an `FLAG/Verlaengerung.lean`, `FLAG/Ueberbrueckung.lean`, `FLAG/Studienzeit.lean` und `FLAG/Ausschluss.lean`. Die
Antworten gelten im Modell, mit dem Stand vom 25. Dezember 2026 (siehe Dateikopf der Module); Wohnsitz, Haushalt und Einkommen sind
als erfüllt angenommen, eine COVID-19-Verlängerung kommt nicht in Betracht,
und es greift kein Ausschluss nach § 3 oder § 5 Abs 2 bis 4 FLAG. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienbeihilfeVerlaengerung

open AustrianLawLean.Grundlagen AustrianLawLean.FLAG.Kalender AustrianLawLean.FLAG.Verlaengerung

open FLAG.Ueberbrueckung in
/-- **Frage:** Unser Sohn hat am 15. Juni 2026 maturiert und weiß noch nicht, was er macht. Gibt es im Oktober noch Familienbeihilfe?
    **Antwort:** Ja. Nach Abschluss der Schulausbildung gibt es sie vier Monate lang, hier bis einschließlich Oktober 2026, ohne dass es
    auf eine weitere Ausbildung ankommt (§ 2 Abs 1 lit d FLAG). Ab November nur, wenn eine weitere Ausbildung zum frühestmöglichen
    Zeitpunkt beginnt. Annahmen: geboren am 15. März 2007, nicht erheblich behindert. -/
theorem frage_nach_der_matura :
    let l (s : Datum) : Lage := ⟨.amGeburtstag, ⟨2007, 3, 15⟩, s, false⟩
    litD (l ⟨2026, 10, 1⟩) false (some ⟨2026, 6, 15⟩) .keine = some .ja ∧
    litD (l ⟨2026, 11, 1⟩) false (some ⟨2026, 6, 15⟩) .keine = some .nein := by decide

open FLAG.Ueberbrueckung in
/-- **Frage:** Meine Tochter beendet den Zivildienst am 30. Juni. Bekomme ich für Juni Familienbeihilfe, wenn sie im Oktober studiert?
    **Antwort:** Nein, für Juni nicht: Endet der Dienst am letzten Tag des Monats, beginnt der Anspruch nach lit e erst im Juli; er
    läuft dann bis Oktober (so verstehen wir VwGH Ra 2023/16/0125). Endete der Dienst am 29. Juni, zählte auch der Juni. Annahmen:
    Studienbeginn am 1. Oktober 2026 zum frühestmöglichen Zeitpunkt, unter 24. -/
theorem frage_zivildienst_ende_juni :
    let l : Lage := ⟨.amGeburtstag, ⟨2004, 3, 15⟩, ⟨2026, 6, 30⟩, false⟩
    litE l ⟨2026, 6, 30⟩ (.begonnen ⟨2026, 10, 1⟩ .ja) = some .nein ∧
    litE l ⟨2026, 6, 29⟩ (.begonnen ⟨2026, 10, 1⟩ .ja) = some .ja := by decide

/-- **Frage:** Ich bin 24 geworden und habe Zivildienst geleistet. Wird die Familienbeihilfe für mein Studium verlängert?
    **Antwort:** Ja, längstens bis zum Monat des 25. Geburtstags, solange Sie studieren und in der vorgesehenen Studiendauer sind (§ 2 Abs 1 lit g
    FLAG). Dass Sie beim 24. Geburtstag schon studierten, verlangt das Gesetz nach VwGH Ra 2022/16/0044 nicht. Annahmen: geboren am
    15. März 2002, Zivildienst ab Oktober 2024, kein Freiwilligenjahr mit Familienbeihilfe samt Befreiung vom Zivildienst. -/
theorem frage_nach_zivildienst_ueber_24 :
    litG ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 1⟩, false⟩ ⟨some ⟨2024, 10, 1⟩, false, .ja, true, .ja, false, false⟩
      = some .ja := by decide

/-- **Frage:** Ich studiere Medizin, bin 24 und habe mit 19 angefangen. Gibt es noch Familienbeihilfe?
    **Antwort:** Ja, solange Sie studieren, bis zum Monat des 25. Geburtstags oder früher bis zum erstmöglichen Abschluss, wenn die gesetzliche Studiendauer
    des Studiums mindestens zehn Semester beträgt und nicht überschritten ist und Sie es spätestens in dem Kalenderjahr begonnen haben,
    in dem Sie 19 geworden sind (§ 2 Abs 1 lit j FLAG). Ein Bachelor mit sechs
    Semestern zählt nicht, ein anschließendes Masterstudium ist ein eigenes Studium. Annahmen: geboren am 15. März 2002, Studienbeginn
    2021, zwölf Semester. -/
theorem frage_medizin_mit_24 :
    let l : Lage := ⟨.amGeburtstag, ⟨2002, 3, 15⟩, ⟨2026, 11, 1⟩, false⟩
    litJ l ⟨2021, 12, false, ⟨2027, 9, 30⟩, .ja⟩ = some .ja ∧ litJ l ⟨2021, 6, false, ⟨2027, 9, 30⟩, .ja⟩ = some .nein ∧
    litJ l ⟨2022, 12, false, ⟨2027, 9, 30⟩, .ja⟩ = some .nein := by decide

open FLAG.Studienzeit in
/-- **Frage:** Ich war im Studienabschnitt drei Monate krank und brauche zwei Semester länger. Verliere ich die Familienbeihilfe?
    **Antwort:** Nein: Drei Monate Studienbehinderung während der gesetzlichen Studiendauer verlängern um ein Semester, dann bleibt ein
    Semester Überschreitung, und das ist zulässig (§ 2 Abs 1 lit b FLAG). Zwei Monate genügen nicht, und eine Krankheit nach Ablauf der
    Studiendauer zählt nicht (VwGH Ra 2023/16/0067). Annahmen: unter 24, keine anderen Verlängerungen; der Studiennachweis ist erbracht. -/
theorem frage_drei_monate_krank :
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨2, false, [3], [], false, 0, 0⟩ = some .ja ∧
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨2, false, [2], [], false, 0, 0⟩ = some .nein ∧
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨2, false, [], [3], false, 0, 0⟩ = some .nein := by decide

open FLAG.Studienzeit in
/-- **Frage:** Ich hatte zweimal zwei Monate eine schwere Krankheit. Zählen die vier Monate zusammen?
    **Antwort:** Offen: Das Gesetz sagt „von jeweils drei Monaten“ und nicht, ob getrennte Zeiten zusammenzählen. Deshalb lässt sich
    das nicht sicher beantworten. Annahmen: ein Semester zählt aus anderen Gründen nicht zur Studienzeit, und Sie sind drei Semester über der
    vorgesehenen Studiendauer. -/
theorem frage_zweimal_zwei_monate :
    inDerStudienzeit ⟨2026, 10, 1⟩ ⟨3, true, [2, 2], [], false, 0, 0⟩ = some .offen := by decide

open FLAG.Ausschluss in
/-- **Frage:** Wir leben mit unserem Kind seit 2025 in der Grundversorgung und haben bisher Familienbeihilfe bezogen. Gibt es sie noch
    für November 2026?
    **Antwort:** Nein. Seit 17. Oktober 2026 schließt die Grundversorgung die Familienbeihilfe aus (§ 2 Abs 10 FLAG); der bestehende
    Anspruch läuft noch bis Ende Oktober (§ 10 Abs 2 FLAG) und endet dann, außer das Kind ist erheblich behindert. Lebt im Haushalt auch ein anderes, erheblich behindertes Kind, ist es offen.
    Das ist der Wortlaut des österreichischen Gesetzes; ob Unionsrecht für Schutzberechtigte oder Vertriebene etwas anderes verlangt, ist nicht geprüft. -/
theorem frage_grundversorgung :
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, false, false, true⟩ = .ja ∧
    grundversorgungSchliesstAus ⟨2026, 10, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, false, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, true, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, false, true, true⟩ = .offen := by decide

open FLAG.Ausschluss in
/-- **Frage:** Unser 14-jähriges Kind lebt dauerhaft in einer Anstalt. Wir zahlen 150 Euro im Monat zum Unterhalt dazu. Gehört es noch zu unserem
    Haushalt?
    **Antwort:** Nein. Bei nicht nur vorübergehender Anstaltspflege wegen eines Leidens müssen Sie mindestens in Höhe der Familienbeihilfe für ein Kind dieses Alters zum Unterhalt beitragen, 2026 also 171,80 Euro (§ 2 Abs 5 lit c
    FLAG; wir rechnen ohne Geschwisterzuschlag); bei erheblicher Behinderung 361 Euro. -/
theorem frage_anstaltspflege_150_euro :
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 15000) = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 17180) = some .ja := by decide

end AustrianLawLean.Fragen.FamilienbeihilfeVerlaengerung
