import AustrianLawLean.BgldSHG.Ersatz
import AustrianLawLean.NOeSHAG.Ersatz
import AustrianLawLean.SbgSHG.Ersatz

/-!
# Fragen: Ersatz von Sozialhilfe in drei Ländern

Beispielfragen an die Module `BgldSHG.Ersatz`, `NOeSHAG.Ersatz` und `SbgSHG.Ersatz`. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Die Fristen sind jahresgenau gezählt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeLaender

/-! ## Burgenland: Kinder, Erben und Fristen -/

open BgldSHG.Ersatz in
/-- **Frage:** Meine Mutter lebt im Burgenland in einem stationären Pflegeheim, das Land bezahlt die Kosten.
    Ich bin ihre Tochter. Muss ich die Heimkosten ersetzen?
    **Antwort:** Nein. Kinder für ihre Eltern sind im mobilen, teilstationären und stationären Bereich vom Ersatz
    ausgenommen (§ 23 Abs 1 Satz 2 Bgld. SHG 2024). **Annahme:** Die Unterbringung ist eine stationäre Pflege nach
    § 4 Abs 2 (die Tatsache wird als Eingabe übernommen); eine Härte nach § 23 Abs 2 ist nicht geprüft. -/
theorem tochter_pflegeheim :
    vomErsatzDritterAusgenommen .kindGegenueberElternteil true = true := by
  decide

open BgldSHG.Ersatz in
/-- **Frage:** Das Land Burgenland hat im Jahr 2025 Sozialhilfe an meinen Vater geleistet, der 2028 verstorben
    ist. Kann das Land im Jahr 2029 noch Kosten von seinen Erben zurückverlangen?
    **Antwort:** Ja, was die Frist betrifft. Gegenüber den Erben gilt die Fünfjahresfrist des § 22 Abs 5 Satz 4,
    die im Jahr 2029 noch läuft; die Dreijahresfrist gilt für Erben nicht (§ 22 Abs 5 Satz 3). Die Erben haften
    nur bis zum Wert des Nachlasses (§ 22 Abs 4). Ob ein Anspruch dem Grunde nach besteht (Einkommen, Ausnahmen,
    Härte), ist hier nicht geprüft. Für Hilfe vor dem 1. Oktober 2024 gilt die Antwort nicht (§ 51 Abs 1 Bgld. SHG 2024).
    **Annahme:** Jahresgenaue Zählung. -/
theorem erben_2029 :
    nochGeltendZuMachen .erbe false 2025 2029 = true := by
  decide

/-! ## Niederösterreich: Dreijahresfrist und Geschenke -/

open NOeSHAG.Ersatz in
/-- **Frage:** Das Land Niederösterreich hat im Jahr 2020 Sozialhilfe für mich geleistet. Kann es im Jahr 2024
    noch Ersatz von mir verlangen?
    **Antwort:** Nein. Nach § 35 Abs 1 NÖ SAG können Ersatzansprüche nicht mehr geltend gemacht werden, wenn seit dem
    Ablauf des Kalenderjahres der Hilfe mehr als drei Jahre verstrichen sind; 2023 ist die letzte Frist, 2024 ist sie
    abgelaufen. **Annahme:** Es gibt keine grundbücherliche Sicherung (§ 35 Abs 2) und keine Hemmung. Bei grundbücherlicher
    Sicherung wäre die Antwort `offen` (Abs 2 nimmt die Ansprüche von der Verjährung aus, Abs 1 ordnet eine Präklusion an). -/
theorem noe_2024_abgelaufen :
    nochGeltendZuMachen false 2020 2024 = .nein ∧ nochGeltendZuMachen true 2020 2024 = .offen := by
  decide

open NOeSHAG.Ersatz in
/-- **Frage:** Mein Vater hat im Mai 2025 ein Grundstück an mich verschenkt. Ab Juli 2025 bekommt er in
    Niederösterreich Sozialhilfe, die bis Juni 2026 läuft. Kann das Land von mir als Geschenknehmer Ersatz
    verlangen?
    **Antwort:** Ja, das Geschenk fällt in das Fenster des § 33 Abs 1 (ein Jahr vor dem Beginn bis drei Jahre nach
    dem Ende), sofern das Grundstück nicht nach § 7 Abs 2 Z 4 von der Verwertung ausgenommen war (§ 33 Abs 1 Satz 2).
    Der Ersatz ist mit dem Geschenkwert begrenzt (§ 33 Abs 2). **Annahmen:** Monatsgenaue Zählung; geprüft ist nur das Zeitfenster, nicht die weitere Voraussetzung des Rechtsanspruchs nach § 31 Abs 1
    und nicht die Verwertungsausnahme. -/
theorem geschenk_mai_2025 :
    imGeschenkfenster (2025 * 12 + 6) (2026 * 12 + 5) (2025 * 12 + 4) = .ja := by
  decide

/-! ## Salzburg: Kinder und Fünfjahresfrist -/

open SbgSHG.Ersatz in
/-- **Frage:** Ich bin 45 Jahre alt und die Tochter meiner Mutter. Sie ist in einem Salzburger Pflegeheim
    untergebracht, das Land zahlt. Muss ich die Heimkosten ersetzen?
    **Antwort:** Nein. Der Kostenersatz entfällt für Kinder gegenüber ihren Eltern (§ 44 Abs 2 lit a des
    Salzburger Sozialhilfegesetzes). -/
theorem tochter_salzburg :
    kostenersatzEntfaellt .kindGegenueberEltern true = true := by
  decide

open SbgSHG.Ersatz in
/-- **Frage:** Das Land Salzburg hat im Jahr 2025 die Heimkosten für meinen Vater übernommen (Unterbringung nach
    § 17). Kann es im Jahr 2031 noch Ersatz verlangen?
    **Antwort:** Nein. Bei der Unterbringung nach § 17 sind die Ersatzansprüche längstens innerhalb von fünf Jahren
    nach dem Kalenderjahr der Hilfe geltend zu machen (§ 45 Abs 1); diese Frist ist 2030 abgelaufen. **Annahme:**
    Jahresgenaue Zählung; eine Hemmung nach § 45 Abs 1 Satz 2 ist nicht berücksichtigt. -/
theorem salzburg_2031_abgelaufen :
    geltendmachungsfrist true 2025 2031 = .abgelaufen := by
  decide

end AustrianLawLean.Fragen.SozialhilfeLaender
