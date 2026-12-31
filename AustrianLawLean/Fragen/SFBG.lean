import AustrianLawLean.SFBG.Bussgeld

/-!
# Fragen: Straßenfahrzeug-Beschaffungsgesetz

Beispielfragen zu sauberen Straßenfahrzeugen bei öffentlichen Auftraggebern (§ 5 SFBG). Die Antworten gelten im
Modell (Lesart je Kategorie, Zählweise wie im Dateikopf von `SFBG/Mindestanteile.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SFBG

open AustrianLawLean.SFBG

/-- **Frage:** Ihre Stadt in Österreich hat im ganzen Zeitraum 2026 bis 2030 nur zwanzig Busse der Klasse M3 beschafft (Zuschlag 2027,
nicht nach § 4 Z 2 ausgenommen). Dreizehn davon sind sauber, aber keiner ist emissionsfrei. Erfüllt sie den Mindestanteil für diesen Zeitraum?
    **Antwort:** Nein. Der Satz für Busse ist 65 Prozent, die Hälfte davon, also 32,5 Prozent, muss emissionsfrei sein
(sieben von zwanzig). Der Teil der emissionsfreien Busse ist verfehlt (§ 5 Abs 4 SFBG). -/
theorem frage_busse_emissionsfrei :
    ergebnis .zweiter ⟨0, 0, 0, 0, 20, 13, 0⟩ = .verfehlt := by decide

end AustrianLawLean.Fragen.SFBG
