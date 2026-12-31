import AustrianLawLean.Lehrplaene.Volksschule
import AustrianLawLean.Lehrplaene.Sonderschule
import AustrianLawLean.Lehrplaene.AHS
import AustrianLawLean.SchOG.Lehrplanautonomie

/-!
# Fragen: Lehrpläne der Schulen

Beispielfragen an die Module `Lehrplaene/Volksschule.lean`, `Lehrplaene/Sonderschule.lean`, `Lehrplaene/AHS.lean` und
`SchOG/Lehrplanautonomie.lean`.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Lehrplaene

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Lehrplaene
open AustrianLawLean.SchOG

/-- **Frage:** Ihr Kind geht in Österreich im Schuljahr 2026/27 in die 4. Klasse Volksschule. Gilt für sie oder ihn schon der neue Lehrplan?
    **Antwort:** Ja. Die 2023 erlassene Anlage A des Volksschul-Lehrplans läuft in der 4. Schulstufe seit 1. September 2026 (Art 1 § 5 Abs 28 Z 1). Im Schuljahr davor galt für diese Stufe noch die bisherige Fassung. Einzelne spätere Änderungen an Teilen des Lehrplans laufen in eigenen Stufen an. -/
theorem frage_volksschule_vierte_klasse :
    fassung Volksschule.anlageA 4 2026 = .neu ∧ fassung Volksschule.anlageA 4 2025 = .bisher := by
  decide

/-- **Frage:** Ihr Kind ist in Österreich im Schuljahr 2026/27 in der 3. Schulstufe einer Sonderschule. Gilt schon der neue Sonderschul-Lehrplan?
    **Antwort:** Nein. Für die 3. und die 7. Schulstufe beginnt er erst am 1. September 2027 (§ 3 der Lehrpläne der Sonderschulen). In der 1., 2., 5. und 6. Schulstufe läuft er schon. -/
theorem frage_sonderschule_dritte_stufe :
    fassung Sonderschule.neueLehrplaene 3 2026 = .bisher ∧ fassung Sonderschule.neueLehrplaene 3 2027 = .neu ∧
    fassung Sonderschule.neueLehrplaene 2 2026 = .neu := by
  decide

/-- **Frage:** Ihr Kind geht in Österreich im Schuljahr 2027/28 in die 6. Klasse Gymnasium. Gilt für diese Klasse schon die 2026 kundgemachte neue Fassung des AHS-Lehrplans?
    **Antwort:** Nein. Für die 6. Klasse beginnt sie erst am 1. September 2028, für die 1. bis 5. Klasse schon 2027 (Art 3 § 2 Abs 33 Z 1). Das gilt für das Gymnasium (Anlage A). Sonderformen haben teils eigene Termine. -/
theorem frage_ahs_sechste_klasse :
    fassung AHS.anlageA2027 6 2027 = .bisher ∧ fassung AHS.anlageA2027 6 2028 = .neu ∧ fassung AHS.anlageA2027 5 2027 = .neu := by
  decide

/-- **Frage:** Darf eine Schule in Österreich eigene Stundentafeln machen?
    **Antwort:** Ja, aber nur im Rahmen, den die Lehrplanverordnung vorgibt (§ 6 Abs 1b SchOG). Beschließen müssen es Schulforum oder Schulgemeinschaftsausschuss. Braucht die Regelung mehr Personal oder Ausstattung, muss die Schulbehörde sie genehmigen. Sie hat sie aufzuheben, wenn sie den Rahmen verlässt oder Interessen der Schüler und Eltern, die über die Schule hinausgehen, zu wenig beachtet. -/
theorem frage_eigene_stundentafel :
    Lehrplanautonomie.beurteile ja ja false false = .zulaessig ∧ Lehrplanautonomie.beurteile ja ja true false = .brauchtGenehmigung ∧
    Lehrplanautonomie.beurteile nein ja false false = .aufzuheben ∧ Lehrplanautonomie.gremium false = .schulforum ∧
    Lehrplanautonomie.gremium true = .schulgemeinschaftsausschuss := by
  decide

end AustrianLawLean.Fragen.Lehrplaene
