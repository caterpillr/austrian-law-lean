import AustrianLawLean.OoeGO.Zustaendigkeit
import AustrianLawLean.OoeGO.Bezuege
import AustrianLawLean.OoeGO.Geschaeftsgang

/-!
# Fragen: Gemeindeorgane in Oberösterreich (Zuständigkeit, Entschädigung, Fristen)

Beispielfragen an die Module zur Oö. Gemeindeordnung 1990. Die Antworten gelten mit den dort genannten Lesarten und für die
verwendeten Stichtage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeOrganeOberoesterreich

open AustrianLawLean.OoeGO
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind Bürgermeisterin in Oberösterreich. Ihre Gemeinde hat laut Voranschlag 3 Millionen Euro Einzahlungen aus der
laufenden Geschäftstätigkeit. Dürfen Sie 2027 allein einen Auftrag über 2 500 Euro vergeben, der nicht zur laufenden Geschäftsführung gehört?
**Antwort:** Nein. Bis 2 000 Euro vergeben Sie, darüber bis 30 000 Euro der Gemeindevorstand, wenn keine Übertragungsverordnung
gilt (§§ 56 und 58 Oö. Gemeindeordnung). -/
theorem frage_auftrag :
    Zustaendigkeit.vergabe 300000000 250000 false .nein ⟨2027, 1, 1⟩ = some .vorstand := by decide

/-- **Frage:** Ein Verein bittet 2027 Ihre Gemeinde in Oberösterreich um 2 500 Euro Förderung. Kann der Gemeindevorstand sie
beschließen?
**Antwort:** Nein. Der Vorstand darf höchstens 2 000 Euro gewähren, darüber entscheidet der Gemeinderat (§§ 43 und 56 Oö.
Gemeindeordnung). -/
theorem frage_gemeindeorganeoberoesterreich_foerderung :
    Zustaendigkeit.foerderung 100000000000 250000 ⟨2027, 1, 1⟩ = some .gemeinderat := by decide

/-- **Frage:** Sie wurden nach der Wahl 2021 in Oberösterreich als erster Vizebürgermeister angelobt, Ihre Gemeinde hat 3 000
Einwohner. Bekommen Sie 17 Prozent des Bürgermeisterbezugs?
**Antwort:** Ja. In Gemeinden mit 1 001 bis 4 500 Einwohnern sind es 17 Prozent (§ 34 Oö. Gemeindeordnung). -/
theorem frage_vize :
    Bezuege.vizeAufwand 3000 1 300000 true ⟨2027, 1, 1⟩ = some (300000 * 17) := by decide

/-- **Frage:** Ihre Gemeinde in Oberösterreich will das Sitzungsgeld mit 4 Prozent des Bürgermeisterbezugs festlegen. Geht das?
**Antwort:** Nein. Das Sitzungsgeld liegt zwischen 1 und 3 Prozent des Bezugs (§ 34 Oö. Gemeindeordnung). -/
theorem frage_sitzungsgeld :
    Bezuege.sitzungsgeldHoeheZulaessig 300000 12000 ⟨2027, 1, 1⟩ = some false := by decide

/-- **Frage:** Sie wollen in Oberösterreich auf Ihr Sitzungsgeld verzichten und haben die schriftliche, begründete Erklärung samt Unterlagen am
10. März 2027 im Gemeindeamt abgegeben. Die Landesregierung hat sie am 15. März bekommen und nichts entschieden. Wirkt der Verzicht schon im April?
**Antwort:** Ja, er wirkt ab 1. April, ist aber bis zum Ablauf der vier Wochen der Landesregierung noch schwebend (§ 34 Oö.
Gemeindeordnung). -/
theorem frage_gemeindeorganeoberoesterreich_verzicht :
    Bezuege.verzicht ⟨2027, 3, 10⟩ ⟨2027, 3, 15⟩ none none ⟨2027, 4, 1⟩ = .wirksamSchwebend := by decide +kernel

/-- **Frage:** Im Gemeindevorstand Ihrer Gemeinde in Oberösterreich sind 2027 von 8 stimmberechtigten Mitgliedern 4 anwesend,
alle ordnungsgemäß geladen. Kann der Vorstand beschließen?
**Antwort:** Ja. Der Vorstand braucht nur wenigstens die Hälfte, ein Ausschuss dagegen mehr als die Hälfte (§§ 55 und 57 Oö.
Gemeindeordnung). -/
theorem frage_gemeindeorganeoberoesterreich_beschlussfaehig :
    Geschaeftsgang.vorstandBeschlussfaehig true 4 8 ⟨2027, 1, 1⟩ = some .ja ∧
    Geschaeftsgang.ausschussBeschlussfaehig true 4 8 ⟨2027, 1, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie sind Gemeinderat in Oberösterreich und haben dem Bürgermeister am 4. Jänner 2027 eine schriftliche Anfrage
in einer Angelegenheit des eigenen Wirkungsbereichs gestellt. Bis 4. März findet keine Gemeinderatssitzung statt. Muss er schriftlich antworten?
**Antwort:** Ja, bis zum Ablauf der zwei Monate muss er schriftlich antworten oder die Nichtbeantwortung schriftlich begründen
(§ 63a Oö. Gemeindeordnung). -/
theorem frage_anfrage :
    Geschaeftsgang.schriftlichZuBeantworten true ⟨2027, 1, 4⟩ (some ⟨2027, 4, 1⟩) = some .ja ∧
    Geschaeftsgang.schriftlichRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.GemeindeOrganeOberoesterreich
