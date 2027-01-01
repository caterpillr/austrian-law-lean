import AustrianLawLean.BDG.Zuteilung
import AustrianLawLean.BDG.Ruhezeit
import AustrianLawLean.BDG.Meldungen
import AustrianLawLean.BDG.Nebenpflichten
import AustrianLawLean.BDG.Verwendung

/-!
# Fragen: Alltag im Beamtendienst

Beispielfragen an die Module zum Beamten-Dienstrechtsgesetz 1979 (Beamtinnen und Beamte des Bundes, nicht Vertragsbedienstete, nicht
Landes- und Gemeindebedienstete). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Sechs Fragen zum Alltag von Bundesbeamten (Telearbeit, Ruhezeit, Dienstzuteilung, Einwendung gegen Versetzung, Krankenstandsbestätigung, Trinkgeld) | `bdg_frage_telearbeit`, `bdg_frage_ruhezeit`, `bdg_frage_dienstzuteilung`, `bdg_frage_einwendung_versetzung`, `bdg_frage_bestaetigung`, `bdg_frage_trinkgeld`

namespace AustrianLawLean.Fragen.Beamtendienstzeit

/-! ## Arbeitszeit und Arbeitsort -/

open BDG.Zuteilung in
/-- **Frage:** Sie sind in Österreich Bundesbeamtin oder Bundesbeamter. Darf Ihre Dienststelle Sie ohne Ihre Zustimmung ins Homeoffice schicken?
    **Antwort:** Nein. Telearbeit kann nur mit Ihrer Zustimmung angeordnet werden (§ 36a Abs 1 BDG). Auch mit Zustimmung besteht darauf
    kein Anspruch. -/
theorem bdg_frage_telearbeit :
    telearbeitAnordenbar { telearbeitMuster with zustimmung := false } = .unzulaessig ∧
    telearbeitAnordenbar telearbeitMuster = .zulaessig := by
  decide

open BDG.Ruhezeit in
/-- **Frage:** Sie sind in Österreich Bundesbeamtin oder Bundesbeamter, und die Ruhezeitregeln gelten für Sie ohne Ausnahme. Darf Ihre Ruhe nach dem
    Dienst nur zehn Stunden dauern? **Antwort:** Nein. Nach der Tagesdienstzeit stehen Ihnen mindestens elf Stunden ununterbrochene Ruhe zu
    (§ 48c BDG). Für Vorgesetzte mit Zulage und für bestimmte Tätigkeiten, etwa bei Polizei oder Bundesheer, gibt es Ausnahmen (§ 48f BDG). -/
theorem bdg_frage_ruhezeit :
    ruhezeitGewaehrt .gilt 600 = .verletzt ∧ ruhezeitGewaehrt .gilt 660 = .eingehalten := by
  decide

/-! ## Zuteilung und Versetzung -/

open BDG.Zuteilung in
/-- **Frage:** Darf eine österreichische Bundesbeamtin oder ein Bundesbeamter ohne Zustimmung für 100 Tage im Jahr einer anderen Dienststelle zugeteilt
    werden? **Antwort:** Nein, außer in Ausnahmefällen. Ohne schriftliche Zustimmung sind es höchstens 90 Tage im Kalenderjahr (§ 39 Abs 2
    BDG). Länger geht es nach Abs 3, wenn der Dienstbetrieb sonst nicht aufrechtzuerhalten ist oder die Zuteilung einer Ausbildung dient. Für
    Bereiche mit turnusmäßiger Versetzung gilt die Grenze nicht. -/
theorem bdg_frage_dienstzuteilung :
    pruefeZuteilung { zuteilungMuster with neueTage := 100 } = .unzulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 90 } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 100, schriftlicheZustimmung := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 100, ausbildung := true } = .zulaessig ∧
    pruefeZuteilung { zuteilungMuster with neueTage := 100, dienstbereichNachParagraph41 := true } = .zulaessig := by
  decide

open BDG.Verwendung in
/-- **Frage:** Sie sind österreichische Bundesbeamtin oder Bundesbeamter. Die Mitteilung über Ihre geplante Versetzung wird Ihnen am 28. November 2026 zugestellt. Können Sie noch am 14. Dezember 2026
    Einwendungen erheben? **Antwort:** Ja. Die zwei Wochen enden am Samstag, dem 12. Dezember, und verschieben sich auf Montag, den
    14. Dezember (§ 38 Abs 6 BDG mit § 33 Abs 2 AVG). Wer nichts einwendet, gilt als zustimmend. -/
theorem bdg_frage_einwendung_versetzung :
    einwendungsfolge ⟨2026, 11, 28⟩ (some ⟨2026, 12, 14⟩) = .rechtzeitigEingewendet ∧
    einwendungsfolge ⟨2026, 11, 28⟩ (some ⟨2026, 12, 15⟩) = .zustimmungFingiert := by
  decide +kernel

/-! ## Krankheit und Geschenke -/

open BDG.Meldungen in
/-- **Frage:** Sie sind in Österreich Bundesbeamtin oder Bundesbeamter und drei Arbeitstage krank. Brauchen Sie eine ärztliche Bestätigung?
    **Antwort:** Nein, wenn niemand sie verlangt. Vorlegen müssen Sie sie ab dem vierten Arbeitstag oder wenn Ihre Vorgesetzten oder die
    Dienststellenleitung sie verlangen (§ 51 Abs 2 BDG). Die Abwesenheit selbst müssen Sie sofort melden. -/
theorem bdg_frage_bestaetigung :
    bescheinigungVorzulegen true 3 false = false ∧ bescheinigungVorzulegen true 3 true = true ∧
    bescheinigungVorzulegen true 4 false = true := by
  decide

open BDG.Nebenpflichten in
/-- **Frage:** Jemand will in Österreich einer Bundesbeamtin oder einem Bundesbeamten 20 Euro geben, damit ein Antrag rasch erledigt wird. Darf das Geld
    angenommen werden? **Antwort:** Nein. Geld für eine Amtshandlung ist keine übliche kleine Aufmerksamkeit (§ 59 BDG). Das gilt auch für
    kleine Beträge. -/
theorem bdg_frage_trinkgeld :
    vorteilVerboten { vorteilMuster with geldFuerAmtshandlung := true } = some true := by
  decide

end AustrianLawLean.Fragen.Beamtendienstzeit
