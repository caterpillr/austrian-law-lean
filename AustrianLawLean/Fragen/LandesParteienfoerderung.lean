import AustrianLawLean.VbgPFG.Foerderung
import AustrianLawLean.SbgPFG.Foerderung
import AustrianLawLean.KtnPFG.Foerderung

/-!
# Fragen: Landesparteienförderung (Vorarlberg, Salzburg, Kärnten)

Beispielfragen an die Module `VbgPFG/Foerderung`, `SbgPFG/Foerderung` und `KtnPFG/Foerderung`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den Eingaben, die die Fragen selbst nennen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesParteienfoerderung

open AustrianLawLean.Grundlagen

/-! ## Landesparteienförderung -/

open AustrianLawLean.VbgPFG.Foerderung in
/-- **Frage:** Eine Partei hat bei der letzten Landtagswahl in Vorarlberg kandidiert und hat zwei Abgeordnete im Landtag.
Bekommt sie den Sockelbetrag (er beträgt 130 000 Euro und ändert sich mit dem Gesamtbetrag der Förderung)?
**Antwort:** Nein, der Sockelbetrag verlangt mindestens drei Abgeordnete (§ 3 Abs 2 PFG); das hängt weder von seiner Höhe noch von den Stimmen ab. -/
theorem vbg_zwei_abgeordnete_kein_sockel (s n : Nat) :
    sockel s { wahlvorschlag := true, abgeordnete := 2, stimmen := n } = 0 := by
  simp [sockel, sockelberechtigt, anspruch]

open AustrianLawLean.VbgPFG.Foerderung in
/-- **Frage:** Eine schon bisher im Vorarlberger Landtag vertretene Partei bringt den Antrag für 2026 am 1. Oktober 2026 ein. Ist das
rechtzeitig?
**Antwort:** Nein, der Antrag muss bis 30. September des Förderjahres eingebracht sein (§ 4 Abs 1 PFG); der 30. September 2026 ist ein
Mittwoch. -/
theorem vbg_antrag_1_oktober_verspaetet : rechtzeitig 2026 ⟨2026, 10, 1⟩ false = .nein := by
  decide +kernel

open AustrianLawLean.SbgPFG.Foerderung in
/-- **Frage:** Eine im Salzburger Landtag vertretene Partei hat zwei ihr zugehörige Mitglieder des Landtags, die in ihrem Wahlvorschlag
enthalten waren. Sind das mit dem im Gesetzestext genannten Sockelbetrag 363 699 Euro im Jahr?
**Antwort:** Ja, gerechnet mit 112 950 Euro ohne Wertsicherung und ohne Fall des § 4 Abs 2a oder Abs 5: Sockel und zweimal das 1,11-Fache
(§ 4 Abs 1 bis 3). Der tatsächlich maßgebliche Sockelbetrag eines Jahres kann durch die Wertsicherung (§ 4 Abs 4) höher sein. -/
theorem sbg_zwei_mitglieder_gesetzestext :
    jahresbetragHundertstelCent grundsockelCent { landtagsvertreten := true, mitglieder := 2 } = some (100 * 36369900) := by
  decide

open AustrianLawLean.KtnPFG.Foerderung in
/-- **Frage:** Eine Landtagspartei in Kärnten hat ein Mitglied im Landtag, das Monatsentgelt ist mit 5 000 Euro (Eingabe) angesetzt.
Sind für sie, außerhalb eines Wahljahres, 695 000 Euro im Jahr errechnet?
**Antwort:** Ja, vor einer aliquoten Kürzung nach § 3 Abs 6a K-PFG: beide Sockelbeträge und die Steigerungen mit dem Siebenfachen und dem
Vierzigfachen des im Jänner zustehenden Monatsentgeltes (§ 3 Abs 3 bis 6). Ausbezahlt werden kann weniger. -/
theorem ktn_ein_mitglied_695000 :
    jahresbetragVorKuerzungCent ⟨true, 500000, 1⟩ = some 69500000 := by
  decide

open AustrianLawLean.KtnPFG.Foerderung in
/-- **Frage:** Der Rechenschaftsbericht einer Kärntner Landtagspartei für 2026 geht am 16. Juni 2027 bei der Landesregierung ein.
Ist das rechtzeitig?
**Antwort:** Nein, er war bis zum 15. Juni 2027 zu übermitteln (§ 4 Abs 4 K-PFG). Nach dem Wortlaut, den das Modell nicht abbildet, ruhen
dann die Überweisungen, solange der Bericht fehlt (§ 2 Abs 4); der Anspruch erlischt erst, wenn die Pflicht bis zum Ende des Folgejahres nicht
erfüllt ist (§ 4 Abs 5). -/
theorem ktn_bericht_16_juni_verspaetet : rechenschaftRechtzeitig 2026 ⟨2027, 6, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesParteienfoerderung
