import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.ABGB.HaftungDritte
import AustrianLawLean.EKHG.Haftung

/-!
# Fragen: Schadenersatz und Haftung

Beispielfragen an die Module von AP 26. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schadenersatz

/-! ## Schadenersatz und Haftung -/

open ABGB.HaftungDritte in
/-- **Frage:** Der Hund meines Nachbarn hat mich gebissen. Er sagt, er habe ihn gut verwahrt, kann es
    aber nicht beweisen. Muss er trotzdem zahlen?
    **Antwort:** Ja, nach § 1320 Abs 1 Satz 2 ABGB haftet der Tierhalter, wenn er nicht beweist, dass
    er für die erforderliche Verwahrung oder Beaufsichtigung gesorgt hatte. Gelingt ihm der Beweis, ist
    es anders. -/
theorem frage_hund_beweis :
    haftungTier ⟨true, false, true, false⟩ = .haftet ∧
    haftungTier ⟨true, false, true, true⟩ = .entfaellt := by
  decide

open ABGB.Schadenersatz in
/-- **Frage:** Ich bin verletzt worden (12 800 Euro Schaden inklusive Schmerzengeld, das ich verlange),
    war aber zu einem Viertel selbst schuld. Wie viel bekomme ich, wenn das Gericht ein Viertel
    Mitverschulden annimmt, und wie viel, wenn sich das Verhältnis nicht bestimmen lässt?
    **Antwort:** Ja, ein Viertel Mitverschulden bedeutet 9 600 Euro Ersatz; lässt sich das Verhältnis
    nicht bestimmen, tragen beide den Schaden zu gleichen Teilen: 6 400 Euro (§ 1304 ABGB). -/
theorem frage_mitverschulden :
    ersatz 1280000 (some (1, 4)) = 960000 ∧ ersatz 1280000 none = 640000 := by
  decide

open ABGB.Schadenersatz in
/-- **Frage:** Ich bin vor genau drei Jahren verletzt worden und habe sofort gewusst, wer schuld ist.
    Kann ich im 37. Monat noch klagen?
    **Antwort:** Nein, die Entschädigungsklage verjährt in drei Jahren ab Kenntnis von Schaden und
    Schädiger (§ 1489 Satz 1 ABGB); im Modell ist der letzte Monat der 36., der 37. ist verjährt. Anders
    ist es bei vorsätzlichen Straftaten mit mehr als einem Jahr Strafdrohung (30 Jahre). -/
theorem frage_verjaehrung :
    verjaehrt ⟨0, some 0, false⟩ 37 = true ∧ verjaehrt ⟨0, some 0, true⟩ 37 = false := by
  decide

open EKHG.Haftung in
/-- **Frage:** Ein Reh springt auf die Straße, ich habe alle gebotene Sorgfalt beachtet, das Auto war in
    Ordnung, und der Unfall beruht nicht auf einer außergewöhnlichen Betriebsgefahr. Muss ich als
    Halter meiner Beifahrerin nach dem EKHG Ersatz leisten?
    **Antwort:** Nein, die Ersatzpflicht ist nach § 9 Abs 1 und 2 EKHG ausgeschlossen. Hätte ich nicht
    alle Sorgfalt beachtet, müsste ich als Halter haften. -/
theorem frage_ekhg_tier :
    pruefe ⟨.kraftfahrzeug, true, .verletzung, 130⟩ ⟨false, true, true, false, false⟩ = .ausgeschlossen ∧
    pruefe ⟨.kraftfahrzeug, true, .verletzung, 130⟩ ⟨false, true, false, false, false⟩ = .haftet := by
  decide

open ABGB.HaftungDritte in
/-- **Frage:** Ich bin auf einem öffentlichen Radweg in ein Schlagloch gefahren, das die Gemeinde
    leicht fahrlässig übersehen hat. Haftet die Gemeinde?
    **Antwort:** Nein, der Wegehalter haftet nach § 1319a Abs 1 ABGB nur bei Vorsatz oder grober
    Fahrlässigkeit. Bei grober Fahrlässigkeit schon. -/
theorem frage_schlagloch :
    haftungWegehalter true .leicht false = .entfaellt ∧
    haftungWegehalter true .grob false = .haftet := by
  decide

end AustrianLawLean.Fragen.Schadenersatz
