import AustrianLawLean.KFG.Uebungsfahrten
import AustrianLawLean.KFG.Lehrfahrten
import AustrianLawLean.KFG.Fahrschulbewilligung
import AustrianLawLean.KFG.Fahrschulbetrieb
import AustrianLawLean.KFG.Schulfahrten
import AustrianLawLean.KFG.Zustaendigkeit

/-!
# Fragen: Fahren lernen, Fahrschule und Üben mit den Eltern

Alltagsfragen dazu, wer Ihnen in Österreich das Autofahren beibringen darf, wie Übungsfahrten mit Vater oder Mutter gehen und was eine Fahrschule offenlegen muss (§§ 108 bis 123 KFG). Die Antworten gelten im Modell (siehe Dateikopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FahrschuleUndUeben

open AustrianLawLean.KFG
open AustrianLawLean.Grundlagen (Datum)

open Fahrschulbewilligung in
/-- **Frage:** Darf mir eine Freundin auf der Straße das Autofahren beibringen, wenn sie nichts dafür verlangt?
    **Antwort:** Nein, solange Sie keinen Führerschein haben (§ 108 KFG). Auf öffentlichen Straßen in Österreich lernen Sie nur in der Fahrschule oder in einem der gesetzlichen Sonderfälle. Einer davon sind Übungsfahrten mit einem eingetragenen Begleiter. Dafür brauchen Sie eine Bewilligung der Behörde. -/
theorem frage_freundin_bringt_fahren_bei :
    unterrichtErlaubt .fuehrerscheinAusbildung .andere false = .nein ∧ unterrichtErlaubt .fuehrerscheinAusbildung .fahrschule true = .ja ∧ unterrichtErlaubt .fuehrerscheinAusbildung .sonderfall false = .ja := by decide

open Fahrschulbewilligung in
/-- **Frage:** Ich habe den Führerschein, bin aber zehn Jahre nicht gefahren. Darf mir ein Bekannter gegen Geld Fahrstunden geben?
    **Antwort:** Nein. Gegen Geld darf das in Österreich nur eine Fahrschule (§ 108 KFG). Ohne Bezahlung darf der Bekannte mit Ihnen üben, denn Sie haben ja schon einen Führerschein. -/
theorem frage_auffrischen_gegen_geld :
    unterrichtErlaubt .auffrischung .andere true = .nein ∧ unterrichtErlaubt .auffrischung .andere false = .ja ∧ unterrichtErlaubt .auffrischung .fahrschule true = .ja := by decide

open Uebungsfahrten in
/-- **Frage:** Meine Tochter wird am 10. Juni 2027 18. Ab wann dürfen wir zusammen für den Auto-Führerschein üben?
    **Antwort:** In Österreich ab 10. Dezember 2026, also sechs Monate vor dem 18. Geburtstag (§ 122 KFG). Vorher muss sie in der Fahrschule Theorie, Vorschulung und Grundschulung gemacht haben, und Sie beide die gemeinsame Einweisung. Losfahren dürfen Sie erst mit der Bewilligung der Behörde. Mit L17 geht es schon ab 15½. Begleitet dann unter 18 kein Erziehungsberechtigter mit, etwa nur ein Onkel, müssen die Erziehungsberechtigten der Fahrschule ihre Zustimmung vorlegen (§ 19 FSG). -/
theorem frage_ueben_ab_wann :
    bewerberErfuellt kind ⟨2026, 12, 9⟩ = .nein ∧ bewerberErfuellt kind ⟨2026, 12, 10⟩ = .ja ∧ bewerberErfuellt { kind with fahrschulteilFertig := false } ⟨2026, 12, 10⟩ = .nein ∧
    bewerberErfuellt { kind with einweisungMitBegleiter := false } ⟨2026, 12, 10⟩ = .nein ∧ fahrtRichtig { fahrtBeispiel with bewilligtBis := none } = false ∧
    altGenug { kind with art := .l17, geburt := ⟨2011, 6, 10⟩ } ⟨2026, 12, 9⟩ = .nein ∧ altGenug { kind with art := .l17, geburt := ⟨2011, 6, 10⟩ } ⟨2026, 12, 10⟩ = .ja ∧
    zustimmungGeklaert { kind with art := .l17, geburt := ⟨2011, 6, 10⟩ } [onkel] ⟨2026, 12, 10⟩ = .offen ∧ zustimmungGeklaert { kind with art := .l17, geburt := ⟨2011, 6, 10⟩ } [mutter] ⟨2026, 12, 10⟩ = .ja ∧
    zustimmungGeklaert { kind with art := .l17, geburt := ⟨2011, 6, 10⟩, zustimmung := true } [onkel] ⟨2026, 12, 10⟩ = .ja := by decide +kernel

open Uebungsfahrten in
/-- **Frage:** Ich will meinen Sohn beim Üben begleiten. Was verlangt das Gesetz von mir?
    **Antwort:** In Österreich müssen Sie ihm besonders nahestehen, wie Eltern ihrem Kind. Sie brauchen seit mindestens sieben Jahren den Führerschein für diese Klasse und müssen die letzten drei Jahre gefahren sein (§ 122 KFG, auch bei L17). Zwei offene Vormerkungen schließen Sie aus, ebenso eine Strafe in diesen drei Jahren wegen eines schweren Delikts, etwa ab 0,8 Promille. Geld dürfen Sie nicht nehmen. Im Antrag dürfen höchstens zwei Begleiter stehen. -/
theorem frage_begleiter_voraussetzungen :
    begleiterErfuellt mutter ⟨2027, 2, 28⟩ = .nein ∧ begleiterErfuellt mutter ⟨2027, 3, 1⟩ = .ja ∧ begleiterErfuellt { mutter with gelenktDreiJahre := .nein } ⟨2027, 3, 1⟩ = .nein ∧ begleiterErfuellt { mutter with naheverhaeltnis := .nein } ⟨2027, 3, 1⟩ = .nein ∧
    begleiterErfuellt { mutter with vormerkungen := 1 } ⟨2027, 3, 1⟩ = .ja ∧ begleiterErfuellt { mutter with vormerkungen := 2 } ⟨2027, 3, 1⟩ = .nein ∧ begleiterErfuellt { mutter with schweresDelikt := true } ⟨2027, 3, 1⟩ = .nein ∧
    fahrtRichtig { fahrtBeispiel with begleiterBezahlt := true } = false ∧ bewilligen kind [mutter, mutter] ⟨2027, 3, 1⟩ = .ja ∧ bewilligen kind [mutter, mutter, mutter] ⟨2027, 3, 1⟩ = .nein := by decide

open Uebungsfahrten in
/-- **Frage:** Ich begleite meine Tochter bei einer Übungsfahrt und fahre nicht selbst. Darf ich vorher ein Bier trinken?
    **Antwort:** Nein, wenn Sie damit über 0,1 Promille kommen. Diese Grenze gilt in Österreich auch für den Begleiter, genauso wie für Ihre Tochter (§ 122 KFG). Liegt einer von Ihnen darüber, muss die Behörde die Bewilligung entziehen, schon beim ersten Mal. -/
theorem frage_begleiter_alkohol :
    fahrtRichtig { fahrtBeispiel with alkoholBegleiter := .blut 10 } = true ∧ fahrtRichtig { fahrtBeispiel with alkoholBegleiter := .blut 11 } = false ∧ fahrtRichtig { fahrtBeispiel with alkoholLenker := .blut 11 } = false ∧
    entziehen { sauber with alkohol := true } = true := by decide

open Uebungsfahrten in
/-- **Frage:** Reicht bei Übungsfahrten ein „L“ hinten am Auto?
    **Antwort:** Nein. In Österreich brauchen Sie vorne und hinten je ein „L“ und dazu die Aufschrift „Übungsfahrt“ (§ 122 KFG). Sie dürfen stattdessen auch vorne und hinten die Tafel für L17 nehmen. Fehlt die Kennzeichnung zum zweiten Mal, muss die Behörde die Bewilligung entziehen. -/
theorem frage_uebungsfahrt_tafel :
    richtigGekennzeichnet .gewoehnlich .keine .nurL = false ∧ richtigGekennzeichnet .gewoehnlich .nurL .nurL = false ∧ richtigGekennzeichnet .gewoehnlich .lUndUebungsfahrt .lUndUebungsfahrt = true ∧
    richtigGekennzeichnet .gewoehnlich .ausbildungsfahrt .ausbildungsfahrt = true ∧ entziehen { sauber with ohneTafel := 1 } = false ∧ entziehen { sauber with ohneTafel := 2 } = true := by decide

open Uebungsfahrten in
/-- **Frage:** Wir sind bei den Übungsfahrten erst 800 km gefahren, und die Bewilligung läuft ab. Können wir sie verlängern?
    **Antwort:** Nein, nicht über 18 Monate hinaus. In Österreich gibt es die Bewilligung für denselben Führerschein nur einmal und für höchstens 18 Monate (§ 122 KFG). Für diese Ausbildung brauchen Sie mindestens 1 000 km mit Fahrtenprotokoll, danach eine Beobachtungsfahrt und die Perfektionsschulung in der Fahrschule. Fragen Sie Ihre Fahrschule, wie Sie die Ausbildung dort abschließen. Für L17 gelten andere Kilometer. -/
theorem frage_uebungsfahrt_verlaengern :
    hoechstensBis .gewoehnlich ⟨2025, 6, 28⟩ = ⟨2026, 12, 28⟩ ∧ fahrtRichtig { fahrtBeispiel with bewilligtBis := some ⟨2027, 4, 30⟩ } = false ∧
    bewilligen { kind with schonBewilligt := .dieselbe } [mutter] ⟨2027, 3, 1⟩ = .nein ∧ bewilligen kind [mutter] ⟨2027, 3, 1⟩ = .ja ∧
    uebungsteilFertig .gewoehnlich 800 true true true = some false ∧ uebungsteilFertig .gewoehnlich 1000 true true true = some true ∧ uebungsteilFertig .l17 1000 true true true = none := by decide

/-- **Frage:** Die Fahrschule nennt mir den Preis nur am Telefon. Muss sie ihn veröffentlichen?
    **Antwort:** Ja. In Österreich muss seit 30. Juli 2026 der vollständige Tarif mit allen Zuschlägen leicht auffindbar auf ihrer Website stehen (§ 112 KFG). Ein Aushang neben der Eingangstür genügt nicht mehr. Außerdem muss sie mit Ihnen einen schriftlichen Vertrag schließen, in dem Leistung und Preis stehen (§ 114 KFG). -/
theorem frage_fahrschule_preise :
    Fahrschulbetrieb.preiseRichtig ⟨2026, 12, 28⟩ false false true true .ja = .nein ∧ Fahrschulbetrieb.preiseRichtig ⟨2026, 7, 30⟩ true false true true .ja = .nein ∧ Fahrschulbetrieb.preiseRichtig ⟨2026, 7, 29⟩ true false true true .nein = .ja ∧
    Fahrschulbetrieb.preiseRichtig ⟨2026, 7, 30⟩ false true true true .ja = .ja ∧ Fahrschulbetrieb.preiseRichtig ⟨2026, 7, 30⟩ false true true false .ja = .nein ∧
    Schulfahrten.vertragVollstaendig true true true = true ∧ Schulfahrten.vertragVollstaendig false true true = false ∧ Schulfahrten.vertragVollstaendig true true false = false := by decide

open Schulfahrten in
/-- **Frage:** Ich mache den Motorradführerschein. Darf der Fahrlehrer auf der Straße mit dem Auto hinter mir herfahren?
    **Antwort:** Nein. Auf der Straße muss er in Österreich auf Ihrem Motorrad mitfahren oder Sie auf einem eigenen begleiten (§ 114 KFG). Für die Übungen am Übungsplatz gilt das nicht. -/
theorem frage_fahrlehrer_im_auto_dahinter :
    platzRichtig true false .imAutoDahinter = false ∧ platzRichtig true false .aufDemselbenMotorrad = true ∧ platzRichtig true false .aufEigenemMotorrad = true ∧ platzRichtig true true .nichtDabei = true := by decide

open Lehrfahrten in
/-- **Frage:** Ich bin Lehrling zum Berufskraftfahrer und am 20. März 2010 geboren. Wann darf ich mit der Fahrschule für Auto und Lkw anfangen?
    **Antwort:** In Österreich ohne L17 mit der Theorie ab 20. September 2026, also mit 16½, und mit den Fahrstunden ab 20. März 2027, Ihrem 17. Geburtstag. Für das Auto können Sie auch L17 wählen. Dann durften Sie mit der Fahrschule und dem Fahren schon ab 20. September 2025 beginnen, also mit 15½ (§ 19 FSG). Das Kraftfahrgesetz nennt für die Theorie zwar schon 16 Jahre, das Führerscheingesetz aber 16½ (§ 122a KFG, § 6 FSG). Beide Gesetze gelten nebeneinander, daher zählt der spätere Tag. -/
theorem frage_lehrling_berufskraftfahrer :
    ausbildungDarfBeginnen false ⟨2010, 3, 20⟩ ⟨2026, 9, 19⟩ = .nein ∧ ausbildungDarfBeginnen false ⟨2010, 3, 20⟩ ⟨2026, 9, 20⟩ = .ja ∧
    ausbildungDarfBeginnen true ⟨2010, 3, 20⟩ ⟨2027, 3, 19⟩ = .nein ∧ ausbildungDarfBeginnen true ⟨2010, 3, 20⟩ ⟨2027, 3, 20⟩ = .ja ∧
    FSG.Mindestalter6.ausbildungAlterErfuellt ⟨2010, 3, 20⟩ ⟨2025, 9, 19⟩ .B { l17 := true } true = .nein ∧ FSG.Mindestalter6.ausbildungAlterErfuellt ⟨2010, 3, 20⟩ ⟨2025, 9, 20⟩ .B { l17 := true } true = .ja := by decide

open Zustaendigkeit in
/-- **Frage:** Darf mich die Parkraumüberwachung anzeigen, weil mein Pickerl abgelaufen ist?
    **Antwort:** Nicht überall in Österreich. Sie darf es nur dort, wo der Landeshauptmann das mit Verordnung erlaubt und die Gemeinde zugestimmt hat (§ 123 KFG). In Städten, in denen die Landespolizeidirektion Sicherheitsbehörde ist, muss auch diese zustimmen. -/
theorem frage_parkraum_pickerl :
    parkorganDarfPickerlPruefen false true false false = false ∧ parkorganDarfPickerlPruefen true false false false = false ∧ parkorganDarfPickerlPruefen true true false false = true ∧
    parkorganDarfPickerlPruefen true true true false = false ∧ parkorganDarfPickerlPruefen true true true true = true := by decide

end AustrianLawLean.Fragen.FahrschuleUndUeben
