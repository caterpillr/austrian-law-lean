import AustrianLawLean.HeizKG.Verfahren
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
    **Antwort:** Ja, für Abrechnungsperioden, die ab dem 31. Dezember 2021 beginnen, gilt ohne Vereinbarung der
    Standard von 70 vH nach den Verbrauchsanteilen und 30 vH nach der versorgbaren Nutzfläche (§ 13 Abs 3 Z 2
    HeizKG); für Kälte sind es 90 vH. Für ältere Perioden gelten die zuletzt angewendeten Grundsätze (§ 29 Abs 10).
    Wenn das Gericht ausgesprochen hat, dass die Messung untauglich oder unwirtschaftlich ist (§ 5 Abs 2), wird zur
    Gänze nach der Nutzfläche aufgeteilt. -/
theorem frage_standard_aufteilung :
    verbrauchsprozent .heizungWarmwasser ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false false ⟨none, none, none⟩ none = some 70 ∧
    verbrauchsprozent .kaelte ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false false ⟨none, none, none⟩ none = some 90 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true false ⟨none, none, none⟩ none = some 0 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ false false ⟨some 60, none, none⟩ none = some 60 := by
  decide

open HeizKG.Aufteilung in
/-- **Frage:** Alle Abnehmer und der Abgeber unterschreiben schriftlich, dass künftig 90 vH der Heizkosten nach dem
    Verbrauch verteilt werden. Gilt das ab der nächsten Abrechnungsperiode (ab 2025)?
    **Antwort:** Nein, für Heizung und Warmwasser sind höchstens 85 vH nach dem Verbrauch zulässig
    (§ 10 Abs 1 HeizKG); mit 80 vH wäre die Vereinbarung wirksam (§ 13 Abs 1). Anderes gilt für den Arbeitspreis bei
    einer Versorgung nach § 4 Abs 2 (§ 10 Abs 2). -/
theorem frage_neunzig_prozent :
    verbrauchsprozent .heizungWarmwasser ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false false ⟨none, none, none⟩ (some ⟨90, true, true, true⟩) ≠ some 90 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false false ⟨none, none, none⟩ (some ⟨80, true, true, true⟩) = some 80 := by
  decide

/-! ## Abrechnung und Einwendungen -/

open HeizKG.Abrechnung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Die Abrechnungsperiode war das Kalenderjahr 2026. Die Abrechnung liegt erstmals am 15. Juli 2027
    zur Einsicht auf. Ist das noch rechtzeitig?
    **Antwort:** Nein, die Abrechnung muss spätestens sechs Monate nach Ablauf der Periode gelegt sein, also bis
    30. Juni 2027; maßgeblich ist der Beginn der Auflagefrist (§ 17 Abs 1 HeizKG). -/
theorem frage_abrechnung_spaet :
    rechtzeitig (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 7, 15⟩ = .nein ∧
    rechtzeitig (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = .ja := by
  decide

open HeizKG.Abrechnung AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Die Abrechnung wurde am 30. Juni 2027 gelegt. Ich schicke am 20. Dezember 2027 einen Brief mit
    meinen Einwendungen samt Begründung. Verhindert das, dass die Abrechnung als genehmigt gilt?
    **Antwort:** Ja, Einwendungen müssen spätestens sechs Monate nach der Rechnungslegung schriftlich und
    begründet erhoben werden (§ 24 HeizKG); der 20. Dezember liegt innerhalb dieser Frist. -/
theorem frage_einwendung :
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 20⟩) true ⟨2027, 12, 20⟩ = .nichtGenehmigt := by
  decide

open HeizKG.Abrechnung in
/-- **Frage:** Die Hausverwaltung legt keine Heizkostenabrechnung. Kann ich gegen die Hausverwaltung vorgehen?
    **Antwort:** Als Wohnungseigentümer ja: Der Verwalter muss den Wohnungseigentümern die Heizkosten selbst abrechnen
    (§ 20 Abs 3 WEG 2002, OGH 5 Ob 39/18y), und der Antrag geht gleich an das Gericht, auch wo es eine Schlichtungsstelle
    gibt (RS0132061). Sonst nein: Nach dem HeizKG trifft die Pflicht nur den Abgeber der Wärme (RS0111294). Ist die
    Eigentümergemeinschaft selbst Abgeber (sie übernimmt Wärme und gibt sie im eigenen Namen weiter), kann der Antrag
    auch gegen sie gerichtet werden (RS0111295); dafür ist in Gemeinden mit Schlichtungsstelle zuerst diese anzurufen
    (§ 25 Abs 2 HeizKG mit § 39 MRG). -/
theorem frage_verwalter :
    istAdressat .verwalter true true = true ∧ istAdressat .verwalter true false = false ∧
    istAdressat .eigentuemergemeinschaft true true = true ∧
    HeizKG.Verfahren.kompetenz (.ausAbs1 .legung) "Leopoldstadt" true false true = some (.bezirksgericht "Leopoldstadt") ∧
    HeizKG.Verfahren.kompetenz (.ausAbs1 .legung) "Leopoldstadt" true false false = some .schlichtungsstelle := by
  decide

end AustrianLawLean.Fragen.Heizkosten
