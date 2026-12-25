import AustrianLawLean.WrTanzG.Betrieb
import AustrianLawLean.OoeTanzG.Betrieb
import AustrianLawLean.StmkTanzG.Betrieb

/-!
# Fragen: Betrieb, Verlust und Weitergabe einer Tanzschule in Wien, Oberösterreich und der Steiermark

Beispielfragen an die Module `WrTanzG.Betrieb`, `OoeTanzG.Betrieb` und `StmkTanzG.Betrieb`. Die Antworten gelten im Modell (siehe Dateikopf der
Module) und für die Fassungen, die dort genannt sind. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zu Betrieb, Verlust und Weitergabe von Tanzschulen (Wien, Oberösterreich, Steiermark) | `frage_wien_insolvenz`, `frage_stmk_insolvenz_eroeffnet`, `frage_ooe_umzug`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.Fragen.TanzschulenAusbau

open WrTanzG.Betrieb in
/-- **Frage:** Sie führen eine Tanzschule in Wien, über Ihr Vermögen wurde ein Insolvenzverfahren eröffnet, und ein Sanierungsplan ist abgeschlossen, aber noch nicht erfüllt. Gelten Sie als zuverlässig?
**Antwort:** Nein, der Ausschlussgrund entfällt in Wien erst, wenn der Sanierungsplan abgeschlossen und erfüllt ist. Die Behörde kann vom Entzug absehen, wenn die Fortsetzung vorwiegend im Interesse der Gläubiger liegt. -/
theorem frage_wien_insolvenz :
    insolvenzGrund { beispielInsolvenz with sanierungsplanAbgeschlossen := true } = true ∧
    absehenZulaessig .z2 true .ja = .ja := by decide

open WrTanzG.Betrieb in
/-- **Frage:** Sie haben in Ihrer Wiener Tanzschule zuletzt am 10. März 2026 unterrichtet. Muss Ihnen die Befugnis am 11. März 2029 entzogen werden?
**Antwort:** Ja, sie ist zu entziehen, wenn sie drei Jahre lang nicht ausgeübt wurde. Am Jahrestag selbst, dem 10. März 2029, ist das noch offen. -/
theorem frage_wien_nichtausuebung :
    nichtAusgeuebt ⟨2029, 3, 11⟩ ⟨2026, 3, 10⟩ = some .ja ∧ nichtAusgeuebt ⟨2029, 3, 10⟩ ⟨2026, 3, 10⟩ = some .offen := by decide +kernel

open StmkTanzG.Betrieb in
/-- **Frage:** Sie betreiben eine Tanzschule in der Steiermark, und über Ihr Vermögen wurde ein Insolvenzverfahren eröffnet. Sind Sie allein deshalb ausgeschlossen?
**Antwort:** Nein, die Eröffnung allein ist kein Ausschlussgrund. Ausgeschlossen sind Sie erst, wenn das Verfahren mangels Vermögens nicht eröffnet oder aufgehoben wird, solange das in der Insolvenzdatei steht. -/
theorem frage_stmk_insolvenz_eroeffnet :
    insolvenzGrund ⟨2027, 1, 1⟩ .eroeffnet false = some false ∧ insolvenzGrund ⟨2027, 1, 1⟩ .mangelsVermoegen false = some true := by decide

open StmkTanzG.Betrieb in
/-- **Frage:** Ihre steirische Tanzschule wurde in eine GmbH eingebracht, die am 1. Juni 2027 ins Firmenbuch eingetragen wurde, und Sie haben das der Behörde nicht angezeigt. Darf die GmbH am 2. Dezember 2027 die Tanzschule noch betreiben?
**Antwort:** Nein, die Berechtigung endet sechs Monate nach der Eintragung, wenn der Übergang bis dahin nicht angezeigt wird. Am 1. Dezember ist sie noch nicht deshalb erloschen. Vorausgesetzt ist, dass die GmbH die Anforderungen erfüllt und die Berechtigung also entstanden war. -/
theorem frage_stmk_umgruendung :
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 2⟩ none = some .ja ∧
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 1⟩ none = some .nein := by decide +kernel

open OoeTanzG.Betrieb in
/-- **Frage:** Sie ziehen mit Ihrer Tanzschule innerhalb Oberösterreichs um. Müssen Sie neu anzeigen?
**Antwort:** Nein, es genügt, der Landesregierung den neuen Standort mitzuteilen. Unterbleibt die Mitteilung, ist das eine Verwaltungsübertretung. -/
theorem frage_ooe_umzug :
    raumaenderung ⟨2027, 1, 1⟩ true true = some .mitteilung ∧ mitteilungUnterlassen ⟨2027, 1, 1⟩ .mitteilung false = some true := by decide

open OoeTanzG.Betrieb in
/-- **Frage:** Ihr Mann ist gestorben, er hatte die Berechtigung für eine Tanzschule in Oberösterreich. Dürfen Sie sie weiterführen?
**Antwort:** Ja, solange Sie nicht wieder heiraten, die Ehe nicht aus Ihrem Verschulden geschieden war und Sie rechtzeitig anzeigen und eine Stellvertretung bestellen. Wer wegen einer Verurteilung keinen Tanzunterricht erteilen darf, ist ausgeschlossen. Wollen auch erbberechtigte minderjährige Kinder weiterführen, teilen Sie sich das Recht, soweit Ihr Mann nichts anderes verfügt hat. -/
theorem frage_ooe_witwe :
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false false) .ja true = some .ja ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe true false) .ja true = some .nein := by decide

end AustrianLawLean.Fragen.TanzschulenAusbau
