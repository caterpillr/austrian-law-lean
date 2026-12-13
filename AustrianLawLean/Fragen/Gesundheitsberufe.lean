import AustrianLawLean.HebG.Berechtigung
import AustrianLawLean.MTDG.Berechtigung
import AustrianLawLean.PsychThG.Berechtigung
import AustrianLawLean.PsychG.Berechtigung

/-!
# Fragen: Berufsbezeichnungen in vier Gesundheitsberufen

Beispielfragen an die Module `HebG.Berechtigung`, `MTDG.Berechtigung`, `PsychThG.Berechtigung` und
`PsychG.Berechtigung` (Titelschutz und Strafe). Die Antworten gelten im Modell: ob eine Person zur
Ausübung berechtigt ist, ist dort eine Tatsache, die hier vorgegeben wird. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesundheitsberufe

open AustrianLawLean.HebG.Berechtigung in
/-- **Frage:** Ich habe keine Hebammenausbildung und keine Berechtigung, nenne mich aber auf meiner Visitenkarte „Hebamme“. Ist das erlaubt?
    **Antwort:** Nein. Die Bezeichnung darf nur führen, wer nach dem Hebammengesetz berechtigt ist (§ 1 Abs 1 HebG). Das Führen ist nach § 54a Abs 1 Z 3 HebG auch ohne Tätigkeit eine Verwaltungsübertretung mit einer Geldstrafe bis zu 3 600 Euro. Ob eine Tätigkeit als Hebamme (§ 54a Abs 1 Z 1) dazukommt, wird hier nicht geprüft. -/
theorem frage_hebamme_ohne_ausbildung :
    uebertretungTitel { berechtigt := false, fuehrtBezeichnung := true } = true := by
  decide

open AustrianLawLean.MTDG.Berechtigung in
/-- **Frage:** Ich bin für den Beruf der Logopädin berechtigt. Darf ich mich als Logopädin bezeichnen?
    **Antwort:** Ja. Wer für den MTD-Beruf berechtigt ist, darf dessen Bezeichnung führen; nach § 3 Abs 1 MTD-Gesetz 2024 soll er sie in Ausübung des Berufs auch führen. Das Führen ohne Berechtigung ist nach § 3 Abs 5 Z 1 verboten. Der Satz prüft nur das Führen mit Berechtigung. -/
theorem frage_logopaedin_berechtigt :
    uebertretungTitel { berechtigt := true, fuehrtBezeichnung := true } = false := by
  decide

open AustrianLawLean.PsychThG.Berechtigung in
/-- **Frage:** Ich habe die Ausbildung zur Psychotherapeutin abgeschlossen, arbeite aber seit Jahren nicht mehr und nenne mich weiter „Psychotherapeutin“, mit dem Hinweis, dass ich nicht praktiziere. Darf ich das?
    **Antwort:** Ja, unter der Annahme, dass kein Bezug zu einer inländischen Berufsausübung besteht. Nach § 8 Abs 4 PThG 2024 dürfen Berufsangehörige, die ihre Tätigkeit beendet haben, die Bezeichnung mit einem Hinweis auf die Nichtausübung weiterhin führen. Die Ausnahme gilt nur mit diesem Hinweis; der Satz prüft allein diesen Fall. -/
theorem frage_psychotherapeutin_nicht_praktiziert :
    verstoss { berechtigt := false, fuehrtBezeichnung := true, hinweisNichtausuebung := true, taeuschend := false } = false := by
  decide

open AustrianLawLean.PsychG.Berechtigung in
/-- **Frage:** Ich habe im Psychologiestudium an einer österreichischen Universität 299 ECTS erworben und nenne mich „Psychologin“. Ist das erlaubt?
    **Antwort:** Nein. Nach § 4 Abs 1 Psychologengesetz 2013 braucht es ein erfolgreich absolviertes Studium mit mindestens 300 ECTS-Anrechnungspunkten (Annahme: das Studium ist erfolgreich abgeschlossen). Mit 299 Punkten fehlt ein Punkt. Das unbefugte Führen ist nach § 5 eine Verwaltungsübertretung mit Geldstrafe bis zu 15 000 Euro, soweit keine gerichtliche Straftat vorliegt. -/
theorem frage_psychologin_299_ects :
    verstoss { ects := 299, anderer := false, fuehrtPsychologin := true, taeuschend := false } = true := by
  decide

end AustrianLawLean.Fragen.Gesundheitsberufe
