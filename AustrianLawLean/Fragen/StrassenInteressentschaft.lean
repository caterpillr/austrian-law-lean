import AustrianLawLean.TirStrG.Interessentschaft
import AustrianLawLean.TirStrG.Bewilligung

/-!
# Fragen: Straßeninteressentschaft, Straßenbaubewilligung und Erhaltung in Tirol

Beispielfragen an die Module `TirStrG.Interessentschaft` und `TirStrG.Bewilligung`. Tatsachen und Wertungen gibt der Aufrufer an.
Stand: Tiroler Straßengesetz laut RIS am 30. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenInteressentschaft

open AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.TirStrG.Interessentschaft in
/-- **Frage:** Sie wohnen in Tirol das ganze Jahr an einem Weg, den eine Straßeninteressentschaft betreut und auf dem auch Fremde mit dem Auto fahren dürfen. Muss die
    Gemeinde mindestens die Hälfte der Straßenkosten mittragen?
    **Antwort:** Ja, mindestens 50 Prozent. Dürfen mit Kraftfahrzeugen nur die Interessenten fahren, sind es mindestens 30 Prozent (§ 18 Abs 1 Tiroler Straßengesetz). -/
theorem frage_tir_gemeindebeitrag :
    mindestbeitragProzent ⟨2026, 12, 1⟩ true false = some 50 ∧ mindestbeitragProzent ⟨2026, 12, 1⟩ true true = some 30 := by decide

open AustrianLawLean.TirStrG.Interessentschaft in
/-- **Frage:** Sechs von zehn Anliegern in Tirol, auf die 75 Prozent der Beitragsanteile entfallen, wollen eine Straßeninteressentschaft. Reicht diese Zustimmung allein?
    **Antwort:** Nein, allein nicht. Die Mehrheit ist zwar erreicht, aber dazu muss ein Interessent den Antrag stellen und die Straße die nötige Verkehrsbedeutung haben und allen Vorteil bringen.
    Eine Landes- oder Gemeindestraße kann nicht Interessentenstraße werden (§§ 16 Abs 4, 20 Abs 3 Tiroler Straßengesetz). -/
theorem frage_tir_mehrheit : aufAntragZuBilden ⟨2026, 12, 1⟩ true false ja ja 10 6 7500 = some ja ∧ aufAntragZuBilden ⟨2026, 12, 1⟩ true false nein ja 10 6 7500 = some nein := by decide

open AustrianLawLean.TirStrG.Interessentschaft in
/-- **Frage:** Sie haben 1.000 Euro Baubeitrag bezahlt und sind drei Jahre und einen Tag später aus der Tiroler Straßeninteressentschaft ausgeschieden. Bekommen Sie etwas zurück?
    **Antwort:** Ja, einen angemessenen Teil, bei jährlich 10 Prozent Abschreibung zwischen 600 und 700 Euro. Ob das angebrochene vierte Jahr mitzählt, lässt das Gesetz offen (§ 26 Abs 4 Tiroler Straßengesetz). -/
theorem frage_tir_erstattung : erstattungCent 100000 ⟨2022, 5, 4⟩ ⟨2025, 5, 5⟩ = some (60000, 70000) := by decide +kernel

open AustrianLawLean.TirStrG.Interessentschaft in
/-- **Frage:** Die Versammlung Ihrer Tiroler Straßeninteressentschaft beginnt, aber nur 20 Prozent der Anteile sind da. Darf trotzdem abgestimmt werden?
    **Antwort:** Ja, aber nicht sofort: erst ab einer halben Stunde nach dem Beginn, wenn alle richtig eingeladen wurden und der Obmann oder Stellvertreter da ist. Vorher reicht das nicht (§ 28 Abs 5 Tiroler Straßengesetz). -/
theorem frage_tir_halbe_stunde :
    vollversammlungBeschlussfaehig ⟨2026, 12, 1⟩ true true 1000 1000 30 = some ja ∧ vollversammlungBeschlussfaehig ⟨2026, 12, 1⟩ true true 1000 1000 29 = some nein := by decide

open AustrianLawLean.TirStrG.Bewilligung in
/-- **Frage:** Eine Straßenbaubewilligung in Tirol ist seit dem 10. Juni 2026 rechtskräftig, verlängert wurde nicht. Ist sie am 11. Juni 2031 noch gültig, wenn nie begonnen wurde?
    **Antwort:** Nein, sie ist nach fünf Jahren ohne Baubeginn erloschen (§ 44 Abs 6 Tiroler Straßengesetz). Bei Verzögerung ohne Verschulden kann der Straßenverwalter eine Verlängerung um höchstens drei Jahre beantragen. -/
theorem frage_tir_bewilligung_erlischt :
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2031, 6, 11⟩ = some ja := by decide +kernel

open AustrianLawLean.TirStrG.Bewilligung in
/-- **Frage:** An einer Straße in Tirol wird ohne die nötige Bewilligung gebaut, und der Bescheid, der die Arbeiten untersagt, wurde dem Straßenverwalter am 10. Juni 2026 zugestellt. Kann er die Beseitigung noch abwenden, wenn er bis 10. Juli 2026 um die Bewilligung ansucht?
    **Antwort:** Ja, solange die Bewilligung nicht versagt wird. Ein Ansuchen erst am 11. Juli 2026 kommt zu spät (§ 48 Abs 1 Tiroler Straßengesetz). -/
theorem frage_tir_nachtraegliches_ansuchen :
    beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2026, 7, 10⟩) false ⟨2027, 1, 1⟩ = some nein ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2026, 7, 11⟩) false ⟨2027, 1, 1⟩ = some ja := by decide +kernel

open AustrianLawLean.TirStrG.Bewilligung in
/-- **Frage:** Darf eine Gemeinde oder ein anderer Straßenverwalter in Tirol im Winter einfach nicht räumen, weil es teuer ist?
    **Antwort:** Nein, teuer allein reicht nicht. Er darf nur, wenn die Straße außerdem kein dringendes öffentliches Verkehrsbedürfnis deckt und der Aufwand unverhältnismäßig hoch wäre (§ 46 Abs 3 Tiroler Straßengesetz). -/
theorem frage_tir_winterdienst : winterdienstVerzichtbar ⟨2026, 12, 1⟩ ja ja = some nein := by decide

end AustrianLawLean.Fragen.StrassenInteressentschaft
