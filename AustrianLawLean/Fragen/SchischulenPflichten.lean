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
/-- **Frage:** Ich buche in Tirol online auf der Website einer Schischule, von zu Hause aus. Darf die Schischule mich so aufnehmen, obwohl ich nicht in
    ihrem Büro stehe? **Antwort:** Ja. Nach LVwG Tirol LVwG-2024/47/1223-5 ist eine elektronische Buchung durch den Gast selbst nicht an den
    Standort des Schischulbüros gebunden. Eine persönliche Aufnahme außerhalb des Schischulgebietes wäre dagegen unzulässig (§ 8 Abs 2
    TSchischG). -/
theorem frage_online_buchung :
    aufnahmeZulaessig .elektronisch = .ja ∧ aufnahmeZulaessig .persoenlichAusserhalb = .nein := ⟨rfl, rfl⟩

open TSchischG.Pflichten AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Ein Tiroler Schischulinhaber hatte am 1. Jänner 2027 Schilehrer beschäftigt und meldet sie erst am Montag, 1. Februar 2027. Ist das zu
    spät? **Antwort:** Nein (Lesart). Die Frist endet am 31. Jänner, einem Sonntag; das Modell verschiebt auf den nächsten Werktag (Art 5
    EuFrÜb). Das Landesgesetz sagt zum Wochenende nichts. Am 2. Februar wäre es zu spät. -/
theorem frage_jahresmeldung_tirol_pflichten :
    meldungRechtzeitig argKalender true 2027 ⟨2026, 12, 1⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    meldungRechtzeitig argKalender true 2027 ⟨2026, 12, 1⟩ ⟨2027, 2, 2⟩ = some .nein := by decide +kernel

open TSchischG.Strafen in
/-- **Frage:** Eine Tiroler Schischule hat keine Betriebsordnung erstellt. Kostet das eine Verwaltungsstrafe nach § 57 Abs 1 TSchischG? **Antwort:** Nein.
    § 8 Abs 9 verlangt die Betriebsordnung, der Katalog des § 57 Abs 1 nennt ihn aber nicht. Andere Folgen (etwa nach § 11 Abs 3) sind damit
    nicht ausgeschlossen. -/
theorem frage_betriebsordnung : ahndung .schischulinhaber .p8a9 = .nichtImKatalog := rfl

open TSchischG.Strafen in
/-- **Frage:** Ein Schilehrer an einer Tiroler Schischule leistet nach einem Lawinenunglück keine Hilfe (§ 9 Abs 6). Ist das nach § 57 Abs 1 TSchischG
    strafbar? **Antwort:** Nein, soweit es um § 9 Abs 6 geht: Der Katalog nennt für Lehrkräfte nur § 9 Abs 3 und 5. Bei einem Unfall im Rahmen
    der Schischule verlangt aber § 9 Abs 5 lit c selbst Erste Hilfe, und diese Verletzung ist bewehrt, soweit die Tat nicht gerichtlich strafbar ist (§ 22 Abs 1 VStG). Andere Gesetze (etwa das
    Strafgesetzbuch) prüft das Modell nicht. -/
theorem frage_lawine_tirol_pflichten :
    ahndung .lehrkraft .p9a6 = .nichtImKatalog ∧ ahndung .lehrkraft .p9a5 = .strafbar .f := ⟨rfl, rfl⟩

open TSchischG.Strafen in
/-- **Frage:** Jemand ohne Schischulbewilligung wirbt in Tirol auf seiner Website als ‚Skischule‘ (mit k). Erfüllt er § 57 Abs 1 lit b? **Antwort:** Offen.
    Lit b nennt ‚Schischule‘ und ‚Tiroler Schischule‘; die Schreibweise mit k steht nur in § 5 Abs 9 beim Namen. Das LVwG Tirol hat in einem
    Fall mit ‚Skischulbüro‘ lit b bejaht, ohne die Schreibweise zu erörtern. Unabhängig davon kann das Anbieten von Unterricht ohne Bewilligung
    unter lit a fallen. -/
theorem frage_skischule : bezeichnung .skischule true .keine = .offen ∧ bezeichnung .schischule true .keine = .ja := ⟨rfl, rfl⟩

open TSchischG.Titel in
/-- **Frage:** Ich habe in Tirol die Diplomschilehrerprüfung im Bereich Snowboard abgelegt. Darf ich mich ‚Diplomschilehrer‘ nennen? **Antwort:** Nein.
    Nach § 36 Abs 3 Satz 2 TSchischG darf dann nur der Titel ‚Diplomsnowboardlehrer‘ geführt werden. -/
theorem frage_snowboard_titel :
    darfTitel [⟨.diplomschilehrerSnowboard, .abgelegtOderAnerkannt⟩] .diplomschilehrer = .nein ∧
    darfTitel [⟨.diplomschilehrerSnowboard, .abgelegtOderAnerkannt⟩] .diplomsnowboardlehrer = .ja := by decide

open TSchischG.Titel in
/-- **Frage:** Meine Qualifikation aus dem Ausland wurde unter der Bedingung einer Ergänzungsprüfung anerkannt, die ich noch nicht abgelegt habe.
    Darf ich in Tirol den Titel ‚Snowboardlehrer‘ schon führen? **Antwort:** Nein (§ 36 Abs 7 Satz 2 TSchischG). -/
theorem frage_ergaenzungspruefung :
    darfTitel [⟨.snowboardlehrer, .bedingtAnerkannt false⟩] .snowboardlehrer = .nein := by decide

open TSchischG.Sparte in
/-- **Frage:** Braucht man für eine reine Langlauf-Spartenschischule in Tirol die Schiführerprüfung? **Antwort:** Nein. Nach § 5 Abs 6b TSchischG genügen
    Diplomlanglauflehrer- und Unternehmerprüfung sowie die bestätigte Tätigkeit von mindestens 25 Wochen als Diplomlanglauflehrer an einer inländischen Schischule oder einer
    Sportanstalt des Bundes; liegt die Prüfung mehr als fünf Jahre vor dem Antrag, braucht es
    zusätzlich die Fortbildungsbestätigung. Das gilt, soweit keine Verordnung nach Abs 6c etwas anderes verlangt (das Modell kennt keine). -/
theorem frage_langlaufschule : befaehigt .langlauf musterLanglauf ⟨2026, 12, 1⟩ = .ja := by decide

open TSchischG.Sparte in
/-- **Frage:** Mein ärztliches Zeugnis für den Antrag auf die Tiroler Schischulbewilligung (§ 5 Abs 5) wurde am 1. September 2026 ausgestellt. Ist es bei Antragstellung am
    1. Dezember 2026 noch jung genug? **Antwort:** Ja (§ 5 Abs 10 TSchischG). Am 2. Dezember nicht mehr. -/
theorem frage_zeugnis_alt :
    unterlageFrischGenug ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧ unterlageFrischGenug ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = .nein := by decide

end AustrianLawLean.Fragen.SchischulenPflichten
