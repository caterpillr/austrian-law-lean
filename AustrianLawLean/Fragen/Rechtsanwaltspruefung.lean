import AustrianLawLean.RAPG.Pruefung

/-!
# Fragen: Rechtsanwaltsprüfung

Beispielfragen an das Modul `RAPG.Pruefung` (Rechtsanwaltsprüfungsgesetz, Fassung am 29. Dezember 2026). Die Antworten gelten im Modell.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtsanwaltspruefung

open AustrianLawLean.RAPG.Pruefung AustrianLawLean.Grundlagen

/-- **Frage:** Ich habe die Zulassung zur Gerichtspraxis 2024 beantragt (mit allen Voraussetzungen), habe jetzt 36 Monate Verwendung, davon sechs
    bei Gericht und 24 beim Rechtsanwalt, und habe nach dem 31. August 2009 zu studieren begonnen. Kann ich die Rechtsanwaltsprüfung am
    15. Jänner 2027 ablegen?
    **Antwort:** Nein. Wer die Gerichtspraxis bis 30. Juni 2025 beantragt hat, braucht weiter sieben Monate bei Gericht oder Staatsanwaltschaft
    (§ 29 Abs 3 RAPG). Mit einem Antrag auf Gerichtspraxis ab 1. Juli 2025 würden fünf Monate genügen (§ 2 Abs 1). -/
theorem frage_sieben_monate :
    voraussetzungen ⟨2027, 1, 15⟩ (some ⟨⟨2024, 1, 1⟩, true⟩) false ⟨true, true, 36, 6, 24⟩ = some false ∧
      voraussetzungen ⟨2027, 1, 15⟩ (some ⟨⟨2025, 7, 1⟩, true⟩) false ⟨true, true, 36, 6, 24⟩ = some true := by decide

/-- **Frage:** Ich will den Antrag auf Zulassung stellen, die Zeiten erfülle ich erst in genau sechs Monaten. Ist das zu früh?
    **Antwort:** Nein. Der Antrag kann frühestens sechs Monate vor Erfüllung der zeitlichen Voraussetzungen gestellt werden (§ 6 Abs 2 RAPG);
    am 1. Jänner 2027 also, wenn die Zeiten am 1. Juli 2027 erfüllt sind, nicht aber, wenn erst am 2. Juli. -/
theorem frage_antrag_sechs_monate :
    antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = .nein := by decide

/-- **Frage:** Ich habe die Zulassung im September 2026 beantragt und bin zur mündlichen Prüfung nicht erschienen. Darf ich in zwei Monaten wieder antreten?
    **Antwort:** Offen. Ohne ein bescheinigtes unvorhergesehenes oder unabwendbares Ereignis erst frühestens sechs Monate nach dem versäumten
    Termin (§ 10 Abs 4 RAPG), mit einem solchen wird neu terminisiert (§ 10 Abs 3). Ob das Ereignis reicht, entscheidet der Präses. -/
theorem frage_nicht_erschienen :
    nichtWahrgenommen ⟨2026, 9, 15⟩ .offen = .offen ∧ nichtWahrgenommen ⟨2026, 9, 15⟩ .nein = .sechsMonateSperre ∧
      nichtWahrgenommen ⟨2026, 9, 15⟩ .ja = .neuTerminisieren := by decide

/-- **Frage:** Ich habe die Prüfung zweimal nicht bestanden. Darf ich noch einmal antreten?
    **Antwort:** Ja. Die Prüfung darf zweimal wiederholt werden (§ 25 Abs 2 RAPG), allerdings erst nach Ablauf der Wartefrist, die der Senat mit
    drei bis zwölf Monaten bestimmt (§ 25 Abs 1). Nach drei angerechneten Antritten ist Schluss. -/
theorem frage_dritter_antritt :
    weitererAntritt ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt] = some true ∧
      weitererAntritt ⟨2027, 1, 1⟩ [.beurteilt, .beurteilt, .beurteilt] = some false := by decide

end AustrianLawLean.Fragen.Rechtsanwaltspruefung
