import AustrianLawLean.PsychG.Dienstleistung

/-!
# Fragen: Mit ausländischem Abschluss als Gesundheitspsychologin oder Klinischer Psychologe arbeiten

Beispielfragen an die Module `PsychG.Anerkennung` und `PsychG.Dienstleistung` (§§ 12a bis 12j Psychologengesetz 2013).
Die Antworten gelten im Modell und unter den genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PsychologenAnerkennung

open AustrianLawLean.PsychG.Anerkennung
open AustrianLawLean.PsychG.Dienstleistung

/-- **Frage:** Sie sind nicht EU-Bürgerin, Ihr Diplom stammt aus Deutschland. Kann es 2026 in Österreich anerkannt
werden?
    **Antwort:** Ja. Für die Anerkennung stellt das Gesetz sie EU-Bürgern gleich. Vorausgesetzt ist ein Diplom für den
reglementierten Beruf mit dem verlangten Niveau. -/
theorem frage_staatsangehoerigkeit : nachweisGiltAm ⟨2026, 3, 1⟩ ⟨false, .ewr, .e⟩ = some .ja := by decide

/-- **Frage:** Ihr Diplom stammt aus einem Drittstaat, Sie sind in Italien berufsberechtigt und haben dort zwei Jahre
als Klinische Psychologin gearbeitet. Gilt das Diplom 2026 wie ein EU-Diplom?
    **Antwort:** Nein. Verlangt sind drei Jahre Berufsausübung in diesem Staat. -/
theorem frage_drittland_zwei_jahre :
    nachweisGiltAm ⟨2026, 3, 1⟩ ⟨true, .drittland true 24 false, .e⟩ = some .nein := by decide

/-- **Frage:** Ihr Studium deckt wesentlich andere Inhalte ab als das österreichische. Berufspraxis, die das ausgleicht,
ist nicht anerkannt, und die Vorschreibung ist verhältnismäßig. Wird die Anerkennung an einen Lehrgang oder eine Prüfung geknüpft?
    **Antwort:** Ja. Bei Niveau c, d oder e dürfen Sie selbst wählen. -/
theorem frage_ausgleich :
    massnahmeNoetig ⟨.ja, false, .nein, .nein, .ja⟩ = .ja ∧ wahlrechtAntragsteller .d = some true := by decide

/-- **Frage:** Sie sind zweimal durch die Eignungsprüfung für die Anerkennung in Österreich gefallen. Dürfen Sie
noch einmal antreten?
    **Antwort:** Ja. Nach dem dritten Fehlversuch ist Schluss. -/
theorem frage_dritter_antritt : weitererAntrittZulaessig 2 = true ∧ weitererAntrittZulaessig 3 = false := by decide

/-- **Frage:** Ihre Unterlagen waren am 2. Februar 2026 vollständig beim Ministerium, das Verfahren ist nicht ausgesetzt. Muss das Ministerium bis zum 3. Juni 2026
entschieden haben?
    **Antwort:** Ja. Die Entscheidung hat binnen vier Monaten zu erfolgen, also bis 2. Juni 2026; am 3. Juni ist die
Frist vorbei. -/
theorem frage_vier_monate_plg12 :
    entscheidungRechtzeitig ⟨2026, 2, 2⟩ false none ⟨2026, 6, 2⟩ = some .ja ∧
      entscheidungRechtzeitig ⟨2026, 2, 2⟩ false none ⟨2026, 6, 3⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie haben die Ausgleichsmaßnahme bestanden, stehen aber noch nicht in der österreichischen
Berufsliste. Dürfen Sie in Österreich als Klinische Psychologin arbeiten?
    **Antwort:** Nein. Die Berechtigung entsteht erst mit der Eintragung. -/
theorem frage_ohne_eintragung : entstehungNachAnerkennung true true true false = false := by decide

/-- **Frage:** Ihr Strafregisterauszug ist am 2. März 2026 ausgestellt. Reicht er für den Antrag auf Anerkennung in
Österreich noch, wenn Sie ihn am 10. Juni 2026 vorlegen?
    **Antwort:** Nein. Er darf bei der Vorlage nicht älter als drei Monate sein. -/
theorem frage_alter_auszug : strafregisterAktuell ⟨2026, 3, 2⟩ ⟨2026, 6, 10⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie behandeln von München aus vorübergehend jemanden in Salzburg und wollen dafür einmal anreisen.
Müssen Sie vorher eine Meldung mit Unterlagen schicken?
    **Antwort:** Ja. Ist eine vorherige Anzeige wegen Dringlichkeit nicht möglich, ist sie unverzüglich danach zu
erstatten. -/
theorem frage_meldung_vor_anreise :
    meldungZeitgerecht true false false .ja = some .nein ∧
      meldungZeitgerecht true false true .ja = some .ja := by decide

/-- **Frage:** Sie wollen am Sonntag, 15. März 2026, an einer anerkannten Ausbildungseinrichtung unterrichten und
werden am Samstag, 7. März, angemeldet. Reicht das?
    **Antwort:** Offen. Eine Woche vorher fällt auf einen Sonntag. Bis Freitag, 6. März, wäre es sicher rechtzeitig. -/
theorem frage_anmeldung_gastlehre :
    ankuendigungRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 15⟩ = some .offen ∧
      ankuendigungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 3, 15⟩ = some .ja := by decide +kernel

/-- **Frage:** Ihre Urkunde über eine postgraduelle Ausbildung aus einem Drittstaat zählt nicht als EU-Diplom, aber die Ausbildungseinrichtung hat es als
gleichwertig anerkannt und Sie haben alle Bedingungen erfüllt. Dürfen Sie zur mündlichen Abschlussprüfung antreten?
    **Antwort:** Ja. -/
theorem frage_drittland_abschlusspruefung :
    zugangZurAbschlusspruefung true false true true true = some true := by decide

end AustrianLawLean.Fragen.PsychologenAnerkennung
