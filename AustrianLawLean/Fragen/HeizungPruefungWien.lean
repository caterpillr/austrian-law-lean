import AustrianLawLean.WHLKG.Pruefberechtigte

/-!
# Fragen: Prüfberechtigte für Heizungen in Wien

Alltagsfragen zum Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (§§ 27, 28). Antworten unter den Annahmen des Moduls.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HeizungPruefungWien

open AustrianLawLean.WHLKG.Pruefberechtigte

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
