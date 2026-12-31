import AustrianLawLean.BgldGrStBG.Befreiung
import AustrianLawLean.SlbgBautenGrStBG.Befreiung
import AustrianLawLean.VlbgGrStBG.Befreiung

/-!
# Fragen: Grundsteuerbefreiung für Neubauten und Umbauten in Burgenland, Salzburg und Vorarlberg

Beispielfragen an die Module `BgldGrStBG`, `SlbgBautenGrStBG` und `VlbgGrStBG`. Die Antworten gelten im Modell (siehe
Dateikopf der Module, insbesondere die Annahmen zu Fristen und Lesarten). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundsteuerBefreiung

/-! ## Burgenland -/

open AustrianLawLean.BgldGrStBG in
/-- **Frage:** Ich baue in Burgenland ein Eigenheim, für das die Wohnbauförderung zugesichert ist. Der Bescheid über den
    Einheitswert wird am 13. März 2025 ausgestellt und wirkt ab 2025. Ich stelle den Antrag auf Grundsteuerbefreiung am letzten Tag der
    sechs Monate, am Samstag, dem 13. September 2025. Bekomme ich die Befreiung schon 2025?
    **Antwort:** Ja, im Modell. Der Antrag ist rechtzeitig, die Befreiung wirkt ab dem Beginnjahr 2025 (Grundlage: § 1 Abs 1,
    § 2 Abs 2 und § 3 Abs 2 des Burgenländischen Grundsteuerbefreiungsgesetzes 1995). -/
theorem frage_bgld_rechtzeitig :
    befreitImJahr beispielAntrag 2025 = .ja := by
  decide +kernel

open AustrianLawLean.BgldGrStBG in
/-- **Frage:** Wenn ich den Antrag in Burgenland erst am Dienstag, dem 16. September 2025, einbringe, bekomme ich dann noch 2025
    die Befreiung?
    **Antwort:** Nein, im Modell. Ein verspäteter Antrag wirkt erst ab dem 1. Jänner nach dem Einlangen, also ab 2026, und
    nur für den restlichen Zeitraum (§ 2 Abs 3 des Burgenländischen Grundsteuerbefreiungsgesetzes 1995). Das Ende der Frist
    ist dabei der 13. September 2025, verschoben auf Montag, den 15. September (Lesart des § 108 Abs 3 BAO). -/
theorem frage_bgld_verspaetet :
    befreitImJahr beispielSpaet 2025 = .nein ∧ befreitImJahr beispielSpaet 2026 = .ja := by
  decide +kernel

open AustrianLawLean.BgldGrStBG in
/-- **Frage:** Die Förderung für mein Haus in Burgenland wird 2028 gekündigt. Bis wann bekomme ich die Grundsteuerbefreiung?
    **Antwort:** Bis einschließlich 2028 im Modell: Die Befreiung erlischt mit Ablauf des Kalenderjahres, in dem die Kündigung
    wirksam wird (§ 5 Abs 1 des Burgenländischen Grundsteuerbefreiungsgesetzes 1995). -/
theorem frage_bgld_entzug :
    befreitImJahr beispielEntzug 2028 = .ja ∧ befreitImJahr beispielEntzug 2029 = .nein := by
  decide +kernel

/-! ## Salzburg -/

open AustrianLawLean.SlbgBautenGrStBG in
/-- **Frage:** In Salzburg habe ich ein früher bebautes Grundstück neu bebaut, die Geschoßfläche ist von 100 auf 150 m²
    gewachsen, und die Wohnung dient als Hauptwohnsitz. Sie ist seit 15. November 2010 bezugsfertig. Ich zeige die Fertigstellung am 30. September 2011 an. Gibt es die
    Befreiung schon 2011?
    **Antwort:** Ja, im Modell. Die Anzeige vor dem 1. Oktober des Jahres nach der Fertigstellung bewirkt den Beginn 2011
    (§ 4 Abs 3 des Salzburger Bauten-Grundsteuerbefreiungsgesetzes 1998; Lesart zu „dieses Jahres“). Voraussetzung ist, dass die
    Wohnung als Hauptwohnsitz dient (§ 2 Abs 2 und 3) und die Baubehörde die Übereinstimmung festgestellt hat (§ 4 Abs 3 Z 3;
    das Beispiel setzt beides voraus). -/
theorem frage_sbg_anzeige_vor_oktober :
    befreitImJahr beispielNeubau 2011 = .ja := by
  decide +kernel

open AustrianLawLean.SlbgBautenGrStBG in
/-- **Frage:** Dieselbe Bauführung in Salzburg (seit November 2010 bezugsfertig), aber ich zeige am 1. Oktober 2011 an. Ab wann bekomme ich die Befreiung?
    **Antwort:** Erst ab 2012, im Modell nicht schon 2011. Der Gesamtzeitraum von zwölf Jahren beginnt dennoch mit 2011
    (§ 4 Abs 4 des Salzburger Bauten-Grundsteuerbefreiungsgesetzes 1998). -/
theorem frage_sbg_anzeige_nach_oktober :
    befreitImJahr beispielSpaet 2011 = .nein ∧ befreitImJahr beispielSpaet 2012 = .ja := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VlbgGrStBG in
/-- **Frage:** Ich habe in Vorarlberg eine ungeförderte Mietwohnung gebaut, deren neu geschaffene Nutzfläche 81 m² beträgt. Bekomme ich die
    Grundsteuerbefreiung?
    **Antwort:** Nein, im Modell. Für Dienstnehmer- und Mietwohnungen gilt eine Grenze von 80 m² (§ 1 Abs 1 lit b des
    Vorarlberger Grundsteuerbefreiungsgesetzes). -/
theorem frage_vlbg_miet_81 :
    gegenstand { beispielFall with miet := true, gefoerdert := false, nutzflaecheNeu := 81 } = .nein := by
  decide +kernel

open AustrianLawLean.VlbgGrStBG in
/-- **Frage:** Die Vollendung meines Hauses in Vorarlberg ist am 8. Mai 2025 gemeldet. Ich stelle den Antrag am Sonntag,
    dem 9. Mai 2027. Ist das rechtzeitig?
    **Antwort:** Das ist offen. Die Zwei-Jahres-Frist endet am Samstag, dem 8. Mai 2027, und verschiebt sich nach der Lesart
    des § 108 Abs 3 BAO auf Montag, den 10. Mai. Ab 2027 gilt die Befreiung, wenn die übrigen Voraussetzungen erfüllt sind (§ 4 Abs 1 des Vorarlberger
    Grundsteuerbefreiungsgesetzes). -/
theorem frage_vlbg_frist_wochenende :
    wirkt beispielVerschoben 2026 = .offen ∧ wirkt beispielVerschoben 2027 = .ja := by
  decide +kernel

open AustrianLawLean.VlbgGrStBG in
/-- **Frage:** Ich baue in Vorarlberg eine Ferienwohnung, die nicht ganzjährig bewohnt wird. Bekomme ich die Befreiung?
    **Antwort:** Nein, im Modell. Wohnungen, die nicht ständig dem ganzjährigen Wohnungsbedarf dienen, sind ausgenommen
    (§ 1 Abs 4 des Vorarlberger Grundsteuerbefreiungsgesetzes). -/
theorem frage_vlbg_ferien :
    befreitImJahr { beispielFall with ganzjaehrig := false } 2026 = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.GrundsteuerBefreiung
