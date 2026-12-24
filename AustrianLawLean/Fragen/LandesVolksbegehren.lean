import AustrianLawLean.KtnVbegG.Volksbegehren
import AustrianLawLean.SbgVAVbG.Volksbegehren
import AustrianLawLean.WrVbegG.Volksbegehren

/-!
# Fragen: Landes-Volksbegehren in Kärnten, Salzburg und Wien

Beispielfragen an die Module `KtnVbegG.Volksbegehren`, `SbgVAVbG.Volksbegehren` und `WrVbegG.Volksbegehren`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVolksbegehren

/-! ## Kärnten: Kostenbeitrag und Einleitungsantrag -/

open KtnVbegG.Volksbegehren in
/-- **Frage:** Ich will in Kärnten ein Volksbegehren anmelden und zahle dafür den Kostenbeitrag. Bekomme ich das Geld zurück, wenn die
    Landeswahlbehörde später feststellt, dass ein Volksbegehren vorliegt, und verliere ich es, wenn mein Einleitungsantrag abgewiesen wird?
    **Antwort:** Ja, beides: Im ersten Fall wird der Kostenbeitrag zurückerstattet (§ 3 Abs 7 Z 1 K-VbegG 2023), im zweiten verfällt er
    (§ 3 Abs 8 Z 1). -/
theorem frage_kaernten_kostenbeitrag :
    kostenbeitrag .volksbegehrenFestgestellt = .zurueckerstattet ∧
    kostenbeitrag .einleitungsantragAbgewiesen = .verfallen := by
  decide

open KtnVbegG.Volksbegehren in
/-- **Frage:** Ich habe in Kärnten für den Einleitungsantrag 1 999 Unterstützungserklärungen gesammelt. Reicht das für einen Einleitungsantrag?
    **Antwort:** Nein, der Einleitungsantrag braucht mindestens 2 000 Unterstützungserklärungen (§ 5 Abs 3 K-VbegG 2023); mit 2 000 wären
    es genug. -/
theorem frage_kaernten_einleitung :
    einleitungsAntragGenug 1999 = false ∧ einleitungsAntragGenug 2000 = true := by
  decide

open KtnVbegG.Volksbegehren in
/-- **Frage:** In Kärnten soll der Eintragungszeitraum am Freitag, dem 22. Oktober 2027, beginnen (Verlautbarung am 2. August 2027). Ist das
    zulässig?
    **Antwort:** Nein. Wegen des Feiertags am 26. Oktober dauert der Zeitraum neun Tage und endete am Samstag, dem 30. Oktober 2027; er darf weder
    an einem Samstag noch an einem Sonntag enden (§ 8 Abs 2 K-VbegG 2023). Ab Freitag, dem 15. Oktober, wäre er zulässig. -/
theorem frage_kaernten_eintragung :
    eintragungszeitraumZulaessig ⟨2027, 8, 2⟩ ⟨2027, 10, 22⟩ = .nein ∧
    eintragungszeitraumZulaessig ⟨2027, 8, 2⟩ ⟨2027, 10, 15⟩ = .ja := by
  decide +kernel

/-! ## Salzburg: Unterstützung, Gültigkeit und Abstimmungstag -/

open SbgVAVbG.Volksbegehren in
/-- **Frage:** Ich habe in Salzburg am 1. Dezember 2026 einen Volksbegehren-Antrag unterstützt, und die Gemeinde hat meine Unterstützung am selben Tag
    bestätigt. Der Antrag wird am 1. Juni 2027 eingebracht. Zählt meine Unterstützung noch?
    **Antwort:** Ja, sie zählt noch: die Bestätigung liegt nicht länger als sechs Monate vor dem Tag der Einbringung (§ 18 Abs 3 Sbg. VAVbG). Bei einer Einbringung am 2. Juni 2027 zählt sie nicht mehr. -/
theorem frage_salzburg_gueltigkeit :
    zaehlt ⟨2026, 12, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ zaehlt ⟨2026, 12, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

open SbgVAVbG.Volksbegehren in
/-- **Frage:** In Salzburg soll ein Volksbegehren mit genau 10 000 gültigen Unterstützungserklärungen eingebracht werden. Reicht das?
    **Antwort:** Ja, 10 000 sind die Mindestzahl (§ 18 Abs 3 Sbg. VAVbG); mit 9 999 reicht es nicht. -/
theorem frage_salzburg_antrag :
    antragReicht 10000 = true ∧ antragReicht 9999 = false := by
  decide

open SbgVAVbG.Volksbegehren in
/-- **Frage:** Die Salzburger Landesregierung will eine Volksabstimmung auf einen Dienstag, den 1. Juni 2027, legen. Ist das ein zulässiger
    Abstimmungstag?
    **Antwort:** Nein, der Abstimmungstag muss ein Sonntag oder ein anderer öffentlicher Ruhetag sein (§ 7 Abs 4 lit a Sbg. VAVbG). Am
    Sonntag, dem 6. Juni 2027, wäre er zulässig. -/
theorem frage_salzburg_abstimmungstag :
    abstimmungstagPassend ⟨2027, 6, 1⟩ false = false ∧ abstimmungstagPassend ⟨2027, 6, 6⟩ false = true := by
  decide +kernel

/-! ## Wien: Bestätigung, Bevollmächtigte und Mindestzahl -/

open WrVbegG.Volksbegehren in
/-- **Frage:** Meine Bestätigung für die Volksbegehrenserklärung stammt vom 3. März 2025. Der Antrag geht am 4. März 2026 beim Magistrat ein.
    Zählt die Erklärung noch?
    **Antwort:** Nein, die Bestätigung liegt länger als ein Jahr vor der Einbringung zurück (§ 6 Abs 4 WVBegG). Am Tag des Jahrestags,
    also am 3. März 2026, hätte sie noch gezählt. -/
theorem frage_wien_erklaerung :
    erklaerungZaehlt ⟨2025, 3, 3⟩ ⟨2026, 3, 4⟩ = .nein ∧ erklaerungZaehlt ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ = .ja := by
  decide +kernel

open WrVbegG.Volksbegehren in
/-- **Frage:** Ein Antrag nach dem Wiener Volksbegehrensgesetz soll nur zwei Bevollmächtigte benennen. Ist das zulässig?
    **Antwort:** Nein, es müssen mindestens drei und dürfen höchstens sechs Bevollmächtigte sein (§ 3 lit c WVBegG), und jede dieser Personen
    muss dem Antrag mit einer eigenen Erklärung beigetreten sein (§ 4 Abs 1). -/
theorem frage_wien_bevollmaechtigte :
    bevollmaechtigteZulaessig [true, true] = false ∧ bevollmaechtigteZulaessig [true, true, true] = true := by
  decide

end AustrianLawLean.Fragen.LandesVolksbegehren
