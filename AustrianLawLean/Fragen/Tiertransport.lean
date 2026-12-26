import AustrianLawLean.TTG.Jungtiere
import AustrianLawLean.TTG.Tatbestaende
import AustrianLawLean.TTG.Pflichten

/-!
# Fragen: Tiertransport (Jungtiere, Strafen, Zulassung, Flug und Bahn)

Beispielfragen an die Module `TTG/Jungtiere.lean`, `TTG/Tatbestaende.lean` und `TTG/Pflichten.lean` (Tiertransportgesetz 2007). Die
Antworten gelten im Modell (siehe die Dateiköpfe, besonders die Lesarten). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tiertransport

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TTG

/-- **Frage:** Dürfen Sie 2026 in Österreich Ihr zehn Tage altes Kalb zur Alm fahren? **Antwort:** Ja, nach dem
    österreichischen Tiertransportgesetz. Das Unionsrecht verlangt zusätzlich, dass die Nabelwunde vollständig verheilt
    ist. Ins Ausland dürfen Sie ein so junges Kalb nicht ausführen. -/
theorem frage_kalb_alm :
    Jungtiere.abs2 ⟨2026, 6, 1⟩ .kalb 10 .vonZurAlmOderWeide = some .erlaubt ∧
      exportAltersbedingung ⟨2026, 6, 1⟩ 10 true .ja = .nein := by
  decide

/-- **Frage:** Sie fahren Ihr zwei Wochen altes Lamm in Österreich einmalig direkt zu einem Betrieb in einem anderen
    Bundesland, der damit seinen Bestand ergänzt. Die Fahrt ist 120 km lang, davon 90 km im anderen Land. Ist das
    erlaubt? **Antwort:** Offen. Das österreichische Gesetz erlaubt außerhalb des eigenen Bundeslandes höchstens 100
    km. Es sagt nicht, ob die ganze Fahrt oder nur der Teil außerhalb zählt. Das Unionsrecht steht bei einem Lamm
    dieses Alters nicht entgegen. -/
theorem frage_lamm_nachbarland :
    Jungtiere.abs2 ⟨2026, 6, 1⟩ .lamm 14 (.zwischenBetrieben true true true true false 120 90) = some .offen ∧
      Jungtiere.euZuJung .lamm 14 120 = false := by
  decide

/-- **Frage:** Sie transportieren in Österreich ein 30 Tage altes Lamm. Nach sieben Stunden braucht es die große
    Ruhezeit von 24 Stunden mit Abladen. Darf die Fahrt danach weitergehen? **Antwort:** Ja, wenn bis dahin weniger als
    acht Stunden vergangen sind und keine zweite große Ruhezeit mehr nötig ist. Nach acht Stunden oder mehr ist die
    Fahrt in Österreich so nicht erlaubt. -/
theorem frage_lamm_ruhezeit :
    Jungtiere.abs3 ⟨2026, 6, 1⟩ .lamm 30 1 420 = some true ∧ Jungtiere.abs3 ⟨2026, 6, 1⟩ .lamm 30 1 480 = some false ∧
      Jungtiere.abs3 ⟨2026, 6, 1⟩ .lamm 30 2 420 = some false := by
  decide

/-- **Frage:** Sie lenken in Österreich einen Lkw mit Tieren, führen aber kein eigenes Transportunternehmen. Können Sie
    wegen eines zu kleinen Laderaums bestraft werden? **Antwort:** Ja. In Österreich trifft diese
    Verwaltungsübertretung auch die Person am Steuer. Fehlen Bodenfläche und Standhöhe zugleich, ist das eine
    Übertretung und nicht zwei. -/
theorem frage_lenker_laderaum :
    Tatbestaende.verwaltungsuebertretung 4 .sonstige true .nein = some .ja ∧ Tatbestaende.uebertretungenZ4 2 = 1 ∧
      strafklasse 4 = some .bis3500 := by
  decide

/-- **Frage:** Bei Ihrem Tiertransport auf der Straße in Österreich bekommen die Tiere kein Wasser. Müssen die
    Straßenaufsichtsorgane dagegen mitwirken? **Antwort:** Ja. Bei Straßentransporten in Österreich gehört die
    Versorgung mit Wasser und Futter zu den Fällen ihrer Mitwirkung. Für ungeeignete Fahrzeuge ordnet das Gesetz diese
    Mitwirkung nicht an. -/
theorem frage_polizei_wasser :
    Tatbestaende.polizeiWirktMit 7 true = true ∧ Tatbestaende.polizeiWirktMit 4 true = false ∧
      Tatbestaende.polizeiWirktMit 7 false = false := by
  decide

/-- **Frage:** Ihre österreichische Zulassung als Tiertransporteur läuft am 30. September 2027 ab. Reicht Ihre Meldung
    am 1. Juli 2027 noch für die Verlängerung? **Antwort:** Nein. In Österreich muss die Meldung spätestens drei Monate
    vor Ablauf erstattet werden, hier also bis 30. Juni 2027. Dann gibt es keinen Anspruch auf die Verlängerung. -/
theorem frage_zulassung_verlaengern :
    Pflichten.verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 7, 1⟩ .ja .nein = some .nein ∧
      Pflichten.verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 6, 30⟩ .ja .nein = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich die Daten zu Ihrem Langstreckentransport in einen Drittstaat, der am 2. März
    2026 endete, nicht geschickt. Darf der nächste Transport für Sie am 3. April 2026 abgefertigt werden? **Antwort:**
    Nein. Die Daten waren binnen eines Monats zu übermitteln, also bis 2. April 2026. Solange sie fehlen, werden in
    Österreich keine weiteren Transporte für Sie abgefertigt. -/
theorem frage_retrospektivdaten :
    Pflichten.gesperrt ⟨2026, 3, 2⟩ none ⟨2026, 4, 3⟩ = some .ja ∧
      Pflichten.gesperrt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 3⟩) ⟨2026, 4, 3⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihr Unternehmen fliegt in Österreich einen verkauften Hund ohne Begleitung zum Käufer. Am Zielflugplatz
    ist der Hund verletzt und der Empfänger nicht erreichbar. Müssen Sie für einen Tierarzt sorgen? **Antwort:** Ja.
    Ohne Begleitung ist in Österreich zuerst der Empfänger zuständig. Ist er nicht erreichbar, muss das
    Transportunternehmen sorgen. Fliegt eine Begleitperson mit, führt sie das Tier unverzüglich vor. -/
theorem frage_flug_tierarzt :
    Pflichten.tierarztPflichtiger false true false = .transportunternehmer ∧
      Pflichten.tierarztPflichtiger true true false = .begleitperson := by
  decide

end AustrianLawLean.Fragen.Tiertransport
