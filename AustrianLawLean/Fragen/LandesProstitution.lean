import AustrianLawLean.WrProstG.Querschnitt
import AustrianLawLean.StmkProstG.Querschnitt
import AustrianLawLean.KtnProstG.Querschnitt
import AustrianLawLean.NOeProstG.Querschnitt
import AustrianLawLean.LandesProstitution

/-!
# Fragen: Landesrecht Prostitution (Wien, Steiermark, Kärnten, Niederösterreich)

Beispielfragen an die Module `WrProstG`, `StmkProstG`, `KtnProstG`, `NOeProstG` und den Vergleich
`LandesProstitution`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesProstitution

/-! ## Wien -/

open AustrianLawLean.WrProstG in
/-- **Frage:** Ich bin in Wien 17 Jahre alt. Darf ich der Prostitution nachgehen?
    **Antwort:** Nein. Minderjährige dürfen nach § 4 Abs 1 lit a WPG 2011 keine Prostitution ausüben; die Grenze ist das
    18. Lebensjahr. -/
theorem frage_wien_17_jaehrig : ausuebungVerboten 17 false false = true := by
  decide

open AustrianLawLean.WrProstG in
/-- **Frage:** Ich übe in Wien Prostitution aus und ziehe um. Melde ich die neue Wohnadresse am achten Tag nach dem Umzug noch rechtzeitig?
    **Antwort:** Nein. Änderungen der Daten sind nach § 5 Abs 3 WPG 2011 binnen einer Woche anzuzeigen; nach der Lesart, dass eine Woche sieben Tage sind, ist am achten Tag die Frist schon abgelaufen. -/
theorem frage_wien_adresse_achter_tag : aenderungAnzeigeRechtzeitig 8 = false := by
  decide

open AustrianLawLean.WrProstG in
/-- **Frage:** Darf ich in Wien in einem Wohngebiet auf der Straße Kunden anbahnen, wenn keine Erlaubniszone gilt?
    **Antwort:** Nein. Straßenprostitution ist nach § 9 Abs 2 lit a WPG 2011 innerhalb von Wohngebieten unzulässig, solange keine Verordnung nach § 9 Abs 3 eine Ausnahme schafft. -/
theorem frage_wien_strasse_wohngebiet : (Ort.mk true false false false).strassenZulaessig = false := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkProstG in
/-- **Frage:** Ich habe in der Steiermark am 1. März in meinem Bordell die Prostitution aufgenommen. Ist die Bekanntgabe der Personen am dritten Tag danach noch rechtzeitig?
    **Antwort:** Ja. Nach § 10 Abs 2 Z 3 lit a Stmk ProstG sind die Personen längstens binnen drei Tagen nach Aufnahme der Prostitution bekanntzugeben; nach der Lesart, dass der Aufnahmetag nicht mitzählt, ist der dritte Tag noch rechtzeitig. -/
theorem frage_stmk_drei_tage : meldungRechtzeitig 3 = true := by
  decide

open AustrianLawLean.StmkProstG in
/-- **Frage:** Ich soll in der Steiermark als verantwortliche Vertreterin eines Bordells bestellt werden. Die Behörde hat nach drei Monaten noch nicht entschieden. Gilt die Bestellung als genehmigt?
    **Antwort:** Ja, wenn die Zustellung nach § 11a Abs 2 Stmk ProstG gesichert ist und der Antrag vollständig war (Abs 4). Nach § 11a Abs 1 gilt die Genehmigung eines Antrags nach § 9 als erteilt, wenn der Bescheid nicht innerhalb von drei Monaten erlassen wird; eine einmalige Verlängerung nach Abs 3 ist nicht modelliert. Für die Bordellbewilligung selbst gilt diese Regel nach dem Wortlaut nicht. -/
theorem frage_stmk_vertreter_fiktion : fiktionVertreter 3 false = true := by
  decide

/-! ## Kärnten -/

open AustrianLawLean.KtnProstG in
/-- **Frage:** Ich möchte in Kärnten ein Bordell in 300 Metern Entfernung zu einer Schule eröffnen. Ist der Standort erlaubt?
    **Antwort:** Nein. Nach § 7 lit b K-PRG darf im Umkreis von 300 m um den Standort keine der genannten Einrichtungen liegen; nach der Lesart, dass eine Schule in 300 m noch im Umkreis liegt, ist erst bei 301 m der Abstand ausreichend. -/
theorem frage_ktn_300_meter : abstandAusreichend 300 = false := by
  decide

open AustrianLawLean.KtnProstG in
/-- **Frage:** Ich habe in Kärnten meinen Antrag auf eine Bordellbewilligung gestellt. Nach sechs Monaten ist noch kein Bescheid da. Gilt die Bewilligung als erteilt?
    **Antwort:** Ja. Nach § 5 Abs 4 K-PRG gilt die Bordellbewilligung als erteilt, wenn die Behörde nicht binnen einer Entscheidungsfrist von sechs Monaten den Bescheid erlässt. Für das Verfahren gelten im Übrigen §§ 9 und 10 des Kärntner Dienstleistungsgesetzes sinngemäß; das ist hier nicht geprüft. -/
theorem frage_ktn_sechs_monate : fiktionErteilt 6 false = true := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.NOeProstG in
/-- **Frage:** In Niederösterreich möchte ich ein Bordell in 251 Metern Luftlinie zur nächsten Schule betreiben. Ist das zulässig?
    **Antwort:** Ja, jedenfalls was den Abstand angeht. Nach § 3 Abs 2 Z 2 NÖ ProstG liegt der Umkreis bei 250 m Luftlinie; nach der Lesart, dass 250 m noch im Umkreis liegen, ist bei 251 m der Abstand ausreichend. Die übrigen Verbote, etwa für Wohnungen mit Kindern, sind damit noch nicht geprüft. -/
theorem frage_noe_251_meter : umkreisAusreichend 251 = true := by
  decide

open AustrianLawLean.NOeProstG in
/-- **Frage:** In Niederösterreich nehme ich die Dienste einer Prostituierten ausschließlich für mich in Anspruch und treffe sie in meiner Wohnung in einem Mehrparteienhaus, in dem auch Wohnungen liegen, die nicht zur Prostitution genutzt werden. Ist das erlaubt?
    **Antwort:** Ja. Die Ausnahme für Hausbesuche in § 3 Abs 2 Z 4 NÖ ProstG betrifft die Wohnung der Person, die die Dienste ausschließlich für sich in Anspruch nimmt; deshalb ist meine Wohnung zulässig. Ohne diese Ausnahme wäre der Ort in einem Gebäude mit fremden Wohnungen verboten. -/
theorem frage_noe_hausbesuch : (Ort.mk false 500 false true true false false).zulaessig = true := by
  decide

/-! ## Vergleich der Länder -/

/-- **Frage:** Gilt in allen vier Ländern, dass eine 17-Jährige die Prostitution nicht ausüben darf?
    **Antwort:** Ja. Die Altersgrenze 18 steht in den vier Gesetzen; in Kärnten als Eigenberechtigung, die das Modell als Volljährigkeit nach § 21 Abs 2 ABGB liest. -/
theorem frage_vier_laender_alter :
    WrProstG.ausuebungVerboten 17 false false = true ∧ StmkProstG.ausuebungVerboten 17 false = true ∧
    KtnProstG.eigenberechtigt 17 = false ∧ NOeProstG.verboten 17 false = true := by
  decide

open AustrianLawLean.LandesProstitution in
/-- **Frage:** Ist die Höchststrafe in der Steiermark für ein Bordell ohne Bewilligung höher als in Kärnten?
    **Antwort:** Ja. Die Steiermark droht nach § 15 Abs 1 Z 4 in Verbindung mit Abs 2 Stmk ProstG bis zu 10.000 Euro, Kärnten nach § 16 Abs 1 lit a K-PRG bis zu 5.400 Euro. -/
theorem frage_stmk_hoeher_ktn :
    StmkProstG.hoechststrafe 4 false = some 10000 ∧
    KtnProstG.Tat.hoechststrafe .bordellOhneBewilligung false = 5400 := by
  decide

end AustrianLawLean.Fragen.LandesProstitution
