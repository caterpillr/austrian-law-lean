import AustrianLawLean.StmkVolksrechteG.LandesBefragung
import AustrianLawLean.StmkVolksrechteG.LandesEingaben

/-!
# Fragen: Volksbefragung, Volksbegehren, Petition und Beschwerde beim Land Steiermark

Beispielfragen an die Module zum Landesteil des Steiermärkischen Volksrechtegesetzes (Fassungen am 29. Dezember 2026). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksrechteSteiermarkLand

open AustrianLawLean.StmkVolksrechteG

/-- **Frage:** Sie sammeln in der Steiermark Unterschriften, damit das Land eine Volksbefragung abhalten muss. Reichen 17.000?
    **Antwort:** Ja, wenn die Unterzeichnenden bei der Landtagswahl wählen dürfen und der Gegenstand zulässig ist
    (§ 82 Abs 4, § 84 Abs 1 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_befragung_zahl : befragungVerlangtLand (.landesbuerger 17000) = some true := by decide

/-- **Frage:** Sie wollen in der Steiermark eine Volksbefragung nur für Ihren politischen Bezirk mit 30.000 Wahlberechtigten
    verlangen. Genügen 5.000 Unterschriften?
    **Antwort:** Nein. Nötig sind 6.000, das sind 20 Prozent der Wahlberechtigten mit Hauptwohnsitz im Bezirk
    (§ 82 Abs 4 lit b Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_bezirk : befragungVerlangtLand (.bezirk 30000 5000) = some false := by decide

/-- **Frage:** Sie wollen in der Steiermark eine Volksbefragung darüber verlangen, ob eine bestimmte Person ihr Amt behalten soll.
    Geht das?
    **Antwort:** Nein. Befragungen über Personalfragen, Wahlen und Entscheidungen, die bestimmte Personen betreffen, sind ausgeschlossen
    (§ 82 Abs 3 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_person : befragungLandZulaessig .vollziehung true .ja .ja = .nein := befragung_ueber_person_nie _ _ _

/-- **Frage:** Die Landeswahlbehörde hat in der Steiermark das Ergebnis einer Volksbefragung verlautbart. Können 150 Wahlberechtigte
    gemeinsam Einspruch erheben?
    **Antwort:** Nein. Wahlberechtigte brauchen mindestens 200. Ohne diese Zahl können nur bestimmte Antragsteller Einspruch erheben,
    etwa die oder der Zustellungsbevollmächtigte bei einer Befragung auf Antrag von Landesbürgern (§ 107 Abs 2 Steiermärkisches
    Volksrechtegesetz). -/
theorem frage_stmk_land_einspruch :
    einspruchBefragung (.stimmberechtigte 150) .landtag ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = .nein := by decide +kernel

/-- **Frage:** Sie wollen in der Steiermark ein Volksbegehren zu einem Landesgesetz beginnen. Reichen für den Antrag auf Einleitung
    1.700 Unterschriften?
    **Antwort:** Ja, so viele sind für den Antrag nötig (§ 16 Abs 1 Steiermärkisches Volksrechtegesetz). Das Volksbegehren selbst
    braucht dann mindestens 17.000 Unterstützungen (§ 14 Abs 3 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_einleitung :
    einleitungGenug .volksbegehren 1700 = some true ∧ volksbegehrenVorliegt 1700 = false := by decide

/-- **Frage:** Sie wollen beim Landtag Steiermark eine Petition einbringen, wohnen aber nur in Wien. Entspricht Ihre Eingabe den
    Anforderungen?
    **Antwort:** Nein. Eine Eingabe an den Landtag muss die Adresse des Wohnsitzes in der Steiermark enthalten
    (§ 110 Abs 2 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_petition : eingabeLandErfuellt { musterEingabe with wohnsitzSteiermark := false } = .nein :=
  landtag_braucht_wohnsitz _ rfl rfl

/-- **Frage:** Sie haben schriftlich eine Eingabe an die steirische Landesregierung geschickt, die nicht sofort behandelt werden kann.
    Muss man Ihnen binnen zwei Wochen mitteilen, wer zuständig ist?
    **Antwort:** Ja. Sie erfahren dann schriftlich, dass die Eingabe eingelangt ist, wer sie bearbeitet und wo Sie diese Person erreichen
    (§ 111 Abs 3 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_mitteilung :
    eingangsmitteilungLand false .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    eingangsmitteilungLand false .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie bringen in der Steiermark eine Beschwerde über eine Angelegenheit, für die das Land selbst zuständig ist, mit Name und
    Adresse mündlich bei einer Stelle vor, die dafür nicht zuständig ist. Muss diese Stelle die Beschwerde weiterleiten?
    **Antwort:** Nein. Sie verweist Sie an die zuständige Stelle; schriftliche Beschwerden leitet sie dagegen weiter. Ohne Name und
    Adresse wird die Beschwerde nicht behandelt (§ 114 und § 115 Abs 1 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_land_muendlich : beschwerdeWeiterleitung false true = .verweisen := by decide

end AustrianLawLean.Fragen.VolksrechteSteiermarkLand
