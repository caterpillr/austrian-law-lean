import AustrianLawLean.Gerichte.Uebersicht

/-!
# Fragen: Welches Gericht?

Beispielfragen zu den Zuständigkeiten. Die Antworten gelten im Modell (siehe `Gerichte.Uebersicht` und die dort genannten Module) und für die am 26. Dezember 2026 geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gerichte

open AustrianLawLean.Gerichte.Uebersicht

/-- **Frage:** Jemand schuldet mir 18 000 Euro. Muss ich beim Bezirksgericht oder beim Landesgericht klagen?
    **Antwort:** In der Regel beim Landesgericht, denn die Grenze für das Bezirksgericht ist 15 000 Euro (§ 49 Abs 1 JN). Bei Mietstreit und bei manchem Unterhalt bleibt es
    trotzdem beim Bezirksgericht, und Klagen gegen eine im Firmenbuch eingetragene Firma aus einem Geschäft für ihr Unternehmen gehen in Wien an das Handelsgericht. Örtlich ist meist das Gericht zuständig, wo die
    andere Person wohnt oder sich gewöhnlich aufhält (§ 66 JN); in manchen Fällen dürfen Sie auch anderswo klagen oder müssen es. Vor dem Landesgericht brauchen Sie eine Anwältin oder einen Anwalt. -/
theorem frage_betrag_ueber_grenze :
    zivil none 1800000 = .lg ∧ zivil (some .bestand) 1800000 = .bg ∧ zivil (some .unterhalt) 1800000 = .bg ∧
    handel 1800000 true = some .hg ∧
    JN.Zustaendigkeit.allgemeineGerichtsstaende { wohnsitze := [1], aufenthalte := [2] } = [1, 2] := by
  decide

/-- **Frage:** Ich habe wegen eines Verkehrsdelikts ein Straferkenntnis bekommen und will mich wehren. Welches Gericht entscheidet?
    **Antwort:** Das Landesverwaltungsgericht, auch wenn die Polizei gestraft hat, in Wien bei der Parkometerabgabe (etwa ohne Parkschein) aber das Bundesfinanzgericht (§ 5 WAOR).
    Sie haben nur vier Wochen Zeit und geben die Beschwerde bei der Behörde ab, die gestraft hat, nicht beim Gericht (§§ 7, 12 VwGVG). Bei kleinen Strafen (höchstens 750 Euro angedroht, keine Haft möglich, höchstens 400 Euro verhängt)
    gibt es danach keine Revision wegen Verletzung Ihrer Rechte an den Verwaltungsgerichtshof (§ 25a Abs 4 VwGG). -/
theorem frage_straferkenntnis_verkehr :
    verkehrsstrafe = [.lvwg, .bfg] ∧ VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40001 = .greiftNicht := by
  decide

/-- **Frage:** Die Pensionsversicherung hat mir das Pflegegeld abgelehnt. Bei welchem Gericht klage ich?
    **Antwort:** Beim Landesgericht, in Wien beim Arbeits- und Sozialgericht Wien (§ 3 ASGG). Sie haben nur drei Monate ab Zustellung des Bescheides, danach können Sie den Anspruch nicht mehr einklagen (§ 67 Abs 2 ASGG).
    Örtlich zählt, wo Sie wohnen oder sich gewöhnlich aufhalten (§ 7 Abs 1 ASGG); ohne Wohnsitz im Inland gelten eigene Regeln. In erster Instanz brauchen Sie keinen Anwalt (§ 39 Abs 3 ASGG). -/
theorem frage_pflegegeld_gericht :
    arbeit false = .lg ∧ arbeit true = .asg ∧
    ASGG.Zustaendigkeit.sozialZustaendig .leistung 1 ⟨[1], [], []⟩ = some .besteht ∧
    ASGG.Zustaendigkeit.sozialZustaendig .leistung 2 ⟨[1], [], []⟩ = some .ausgeschlossen ∧
    ASGG.Zustaendigkeit.sozialZustaendig .leistung 1 ⟨[], [], []⟩ = none := by
  decide

end AustrianLawLean.Fragen.Gerichte
