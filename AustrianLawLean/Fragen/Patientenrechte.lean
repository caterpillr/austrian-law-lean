import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.AerzteG.Verschwiegenheit
import AustrianLawLean.AerzteG.Heilbehandlung
import AustrianLawLean.KAKuG.Kostenbeitrag
import AustrianLawLean.GuKG.Kompetenz
import AustrianLawLean.StGB.AntragsdelikteFamilie

/-!
# Fragen: Patientenrechte, Ärztinnen und Ärzte, Pflege

Beispielfragen an die Module von AP 134 (Ärztegesetz 1998, Krankenanstalten- und Kuranstaltengesetz, Gesundheits- und Krankenpflegegesetz).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 5 Fragen zu Krankengeschichte, Behandlung ohne Aufklärung, Anzeigepflicht, Wiener Kostenbeitrag, Infusion | `frage_kopie_krankengeschichte`, `frage_operation_ohne_aufklaerung`, `frage_kindesmisshandlung_anzeige`, `frage_wien_kostenbeitrag`, `frage_infusion_ohne_anordnung`

namespace AustrianLawLean.Fragen.Patientenrechte

/-! ## Patientenrechte: Krankengeschichte, Behandlung, Verschwiegenheit -/

open AerzteG.Dokumentation in
/-- **Frage:** Ich war bei meiner Hausärztin in Behandlung und will eine Kopie ihrer Aufzeichnungen über mich. Muss ich dafür zahlen?
    **Antwort:** Nein, jedenfalls nicht für die erste Kopie: Die Ärztin hat mir Einsicht in die Dokumentation zu gewähren oder gegen Kostenersatz
    Abschriften zu ermöglichen, wobei eine erste Kopie unentgeltlich zur Verfügung zu stellen ist (§ 51 Abs 1 ÄrzteG). Für weitere Abschriften darf sie
    Kostenersatz verlangen (Lesart des Satzes „eine erste Kopie“). Im Spital gilt für die Krankengeschichte § 10 Abs 1 Z 4a KAKuG mit Art 15 Abs 3 DSGVO
    (nicht modelliert). -/
theorem frage_kopie_krankengeschichte :
    kopieEntgelt 1 = .unentgeltlich ∧ kopieEntgelt 2 = .kostenersatz := by
  decide

open AerzteG.Heilbehandlung in
/-- **Frage:** Eine Operation, die nicht dringend war, wurde ohne meine Aufklärung und Zustimmung durchgeführt. Ist das strafbar?
    **Antwort:** Ja, als eigenmächtige Heilbehandlung (§ 110 Abs 1 StGB; bis zu sechs Monate Freiheitsstrafe oder 360 Tagessätze),
    aber nur dann verfolgt, wenn ich es verlange (Abs 3). Ohne wirksame Einwilligung entfällt die Strafbarkeit nur bei (vermeintlicher)
    Gefahr im Verzug (Abs 2), die hier nicht vorlag. -/
theorem frage_operation_ohne_aufklaerung :
    pruefung { einwilligungErklaert := false, aufgeklaert := false, annahmeGefahrImVerzug := false, gefahrBestanden := false,
               haetteIrrtumErkennenKoennen := false } = .eigenmaechtig ∧
    verfolgbar .eigenmaechtig true = true ∧ verfolgbar .eigenmaechtig false = false := by
  decide

open AerzteG.Verschwiegenheit in
/-- **Frage:** Ich bin Ärztin und vermute, dass ein Kind von seinen Eltern misshandelt wird. Muss ich Anzeige erstatten?
    **Antwort:** Ja, grundsätzlich: Bei begründetem Verdacht, dass eine minderjährige Person misshandelt, gequält, vernachlässigt oder
    sexuell missbraucht wird, besteht Anzeigepflicht (§ 54 Abs 4 Z 2 ÄrzteG). Sie entfällt oder kann unterbleiben nur bei den Ausnahmen der Abs 5 und 6, etwa wenn der
    Verdacht gegen Angehörige geht, das Wohl des Kindes es erfordert und die Jugendhilfe verständigt wird. -/
theorem frage_kindesmisshandlung_anzeige :
    anzeige (ohneAusnahme (some .kinderJugendliche)) = .pflicht ∧ anzeige kindAngehoerige = .kannUnterbleibenAbs6 := by
  decide

/-! ## Krankenanstalt und Pflege -/

open KAKuG.Kostenbeitrag in
/-- **Frage:** Ich bin Erwachsene, sozialversichert und liege im Jahr 2026 10 Tage in einem Wiener Fondsspital in der allgemeinen Gebührenklasse. Muss ich dafür zahlen?
    **Antwort:** Ja, ohne Befreiung 15,59 Euro je Tag, also 155,90 Euro für 10 Tage (§ 46a Wr. KAG, Kostenbeitragsverordnung für 2026). Bei
    geringem Einkommen ist der Kostenbeitrag ermäßigt. Bei Mutterschaft, Organspende, Kostenbeitrag nach Bundesrecht oder besonderer sozialer
    Schutzbedürftigkeit entfällt er, wenn Sie das nachweisen oder Ihre Kasse es bekanntgibt. Sie zahlen für höchstens 28 Tage im Kalenderjahr. -/
theorem frage_wien_kostenbeitrag :
    wienTagessatz wien erwachsene = 1559 ∧ betrag 1559 10 0 = 15590 := by
  decide

open GuKG.Kompetenz in
/-- **Frage:** Darf eine diplomierte Pflegeperson im Spital ohne ärztliche Anordnung eine Infusion anhängen?
    **Antwort:** Nein, eine medizinische Therapie wie eine Infusion darf die Pflegeperson nur nach ärztlicher Anordnung durchführen (§ 15 Abs 1 GuKG);
    eine generelle Anordnung nennt das Gesetz nur für standardisierte diagnostische Maßnahmen, ohne Anordnung ist die Infusion nicht zulässig. Bei einer
    Anordnung im Einzelfall darf sie die Pflegeperson durchführen, sofern die Maßnahme im Berufsbild liegt und keine andere Qualifikation verlangt (§ 15 Abs 3;
    Befund des Modells). -/
theorem frage_infusion_ohne_anordnung :
    zulaessigkeit { infusion with anordnung := .keine } = .anordnungFehlt ∧ zulaessigkeit infusion = .nachAnordnung := by
  decide

open StGB.AntragsdelikteFamilie in
/-- **Frage:** Darf die Ärztin Sie ohne Ihre Einwilligung behandeln?
    **Antwort:** Nein, grundsätzlich nicht, auch wenn die Behandlung medizinisch richtig wäre. Eine Ausnahme ist der Notfall, in dem das Warten auf Ihre Einwilligung Ihr Leben oder Ihre Gesundheit ernstlich gefährden würde. Irrt sich die Ärztin darüber, ist sie nur strafbar, wenn sie den Irrtum bei nötiger Sorgfalt hätte bemerken können. Die Polizei ermittelt nicht; verfolgt wird sie nur, wenn Sie selbst eine Privatanklage bei Gericht einbringen. -/
theorem frage_behandlung_ohne_einwilligung :
    pruefung110 ⟨false, false, false, false, false⟩ .nein = .eigenmaechtig ∧
    pruefung110 ⟨false, false, true, true, false⟩ .nein = .straflos ∧
    pruefung110 ⟨false, false, true, false, true⟩ .nein = .eigenmaechtig := by
  decide

end AustrianLawLean.Fragen.Patientenrechte
