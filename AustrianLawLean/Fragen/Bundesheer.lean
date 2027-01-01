import AustrianLawLean.SperrG.Sperrgebiet

/-!
# Fragen: Bundesheer und Sperrgebiet

Beispielfragen an `SperrG/Sperrgebiet.lean` (Sperrgebietsgesetz 2002).
Die Antworten gelten im Modell und nur für den am 1. Jänner 2027 geltenden Wortlaut; die Annahmen stehen im Kopf der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bundesheer

open AustrianLawLean.SperrG

/-- **Frage:** Sie sind Tourist aus dem Ausland und möchten am 1. Juli 2027 in Österreich ein Gebiet betreten, das per Verordnung zum Sperrgebiet erklärt ist.
    Sie haben keine Erlaubnis. Dürfen Sie das?
    **Antwort:** Nein. Das Betreten und Befahren eines Sperrgebietes ist verboten; ohne Gestattung der zuständigen militärischen Dienststelle
    gibt es für Sie keine Ausnahme (§ 3 Abs 1 und 2 Sperrgebietsgesetz 2002). -/
theorem frage_sperrg_tourist_betreten :
    betretenErgebnis true ⟨false, .nein, false, false⟩ none ⟨2027, 7, 1⟩ = .verboten := by
  decide

/-- **Frage:** Darf ich ein Sperrgebiet von einer öffentlichen Straße aus oder mit einer Drohne fotografieren?
    **Antwort:** Nein, nicht ohne Gestattung der zuständigen militärischen Dienststelle. Verboten ist, das Sperrgebiet selbst, Teile davon
    oder militärische Einrichtungen darin aufzunehmen, egal von wo aus (§ 4 Abs 1 Sperrgebietsgesetz 2002). Für Drohnen gilt zusätzlich das
    Luftfahrtrecht, das hier nicht geprüft ist. -/
theorem frage_sperrg_foto_von_aussen :
    fotografierenErgebnis true ⟨false, .nein, false, false⟩ none ⟨2027, 7, 1⟩ = .verboten := by
  decide

/-- **Frage:** Sie haben in Österreich die Erlaubnis, ein Sperrgebiet bis 31. März 2027 zu fotografieren. Dürfen Sie am 1. April 2027 noch fotografieren?
    **Antwort:** Nein. Die Gestattung gilt nur bis zum Ende der Befristung; danach fotografieren Sie unbefugt. Ab 14 Jahren ist das eine
    Verwaltungsübertretung (§ 4 Abs 3 und § 5 Abs 1 Z 2 Sperrgebietsgesetz 2002). -/
theorem frage_sperrg_befristung_foto :
    fotografierenErgebnis true ⟨false, .nein, false, false⟩ (some ⟨true, false, some ⟨2027, 3, 31⟩⟩) ⟨2027, 4, 1⟩ = .verboten ∧
      uebertretung ⟨2000, 1, 1⟩ false true .verboten .verboten false ⟨2027, 4, 1⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.Bundesheer
