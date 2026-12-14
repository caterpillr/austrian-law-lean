import AustrianLawLean.HOG.Anspruch
import AustrianLawLean.HOG.Rente
import AustrianLawLean.ImpfSchG.Anspruch
import AustrianLawLean.ImpfSchG.Leistungen

/-!
# Fragen: Heimopferrente und Impfschaden

Beispielfragen an die Module zu HOG und ImpfSchG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OpferImpfHeim

/-! ## Heimopferrente -/

open HOG.Anspruch in
/-- **Frage:** Ich war 1975 als Kind in einem Heim und habe dort Gewalt erlitten. Die Heimstelle hat mir
    eine Entschädigung gezahlt. Ich habe inzwischen das Regelpensionsalter erreicht. Habe ich Anspruch auf
    die monatliche Heimopferrente?
    **Antwort:** Ja, dem Grunde nach: die Gewalt liegt im Zeitraum, das Heim ist eine erfasste Einrichtung, die
    Entschädigung ist erhalten und das Regelpensionsalter ist erreicht (§ 1 Abs 1 HOG). Wann die Zahlung beginnt,
    regelt § 5 Abs 1 HOG; das Modell prüft nur den Anspruch dem Grunde nach. -/
theorem frage_heim_entschaedigung_regelpension :
    anspruchDemGrunde (fall 19750301 .heim .regelpensionsalter true false) = true := by
  decide

open HOG.Anspruch in
/-- **Frage:** Dasselbe Heim, dieselbe Gewalt, aber ich arbeite noch und beziehe keine Pension. Bekomme ich
    die Rente trotzdem, wenn ich nachweisen kann, dass ich Opfer war?
    **Antwort:** Nein. Der Nachweis der Gewalt (§ 1 Abs 2) ersetzt die Entschädigung, nicht die Pension: wer
    im Erwerbsleben steht, bekommt die Rente nicht, auch nicht über Abs 2 oder Abs 4 (OGH RS0143764). -/
theorem frage_heim_nachweis_erwerbstaetig :
    anspruchDemGrunde (fall 19750301 .heim .keine false true) = false := by
  decide

open HOG.Anspruch in
/-- **Frage:** Die Gewalt in dem Kinderheim war im März 2003. Habe ich Anspruch, auch wenn ich schon Pension
    beziehe und keine Entschädigung bekommen habe?
    **Antwort:** Nein, der Zeitraum endet am 31. Dezember 1999 (§ 1 Abs 1 und Abs 2 HOG). -/
theorem frage_heim_nach_1999 :
    anspruchDemGrunde (fall 20030301 .heim .eigenpension false true) = false := by
  decide

/-! ## Impfschaden -/

open ImpfSchG.Anspruch in
/-- **Frage:** Ich habe mich 1978 gegen Pocken impfen lassen müssen. Danach hatte ich eine schwere
    Nervenschädigung. Bekomme ich eine Entschädigung?
    **Antwort:** Ja, die Impfung erfolgte auf Grund des Pockengesetzes 1948, das bis zum 31. Dezember 1980 galt
    (§ 1 Z 2 ImpfSchG), der Schaden ist durch die Impfung verursacht. -/
theorem frage_impfung_pocken_1978 :
    entschaedigt (fall .pockenGesetz1948 19780315 true) = true := by
  decide

open ImpfSchG.Anspruch ImpfSchG.Leistungen in
/-- **Frage:** Ich habe nach einer Impfung, die im Mutter-Kind-Paß stand, eine Gehörschädigung behalten, die
    bleibt. Bekomme ich die Heilkosten?
    **Antwort:** Ja, die Impfung ist nach § 1b Abs 3 ImpfSchG erfasst, und mit Dauerfolgen gibt es Heilkosten
    (§ 2a Abs 1 ImpfSchG). -/
theorem frage_dauerfolge_heilkosten :
    entschaedigt (fall .mutterKindPass 20200101 true) = true ∧ heilkostenAnspruch true false = true := by
  decide

end AustrianLawLean.Fragen.OpferImpfHeim
