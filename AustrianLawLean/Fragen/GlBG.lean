import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Belaestigung
import AustrianLawLean.GlBG.Rechtsfolgen
import AustrianLawLean.GlBG.Fristen
import AustrianLawLean.GlBG.Stellenausschreibung
import AustrianLawLean.GlBG.Guetter
import AustrianLawLean.GlBG.GueterRechtsfolgen
import AustrianLawLean.GlBG.Verfassung

/-!
# Fragen: Gleichbehandlungsgesetz (Bewerbung, Belästigung, Stellenausschreibung, Güter und Dienstleistungen)

Beispielfragen an die Module von AP 192 (Lauf A): `GlBG/Tatbestaende.lean`, `GlBG/Belaestigung.lean`, `GlBG/Rechtsfolgen.lean`, `GlBG/Fristen.lean`, `GlBG/Stellenausschreibung.lean`; (Lauf B, Güter und Dienstleistungen): `GlBG/Guetter.lean`, `GlBG/GueterRechtsfolgen.lean`, `GlBG/Verfassung.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); wo das Modell offen lässt, beginnt die Antwort mit „Offen“. Keine Rechtsauskunft. Siehe README.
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

/-! ## Güter und Dienstleistungen, Wohnraum -/

open GlBG.Guetter GlBG.GueterRechtsfolgen in
/-- **Frage:** Ich inseriere meine Wohnung zur Vermietung mit dem Zusatz „nur Inländer“. Ist das ein Verstoß, und was droht mir?
    **Antwort:** Offen. Das Inserat ist nach § 36 GlBG nur verboten, wenn die Anknüpfung an die Staatsangehörigkeit als ethnische Zugehörigkeit gilt (§ 31 Abs 1); der Wortlaut nennt die Staatsangehörigkeit nicht, zwei Landesverwaltungsgerichte haben ein solches Inserat beanstandet (nicht bindend), ein Landesgericht hat 2025 zu einem Hauptwohnsitz-Tarif gesagt, Wohnort, Geburtsort oder Staatsangehörigkeit begründeten allein noch keine ethnische Herkunft, eine höchstgerichtliche Entscheidung gibt es im RIS nicht. Gilt sie als ethnische Zugehörigkeit und greift keine Ausnahme des § 36 (legitimes Ziel, Nahe- oder Vertrauensverhältnis), ist der Verstoß da; dann folgt nur auf Antrag eines Interessenten, der Gleichbehandlungsanwaltschaft oder der Regionalanwaltschaft beim ersten Verstoß eine Ermahnung und bei weiteren Geldstrafe bis 360 Euro (§ 37 Abs 1). Ohne Antrag keine Strafe. Ob eine private Vermietung überhaupt unter den Güterabschnitt fällt (nicht Privat- und Familienleben, § 30 Abs 3 Z 1), ist eine eigene Wertung; hier ist angenommen, dass sie darunter fällt. -/
theorem frage_wohnungsinserat :
    inseratSanktion (pruefe { grundfall (.staatsangehoerigkeit .offen) .gueterDienstleistungenWohnraum with ausnahme := .keine }) .nein .interessent .nein = .offen ∧
    inseratSanktion (pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .keine }) .nein .interessent .nein = .ermahnung ∧
    inseratSanktion (pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .keine }) .nein .interessent .ja = .geldstrafeBis 36000 ∧
    inseratSanktion (pruefe { grundfall (.staatsangehoerigkeit .ja) .gueterDienstleistungenWohnraum with ausnahme := .keine }) .nein .andere .nein = .keine .keinAntrag ∧
    inseratSanktion (pruefe { grundfall (.staatsangehoerigkeit .nein) .gueterDienstleistungenWohnraum with ausnahme := .keine }) .nein .interessent .nein = .keine .keinVerstoss := by
  decide

open GlBG.Guetter GlBG.GueterRechtsfolgen in
/-- **Frage:** Ein Lokal, das jedem offensteht, lässt mich wegen meiner ethnischen Zugehörigkeit nicht ein, andere Gäste schon. Ist das verboten, und was kann ich verlangen?
    **Antwort:** Ja, wenn das Lokal der Öffentlichkeit offensteht, die Behandlung weniger günstig ist und sie wegen der ethnischen Zugehörigkeit erfolgt, ist das eine unmittelbare Diskriminierung (§ 31 Abs 1, § 32 Abs 1 GlBG); die Ausnahme des § 33 gilt nur für das Geschlecht. Nach § 38 Abs 1 gebühren Ersatz des Vermögensschadens und eine Entschädigung für die persönliche Beeinträchtigung; das Gesetz nennt dafür **keinen Betrag** (Abs 7: wirksam, angemessen, abschreckend). Sie müssen die Diskriminierung nur glaubhaft machen; das Lokal muss dann beweisen, dass ein anderes Motiv wahrscheinlicher ist oder ein Rechtfertigungsgrund vorliegt (§ 38 Abs 3). -/
theorem frage_lokal_ethnische_zugehoerigkeit :
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with ausnahme := .keine } = .verboten .unmittelbar ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .ja } = .verboten .unmittelbar ∧
    Anspruchsgrundlage.verletzungGleichbehandlungsgebot.rahmen .ja = .nichtBeziffert ∧
    GlBG.Rechtsfolgen.imRahmen (Anspruchsgrundlage.verletzungGleichbehandlungsgebot.rahmen .ja) 30000 = .offen ∧
    GlBG.Rechtsfolgen.beweislast .ja .nein = .festgestellt := by
  decide

open GlBG.Guetter GlBG.GueterRechtsfolgen in
/-- **Frage:** Der Verkäufer in einem Geschäft beschimpft mich vor anderen Kunden wegen meiner ethnischen Zugehörigkeit. Was bekomme ich mindestens, und von wem?
    **Antwort:** Ja, sofern die Voraussetzungen erfüllt sind: Eine Belästigung liegt vor, wenn das Verhalten mit der ethnischen Zugehörigkeit zusammenhängt, unerwünscht ist, die Würde verletzt und ein feindseliges, entwürdigendes oder demütigendes Umfeld schafft (§ 35 Abs 1 GlBG). Soweit der Nachteil nicht nur Geld betrifft, gebühren angemessen, mindestens aber 1 000 Euro (§ 38 Abs 2); 999,99 Euro genügen nicht. Schuldner ist nach dem Wortlaut der Belästiger, also der Verkäufer; ob daneben das Geschäft haftet, regelt § 38 nicht (anders als im Arbeitsleben der Arbeitgeber nach § 12 Abs 11). -/
theorem frage_belaestigung_kunde :
    pruefeBelaestigung { form := .selbst, verhalten := .ja, wuerde := .ja, unerwuenscht := .ja, umfeld := .ja } = .liegtVor .selbst ∧
    Anspruchsgrundlage.belaestigung.rahmen .ja = .mindestens 100000 ∧
    GlBG.Rechtsfolgen.imRahmen (Anspruchsgrundlage.belaestigung.rahmen .ja) 100000 = .ja ∧
    GlBG.Rechtsfolgen.imRahmen (Anspruchsgrundlage.belaestigung.rahmen .ja) 99999 = .nein ∧
    Anspruchsgrundlage.belaestigung.schuldner = .belaestiger ∧ haftungAnbieter = .nichtGeregelt := by
  decide

open GlBG.GueterRechtsfolgen in
/-- **Frage:** Ich wurde am 10. Dezember 2026 in einem Geschäft belästigt. Bis wann muss ich klagen?
    **Antwort:** Offen. Der III. Teil des GlBG (§§ 30 bis 40c) nennt keine Klagefrist, obwohl § 38 Abs 4 und 5 von „den Fristen“ sprechen. Nach der **Lesart**, dass die allgemeine Verjährung des § 1489 ABGB gilt (drei Jahre ab Kenntnis von Schaden und Schädiger), wäre die Klage bis zum 10. Dezember 2029 rechtzeitig, am 11. Dezember 2029 nicht mehr; eine Entscheidung dazu wurde nicht gefunden. Beantragen Sie vorher eine Prüfung bei der Gleichbehandlungskommission, ist die Frist bis zur Zustellung des Ergebnisses gehemmt; danach bleiben nach § 38 Abs 5 mindestens drei Monate (bei kürzerer Frist nur diese). Bei Behinderung muss zuerst die Schlichtung stattfinden (§ 38 Abs 6). Wegen der Unsicherheit ist es sicherer, früh zu klagen. -/
theorem frage_klagefrist_guetter :
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 .imGesetzNichtGenannt ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2029 12 10) = .offen ∧
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2029 12 10) = .ja ∧
    rechtzeitig .abgb903 AVG.Fristen.kalender2026 .allgemeineVerjaehrung ⟨2026, 12, 10⟩ (AVG.Fristen.tagNr 2029 12 11) = .nein ∧
    restfristNachZustellung .allgemeineVerjaehrung = some (.monate 3) ∧
    klagbar .ja .nein = .nein ∧ klagbar .ja .ja = .ja := by
  decide

open GlBG.Guetter in
/-- **Frage:** Ein Fitnessstudio nimmt nur Frauen auf; ein Mann will Mitglied werden. Ist die Ablehnung verboten?
    **Antwort:** Offen, solange nicht entschieden ist, ob das Ziel rechtmäßig und das Mittel angemessen und erforderlich ist. Ein Angebot ausschließlich oder überwiegend für ein Geschlecht ist keine Diskriminierung, wenn es verhältnismäßig ist (§ 33 GlBG); sind beide Wertungen bejaht, greift die Ausnahme, ist eine verneint, ist die Ablehnung eine unmittelbare Diskriminierung wegen des Geschlechts. Die Ausnahme gilt nur für das Geschlecht, nicht für die ethnische Zugehörigkeit. -/
theorem frage_frauenfitness :
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .offen .ja } = .offen .rechtfertigung ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .ja } = .ausnahmeGreift .geschlechtergebunden ∧
    pruefe { grundfall (.direkt .geschlecht) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .nein } = .verboten .unmittelbar ∧
    pruefe { grundfall (.direkt .ethnischeZugehoerigkeit) .gueterDienstleistungenWohnraum with ausnahme := .geschlechtergebunden .ja .ja } = .verboten .unmittelbar := by
  decide

open GlBG.GueterRechtsfolgen in
/-- **Frage:** Ich klage wegen einer Diskriminierung beim Zugang zu einer Dienstleistung. Kann der Klagsverband mitmachen?
    **Antwort:** Ja, wenn Sie es verlangen: Der Klagsverband zur Durchsetzung der Rechte von Diskriminierungsopfern kann nach § 62 GlBG einem Rechtsstreit über Ansprüche nach dem GlBG als Nebenintervenient (§§ 17 bis 19 ZPO) beitreten. Ohne Ihr Verlangen nicht. Hat das Gericht ein Gutachten oder Prüfungsergebnis der Gleichbehandlungskommission, muss es sich damit befassen und ein abweichendes Urteil begründen (§ 61). -/
theorem frage_klagsverband :
    klagsverbandKannBeitreten true .ja = .ja ∧ klagsverbandKannBeitreten false .ja = .nein ∧
    begruendungspflicht true .ja = { befassen := true, abweichungBegruenden := .ja } := by
  decide

end AustrianLawLean.Fragen.GlBG
