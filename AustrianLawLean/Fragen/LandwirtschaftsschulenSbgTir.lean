import AustrianLawLean.SbgLWSchG.Berufsschulpflicht
import AustrianLawLean.TirLWSchG.Berufsschulpflicht

/-!
# Fragen: Berufsschulpflicht in der Land- und Forstwirtschaft in Salzburg und Tirol

Beispielfragen an die Module `SbgLWSchG.Berufsschulpflicht` und `TirLWSchG.Berufsschulpflicht`. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Tatsachen wie Lehrverhältnis, Fachschule und Ansuchen sind dort als Eingaben genannt. Ob eine
Behinderung die Schule unzumutbar macht, ist eine Wertung und hier mit `offen` angegeben, wo das Modell nicht entscheidet.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zur Berufsschulpflicht in Salzburg und Tirol | `frage_sbg_lehrling_ohne_ausnahme`, `frage_sbg_fachschule`, `frage_sbg_ohne_ansuchen`, `frage_sbg_gleichwertig`, `frage_tir_vorher_besucht`, `frage_tir_gleichwertig`

namespace AustrianLawLean.Fragen.LandwirtschaftsschulenSbgTir

open AustrianLawLean.SbgLWSchG.Berufsschulpflicht
open AustrianLawLean.TirLWSchG.Berufsschulpflicht

/-! ## Salzburg -/

/-- **Frage:** Ich bin in Salzburg Lehrling in der Land- und Forstwirtschaft. Ich bin volljährig, habe keine Behinderung, keine
    Fachschule besucht, keinen gleichwertigen Unterricht absolviert und keine Befreiung beantragt. Muss ich in die Berufsschule?
    **Antwort:** Ja. Die Berufsschulpflicht besteht während des Lehrverhältnisses (§ 22 Abs 1 Salzburger Landwirtschaftliches
    Schulgesetz 2018). Eine Härtebefreiung nach § 25 Abs 1 Satz 2 ist hier nicht geprüft. -/
theorem frage_sbg_lehrling_ohne_ausnahme :
    ergebnis ⟨true, false, false, false, false, .nein⟩ = .besteht := rfl

/-- **Frage:** Ich besuche in Salzburg in diesem Schuljahr mit Erfolg eine Fachschule der gleichen Fachrichtung im Sinn des § 30
    Abs 4 lit. a. Muss ich für dieses Schuljahr auch noch in die Berufsschule?
    **Antwort:** Nein, für das laufende Schuljahr ist die Pflicht durch die Fachschule erfüllt (§ 23 Abs 2 Salzburger
    Landwirtschaftliches Schulgesetz 2018). Für andere Schuljahre gilt die Antwort nicht. -/
theorem frage_sbg_fachschule :
    ergebnis ⟨true, true, false, false, false, .offen⟩ = .erfuelltDurchFachschule := rfl

/-- **Frage:** Ich bin in Salzburg Lehrling in der Land- und Forstwirtschaft, habe einen dem Berufsschul-Lehrplan entsprechenden oder mindestens gleichwertigen Unterricht mit
    Erfolg besucht und ein Ansuchen bei der Schulbehörde gestellt. Muss mich die Schulbehörde befreien?
    **Antwort:** Ja, insoweit, als der Unterricht gleichwertig ist. Bis zur Befreiung besteht die Pflicht weiter (§ 25 Abs 3
    Salzburger Landwirtschaftliches Schulgesetz 2018). -/
theorem frage_sbg_gleichwertig :
    ergebnis ⟨true, false, true, true, false, .nein⟩ = .befreiungGeboten := rfl

/-- **Frage:** Ich bin in Salzburg Lehrling in der Land- und Forstwirtschaft und habe einen gleichwertigen Unterricht mit Erfolg besucht, aber noch kein Ansuchen gestellt. Bin ich befreit?
    **Antwort:** Nein, ohne Ansuchen greift die Befreiung nach § 25 Abs 3 nicht (Salzburger Landwirtschaftliches Schulgesetz 2018).
    Die Pflicht besteht. -/
theorem frage_sbg_ohne_ansuchen :
    ergebnis ⟨true, false, true, false, false, .nein⟩ = .besteht := rfl

/-! ## Tirol -/

/-- **Frage:** Ich habe in Tirol vor Beginn meiner Lehrzeit eine einschlägige Fachschule besucht, durch die die Berufsschulpflicht
    erfüllt wird. Muss ich während der Lehrzeit noch in die Berufsschule?
    **Antwort:** Nein. Wer vor Beginn der Lehrzeit eine solche Schule besucht hat, ist nach § 12 lit a des Tiroler Landwirtschaftlichen
    Schulgesetzes 2012 nicht berufsschulpflichtig. -/
theorem frage_tir_vorher_besucht :
    ergebnis ⟨true, true, false, .offen⟩ = .vorherBesucht := rfl

/-- **Frage:** Ich habe in Tirol bereits eine gleichwertige schulische Ausbildung absolviert. Muss mich die Schulbehörde befreien?
    **Antwort:** Ja, ganz oder teilweise. Bis zur Befreiung besteht die Pflicht weiter (§ 16 Abs 1 lit a Tiroler Landwirtschaftliches
    Schulgesetz 2012). -/
theorem frage_tir_gleichwertig :
    ergebnis ⟨true, false, true, .offen⟩ = .befreiungGeboten := rfl

end AustrianLawLean.Fragen.LandwirtschaftsschulenSbgTir
