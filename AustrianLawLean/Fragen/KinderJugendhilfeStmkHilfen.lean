import AustrianLawLean.StKJHG.Zustaendigkeit
import AustrianLawLean.StKJHG.Einrichtungen
import AustrianLawLean.StKJHG.Erziehungshilfen
import AustrianLawLean.StKJHG.Adoption
import AustrianLawLean.StKJHG.Kostentragung
import AustrianLawLean.StKJHG.Anwaltschaft
import AustrianLawLean.ABGB.KjhtAufgaben
import AustrianLawLean.AussStrG.VorlaeufigeMassnahmenKjht

/-!
# Fragen: Kinder- und Jugendhilfe in der Steiermark

Beispielfragen an die Module `StKJHG/Zustaendigkeit`, `Einrichtungen`, `Erziehungshilfen`, `Adoption`, `Kostentragung` und
`Anwaltschaft`; zur Gefahr im Verzug auch an `ABGB/KjhtAufgaben` und `AussStrG/VorlaeufigeMassnahmenKjht`. Die Antworten gelten im Modell, für die genannten Angaben und für die geltende Fassung (28. 12. 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderJugendhilfeStmkHilfen

open AustrianLawLean.Grundlagen
open AustrianLawLean.StKJHG

/-- **Frage:** Die Jugendhilfe in der Steiermark will Ihr Kind außerhalb der Familie unterbringen. Sie sind nicht einverstanden.
Kann sie das ohne Gericht mit einem Bescheid anordnen?
**Antwort:** Nein. Ohne Ihre Zustimmung muss die Jugendhilfe bei Gericht die nötigen Verfügungen beantragen. Bei Gefahr im Verzug
handelt sie sofort und muss unverzüglich, spätestens binnen acht Tagen, zum Gericht. Sie können dann binnen vier Wochen ab Beginn beim Gericht
prüfen lassen, ob die Maßnahme zulässig ist. -/
theorem frage_stmk_ohne_zustimmung :
    Erziehungshilfen.grundlage ⟨2026, 3, 1⟩ false false false false = some .gerichtsantrag ∧
    Erziehungshilfen.grundlage ⟨2026, 3, 1⟩ true false false false = some .sofortUndAntrag ∧
    AussStrG.VorlaeufigeMassnahmenKjht.antragsfristEnde107a1 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ =
      (⟨2026, 3, 30⟩ : Datum).toTag ∧
    AussStrG.VorlaeufigeMassnahmenKjht.antragsrecht107a1 ⟨2026, 3, 2⟩ true .betroffenObsorge = some .besteht ∧
    ABGB.KjhtAufgaben.antragRechtzeitig 9 .ja = .nein := by
  decide

/-- **Frage:** Sie sind mit der Hilfe der steirischen Jugendhilfe einverstanden und haben das mündlich zugesagt. Reicht das?
**Antwort:** Nein. Die Vereinbarung braucht die Schriftform, und sie muss den Umfang der Übertragung der Obsorge, die vereinbarte
Hilfe und deren erwartete Dauer enthalten. -/
theorem frage_stmk_muendlich :
    Erziehungshilfen.grundlage ⟨2026, 3, 1⟩ false true false false = some .schriftformFehlt ∧
    Erziehungshilfen.fehlendeAngaben [] = [.obsorgeUmfang, .hilfe, .erwarteteDauer] := by
  decide

/-- **Frage:** Eine einzige Sozialarbeiterin hat in der Steiermark nach einer Meldung eingeschätzt, dass Ihr Kind gefährdet ist.
Genügt das für die Gefährdungseinschätzung?
**Antwort:** Nein, es müssen zumindest zwei Fachkräfte zusammenwirken. -/
theorem frage_stmk_zwei_fachkraefte :
    Erziehungshilfen.einschaetzungOrdnungsgemaess ⟨2026, 3, 1⟩ 1 = some false := by
  decide

/-- **Frage:** Der Hilfeplan der steirischen Jugendhilfe für Ihr Kind wurde am 15. März 2025 zuletzt überprüft. Heute ist der 1. Februar 2027. Ist die
jährliche Überprüfung versäumt?
**Antwort:** Ja. Das ganze Jahr 2026 ist ohne Überprüfung verstrichen. -/
theorem frage_stmk_jahresueberpruefung :
    Erziehungshilfen.jahresueberpruefung ⟨2025, 3, 15⟩ ⟨2027, 2, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie wollen in der Steiermark ein Kind adoptieren. Darf eine private Kinder- und Jugendhilfeeinrichtung Ihnen das Kind vermitteln und dafür
ein Entgelt verlangen?
**Antwort:** Nein, beides nicht. Vermitteln darf nur die Jugendhilfe des Landes, und ein Entgelt für die Vermittlung ist
unzulässig. Beraten und vorbereiten darf die private Einrichtung. -/
theorem frage_stmk_adoption_privat :
    Adoption.privatDarf ⟨2026, 3, 1⟩ .vermittlung = some false ∧
    Adoption.vermittlungsEntgeltZulaessig 100000 = false ∧
    Adoption.privatDarf ⟨2026, 3, 1⟩ .beratung = some true := by
  decide

/-- **Frage:** Sie haben die vorgeschriebenen Kurse für Adoptivwerber nicht besucht, sind aber sonst geeignet. Können Sie in der
Steiermark als geeignet festgestellt werden?
**Antwort:** Nein. Die notwendigen Qualifizierungsmaßnahmen sind nachzuweisen. -/
theorem frage_stmk_adoption_kurs :
    Adoption.geeignet ⟨2026, 3, 1⟩ ⟨.nein, false, .ja⟩ = .nein := by
  decide

/-- **Frage:** Die steirische Jugendhilfe bietet Ihnen Erziehungsberatung und eine mobile Familienbetreuung als Unterstützung der
Erziehung an. Müssen Sie dafür bezahlen?
**Antwort:** Nein. Beratung im Rahmen der Präventivhilfen und die Unterstützung der Erziehung sind unentgeltlich. Andere
Präventivhilfen bezahlt, wer sie in Anspruch nimmt, mit möglichen Zuschüssen. -/
theorem frage_stmk_kosten :
    Kostentragung.kosten ⟨2026, 3, 1⟩ .praeventivBeratung = some .unentgeltlich ∧
    Kostentragung.kosten ⟨2026, 3, 1⟩ .unterstuetzungDerErziehung = some .unentgeltlich ∧
    Kostentragung.kosten ⟨2026, 3, 1⟩ .sonstigePraeventivhilfe = some .inanspruchnehmende := by
  decide

/-- **Frage:** Sie stellen am 10. März 2026 in der Steiermark einen Antrag auf einen Kostenzuschuss. Gibt es ihn auch für den
Februar davor?
**Antwort:** Nein, ein Kostenzuschuss wird erst ab der Antragstellung gewährt. -/
theorem frage_stmk_zuschuss_rueckwirkend :
    Kostentragung.zuschussMoeglich ⟨2026, 2, 15⟩ Kostentragung.musterAntrag = .nein := by
  decide

/-- **Frage:** Ihr Hauptwohnsitz ist in Wien, Sie sind auf Besuch in Graz, und Ihr Kind ist dort in akuter Gefahr. Darf die
steirische Jugendhilfe tätig werden?
**Antwort:** Ja. Bei Gefahr im Verzug genügt der Aufenthalt in der Steiermark. Ohne Gefahr im Verzug würde ein bloßer Besuch
nicht genügen. -/
theorem frage_stmk_wohnsitz_wien :
    Zustaendigkeit.wohnsitzErfuellt ⟨2026, 3, 1⟩ true Zustaendigkeit.beispielDurchreise = .ja ∧
    Zustaendigkeit.wohnsitzErfuellt ⟨2026, 3, 1⟩ false Zustaendigkeit.beispielDurchreise = .nein := by
  decide

/-- **Frage:** Ein privater Träger betreut in der Steiermark Jugendliche, hat aber keine geeigneten Räume mehr. Muss die
Bewilligung bleiben?
**Antwort:** Nein. Liegen die Eignungsvoraussetzungen nicht mehr vor, ist die Bewilligung zu widerrufen. -/
theorem frage_stmk_widerruf :
    Einrichtungen.geeignet ⟨2026, 3, 1⟩ Einrichtungen.musterOhneRaeume = .nein ∧
    Einrichtungen.aufsichtsfolge ⟨2026, 3, 1⟩ .nein true = some .widerruf := by
  decide

/-- **Frage:** Die fünf Jahre der steirischen Kinder- und Jugendanwältin sind abgelaufen, aber es ist noch niemand neu bestellt.
Ist die Anwaltschaft jetzt ohne Leitung?
**Antwort:** Nein. Die bisherige Leitung führt die Geschäfte bis zur Neubestellung weiter. -/
theorem frage_stmk_anwaltschaft :
    Anwaltschaft.fuehrtGeschaefte ⟨2020, 3, 1⟩ ⟨2026, 3, 1⟩ false false = some true := by
  decide +kernel

end AustrianLawLean.Fragen.KinderJugendhilfeStmkHilfen
