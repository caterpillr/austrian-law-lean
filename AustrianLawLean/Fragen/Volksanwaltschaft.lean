import AustrianLawLean.VolksAG.Kollegium
import AustrianLawLean.VolksAG.Kommissionen

/-!
# Fragen: Volksanwaltschaft

Beispielfragen an die Module zum Volksanwaltschaftsgesetz 1982 (`VolksAG/Kollegium.lean`, `VolksAG/Kommissionen.lean`). Die Antworten
gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Volksanwaltschaft

/-! ## Das Kollegium -/

open VolksAG.Kollegium AustrianLawLean.AVG.Fristen in
/-- **Frage:** Am 1. Dezember 2026 stimmen zwei der drei Volksanwälte für einen Beschluss, einer ist dagegen. Gilt er?
    **Antwort:** Ja, wenn alle drei an der Beschlussfassung teilnehmen und keine Einstimmigkeitsvorgabe der Geschäftsordnung gilt
    (§ 1 Abs 1 VAG: Anwesenheit aller, Stimmenmehrheit, keine Stimmenthaltung). Fehlt eine Stimme, kommt kein Beschluss zustande. -/
theorem frage_zwei_zu_eins :
    beschluss (tagNr 2026 12 1) [.ja, .ja, .nein] false = some .angenommen ∧
    beschluss (tagNr 2026 12 1) [.ja, .ja] false = some .nichtBeschlussfaehig := by
  decide

open VolksAG.Kollegium AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Fristende in
/-- **Frage:** Die Volksanwaltschaft hat einem Ministerium am Dienstag, 13. Oktober 2026, eine Empfehlung zugestellt. Ist eine Antwort, die am
    8. Dezember 2026 einlangt, rechtzeitig?
    **Antwort:** Ja: Die acht Wochen des § 6 VAG reichen bis zum 8. Dezember. Weil das ein Feiertag ist, bleibt offen, ob auch der 9. Dezember
    noch genügt (§ 33 Abs 2 AVG über § 5 Abs 1 VAG); eine Verlängerung nach § 6 Satz 2 ist nicht berücksichtigt. -/
theorem frage_empfehlung :
    empfehlungRechtzeitig kalender2026 (tagNr 2026 10 13) (tagNr 2026 12 8) (tagNr 2026 12 8) = .ja ∧
    empfehlungRechtzeitig kalender2026 (tagNr 2026 10 13) (tagNr 2026 12 9) (tagNr 2026 12 9) = .offen := by
  decide

open VolksAG.Kommissionen AustrianLawLean.AVG.Fristen in
/-- **Frage:** Am 1. Dezember 2026 tagt der Menschenrechtsbeirat mit dem Vorsitzenden und sechs weiteren Mitgliedern. Kann er Beschlüsse fassen?
    **Antwort:** Nein, es braucht neben dem Vorsitz oder dem Stellvertreter mindestens sieben weitere Mitglieder oder Ersatzmitglieder
    (§ 16 Abs 1 VAG); mit sieben weiteren ist er beschlussfähig. -/
theorem frage_beirat :
    beirat_beschlussfaehig (tagNr 2026 12 1) true 6 = some false ∧ beirat_beschlussfaehig (tagNr 2026 12 1) true 7 = some true := by
  decide

end AustrianLawLean.Fragen.Volksanwaltschaft
