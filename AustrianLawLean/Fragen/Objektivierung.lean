import AustrianLawLean.KtnOG.Objektivierung

/-!
# Fragen: Objektivierung bei der Aufnahme in den Landesdienst (Kärnten)

Beispielfragen an das Modul `KtnOG.Objektivierung` (K-OG, §§ 4, 5, 6, 8, 10, 11). Die Antworten gelten im Modell für die
Fassung vom 30. Dezember 2026; die Eingaben (Daten, Durchschnittswerte in Hundertsteln, Tatsachen) sind je Frage angegeben.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Objektivierung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnOG.Objektivierung

/-- **Frage:** Das Land Kärnten schreibt eine Stelle aus und setzt die Bewerbungsfrist auf 13 Tage fest (1. 6. bis 14. 6. 2026). Ist das zulässig?
    **Antwort:** Nein. Nach § 5 Abs 2 K-OG ist die Frist mit mindestens zwei Wochen festzusetzen; 13 Tage genügen nicht, 14 Tage schon. -/
theorem frage_ktnog_bewerbungsfrist :
    bewerbungsfristMindestens ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = false ∧ bewerbungsfristMindestens ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = true := by
  decide

/-- **Frage:** Eine Person war im Mai 2023 in einem Objektivierungsverfahren des Landes Kärnten, es kam zu keinem Dienstverhältnis. Im Juni 2026 bewirbt sie sich um eine vergleichbare Stelle aus wichtigen dienstlichen Gründen. Darf das Land nach § 4 Abs 3 K-OG ohne neue Ausschreibung aufnehmen?
    **Antwort:** Nach § 4 Abs 3 nein. Die Zwei-Jahres-Frist der lit b ist abgelaufen. Ob die Ausnahmen des § 4 Abs 4 bis 6 greifen, ist hier nicht geprüft. -/
theorem frage_ktnog_wiederverwendung :
    unterbleibenAbs3 ⟨true, ⟨2023, 5, 31⟩, none, .ja, .ja⟩ ⟨2026, 6, 1⟩ = some nein := by
  decide

/-- **Frage:** Ein Bewerber, der im Objektivierungsverfahren des Landes Kärnten einen Durchschnitt von 3,00 erreicht hat, ist der einzige Bewerber. Gilt das Ergebnis als Aufnahmeempfehlung?
    **Antwort:** Ja. Nach § 11 Abs 2 K-OG fehlt die Empfehlung nur, wenn die Durchschnittsnote schlechter als 3 ist; 3,00 ist nicht schlechter. Ob die Verordnung den Durchschnitt anders rundet, ist im Modell nicht berücksichtigt. -/
theorem frage_ktnog_empfehlung_drei :
    aufnahmeempfehlung [300] = some ja ∧ aufnahmeempfehlung [301] = some nein := by
  decide

/-- **Frage:** Die Mitteilung, nicht berücksichtigt worden zu sein, geht am Mittwoch, 23. Dezember 2026 ein. Bis wann können Sie in Kärnten Auskunft über Ihre Beurteilung verlangen, wenn Sie am Montag, 28. Dezember 2026 fragen?
    **Antwort:** Das ist offen. Die Frist von drei Tagen (§ 10 Abs 1 K-OG) endet am Samstag, 26. Dezember 2026, einem Feiertag. Ob und wie sie sich auf den nächsten Werktag verschiebt, ist nicht geprüft; spätestens bis Montag, 28. Dezember, reicht die Verschiebung, danach ist eine Anfrage nicht mehr rechtzeitig. Bis einschließlich 26. Dezember ist sie rechtzeitig. -/
theorem frage_ktnog_auskunft_wochenende :
    informationsbegehrenRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 26⟩ = ja ∧ informationsbegehrenRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 28⟩ = offen ∧
      informationsbegehrenRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 29⟩ = nein := by
  decide

end AustrianLawLean.Fragen.Objektivierung
