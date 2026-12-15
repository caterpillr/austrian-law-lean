import AustrianLawLean.BRPG.AnerkennungAllaussagen

/-!
# Fragen: Berufsreifeprüfung, Anerkennung früherer Prüfungen (§ 8b BRPG)

Beispielfragen zum Modul `BRPG/AnerkennungAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module `BRPG/Pruefung.lean` und
`BRPG/AnerkennungAllaussagen.lean`); zu beiden Fragen gibt es keine Rechtsprechung, nur Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsreifepruefungAnerkennung

open AustrianLawLean.BRPG.Pruefung
open AustrianLawLean.BRPG.AnerkennungAllaussagen

/-- **Frage:** Ich habe schon eine Studienberechtigungsprüfung in „Mathematik 3“ abgelegt. Wird sie mir als Mathematikteil der Berufsreifeprüfung
    anerkannt, und gilt das auch für den Deutschteil? **Antwort:** Nein für Deutsch (§ 8b Abs 2a BRPG nennt nur „Mathematik 3“ und
    „Lebende Fremdsprache 2“). Für Mathematik im Modell (Lesart A) Ja; nach Lesart B, die den Nachsatz „sofern diese dem Anforderungsniveau … entsprechen“
    auch hier anwendet, hinge die Antwort am Niveau (offen, solange es nicht feststeht). Entschieden ist die Frage nicht (keine Rechtsprechung). -/
theorem frage_studienberechtigung_mathematik :
    anerkennung (.studienberechtigung .mathematik) .mathematik = .ja ∧
    anerkennung (.studienberechtigung .mathematik) .deutsch = .nein ∧
    anerkennungNiveau (.studienberechtigung .mathematik) .mathematik .offen = .offen := by
  decide

/-- **Frage:** Bei mir sind Fremdsprache und Fachbereich nach § 3 Abs 2 entfallen, Deutsch und Mathematik
    werden mir anerkannt. Ist das zulässig? **Antwort:** Nein im Modell: Die Anerkennung ist nur zulässig, soweit zumindest eine Teilprüfung vor der
    Prüfungskommission abzulegen ist (§ 8b Abs 4 BRPG); im Modell zählen entfallene Teilprüfungen dabei nicht (Lesart, die Materialien sprechen dafür),
    also ist die Anerkennung hier unzulässig. Zählte man sie mit, wäre die Berufsreifeprüfung bestanden. -/
theorem frage_alles_anerkannt_oder_entfallen :
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .anerkennungUnzulaessig ∧
    gesamtEntfallZaehlt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 0⟩⟩ = .bestanden := by
  decide

end AustrianLawLean.Fragen.BerufsreifepruefungAnerkennung
