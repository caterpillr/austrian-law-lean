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

/-- **Frage:** Darf ein Bauer 2026 ein zehn Tage altes Kalb zur Alm bringen? **Antwort:** Ja, nach dem TTG. Bis zum Alter von drei Wochen dürfen Kälber,
    Lämmer, Kitze, Fohlen und Ferkel innerhalb des Betriebs und von und zur Alm oder Weide transportiert werden (§ 20a Abs 2 TTG). Das beantwortet
    das TTG; das Unionsrecht verlangt zusätzlich, dass die Nabelwunde vollständig verheilt ist (Verordnung (EG) Nr. 1/2005, Anhang I). Für
    Transporte ins Ausland gilt das nicht: Ausgeführt werden dürfen die Tiere frühestens mit drei Wochen (Abs 1). -/
theorem frage_kalb_alm :
    Jungtiere.abs2 ⟨2026, 6, 1⟩ .kalb 10 .vonZurAlmOderWeide = some .erlaubt ∧
      exportAltersbedingung ⟨2026, 6, 1⟩ 10 true .ja = .nein := by
  decide

/-- **Frage:** Ein zwei Wochen altes Lamm soll zur Bestandsergänzung einmalig direkt in einen Betrieb in einem anderen Bundesland, die ganze
    Fahrt ist 120 km, davon 90 km im anderen Land. Ist das erlaubt? **Antwort:** Offen. Das Tiertransportgesetz nennt „außerhalb des eigenen
    Bundeslandes bis höchstens 100 km“ und sagt nicht, ob die ganze Fahrt oder nur der Teil außerhalb zählt (§ 20a Abs 2 TTG). Daneben gilt
    EU-Recht: Ferkel unter drei Wochen, Lämmer unter einer Woche und Kälber unter zehn Tagen dürfen nur weniger als 100 km gefahren werden;
    ein zwei Wochen altes Ferkel dürfte also diese 120 km jedenfalls nicht fahren (Verordnung (EG) Nr. 1/2005, Anhang I). -/
theorem frage_lamm_nachbarland :
    Jungtiere.abs2 ⟨2026, 6, 1⟩ .lamm 14 (.zwischenBetrieben true true true true false 120 90) = some .offen ∧
      Jungtiere.euZuJung .lamm 14 120 = false ∧ Jungtiere.euZuJung .ferkel 14 120 = true := by
  decide

/-- **Frage:** Ein 30 Tage altes Lamm braucht bei einer langen Fahrt nach sieben Stunden die große Ruhezeit von 24 Stunden mit Abladen (nicht bloß eine Trinkpause). Darf die Fahrt danach weitergehen? **Antwort:** Ja,
    wenn die Fahrt bis zur Ruhezeit weniger als acht Stunden gedauert hat und danach keine zweite Ruhezeit mehr nötig ist (§ 20a Abs 3 TTG).
    Hat die Fahrt bis dahin acht Stunden oder länger gedauert, ist sie so nicht erlaubt. -/
theorem frage_lamm_ruhezeit :
    Jungtiere.abs3 ⟨2026, 6, 1⟩ .lamm 30 1 420 = some true ∧ Jungtiere.abs3 ⟨2026, 6, 1⟩ .lamm 30 1 480 = some false ∧
      Jungtiere.abs3 ⟨2026, 6, 1⟩ .lamm 30 2 420 = some false := by
  decide

/-- **Frage:** Kann ein Lkw-Fahrer, der kein eigenes Transportunternehmen führt, wegen eines zu kleinen Laderaums bestraft werden? **Antwort:**
    Ja. Wer zum Transport ein Fahrzeug benützt, das den Anforderungen nicht entspricht, begeht eine Verwaltungsübertretung (§ 21 Abs 1 Z 4
    TTG), und nach dem Verwaltungsgerichtshof erfasst das auch den Lenker (VwGH Ra 2020/02/0268). Fehlen Bodenfläche und Standhöhe zugleich,
    ist das eine Übertretung, nicht zwei. Ob er an seinem Fehlverhalten kein Verschulden hat, ist damit noch nicht beantwortet. -/
theorem frage_lenker_laderaum :
    Tatbestaende.verwaltungsuebertretung 4 .sonstige true .nein = some .ja ∧ Tatbestaende.uebertretungenZ4 2 = 1 ∧
      strafklasse 4 = some .bis3500 := by
  decide

/-- **Frage:** Darf die Polizei auf der Straße wegen fehlender Versorgung mit Wasser einschreiten? **Antwort:** Ja. Bei Straßentransporten haben
    die Straßenaufsichtsorgane unter anderem an den Fällen mitzuwirken, in denen Tiere nicht mit Wasser und Futter versorgt werden (§ 4 Abs 4,
    § 21 Abs 1 Z 7 TTG). Bei der Ziffer 4 (ungeeignete Fahrzeuge) ist diese Mitwirkung nicht angeordnet. -/
theorem frage_polizei_wasser :
    Tatbestaende.polizeiWirktMit 7 true = true ∧ Tatbestaende.polizeiWirktMit 4 true = false ∧
      Tatbestaende.polizeiWirktMit 7 false = false := by
  decide

/-- **Frage:** Die Zulassung eines Tiertransporteurs läuft am 30. September 2027 ab. Reicht die Meldung am 1. Juli 2027 noch für die
    Verlängerung? **Antwort:** Nein. Die Meldung muss spätestens drei Monate vor Ablauf, also bis 30. Juni 2027, und frühestens sechs Monate
    vorher erstattet werden (§ 10 Abs 2 TTG). Auch wenn sonst alles passt, gibt es dann keinen Anspruch auf die Verlängerung; eine neue
    Zulassung bleibt möglich. -/
theorem frage_zulassung_verlaengern :
    Pflichten.verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 7, 1⟩ .ja .nein = some .nein ∧
      Pflichten.verlaengerung ⟨2027, 9, 30⟩ ⟨2027, 6, 30⟩ .ja .nein = some .ja := by
  decide +kernel

/-- **Frage:** Ein Auftraggeber hat die Daten zu einem Langstreckentransport in einen Drittstaat, der am 2. März 2026 endete, nicht geschickt.
    Darf der nächste Transport am 3. April 2026 abgefertigt werden? **Antwort:** Nein. Die Daten sind binnen eines Monats zu übermitteln; die
    Frist endete am 2. April. Bis zur Vorlage sind weitere Transporte nicht abzufertigen (§ 5 Abs 6 TTG). -/
theorem frage_retrospektivdaten :
    Pflichten.gesperrt ⟨2026, 3, 2⟩ none ⟨2026, 4, 3⟩ = some .ja ∧
      Pflichten.gesperrt ⟨2026, 3, 2⟩ (some ⟨2026, 4, 3⟩) ⟨2026, 4, 3⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ein Züchter verkauft einen Hund, der im Flugzeug ohne Begleitung befördert wird und ist bei der Landung verletzt; der Empfänger ist nicht erreichbar. Muss
    sich das Transportunternehmen um einen Tierarzt kümmern? **Antwort:** Ja. Unbegleitet sorgt am Bestimmungsflugplatz der Empfänger dafür, ist
    er nicht erreichbar, das Transportunternehmen; begleitete Tiere führt die Begleitperson unverzüglich vor (§ 16 Abs 6 TTG). Für die Bahn
    gilt das sinngemäß (§ 17). -/
theorem frage_flug_tierarzt :
    Pflichten.tierarztPflichtiger false true false = .transportunternehmer ∧
      Pflichten.tierarztPflichtiger true true false = .begleitperson := by
  decide

end AustrianLawLean.Fragen.Tiertransport
