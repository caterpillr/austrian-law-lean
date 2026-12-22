import AustrianLawLean.VOG.AntragAllaussagen

/-!
# Fragen: Verbrechensopfer, Antragsfrist

Beispielfragen an `AustrianLawLean.VOG.AntragAllaussagen` (§ 10 Abs 1 und 1a VOG). Die Antworten gelten im Modell
(siehe Dateikopf der Module; Monate ab einem gemeinsamen Bezugspunkt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VerbrechensopferAntrag

open VOG.Antrag VOG.Leistungen

/-- **Frage:** Ich war Opfer einer Tat und beantrage die Heilfürsorge erst 40 Monate nach dem Monat der Verletzung. Gibt es sie dann noch, und ab wann?
    **Antwort:** Ja, im Modell mit Beginn des Monats nach dem Antrag (Monat 41). Ausnahme: Für die Kosten psychotherapeutischer Krankenbehandlung nach
    § 4 Abs 5 VOG gilt keine Frist (§ 10 Abs 1 Satz 4), sie gibt es ab dem Monat der Voraussetzungen. Innerhalb von drei Jahren hätte auch die übrige Heilfürsorge
    ab dem Monat gegolten, in dem die Voraussetzungen erfüllt waren (§ 10 Abs 1 Satz 1 und 2 VOG). **Annahmen:** Die Tat war ab dem 1. Jänner 2020
    (§ 16 Abs 22; für frühere Taten entscheidet das Modell nicht); 40 Monate liegen nach jeder Zählung außerhalb
    der drei Jahre (im 36. und 37. Monat wäre die Antwort offen, `letzter_monat_offen`), die Voraussetzungen lagen schon im Monat der Verletzung vor. -/
theorem heilfuersorge_spaet_beantragt :
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0,
             kostenNach4Abs5 := false, tattag := ⟨2022, 5, 1⟩ } = .abMonat 41 ∧
    beginn { leistung := .heilfuersorge, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0,
             kostenNach4Abs5 := true, tattag := ⟨2022, 5, 1⟩ } = .abMonat 0 := by
  decide

/-- **Frage:** Gilt für die Pauschalentschädigung für Schmerzengeld dieselbe Regel, wenn ich erst nach drei Jahren beantrage?
    **Antwort:** Offen: Satz 2 nennt die Pauschale (§ 2 Z 10) nicht; das Modell gibt dafür „nicht geregelt“ aus
    (und nicht „kein Anspruch“). Ausnahme nach Abs 1a: bei einem zur Tatzeit Minderjährigen, wenn der Antrag binnen drei Jahren nach rechtskräftigem Ende des Strafverfahrens kommt und Urteil oder Gutachten die schwere Körperverletzung ausdrücklich bestätigt.
    (Abs 1a: „bei Erfüllung der sonstigen Voraussetzungen“.)
    **Annahmen:** Die Tat war ab dem 1. Jänner 2020 (§ 16 Abs 22); 40 Monate nach dem Monat der Verletzung sind sicher mehr als drei Jahre. -/
theorem pauschale_spaet_beantragt :
    beginn { leistung := .pauschalentschaedigung, monatEreignis := 0, monatAntrag := 40, monatVoraussetzungen := 0,
             kostenNach4Abs5 := false, tattag := ⟨2022, 5, 1⟩ } = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.VerbrechensopferAntrag
