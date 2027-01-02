import AustrianLawLean.SbgLWKWO.Wahlrecht
import AustrianLawLean.SbgLWKWO.Fristen
import AustrianLawLean.KtnLAKWO.Wahlrecht
import AustrianLawLean.KtnLAKWO.Fristen

/-!
# Fragen: Wählen und kandidieren bei den Landwirtschafts- und Landarbeiterkammerwahlen in Salzburg und Kärnten

Beispielfragen an die Module zur Salzburger Landwirtschaftskammer-Wahlordnung 2024 und zur Kärntner Landarbeiterkammerwahlordnung.
Die Tage sind Rechenbeispiele für einen Wahltag am 28. März 2027; die wirklichen Tage setzt die Landesregierung in der
Wahlausschreibung. Die Kammerzugehörigkeit (Salzburg: § 4 LWK-G, Kärnten: § 2 K-LAKG) prüfen die Module nicht; die Antworten
gelten für Personen, die zur Kammer gehören. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WahlkammernSbgKtnLak

/-- **Frage (Salzburg):** Sie werden am Wahltag 16 Jahre alt und sind nicht vom Wahlrecht zum Landtag ausgeschlossen. Dürfen Sie
    bei der Wahl zur Salzburger Landwirtschaftskammer wählen, wenn Sie zur Kammer gehören und, falls Ihre Mitgliedschaft unter § 4
    Z 3 lit b des Landwirtschaftskammergesetzes fällt, seit mindestens sechs Monaten vor dem Stichtag durchgehend pflichtversichert waren?
    **Antwort:** Ja. Es genügt, dass Sie das 16. Lebensjahr bis zum Ende des Wahltages vollenden (§ 13 Abs 1 Z 1 lit a
    Salzburger Landwirtschaftskammer-Wahlordnung 2024). Ohne die sechs Monate Pflichtversicherung dürften Mitglieder dieser Gruppe nicht wählen (§ 13 Abs 2). -/
theorem sbg_frage_wahlalter_16 :
    AustrianLawLean.SbgLWKWO.Wahlrecht.wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true true false = some true := by
  decide +kernel

/-- **Frage (Salzburg):** Sie wollen einen Landeswahlvorschlag für die Landwirtschaftskammer einbringen und haben 49 Unterschriften von
    Wahlberechtigten und keine eines gewählten Mitglieds der Vollversammlung. Genügt das?
    **Antwort:** Nein. Ein Landeswahlvorschlag braucht wenigstens 50 Unterschriften von Wahlberechtigten (§ 20 Abs 2). -/
theorem sbg_frage_unterschriften_49 :
    AustrianLawLean.SbgLWKWO.Wahlrecht.unterschriftenAusreichend true 49 false false = false := by
  decide

/-- **Frage (Salzburg):** Der Wahltag ist Sonntag, der 28. März 2027. Sie reichen den Wahlvorschlag am 27. Februar 2027 ein.
    Ist er rechtzeitig?
    **Antwort:** Nein. Der Wahlvorschlag muss spätestens am 30. Tag vor dem Wahltag um 13:00 Uhr einlangen, das ist der 26. Februar
    2027 (§ 20 Abs 1). -/
theorem sbg_frage_wahlvorschlag_27_februar :
    AustrianLawLean.SbgLWKWO.Wahlrecht.wahlvorschlagRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 2, 27⟩ true = some false := by
  decide +kernel

/-- **Frage (Kärnten):** Sie sind Landarbeiter in Kärnten, werden am Wahltag 16 Jahre alt, gehören zur Kammer und sind nicht vom
    Wahlrecht zum Landtag ausgeschlossen. Dürfen Sie bei der Landarbeiterkammerwahl wählen?
    **Antwort:** Ja. Die Staatsangehörigkeit spielt keine Rolle; es zählt das Alter am Wahltag (§ 4 Abs 1 lit c Kärntner
    Landarbeiterkammerwahlordnung). -/
theorem ktn_frage_wahlalter_16 :
    AustrianLawLean.KtnLAKWO.Wahlrecht.wahlberechtigt ⟨2011, 3, 28⟩ ⟨2027, 3, 28⟩ true false = some true := by
  decide +kernel

/-- **Frage (Kärnten):** Ihr Wahlvorschlag hat 19 Unterschriften von Wahlberechtigten und keine von Mitgliedern der
    Vollversammlung. Reicht das?
    **Antwort:** Nein. Ein Wahlvorschlag braucht entweder die Unterstützung von mindestens zwei Mitgliedern der Vollversammlung oder
    die von mindestens 20 Wahlberechtigten (§ 15 Abs 1). 19 Wahlberechtigte erreichen keine der beiden Formen. -/
theorem ktn_frage_unterstuetzung_19 :
    AustrianLawLean.KtnLAKWO.Wahlrecht.unterstuetzungAusreichend 0 19 = false := by
  decide

end AustrianLawLean.Fragen.WahlkammernSbgKtnLak
