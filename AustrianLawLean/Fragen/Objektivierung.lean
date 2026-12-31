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

/-- **Frage:** Sie lesen eine Ausschreibung des Landes Kärnten mit 13 Tagen Bewerbungsfrist (1. 6. bis 14. 6. 2026). Ist das zulässig?
    **Antwort:** Nein. Die Frist muss mindestens zwei Wochen betragen; 14 Tage genügen (§ 5 Abs 2 K-OG). Geben Sie Ihre Bewerbung trotzdem innerhalb der genannten Frist ab. -/
theorem frage_ktnog_bewerbungsfrist :
    bewerbungsfristMindestens ⟨2026, 6, 1⟩ ⟨2026, 6, 14⟩ = false ∧ bewerbungsfristMindestens ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = true := by
  decide

/-- **Frage:** Sie haben sich im Mai 2023 dem Verfahren des Landes Kärnten unterzogen, ein Dienstverhältnis kam nicht zustande. Darf das Land Sie im Juni 2026 aus wichtigen dienstlichen Gründen ohne neue Ausschreibung für eine vergleichbare Stelle aufnehmen?
    **Antwort:** Nein, nicht nach § 4 Abs 3 K-OG: Die Frist von zwei Jahren ist abgelaufen. Ob eine der anderen Ausnahmen des § 4 Abs 4 bis 6 greift, ist eine eigene Frage. -/
theorem frage_ktnog_wiederverwendung :
    unterbleibenAbs3 ⟨true, ⟨2023, 5, 31⟩, none, .ja, .ja⟩ ⟨2026, 6, 1⟩ = some nein := by
  decide

/-- **Frage:** Sie sind der einzige Bewerber um eine Stelle im Kärntner Landesdienst und haben einen Durchschnitt von 3,00. Gilt das Ergebnis als Empfehlung?
    **Antwort:** Ja. Die Empfehlung fehlt nur bei einer Note, die schlechter als 3 ist (§ 11 Abs 2 K-OG). Sind Sie schon Landesbediensteter, gilt das Ergebnis als Empfehlung für die Besetzung der Stelle (§ 11 Abs 4). -/
theorem frage_ktnog_empfehlung_drei :
    aufnahmeempfehlung [300] = some ja ∧ aufnahmeempfehlung [301] = some nein := by
  decide

/-- **Frage:** Am Mittwoch, 23. Dezember 2026, erfahren Sie in Kärnten, dass Sie nicht in Betracht kommen. Ist Ihr Begehren um Information am Montag, 28. Dezember, noch rechtzeitig?
    **Antwort:** Das ist offen. Die Frist von drei Tagen endet am Samstag, 26. Dezember, einem Feiertag; ob sie sich auf Montag verschiebt, ist nicht geklärt (§ 10 Abs 1 K-OG). Stellen Sie das Begehren bis 26. Dezember, dann sind Sie sicher rechtzeitig. -/
theorem frage_ktnog_auskunft_wochenende :
    informationsbegehrenRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 26⟩ = ja ∧ informationsbegehrenRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 28⟩ = offen ∧
      informationsbegehrenRechtzeitig ⟨2026, 12, 23⟩ ⟨2026, 12, 29⟩ = nein := by
  decide

end AustrianLawLean.Fragen.Objektivierung
