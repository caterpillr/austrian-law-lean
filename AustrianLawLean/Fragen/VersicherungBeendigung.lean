import AustrianLawLean.VersVG.BeendigungAllaussagen

/-!
# Fragen: Rücktritt und Kündigung im Versicherungsvertrag

Beispielfragen zu `VersVG.Beendigung` und `VersVG.BeendigungAllaussagen` (§§ 5c, 8, 96 VersVG). Die Antworten gelten im Modell (Dateikopf der Module);
die Wertung, ob eine Belehrung ordnungsgemäß ist, steht als Annahme in der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungBeendigung

open AustrianLawLean.VersVG.Beendigung

/-- **Frage:** Ich habe am 20. Jänner 2026 den Versicherungsschein samt ordnungsgemäßer Rücktrittsbelehrung bekommen, die Versicherungsbedingungen
    habe ich bis heute nicht erhalten. Kann ich am 10. März 2026 noch (mit Absendung der Erklärung an diesem Tag) vom Vertrag zurücktreten? **Antwort:** Nein: Das Rücktrittsrecht erlischt spätestens einen
    Monat nach Zugang des Versicherungsscheins einschließlich einer Belehrung (§ 5c Abs 5 VersVG), auch wenn die 14-Tage-Frist wegen der fehlenden
    Bedingungen nie zu laufen begann. Am 20. Februar 2026 wäre es noch gegangen. Annahme: Die Belehrung war ordnungsgemäß (Abs 3 letzter Satz); der Vertrag
    ist kein Großrisiko und nicht im Fernabsatz geschlossen (Abs 7). -/
theorem frage_ruecktritt_ohne_bedingungen :
    let r : Ruecktritt :=
      { zustandegekommen := ⟨2026, 1, 5⟩, scheinMitBelehrung := some ⟨2026, 1, 20⟩, abgesendet := ⟨2026, 3, 10⟩ }
    status r = .verfristet ∧ status { r with abgesendet := ⟨2026, 2, 20⟩ } = .fristLaeuftNicht := by
  decide

/-- **Frage:** Ich bin Verbraucher und habe am 1. März 2026 eine Versicherung auf fünf Jahre abgeschlossen. Kann ich sie zum 1. März 2028 kündigen? **Antwort:**
    Nein: Ein Verbraucher kann einen Vertrag, den er für mehr als drei Jahre eingegangen ist, zum Ende des dritten Jahres oder jedes darauffolgenden Jahres mit einer
    Frist von einem Monat kündigen (§ 8 Abs 3 Satz 1 VersVG); der erste Termin ist der 1. März 2029 (Erklärung spätestens am 1. Februar 2029),
    für jeden Beginn nie vor dem dritten Jahrestag (`VersVG.BeendigungAllaussagen.verbraucher_termin_nicht_vor_drei_jahren`). Annahmen des Modells: „Ende des dritten Jahres“ ist der dritte
    Jahrestag des Versicherungsbeginns (gültiges Datum ab 2000), und die Monatsfrist wird rechnerisch (`plusMonate`, ohne Verschiebung) gerechnet. -/
theorem frage_verbraucher_kuendigung_zwei_jahre :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 2, 1⟩ = false ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = true := by
  decide +kernel

/-- **Frage:** Der Versicherer hat meinen Schaden reguliert, die Verhandlungen über die Entschädigung waren am 10. März 2026 abgeschlossen. Kann ich am 10. April 2026
    noch kündigen, am 11. April 2026 auch noch? **Antwort:** Ja bis einschließlich 10. April, Nein ab 11. April (Annahme: der Versicherungsfall ist eingetreten, § 96 Abs 1): Die Kündigung ist nur bis zum Ablauf eines Monats seit dem
    Abschluss der Verhandlungen über die Entschädigung zulässig (§ 96 Abs 2 Satz 1 VersVG). Das Fristende ist hier der 10. April (nach `plusMonate`, ohne Verschiebung bei einem freien Tag). -/
theorem frage_kuendigung_nach_schaden :
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = true ∧
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = false := by
  decide

end AustrianLawLean.Fragen.VersicherungBeendigung
