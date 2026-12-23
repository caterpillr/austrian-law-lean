import AustrianLawLean.AussStrG.Vertretung
import AustrianLawLean.AussStrG.Verfahrensfuehrung

/-!
# Fragen: Verfahren außer Streitsachen

Beispielfragen an die Module des AußStrG (erstes Paket). Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ausserstreit

open AustrianLawLean.AussStrG.Vertretung in
/-- **Frage:** Brauche ich im Außerstreitverfahren einen Anwalt?
    **Antwort:** Vor dem Erstgericht und im Rekurs darfst du selbst auftreten (§ 4 Abs 1 AußStrG). Für den Revisionsrekurs zum Obersten Gerichtshof musst du dich
    vertreten lassen (§ 6 Abs 1 und 2): bei Verfahren mit möglichen Gegenanträgen durch einen Rechtsanwalt, in den in Abs 2 genannten Angelegenheiten auch durch
    einen Notar. Lässt du dich im Rekurs vertreten, dann nur durch Rechtsanwalt bzw. Notar. Annahme: Die angefochtene Entscheidung erging ab 1. Juli 2018; einzelne Gesetze
    (etwa das Mietrechtsgesetz) regeln die Vertretung anders. Praktisch: Kannst du dir keinen Anwalt leisten, beantrage Verfahrenshilfe innerhalb der Rechtsmittelfrist
    (§ 7 Abs 2 AußStrG). -/
theorem frage_anwalt_ausserstreit :
    selbstHandeln .erste = .besteht ∧ selbstHandeln .rekurs = .besteht ∧
    vertretungspflichtAm ⟨2026, 12, 1⟩ .revisionsrekurs false = some .besteht ∧
    vertreterBefugt6 .rekurs (.sonstiges true) .notar = .ausgeschlossen ∧ vertreterBefugt6 .rekurs .annahme .andere = .ausgeschlossen := by
  decide

open AustrianLawLean.AussStrG.Verfahrensfuehrung in
/-- **Frage:** Das Gericht fordert mich auf, mich zum Antrag zu äußern. Was passiert, wenn ich nicht reagiere?
    **Antwort:** Dann darf das Gericht annehmen, dass du gegen die Angaben der anderen Seite nichts einwendest (§ 17 AußStrG), wenn die Frist abgelaufen ist, die
    Aufforderung wie eine Klage zugestellt wurde und darauf hingewiesen hat. Es muss das nicht. Die Annahme reicht nur, soweit die Behauptungen nicht widerlegt
    sind und die andere Seite ein bestimmtes Begehren gestellt hat. Praktisch: Antworte innerhalb der Frist, auch knapp; hast du die Frist ohne Verschulden versäumt,
    bleibt nur die Wiedereinsetzung (§ 21 AußStrG), nicht das Nachholen im Rekurs (OGH RS0120657). -/
theorem frage_nicht_geaeussert :
    einwendungsverzicht musterSaeumnis = .besteht ∧ einwendungsverzicht { musterSaeumnis with heute := 100 } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with wieKlageZugestellt := false } = .ausgeschlossen ∧
    einwendungsverzicht { musterSaeumnis with geaeussert := true } = .ausgeschlossen := by
  decide

end AustrianLawLean.Fragen.Ausserstreit
