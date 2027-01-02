import AustrianLawLean.SlbgFleischUGV.Gebuehren
import AustrianLawLean.StmkFleischUEV.Entschaedigung

/-!
# Fragen: Fleischuntersuchungsgebühren und Entschädigung in Salzburg und der Steiermark

Beispielfragen an die Module `SlbgFleischUGV.Gebuehren` (Salzburger Fleischuntersuchungsgebühren-Verordnung 2024, Fassung vom
2. Jänner 2027) und `StmkFleischUEV.Entschaedigung` (Steiermärkische Fleischuntersuchungsentschädigungs-Verordnung 2024, Beträge
2026). Beträge in Cent. Die Steiermark-Fragen gelten nicht für 2027, weil die Änderung LGBl Nr 118/2026 nicht gelesen ist.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FleischuntersuchungLaender

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Sie lassen in Salzburg an einem Werktag um 10 Uhr ein einzelnes Ferkel (Schwein bis 25 kg) untersuchen. Müssen Sie dafür mindestens 41,11 Euro zahlen?
    **Antwort:** Ja. Die Gebühr für das Ferkel allein wären 3,78 Euro, aber die Mindestgebühr für eine Untersuchung am selben Ort beträgt 41,11 Euro (§ 1 Abs 2 der Salzburger Verordnung). -/
theorem frage_slbg_ferkel_mindest :
    SlbgFleischUGV.Gebuehren.gebuehrArbeitsgang ⟨2026, 6, 1⟩ .werktag 600 [(.schweinBis25, 1)] false = .betrag 4111 := by
  decide

/-- **Frage:** Sie lassen in Salzburg am Samstag um 22:30 Uhr zwanzig Rinder (über sechs Monate) untersuchen. Wird die Gebühr verdoppelt?
    **Antwort:** Ja, in der Lesart des Modells: Samstage zählen zu den Werktagen (§ 1 Abs 1: „an Werktagen, ausgenommen Samstage“), und für Werktage zwischen 22:00 und 5:30 Uhr kommen 100 % dazu: statt 241,60
    Euro sind es 483,20 Euro (§ 2 Abs 1 der Salzburger Verordnung). -/
theorem frage_slbg_samstag_nacht :
    SlbgFleischUGV.Gebuehren.gebuehrArbeitsgang ⟨2026, 6, 6⟩ .samstag 1350 [(.rindEinhuferUeber6, 20)] false = .betrag 48320 := by
  decide

/-- **Frage:** Ein Salzburger Betrieb lässt zwanzig Schafe über sechs Monate untersuchen. Zahlt er weniger als den Regelsatz?
    **Antwort:** Ja, aber nur dann, wenn alle vier Voraussetzungen vorliegen: Antrag, Zustimmung des Untersuchungsorgans, eine
    Schlachtkapazität des Betriebs von mehr als 300 Tieren im Jahr und elektronische Daten (Anm 1 zu Tarifpost 1.5). Dann sind es 64,80 Euro, sonst 75,60 Euro (Tarifpost 1.5, je 3,24 beziehungsweise 3,78 Euro). -/
theorem frage_slbg_schafe_ermaessigung :
    SlbgFleischUGV.Gebuehren.grundGebuehr .schafZiegeUeber6 20 true = 6480 ∧
    SlbgFleischUGV.Gebuehren.grundGebuehr .schafZiegeUeber6 20 false = 7560 := by
  decide

/-- **Frage:** Als Aufsichtsorgan in der Steiermark untersuchen Sie an einem Werktag um 10 Uhr in einem Kleinbetrieb zwei Einheiten, nur
    die Fleischuntersuchung. Betragen die Pauschalen dafür 34,95 Euro?
    **Antwort:** Ja: die erste Einheit ist halb (22,95 Euro), die zweite kostet 12,00 Euro (§ 2 Abs 1 Z 1 lit b und c der Steiermärkischen
    Entschädigungs-Verordnung 2024, Beträge 2026). Der Aufwandersatz nach Anlage 1 kommt dazu und ist nicht modelliert. -/
theorem frage_stmk_zwei_einheiten :
    StmkFleischUEV.Entschaedigung.pauschaleGesamt ⟨2026, 3, 2⟩ .kleinbetrieb .werktag 600 false true 2 = .betrag 3495 := by
  decide

/-- **Frage:** Als Aufsichtsorgan in der Steiermark sollen Sie am Samstag um 9 Uhr in einem Kleinbetrieb eine Einheit untersuchen. Der
    Betrieb hat das nicht ausdrücklich verlangt. Steht fest, wie viel Sie bekommen?
    **Antwort:** Nein. Einen Zuschlag gibt es dann nicht, und ob am Samstag die Grundpauschale gebührt, sagt der Text nicht
    ausdrücklich. Der Zuschlag von 50 % ist nur für Untersuchungen auf ausdrückliches Verlangen des Unternehmers vorgesehen
    (§ 2 Abs 2 Z 1). Verlangt er es, sind es 68,85 Euro statt 45,90 Euro. -/
theorem frage_stmk_samstag_verlangt :
    StmkFleischUEV.Entschaedigung.pauschaleGesamt ⟨2026, 3, 7⟩ .kleinbetrieb .samstag 540 false false 1 = .offen ∧
    StmkFleischUEV.Entschaedigung.pauschaleGesamt ⟨2026, 3, 7⟩ .kleinbetrieb .samstag 540 true false 1 = .betrag 6885 := by
  decide

end AustrianLawLean.Fragen.FleischuntersuchungLaender
