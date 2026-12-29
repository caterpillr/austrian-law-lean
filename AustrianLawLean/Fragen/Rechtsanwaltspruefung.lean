import AustrianLawLean.RAPG.Pruefung

/-!
# Fragen: Rechtsanwaltsprüfung

Beispielfragen an das Modul `RAPG.Pruefung` (Rechtsanwaltsprüfungsgesetz, Fassung am 29. Dezember 2026). Die Antworten gelten im Modell.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtsanwaltspruefung

open AustrianLawLean.RAPG.Pruefung AustrianLawLean.Grundlagen

/-- **Frage:** Ich habe die Zulassung zur Gerichtspraxis 2024 beantragt, nach dem 31. August 2009 zu studieren begonnen und 36 Monate
    Praxis, davon sechs bei Gericht und 24 bei einer Rechtsanwaltskanzlei. Kann ich am 15. Jänner 2027 zur
    Rechtsanwaltsprüfung antreten?
    **Antwort:** Nein. Sie brauchen weiterhin sieben Monate bei Gericht oder Staatsanwaltschaft, weil Sie die Gerichtspraxis bis
    30. Juni 2025 beantragt haben (§ 29 Abs 3 RAPG). Ab einem Antrag am 1. Juli 2025 genügen fünf Monate (§ 2 Abs 1). -/
theorem frage_sieben_monate_rechtsanwalt :
    voraussetzungen ⟨2027, 1, 15⟩ (some ⟨⟨2024, 1, 1⟩, true⟩) false ⟨true, true, 36, 6, 24⟩ = some false ∧
      voraussetzungen ⟨2027, 1, 15⟩ (some ⟨⟨2025, 7, 1⟩, true⟩) false ⟨true, true, 36, 6, 24⟩ = some true := by decide

/-- **Frage:** Ich will die Zulassung zur Rechtsanwaltsprüfung beantragen, erfülle die Zeiten aber erst in sechs Monaten. Ist das zu früh?
    **Antwort:** Nein, Sie dürfen den Antrag frühestens sechs Monate vor dem Erfüllen der Zeiten stellen (§ 6 Abs 2 RAPG). Am
    1. Jänner 2027 geht das also, wenn Sie die Zeiten am 1. Juli 2027 erfüllen, aber noch nicht, wenn erst am 2. Juli. -/
theorem frage_antrag_sechs_monate :
    antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = .nein := by decide

/-- **Frage:** Ich habe im September 2026 die Zulassung beantragt und bin zur mündlichen Rechtsanwaltsprüfung nicht erschienen. Darf ich
    in zwei Monaten wieder antreten?
    **Antwort:** Das hängt vom Grund ab. Ohne ein bescheinigtes unvorhergesehenes oder unabwendbares Ereignis dürfen Sie
    frühestens sechs Monate nach dem versäumten Termin antreten, mit einem solchen bekommen Sie einen neuen Termin (§ 10 Abs 3
    und 4 RAPG). Ob Ihr Ereignis genügt, entscheidet der Präses. -/
theorem frage_nicht_erschienen :
    nichtWahrgenommen ⟨2026, 9, 15⟩ .offen = .offen ∧ nichtWahrgenommen ⟨2026, 9, 15⟩ .nein = .sechsMonateSperre ∧
      nichtWahrgenommen ⟨2026, 9, 15⟩ .ja = .neuTerminisieren := by decide

/-- **Frage:** Ich habe die Rechtsanwaltsprüfung zweimal nicht bestanden. Darf ich noch einmal antreten?
    **Antwort:** Ja, Sie dürfen die Prüfung zweimal wiederholen (§ 25 Abs 2 RAPG). Vorher müssen Sie die Wartefrist abwarten, die der
    Senat mit drei bis zwölf Monaten bestimmt (§ 25 Abs 1). Nach dem dritten Antritt ist Schluss. -/
theorem frage_dritter_antritt_rechtsanwalt :
    weitererAntritt ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt] = some true ∧
      weitererAntritt ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt, .beurteilt] = some false := by decide

end AustrianLawLean.Fragen.Rechtsanwaltspruefung
