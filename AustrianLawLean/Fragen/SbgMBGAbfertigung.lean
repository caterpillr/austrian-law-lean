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

/-- **Frage:** Sie sind seit 2000 Vertragsbedienstete(r) der Stadt Salzburg und kündigen am 1. Februar 2027 ohne besonderen Anlass, weder
wegen Alter oder Pension noch wegen Ehe oder Kind. Bekommen Sie eine Abfertigung?
    **Antwort:** Nein. Wer selbst kündigt, bekommt sie nur in den Ausnahmen des Gesetzes (§ 202 Abs 2 bis 6 MBG). -/
theorem frage_sbg_abfertigung_eigene_kuendigung : anspruch musterFall = .keine := by decide +kernel

/-- **Frage:** Sie sind seit 2000 Vertragsbedienstete(r) der Stadt Salzburg. Ihr Kind kam am 1. September 2026 zur Welt, und Sie kündigen am
1. Februar 2027. Steht Ihnen eine Abfertigung zu, wenn Sie kein weiteres Dienstverhältnis zu einer Gebietskörperschaft haben und sie für
dieses Kind noch niemand in Anspruch genommen hat?
    **Antwort:** Ja. Die Kündigung innerhalb von sechs Monaten nach der Geburt eines eigenen Kindes ist ausgenommen; die Frist endet am
    1. März 2027 (§ 202 Abs 3 Z 2 MBG). -/
theorem frage_sbg_abfertigung_kind : anspruch { musterFall with anlass := some (.geburt ⟨2026, 9, 1⟩) } = .abfertigung := by
  decide +kernel

/-- **Frage:** Sie waren 12 Jahre Vertragsbedienstete(r) der Stadt Salzburg mit Beginn vor 2003, verdienten zuletzt 2 500 € im Monat und
bekamen 100 € Kinderzulage, und Ihnen steht eine Abfertigung zu. Wie hoch ist sie?
    **Antwort:** Das sind 10 400 €, nämlich vier Monatsbezüge samt Kinderzulage (§ 202 Abs 9 MBG). -/
theorem frage_sbg_abfertigung_hoehe : hoehe 144 250000 10000 = some 1040000 := by decide

/-- **Frage:** Ein Angehöriger war Vertragsbedienstete(r) der Stadt Salzburg mit Beginn vor 2003, hatte 12 Jahre gedient, verdiente 2 500 €
mit 100 € Kinderzulage und ist verstorben. Bekommen unterhaltsberechtigte Erben die volle Abfertigung?
    **Antwort:** Nein. An ihre Stelle tritt ein Sterbekostenbeitrag in halber Höhe, hier 5 200 € (§ 202 Abs 13 MBG). -/
theorem frage_sbg_sterbekosten :
    sterbekostenbeitrag 144 250000 10000 = some 520000 ∧ hoehe 144 250000 10000 = some 1040000 := by decide

/-- **Frage:** Sie sind Beamtin der Stadt Salzburg ohne Anspruch auf Ruhegenuss und erklären am 10. Februar 2027 Ihren Austritt zum
Monatsende, weil Ihr Kind am 1. Juni 2022 geboren wurde und noch lebt. Bekommen Sie eine Abfertigung, wenn Sie kein weiteres Dienstverhältnis
zu einer Gebietskörperschaft haben und sie für dieses Kind noch nicht in Anspruch genommen wurde und die Probezeit vorbei ist?
    **Antwort:** Ja. Beamtinnen und Beamte haben nach der Geburt sechs Jahre Zeit (§ 200 Abs 3 Z 2 MBG). -/
theorem frage_sbg_beamtin_kind :
    beamtenAnspruch { musterBeamtenFall with anlass := some (.kind ⟨2022, 6, 1⟩ true) } = some .ja := by decide +kernel

/-- **Frage:** Sie sind Bedienstete(r) der Stadt Salzburg, Ihr Kind ist 2007 geboren, Sie oder jemand anderer bezieht dafür Familienbeihilfe,
und Ihr Bemessungswert ist 3 000 €. Steht Ihnen im Jänner 2027 eine Kinderzulage zu, und wie viel?
    **Antwort:** Ja, 27 € im Monat, das sind 0,9 % des Bemessungswerts (§ 177a Abs 1 und 2 MBG). Nimmt das Gesetz Ihr Kind aus, etwa ein
    uneheliches Kind außerhalb Ihres Haushalts ohne ausreichenden Unterhalt, steht nichts zu. -/
theorem frage_sbg_kinderzulage :
    kinderzulage { musterKind with familienbeihilfe := true } ⟨2027, 1, 1⟩ 2700 = .gebuehrt ∧
    kinderzulageBetrag ⟨2027, 1, 1⟩ 300000 = some 2700 := by decide

/-- **Frage:** Sie sind Bedienstete(r) der Stadt Salzburg, wohnen 5 km von der Dienststelle in einer anderen Gemeinde, fahren dreimal pro Woche
hin, öffentliche Verkehrsmittel sind zumutbar und eine Jahreskarte kostet 500 €. Haben Sie Anspruch auf einen Fahrtkostenzuschuss, wenn Sie
ihn beantragen und kein Jobticket bekommen?
    **Antwort:** Ja, in Höhe von 35 % der Jahreskarte, monatlich 14,60 € (§ 191 Abs 6 und 8 MBG). Die Dienstgeberin kann Sie stattdessen
    mit einem Jobticket unterstützen, dann gibt es keinen Zuschuss. -/
theorem frage_sbg_fahrtkostenzuschuss :
    zuschussProzent ⟨2027, 1, 1⟩ musterWeg = some 35 ∧ zuschussMonat 35 50000 = 1460 := by decide

/-- **Frage:** Sie sind am 15. März 2002 in den Magistratsdienst der Stadt Salzburg eingetreten, ohne anrechenbare Vordienstzeiten. Müssen Sie
zum 25. Dienstjubiläum sicher eine Zuwendung bekommen?
    **Antwort:** Das ist offen. Das Gesetz sagt, die Stadt kann sie gewähren; zum gleich lautenden Bundesrecht verlangt der Verwaltungsgerichtshof,
    sie grundsätzlich zu geben, außer bei Unwürdigkeit. Wird sie gewährt, sind es zwei Monatsbezüge, ausgezahlt mit dem Bezug für Juli 2027
    (§ 192 Abs 1 und 5 MBG). -/
theorem frage_sbg_jubilaeum :
    termin ⟨2002, 3, 15⟩ 25 = some (2027, 7) ∧ jubilaeum ⟨2027, 7, 1⟩ 300 25 none = .kannGewaehrtWerden 200 := by decide

end AustrianLawLean.Fragen.SbgMBGAbfertigung
