import AustrianLawLean.TirBSFG.Ausbildung
import AustrianLawLean.TirBSFG.Verleihung
import AustrianLawLean.TirBSFG.Verband
import AustrianLawLean.TirBSFG.Aufsicht
import AustrianLawLean.TirBSFG.Aufsichtsorgane

/-!
# Fragen: Ausbildung, Befugnisse und Bergsportführerverband in Tirol

Beispielfragen an `TirBSFG.Ausbildung`, `TirBSFG.Verleihung`, `TirBSFG.Verband`, `TirBSFG.Aufsicht` und
`TirBSFG.Aufsichtsorgane`. Die Antworten gelten unter den in den Modulköpfen genannten Annahmen. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.BergsportTirolAusbildung

open AustrianLawLean.TirBSFG.Ausbildung in
/-- **Frage:** Sie wollen in Tirol den Lehrgang zum Schluchtenführer machen und Ihr ärztliches Attest ist vier Monate alt. Reicht es?
    **Antwort:** Nein. Das Attest darf höchstens drei Monate alt sein (§ 23 Abs 4 Tiroler Bergsportführergesetz). -/
theorem frage_attest_vier_monate :
    lehrgang .schluchtenfuehrer { musterBewerber with attest := some ⟨2026, 2, 1⟩ } = .nachweisFehlt := by decide +kernel

open AustrianLawLean.TirBSFG.Ausbildung in
/-- **Frage:** Sie wollen in Tirol Bergwanderführer werden und haben kein ärztliches Attest. Können Sie trotzdem zum Lehrgang zugelassen werden?
    **Antwort:** Ja, ein Attest verlangt das Gesetz für diesen Lehrgang nicht. Sie müssen volljährig und körperlich geeignet sein und die
    nötigen Kenntnisse haben (§ 18 Abs 4 Tiroler Bergsportführergesetz). -/
theorem frage_bergwander_ohne_attest :
    lehrgang .bergwanderfuehrer { musterBewerber with attest := none } = .keinHindernis := by decide +kernel

open AustrianLawLean.TirBSFG.Ausbildung in
/-- **Frage:** Sie haben in Tirol die Sportkletterlehreranwärterprüfung nicht abgelegt und auch keine Prüfung, die sie ersetzt oder
    als gleichwertig anerkannt ist. Dürfen Sie zum Lehrgang für Sportkletterlehrer?
    **Antwort:** Nein. Die bestandene Anwärterprüfung oder ein solcher Ersatz ist eine Voraussetzung (§§ 25f Abs 5 und 6, 25g
    Abs 4 Tiroler Bergsportführergesetz). -/
theorem frage_kletterlehrer_ohne_anwaerter :
    lehrgang .sportkletterlehrer { musterBewerber with anwaerterpruefung := .keiner } = .abgelehnt := by decide +kernel

open AustrianLawLean.TirBSFG.Ausbildung in
/-- **Frage:** Sie haben für die Ausbildung zum Sportkletterlehrer in Tirol 15 Stunden Praktikum unter Aufsicht gemacht. Ist das genug?
    **Antwort:** Nein, es müssen mindestens 20 Stunden sein (§ 25g Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_praktikum_kletterlehrer :
    praktikum .sportkletterlehrer ⟨0, 15, 0, 0, false, true⟩ = .nichtErfuellt := by decide

open AustrianLawLean.TirBSFG.Verleihung in
/-- **Frage:** Sie haben die Bergwanderführerprüfung nach dem Tiroler Bergsportführergesetz vor mehr als vier Jahren bestanden und
    seither keine Fortbildung besucht. Kann Ihnen die Befugnis noch verliehen werden?
    **Antwort:** Ja, wenn alle anderen Voraussetzungen erfüllt sind. Eine Fortbildungsbestätigung wegen der älteren Prüfung verlangt
    das Gesetz hier nicht (§ 16 Abs 2 Tiroler Bergsportführergesetz). -/
theorem frage_bergwander_aeltere_pruefung :
    bergwanderfuehrer musterAltePruefung ⟨false, false⟩ = .ja := by decide +kernel

open AustrianLawLean.TirBSFG.Verband in
/-- **Frage:** Im Umlaufbeschluss des Landesausschusses des Tiroler Bergsportführerverbands antworten Sie nicht. Zählt Ihr Schweigen als Nein?
    **Antwort:** Ja. Wer im Umlaufweg nicht fristgerecht stimmt, gilt als ablehnend (§ 30 Abs 6 Tiroler Bergsportführergesetz). -/
theorem frage_umlauf_schweigen : umlaufAngenommen ⟨2026, 6, 1⟩ .ja 16 8 7 0 = some .nein := by decide +kernel

open AustrianLawLean.TirBSFG.Verband in
/-- **Frage:** Sie sind freiwilliges Mitglied des Tiroler Bergsportführerverbands. Dürfen Sie in der Landesversammlung abstimmen?
    **Antwort:** Nein. Freiwillige Mitglieder und Ehrenmitglieder haben kein Stimmrecht und sind nicht wählbar (§ 26 Abs 7 Tiroler
    Bergsportführergesetz). -/
theorem frage_freiwillig_stimmrecht : stimmberechtigt .freiwillig = false := by decide

open AustrianLawLean.TirBSFG.Aufsicht in
/-- **Frage:** Die Wahl im Tiroler Bergsportführerverband war am 1. Juni 2026 und Sie bringen Ihren Antrag auf Aufhebung am 16. Juni ein.
    Ist das rechtzeitig?
    **Antwort:** Nein. Der Antrag muss binnen zwei Wochen nach der Wahl bei der Landesregierung eingebracht werden (§ 36 Abs 7 Tiroler
    Bergsportführergesetz). -/
theorem frage_wahlanfechtung_zu_spaet : antragRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein := by decide +kernel

open AustrianLawLean.TirBSFG.Aufsicht in
/-- **Frage:** Die Landesregierung Tirols hat einen Beschluss über die Mitgliedsbeiträge des Bergsportführerverbands nicht innerhalb von
    sechs Wochen aufgehoben. Ist er wirksam?
    **Antwort:** Ja. Ohne Aufhebung wird er mit dem Ablauf der sechs Wochen wirksam (§ 36 Abs 5 Tiroler Bergsportführergesetz). -/
theorem frage_beschluss_wirksam : beschlussWirksam ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ none = .ja := by decide +kernel

open AustrianLawLean.TirBSFG.Aufsichtsorgane in
/-- **Frage:** Kann in Tirol ein Aufsichtsorgan des Bergsportführerverbands bestellt werden, das nicht österreichischer Staatsbürger ist?
    **Antwort:** Nein. Die österreichische Staatsbürgerschaft ist eine Voraussetzung (§ 25l Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_aufsichtsorgan_ausland :
    bestellbar { musterBewerber with oesterreichischeStaatsbuergerschaft := false } = some .nein := by decide +kernel

end AustrianLawLean.Fragen.BergsportTirolAusbildung
