import AustrianLawLean.VOG.AntragAllaussagen

/-!
# Fragen: Verbrechensopfer, Antragsfrist

Beispielfragen an `AustrianLawLean.VOG.AntragAllaussagen` (§ 10 Abs 1 und 1a VOG). Die Antworten gelten im Modell
(siehe Dateikopf der Module; Monate ab einem gemeinsamen Bezugspunkt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VerbrechensopferAntrag

open VOG.Antrag VOG.Leistungen

/-- **Frage:** Ich war Opfer einer Tat und beantrage die Heilfürsorge erst 40 Monate nach dem Monat der Verletzung. Gibt es sie dann noch, und ab wann?
    **Antwort:** Ja, im Modell mit Beginn des Monats nach dem Antrag (Monat 41); innerhalb von drei Jahren hätte sie ab dem Monat gegolten,
    in dem die Voraussetzungen erfüllt waren (§ 10 Abs 1 Satz 1 und 2 VOG). **Annahme:** „binnen drei Jahren“ gilt als höchstens
    36 Monate nach dem Monat der Verletzung, die Voraussetzungen lagen schon im Monat der Verletzung vor. -/
theorem heilfuersorge_spaet_beantragt :
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0 } = .abMonat 41 := by
  decide

/-- **Frage:** Gilt für die Pauschalentschädigung für Schmerzengeld dieselbe Regel, wenn ich erst nach drei Jahren beantrage?
    **Antwort:** Offen: Satz 2 nennt die Pauschale (§ 2 Z 10) nicht; das Modell gibt dafür „nicht geregelt“ aus
    (und nicht „kein Anspruch“). Ausnahme nach Abs 1a: bei einem zur Tatzeit Minderjährigen, wenn der Antrag binnen drei Jahren nach rechtskräftigem Ende des Strafverfahrens kommt und Urteil oder Gutachten die schwere Körperverletzung ausdrücklich bestätigt.
    (Abs 1a: „bei Erfüllung der sonstigen Voraussetzungen“.)
    **Annahme:** „binnen drei Jahren“ gilt als höchstens 36 Monate nach dem Monat der Verletzung. -/
theorem pauschale_spaet_beantragt :
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0 } = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.VerbrechensopferAntrag
