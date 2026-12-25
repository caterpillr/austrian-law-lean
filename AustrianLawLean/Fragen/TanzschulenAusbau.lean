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
/-- **Frage:** Über mein Vermögen wurde ein Insolvenzverfahren eröffnet, die Einsicht in der Insolvenzdatei läuft noch, ein Sanierungsplan ist
abgeschlossen, aber noch nicht erfüllt. Bin ich in Wien als Tanzschulinhaberin zuverlässig?
**Antwort:** Nein. Der Ausschlussgrund des § 4 Abs 1 Z 2 entfällt nach Abs 2 erst, wenn der Sanierungsplan abgeschlossen und erfüllt ist
(Wiener Tanzschulgesetz 1996). Die Behörde kann vom Entzug absehen, wenn die Fortsetzung vorwiegend im Gläubigerinteresse liegt (§ 12 Abs 4). -/
theorem frage_wien_insolvenz :
    insolvenzGrund { beispielInsolvenz with sanierungsplanAbgeschlossen := true } = true ∧
    absehenZulaessig .z2 true .ja = .ja := by decide

open WrTanzG.Betrieb in
/-- **Frage:** Ich habe in meiner Wiener Tanzschule zuletzt am 10. März 2026 Tanzunterricht erteilt. Muss mir die Befugnis am 11. März 2029 entzogen werden?
**Antwort:** Ja. Nach § 12 Abs 2 Z 6 ist sie zu entziehen, wenn sie während der letzten drei Jahre nicht ausgeübt wurde; am Jahrestag selbst,
dem 10. März 2029, ist das noch offen. -/
theorem frage_wien_nichtausuebung :
    nichtAusgeuebt ⟨2029, 3, 11⟩ ⟨2026, 3, 10⟩ = some .ja ∧ nichtAusgeuebt ⟨2029, 3, 10⟩ ⟨2026, 3, 10⟩ = some .offen := by decide +kernel

open StmkTanzG.Betrieb in
/-- **Frage:** Ich betreibe eine Tanzschule in der Steiermark und gegen mich wurde ein Insolvenzverfahren eröffnet. Ist allein deshalb ein
Ausschließungsgrund gegeben?
**Antwort:** Nein, nicht nach § 5 Abs 1 Z 3 des Steiermärkischen Tanzschulgesetzes: Dort steht nur die Nichteröffnung oder Aufhebung mangels
kostendeckenden Vermögens. Sonstige schwerwiegende Verstöße (Z 2) sind damit nicht beurteilt. -/
theorem frage_stmk_insolvenz_eroeffnet :
    insolvenzGrund ⟨2027, 1, 1⟩ .eroeffnet false = some false ∧ insolvenzGrund ⟨2027, 1, 1⟩ .mangelsVermoegen false = some true := by decide

open StmkTanzG.Betrieb in
/-- **Frage:** Meine steirische Tanzschule wurde in eine GmbH eingebracht und im Firmenbuch am 1. Juni 2027 eingetragen. Ich habe das der Behörde nicht
angezeigt. Besteht die Berechtigung der GmbH am 2. Dezember 2027 noch?
**Antwort:** Nein (vorausgesetzt, die GmbH erfüllte die Voraussetzungen, etwa mit bestellter Geschäftsführung, sodass die Berechtigung mit der
Eintragung entstanden ist). Sie endet nach Ablauf von sechs Monaten ab der Eintragung, wenn der Rechtsübergang nicht innerhalb dieser Frist angezeigt wurde
(§ 14 Abs 1 Steiermärkisches Tanzschulgesetz 2014). Am 1. Dezember ist sie noch nicht wegen der fehlenden Anzeige beendet. -/
theorem frage_stmk_umgruendung :
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 2⟩ none = some .ja ∧
    berechtigungEndet ⟨2028, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 1⟩ none = some .nein := by decide +kernel

open OoeTanzG.Betrieb in
/-- **Frage:** Ich ziehe mit meiner Tanzschule innerhalb Oberösterreichs um. Muss ich neu anzeigen?
**Antwort:** Nein, eine Mitteilung über den neuen Standort an die Landesregierung genügt (§ 6 Abs 3 Oö. Tanzschulgesetz 2010). Unterbleibt sie, ist
das eine Verwaltungsübertretung (§ 13 Abs 1 Z 2). -/
theorem frage_ooe_umzug :
    raumaenderung ⟨2027, 1, 1⟩ true true = some .mitteilung ∧ mitteilungUnterlassen ⟨2027, 1, 1⟩ .mitteilung false = some true := by decide

open OoeTanzG.Betrieb in
/-- **Frage:** Mein Mann ist gestorben, er hatte die Berechtigung für eine Tanzschule in Oberösterreich. Darf ich sie weiterführen?
**Antwort:** Ja, sofern Sie nicht nach § 4 wegen einer Verurteilung von der Erteilung von Tanzunterricht ausgeschlossen sind (hier nicht
geprüft), solange Sie nicht wieder heiraten und die Ehe nicht aus Ihrem Verschulden geschieden war, wenn die Anzeige rechtzeitig erstattet
und gleichzeitig eine Stellvertretung bestellt wird (§ 10 Abs 1). Wollen auch erbberechtigte minderjährige Kinder weiterführen, steht ihnen und
Ihnen das Recht gemeinschaftlich zu, soweit Ihr Mann nichts anderes rechtsgültig verfügt hat (§ 10 Abs 2; nicht gerechnet). Das Modell nimmt an, dass die zwei Monate ab dem Tod laufen; der Text sagt das
nicht. -/
theorem frage_ooe_witwe :
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe false false) .ja true = some .ja ∧
    fortsetzungErlaubt ⟨2028, 1, 1⟩ (.witwe true false) .ja true = some .nein := by decide

end AustrianLawLean.Fragen.TanzschulenAusbau
