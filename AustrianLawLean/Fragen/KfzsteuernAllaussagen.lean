import AustrianLawLean.KfzStG.SteuersatzAllaussagen

/-!
# Fragen: Kraftfahrzeugsteuer, Sätze für alle Eingaben

Beispielfragen zu `KfzStG.SteuersatzAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `KfzStG.Steuersatz`). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KfzsteuernAllaussagen

open KfzStG

/-- **Frage:** Ich fahre einen schweren Anhänger mit 40 Tonnen höchstem zulässigem Gesamtgewicht, der Zugwagen hat dasselbe Gewicht. Zahle ich für den Anhänger weniger Kraftfahrzeugsteuer?
    **Antwort:** Ja, im Modell: Der Höchstbetrag beträgt für den Anhänger 66 Euro, für das Zugfahrzeug 80 Euro (§ 5 Abs 1 Z 4 KfzStG). Bei 40 Tonnen ergibt 1,90 Euro je Tonne 76 Euro:
    der Anhänger zahlt 66 Euro, das Zugfahrzeug 76 Euro im Monat. Bei gleichem Gewicht zahlt der Anhänger nie mehr als das Zugfahrzeug. -/
theorem frage_anhaenger_billiger :
    Steuersatz.schwerMonat 40000 true = 660000 ∧ Steuersatz.schwerMonat 40000 false = 760000 ∧
    ∀ kg, Steuersatz.schwerMonat kg true ≤ Steuersatz.schwerMonat kg false :=
  ⟨by decide, by decide, SteuersatzAllaussagen.schwer_anhaenger_nie_teurer⟩

/-- **Frage:** Mein Lieferwagen (übriges Kraftfahrzeug bis 3,5 Tonnen, Verbrennungsmotor, nach dem 30. September 2020 erstmals zugelassen, ohne Haftpflichtversicherung nach § 6 VersStG) hat 134 kW. Steigt die Kraftfahrzeugsteuer noch, wenn
    ich ein Modell mit 135 kW nehme?
    **Antwort:** Ja, von 79,33 auf 80,00 Euro im Monat. Ab 135 kW gilt der Höchstbetrag von 80 Euro (§ 5 Abs 1 Z 3 lit c KfzStG), und darüber steigt die Steuer nicht mehr. -/
theorem frage_lieferwagen_deckel :
    (Steuersatz.Uebrige.neu 134).monatlich = 793320 ∧ (Steuersatz.Uebrige.neu 135).monatlich = 800000 ∧
    ∀ kw, 135 ≤ kw → (Steuersatz.Uebrige.neu kw).monatlich = 800000 :=
  ⟨by decide, by decide, fun kw h => (SteuersatzAllaussagen.uebrige_neu_deckel_gdw kw).2 h⟩

/-- **Frage:** Mein Elektro-Kraftrad hat 60 kW und wiegt 300 kg. Zahle ich die Kraftfahrzeugsteuer (ausnahmsweise, ohne Haftpflichtversicherung) ab 2027 weniger?
    **Antwort:** Ja: 25,00 statt 27,50 Euro im Monat. Anders bei einem schweren, schwachen Kraftrad (10 kW, 400 kg): dort steigt sie von 2,50 auf 9,00 Euro. Nicht teurer wird es genau dann, wenn der angesetzte
    kW-Wert mindestens 80 beträgt oder das Zweifache des angesetzten Gewichtswerts höchstens das Fünffache des kW-Werts ist (`KfzStG.SteuersatzAllaussagen.krad_elektro_vergleich_gdw`). -/
theorem frage_elektrokraftrad_ab_2027 :
    Steuersatz.kradElektro .bis2026 60 300 = 275000 ∧ Steuersatz.kradElektro .ab2027 60 300 = 250000 ∧
    Steuersatz.kradElektro .bis2026 10 400 = 25000 ∧ Steuersatz.kradElektro .ab2027 10 400 = 90000 := by
  decide

end AustrianLawLean.Fragen.KfzsteuernAllaussagen
