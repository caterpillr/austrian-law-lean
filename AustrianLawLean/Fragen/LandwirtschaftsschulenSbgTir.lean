import AustrianLawLean.SbgLWSchG.Berufsschulpflicht
import AustrianLawLean.SbgLWSchG.Schulverhaeltnis
import AustrianLawLean.TirLWSchG.Schulverhaeltnis
import AustrianLawLean.TirLWSchG.Berufsschulpflicht

/-!
# Fragen: Land- und forstwirtschaftliche Schulen in Salzburg und Tirol

Beispielfragen an die Module `SbgLWSchG` und `TirLWSchG` (Berufsschulpflicht und Schulverhältnis). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Tatsachen wie Lehrverhältnis, Fachschule und Ansuchen sind dort als Eingaben genannt. Ob eine
Behinderung die Schule unzumutbar macht, ist eine Wertung und hier mit `offen` angegeben, wo das Modell nicht entscheidet.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zu Berufsschulpflicht, Aufsteigen, Wiederholen und Rechtsmitteln an landwirtschaftlichen Schulen in Salzburg und Tirol | `frage_sbg_lehrling_ohne_ausnahme`, `frage_sbg_fachschule`, `frage_sbg_gleichwertig`, `frage_sbg_berufsschule_strafe`, `frage_tir_vorher_besucht`, `frage_tir_gleichwertig`, `frage_tir_strafe`, `frage_tir_ein_fleck`, `frage_sbg_ein_fleck_berufsschule`, `frage_tir_beschwerde`, `frage_sbg_widerspruch_email`, `frage_sbg_fernbleiben_schulpflicht`, `frage_tir_zweimal_wiederholen`

namespace AustrianLawLean.Fragen.LandwirtschaftsschulenSbgTir

open AustrianLawLean.SbgLWSchG.Berufsschulpflicht
open AustrianLawLean.TirLWSchG.Berufsschulpflicht hiding strafe Strafe Person

/-! ## Salzburg -/

/-- **Frage:** Ich bin in Salzburg Lehrling in der Land- und Forstwirtschaft. Ich bin volljährig, habe keine Behinderung, keine
    Fachschule besucht, keinen gleichwertigen Unterricht absolviert und keine Befreiung beantragt. Muss ich in die Berufsschule?
    **Antwort:** Ja. Die Berufsschulpflicht besteht während des Lehrverhältnisses (§ 22 Abs 1 Salzburger Landwirtschaftliches
    Schulgesetz 2018). Außerdem kann die Schulbehörde in besonders berücksichtigungswürdigen Fällen befreien (§ 25 Abs 1
    Satz 2); ob das bei Ihnen der Fall ist, müssen Sie mit der Schulbehörde klären. -/
theorem frage_sbg_lehrling_ohne_ausnahme :
    ergebnis ⟨true, false, false, false, false, .nein⟩ = .besteht := rfl

/-- **Frage:** Ich bin in Salzburg Lehrling in der Land- und Forstwirtschaft und besuche in diesem Schuljahr mit Erfolg eine Fachschule der gleichen Fachrichtung im Sinn des § 30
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

/-- **Frage:** In Salzburg schwänzt ein minderjähriger Lehrling in der Land- und Forstwirtschaft die Berufsschule. Wer kann
    bestraft werden, und wie hoch ist die Strafe?
    **Antwort:** Der Lehrling selbst, Erziehungsberechtigte, bei denen er wohnt, und der Lehrberechtigte, wenn er bei ihm
    wohnt; die Geldstrafe beträgt höchstens 730 € (§§ 26 und 128 Abs 1 Salzburger Landwirtschaftliches Schulgesetz 2018).
    Bei Erziehungsberechtigten, bei denen er nicht wohnt, ist das offen. -/
theorem frage_sbg_berufsschule_strafe :
    strafe .schulpflichtige false false true = .bisZu 73000 ∧ strafe .lehrberechtigte false true true = .bisZu 73000 ∧
      strafe .erziehungsberechtigte false false true = .offen := by decide

/-! ## Tirol -/

/-- **Frage:** Ich bin in Tirol Lehrling in der Land- und Forstwirtschaft und habe vor Beginn meiner Lehrzeit eine einschlägige Fachschule besucht, durch die die Berufsschulpflicht
    erfüllt wird. Muss ich während der Lehrzeit noch in die Berufsschule?
    **Antwort:** Nein. Wer vor Beginn der Lehrzeit eine solche Schule besucht hat, ist nach § 12 lit a des Tiroler Landwirtschaftlichen
    Schulgesetzes 2012 nicht berufsschulpflichtig. -/
theorem frage_tir_vorher_besucht :
    ergebnis ⟨true, true, false, false, .offen⟩ = .vorherBesucht := rfl

/-- **Frage:** Ich bin in Tirol Lehrling in der Land- und Forstwirtschaft und habe bereits eine gleichwertige schulische Ausbildung
    absolviert. Muss mich die Schulbehörde befreien?
    **Antwort:** Ja, ganz oder teilweise. Bis zur Befreiung besteht die Pflicht weiter (§ 16 Abs 1 lit a Tiroler Landwirtschaftliches
    Schulgesetz 2012). -/
theorem frage_tir_gleichwertig :
    ergebnis ⟨true, false, false, true, .offen⟩ = .befreiungGeboten := rfl

/-- **Frage:** Ich bin in Tirol als volljähriger Lehrling in der Land- und Forstwirtschaft berufsschulpflichtig und gehe nicht
    hin. Welche Strafe droht mir?
    **Antwort:** Eine Geldstrafe bis zu 1.000 € (§ 128 Abs 1 Landwirtschaftliches Schulgesetz 2012). Bei
    minderjährigen Lehrlingen droht diese Strafe den Erziehungsberechtigten, die nicht für den Schulbesuch sorgen, oder dem
    Lehrberechtigten, wenn der Lehrling bei ihm wohnt (§ 14). -/
theorem frage_tir_strafe :
    AustrianLawLean.TirLWSchG.Berufsschulpflicht.strafe (.berufsschulpflichtige true) false true = .bisZu 100000 := by decide

/-! ## Schulverhältnis -/

/-- **Frage:** Sie besuchen eine landwirtschaftliche Fachschule in Tirol und haben im Jahreszeugnis genau ein „Nicht genügend“.
    Dürfen Sie trotzdem aufsteigen?
    **Antwort:** Ja, wenn alle Pflichtgegenstände beurteilt sind, Sie im selben Fach nicht schon im Jahr davor ein „Nicht genügend“
    hatten, das Fach später noch unterrichtet wird, kein vorgeschriebenes Praktikum fehlt und die Klassenkonferenz die Eignung
    feststellt (§ 89 Abs 3 und 4 Tiroler Landwirtschaftliches Schulgesetz 2012). -/
theorem frage_tir_ein_fleck :
    AustrianLawLean.TirLWSchG.Schulverhaeltnis.aufsteigen AustrianLawLean.TirLWSchG.Schulverhaeltnis.muster = .berechtigt := by
  decide

/-- **Frage:** Sie besuchen in Salzburg eine landwirtschaftliche Berufsschule und haben ein „Nicht genügend“ in einem Fach, das es
    in keiner höheren Schulstufe gibt. Dürfen Sie aufsteigen?
    **Antwort:** Nein. In Salzburg muss der Gegenstand auch an der Berufsschule in einer höheren Schulstufe vorgesehen sein (§ 58
    Abs 2 Salzburger Landwirtschaftliches Schulgesetz 2018). Sie können aber eine Wiederholungsprüfung ablegen (§ 57 Abs 1), außer
    die Note beruht auf einer Nachtragsprüfung. -/
theorem frage_sbg_ein_fleck_berufsschule :
    AustrianLawLean.SbgLWSchG.Schulverhaeltnis.aufsteigen
        { AustrianLawLean.SbgLWSchG.Schulverhaeltnis.muster with fachschule := false, hoeherVorgesehen := false } = .nichtBerechtigt ∧
      AustrianLawLean.SbgLWSchG.Schulverhaeltnis.wiederholungspruefung 1 0 = some true := by decide

/-- **Frage:** Eine landwirtschaftliche Schule in Tirol hat Ihnen am 8. Juni 2026 den Bescheid zugestellt, dass Sie nicht aufsteigen
    dürfen und Ihr Widerspruch erfolglos war. Können Sie sich mit der Beschwerde drei Wochen Zeit lassen?
    **Antwort:** Nein. Sie haben fünf Tage, um die Beschwerde an das Landesverwaltungsgericht bei der Schule einzubringen, hier bis
    15. Juni 2026; bei Versand mit der Post genügt die Aufgabe an diesem Tag (§ 117a Abs 1 Tiroler Landwirtschaftliches
    Schulgesetz 2012, § 33 Abs 3 AVG). -/
theorem frage_tir_beschwerde :
    AustrianLawLean.TirLWSchG.Schulverhaeltnis.beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ = some .ja ∧
      AustrianLawLean.TirLWSchG.Schulverhaeltnis.beschwerde ⟨2026, 6, 8⟩ ⟨2026, 6, 29⟩ = some .nein := by decide +kernel

/-- **Frage:** Darf man in Salzburg den Widerspruch gegen eine Entscheidung der landwirtschaftlichen Schule per E-Mail schicken?
    **Antwort:** Nein. Er ist schriftlich in Papierform oder per Telefax innerhalb von fünf Werktagen bei der Schule einzubringen
    (§ 97 Abs 1 Salzburger Landwirtschaftliches Schulgesetz 2018). -/
theorem frage_sbg_widerspruch_email :
    AustrianLawLean.SbgLWSchG.Schulverhaeltnis.widerspruch ⟨2026, 6, 8⟩ ⟨2026, 6, 10⟩ .email = some .nein := by decide +kernel

/-- **Frage:** Ihr schulpflichtiges Kind fehlt in Salzburg seit zwei Wochen unentschuldigt in der landwirtschaftlichen Fachschule.
    Gilt es damit als abgemeldet?
    **Antwort:** Nein. Die Abmeldung durch Fernbleiben gilt nur nach der allgemeinen Schulpflicht (§ 72 Abs 6 Salzburger
    Landwirtschaftliches Schulgesetz 2018). Die Erziehungsberechtigten sind aber über das Fernbleiben zu informieren. -/
theorem frage_sbg_fernbleiben_schulpflicht :
    AustrianLawLean.SbgLWSchG.Schulverhaeltnis.abgemeldet
      { AustrianLawLean.SbgLWSchG.Schulverhaeltnis.musterFern with schulpflichtErfuellt := false, tage := 14 }
      ⟨2026, 6, 30⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie haben in Tirol an einer landwirtschaftlichen Fachschule schon einmal eine Schulstufe wiederholt. Dürfen Sie noch
    einmal eine wiederholen?
    **Antwort:** Nein, grundsätzlich darf nur einmal wiederholt werden. Die Schulleitung kann auf Ansuchen die Höchstdauer des
    Schulbesuchs um ein Jahr verlängern; ob Sie dann noch einmal wiederholen dürfen, ist offen (§ 90 Abs 3 Tiroler
    Landwirtschaftliches Schulgesetz 2012). -/
theorem frage_tir_zweimal_wiederholen :
    AustrianLawLean.TirLWSchG.Schulverhaeltnis.wiederholen false 1 false = .darfNicht ∧
      AustrianLawLean.TirLWSchG.Schulverhaeltnis.wiederholen false 1 true = .offen := by decide

end AustrianLawLean.Fragen.LandwirtschaftsschulenSbgTir
