import AustrianLawLean.NOeSportG.Befugnisse

/-!
# Fragen: NÖ Sportgesetz (Schischulen, Bergführer, Helmpflicht)

Beispielfragen an die Module von `AustrianLawLean.NOeSportG.Befugnisse`. Fassung und Lesarten: siehe Dateikopf des Moduls.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeSportG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NOeSportG.Befugnisse

/-- **Frage:** Sie sind 22 Jahre alt und möchten in Niederösterreich eine Schischule betreiben. Alle anderen Voraussetzungen sind erfüllt.
Bekommen Sie die Bewilligung am 1. Juni 2026?
**Antwort:** Nein. Die Schischule braucht eine Person, die das 24. Lebensjahr vollendet hat (§ 15 Abs 2 Z 3 NÖ Sportgesetz). -/
theorem frage_schischule_22 :
    bewilligung (musterBewerber ⟨2004, 1, 1⟩) ⟨2026, 6, 1⟩ = .nein := by
  decide

/-- **Frage:** Sie sind 20 Jahre alt und möchten in Niederösterreich als Bergführer arbeiten. Alle anderen Voraussetzungen sind erfüllt.
Dürfen Sie die Befugnis bekommen?
**Antwort:** Ja. Für Bergführer nennt § 28 Abs 1 NÖ Sportgesetz kein Mindestalter. Das gilt für den Wortlaut dieser Fassung. -/
theorem frage_bergfuehrer_20 :
    bergfuehrer (musterBewerber ⟨2006, 1, 15⟩) ⟨2026, 6, 1⟩ = .ja := by
  decide

/-- **Frage:** Ihr Kind ist 14 Jahre alt und fährt im Winter in Niederösterreich auf einer Schipiste. Müssen Sie dafür sorgen, dass es einen Helm trägt?
**Antwort:** Ja. Erziehungsberechtigte und Begleitpersonen müssen sicherstellen, dass Minderjährige bis zum vollendeten 15. Lebensjahr
einen Helm tragen (§ 26b NÖ Sportgesetz). Ob die Pflicht am Geburtstag selbst endet, ist eine Lesart (siehe Modul). -/
theorem frage_helm_14 : helmWinter ⟨2012, 6, 14⟩ ⟨2026, 6, 14⟩ true = some true := by
  decide

end AustrianLawLean.Fragen.NOeSportG
