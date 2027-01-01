import AustrianLawLean.BgldGrStBG.Befreiung
import AustrianLawLean.SlbgBautenGrStBG.Befreiung
import AustrianLawLean.VlbgGrStBG.Befreiung

/-!
# Fragen: Grundsteuerbefreiung für Neubauten und Umbauten in Burgenland, Salzburg und Vorarlberg

Beispielfragen an die Module `BgldGrStBG`, `SlbgBautenGrStBG` und `VlbgGrStBG`. Die Annahmen zu Fristen und Lesarten stehen in den
Dateiköpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundsteuerBefreiung

/-! ## Burgenland -/

open AustrianLawLean.BgldGrStBG in
/-- **Frage:** Sie bauen im Burgenland eine neue Wohnung (Neubau oder Aufbau), für die die Wohnbauförderung zugesichert ist. Der Bescheid über
    den Einheitswert wird am 13. März 2025 ausgestellt und wirkt ab 2025. Sie bringen den Antrag auf Grundsteuerbefreiung am Samstag, dem
    13. September 2025, bei der Gemeinde ein. Gibt es die Befreiung schon 2025?
    **Antwort:** Ja. Der Antrag ist rechtzeitig, denn er ist innerhalb von sechs Monaten ab Ausstellung des Bescheids eingebracht. Die
    Befreiung gilt ab 2025, solange die Förderung nicht gekündigt, eingestellt oder widerrufen wird (§ 1 Abs 1, § 2 Abs 2 und § 3 Abs 2
    des Burgenländischen Grundsteuerbefreiungsgesetzes 1995). -/
theorem frage_bgld_rechtzeitig :
    befreitImJahr beispielAntrag 2025 = .ja := by
  decide +kernel

open AustrianLawLean.BgldGrStBG in
/-- **Frage:** Sie bringen denselben Antrag im Burgenland erst am Dienstag, dem 16. September 2025, ein. Gibt es die Befreiung noch 2025?
    **Antwort:** Nein, erst ab 2026, und nur für die restliche Dauer. Die sechs Monate enden am Samstag, dem 13. September 2025; der
    nächste Werktag ist Montag, der 15. September. Schicken Sie den Antrag mit der Post, zählt der Tag der Aufgabe: War das spätestens der
    13. September, gilt die Befreiung schon 2025 (§ 2 Abs 3 und § 3 Abs 2 des Burgenländischen Grundsteuerbefreiungsgesetzes 1995, § 108
    Abs 4 der Bundesabgabenordnung). -/
theorem frage_bgld_verspaetet :
    befreitImJahr beispielSpaet 2025 = .nein ∧ befreitImJahr beispielSpaet 2026 = .ja ∧
    befreitImJahr { beispielSpaet with postAufgabe := some ⟨2025, 9, 13⟩ } 2025 = .ja := by
  decide +kernel

open AustrianLawLean.BgldGrStBG in
/-- **Frage:** Sie haben im Burgenland eine Grundsteuerbefreiung für Ihr gefördertes Haus, und die Förderung wird 2028 gekündigt. Bis wann
    gilt die Befreiung?
    **Antwort:** Bis Ende 2028. Die Befreiung erlischt mit Ablauf des Kalenderjahres, in dem die Kündigung wirksam wird (§ 5 Abs 1 des
    Burgenländischen Grundsteuerbefreiungsgesetzes 1995). -/
theorem frage_bgld_entzug :
    befreitImJahr beispielEntzug 2028 = .ja ∧ befreitImJahr beispielEntzug 2029 = .nein := by
  decide +kernel

/-! ## Salzburg -/

open AustrianLawLean.SlbgBautenGrStBG in
/-- **Frage:** Sie haben in Salzburg für Ihren Neubau (bezugsfertig 2020, rechtzeitig angezeigt, baubehördlich festgestellt, als
    Hauptwohnsitz genutzt) eine Grundsteuerbefreiung bis 2032. Das Salzburger Gesetz ist seit 1. Jänner 2027 aufgehoben. Gilt Ihre
    Befreiung 2027 noch?
    **Antwort:** Ja, wenn sie bis 31. Dezember 2026 gewährt wurde: Gewährte Befreiungen bleiben unberührt. Wurde sie bis dahin nicht gewährt,
    gibt es 2027 keine Befreiung. Haben Sie noch keinen Bescheid der Gemeinde, fragen Sie dort nach dem Stand (§ 2 des
    Aufhebungsgesetzes LGBl. Nr. 69/2026). -/
theorem frage_sbg_aufhebung :
    befreitImJahr { beispielJung with gewaehrtBis2026 := .ja } 2027 = .ja ∧
    befreitImJahr { beispielJung with gewaehrtBis2026 := .nein } 2027 = .nein := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VlbgGrStBG in
/-- **Frage:** Sie haben in Vorarlberg 2025 eine Mietwohnung ohne Förderung gebaut, ganzjährig bewohnt, mit 81 m² neu geschaffener
    Nutzfläche. Gibt es die Grundsteuerbefreiung?
    **Antwort:** Nein. Für Dienstnehmer- und Mietwohnungen gilt ohne Förderung eine Grenze von 80 m² neu geschaffener Nutzfläche (§ 1
    Abs 1 lit b des Vorarlberger Grundsteuerbefreiungsgesetzes). -/
theorem frage_vlbg_miet_81 :
    gegenstand { beispielFall with miet := true, gefoerdert := false, nutzflaecheNeu := 81 } ⟨2025, 5, 10⟩ = .nein := by
  decide +kernel

open AustrianLawLean.VlbgGrStBG in
/-- **Frage:** Sie haben in Vorarlberg eine geförderte, ganzjährig bewohnte Wohnung mit 120 m² gebaut und die Vollendung am 8. Mai 2025
    gemeldet, ohne früher einzuziehen. Sie bringen den Antrag am Sonntag, dem 9. Mai 2027, ein. Gibt es die Befreiung schon 2026?
    **Antwort:** Nicht sicher. Die zwei Jahre enden am Samstag, dem 8. Mai 2027; ob auch noch Montag, der 10. Mai, genügt, ist offen. Ab
    2027 gilt die Befreiung. Haben Sie den Antrag spätestens am 8. Mai zur Post gegeben, gilt sie schon ab 2026 (§ 4 Abs 1 des
    Vorarlberger Grundsteuerbefreiungsgesetzes, § 108 der Bundesabgabenordnung). -/
theorem frage_vlbg_frist_wochenende :
    wirkt beispielVerschoben 2026 = .offen ∧ wirkt beispielVerschoben 2027 = .ja ∧
    wirkt { beispielVerschoben with postAufgabe := some ⟨2027, 5, 8⟩ } 2026 = .ja := by
  decide +kernel

open AustrianLawLean.VlbgGrStBG in
/-- **Frage:** Sie bauen in Vorarlberg eine Ferienwohnung, die nicht ganzjährig bewohnt wird. Gibt es die Grundsteuerbefreiung?
    **Antwort:** Nein. Wohnungen, die nicht ständig einem ganzjährigen Wohnungsbedarf dienen, sind ausgenommen (§ 1 Abs 4 des
    Vorarlberger Grundsteuerbefreiungsgesetzes). -/
theorem frage_vlbg_ferien :
    befreitImJahr { beispielFall with ganzjaehrig := false } 2026 = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.GrundsteuerBefreiung
