import AustrianLawLean.Gerichte.Uebersicht

/-!
# Fragen: Welches Gericht?

Beispielfragen zu den Zuständigkeiten. Die Antworten gelten im Modell (siehe `Gerichte.Uebersicht` und die dort genannten Module) und für die am 26. Dezember 2026 geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gerichte

open AustrianLawLean.Gerichte.Uebersicht

/-- **Frage:** Jemand schuldet mir 18 000 Euro. Muss ich beim Bezirksgericht oder beim Landesgericht klagen?
    **Antwort:** In der Regel beim Landesgericht, denn die Grenze für das Bezirksgericht ist 15 000 Euro (§ 49 Abs 1 JN). Bei Mietstreit oder Unterhalt bleibt es
    trotzdem beim Bezirksgericht, und Klagen gegen eine Firma aus einem Geschäft für ihr Unternehmen gehen in Wien an das Handelsgericht. Örtlich ist meist das Gericht zuständig, wo die
    andere Person wohnt oder sich gewöhnlich aufhält (§ 66 JN); in manchen Fällen dürfen Sie auch anderswo klagen oder müssen es. -/
theorem frage_betrag_ueber_grenze :
    zivil none 1800000 = .lg ∧ zivil (some .bestand) 1800000 = .bg ∧ zivil (some .unterhalt) 1800000 = .bg ∧
    handel 1800000 true = some .hg ∧
    JN.Zustaendigkeit.allgemeineGerichtsstaende { wohnsitze := [1], aufenthalte := [2] } = [1, 2] := by
  decide

/-- **Frage:** Ich habe wegen eines Verkehrsdelikts ein Straferkenntnis bekommen und will mich wehren. Welches Gericht entscheidet?
    **Antwort:** Das Landesverwaltungsgericht, auch wenn die Polizei gestraft hat: Die Straßenpolizei wird von den Ländern vollzogen (Art 11 Abs 1 Z 4, Art 131 Abs 1
    B-VG). Gegen dessen Erkenntnis ist bei kleinen Strafen die Revision an den Verwaltungsgerichtshof ausgeschlossen: wenn höchstens 750 Euro angedroht waren, keine
    Freiheitsstrafe möglich war und höchstens 400 Euro verhängt wurden (§ 25a Abs 4 VwGG). Wie und bis wann Sie sich wehren, steht in der Rechtsmittelbelehrung. -/
theorem frage_straferkenntnis_verkehr :
    verwaltung ⟨false, false, false⟩ = .lvwg ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40000 = .revisionAusgeschlossen ∧
    VwGG.AllgemeineBestimmungen.revisionNachAbs4 true true 75000 false 40001 = .greiftNicht := by
  decide

/-- **Frage:** Die Pensionsversicherung hat mir das Pflegegeld abgelehnt. Bei welchem Gericht klage ich?
    **Antwort:** Beim Landesgericht, in Wien beim Arbeits- und Sozialgericht Wien (§ 3 ASGG). Örtlich zählt nur, wo Sie wohnen oder sich gewöhnlich aufhalten
    (§ 7 Abs 1 ASGG); ohne Wohnsitz im Inland gelten eigene Regeln. Wie lange Sie Zeit haben, steht im Bescheid. -/
theorem frage_pflegegeld_gericht :
    arbeit false = .lg ∧ arbeit true = .asg ∧
    ASGG.Zustaendigkeit.sozialZustaendig 1 [1] = .besteht ∧ ASGG.Zustaendigkeit.sozialZustaendig 2 [1] = .ausgeschlossen ∧
    ASGG.Zustaendigkeit.sozialZustaendig 1 [] = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.Gerichte
