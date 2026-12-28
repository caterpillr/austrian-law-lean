import AustrianLawLean.BgldHKV.Ueberpruefung
import AustrianLawLean.OoeLuftEG.Ueberpruefung
import AustrianLawLean.OoeLuftEG.Kehrpflicht
import AustrianLawLean.SbgHeizV.Inspektion
import AustrianLawLean.WHLKG.Ueberpruefung

/-!
# Fragen: Feuerpolizei, Heizungsanlagen und Kehrpflicht

Beispielfragen an die Module dieses Pakets (Burgenland, Oberösterreich, Salzburg, Wien). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeuerpolizeiHeizung

/-! ## Heizungsanlagen und Klimaanlagen: Überprüfung nach Landesrecht -/

/-- **Frage:** Muss eine Klimaanlage mit 12 kW in Burgenland seit 13. Oktober 2021 alle drei Jahre überprüft werden?
    **Antwort:** Ja, nach § 39 Abs 1 der Burgenländischen Heizungs- und Klimaanlagenverordnung 2019 („ab 12 kW“, dreijährig). Für Sachverhalte vor dem 13. Oktober 2021 ist die Antwort offen (damals nur Klimaanlagen „mehr als 12 kW“). -/
theorem frage_bgld_12kw_ja :
    AustrianLawLean.BgldHKV.Ueberpruefung.klimaWaermepumpePruefung 12000 false = .jahre 3 := by
  decide

/-- **Frage:** Muss in Wien eine Klimaanlage mit genau 12 kW überprüft werden?
    **Antwort:** Nein, aus § 30 Abs 1 des Wiener WHLKG 2015 folgt keine Pflicht: sie beginnt bei „mehr als 12 kW“. Das Modell gibt dafür „nicht geregelt“ aus. -/
theorem frage_wien_12kw_nicht_geregelt :
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 12000 .nein = .nichtGeregelt := by
  decide

/-- **Frage:** Muss in Wien eine Klimaanlage mit 13 kW alle drei Jahre überprüft werden?
    **Antwort:** Ja, nach § 30 Abs 1 WHLKG 2015 (mehr als 12 kW, dreijährige Überprüfung nach Abs 2), wenn die Kriterien des § 23a nicht eingehalten werden; werden sie eingehalten, entfällt die Überprüfung (Abs 7). -/
theorem frage_wien_13kw_ja :
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 13000 .nein = .jahre 3 ∧
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 13000 .ja = .entfaellt := by
  decide

/-! ## Feuerungsanlagen: Oberösterreich -/

/-- **Frage:** Muss ein Gaskessel mit 30 kW in Oberösterreich alle zwei Jahre überprüft werden?
    **Antwort:** Ja, nach § 25 Abs 1 Z 2 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002 (mehr als 15 kW bis unter 50 kW, zweijährig). Die Zuordnung zu Z 3 entfällt, weil kein nicht standardisierter biogener Brennstoff verwendet wird. -/
theorem frage_ooe_gaskessel_30kw_ja :
    AustrianLawLean.OoeLuftEG.Ueberpruefung.feuerungsRhythmus 30000 false false = .alleZweiJahre := by
  decide

/-- **Frage:** Wie oft muss in Oberösterreich ein Kessel mit 30 kW überprüft werden, wenn er mit nicht standardisierten biogenen Brennstoffen (etwa Stroh) beschickt wird?
    **Antwort:** Jährlich nach dem Modell (§ 25 Abs 1 Z 3 lit b, als besondere Regel vor Z 2). Das ist eine Lesart; nach der Leistung allein wären es zwei Jahre. -/
theorem frage_ooe_biogen_30kw :
    AustrianLawLean.OoeLuftEG.Ueberpruefung.feuerungsRhythmus 30000 false true = .jaehrlich := by
  decide

/-- **Frage:** Muss eine Klimaanlage mit 80 kW Kühlleistung in Oberösterreich jährlich überprüft werden?
    **Antwort:** Ja, nach § 31a Abs 1 (mehr als 70 kW, jährlich), sofern das Gebäude nicht mit Gebäudeautomatisierung nach § 7 Abs 2 ausgestattet ist (dann entfällt die Inspektion nach Abs 1b). Ein Vertrag nach Abs 1a ist eine Ausnahme nur bei gleichwertiger Wirkung; das Modell gibt dann „offen“ aus. -/
theorem frage_ooe_klima_80kw_ja :
    AustrianLawLean.OoeLuftEG.Ueberpruefung.klimaPruefung 80000 false false = .jaehrlich := by
  decide

/-! ## Rauchfangkehrer: Oberösterreich -/

/-- **Frage:** Muss ein Fang im Unterdruck in Oberösterreich alle zehn Jahre auf Dichtheit geprüft werden?
    **Antwort:** Ja, nach § 32 Abs 3 Z 2 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002 (Unterdruck: zehn Jahre; Überdruck: fünf Jahre). -/
theorem frage_ooe_fang_unterdruck_ja :
    AustrianLawLean.OoeLuftEG.Kehrpflicht.dichtheitJahre .unterdruck = 10 := by
  decide

/-- **Frage:** Muss ich in Oberösterreich die Behörde informieren, wenn ich den Rauchfangkehrer wechsle?
    **Antwort:** Ja, nach § 36 Abs 1 Satz 2 des Oö. Luftreinhalte- und Energietechnikgesetzes 2002 („unverzüglich“, ohne Frist im Text). Die Pflicht trifft die verfügungsberechtigte Person. -/
theorem frage_ooe_wechsel_anzeige_ja :
    AustrianLawLean.OoeLuftEG.Kehrpflicht.anzeigePflicht false true = true := by
  decide

/-! ## Heizkessel: Salzburg -/

/-- **Frage:** Muss ein Heizkessel mit 80 kW in einem Wohnhaus in Salzburg alle zehn Jahre einer Energieeffizienz-Inspektion unterzogen werden, ohne Gebäudeautomation mit Überwachung und Steuerung?
    **Antwort:** Ja, nach § 28 Abs 1 der Salzburger Heizungsanlagen-Verordnung 2010 (mehr als 70 kW, zehn Jahre). -/
theorem frage_sbg_kessel_80kw_ja :
    AustrianLawLean.SbgHeizV.Inspektion.inspektionSbg 80000 true false false false false = .zehnJahre := by
  decide

/-- **Frage:** Entfällt in Salzburg für ein Wohnhaus mit Überwachung und Steuerung die Energieeffizienz-Inspektion?
    **Antwort:** Ja, sie entfällt: Nach § 28 Abs 3 Z 2 entfällt sie für Wohngebäude mit einer kontinuierlichen Überwachungs- und einer Steuerungsfunktion. -/
theorem frage_sbg_wohn_monitoring_entfaellt :
    AustrianLawLean.SbgHeizV.Inspektion.inspektionSbg 80000 true false false true false = .entfaelltAbs3 := by
  decide

/-! ## Vergleich der Schwellen -/

/-- **Frage:** Ist eine Klimaanlage mit genau 12 kW in Burgenland und in Wien gleich zu behandeln?
    **Antwort:** Nein. Burgenland erfasst sie (§ 39 Abs 1, „ab 12 kW“), Wien nicht (§ 30 Abs 1, „mehr als 12 kW“). Burgenland erfasst außerdem Wärmepumpen, Wien nennt sie in § 30 nicht. -/
theorem frage_bgld_wien_12kw_unterschied :
    AustrianLawLean.BgldHKV.Ueberpruefung.klimaWaermepumpePruefung 12000 false = .jahre 3 ∧
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 12000 .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.FeuerpolizeiHeizung
