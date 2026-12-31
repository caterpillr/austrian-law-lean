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

/-- **Frage:** Sie betreiben im Burgenland eine Klimaanlage mit 12 kW. Müssen Sie sie alle drei Jahre überprüfen lassen?
    **Antwort:** Ja, die Pflicht gilt ab 12 kW (§ 39 Abs 1 Burgenländische Heizungs- und Klimaanlagenverordnung). Vor dem
    13. Oktober 2021 waren nur Klimaanlagen mit mehr als 12 kW erfasst, genau 12 kW also nicht. -/
theorem frage_bgld_12kw_ja :
    AustrianLawLean.BgldHKV.Ueberpruefung.klimaWaermepumpePruefung 12000 false = .jahre 3 := by
  decide

/-- **Frage:** Sie haben in Wien eine Klimaanlage mit genau 12 kW. Müssen Sie sie überprüfen lassen?
    **Antwort:** Nein, nach § 30 Abs 1 WHLKG beginnt die Pflicht erst bei mehr als 12 kW. -/
theorem frage_wien_12kw_nicht_geregelt :
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 12000 .nein = .nichtGeregelt := by
  decide

/-- **Frage:** Sie haben in Wien eine Klimaanlage mit 13 kW. Müssen Sie sie alle drei Jahre überprüfen lassen?
    **Antwort:** Ja, wenn die Anlage die Kriterien des § 23a WHLKG nicht einhält (§ 30 Abs 1 und 2). Hält sie sie ein, entfällt die
    Überprüfung (§ 30 Abs 7). -/
theorem frage_wien_13kw_ja :
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 13000 .nein = .jahre 3 ∧
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 13000 .ja = .entfaellt := by
  decide

/-! ## Feuerungsanlagen: Oberösterreich -/

/-- **Frage:** Sie haben in Oberösterreich einen Gaskessel mit 30 kW. Müssen Sie ihn alle zwei Jahre überprüfen lassen?
    **Antwort:** Ja, für Anlagen mit mehr als 15 und weniger als 50 kW gilt das (§ 25 Abs 1 Z 2 Oö. Luftreinhalte- und
    Energietechnikgesetz). -/
theorem frage_ooe_gaskessel_30kw_ja :
    AustrianLawLean.OoeLuftEG.Ueberpruefung.feuerungsRhythmus 30000 false false = .alleZweiJahre := by
  decide

/-- **Frage:** Sie heizen in Oberösterreich einen Kessel mit 30 kW mit nicht standardisierten biogenen Brennstoffen. Wie oft müssen
Sie ihn überprüfen lassen?
    **Antwort:** Jedes Jahr (§ 25 Abs 1 Z 3 lit b Oö. Luftreinhalte- und Energietechnikgesetz). Das ist eine Lesart, weil auch die
    Regel für Anlagen dieser Größe mit zwei Jahren passen könnte. -/
theorem frage_ooe_biogen_30kw :
    AustrianLawLean.OoeLuftEG.Ueberpruefung.feuerungsRhythmus 30000 false true = .jaehrlich := by
  decide

/-- **Frage:** Sie haben in Oberösterreich eine Klimaanlage mit 80 kW Kühlleistung. Müssen Sie sie jedes Jahr überprüfen lassen?
    **Antwort:** Ja, ab mehr als 70 kW (§ 31a Abs 1). Hat das Gebäude eine Gebäudeautomatisierung nach § 7 Abs 2, entfällt die
    Überprüfung. Ob ein Vertrag nach Abs 1a sie ersetzt, hängt davon ab, ob er gleich gut wirkt. -/
theorem frage_ooe_klima_80kw_ja :
    AustrianLawLean.OoeLuftEG.Ueberpruefung.klimaPruefung 80000 false false = .jaehrlich := by
  decide

/-! ## Rauchfangkehrer: Oberösterreich -/

/-- **Frage:** Sie haben in Oberösterreich einen Rauchfang, der mit Unterdruck arbeitet. Muss er alle zehn Jahre auf Dichtheit geprüft
werden?
    **Antwort:** Ja, bei Unterdruck alle zehn und bei Überdruck alle fünf Jahre (§ 32 Abs 3 Z 2 Oö. Luftreinhalte- und
    Energietechnikgesetz). -/
theorem frage_ooe_fang_unterdruck_ja :
    AustrianLawLean.OoeLuftEG.Kehrpflicht.dichtheitJahre .unterdruck = 10 := by
  decide

/-- **Frage:** Sie wechseln in Oberösterreich Ihren Rauchfangkehrer. Müssen Sie das der Behörde melden?
    **Antwort:** Ja, unverzüglich; eine Frist in Tagen nennt das Gesetz nicht (§ 36 Abs 1 Satz 2 Oö. Luftreinhalte- und
    Energietechnikgesetz). -/
theorem frage_ooe_wechsel_anzeige_ja :
    AustrianLawLean.OoeLuftEG.Kehrpflicht.anzeigePflicht false true = true := by
  decide

/-! ## Heizkessel: Salzburg -/

/-- **Frage:** Sie haben in Salzburg in einem Wohnhaus einen Heizkessel mit 80 kW ohne Gebäudeautomation mit Überwachung und Steuerung.
Müssen Sie alle zehn Jahre seine Energieeffizienz prüfen lassen?
    **Antwort:** Ja, ab mehr als 70 kW (§ 28 Abs 1 Salzburger Heizungsanlagen-Verordnung). -/
theorem frage_sbg_kessel_80kw_ja :
    AustrianLawLean.SbgHeizV.Inspektion.inspektionSbg 80000 true false false false false = .zehnJahre := by
  decide

/-- **Frage:** Ihr Wohnhaus in Salzburg hat eine laufende Überwachung und eine Steuerung der Heizung. Entfällt die
Energieeffizienz-Prüfung?
    **Antwort:** Ja, bei Wohngebäuden mit beidem entfällt sie (§ 28 Abs 3 Z 2 Salzburger Heizungsanlagen-Verordnung). -/
theorem frage_sbg_wohn_monitoring_entfaellt :
    AustrianLawLean.SbgHeizV.Inspektion.inspektionSbg 80000 true false false true false = .entfaelltAbs3 := by
  decide

/-! ## Vergleich der Schwellen -/

/-- **Frage:** Gilt für eine Klimaanlage mit genau 12 kW im Burgenland dasselbe wie in Wien?
    **Antwort:** Nein. Im Burgenland müssen Sie sie überprüfen lassen (§ 39 Abs 1, ab 12 kW), in Wien nicht (§ 30 Abs 1 WHLKG, erst
    bei mehr als 12 kW). Das Burgenland erfasst außerdem Wärmepumpen. -/
theorem frage_bgld_wien_12kw_unterschied :
    AustrianLawLean.BgldHKV.Ueberpruefung.klimaWaermepumpePruefung 12000 false = .jahre 3 ∧
    AustrianLawLean.WHLKG.Ueberpruefung.klimaDreiJahre 12000 .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.FeuerpolizeiHeizung
