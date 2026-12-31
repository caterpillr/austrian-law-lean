import AustrianLawLean.KAKuG.Arzneimittel
import AustrianLawLean.KAKuG.Bewertungsboard

/-!
# Fragen: Teure Medikamente im Spital und das Bewertungsboard

Fragen von Patienten, Angehörigen und Herstellern in Österreich zum Bewertungsboard für teure Medikamente (§§ 62d bis 62i KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in `KAKuG/Bewertungsboard.lean` und `KAKuG/Arzneimittel.lean`. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TeureMedikamenteImSpital

open KAKuG.Arzneimittel in
/-- **Frage:** Das Bewertungsboard rät in Österreich von meinem Medikament ab. Bekomme ich es im Spital trotzdem? **Antwort:** Möglich ist es, wenn es in Ihrem Fall medizinisch notwendig ist (§ 19a Abs 5 KAKuG). Das Spital muss die Abweichung von seiner Medikamentenliste dann nachträglich begründen. Die Empfehlung des Boards ist ein Gutachten, die Arzneimittelkommission des Spitals muss sie bei der Liste anwenden (§§ 19a und 62e). Welche Versicherung oder Klasse Sie haben, darf nicht entscheiden. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_board_raet_ab :
    verwendung false .ja = .mitBegruendung ∧ verwendung false .nein = .listeStehtEntgegen ∧ grundZulaessig .versicherungOderKlasse = false := by decide

open KAKuG.Bewertungsboard in
/-- **Frage:** Welche Medikamente prüft in Österreich das Bewertungsboard? **Antwort:** Es kann teure und spezialisierte Medikamente prüfen, die im Spital oder im Übergang zur Praxis eingesetzt werden (§§ 62d und 62e KAKuG). Welche es tatsächlich prüft, wählt es aus. Teuer kann ein Medikament wegen des Preises, der Kosten je Patient oder der Kosten für alle Patienten sein. Spezialisiert ist es etwa, wenn regelmäßige Kontrollen in Fachabteilungen nötig sind und es für seltene Krankheiten zugelassen ist. Außerdem muss es EU-weit gemeinsam bewertet oder über Marktbeobachtung oder Kostenträger zum Board gekommen sein. -/
theorem frage_welche_medikamente :
    zustaendig .euBewertung (hochpreisig .nein .ja .nein) (spezialisiert .ja .ja .nein .nein) = .ja ∧ zustaendig (.gefundenOderGemeldet true) .ja .ja = .ja ∧ zustaendig (.gefundenOderGemeldet false) .ja .ja = .nein ∧ zustaendig .euBewertung (hochpreisig .nein .nein .nein) .ja = .nein := by decide

open KAKuG.Bewertungsboard in
/-- **Frage:** Wer entscheidet in Österreich im Bewertungsboard, und haben Patienten eine Stimme? **Antwort:** Nein, Patienten haben keine Stimme: Die Patientenanwaltschaft ist dabei, berät aber nur (§ 62f KAKuG). Es stimmen Ministerium, zwei Gesundheitsstellen des Bundes, die neun Länder, die Sozialversicherung und drei Fachleute aus der Wissenschaft ab. Bei Medikamenten nur für das Spital berät auch die Sozialversicherung nur, dann gibt es 15 statt 24 Stimmen. Wer wegen einer Beziehung zur Pharmaindustrie befangen sein könnte, darf in dieser Sache nicht mitwirken. -/
theorem frage_wer_stimmt_ab :
    stimmen (.empfehlung .nahtstelle) = 24 ∧ stimmen (.empfehlung .spital) = 15 ∧ stimmtMit (.empfehlung .nahtstelle) .patientenanwaltschaft = false ∧ stimmtMit (.empfehlung .spital) .sozialversicherung = false ∧ darfMitwirken .ja .nein = .nein := by decide

open KAKuG.Bewertungsboard in
/-- **Frage:** Wie lange dauert es in Österreich, bis das Bewertungsboard eine Empfehlung abgibt? **Antwort:** Fünf Monate, gerechnet ab der Festlegung, ob das Medikament nur ins Spital oder auch in den Übergang zur Praxis gehört (§ 62e Abs 3 KAKuG). Eine Verlängerung ist möglich, eine Grenze dafür nennt das Gesetz nicht. Die Empfehlung soll grundsätzlich vor der Anwendung kommen, was bis dahin gilt, regelt die Geschäftsordnung (§ 62g). Spätestens nach fünf Jahren muss das Board die Empfehlung überprüfen, und über den Preis wird neu verhandelt. -/
theorem frage_dauer_der_bewertung :
    empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 11⟩ false = .ja ∧ empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 12⟩ false = .nein ∧ empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 12⟩ true = .offen ∧ ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2030, 6, 4⟩ false = .ja := by decide

end AustrianLawLean.Fragen.TeureMedikamenteImSpital
