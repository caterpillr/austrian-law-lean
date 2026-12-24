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
    vollendet (§ 2 Abs 1 Satz 1; so lesen wir die Altersgrenze). -/
theorem frage_umzug_wien :
    verlegung ⟨⟨2010, 5, 20⟩, true, false, false, false⟩ ⟨2025, 2, 2⟩ true false = ⟨true, true⟩ := by
  decide

/-- **Frage:** Ich habe einen Ausschluss vom Wahlrecht zum Nationalrat. Ziehe ich in eine andere Gemeinde, werde
    ich aus meiner alten Wählerevidenz gestrichen?
    **Antwort:** Ja. Die Streichung in der alten Gemeinde folgt der Verlegung unabhängig vom Ausschluss; in der neuen
    Gemeinde werden Sie wegen des Ausschlusses nicht eingetragen (§ 2 Abs 2 WEviG; die Streichung ist eine Lesart). Angenommen: Sie
    waren in der alten Gemeinde eingetragen und sind nicht festgenommen oder angehalten; dann bliebe die alte Eintragung
    (Satz 4). -/
theorem frage_ausschluss_umzug :
    verlegung ⟨⟨2010, 5, 20⟩, true, true, false, false⟩ ⟨2025, 2, 2⟩ true false = ⟨false, true⟩ := by
  decide

/-! ## Auslandsaufenthalt -/

/-- **Frage:** Ich ziehe am 1. März 2026 mit meinem Hauptwohnsitz ins Ausland und zeige das der Gemeinde am 17. März 2026
    schriftlich an. Bleibe ich im Juni 2030 noch in der Wählerevidenz dieser Gemeinde?
    **Antwort:** Ja, solange Sie im Ausland sind (§ 2 Abs 3 Satz 1 WEviG). Die Grenze von zehn Jahren ist dann noch weit weg.
    Von wann an sie zählt, sagt das Gesetz nicht ausdrücklich: Zwischen dem 2. und dem 17. März 2036 wäre die Antwort offen. -/
theorem frage_ausland_2030 :
    imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2030, 6, 1⟩ true = some .ja ∧
    imAuslandGefuehrt true ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2036, 3, 10⟩ true = some .offen := by
  decide

/-- **Frage:** Ich habe meinen Hauptwohnsitz ins Ausland verlegt, aber nichts angezeigt. Bleibe ich in der Wählerevidenz?
    **Antwort:** Offen, nicht ‚nein‘: Das Gesetz regelt den Fall ohne schriftliche Anzeige nicht (§ 2 Abs 3 WEviG). -/
theorem frage_ohne_anzeige :
    imAuslandGefuehrt false ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ ⟨2030, 6, 1⟩ true = none := by
  decide

end AustrianLawLean.Fragen.WaehlerevidenzVerlegung
