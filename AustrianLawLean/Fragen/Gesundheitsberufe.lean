import AustrianLawLean.HebG.Berechtigung
import AustrianLawLean.MTDG.Berechtigung
import AustrianLawLean.PsychThG.Berechtigung
import AustrianLawLean.PsychG.Berechtigung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fragen: Berufsbezeichnungen in vier Gesundheitsberufen

Beispielfragen an die Module `HebG.Berechtigung`, `MTDG.Berechtigung`, `PsychThG.Berechtigung` und
`PsychG.Berechtigung` (Titelschutz und Strafe). Die Antworten gelten im Modell: ob eine Person zur
Ausübung berechtigt ist, ist dort eine Tatsache, die hier vorgegeben wird; Wertungen (Inlandsbezug, Täuschung) sind je Frage genannt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesundheitsberufe

open AustrianLawLean.HebG.Berechtigung in
/-- **Frage:** Ich habe keine Hebammenausbildung und keine Berechtigung, nenne mich aber auf meiner Visitenkarte „Hebamme“. Ist das erlaubt?
    **Antwort:** Nein. Die Bezeichnung darf nur führen, wer nach dem Hebammengesetz berechtigt ist (§ 1 Abs 1 HebG). Das Führen ist nach § 54a Abs 1 Z 3 HebG auch ohne Tätigkeit eine Verwaltungsübertretung mit einer Geldstrafe bis zu 3 600 Euro (Rahmen: `HebG.Berechtigung.strafrahmen_grenze_hebg`; Verschulden wird nicht geprüft). Ob eine Tätigkeit als Hebamme (§ 54a Abs 1 Z 1) dazukommt, wird hier nicht geprüft. -/
theorem frage_hebamme_ohne_ausbildung :
    hebammenTitelbefund { berechtigt := false, fuehrtBezeichnung := true } = .uebertretung := by
  decide

open AustrianLawLean.MTDG.Berechtigung in
/-- **Frage:** Ich bin für den Beruf der Logopädin berechtigt. Darf ich mich als Logopädin bezeichnen?
    **Antwort:** Ja, im Modell: Das Führen der Bezeichnung „Logopädin“ durch eine für die Logopädie berechtigte Person erfüllt § 57 Abs 1 Z 3 MTD-Gesetz 2024 nicht (das Verbot des § 3 Abs 5 Z 1 trifft nur „hiezu nicht berechtigte Personen“). Nach § 3 Abs 1 hat die berechtigte Person die Bezeichnung in Ausübung des Berufs sogar zu führen. Das Modell prüft nur diese Ziffer (Ergebnis „nicht erfasst“, nicht „straflos“); ob die Berechtigung für die Logopädie besteht, ist eine Tatsache, die hier vorgegeben wird. Die Berechtigung für die Logopädie trägt nicht die Bezeichnung eines anderen MTD-Berufs (`MTDG.Berechtigung.anderer_beruf_genuegt_nicht_mtdg`). -/
theorem frage_logopaedin_berechtigt :
    mtdTitelbefund { berechtigtFuer := [Beruf.logopaedie], fuehrt := [Beruf.logopaedie] } = .nichtErfasst := by
  decide

open AustrianLawLean.Grundlagen.Wertung in
open AustrianLawLean.PsychThG.Berechtigung in
/-- **Frage:** Ich war in die Psychotherapie-Berufsliste eingetragen, arbeite aber seit Jahren nicht mehr (Berufstätigkeit beendet) und nenne mich weiter „Psychotherapeutin“, mit dem Hinweis, dass ich nicht praktiziere. Darf ich das?
    **Antwort:** Ja, unter den Annahmen, dass ich Berufsangehörige bin, einer der drei Fälle des Abs 4 vorliegt (hier: Berufstätigkeit beendet), der Hinweis auf die Nichtausübung geführt wird, keine weitere täuschende Bezeichnung geführt wird und kein Bezug zu einer inländischen Berufsausübung besteht (§ 8 Abs 4 PThG 2024). Fehlt eine dieser Annahmen, gilt die Ausnahme nicht: Wer nie Berufsangehörige war, verstößt auch mit Hinweis (`PsychThG.Berechtigung.ausnahme_nur_berufsangehoerige`); ohne Hinweis oder ohne eine der Fallgruppen liegt ein Verstoß vor (`PsychThG.Berechtigung.ohne_hinweis_verstoss_pthg`, `PsychThG.Berechtigung.ohne_fallgruppe_verstoss_pthg`); ist der Inlandsbezug offen, bleibt das Ergebnis offen (`PsychThG.Berechtigung.inlandsbezug_offen`). Der Satz selbst prüft den Fall mit allen Annahmen erfüllt. -/
theorem frage_psychotherapeutin_nicht_praktiziert :
    verstoss { stellung := .berufsangehoerigOhneBerechtigung, fuehrtBezeichnung := true,
               fallgruppeAbs4 := true, hinweisNichtausuebung := true, fuehrtAndereBezeichnung := false,
               inlandsbezug := Wertung.nein, taeuschend := Wertung.nein } = Wertung.nein := by
  decide

open AustrianLawLean.Grundlagen.Wertung in
open AustrianLawLean.PsychG.Berechtigung in
/-- **Frage:** Ich habe im Psychologiestudium an einer österreichischen Universität 299 ECTS erworben und nenne mich „Psychologin“. Ist das erlaubt?
    **Antwort:** Nein, unter den Annahmen, dass das Studium erfolgreich abgeschlossen ist, an einer anerkannten Einrichtung stattfand und ich keinen Abschluss nach Abs 2 (Magister der Philosophie oder der Naturwissenschaften, Doktorat nach der Rigorosenordnung) und keinen nostrifizierten Abschluss nach Abs 3 habe (Abs 2 nennt keine ECTS; ob Abs 3 mit ‚gemäß Abs. 1‘ die 300 ECTS verlangt, ist offen und hier ohne Belang). Dann braucht es nach § 4 Abs 1 Psychologengesetz 2013 mindestens 300 ECTS-Anrechnungspunkte; mit 299 fehlt ein Punkt. Das unbefugte Führen ist nach § 5 eine Verwaltungsübertretung mit Geldstrafe bis zu 15 000 Euro (Rahmen: `PsychG.Berechtigung.strafrahmen_grenze_plg`), soweit keine gerichtliche Straftat vorliegt. -/
theorem frage_psychologin_299_ects :
    verstoss { ects := 299, anerkannteEinrichtung := true, erfolgreichAbsolviert := true,
               abschlussAbs2 := false, abschlussAbs3 := false, fuehrtPsychologin := true,
               fuehrtAndereBezeichnung := false, taeuschend := Wertung.nein } = Wertung.ja := by
  decide

end AustrianLawLean.Fragen.Gesundheitsberufe
