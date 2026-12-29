import AustrianLawLean.KtnFLG.Fristen

/-!
# Fragen zu Wahl und Fristen im Zusammenlegungsverfahren in Kärnten

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurFristenKtn

open AustrianLawLean.KtnFLG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/- Frage: Ihr Heustadel in Kärnten kommt bei der Zusammenlegung an einen Nachbarn. Sie haben mit niemandem etwas
vereinbart und bis zum Ablauf der zwei Monate nach der angeordneten Übernahme keinen Antrag auf Entschädigung gestellt.
Bekommen Sie Geld dafür? Nein. Ohne Antrag geht er ohne
Entschädigung auf den neuen Eigentümer über (§ 17 Abs 2 lit a K-FLG). -/
theorem frage_stadel_ohne_antrag :
    entschaedigung17 .bestandteile false false .nein = .entschaedigungslos := by decide

/- Frage: Bei der Zusammenlegung in Kärnten war die Übernahme der neuen Grundstücke für den 15. September 2026 angeordnet.
Können Sie die Entschädigung für Ihre Obstbäume noch am 17. November 2026 beantragen? Nein. Die zwei Monate sind am
16. November abgelaufen, weil der 15. auf einen Sonntag fällt (§ 17 Abs 5 K-FLG). -/
theorem frage_antrag_spaet : antrag17 ⟨2026, 9, 15⟩ ⟨2026, 11, 17⟩ = .nein := by decide +kernel

/- Frage: Sie sollen in Kärnten einen Kostenbeitrag an Ihre Agrargemeinschaft zahlen und halten ihn für falsch. Die
Zahlungsaufforderung wurde Ihnen am 1. September 2026 zugestellt. Können Sie noch am 15. September verlangen, dass die
Agrarbehörde entscheidet? Ja. Sie haben dafür zwei Wochen ab der Zustellung (§ 116 Abs 2 K-FLG). -/
theorem frage_zahlungsstreit : zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ false = .ja := by decide +kernel

/- Frage: Sie und Ihre zwei Geschwister besitzen in Kärnten gemeinsam einen Acker, der zusammengelegt wird. Hat bei der
Wahl des Vorstands jeder von Ihnen eine eigene Stimme, wenn keiner daneben ein eigenes einbezogenes Grundstück hat?
Nein. Miteigentümer haben gemeinsam nur eine Stimme (§ 11 Abs 2
lit c K-FLG). -/
theorem frage_miteigentuemer : stimmen 0 1 = 1 := by decide

end AustrianLawLean.Fragen.FlurFristenKtn
