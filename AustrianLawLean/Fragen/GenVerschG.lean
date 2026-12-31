import AustrianLawLean.GenVerschG.Beschluss
import AustrianLawLean.GenVerschG.Austritt

/-!
# Fragen: Verschmelzung von Genossenschaften in Österreich

Beispielfragen an die Module `GenVerschG.Beschluss` und `GenVerschG.Austritt`. Die Antworten gelten im Modell (Fassung am 30. Dezember 2026;
Tatsachen wie Stimmen, Daten und Gläubiger sind Eingaben). Andere Gesetze, etwa das Genossenschaftsgesetz, sind nicht geprüft.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GenVerschG

open AustrianLawLean.GenVerschG.Beschluss AustrianLawLean.GenVerschG.Austritt AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Dürfen in Österreich seit dem Jahr 2025 eine Genossenschaft mit beschränkter Haftung und eine mit unbeschränkter Haftung verschmolzen werden?
    **Antwort:** Ja, was § 1 Abs 1 betrifft. Seit 1. Jänner 2025 verlangt der Paragraph keine gleiche Haftungsart mehr (§ 18a). Vor 2025 wäre das nein gewesen. Ob andere Vorschriften es ausschließen, ist nicht geprüft.
    -/
theorem frage_gvg_haftung_2026 :
    paragraf1Erlaubt ⟨2026, 6, 1⟩ .beschraenkt .unbeschraenkt = .ja ∧
    paragraf1Erlaubt ⟨2024, 6, 1⟩ .beschraenkt .unbeschraenkt = .nein := by
  decide

/-- **Frage:** In Österreich stimmen in Ihrer Generalversammlung 60 von 90 abgegebenen Stimmen für die Verschmelzung, und der Revisor hat sich nicht dagegen ausgesprochen. Reicht das?
    **Antwort:** Ja, genau zwei Drittel genügen (§ 2 Abs 1), 59 von 90 genügen nicht. Ob Enthaltungen mitzählen, regelt das Gesetz nicht. Hat der Revisor sich dagegen ausgesprochen, braucht es eine zweite Versammlung mit mindestens einem Monat Abstand (§ 2 Abs 2). Auch die andere Genossenschaft muss beschließen.
    -/
theorem frage_gvg_zwei_drittel :
    zweiDrittel 60 90 = some .ja ∧ zweiDrittel 59 90 = some .nein := by
  decide

/-- **Frage:** Ihre Genossenschaft in Österreich wurde von einer anderen übernommen, und Sie wurden zur Generalversammlung darüber zu Unrecht nicht zugelassen. Dürfen Sie die neue Mitgliedschaft kündigen?
    **Antwort:** Ja (§ 9 Abs 1 Z 2), außer Sie waren schon vorher Mitglied der übernehmenden Genossenschaft. Kündigen Sie schriftlich bei der übernehmenden Genossenschaft, binnen eines Monats ab Zugang der Mitteilung und höchstens sechs Monate nach der Eintragung (§ 9 Abs 3). Ohne einen der im Gesetz genannten Mängel dürfen Sie als nicht Erschienener nicht kündigen, anders bei einer Versammlung von Abgeordneten (Abs 2).
    -/
theorem frage_gvg_nichtzugelassen :
    kuendigungsrecht ⟨true, false, false, false, true, false, false⟩ = true ∧
    kuendigungsrecht ⟨true, false, false, false, false, false, false⟩ = false ∧
    kuendigungsrecht ⟨false, false, false, false, true, false, false⟩ = false := by
  decide

/-- **Frage:** Die Mitteilung des Vorstands ist Ihnen in Österreich am 15. März 2026 zugegangen, die Verschmelzung wurde am 1. Februar 2026 eingetragen. Können Sie am 16. April 2026 noch kündigen?
    **Antwort:** Nein, die Monatsfrist seit dem Zugang ist am 15. April abgelaufen (§ 9 Abs 3). Am 15. April 2026 wäre die Kündigung noch rechtzeitig gewesen, weil die sechs Monate seit der Eintragung später enden. Kündigen Sie schriftlich bei der übernehmenden Genossenschaft und heben Sie den Nachweis auf.
    -/
theorem frage_gvg_kuendigungsfrist :
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 16⟩ = .nein ∧
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 15⟩ = .ja := by
  decide

/-- **Frage:** Ein Anspruch nach § 10 ist in Österreich am 1. Juni 2026 fällig geworden. Ist er am 31. Dezember 2029 noch nicht verjährt, und wie ist es am 1. Jänner 2030?
    **Antwort:** Am 31. Dezember 2029 ja, nicht verjährt: Die dreijährige Frist des § 11 endet mit diesem Tag (Lesart: sie beginnt mit dem Schluss des Kalenderjahres 2026). Am 1. Jänner 2030 ist es offen, denn eine Hemmung oder Unterbrechung nach dem ABGB ist nicht geprüft.
    -/
theorem frage_gvg_verjaehrung :
    nichtVerjaehrt ⟨2026, 6, 1⟩ ⟨2029, 12, 31⟩ = .ja ∧
    nichtVerjaehrt ⟨2026, 6, 1⟩ ⟨2030, 1, 1⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.GenVerschG
