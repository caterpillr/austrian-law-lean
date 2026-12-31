import AustrianLawLean.StmkVolksrechteG.GemeindeBefragung
import AustrianLawLean.StmkVolksrechteG.Versammlung

/-!
# Fragen: Initiative, Volksbefragung, Volksabstimmung und Versammlung in steirischen Gemeinden

Beispielfragen an die Module zum Gemeindeteil des Steiermärkischen Volksrechtegesetzes (Fassungen am 29. Dezember 2026). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VolksrechteSteiermarkGemeinde

open AustrianLawLean.StmkVolksrechteG

/-- **Frage:** Sie wohnen in einem steirischen Dorf, das ein Ortsteil Ihrer Gemeinde ist und 25 Wahlberechtigte hat. Können Sie mit allen
    anderen zusammen eine Initiative nur für diesen Ortsteil starten?
    **Antwort:** Nein. Für einen Teil der Gemeinde braucht es mindestens 30 Unterstützer mit Hauptwohnsitz dort
    (§ 116 Abs 4 lit b Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_ortsteil : genugTeil 25 25 = some false := by decide

/-- **Frage:** Ihre steirische Gemeinde hat 3.000 Wahlberechtigte. Reichen 300 Unterschriften, damit eine Volksbefragung stattfinden muss?
    **Antwort:** Ja, wenn der Antrag auch die übrigen Voraussetzungen erfüllt: 300 sind zehn Prozent
    (§ 155 Abs 4, § 156 Abs 4 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_befragung_zahl :
    befragungVerlangt false 3000 (List.range 300) = some true ∧
    befragungVerlangt false 3000 (List.range 299) = some false := by decide +kernel

/-- **Frage:** Sie wollen in Ihrer steirischen Gemeinde mit einem Antrag zwei verschiedene Fragen auf einmal abfragen lassen. Geht das?
    **Antwort:** Nein, wenn die zweite Frage keine Unterfrage der ersten ist. Eine Gliederung in Unterfragen ist erlaubt
    (§ 156 Abs 2 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_zwei_fragen : frageZulaessig .ja .ja 2 = .nein := zwei_fragen_unzulaessig .ja .ja

/-- **Frage:** Sie möchten in der Steiermark über ein Bauprojekt abstimmen lassen, für das die Gemeinde alles beschlossen hat und alle
    Genehmigungen rechtskräftig sind. Ist eine Volksbefragung noch zulässig?
    **Antwort:** Nein. Eine Befragung betrifft Künftiges, nach der Rechtsprechung auch bei Fragen der Vollziehung
    (§ 155 Abs 1 Steiermärkisches Volksrechtegesetz). Ist über das Projekt alles beschlossen und rechtskräftig bewilligt, ist sie nach der
    Rechtsprechung des Landesverwaltungsgerichts Steiermark nicht mehr zulässig. -/
theorem frage_stmk_bauprojekt : befragungGegenstandZulaessig .offen .ja .nein .ja .ja .ja = .nein := fertig_genehmigtes_projekt _ _ _

/-- **Frage:** Können Sie als Bürgerin oder Bürger in Ihrer steirischen Gemeinde selbst eine Volksabstimmung über einen Beschluss des
    Gemeinderates erzwingen?
    **Antwort:** Nein. Seit 1. September 2025 findet eine Volksabstimmung nur statt, wenn der Gemeinderat sie gleich mit dem Beschluss
    beschließt (§ 130 Abs 2 Steiermärkisches Volksrechtegesetz). Sie können aber eine Initiative oder eine Volksbefragung anstoßen. -/
theorem frage_stmk_abstimmung_erzwingen : abstimmungFindetStattAb ⟨2027, 1, 4⟩ false .ja .nein = some .nein := by decide +kernel

/-- **Frage:** Sie stecken bei einer Abstimmung in Ihrer steirischen Gemeinde aus Versehen zwei Stimmzettel ins Kuvert, auf einem „Ja“, auf dem
    anderen „Nein“. Zählt Ihre Stimme?
    **Antwort:** Nein, widersprechen sich die Zettel, ist die Stimme ungültig
    (§ 145 Abs 2 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_zwei_zettel : kuvert [some true, some false] = .ungueltig := by decide

/-- **Frage:** Sie ärgern sich über die Gemeinde in der Steiermark und schreiben ihr anonym eine Beschwerde. Muss sie sich damit befassen?
    **Antwort:** Nein, anonyme Beschwerden werden nicht behandelt
    (§ 185 Abs 2 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_anonym : beschwerdeZuBehandeln true false .ja = .nein := by decide

/-- **Frage:** Sie haben Ihrer steirischen Gemeinde am 4. Jänner 2027 mit Name und Adresse schriftlich etwas vorgeschlagen, und sie kann sich nicht sofort damit
    befassen. Muss sie Ihnen bis 18. Jänner 2027 schreiben, dass die Eingabe angekommen ist?
    **Antwort:** Ja. Innerhalb von zwei Wochen muss sie mitteilen, dass die Eingabe eingelangt ist, wer sie bearbeitet und wo diese Person zu
    erreichen ist (§ 182 Abs 2 Steiermärkisches Volksrechtegesetz). Das gilt nicht für anonyme Eingaben und solche, die kein Begehren
    erkennen lassen (§ 181 Abs 2). -/
theorem frage_stmk_eingangsmitteilung :
    eingangsmitteilung .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    eingangsmitteilung .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    eingangsmitteilung (eingabeZuBehandeln true false .ja .ja) true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = none := by decide +kernel

/-- **Frage:** Sie wollen in Ihrer steirischen Gemeinde mit 3.000 Wahlberechtigten eine Gemeindeversammlung zu einem Thema. Genügen 150
    Unterschriften?
    **Antwort:** Ja, fünf Prozent der Wahlberechtigten reichen
    (§ 177 Abs 2 Steiermärkisches Volksrechtegesetz). -/
theorem frage_stmk_versammlung : versammlungAntragGenug 3000 150 = some true := by decide

end AustrianLawLean.Fragen.VolksrechteSteiermarkGemeinde
