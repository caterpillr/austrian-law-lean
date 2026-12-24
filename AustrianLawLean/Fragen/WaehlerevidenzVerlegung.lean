import AustrianLawLean.WEviG.Verlegung

/-!
# Fragen: Wählerevidenz bei Verlegung und Auslandsaufenthalt

Beispielfragen an `WEviG/Verlegung.lean` (§ 2 Abs 1 Satz 2, Abs 2 und 3 WEviG 2018). Die Antworten gelten im Modell
(siehe Dateikopf des Moduls, insbesondere die Lesarten zur Zehnjahresgrenze). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaehlerevidenzVerlegung

open AustrianLawLean.WEviG.Verlegung
open AustrianLawLean.WEviG.Eintragung

/-! ## Umzug in eine andere Gemeinde -/

/-- **Frage:** Ich bin Österreicherin, am 20. Mai 2010 geboren, vom Wahlrecht nicht ausgeschlossen, und ziehe im
    Februar 2025 mit meinem Hauptwohnsitz von Graz nach Wien. Werde ich in Wien eingetragen, und wird Graz
    gestrichen?
    **Antwort:** Ja, beides: Die Verlegung in eine andere Gemeinde führt zur Eintragung in der neuen Gemeinde,
    wenn die übrigen Voraussetzungen vorliegen (§ 2 Abs 2 WEviG), und zur Streichung in der alten. Angenommen: die
    Verlegung ist erfolgt, Sie sind nicht angehalten, und Sie haben das 14. Lebensjahr vor dem 1. Jänner 2025
    vollendet (§ 2 Abs 1 Satz 1; Lesart des Moduls). -/
theorem frage_umzug_wien :
    verlegung ⟨⟨2010, 5, 20⟩, true, false, false, false⟩ ⟨2025, 2, 2⟩ true false = ⟨true, true⟩ := by
  decide

/-- **Frage:** Ich habe einen Ausschluss vom Wahlrecht zum Nationalrat. Ziehe ich in eine andere Gemeinde, werde
    ich aus meiner alten Wählerevidenz gestrichen?
    **Antwort:** Ja. Die Streichung in der alten Gemeinde folgt der Verlegung unabhängig vom Ausschluss; in der neuen
    Gemeinde werden Sie wegen des Ausschlusses nicht eingetragen (§ 2 Abs 2 WEviG; Lesart des Moduls). Angenommen: Sie
    waren in der alten Gemeinde eingetragen und sind nicht festgenommen oder angehalten; dann bliebe die alte Eintragung
    (Satz 4). -/
theorem frage_ausschluss_umzug :
    verlegung ⟨⟨2010, 5, 20⟩, true, true, false, false⟩ ⟨2025, 2, 2⟩ true false = ⟨false, true⟩ := by
  decide

/-! ## Auslandsaufenthalt -/

/-- **Frage:** Ich ziehe im März 2026 mit meinem Hauptwohnsitz ins Ausland und zeige das der Gemeinde schriftlich an.
    Bleibe ich im Juni 2030 noch in der Wählerevidenz dieser Gemeinde?
    **Antwort:** Ja, solange Sie im Ausland sind und die Zehnjahresgrenze nicht erreicht ist (§ 2 Abs 3 Satz 1 WEviG).
    Die Grenze berechnet das Modell ab dem Tag der Anzeige (Lesart). Angenommen: Sie sind im Juni 2030 noch im Ausland. -/
theorem frage_ausland_2030 :
    imAuslandGefuehrt true ⟨2026, 3, 17⟩ ⟨2030, 6, 1⟩ true = some true := by
  decide

/-- **Frage:** Ich habe meinen Hauptwohnsitz ins Ausland verlegt, aber nichts angezeigt. Bleibe ich in der Wählerevidenz?
    **Antwort:** Offen, nicht ‚nein‘: Das Gesetz regelt den Fall ohne schriftliche Anzeige nicht (§ 2 Abs 3 WEviG),
    das Modell gibt deshalb keine Antwort (`none`). -/
theorem frage_ohne_anzeige :
    imAuslandGefuehrt false ⟨2026, 3, 17⟩ ⟨2030, 6, 1⟩ true = none := by
  decide

end AustrianLawLean.Fragen.WaehlerevidenzVerlegung
