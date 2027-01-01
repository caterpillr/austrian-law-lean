import AustrianLawLean.SperrG.Sperrgebiet
import AustrianLawLean.TrAufG.Aufenthalt

/-!
# Fragen: Bundesheer, Sperrgebiet und Aufenthalt ausländischer Truppen

Beispielfragen an die Module `SperrG/Sperrgebiet.lean` (Sperrgebietsgesetz 2002) und `TrAufG/Aufenthalt.lean` (Truppenaufenthaltsgesetz).
Die Antworten gelten im Modell und nur für den am 1. Jänner 2027 geltenden Wortlaut; die Annahmen stehen im Kopf der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bundesheer

open AustrianLawLean.SperrG
open AustrianLawLean.TrAufG

/-- **Frage:** Sie sind Tourist aus dem Ausland und möchten am 1. Juli 2027 in Österreich ein Gebiet betreten, das per Verordnung zum Sperrgebiet erklärt ist.
    Sie haben keine Erlaubnis. Dürfen Sie das?
    **Antwort:** Nein. Das Betreten und Befahren eines Sperrgebietes ist verboten; ohne Gestattung der zuständigen militärischen Dienststelle
    gibt es für Sie keine Ausnahme (§ 3 Abs 1 und 2 Sperrgebietsgesetz 2002). -/
theorem frage_sperrg_tourist_betreten :
    betretenErgebnis true ⟨false, .nein, false, false⟩ none ⟨2027, 7, 1⟩ = .verboten := by
  decide

/-- **Frage:** Sie sind kein österreichischer Staatsbürger, Organ des Rechnungshofes und haben in Österreich in einem Sperrgebiet eine Prüfung vorzunehmen. Dürfen Sie dort auch fotografieren?
    **Antwort:** Nein, nach dem Wortlaut nicht ohne Gestattung. Der Rechnungshof steht in § 3 Abs 2 Z 2 für das Betreten, in § 4 Abs 2 Z 2 für das Fotografieren aber
    nicht. Dafür braucht es eine Gestattung nach § 4 Abs 3 Sperrgebietsgesetz 2002. -/
theorem frage_sperrg_rechnungshof_fotografieren :
    fotografierenErgebnis true ⟨false, .nein, true, false⟩ none ⟨2027, 7, 1⟩ = .verboten := by
  decide

/-- **Frage:** Sie haben in Österreich die Erlaubnis, ein Sperrgebiet bis 31. März 2027 zu fotografieren. Dürfen Sie am 1. April 2027 noch fotografieren?
    **Antwort:** Nein. Die Gestattung gilt nur bis zum Ende der Befristung; danach fotografieren Sie unbefugt, und das ist eine
    Verwaltungsübertretung (§ 4 Abs 3 und § 5 Abs 1 Z 2 Sperrgebietsgesetz 2002). -/
theorem frage_sperrg_befristung_foto :
    fotografierenErgebnis true ⟨false, .nein, false, false⟩ (some ⟨true, false, some ⟨2027, 3, 31⟩⟩) ⟨2027, 4, 1⟩ = .verboten ∧
      uebertretung false true .verboten .verboten false ⟨2027, 4, 1⟩ = .ja := by
  decide

/-- **Frage:** Darf der Bundesminister für Landesverteidigung den Aufenthalt einer ausländischen Truppe gestatten, die Kriegsmaterial mit sich führt,
    dessen Herstellung nach österreichischem Recht unzulässig ist?
    **Antwort:** Nein. In diesem Fall ist der Aufenthalt nicht zu gestatten (§ 2 Abs 2 Truppenaufenthaltsgesetz). -/
theorem frage_trauf_kriegsmaterial :
    gestattenErgebnis .nein .ja .ja ⟨2027, 7, 1⟩ = .nein := by
  decide

/-- **Frage:** Gilt das Waffengesetz für die Waffen einer ausländischen Truppe, die in Österreich übt?
    **Antwort:** Offen. Das Waffengesetz gilt nicht, wenn kein Übereinkommen nach § 4 Truppenaufenthaltsgesetz etwas anderes vorsieht (§ 3 Abs 1
    Z 7); sieht ein Übereinkommen für mitgeführte Waffen die Anwendung vor (§ 4 Z 5), gilt es. Ob ein solches Übereinkommen für diese Truppe besteht,
    ist nicht geprüft. -/
theorem frage_trauf_waffengesetz :
    ausgeschlossen .waffG .offen ⟨2027, 7, 1⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.Bundesheer
