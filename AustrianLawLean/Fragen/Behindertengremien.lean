import AustrianLawLean.BBG.Beirat
import AustrianLawLean.BBG.Behindertenanwalt
import AustrianLawLean.BBG.Monitoring
import AustrianLawLean.BBG.Unterstuetzungsfonds
import AustrianLawLean.BBG.Rehabilitation
import AustrianLawLean.BBG.Assistenzhunde
import AustrianLawLean.BBG.Behindertenrat

/-!
# Fragen: Behindertenbeirat, Behindertenanwalt, Monitoring, Unterstützungsfonds, Assistenzhunde

Beispielfragen an die Module `BBG/Beirat.lean`, `BBG/Behindertenanwalt.lean`, `BBG/Monitoring.lean`,
`BBG/Unterstuetzungsfonds.lean`, `BBG/Rehabilitation.lean`, `BBG/Assistenzhunde.lean` und `BBG/Behindertenrat.lean`. Die Antworten
gelten im Modell, nach der Fassung am 25. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Behindertengremien

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.BBG

/-- **Frage:** Sie haben Ihren Antrag auf Rehabilitation beim falschen Rehabilitationsträger eingebracht. Geht er dadurch
    verloren? **Antwort:** Nein. Er gilt als beim zuständigen Träger eingebracht. -/
theorem frage_falscher_traeger : (Rehabilitation.giltAls ⟨3, 1, ⟨2026, 2, 2⟩⟩).1 = 1 := by decide

/-- **Frage:** Sie haben für eine medizinische Rehabilitation gegen die Pensionsversicherung keinen Rechtsanspruch, sie gewährt
    die Maßnahme nach pflichtgemäßem Ermessen. Muss sie die Kosten trotzdem vor den übrigen Leistungsträgern tragen?
    **Antwort:** Ja. Dieses Ermessen steht bei den Kosten einem Rechtsanspruch gleich. -/
theorem frage_ermessen : Rehabilitation.kostentraeger [⟨1, false, false⟩, ⟨2, false, true⟩] = [2] := by decide

/-- **Frage:** Sie haben die Schweizer Staatsangehörigkeit und wären sonst in den Nationalrat wählbar. Dürfen Sie für die
    Organisationen der Menschen mit Behinderungen Mitglied des Bundesbehindertenbeirats sein?
    **Antwort:** Ja. Auf die österreichische Staatsbürgerschaft kommt es dafür nicht an. -/
theorem frage_schweiz : Beirat.beiratsfaehig .schweiz .ja = .ja := by decide

/-- **Frage:** Nach einer halben Stunde ist im Bundesbehindertenbeirat noch nicht die Hälfte der Mitglieder anwesend, alle
    wurden ordnungsgemäß geladen. Kann der Beirat trotzdem beschließen?
    **Antwort:** Ja. Nach dreißig Minuten Wartezeit ist er beschlussfähig. -/
theorem frage_halbe_stunde : Beirat.beschlussfaehig true 49 10 30 = .ja := by decide

/-- **Frage:** Sie sind Behindertenanwalt, Ihre fünf Jahre sind abgelaufen und Sie wurden nicht weiterbestellt. Führen Sie die
    Geschäfte weiter, bis eine neue Person bestellt ist?
    **Antwort:** Nein. Ihre Funktion endet mit Ablauf der Periode. -/
theorem frage_weiterfuehrung :
    Behindertenanwalt.beendet { Behindertenanwalt.muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 10, 2⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie sind Behindertenanwalt und am 1. Juni 1961 geboren. Endet Ihre Funktion schon mit Ablauf des 31. Mai 2026?
    **Antwort:** Offen. Das Gesetz sagt nicht, ob man das 65. Lebensjahr am Vortag oder am Geburtstag vollendet. Die Funktion
    endet daher mit Ablauf des 31. Mai oder des 30. Juni 2026. -/
theorem frage_altersgrenze : Behindertenanwalt.beendet Behindertenanwalt.muster ⟨2026, 5, 31⟩ = some .nein ∧
    Behindertenanwalt.beendet Behindertenanwalt.muster ⟨2026, 6, 1⟩ = some .offen ∧
    Behindertenanwalt.beendet Behindertenanwalt.muster ⟨2026, 7, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Sie führen den Vorsitz im Monitoringausschuss mit sieben Mitgliedern, vier von sechs abgegebenen Stimmen sind für
    Ihre Abwahl. Sind Sie abgewählt?
    **Antwort:** Offen. Das Gesetz sagt nicht, ob zwei Drittel der abgegebenen Stimmen oder der Mitglieder nötig sind. Vier sind
    zwei Drittel von sechs, aber nicht von sieben. -/
theorem frage_abwahl : Monitoring.abgewaehlt 4 6 7 = some .offen ∧ 2 * 6 ≤ 3 * 4 ∧ 3 * 4 < 2 * 7 := by decide

/-- **Frage:** Sie gehören dem neuen Monitoringausschuss an, der erst ein halbes Jahr nach Ablauf der alten Periode
    zusammentritt. Laufen die vier Jahre erst ab dem Zusammentritt?
    **Antwort:** Nein. Sie laufen ab dem Ende der alten Periode. -/
theorem frage_neue_periode : Monitoring.neuePeriodeEnde ⟨2026, 3, 1⟩ = some ⟨2030, 3, 1⟩ := by decide +kernel

/-- **Frage:** Sie beantragen beim Unterstützungsfonds eine Zuwendung von 1 817 Euro. Muss vorher der Österreichische
    Behindertenrat angehört werden? **Antwort:** Nein. Das ist erst bei mehr als 1 817 Euro nötig. -/
theorem frage_anhoerung : Unterstuetzungsfonds.anhoerungNoetig ⟨2026, 12, 25⟩ 181700 = some false := by decide

/-- **Frage:** Sie dürfen eine Rückzahlung in Raten abstatten und sind mit zwei Raten im Verzug. Müssen Sie jetzt den ganzen
    Rest sofort zahlen? **Antwort:** Ja. Alle noch offenen Teilbeträge werden sofort fällig. -/
theorem bbg_frage_raten : Unterstuetzungsfonds.faelligCent 2 20000 80000 = 100000 := by decide

/-- **Frage:** Ihr Hund ist als Therapiebegleithund geprüft. Bekommen Sie deshalb die finanzielle Unterstützung für
    Assistenzhunde? **Antwort:** Nein. Ein Therapiebegleithund ist kein Assistenzhund. -/
theorem frage_therapiehund :
    Assistenzhunde.foerdervoraussetzung ⟨2026, 12, 25⟩ .therapiebegleithund Assistenzhunde.muster = some .nein ∧
    Assistenzhunde.istAssistenzhund .therapiebegleithund = false := by decide

/-- **Frage:** Ihr Servicehund und Sie sind ausgebildet und das Gutachten ist positiv, aber im Gremium saß niemand mit
    Behinderung, der selbst einen solchen Hund nutzt. Darf Ihr Hund Assistenzhund heißen?
    **Antwort:** Nein. So eine Person muss dem Gremium angehören. Das gilt auch, wenn der Hund schon vor dem 19. Juli 2024
    beurteilt wurde. -/
theorem bbg_frage_gremium :
    Assistenzhunde.bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund Assistenzhunde.muster = some .nein ∧
    Assistenzhunde.bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund
      { Assistenzhunde.muster with vorNovelleBeurteilt := true } = some .nein := by decide

/-- **Frage:** Sie legen die Bestätigung über die Verwendung der Mittel des Jahres 2028 am Montag, 2. Juli 2029, vor. Ist das
    noch rechtzeitig? **Antwort:** Offen. Der 30. Juni 2029 ist ein Samstag, und das Gesetz sagt nicht, ob sich die Frist
    verschiebt. -/
theorem frage_bestaetigung : Behindertenrat.bestaetigungRechtzeitig 2028 ⟨2029, 7, 2⟩ = some .offen := by decide +kernel

end AustrianLawLean.Fragen.Behindertengremien
