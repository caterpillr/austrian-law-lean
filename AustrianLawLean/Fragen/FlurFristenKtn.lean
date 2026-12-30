import AustrianLawLean.KtnFLG.Fristen

/-!
# Fragen zu Wahl und Fristen im Zusammenlegungsverfahren in Kärnten

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurFristenKtn

open AustrianLawLean.KtnFLG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** In Kärnten kommt Ihr Heustadel bei der Zusammenlegung an einen Nachbarn. Sie haben nichts vereinbart und innerhalb von zwei
Monaten ab der angeordneten Übernahme keinen Antrag auf Entschädigung gestellt. Bekommen Sie Geld dafür?
    **Antwort:** Nein. Ohne rechtzeitigen Antrag geht der Heustadel ohne Entschädigung auf den neuen Eigentümer über, außer die Parteien haben
etwas anderes vereinbart (§ 17 Abs 2 lit a K-FLG). Stellen Sie den Antrag künftig innerhalb der zwei Monate bei der Agrarbehörde. -/
theorem frage_stadel_ohne_antrag :
    entschaedigung17 .bestandteile false false .nein = .entschaedigungslos := by decide

/-- **Frage:** In Kärnten war bei der Zusammenlegung die Übernahme der neuen Grundstücke für den 15. September 2026 angeordnet. Können Sie die
Entschädigung für Ihre Obstbäume noch am 17. November 2026 beantragen?
    **Antwort:** Nein. Die zwei Monate sind am 16. November abgelaufen, weil der 15. November ein Sonntag ist (§ 17 Abs 5 K-FLG). -/
theorem frage_antrag_spaet : antrag17 ⟨2026, 9, 15⟩ ⟨2026, 11, 17⟩ = .nein := by decide +kernel

/-- **Frage:** Sie sollen in Kärnten einen Kostenbeitrag an Ihre Agrargemeinschaft zahlen und halten ihn für falsch. Die Zahlungsaufforderung
wurde Ihnen am 1. September 2026 zugestellt. Können Sie noch am 15. September verlangen, dass die Agrarbehörde entscheidet?
    **Antwort:** Ja. Sie haben dafür zwei Wochen ab der Zustellung. Stellen Sie den Antrag bei der Agrarbehörde (§ 116 Abs 2 K-FLG). -/
theorem frage_zahlungsstreit : zahlungsstreitAntrag ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ false = .ja := by decide +kernel

/-- **Frage:** Sie und Ihre zwei Geschwister besitzen in Kärnten gemeinsam einen Acker, der zusammengelegt wird. Keiner hat daneben ein eigenes
einbezogenes Grundstück. Hat bei der Wahl des Vorstands jeder von Ihnen eine eigene Stimme?
    **Antwort:** Nein. Miteigentümer haben gemeinsam nur eine Stimme (§ 11 Abs 2 lit c K-FLG). -/
theorem frage_miteigentuemer : stimmen 0 1 = 1 := by decide

end AustrianLawLean.Fragen.FlurFristenKtn
