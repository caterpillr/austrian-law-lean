import AustrianLawLean.TirBSFG.Befugnis

/-!
# Fragen: Tiroler Bergsportführergesetz

Beispielfragen an die Module von `AustrianLawLean.TirBSFG.Befugnis`. Fassung und Lesarten: siehe Dateikopf
des Moduls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirBSFG

open AustrianLawLean.TirBSFG.Befugnis

/-! ## Bergsportführer in Tirol -/

/-- **Frage:** Sie sind 17 Jahre alt. Können Sie in Tirol die Befugnis als Berg- und Schiführer bekommen (Antrag am 1. Juni 2026)?
**Antwort:** Nein. Sie müssen volljährig sein (§ 4 Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_17_jaehrig : verleihung { musterAntrag with geburtstag := ⟨2009, 3, 1⟩, antragstag := ⟨2026, 6, 1⟩ } = .ausgeschlossen := by
  decide

/-- **Frage:** Sie wurden wegen Betrugs verurteilt, die Verurteilung ist nicht getilgt. Dürfen Sie in Tirol Bergsportführer werden?
**Antwort:** Nein. Nach einer solchen Verurteilung gelten Sie nicht als verlässlich (§ 4 Abs 2 Tiroler Bergsportführergesetz). Eine
Nachsicht sieht das Gesetz nach dem Verwaltungsgerichtshof nicht vor. -/
theorem frage_betrug_ungetilgt :
    verleihung { musterAntrag with verurteilungen := [⟨.gegenFremdesVermoegen, false, false⟩] } = .ausgeschlossen := by
  decide

/-- **Frage:** Ihre Berg- und Schiführerprüfung in Tirol liegt vier Jahre und einen Tag zurück. Brauchen Sie für den Antrag eine
Fortbildungsbestätigung?
**Antwort:** Ja. Verlangt ist eine Fortbildung innerhalb der letzten vier Jahre (§ 4 Abs 4 Tiroler Bergsportführergesetz). Bei einer
EU-Anerkennung Ihrer Qualifikation gilt Besonderes. -/
theorem frage_fortbildung_nach_vier_jahren : fortbildungNoetig ⟨2022, 5, 31⟩ ⟨2026, 6, 1⟩ false = true := by
  decide

/-- **Frage:** Dürfen Sie in Tirol ohne Befugnis gegen Entgelt Schitouren führen, wenn keine Ausnahme für Schischulen, alpine Vereine
oder Gäste aus anderen Ländern greift?
**Antwort:** Nein. Solche Führungen dürfen nur Befugte anbieten (§ 2 Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_ohne_befugnis : ausuebung .gilt false ⟨false, false, false, false, .nein⟩ = .ausgeschlossen := by
  decide

end AustrianLawLean.Fragen.TirBSFG
