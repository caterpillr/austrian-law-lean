import AustrianLawLean.TSchischG.Pflichten
import AustrianLawLean.TSchischG.Strafen
import AustrianLawLean.TSchischG.Titel
import AustrianLawLean.TSchischG.Sparte

/-!
# Fragen: Pflichten, Strafen, Titel und Spartenschischulen in Tirol

Beispielfragen an die Module `TSchischG/Pflichten.lean`, `TSchischG/Strafen.lean`, `TSchischG/Titel.lean` und `TSchischG/Sparte.lean`. Die
Antworten gelten im Modell zum Tiroler Schischulgesetz 1995 in der Fassung vom 25. Dezember 2026 (siehe Dateikopf der Module, besonders die als
Lesart markierten Rechnungen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulenPflichten

open TSchischG.Pflichten in
/-- **Frage:** Sie buchen in Tirol von zu Hause aus online auf der Website einer Schischule. Darf die Tiroler Schischule Sie so aufnehmen, obwohl Sie nicht in ihrem Büro sind?
    **Antwort:** Ja. Nach einer Entscheidung des Landesverwaltungsgerichts Tirol ist eine Buchung, die Sie selbst online vornehmen, nicht an das Büro gebunden. Persönlich außerhalb des eigenen Schischulgebietes dürfte die Tiroler Schischule Gäste nicht aufnehmen. -/
theorem frage_online_buchung :
    aufnahmeZulaessig .elektronisch = .ja ∧ aufnahmeZulaessig .persoenlichAusserhalb = .nein := ⟨rfl, rfl⟩

open TSchischG.Pflichten AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Sie führen in Tirol eine Schischule und hatten am 1. Jänner 2027 Skilehrer beschäftigt. Sie melden sie erst am Montag, 1. Februar 2027. Ist das in Tirol zu spät?
    **Antwort:** Offen. Sicher rechtzeitig ist die Meldung in Tirol bis 31. Jänner. Der 31. Jänner 2027 ist ein Sonntag, und das Gesetz sagt nicht, ob die Frist dann auf Montag vorrückt. Am 2. Februar ist es jedenfalls zu spät. -/
theorem frage_jahresmeldung_tirol_pflichten :
    meldungRechtzeitig argKalender true 2027 ⟨2026, 12, 1⟩ ⟨2027, 2, 1⟩ none = some .offen ∧
    meldungRechtzeitig argKalender true 2027 ⟨2026, 12, 1⟩ ⟨2027, 1, 31⟩ none = some .ja ∧
    meldungRechtzeitig argKalender true 2027 ⟨2026, 12, 1⟩ ⟨2027, 2, 2⟩ none = some .nein := by decide +kernel

open TSchischG.Strafen in
/-- **Frage:** Sie führen in Tirol eine Schischule und haben keine Betriebsordnung erstellt. Ist das nach dem Tiroler Schischulgesetz eine Verwaltungsübertretung?
    **Antwort:** Nein. Das Tiroler Schischulgesetz verlangt die Betriebsordnung, nennt ihr Fehlen aber nicht unter den Verwaltungsübertretungen. Andere Folgen sind damit nicht ausgeschlossen. -/
theorem frage_betriebsordnung : ahndung .schischulinhaber .p8a9 = .nichtImKatalog := rfl

open TSchischG.Strafen in
/-- **Frage:** Sie sind Skilehrerin oder Skilehrer an einer Tiroler Schischule und leisten nach einem Unfall in Ihrem eigenen Unterricht keine Erste Hilfe. Ist das in Tirol strafbar?
    **Antwort:** Ja, wenn der Unfall in Ihrem eigenen Unterricht passiert. In Tirol müssen Sie dann unverzüglich Erste Hilfe leisten, sonst ist das eine Verwaltungsübertretung. Ist die Tat auch gerichtlich strafbar, zählt nur das Strafrecht. -/
theorem frage_lawine_tirol_pflichten :
    ahndung .lehrkraft .p9a5 = .strafbar .f := rfl

open TSchischG.Strafen in
/-- **Frage:** Sie haben in Tirol keine Schischulbewilligung und werben auf Ihrer Website mit dem Wort ‚Skischule‘, mit k geschrieben. Ist schon das Wort in Tirol strafbar?
    **Antwort:** Offen. Das Tiroler Gesetz nennt an der Strafbestimmung die Schreibweise mit ch, ‚Schischule‘. Das Landesverwaltungsgericht Tirol hat in einem Fall mit ‚Skischulbüro‘ eine Strafbarkeit bejaht, ohne die Schreibweise zu erörtern. Unterricht ohne Bewilligung anzubieten kann in Tirol ohnehin strafbar sein. -/
theorem frage_skischule : bezeichnung .skischule true .keine = .offen ∧ bezeichnung .schischule true .keine = .ja := ⟨rfl, rfl⟩

open TSchischG.Titel in
/-- **Frage:** Sie haben in Tirol die Diplomschilehrerprüfung im Bereich Snowboard abgelegt. Dürfen Sie sich in Tirol ‚Diplomschilehrer‘ nennen?
    **Antwort:** Nein. In Tirol dürfen Sie dann nur den Titel ‚Diplomsnowboardlehrer‘ führen. -/
theorem frage_snowboard_titel :
    darfTitel [⟨.diplomschilehrerSnowboard, .abgelegtOderAnerkannt⟩] .diplomschilehrer = .nein ∧
    darfTitel [⟨.diplomschilehrerSnowboard, .abgelegtOderAnerkannt⟩] .diplomsnowboardlehrer = .ja := by decide

open TSchischG.Titel in
/-- **Frage:** Sie haben Ihre ausländische Qualifikation in Tirol nur unter der Bedingung einer Ergänzungsprüfung anerkannt bekommen und die Prüfung noch nicht abgelegt. Dürfen Sie in Tirol den Titel ‚Snowboardlehrer‘ schon führen?
    **Antwort:** Nein. In Tirol dürfen Sie den Titel erst führen, wenn die Bedingung erfüllt ist. -/
theorem frage_ergaenzungspruefung :
    darfTitel [⟨.snowboardlehrer, .bedingtAnerkannt false⟩] .snowboardlehrer = .nein := by decide

open TSchischG.Sparte in
/-- **Frage:** Sie wollen in Tirol eine reine Langlauf-Schischule führen. Brauchen Sie dafür in Tirol die Schiführerprüfung?
    **Antwort:** Nein. In Tirol genügen dafür die Prüfungen zum Diplomlanglauflehrer und zum Unternehmer und mindestens 25 bestätigte Wochen als Diplomlanglauflehrer an einer inländischen Schischule oder Sportanstalt des Bundes. Liegt die Prüfung mehr als fünf Jahre vor dem Antrag, braucht es zusätzlich eine Fortbildungsbestätigung. Eine Verordnung in Tirol könnte weitere Anforderungen stellen. -/
theorem frage_langlaufschule : befaehigt .langlauf musterLanglauf ⟨2026, 12, 1⟩ = .ja := by decide

open TSchischG.Sparte in
/-- **Frage:** Sie haben ein ärztliches Zeugnis vom 1. September 2026 und beantragen in Tirol am 1. Dezember 2026 eine Schischulbewilligung. Ist das Zeugnis in Tirol noch jung genug?
    **Antwort:** Ja. In Tirol darf das Zeugnis beim Antrag höchstens drei Monate alt sein. Am 2. Dezember wäre es zu alt. -/
theorem frage_zeugnis_alt :
    unterlageFrischGenug ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧ unterlageFrischGenug ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = .nein := by decide

end AustrianLawLean.Fragen.SchischulenPflichten
