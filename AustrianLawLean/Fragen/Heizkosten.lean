import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.HeizKG.Abrechnung
import AustrianLawLean.HeizKG.Verhaeltnis

/-!
# Fragen: Heizkosten

Beispielfragen an die Module von AP 49. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Heizkosten

/-! ## Heizkosten im Mehrparteienhaus -/

open HeizKG.Aufteilung in
/-- **Frage:** In unserem Haus mit drei Wohnungen heizt eine gemeinsame Heizung mit Zählern. Gilt für die
    Abrechnung das Heizkostenabrechnungsgesetz?
    **Antwort:** Nein, das HeizKG gilt für Gebäude und wirtschaftliche Einheiten mit mindestens vier
    Nutzungsobjekten (§ 3 Abs 1 HeizKG); bei vier Wohnungen würde es gelten. -/
theorem frage_drei_wohnungen :
    geltung 3 true true false ≠ .gilt ∧ geltung 4 true true false = .gilt := by
  decide

open HeizKG.Aufteilung in
/-- **Frage:** In unserem Haus mit acht Wohnungen haben wir nichts über die Aufteilung der Heizkosten
    vereinbart. Werden 70 vH der Energiekosten nach dem Verbrauch aufgeteilt?
    **Antwort:** Ja, ohne Vereinbarung gilt der Standard von 70 vH nach den Verbrauchsanteilen und 30 vH
    nach der versorgbaren Nutzfläche (§ 13 Abs 3 Z 2 HeizKG); für Kälte sind es 90 vH. -/
theorem frage_standard_aufteilung :
    verbrauchsprozent .heizungWarmwasser none = 70 ∧ verbrauchsprozent .kaelte none = 90 := by
  decide

open HeizKG.Aufteilung in
/-- **Frage:** Alle Wohnungseigentümer und die Hausverwaltung unterschreiben schriftlich, dass künftig 90 vH der
    Heizkosten nach dem Verbrauch verteilt werden. Gilt das ab der nächsten Abrechnungsperiode?
    **Antwort:** Nein, für Heizung und Warmwasser sind höchstens 85 vH nach dem Verbrauch zulässig
    (§ 10 Abs 1 HeizKG); mit 80 vH wäre die Vereinbarung wirksam. -/
theorem frage_neunzig_prozent :
    verbrauchsprozent .heizungWarmwasser (some { prozent := 90 }) ≠ 90 ∧
    verbrauchsprozent .heizungWarmwasser (some { prozent := 80 }) = 80 := by
  decide

/-! ## Abrechnung und Einwendungen -/

open HeizKG.Abrechnung in
/-- **Frage:** Die Abrechnungsperiode war das Kalenderjahr 2026. Die Abrechnung liegt erstmals am 15. Juli 2027
    zur Einsicht auf. Ist das noch rechtzeitig?
    **Antwort:** Nein, die Abrechnung muss spätestens sechs Monate nach Ablauf der Periode gelegt sein, also bis
    30. Juni 2027; maßgeblich ist der Beginn der Auflagefrist (§ 17 Abs 1 HeizKG). -/
theorem frage_abrechnung_spaet :
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 7, 15⟩ = false ∧ rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = true := by
  decide

open HeizKG.Abrechnung in
/-- **Frage:** Die Abrechnung wurde am 30. Juni 2027 gelegt. Ich schicke am 20. Dezember 2027 einen Brief mit
    meinen Einwendungen samt Begründung. Verhindert das, dass die Abrechnung als genehmigt gilt?
    **Antwort:** Ja, Einwendungen müssen spätestens sechs Monate nach der Rechnungslegung schriftlich und
    begründet erhoben werden (§ 24 HeizKG); der 20. Dezember liegt innerhalb dieser Frist. -/
theorem frage_einwendung :
    genehmigung true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 20⟩) true = .nichtGenehmigt := by
  decide

open HeizKG.Abrechnung in
/-- **Frage:** Die Hausverwaltung legt keine Heizkostenabrechnung. Kann ich beim Gericht beantragen, dass die
    Hausverwaltung dazu verhalten wird?
    **Antwort:** Nein, nach der Rechtsprechung des OGH trifft die Pflicht zur Abrechnung nur den Abgeber
    (RS0111294), nicht den Verwalter; ist die Eigentümergemeinschaft selbst Abgeber (sie übernimmt Wärme
    und gibt sie im eigenen Namen weiter), richtet sich der Antrag gegen sie (RS0111295). -/
theorem frage_verwalter :
    istAdressat .verwalter true = false ∧ istAdressat .eigentuemergemeinschaft true = true := by
  decide

end AustrianLawLean.Fragen.Heizkosten
