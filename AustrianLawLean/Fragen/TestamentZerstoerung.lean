import AustrianLawLean.ABGB.TestamentZerstoerung

/-!
# Fragen: Testament vernichtet

Beispielfragen an `ABGB.TestamentZerstoerung` (§§ 721, 722 ABGB mit Rechtsprechung). Die Antworten gelten im Modell (siehe
Dateikopf dort) und für Todesfälle ab 1. Jänner 2017 (§ 1503 Abs 7 ABGB). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TestamentZerstoerung

open ABGB.TestamentZerstoerung

/-- **Frage:** Ich habe mein altes Testament nur deshalb zerrissen, weil ich mein neues für gültig hielt. Das neue hat einen
    Formfehler. Gilt das alte noch?
    **Antwort:** Ja, wenn dieser Irrtum der einzige Grund für das Zerreißen war und bewiesen ist, was im alten Testament
    stand, etwa durch eine Kopie (§ 572 ABGB, OGH 2 Ob 111/26a). Beides muss beweisen, wer sich auf das alte Testament
    beruft. Praktisch: Solange Sie testierfähig sind, errichten Sie jetzt ein neues formgültiges Testament (die Form kann
    ein Notar erklären); dann kommt es auf diesen Beweis nicht an. Angenommen: Sie selbst haben die einzige Urkunde
    zerrissen, mit dem Willen, sie aufzuheben, testierfähig und ohne anderen Irrtum. -/
theorem frage_zerrissen_im_irrtum :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .ja, .nein, .ja, .nein, .nein, .nein, .ja⟩
    folge v = .bleibtWirksam ∧ folge { v with inhaltBewiesen := .nein } = .beweisFehlt := by
  decide

/-- **Frage:** Ich habe mein Testament versehentlich mit dem Altpapier zerrissen. Ist es damit widerrufen?
    **Antwort:** Nein, für den Widerruf braucht es den Willen, das Testament aufzuheben (§ 722 ABGB, OGH RS0012774). Wer sich
    später darauf beruft, muss aber den Inhalt und das Versehen beweisen (RS0012797). Praktisch: Errichten Sie jetzt ein
    neues formgültiges Testament, solange Sie testierfähig sind; dann kommt es auf diesen Beweis nicht an. Angenommen:
    selbst zerrissen und testierfähig, nur eine Urkunde; das Versehen steht fest und der Inhalt ist bewiesen. -/
theorem frage_versehentlich_zerrissen :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .nein, .nein, .nein, .nein, .nein, .nein, .ja⟩
    widerrufW v = .nein ∧ folge v = .bleibtWirksam := by
  decide

/-- **Frage:** Es gab zwei Originale meines Testaments. Ich wollte beide vernichten, habe aber versehentlich eines und eine
    Kopie vernichtet, die ich für das zweite hielt. Ist es widerrufen?
    **Antwort:** Ja, nach OGH RS0120603, wenn Ihr Wille klar auf die Vernichtung des Testaments gerichtet war. Praktisch:
    Vernichten Sie auch das übrig gebliebene Original oder errichten Sie ein neues formgültiges Testament, solange Sie
    testierfähig sind; so muss später nicht darüber gestritten werden, was Sie wollten. Angenommen: testierfähig, selbst
    vernichtet, kein beachtlicher Irrtum über den Widerruf selbst. -/
theorem frage_zweites_original_uebersehen :
    folge ⟨.selbst, .nurEine, .ja, .ja, .nein, .nein, .ja, .ja, .nein, .ja⟩ = .widerrufen := by
  decide

end AustrianLawLean.Fragen.TestamentZerstoerung
