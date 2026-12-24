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
    **Antwort:** Ja, im Modell, wenn die irrige Annahme der einzige Beweggrund war und der Inhalt des alten bewiesen ist, etwa
    durch eine Kopie (§ 572 ABGB, OGH 2 Ob 111/26a). Ohne Beweis des Inhalts lässt es sich nicht durchsetzen. Angenommen:
    testierfähig, selbst zerrissen, mit dem Willen, es aufzuheben, kein anderer Irrtum, nur eine Urkunde. -/
theorem frage_zerrissen_im_irrtum :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .ja, .nein, .ja, .nein, .nein, .nein, .ja⟩
    folge v = .bleibtWirksam ∧ folge { v with inhaltBewiesen := .nein } = .beweisFehlt := by
  decide

/-- **Frage:** Ich habe mein Testament versehentlich mit dem Altpapier zerrissen. Ist es damit widerrufen?
    **Antwort:** Nein, im Modell braucht der Widerruf durch Zerreißen den Willen, die Verfügung aufzuheben (OGH RS0012774).
    Wer sich danach auf das Testament beruft, muss aber Inhalt und Versehen beweisen (§ 722 ABGB, RS0012797). Angenommen:
    selbst zerrissen und testierfähig, nur eine Urkunde; das Versehen steht fest und der Inhalt ist bewiesen. -/
theorem frage_versehentlich_zerrissen :
    let v : Vernichtung := ⟨.selbst, .alle, .ja, .nein, .nein, .nein, .nein, .nein, .nein, .ja⟩
    widerrufW v = .nein ∧ folge v = .bleibtWirksam := by
  decide

/-- **Frage:** Es gab zwei Originale meines Testaments. Ich wollte beide vernichten, habe aber versehentlich eines und eine
    Kopie vernichtet, die ich für das zweite hielt. Ist es widerrufen?
    **Antwort:** Ja, nach OGH RS0120603, wenn der Wille klar auf die Vernichtung des Testaments gerichtet war. Angenommen:
    testierfähig, selbst vernichtet, kein beachtlicher Irrtum über den Widerruf selbst. -/
theorem frage_zweites_original_uebersehen :
    folge ⟨.selbst, .nurEine, .ja, .ja, .nein, .nein, .ja, .ja, .nein, .ja⟩ = .widerrufen := by
  decide

end AustrianLawLean.Fragen.TestamentZerstoerung
