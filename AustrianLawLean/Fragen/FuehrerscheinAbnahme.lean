import AustrianLawLean.FSG.VorlaeufigeAbnahme39
import AustrianLawLean.FSG.Strafen37

/-!
# Fragen: Führerschein abgenommen und Strafen

Beispielfragen an die Module zu den §§ 37 bis 39 FSG. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinAbnahme

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG
open VorlaeufigeAbnahme39 Strafen37

/-- **Frage:** Die Polizei nimmt Ihnen in Österreich wegen Übermüdung den Führerschein ab, und am nächsten Tag sind Sie wieder ausgeschlafen: Bekommen Sie ihn zurück?
    **Antwort:** Ja. Wenn kein anderer Grund vorliegt und Sie vor Ablauf von zwei Tagen wieder die volle Herrschaft über Geist und Körper haben, bekommen Sie ihn zurück. Am Tag nach der Abnahme reicht das sicher, am übernächsten hängt es davon ab, wie man zählt. Bis zur Rückgabe dürfen Sie nicht fahren. -/
theorem frage_uebermuedung :
    zurueckNachZweiTagen true true ⟨2026, 12, 27⟩ ⟨2026, 12, 28⟩ = .ausfolgen ∧ zurueckNachZweiTagen true true ⟨2026, 12, 27⟩ ⟨2026, 12, 29⟩ = .offen ∧
    lenkverbot false ⟨2026, 12, 27⟩ ⟨2026, 12, 28⟩ = .ja := by decide +kernel

/-- **Frage:** Sie haben in Österreich 0,9 Promille, den Führerschein nicht dabei und bekommen die Bescheinigung über die Abnahme: Dürfen Sie morgen wieder fahren?
    **Antwort:** Nein. Mit der Bescheinigung gilt der Führerschein als vorläufig abgenommen, auch wenn Sie ihn nicht dabeihatten. Bis zur Rückgabe ist das Lenken von Fahrzeugen, für die man eine Lenkberechtigung braucht, verboten. -/
theorem frage_bescheinigung :
    abnahmeWegenZustand ⟨true, true, .nein, some (.blut 90), false⟩ ⟨2026, 12, 27⟩ = .pflicht ∧
    nichtMitgefuehrtGiltAlsAbgenommen true true ⟨2026, 12, 27⟩ = .ja ∧
    lenkverbot false ⟨2026, 12, 27⟩ ⟨2026, 12, 28⟩ = .ja := by decide +kernel

/-- **Frage:** Sie fahren in Österreich trotz vorläufig abgenommenen Führerscheins: Kommen Sie mit einer Ermahnung davon?
    **Antwort:** Nein. Ermahnung und Organstrafverfügung sind dafür ausgeschlossen. Die gesetzliche Mindeststrafe ist eine Geldstrafe von 363 Euro. -/
theorem frage_abgenommen_ermahnung :
    ermahnungAusgeschlossen .trotzAbnahmeFuehrerschein ⟨2026, 12, 27⟩ = .ja ∧
    organstrafverfuegungAusgeschlossen .trotzAbnahmeFuehrerschein ⟨2026, 12, 27⟩ = .ja ∧
    strafrahmen .trotzAbnahmeFuehrerschein ⟨2026, 12, 27⟩ = .geld 363 2180 6 := by decide

/-- **Frage:** Sie haben nur den B-Führerschein und fahren in Österreich ein Motorrad, für das Sie keine Berechtigung haben: Kostet das mindestens 363 Euro?
    **Antwort:** Nein. Die Mindeststrafe von 363 Euro trifft nur, wer überhaupt keine gültige Klasse hat. Mit der Klasse B liegt die gesetzliche Geldstrafe zwischen 36 und 2 180 Euro. -/
theorem frage_motorrad_mit_b :
    strafrahmen (.ohnePassendeKlasse true) ⟨2026, 12, 27⟩ = .geld 36 2180 6 ∧
    strafrahmen (.ohnePassendeKlasse false) ⟨2026, 12, 27⟩ = .geld 363 2180 6 := by decide

/-- **Frage:** Sie haben in Österreich Ihren gültigen Führerschein nur zu Hause vergessen: Kostet das sicher eine Strafe?
    **Antwort:** Nicht unbedingt. Eine Ermahnung schließt das Gesetz dafür nicht aus. Wird aber eine Geldstrafe verhängt, ist die gesetzliche Mindeststrafe 20 Euro. -/
theorem frage_vergessen :
    ermahnungAusgeschlossen .mitfuehrenOderGueltigkeit ⟨2026, 12, 27⟩ = .nein ∧
    strafrahmen .mitfuehrenOderGueltigkeit ⟨2026, 12, 27⟩ = .geld 20 2180 6 := by decide

/-- **Frage:** Sie beantragen die Rückgabe Ihres in Österreich abgenommenen Führerscheins erst fünf Tage später: Ist es dafür zu spät?
    **Antwort:** Nein, solange kein Entziehungsverfahren läuft. Nach der Rechtsprechung besteht der Anspruch auch nach den drei Tagen des Gesetzes. Läuft ein Entziehungsverfahren, gibt es den Führerschein nicht zurück. Bis Sie ihn haben, dürfen Sie nicht fahren. -/
theorem frage_spaet :
    ausfolgungAufAntrag AustrianLawLean.AVG.Fristen.kalender2026 ⟨2026, 12, 1⟩ ⟨2026, 12, 6⟩ .nein false = .ausfolgen .nein ∧
    ausfolgungAufAntrag AustrianLawLean.AVG.Fristen.kalender2026 ⟨2026, 12, 1⟩ ⟨2026, 12, 6⟩ .ja false = .nichtAusfolgen ∧
    lenkverbot false ⟨2026, 12, 1⟩ ⟨2026, 12, 6⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.FuehrerscheinAbnahme
