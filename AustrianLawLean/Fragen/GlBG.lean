import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Belaestigung
import AustrianLawLean.GlBG.Rechtsfolgen
import AustrianLawLean.GlBG.Fristen
import AustrianLawLean.GlBG.Stellenausschreibung

/-!
# Fragen: Gleichbehandlungsgesetz (Bewerbung, Belästigung, Stellenausschreibung)

Beispielfragen an die Module von AP 192 (Lauf A): `GlBG/Tatbestaende.lean`, `GlBG/Belaestigung.lean`, `GlBG/Rechtsfolgen.lean`, `GlBG/Fristen.lean`, `GlBG/Stellenausschreibung.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GlBG

/-! ## Bewerbung -/

open GlBG.Tatbestaende in
/-- **Frage:** Ich bin 58 und wurde zum Vorstellungsgespräch nicht eingeladen, weil mein Alter über der Grenze lag, die der Betrieb für die Stelle gesetzt hat. Ist das verboten?
    **Antwort:** Offen, solange nicht entschieden ist, ob die Altersgrenze gerechtfertigt ist: Der Tatbestand der unmittelbaren Diskriminierung wegen des Alters bei der Begründung des Arbeitsverhältnisses ist erfüllt (§ 17 Abs 1 Z 1, § 19 Abs 1 GlBG), die Ausnahme des § 20 Abs 3 verlangt aber ein legitimes Ziel, Angemessenheit und ein erforderliches Mittel. Ist das Mittel ungeeignet, ist die Ablehnung verboten (so entschied der OGH in 6 Ob 246/10k für die Altersgrenze 55 bei einer Vertragsarztstelle); sind alle drei Voraussetzungen gegeben, greift die Ausnahme. Das Modell sagt `offen`, nicht „zulässig“. -/
theorem frage_alter_bewerbung :
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja } = .offen .rechtfertigung ∧
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .alter .ja .ja .nein } = .verboten .unmittelbar ∧
    pruefe { merkmal := .alter, bereich := .begruendung, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja, wenigerGuenstig := .ja,
             aufGrundDesMerkmals := .ja, ausnahme := .alter .ja .ja .ja } = .ausnahmeGreift .alter := by
  decide

open GlBG.Rechtsfolgen in
/-- **Frage:** Ich hätte die Stelle bei fairer Auswahl bekommen, mein Monatsentgelt wäre 2 400 Euro gewesen. Was kann ich verlangen?
    **Antwort:** Ja, mindestens zwei Monatsentgelte, also 4 800 Euro (§ 12 Abs 1 Z 1, § 26 Abs 1 Z 1 GlBG); 4 799,99 Euro wären zu wenig. Kann der Arbeitgeber dagegen nachweisen, dass der Schaden nur darin besteht, dass die Bewerbung nicht berücksichtigt wurde, sind es bis 500 Euro. Wird nichts davon festgestellt, nennt das Gesetz keinen Betrag. -/
theorem frage_betrag_bewerbung :
    einstellung .ja .nein 240000 = .mindestens 480000 ∧ imRahmen (einstellung .ja .nein 240000) 480000 = .ja ∧
    imRahmen (einstellung .ja .nein 240000) 479999 = .nein ∧ einstellung .nein .ja 240000 = .hoechstens 50000 ∧
    einstellung .nein .nein 240000 = .nichtBeziffert := by
  decide

open GlBG.Rechtsfolgen in
/-- **Frage:** Muss ich vor Gericht beweisen, dass ich wegen meines Alters oder Geschlechts nicht genommen wurde?
    **Antwort:** Nein, nur glaubhaft machen: Gelingt das, muss die Beklagte beweisen, dass ein anderes Motiv wahrscheinlicher ausschlaggebend war oder eine Ausnahme vorliegt (§ 12 Abs 12, § 26 Abs 12 GlBG); misslingt ihr der Beweis, ist die Diskriminierung festgestellt. Gelingt schon die Glaubhaftmachung nicht, ist sie nicht festgestellt (das sagt nichts darüber, ob das Verhalten sonst in Ordnung war). -/
theorem frage_beweislast :
    beweislast .ja .nein = .festgestellt ∧ beweislast .ja .ja = .nichtFestgestellt ∧ beweislast .nein .nein = .nichtFestgestellt ∧
    beweislast .ja .offen = .offen := by
  decide

/-! ## Belästigung -/

open GlBG.Fristen GlBG.Rechtsfolgen in
/-- **Frage:** Ein Kollege hat mich am 10. Dezember 2026 sexuell belästigt. Bis wann kann ich klagen, und was bekomme ich mindestens, wenn der Schaden nicht nur Geld betrifft?
    **Antwort:** Ja, Sie können bis zum 10. Dezember 2029 klagen (drei Jahre, § 15 Abs 1 GlBG), bei geschlechtsbezogener Belästigung nur ein Jahr (bis 10. Dezember 2027); am Tag danach ist es zu spät. Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, gebühren angemessen, mindestens aber 1 000 Euro (§ 12 Abs 11 GlBG); das Modell gibt für 999,99 Euro angemessene Entschädigung 1 000 Euro. -/
theorem frage_belaestigung_frist :
    (Fristart.belaestigung .sexuell).frist = some (.monate 36) ∧ (Fristart.belaestigung .geschlechtsbezogen).frist = some (.monate 12) ∧
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 (.monate 36) ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2029 12 10) = true ∧
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 (.monate 36) ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2029 12 11) = false ∧
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 (.monate 12) ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2027 12 10) = true ∧
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 (.monate 12) ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2027 12 11) = false ∧
    entschaedigungBelaestigung 99999 = 100000 := by
  decide

open GlBG.Rechtsfolgen in
/-- **Frage:** Haftet auch mein Arbeitgeber, wenn mich ein Kollege belästigt hat?
    **Antwort:** Nein, nicht allein deshalb: Der Anspruch auf Ersatz richtet sich nach § 12 Abs 11 GlBG gegen den Belästiger, gegen den Arbeitgeber nur, wenn er selbst belästigt hat oder schuldhaft keine angemessene Abhilfe geschaffen hat (§ 6 Abs 1 Z 1 und 2). Wer wegen unterlassener Abhilfe haftet, haftet neben dem Belästiger; ob die Abhilfe angemessen war, ist eine Wertung, die offen bleiben kann. -/
theorem frage_haftung_arbeitgeber :
    anspruchGegenArbeitgeber .durchDritteImArbeitsverhaeltnis = .nein ∧ anspruchGegenArbeitgeber .unterlassenAbhilfe = .ja ∧
    anspruchGegenArbeitgeber .durchArbeitgeber = .ja := by
  decide

/-! ## Stellenausschreibung -/

open GlBG.Stellenausschreibung in
/-- **Frage:** Mein Arbeitgeber hat eine Hausmeisterstelle „nur für Männer“ ausgeschrieben, ohne Grund. Droht ihm gleich eine Geldstrafe?
    **Antwort:** Nein, nicht sofort: Auf Antrag einer Stellenwerberin oder der Gleichbehandlungsanwaltschaft wird der Arbeitgeber beim ersten Verstoß ermahnt und erst bei weiteren Verstößen mit Geldstrafe bis 360 Euro bestraft (§ 10 Abs 3 GlBG); ohne Antrag wird nicht bestraft. Ein Arbeitsvermittler wird für dieselbe Ausschreibung schon beim ersten Mal auf Antrag mit Geldstrafe bis 360 Euro bestraft (§ 10 Abs 1). 360 Euro sind die Obergrenze, 360,01 Euro nicht mehr. -/
theorem frage_stellenausschreibung :
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .nein = .ermahnung ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .ja = .geldstrafeBis 36000 ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein false .nein = .keine .keinAntrag ∧
    sanktion .arbeitsvermittler .diskriminierendeAusschreibung .ja .nein true .nein = .geldstrafeBis 36000 ∧
    strafeZulaessig 36000 = true ∧ strafeZulaessig 36001 = false := by
  decide

end AustrianLawLean.Fragen.GlBG
