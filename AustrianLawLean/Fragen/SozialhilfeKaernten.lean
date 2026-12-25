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
Zuschlägen, Verfahren und Kostenersatz. Die Antworten zu Fristen und Beträgen gelten für Fälle zum angegebenen Datum. Annahmen und Auslegungen stehen im Kopf der Module;
der Richtsatz ist ein Parameter, kein Betrag einer Verordnung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeKaernten

open AustrianLawLean.KtnSHG.Lebensunterhalt AustrianLawLean.KtnSHG.LebensunterhaltAllaussagen

/-- **Frage:** Wir sind drei Erwachsene in einem Haushalt. Bekommt jeder von uns weniger als ein Paar je Person?
    **Antwort:** Ja, wenn alle drei leistungsberechtigt sind (ohne Kinder und ohne Rundung): Die ersten zwei Erwachsenen zählen mit je 70 v. H., jeder weitere mit 45 v. H., das sind je Person gut 61 statt 70 v. H. des Richtsatzes. Das gilt ab der dritten Person immer (`pro_kopf_ab_zwei_streng`). Liegt die Summe wie hier (185 v. H.) über 175 v. H., werden die Geldleistungen anteilig gekürzt, soweit keine Ausnahme greift (§ 13 Abs 1, Stand 22. Dezember 2026); dann sind es gut 58 v. H. je Person, also ebenfalls weniger als 70. -/
theorem frage_drei_erwachsene_je_person :
    haushaltErwachsenPct 3 * 2 < haushaltErwachsenPct 2 * 3 :=
  pro_kopf_ab_zwei_streng 2 (by decide)

/-- **Frage:** Ich bin alleinerziehend mit acht Kindern. Bekomme ich mehr als ein Paar mit denselben acht Kindern?
    **Antwort:** Ja, wenn man die Sätze für Alleinerziehende (Z 1, 3 und 4) mit denen für ein Paar (Z 2 und 3) zusammenzählt: 310 gegen 308 v. H. des Richtsatzes; bei sieben Kindern nein (286 gegen 287). Das Gesetz selbst vergleicht die beiden Haushalte nicht. Die Obergrenze von 175 v. H. (§ 13) ändert daran nichts, weil sie nur die Geldleistungen der Erwachsenen erfasst (142 beziehungsweise 140 v. H.). -/
theorem frage_alleinerziehend_acht_kinder :
    haushaltErwachsenPct 2 + minderjaehrigPct 8 < alleinerziehendPct 8 ∧
    alleinerziehendPct 7 < haushaltErwachsenPct 2 + minderjaehrigPct 7 := by
  decide

/-- **Frage:** Der Richtsatz beträgt 1 000 Euro. Geht die Rechnung nach § 12 Abs 2 für drei Erwachsene ohne Rest auf?
    **Antwort:** Ja, bei einem Richtsatz in vollen Euro: 1 850 Euro (`summe_voller_euro`). Das Gesetz sagt nichts zum Runden, hier kommt es darauf nicht an. Sind es Geldleistungen ohne Ausnahme nach § 13, wird die Summe bei drei Erwachsenen auf 175 v. H. gekürzt, also auf 1 750 Euro (Stand 22. Dezember 2026). -/
theorem frage_rundung_voller_euro :
    summe 100000 (haushaltErwachsenPct 3) = 185000 ∧ 100000 * haushaltErwachsenPct 3 % 100 = 0 :=
  by decide

/-- **Frage:** Ich beziehe Sozialhilfe und habe 5 000 Euro auf dem Sparbuch. Wird das angerechnet? (Richtsatz 1 000 Euro, Jänner 2026)
    **Antwort:** Nein, wenn es kein anderes verwertbares Vermögen gibt: Bis 600 v. H. des Richtsatzes (hier 6 000 Euro) bleibt es frei (§ 8 Abs 6 Z 3). -/
theorem frage_sparbuch :
    AustrianLawLean.KtnSHG.Einsatz.vermoegenAnzurechnen ⟨2026, 1, 15⟩ 500000 0 100000 = some 0 := by decide

/-- **Frage:** Ich nehme während des Bezugs eine Arbeit an und verdiene 900 Euro netto. Bleibt mir ein Teil davon? (Richtsatz 1 000 Euro, 2026)
    **Antwort:** Ja, wenn Ihnen in den letzten 24 Monaten kein solcher Freibetrag gewährt wurde: 200 Euro im Monat, zwölf Monate lang (35 v. H. wären 315 Euro, höchstens sind es 20 v. H. des Richtsatzes; § 8 Abs 5). -/
theorem frage_freibetrag :
    AustrianLawLean.KtnSHG.Einsatz.freibetrag 90000 100000 = 20000 := by decide

/-- **Frage:** Ich bekomme ein Schmerzengeld. Zählt es seit 2025 als Einkommen?
    **Antwort:** Nein, seit 1. Jänner 2025 (§ 8 Abs 4 Z 12). Bis Ende 2024 nahm der Wortlaut es nicht aus. -/
theorem frage_schmerzengeld :
    AustrianLawLean.KtnSHG.Einsatz.anzurechnen ⟨2025, 6, 1⟩ .schmerzengeld = some .nein ∧
    AustrianLawLean.KtnSHG.Einsatz.anzurechnen ⟨2024, 6, 1⟩ .schmerzengeld = some .ja := by decide

/-- **Frage:** Ich habe ein Kind, das noch nicht drei ist, und keinen Betreuungsplatz. Muss ich arbeiten gehen?
    **Antwort:** Nein, wenn deshalb keine Beschäftigung möglich ist (§ 10 Abs 5 Z 3). Mit geeigneter Betreuung gilt die Ausnahme nicht. -/
theorem frage_kleinkind :
    AustrianLawLean.KtnSHG.Arbeitskraft.befreit ⟨2026, 1, 1⟩
      { AustrianLawLean.KtnSHG.Arbeitskraft.musterArbeitsfaehig with juengstesKindMonate := some 24, keineBetreuung := true }
      = some .ja := by decide

/-- **Frage:** Darf mir beim ersten Mal die Hälfte gestrichen werden, weil ich eine Stelle ablehne?
    **Antwort:** Nein: Die Kürzung beginnt mit 25 v. H.; danach sind es in der Regel höchstens 50 v. H., in Ausnahmefällen auch mehr (§ 11 Abs 3). -/
theorem frage_erste_kuerzung :
    AustrianLawLean.KtnSHG.Kuerzung.rahmen ⟨2026, 1, 1⟩ true .nein = some .erste := by decide

/-- **Frage:** Mir wurde nie gesagt, dass ich meine Ansprüche verfolgen muss. Darf sofort gekürzt werden, weil ich es nicht getan habe?
    **Antwort:** Nein: Vor der Kürzung nach § 11 Abs 1 Z 2 muss nachweislich ermahnt werden (Abs 2). -/
theorem frage_ermahnung :
    AustrianLawLean.KtnSHG.Kuerzung.darfKuerzen ⟨2026, 1, 1⟩ .anspruecheNichtVerfolgt false = some false := by decide

/-- **Frage:** Wir sind zu dritt erwachsen, eine Person ist über dem Regelpensionsalter. Wird bei allen gleich gekürzt, wenn wir über
    175 v. H. kommen?
    **Antwort:** Nein: Die Person nach § 10 Abs 5 wird nicht gekürzt (§ 13 Abs 2). Wie viel die beiden anderen dann tragen, sagt der Text
    nicht: im Beispiel (je 616,66 Euro, Richtsatz 1 000 Euro) gut 566 oder gut 583 Euro. -/
theorem frage_deckel_mit_schutz :
    let l := [AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien, AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien,
      { AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien with geschuetzt := true }]
    AustrianLawLean.KtnSHG.Zuschlaege.kuerzungBisGrenze 100000 l AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien = 56667 ∧
    AustrianLawLean.KtnSHG.Zuschlaege.kuerzungAnteil 100000 l AustrianLawLean.KtnSHG.Zuschlaege.musterVonDreien = 58333 := by decide

/-- **Frage:** Ich erhalte Wohnbeihilfe von 100 Euro, die Sozialhilfe wäre 1 000 Euro. Werden 900 Euro ausgezahlt?
    **Antwort:** Ja, 900 Euro werden ausgezahlt, weil die Beihilfe unter dem Wohnbedarf von 250 Euro liegt und nur sie abgezogen wird (§ 12
    Abs 5). -/
theorem frage_wohnbeihilfe :
    AustrianLawLean.KtnSHG.Zuschlaege.mitWohnbeihilfe 100000 10000 = 90000 := by decide

/-- **Frage:** Mein Bescheid wurde am Samstag, 14. Februar 2026, zugestellt. Ist die Beschwerde am 30. März noch rechtzeitig?
    **Antwort:** Ja: Sechs Wochen (§ 33 Abs 2) enden am Samstag, 28. März, und verschieben sich auf Montag, 30. März (§ 33 Abs 2 AVG). -/
theorem frage_beschwerdefrist :
    AustrianLawLean.KtnSHG.Verfahren.beschwerdeEnde ⟨2026, 2, 14⟩ = some ⟨2026, 3, 30⟩ := by decide +kernel

/-- **Frage:** Muss meine Mutter die Sozialhilfe ersetzen, die ich 2026 nach meinem 25. Geburtstag bezogen habe?
    **Antwort:** Nein, für gesetzlichen Unterhalt nicht: für Leistungen ab Vollendung des 25. Lebensjahres sind Eltern frei (§ 24 Abs 2 Z 4 lit b). -/
theorem frage_eltern_25 :
    AustrianLawLean.KtnSHG.Ersatz.keinErsatz ⟨2026, 1, 1⟩ (AustrianLawLean.KtnSHG.Ersatz.musterEltern 300) = some .ja := by decide

/-- **Frage:** Ich habe 2023 nach dem 1. Mai Leistungen bezogen und 2026 etwas geerbt. Ist der Ersatzanspruch nach drei Jahren verjährt?
    **Antwort:** Offen: § 25 Abs 1 nennt für den Ersatz aus erworbenem Vermögen (§ 23 Abs 1 Z 1) keine Frist mehr; er verweist noch auf „Z 2 und 3“, obwohl die Novelle 2023 die Ziffern neu gezählt hat. -/
theorem frage_erbschaft_verjaehrung :
    AustrianLawLean.KtnSHG.Ersatz.rechtzeitig ⟨2023, 6, 1⟩ ⟨2027, 6, 1⟩ .vermoegenserwerb = none := by decide +kernel

end AustrianLawLean.Fragen.SozialhilfeKaernten
