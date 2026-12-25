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

/-- **Frage:** Ich habe mich mit meinem Antrag auf Rehabilitation an den falschen Rehabilitationsträger gewandt. Habe ich dadurch Zeit verloren?
    **Antwort:** Nein. Nach § 4 Abs 2 BBG gilt der Antrag als beim zuständigen Träger am selben Tag eingebracht. -/
theorem frage_falscher_traeger : Rehabilitation.giltAls ⟨3, 1, ⟨2026, 2, 2⟩⟩ = (1, ⟨2026, 2, 2⟩) := by decide

/-- **Frage:** Der Pensionsversicherungsträger gewährt eine Reha-Maßnahme nur nach Ermessen. Muss er die Kosten trotzdem vor den übrigen
    Trägern tragen? **Antwort:** Ja. Nach § 7 Abs 2 steht die Gewährung nach pflichtgemäßem Ermessen dem Rechtsanspruch
    gleich. Besteht auch gegenüber einem anderen Rehabilitationsträger ein Anspruch auf eine gleichartige Maßnahme, tragen sie die
    Kosten gemeinsam (§ 7 Abs 1). -/
theorem frage_ermessen : Rehabilitation.kostentraeger [⟨1, false, false⟩, ⟨2, false, true⟩] = [2] := by decide

/-- **Frage:** Ich soll für die Organisationen der Menschen mit Behinderungen in den Bundesbehindertenbeirat und bin
    Staatsangehöriger der Schweiz. Ist das möglich? **Antwort:** Ja, sofern ich sonst in den Nationalrat wählbar wäre (§ 11 Abs 1:
    Vom Erfordernis der Staatsbürgerschaft wird abgesehen). -/
theorem frage_schweiz : Beirat.beiratsfaehig .schweiz .ja = .ja := by decide

/-- **Frage:** Der Beirat tagt, aber nach einer halben Stunde ist noch nicht die Hälfte da. Kann er trotzdem beschließen?
    **Antwort:** Ja, wenn alle ordnungsgemäß geladen wurden (§ 12 Abs 3); ohne ordnungsgemäße Ladung sagt der Text nichts. -/
theorem frage_halbe_stunde : Beirat.beschlussfaehig true 49 10 30 = .ja ∧ Beirat.beschlussfaehig false 49 10 30 = .offen := by
  decide

/-- **Frage:** Wird der Behindertenanwalt, dessen fünf Jahre abgelaufen sind, die Geschäfte weiterführen, bis ein Nachfolger
    bestellt ist? **Antwort:** Nein. Ohne Weiterbestellung endet die Funktion mit Ablauf der Periode (§ 13d Abs 1 Z 1); anders die
    Stellvertretung, die weiter vertritt (§ 13e Abs 1). -/
theorem frage_weiterfuehrung :
    Behindertenanwalt.beendet { Behindertenanwalt.muster with geburt := ⟨1990, 1, 1⟩ } ⟨2029, 10, 2⟩ = some .ja ∧
    Behindertenanwalt.stellvertretungImAmt true false = true := by decide +kernel

/-- **Frage:** Ich bin am 1. Juni 1961 geboren und Behindertenanwalt. Endet meine Funktion schon am 31. Mai 2026? **Antwort:**
    Offen. Das BBG sagt nicht, ob das 65. Lebensjahr am Vortag oder am Geburtstag vollendet wird; die Funktion endet mit Ablauf
    des 31. Mai oder des 30. Juni 2026. -/
theorem frage_altersgrenze : Behindertenanwalt.beendet Behindertenanwalt.muster ⟨2026, 5, 31⟩ = some .nein ∧
    Behindertenanwalt.beendet Behindertenanwalt.muster ⟨2026, 6, 1⟩ = some .offen ∧
    Behindertenanwalt.beendet Behindertenanwalt.muster ⟨2026, 7, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Der Vorsitzende des Monitoringausschusses soll abgewählt werden. Vier der sechs abgegebenen Stimmen sind dafür, der
    Ausschuss hat sieben Mitglieder. Reicht das? **Antwort:** Offen. § 13j Abs 4 sagt nicht, ob zwei Drittel der abgegebenen
    Stimmen oder der Mitglieder gemeint sind: 4 von 6 sind zwei Drittel, 4 von 7 nicht. -/
theorem frage_abwahl : Monitoring.abgewaehlt 4 6 7 = some .offen := by decide

/-- **Frage:** Ein neuer Monitoringausschuss tritt erst ein halbes Jahr nach Ablauf der alten Periode zusammen. Läuft seine
    Periode dann vier Jahre ab dem Zusammentritt? **Antwort:** Nein. Die Zeit der Weiterführung zählt auf die neuen vier Jahre
    (§ 13j Abs 7). -/
theorem frage_neue_periode : Monitoring.neuePeriodeEnde ⟨2026, 3, 1⟩ = some ⟨2030, 3, 1⟩ := by decide +kernel

/-- **Frage:** Muss vor einer Zuwendung aus dem Unterstützungsfonds von 1 817 Euro der Österreichische Behindertenrat angehört
    werden? **Antwort:** Nein, erst bei mehr als 1 817 Euro (§ 22 Abs 1). -/
theorem frage_anhoerung : Unterstuetzungsfonds.anhoerungNoetig ⟨2026, 12, 25⟩ 181700 = some false := by decide

/-- **Frage:** Ich habe eine Rückzahlung in Raten bewilligt bekommen und bin mit zwei Raten im Verzug. Muss ich jetzt den ganzen
    Rest sofort zahlen? **Antwort:** Ja (§ 26 Abs 2 Satz 2). -/
theorem frage_raten : Unterstuetzungsfonds.faelligCent 2 20000 80000 = 100000 := by decide

/-- **Frage:** Mein Hund ist als Therapiebegleithund geprüft. Bekomme ich deshalb die finanzielle Unterstützung für
    Assistenzhunde? **Antwort:** Nein, deshalb nicht. § 39a Abs 8 knüpft die Unterstützung an die Bezeichnung „Assistenzhund“, zu
    der der Therapiebegleithund nach Abs 3 nicht gehört; über eine andere Förderung sagt § 39a nichts. -/
theorem frage_therapiehund :
    Assistenzhunde.foerdervoraussetzung ⟨2026, 12, 25⟩ .therapiebegleithund Assistenzhunde.muster = some .nein ∧
    Assistenzhunde.istAssistenzhund .therapiebegleithund = false := by decide

/-- **Frage:** Ausbildung und Gutachten sind da, aber im Gutachtergremium saß niemand, der selbst einen solchen Hund nutzt. Darf
    mein Servicehund „Assistenzhund“ heißen? **Antwort:** Nein (§ 39a Abs 8). Wurde der Hund schon vor dem 19. Juli 2024 beurteilt,
    lässt das Modell die Antwort offen. -/
theorem frage_gremium :
    Assistenzhunde.bezeichnungZulaessig ⟨2026, 12, 25⟩ .servicehund Assistenzhunde.muster = some .nein := by decide

/-- **Frage:** Ist die Bestätigung über die Verwendung der Mittel 2028 am Montag, 2. Juli 2029, noch rechtzeitig?
    **Antwort:** Offen. Der 30. Juni 2029 ist ein Samstag, und § 50 sagt nicht, ob sich die Frist verschiebt. -/
theorem frage_bestaetigung : Behindertenrat.bestaetigungRechtzeitig 2028 ⟨2029, 7, 2⟩ = some .offen := by decide +kernel

end AustrianLawLean.Fragen.Behindertengremien
