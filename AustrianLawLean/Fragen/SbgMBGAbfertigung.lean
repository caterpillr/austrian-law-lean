import AustrianLawLean.SbgMBG.Abfertigung
import AustrianLawLean.SbgMBG.Zuwendungen

/-!
# Fragen: Bedienstete der Stadt Salzburg (Abfertigung, Kinderzulage, Fahrtkosten, Jubiläum)

Beispielfragen an die Module `SbgMBG.Abfertigung` und `SbgMBG.Zuwendungen` (Magistrats-Bedienstetengesetz, Gesetzesnummer 20000806), Fassung
am 31. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgMBGAbfertigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgMBG.Abfertigung AustrianLawLean.SbgMBG.Zuwendungen

/-- **Frage:** Sie sind seit 2000 Vertragsbedienstete(r) der Stadt Salzburg, 45 Jahre alt, und kündigen am 1. Februar 2027 ohne besonderen
Anlass, weder wegen Pension noch wegen Ehe oder Kind. Bekommen Sie eine Abfertigung?
    **Antwort:** Nein. Wer selbst kündigt, bekommt sie nur in den Ausnahmen des Gesetzes (§ 202 Abs 2 bis 6 MBG). -/
theorem frage_sbg_abfertigung_eigene_kuendigung : anspruch musterFall = .keine := by decide +kernel

/-- **Frage:** Sie sind seit 2000 Vertragsbedienstete(r) der Stadt Salzburg. Ihr Kind kam am 1. September 2026 zur Welt, und Sie kündigen am
1. Februar 2027. Steht Ihnen eine Abfertigung zu, wenn Sie kein weiteres Dienstverhältnis zu einer Gebietskörperschaft haben, sie für
dieses Kind noch niemand in Anspruch genommen hat und der andere Elternteil nicht vorgeht?
    **Antwort:** Ja, die Frist für diese Kündigung endet am 1. März 2027. Kommen Sie binnen sechs Monaten nach dem Ende in ein
    öffentlich-rechtliches Dienstverhältnis, müssen Sie zurückzahlen. Machen Sie den Anspruch binnen drei Jahren schriftlich geltend und klagen Sie
    nach einer Ablehnung binnen drei Monaten. (§§ 176 und 202 MBG) -/
theorem frage_sbg_abfertigung_kind : anspruch { musterFall with anlass := some (.geburt ⟨2026, 9, 1⟩) } = .abfertigung ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2029, 6, 1⟩) (some ⟨2029, 12, 11⟩) (some ⟨2030, 3, 12⟩) .nein ⟨2031, 1, 1⟩ = .ja := by
  decide +kernel

/-- **Frage:** Sie waren 25 Jahre Vertragsbedienstete(r) der Stadt Salzburg mit Beginn vor 2003, verdienten zuletzt 2 500 € im Monat und
bekamen 100 € Kinderzulage, und Ihnen steht eine Abfertigung zu. Wie hoch ist sie?
    **Antwort:** Das sind 31 200 €, nämlich zwölf Monatsbezüge samt Kinderzulage. Machen Sie den Anspruch binnen drei Jahren schriftlich geltend
    und klagen Sie nach einer Ablehnung oder nach zwölf Monaten ohne Entscheidung binnen drei Monaten. (§§ 176 und 202 Abs 9 MBG) -/
theorem frage_sbg_abfertigung_hoehe : hoehe 300 250000 10000 = some 3120000 ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩) none none .nein ⟨2031, 1, 1⟩ = .ja := by decide +kernel

/-- **Frage:** Ein Angehöriger war Vertragsbedienstete(r) der Stadt Salzburg mit Beginn vor 2003, hatte 25 Jahre gedient, verdiente 2 500 €
mit 100 € Kinderzulage und ist verstorben. Bekommen unterhaltsberechtigte Erben die volle Abfertigung?
    **Antwort:** Nein. An ihre Stelle tritt ein Sterbekostenbeitrag in halber Höhe, hier 15 600 € (§ 202 Abs 13 MBG). -/
theorem frage_sbg_sterbekosten :
    sterbekostenbeitrag 300 250000 10000 = some 1560000 ∧ hoehe 300 250000 10000 = some 3120000 := by decide

/-- **Frage:** Sie sind Beamtin der Stadt Salzburg ohne Anspruch auf Ruhegenuss und erklären am 10. Februar 2027 Ihren Austritt zum
Monatsende, weil Ihr Kind am 1. Juni 2022 geboren wurde und noch lebt. Bekommen Sie eine Abfertigung, wenn Sie mindestens drei Jahre
ruhegenussfähige Dienstzeit haben, die Probezeit vorbei ist, Sie kein weiteres Dienstverhältnis zu einer Gebietskörperschaft haben, sie für
dieses Kind noch nicht in Anspruch genommen wurde und der andere Elternteil nicht vorgeht?
    **Antwort:** Ja. Beamtinnen und Beamte haben nach der Geburt sechs Jahre Zeit (§ 200 Abs 3 Z 2 MBG). -/
theorem frage_sbg_beamtin_kind :
    beamtenAnspruch { musterBeamtenFall with anlass := some (.kind ⟨2022, 6, 1⟩ true) } = some .ja := by decide +kernel

/-- **Frage:** Sie sind Bedienstete(r) der Stadt Salzburg, Ihr eheliches Kind ist 2007 geboren, Sie selbst beziehen dafür Familienbeihilfe,
niemand sonst im Dienst der Stadt hat für das Kind Vorrang, und der Bemessungswert ist 3 000 €. Steht Ihnen im Jänner 2027 eine Kinderzulage zu, und wie viel?
    **Antwort:** Ja, 27 € im Monat, das sind 0,9 % des Bemessungswerts. Melden Sie Änderungen binnen einem Monat. Vertragsbedienstete machen den
    Anspruch binnen drei Jahren schriftlich geltend und klagen nach einer Ablehnung binnen drei Monaten; Beamtinnen und Beamte machen ihn im
    Verwaltungsverfahren geltend. (§§ 176 und 177a MBG) -/
theorem frage_sbg_kinderzulage :
    kinderzulage { musterKind with familienbeihilfe := true } ⟨2027, 1, 1⟩ 2700 = .gebuehrt ∧
    kinderzulageBetrag ⟨2027, 1, 1⟩ 300000 = some 2700 ∧
    meldungKinderzulage ⟨2027, 2, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .nein ⟨2030, 3, 5⟩ = .ja := by decide +kernel

/-- **Frage:** Sie sind Bedienstete(r) der Stadt Salzburg, wohnen 5 km von der Dienststelle in einer anderen Gemeinde, fahren dreimal pro Woche
hin, öffentliche Verkehrsmittel sind zumutbar und eine Jahreskarte kostet 500 €. Haben Sie Anspruch auf einen Fahrtkostenzuschuss, wenn Sie
ihn beantragen und kein Jobticket bekommen?
    **Antwort:** Das ist offen, weil die Stadt mit Zuschuss oder Jobticket unterstützen kann. Wird der Zuschuss gewährt, sind es 14,60 € im Monat, und
    Änderungen melden Sie binnen einer Woche. Vertragsbedienstete machen Rückstände binnen drei Jahren schriftlich geltend und klagen nach
    Ablehnung binnen drei Monaten. (§§ 176 und 191 MBG) -/
theorem frage_sbg_fahrtkostenzuschuss :
    zuschussProzent ⟨2027, 1, 1⟩ musterWeg = some 35 ∧ zuschussMonat 35 50000 = 1460 ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .nein ⟨2030, 3, 5⟩ = .ja := by decide +kernel

/-- **Frage:** Sie sind am 15. März 2013 in den Magistratsdienst der Stadt Salzburg eingetreten, ohne anrechenbare Vordienstzeiten. Müssen Sie
zum 25. Dienstjubiläum sicher eine Zuwendung bekommen?
    **Antwort:** Das ist offen. Die Stadt kann sie gewähren; zum ähnlichen Bundesrecht (§ 20c GehG) verlangt der Verwaltungsgerichtshof,
    sie grundsätzlich zu geben, außer bei Unwürdigkeit. Wird sie gewährt, sind es zwei Monatsbezüge, ausgezahlt mit dem Bezug für Juli 2038.
    (§ 192 Abs 1 und 5 MBG) -/
theorem frage_sbg_jubilaeum :
    termin ⟨2013, 3, 15⟩ 25 = some (2038, 7) ∧ jubilaeum ⟨2038, 7, 1⟩ 300 25 none = .kannGewaehrtWerden 200 := by decide

end AustrianLawLean.Fragen.SbgMBGAbfertigung
