import AustrianLawLean.OoeGO.Novelle2027
import AustrianLawLean.OoeGO.Bezuege
import AustrianLawLean.OoeGO.Geschaeftsgang

/-!
# Fragen: Gemeindeorgane in Oberösterreich (Zuständigkeit, Entschädigung, Fristen)

Beispielfragen an die Module zur Oö. Gemeindeordnung 1990. Die Antworten gelten mit den dort genannten Lesarten und für die
verwendeten Stichtage. Die Gemeindeordnung gilt nicht für die Städte mit eigenem Statut (Linz, Wels und Steyr).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeOrganeOberoesterreich

open AustrianLawLean.OoeGO
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind Bürgermeisterin einer Gemeinde in Oberösterreich ohne eigenes Statut (nicht Linz, Wels oder Steyr). Ihre Gemeinde hat laut Voranschlag 3 Millionen Euro Einzahlungen aus der
laufenden Geschäftstätigkeit. Dürfen Sie 2027 allein einen Auftrag über 3 500 Euro vergeben, der nicht zur laufenden Geschäftsführung gehört?
**Antwort:** Ja, sofern keine Übertragungsverordnung das Vorhaben betrifft. Bis 4 000 Euro vergeben Sie, darüber bis 30 000 Euro der
Gemeindevorstand (§§ 56 und 58 Oö. Gemeindeordnung in der Fassung LGBl. Nr. 121/2026). -/
theorem frage_auftrag :
    Novelle2027.vergabe 300000000 350000 false .nein ⟨2027, 2, 1⟩ = some .buergermeister ∧
    Novelle2027.vergabe 300000000 400001 false .nein ⟨2027, 2, 1⟩ = some .vorstand := by decide

/-- **Frage:** Sie wurden nach der Wahl 2021 als erster Vizebürgermeister angelobt, Ihre Gemeinde in Oberösterreich ohne eigenes Statut hat
3 000 Einwohner. Bekommen Sie 17 Prozent des Bürgermeisterbezugs?
**Antwort:** Ja. In Gemeinden mit 1 001 bis 4 500 Einwohnern sind es 17 Prozent (§ 34 Oö. Gemeindeordnung). -/
theorem frage_vize :
    Bezuege.vizeAufwand 3000 1 300000 true ⟨2027, 1, 1⟩ = some (300000 * 17) := by decide

/-- **Frage:** Im Gemeindevorstand Ihrer Gemeinde in Oberösterreich (nicht Linz, Wels oder Steyr) sind 2027 von 8 stimmberechtigten Mitgliedern 4 anwesend,
alle ordnungsgemäß geladen. Kann der Vorstand beschließen?
**Antwort:** Ja. Der Vorstand braucht nur wenigstens die Hälfte, ein Ausschuss dagegen mehr als die Hälfte (§§ 55 und 57 Oö.
Gemeindeordnung). -/
theorem frage_gemeindeorganeoberoesterreich_beschlussfaehig :
    Geschaeftsgang.vorstandBeschlussfaehig true 4 8 ⟨2027, 1, 1⟩ = some .ja ∧
    Geschaeftsgang.ausschussBeschlussfaehig true 4 8 ⟨2027, 1, 1⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.GemeindeOrganeOberoesterreich
