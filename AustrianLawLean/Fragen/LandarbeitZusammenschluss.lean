import AustrianLawLean.LAG.Arbeitgeberzusammenschluss
import AustrianLawLean.LAG.Behoerden
import AustrianLawLean.LAG.Uebergang

/-!
# Fragen: Arbeitgeberzusammenschlüsse, Koalitionsfreiheit, Strafen und Übergang in Land- und Forstwirtschaft

Beispielfragen an die Module `LAG/` zu den §§ 415 bis 431 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitZusammenschluss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.LAG

/-! ## Arbeitgeberzusammenschlüsse -/

/-- **Frage:** Ich bin bei einem Arbeitgeberzusammenschluss von Höfen in Österreich beschäftigt. Darf er mich zu einem Mitgliedshof schicken, der zwei Bezirke vom Sitz entfernt liegt, wenn kein Kollektivvertrag etwas anderes sagt?
    **Antwort:** Nein. Beschäftigt werden dürfen Sie nur in Mitgliedsbetrieben im selben oder in einem angrenzenden politischen Bezirk (§ 415 Abs 8 LAG). Ein Kollektivvertrag könnte davon abweichen. Beim Klein-Zusammenschluss (höchstens fünf Betriebe als Gesellschaft bürgerlichen Rechts) zählen statt der Bezirke die Gemeinden. -/
theorem frage_agz_einsatzort : Arbeitgeberzusammenschluss.lag_agzEinsatzort .sonst false = nein := by decide

/-- **Frage:** Bei meinem Arbeitgeberzusammenschluss in Österreich gibt es im Februar keine Arbeit, obwohl ich nachweislich arbeiten will. Steht mir der Lohn für die vereinbarten 40 Wochenstunden trotzdem zu?
    **Antwort:** Ja. Wenn Sie nachweislich bereit sind und nicht oder nur teilweise beschäftigt werden können, gebührt das Entgelt auf Basis der vereinbarten Arbeitszeit (§ 417 Abs 8 LAG). -/
theorem frage_agz_stehzeit : Arbeitgeberzusammenschluss.lag_agzStehzeit true 0 40 = some 40 := by decide

/-- **Frage:** Ich arbeite für einen Klein-Arbeitgeberzusammenschluss zweier Höfe in Österreich. Die beiden gaben widersprechende Anweisungen, und wegen meines Verhaltens dabei bekam ich am 7. Juni 2027 die Kündigung. Reicht eine Anfechtung beim Gericht am 21. Juni?
    **Antwort:** Ja. Sie haben zwei Wochen ab Zugang der Kündigung, also bis 21. Juni 2027 (§ 416 Abs 7 LAG). Gibt das Gericht der Anfechtung statt, ist die Kündigung unwirksam. -/
theorem frage_agz_anfechtung :
    Arbeitgeberzusammenschluss.lag_kleinAgzAnfechtung true ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ = ja ∧
    Arbeitgeberzusammenschluss.lag_kleinAgzAnfechtung true ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ = nein := by decide +kernel

/-! ## Koalitionsfreiheit und Strafen -/

/-- **Frage:** Ich bin Landarbeiter auf einem Gutsbetrieb in Österreich und will mit Kollegen eine Gewerkschaftsgruppe gründen. Mein Chef droht mir deshalb. Darf er das?
    **Antwort:** Nein. Jede Beeinträchtigung der Koalitionsfreiheit ist verboten (§ 423 LAG). Für land- und forstwirtschaftliche Angestellte gilt diese Bestimmung des Landarbeitsgesetzes nicht. -/
theorem frage_agz_koalition :
    Behoerden.lag_koalitionsfreiheit ⟨2027, 6, 7⟩ ⟨true, ja, false, .privat, false, .keine, false, ja⟩ true = .verboten := by decide +kernel

/-- **Frage:** Mein Arbeitgeber in Österreich verstößt gegen die Vorschriften zur Arbeitszeit, und für den Verstoß gibt es keine strengere Strafe in einem anderen Gesetz. Bekommt er die Geldstrafe nach dem Landarbeitsgesetz?
    **Antwort:** Offen. Der Wortlaut bestraft nach § 424 Abs 1 LAG nur, wenn eine strengere Strafe droht, während die übrigen Absätze das Gegenteil sagen. Vermutlich fehlt das Wort ‚nicht‘, und zwar schon im Bundesgesetzblatt. Der Strafrahmen wäre 150 bis 1.100 Euro. -/
theorem frage_agz_strafe :
    Behoerden.lag_abs1Anwendbar false nein = nein ∧ Behoerden.lag_abs1Anwendbar true nein = ja ∧
    Behoerden.lag_strafrahmen .abs1 false = (15000, 110000) := by decide

/-- **Frage:** Ich bin Betriebsrätin eines Forstbetriebs in Österreich. Der Chef hat am 2. März 2026 Rechte des Betriebsrats verletzt, deren Verletzung nach § 424 Abs 3 LAG strafbar ist, und wir wissen seit diesem Tag, wer das war. Können wir noch am 14. April einen Strafantrag stellen?
    **Antwort:** Nein. Der Antrag muss binnen sechs Wochen ab Kenntnis von Übertretung und Täter eingebracht werden, hier bis 13. April 2026 (§ 424 Abs 4 LAG). -/
theorem frage_agz_strafantrag :
    Behoerden.lag_strafantrag AustrianLawLean.AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 4, 14⟩) none = some false := by
  decide +kernel

/-! ## Übergang -/

/-- **Frage:** Ich habe vor Juli 2021 auf einem Hof in Österreich Ansprüche nach der alten Landarbeitsordnung erworben. Sind sie mit dem neuen Landarbeitsgesetz weggefallen?
    **Antwort:** Nein. Bis 30. Juni 2021 erworbene Ansprüche bleiben aufrecht (§ 428 Abs 1 LAG). Ob sie inzwischen verjährt sind, sagt diese Bestimmung nicht. -/
theorem frage_agz_altanspruch : Uebergang.lag_anspruchBleibt ⟨2021, 6, 30⟩ = ja := by decide +kernel

end AustrianLawLean.Fragen.LandarbeitZusammenschluss
