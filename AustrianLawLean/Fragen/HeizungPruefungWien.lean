import AustrianLawLean.WHLKG.Inverkehrbringen
import AustrianLawLean.WHLKG.Pruefberechtigte

/-!
# Fragen: Neue Heizgeräte und Prüfberechtigte in Wien

Alltagsfragen zum Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (§§ 4 bis 6, 11d, 27, 28). Antworten unter den
Annahmen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeizungPruefungWien

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WHLKG.Inverkehrbringen AustrianLawLean.WHLKG.Pruefberechtigte

/-- **Frage:** Sie wollen in Wien einen Ofen für Holzscheite zum Verkauf bringen, ein Raumheizgerät, für das keine
unionsrechtliche Durchführungsmaßnahme gilt. Darf er bei Nennlast 1200 mg/MJ Kohlenmonoxid ausstoßen?
**Antwort:** Nein. Die Grenze liegt bei 1100 mg/MJ (§ 4 Z 1 WHLKG). -/
theorem frage_holzofen_co :
    emission musterTag .nein (.holzHand .raumheizgeraet) .co .nenn 90 musterZusatz 12000 = .ueberschritten := by
  decide

/-- **Frage:** Darf ein Pelletskessel mit 15 kW zur Zentralheizung in Wien ohne Pufferspeicher bei Teillast mehr Kohlenmonoxid ausstoßen als bei voller
Leistung, wenn keine unionsrechtliche Durchführungsmaßnahme für ihn gilt?
**Antwort:** Ja. Bei Teillast mit 30 Prozent der Leistung darf der Wert um die Hälfte höher sein, also 375 statt 250 mg/MJ
(§ 4 Z 2 WHLKG). -/
theorem frage_pellets_teillast :
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 150 musterZusatz 3750 = .eingehalten := by
  decide

/-- **Frage:** Ein Durchlauferhitzer mit 12 kW für die Wohnung in Wien erreicht 83 Prozent Wirkungsgrad. Reicht das, wenn
keine unionsrechtliche Durchführungsmaßnahme für ihn gilt?
**Antwort:** Ja, wenn er den Wert bei voller Leistung und bei Teillast erreicht. Bis 12 kW genügen 83 Prozent, erst bei
größeren Geräten verlangt das Gesetz etwas mehr (§ 5 Z 3 WHLKG). -/
theorem frage_durchlauf :
    wirkungsgrad musterTag .nein .durchlauf .nenn 120 830 = .ja ∧
    wirkungsgrad musterTag .nein .durchlauf .teil 120 830 = .ja := by
  decide +kernel

/-- **Frage:** Ein Pelletskessel mit 6 kW ohne Pufferspeicher wird in Wien in Verkehr gebracht. Muss der Hersteller die Abgaswerte bei
Teillast bei 30 Prozent der Leistung nachweisen?
**Antwort:** Nein. Unter 8 kW wird bei Holzpellets bei 2,5 kW gemessen (§ 6 Abs 3 Z 1 WHLKG). -/
theorem frage_pellets_klein :
    teillastpunkt (.pellets .zentralheizgeraet) 60 false = .genau 2500 := by
  decide

/-- **Frage:** Ein Hersteller hat in Wien das letzte Exemplar eines Heizgeräts am 10. Mai 2020 gebaut. Muss er die
Konformitätsunterlagen, die eine unionsrechtliche Durchführungsmaßnahme verlangt, am 11. Mai 2030 noch bereithalten?
**Antwort:** Nein. Die zehn Jahre enden mit dem 10. Mai 2030 (§ 11d Abs 4 WHLKG). -/
theorem frage_unterlagen : bereithalten ⟨2020, 5, 10⟩ ⟨2030, 5, 11⟩ = .endetNachDiesemAbsatz := by decide

/-- **Frage:** Darf in Wien ein Ziviltechniker oder eine Ziviltechnikerin Ihre Heizung mit mehr als 70 kW inspizieren?
**Antwort:** Nein, nicht allein als Ziviltechniker oder Ziviltechnikerin. Die Inspektion dürfen nur fachkundige Personen mit
Befähigung zur Heizungs- und Lüftungstechnik, zur Kälte- und Klimatechnik oder als Ingenieurbüro durchführen (§ 27 Abs 2a
WHLKG). -/
theorem frage_ziviltechniker_inspektion : inspektion ⟨2026, 12, 29⟩ .ziviltechnik .ja = .nein := by decide

/-- **Frage:** Darf ein Installateurbetrieb in Wien die einfache Überprüfung Ihrer Heizung machen, obwohl er weder eine
Prüfnummer noch eine Prüfberechtigung eines anderen Bundeslandes hat?
**Antwort:** Nein. Fachunternehmen brauchen dafür eine Prüfnummer des Magistrats (§ 28 Abs 1 WHLKG). -/
theorem frage_pruefnummer : einfachePruefung ⟨2026, 12, 29⟩ .gewerbe false = .nein := by decide

/-- **Frage:** Die Schulung eines Prüforgans in Wien war am 1. März 2022. Muss es bis zum 1. März 2027 eine neue machen?
**Antwort:** Ja. Die Schulungen müssen in Abständen von höchstens fünf Jahren besucht werden (§ 28 Abs 4 WHLKG). -/
theorem frage_schulung : schulungAktuell ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ = false := by decide

end AustrianLawLean.Fragen.HeizungPruefungWien
