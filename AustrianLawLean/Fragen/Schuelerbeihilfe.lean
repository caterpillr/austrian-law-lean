import AustrianLawLean.SchBG.Anspruch
import AustrianLawLean.SchBG.Hoehe
import AustrianLawLean.SchBG.Besondere

/-!
# Fragen: Schülerbeihilfe

Beispielfragen an die Module zum Schülerbeihilfengesetz 1983 (`SchBG/Anspruch.lean`, `SchBG/Hoehe.lean`,
`SchBG/Besondere.lean`). Beträge für das Schuljahr 2026/27. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schuelerbeihilfe

/-! ## Schülerbeihilfe -/

open SchBG.Anspruch in
/-- **Frage:** Meine Tochter geht in die 9. Schulstufe einer Handelsakademie und wohnt unter der Woche im Internat, weil der tägliche Schulweg nicht zumutbar ist und es keine näher gelegene Handelsakademie mit Platz gab. Wir sind bedürftig. Bekommt sie Schulbeihilfe?
    **Antwort:** Nein, Schulbeihilfe gibt es erst ab der 10. Schulstufe (§ 9 Abs 1 SchBG); Heimbeihilfe samt Fahrtkostenbeihilfe gibt es schon ab der 9. Schulstufe (§ 11 Abs 1, § 11a). Annahme: Der Weg ist nicht zumutbar (Wertung `ja`). -/
theorem frage_neunte_schulstufe : grund (hakSchuelerin 9) = ⟨.nein, .ja, .ja⟩ := by decide

open SchBG.Hoehe in
/-- **Frage:** Wir haben den Antrag auf Schulbeihilfe für unseren Sohn (10. Schulstufe, 1 895 Euro im Jahr) erst im Jänner gestellt. Bekommt er trotzdem die ganze Schulbeihilfe?
    **Antwort:** Nein, nur sechs Zehntel, also 1 137 Euro: Voll gebührt die Beihilfe nur bei einem Antrag bis Ende Dezember; sonst entfallen die Monate vor dem Antrag (§ 18 Abs 3 SchBG). Annahme (Lesart): Der Antragsmonat zählt mit, das Unterrichtsjahr hat die zehn Monate September bis Juni. -/
theorem frage_antrag_jaenner :
    gebuehrendeZehntel (.imMonat 5) = 6 ∧ gebuehrendCent 1895 (.imMonat 5) = 113700 := by decide

open SchBG.Hoehe in
/-- **Frage:** Wir leben zusammen, unsere gemeinsame Bemessungsgrundlage nach § 12 Abs 9 und 10 SchBG beträgt 30 000 Euro. Bekommt unser Sohn (nur Schulbeihilfe, kein eigenes Einkommen, kein Erhöhungsgrund) Schulbeihilfe?
    **Antwort:** Nein. Die zumutbare Unterhaltsleistung (§ 12 Abs 6) beträgt 4 137,90 Euro, ihre Hälfte ist mehr als der Grundbetrag von 1 895 Euro. Lebten die Eltern getrennt und hätte jeder 15 000 Euro, wären es 1 326 Euro, weil jeder Elternteil seine eigene Staffel hat. -/
theorem frage_eltern_dreissigtausend :
    ergebnis betraege2026 (elternFall .schul 3000000) = .keineBeihilfe ∧
    ergebnis betraege2026 { elternFall .schul 0 with eltern := .getrennt 1500000 1500000 } = .beihilfe 1326 := by
  decide +kernel

open SchBG.Anspruch in
/-- **Frage:** Ich habe meinen Job aufgegeben, um die Abendschule (HAK für Berufstätige) zu machen. Mein Mann arbeitet weiter. Zählt sein Einkommen bei der Schulbeihilfe?
    **Antwort:** Ja. Nach VwGH 98/10/0380 (zur Fassung 1994, für die geltende Fassung Anwendung) bleiben die Einkünfte des Ehegatten nur außer Betracht, wenn auch er seine Berufstätigkeit aufgegeben hat (§ 3 Abs 6 SchBG); die eigenen Erwerbseinkünfte der Schülerin oder des Schülers zählen nicht, wenn die Erwerbstätigkeit vor der ersten Zuerkennung von Schul- oder Heimbeihilfe für mindestens ein Jahr zur Aufnahme des Schulbesuchs aufgegeben wurde (Annahme: so war es, Zweck als Wertung `ja`). -/
theorem frage_ehegatte_arbeitet_weiter :
    einkuenfteZaehlen ⟨true, .ja, true⟩ ⟨false, .nein, false⟩ = (.nein, .ja) := by decide

open SchBG.Anspruch in
/-- **Frage:** Ich habe mich acht volle Jahre selbst erhalten (Selbsterhalter nach § 12 Abs 2 Z 2 SchBG) und beginne mit 38 Jahren und 6 Monaten eine Schule. Bin ich zu alt für Schülerbeihilfe?
    **Antwort:** Nein. Die Altersgrenze von 35 Jahren erhöht sich für jedes volle Jahr Selbsterhalt über vier Jahre um ein Jahr, hier auf 39 Jahre (§ 2 Z 2 lit. a); mit 39 wäre es zu spät. Höchstens steigt sie auf 40 Jahre: die fünf Jahre gelten für Selbsterhalt und Kinderbetreuung zusammen (Lesart, gestützt auf die Erläuterungen, 2411 d.B. XXIV. GP: „35 bzw. max. 40 Jahre“). -/
theorem frage_altersgrenze_selbsterhalter :
    altersgrenzeEingehalten ⟨38 * 12 + 6, true, 8, 0⟩ = true ∧
    altersgrenzeEingehalten ⟨39 * 12, true, 8, 0⟩ = false := by decide

open SchBG.Besondere in
/-- **Frage:** Ich bereite mich ohne Bezüge auf die Reifeprüfung an einer höheren Schule für Berufstätige vor und bekomme 900 Euro Leistung vom AMS. Die besondere Schulbeihilfe wäre 1 200 Euro im Monat. Bekomme ich sie neben der AMS-Leistung in voller Höhe?
    **Antwort:** Nein. Die besondere Schulbeihilfe sinkt um das, was die AMS-Leistung die Hälfte der Beihilfe (600 Euro) übersteigt, also um 300 Euro auf 900 Euro (§ 10 Abs 5 SchBG); zusammen bleiben 1 800 Euro im Monat. Für jede AMS-Leistung zwischen 600 und 1 800 Euro bleibt die Summe bei 1 800 Euro (`ams_ueber_der_haelfte`). Annahme: Die Voraussetzungen des § 10 Abs 1 liegen vor (höhere Schule für Berufstätige, Beurlaubung ohne Bezüge oder Einstellung der Berufstätigkeit zur Vorbereitung auf die abschließende Prüfung, mindestens ein Jahr Selbsterhalt durch Berufstätigkeit). -/
theorem frage_besondere_ams :
    voraussetzungenAbs1 true true true = true ∧
    nachAms 120000 90000 = 90000 ∧ nachAms 120000 90000 + 90000 = 180000 ∧
    nachAms 120000 150000 + 150000 = 180000 := by decide

open SchBG.Hoehe in
/-- **Frage:** Unser Sohn (10. Schulstufe, nur Schulbeihilfe, kein eigenes Einkommen) ist ein erheblich behindertes Kind im Sinne des Familienlastenausgleichsgesetzes 1967. Wir leben zusammen, unsere gemeinsame Bemessungsgrundlage beträgt 30 000 Euro. Bekommt er Schulbeihilfe?
    **Antwort:** Ja, 914 Euro im Schuljahr 2026/27. Ohne die Behinderung bekäme er bei 30 000 Euro nichts. Die Erhöhung nach § 12 Abs 3 SchBG (2 176 Euro „insgesamt“) zählt bei der Schulbeihilfe allein zur Hälfte (§ 12 Abs 1): 1 895 + 1 088 Euro, davon geht die Hälfte der zumutbaren Unterhaltsleistung der Eltern ab (4 137,90 Euro nach § 12 Abs 6), es bleiben 914,05 Euro, gerundet 914 Euro. Die Schulbeihilfe endet für ihn erst bei einer Bemessungsgrundlage über 37 308,40 Euro statt über 28 604,40 Euro. Annahmen: Der Anspruch dem Grunde nach besteht (§§ 1a, 2, 9), es liegt kein Erhöhungsgrund nach § 12 Abs 2 vor, er ist nicht verheiratet. -/
theorem frage_behindertes_kind :
    ergebnis betraege2026 { elternFall .schul 3000000 with behindert := true } = .beihilfe 914 ∧
    ergebnis betraege2026 (elternFall .schul 3000000) = .keineBeihilfe ∧
    ergebnis betraege2026 { elternFall .schul 3730841 with behindert := true } = .keineBeihilfe := by
  decide +kernel

open SchBG.Anspruch in
/-- **Frage:** Unsere Tochter besucht die 10. Schulstufe einer Handelsakademie als außerordentliche Schülerin, wohnt auswärts und wir sind bedürftig. Bekommt sie Schul- oder Heimbeihilfe?
    **Antwort:** Nein, wenn sie nicht nur wegen mangelnder Kenntnis der Unterrichtssprache oder wegen der Zulassung zu einer Einstufungs- oder Aufnahmsprüfung außerordentliche Schülerin ist: Schulbeihilfe und Heimbeihilfe gebühren für den Besuch „als ordentlicher Schüler“ (§ 9 Abs 1, § 11 Abs 1 SchBG), und nur in diesen drei Fällen sind außerordentliche Schüler ordentlichen gleichgestellt (§ 1b Abs 4). Ohne Heimbeihilfe gibt es auch keine Fahrtkostenbeihilfe (§ 11a). Das gilt auch, wenn die übrigen Voraussetzungen noch nicht gewertet sind (`grund_feststehender_mangel`). Annahme: Keiner der drei Fälle des § 1b Abs 4 liegt vor. -/
theorem frage_ausserordentliche_schuelerin :
    grund { hakSchuelerin 10 with ordentlicherSchueler := false } = ⟨.nein, .nein, .nein⟩ := by decide

end AustrianLawLean.Fragen.Schuelerbeihilfe
