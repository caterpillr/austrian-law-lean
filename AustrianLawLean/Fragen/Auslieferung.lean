import AustrianLawLean.INVUEG.Uebergabe

/-!
# Fragen: Übergabe an Island, Norwegen und das Vereinigte Königreich

Beispielfragen an das Modul `AustrianLawLean.INVUEG.Uebergabe` (INVÜG 20011091, Fassung ab 1. 11. 2025). Die Antworten
gelten im Modell, mit den im Dateikopf genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Auslieferung

open AustrianLawLean.INVUEG.Uebergabe
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Eine Person wurde wegen einer Tat aus 2010 in Abwesenheit in Island zu Haft verurteilt. Sie wurde nie persönlich vorgeladen, nicht auf andere
    Weise über die Verhandlung informiert, und Island hat keine Zusicherung zur Wiederaufnahme gegeben. Darf Österreich sie dorthin übergeben?
    **Antwort:** Nein. Ohne eine der drei Voraussetzungen des § 2 Abs 3 ist die Übergabe nicht zulässig. -/
theorem frage_island_abwesenheit_ohne_voraussetzung :
    uebergabeAbwesenheit .island true ⟨nein, nein, nein⟩ = .unzulaessig := by decide

/-- **Frage:** Eine Person wurde wegen einer Tat aus 2010 in Abwesenheit in Norwegen zu Haft verurteilt, nachdem sie persönlich und unter Androhung der Folgen
    vorgeladen worden war. Steht einer Übergabe aus Österreich nach Norwegen nach § 2 Abs 3 des Übergabegesetzes etwas im Weg?
    **Antwort:** Nein, dieses Hindernis steht nicht entgegen. Es gibt noch weitere Voraussetzungen, die hier nicht geprüft sind. -/
theorem frage_norwegen_vorladung :
    uebergabeAbwesenheit .norwegen true ⟨ja, nein, nein⟩ = .stehtNichtEntgegen := by decide

/-- **Frage:** Ein Haftbefehl aus Island betrifft in Österreich eine Tat, die am 6. August 2002 begann. Gelten dafür die §§ 1 und 2 des Übergabegesetzes?
    **Antwort:** Nein. Eine Tat, die zumindest teilweise vor dem 7. August 2002 begangen wurde, fällt nach § 7 Abs 2 unter das ARHG und die am 31. Oktober 2019 in Geltung gestandenen zwischenstaatlichen Vereinbarungen. -/
theorem frage_island_tat_6_8_2002 :
    anwendung .island [⟨2002, 8, 6⟩] = .arhgGilt := by decide

/-- **Frage:** Gilt in Österreich die Ausnahme für Taten vor dem 7. August 2002 auch bei einem Haftbefehl aus dem Vereinigten Königreich?
    **Antwort:** Nein. Die Ausnahme des § 7 Abs 2 nennt nur Island und Norwegen; für das Vereinigte Königreich greift § 7 Abs 2
    nicht, unabhängig vom Tatdatum. -/
theorem frage_vk_tat_vor_stichtag :
    anwendung .vereinigtesKoenigreich [⟨2002, 7, 1⟩] = .invuegGilt := by decide

end AustrianLawLean.Fragen.Auslieferung
