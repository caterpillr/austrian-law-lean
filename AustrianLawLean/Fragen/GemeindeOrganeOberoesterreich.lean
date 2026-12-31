import AustrianLawLean.OoeGO.Zustaendigkeit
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
laufenden Geschäftstätigkeit. Dürfen Sie im Dezember 2026 allein einen Auftrag über 2 500 Euro vergeben, der nicht zur laufenden Geschäftsführung gehört?
**Antwort:** Nein. Bis 2 000 Euro vergeben Sie, darüber bis 30 000 Euro der Gemeindevorstand, wenn keine Übertragungsverordnung
gilt (§§ 56 und 58 Oö. Gemeindeordnung). Ab 2027 sind die Wertgrenzen höher (LGBl. Nr. 121/2026). -/
theorem frage_auftrag :
    Zustaendigkeit.vergabe 300000000 250000 false .nein ⟨2026, 12, 1⟩ = some .vorstand := by decide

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

/-- **Frage:** Sie sind Gemeinderat einer Gemeinde in Oberösterreich (nicht Linz, Wels oder Steyr) und haben dem Bürgermeister am 3. September 2026 eine schriftliche Anfrage
in einer Angelegenheit des eigenen Wirkungsbereichs gestellt. Bis 3. November findet keine Gemeinderatssitzung statt. Muss er schriftlich antworten?
**Antwort:** Ja, bis zum Ablauf der zwei Monate muss er schriftlich antworten oder die Nichtbeantwortung schriftlich begründen
(§ 63a Oö. Gemeindeordnung). -/
theorem frage_anfrage :
    Geschaeftsgang.schriftlichZuBeantworten true ⟨2026, 9, 3⟩ (some ⟨2026, 12, 1⟩) = some .ja ∧
    Geschaeftsgang.schriftlichRechtzeitig ⟨2026, 9, 3⟩ ⟨2026, 11, 3⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.GemeindeOrganeOberoesterreich
