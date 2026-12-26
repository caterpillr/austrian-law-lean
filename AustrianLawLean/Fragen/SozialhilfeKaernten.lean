import AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen
import AustrianLawLean.KtnSHG.Einsatz
import AustrianLawLean.KtnSHG.Arbeitskraft
import AustrianLawLean.KtnSHG.Kuerzung
import AustrianLawLean.KtnSHG.Zuschlaege
import AustrianLawLean.KtnSHG.Verfahren
import AustrianLawLean.KtnSHG.Ersatz

/-!
# Fragen: Sozialhilfe in Kärnten (K-SHG 2021)

Beispielfragen zu `AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen` und den Modulen zu Einsatz der Mittel und der Arbeitskraft, Kürzung,
Zuschlägen, Verfahren, Rückerstattung und Kostenersatz. Die Antworten zu Fristen und Beträgen gelten für Fälle zum angegebenen Datum. Annahmen und Auslegungen stehen im Kopf der Module;
der Richtsatz ist ein Parameter, kein Betrag einer Verordnung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeKaernten

open AustrianLawLean.KtnSHG.Lebensunterhalt AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen

/-- **Frage:** Sie leben in Kärnten zu dritt als Erwachsene in einem Haushalt. Bekommt jede Person bei Ihnen weniger als eine Person in einem Paar?
    **Antwort:** Ja, wenn alle drei Anspruch haben und keine Kinder dabei sind. Die dritte Person zählt mit weniger als die ersten zwei. Ohne Kürzung sind es je Person gut 61 statt 70 Prozent des Richtsatzes. Oft wird dann noch anteilig gekürzt (§ 13). -/
theorem frage_drei_erwachsene_je_person :
    haushaltErwachsenPct 3 * 2 < haushaltErwachsenPct 2 * 3 :=
  pro_kopf_ab_zwei_streng 2 (by decide)

/-- **Frage:** Sie ziehen in Kärnten acht Kinder allein groß. Bekommen Sie mehr als ein Paar mit denselben acht Kindern?
    **Antwort:** Ja, nach den Prozentsätzen in § 12. Bei sieben Kindern ist es umgekehrt. Das Gesetz selbst vergleicht die beiden Haushalte nicht. Die Obergrenze in § 13 ändert daran nichts. -/
theorem frage_alleinerziehend_acht_kinder :
    haushaltErwachsenPct 2 + minderjaehrigPct 8 < alleinerziehendPct 8 ∧
    alleinerziehendPct 7 < haushaltErwachsenPct 2 + minderjaehrigPct 7 := by
  decide

/-- **Frage:** Sie sind in Kärnten drei Erwachsene und der Richtsatz beträgt 1 000 Euro. Geht die Rechnung nach § 12 ohne Rest auf?
    **Antwort:** Ja, bei einem Richtsatz in vollen Euro kommen 1 850 Euro heraus. Das Gesetz sagt nichts zum Runden. Bei Geldleistungen ohne Ausnahme wird dann auf 1 750 Euro gekürzt (§ 13). -/
theorem frage_rundung_voller_euro :
    summe 100000 (haushaltErwachsenPct 3) = 185000 ∧ 100000 * haushaltErwachsenPct 3 % 100 = 0 :=
  by decide

/-- **Frage:** Sie beziehen in Kärnten Sozialhilfe und haben 5 000 Euro auf dem Sparbuch. Wird das angerechnet? Der Richtsatz ist 1 000 Euro, Jänner 2026.
    **Antwort:** Nein, wenn Sie kein anderes verwertbares Vermögen haben. Frei bleibt Vermögen bis zum Sechsfachen des Richtsatzes, hier 6 000 Euro (§ 8). -/
theorem frage_sparbuch :
    AustrianLawLean.KtnSHG.Einsatz.vermoegenAnzurechnen ⟨2026, 1, 15⟩ 500000 0 100000 = some 0 := by decide

/-- **Frage:** Sie beginnen in Kärnten während des Bezugs zu arbeiten und verdienen 900 Euro netto. Bleibt Ihnen ein Teil davon? Der Richtsatz ist 1 000 Euro, 2026.
    **Antwort:** Ja, wenn Sie in den letzten 24 Monaten keinen solchen Freibetrag bekommen haben. Ihnen bleiben 200 Euro im Monat, zwölf Monate lang (§ 8 Abs 5). -/
theorem frage_freibetrag :
    AustrianLawLean.KtnSHG.Einsatz.freibetrag 90000 100000 = 20000 := by decide

/-- **Frage:** Sie bekommen in Kärnten ein Schmerzengeld. Zählt es seit 2025 als Einkommen?
    **Antwort:** Nein, seit 1. Jänner 2025 nicht mehr (§ 8 Abs 4). Bis Ende 2024 nahm der Wortlaut es nicht aus. -/
theorem frage_schmerzengeld :
    AustrianLawLean.KtnSHG.Einsatz.anzurechnen ⟨2025, 6, 1⟩ .schmerzengeld = some .nein ∧
    AustrianLawLean.KtnSHG.Einsatz.anzurechnen ⟨2024, 6, 1⟩ .schmerzengeld = some .ja := by decide

/-- **Frage:** Ihr Kind ist noch nicht drei und Sie haben in Kärnten keinen Betreuungsplatz. Müssen Sie arbeiten gehen?
    **Antwort:** Nein, wenn Sie deshalb keine Arbeit annehmen können (§ 10 Abs 5). Mit geeigneter Betreuung gilt die Ausnahme nicht. -/
theorem frage_kleinkind :
    AustrianLawLean.KtnSHG.Arbeitskraft.befreit ⟨2026, 1, 1⟩
      { AustrianLawLean.KtnSHG.Arbeitskraft.musterArbeitsfaehig with juengstesKindMonate := some 24, keineBetreuung := true }
      = some .ja := by decide

/-- **Frage:** Sie lehnen in Kärnten eine Stelle ab. Darf Ihnen beim ersten Mal die Hälfte gestrichen werden?
    **Antwort:** Nein, die Kürzung beginnt mit 25 Prozent. Danach sind es meist höchstens 50 Prozent, in Ausnahmefällen auch mehr (§ 11). -/
theorem frage_erste_kuerzung :
    AustrianLawLean.KtnSHG.Kuerzung.rahmen ⟨2026, 1, 1⟩ true .nein = some .erste := by decide

/-- **Frage:** Sie haben in Kärnten Ihre Ansprüche nicht verfolgt und wurden nie ermahnt. Darf die Behörde sofort kürzen?
    **Antwort:** Nein, vorher muss sie Sie nachweislich ermahnen (§ 11 Abs 2). -/
theorem frage_ermahnung :
    AustrianLawLean.KtnSHG.Kuerzung.darfKuerzen ⟨2026, 1, 1⟩ .anspruecheNichtVerfolgt false = some false := by decide

/-- **Frage:** Sie sind in Kärnten drei Erwachsene, eine Person ist nach § 10 Abs 5 geschützt, und Sie liegen über der Obergrenze. Wird bei allen gleich gekürzt?
    **Antwort:** Nein, die geschützte Person wird nicht gekürzt (§ 13 Abs 2). Wie viel die beiden anderen dann tragen, sagt der Text nicht. Bei einem Richtsatz von 1 000 Euro sind es je nach Lesart gut 566 oder gut 583 Euro. -/
theorem frage_deckel_mit_schutz :
    let l := [AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien, AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien,
      { AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien with geschuetzt := true }]
    AustrianLawLean.KtnSHG.Zuschlaege.kuerzungBisGrenze 100000 l AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien = 56667 ∧
    AustrianLawLean.KtnSHG.Zuschlaege.kuerzungAnteil 100000 l AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien = 58333 := by decide

/-- **Frage:** Sie bekommen in Kärnten 100 Euro Wohnbeihilfe und die Sozialhilfe wäre 1 000 Euro. Werden 900 Euro ausgezahlt?
    **Antwort:** Ja, wenn Ihre Wohnkosten mindestens so hoch sind wie der Wohnbedarf von 250 Euro. Dann wird nur die Beihilfe abgezogen (§ 12 Abs 5). Ohne Nachweis der Wohnkosten hat das Landesverwaltungsgericht den Wohnbedarf nicht berücksichtigt. -/
theorem frage_wohnbeihilfe :
    AustrianLawLean.KtnSHG.Zuschlaege.mitWohnbeihilfe 100000 10000 = 90000 := by decide

/-- **Frage:** Ihr Bescheid aus Kärnten wurde am Samstag, 14. Februar 2026, zugestellt. Ist Ihre Beschwerde am 30. März noch rechtzeitig?
    **Antwort:** Ja, die sechs Wochen enden am Samstag, 28. März. Das Ende rückt auf Montag, 30. März (§ 33 Abs 2). -/
theorem frage_beschwerdefrist :
    AustrianLawLean.KtnSHG.Verfahren.beschwerdeEnde ⟨2026, 2, 14⟩ = some ⟨2026, 3, 30⟩ := by decide +kernel

/-- **Frage:** Sie haben in Kärnten 2026 nach Ihrem 25. Geburtstag Sozialhilfe bezogen. Muss Ihre Mutter sie wegen des Unterhalts ersetzen?
    **Antwort:** Nein, für Leistungen ab dem 25. Geburtstag sind Eltern davon frei (§ 24 Abs 2). -/
theorem frage_eltern_25 :
    AustrianLawLean.KtnSHG.Ersatz.keinErsatz ⟨2026, 1, 1⟩ (AustrianLawLean.KtnSHG.Ersatz.musterEltern 300) = some .ja := by decide

/-- **Frage:** Sie haben in Kärnten nach dem 1. Mai 2023 Sozialhilfe bezogen und 2026 geerbt. Ist der Ersatz nach drei Jahren verjährt?
    **Antwort:** Das ist offen. Ersatz kommt nur in Frage, wenn Sie während des Bezugs oder bis drei Jahre danach geerbt haben. Ob dann noch eine Verjährungsfrist gilt, sagt das Gesetz seit 2023 nicht klar. -/
theorem frage_erbschaft_verjaehrung :
    AustrianLawLean.KtnSHG.Ersatz.rechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 6, 1⟩ .vermoegenserwerb false = none := by decide +kernel

/-- **Frage:** Sie haben der Behörde in Kärnten einen neuen Job nicht gemeldet. Müssen Sie Sozialhilfe zurückzahlen?
    **Antwort:** Ja, wenn Sie deswegen zu viel bekommen haben (§ 34 Abs 3). Die Behörde darf Raten bewilligen, wenn Sie nicht anders zahlen können. Bei besonderer Härte darf sie stunden oder nachsehen. -/
theorem frage_job_nicht_gemeldet :
    AustrianLawLean.KtnSHG.Verfahren.rueckerstattungPflicht ⟨2026, 1, 1⟩ AustrianLawLean.KtnSHG.Verfahren.musterAnzeige
      = some .ja := by decide

end AustrianLawLean.Fragen.SozialhilfeKaernten
