import AustrianLawLean.FSG.Antrag5
import AustrianLawLean.FSG.Fahrpruefungsverwaltung

/-!
# Fragen: Den Führerschein machen

Beispielfragen an `FSG/Mindestalter6.lean`, `FSG/Antrag5.lean` und `FSG/Fahrpruefungsverwaltung.lean`. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinMachen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG

/-- **Frage:** Sie werden am 10. Juni 2027 18. Dürfen Sie schon am 10. Dezember 2026 mit der Fahrschule für den B-Führerschein beginnen, ohne L17?
    **Antwort:** Ja, was das Alter betrifft. Die Ausbildung darf sechs Monate vor dem Mindestalter beginnen (§ 6 Abs 2 FSG), also ab diesem Tag. Am 9. Dezember 2026 wäre es noch zu früh. -/
theorem frage_fahrschule_beginn :
    Mindestalter6.ausbildungAlterErfuellt ⟨2009, 6, 10⟩ ⟨2026, 12, 10⟩ .B Mindestalter.standard false = true ∧
    Mindestalter6.ausbildungAlterErfuellt ⟨2009, 6, 10⟩ ⟨2026, 12, 9⟩ .B Mindestalter.standard false = false := by
  decide

/-- **Frage:** Sie wohnen in einem anderen Land, studieren aber seit 200 Tagen in Österreich. Dürfen Sie hier den B-Führerschein beantragen?
    **Antwort:** Ja, wenn Sie alt genug sind und noch keine Lenkberechtigung dieser Klasse haben. Es genügen 185 Tage Schule oder Universität, auch ohne Wohnsitz (§ 5 Abs 1a FSG). Mit 184 Tagen und ohne Wohnsitz in Österreich geht es nicht. -/
theorem frage_studium :
    Antrag5.antragErlaubt .nein 200 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .ja ∧
    Antrag5.antragErlaubt .nein 184 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false false = .nein ∧
    Antrag5.antragErlaubt .nein 200 ⟨2006, 1, 1⟩ ⟨2026, 3, 1⟩ .B Mindestalter.standard false true = .nein := by
  decide

/-- **Frage:** Sie sind 19, haben den Traktorführerschein (Klasse F) und fahren privat. Gilt für Sie die Grenze von 0,1 Promille?
    **Antwort:** Ja. Für Inhaber der Klasse F gilt sie bis zum 20. Geburtstag (§ 6 Abs 3 FSG), bei Fahrten im Zuge der Ausbildung in jedem Alter. Ab dem 20. Geburtstag endet diese Grenze, andere Alkoholgrenzen gelten weiter. -/
theorem frage_traktor_alkohol :
    Mindestalter6.alkoholGrenzeGilt false true ⟨2007, 5, 1⟩ ⟨2026, 12, 1⟩ = true ∧
    Mindestalter6.alkoholGrenzeGilt false true ⟨2007, 5, 1⟩ ⟨2027, 5, 1⟩ = false ∧
    Mindestalter6.alkoholGrenzeGilt true false ⟨1980, 5, 1⟩ ⟨2026, 12, 1⟩ = true := by
  decide

/-- **Frage:** Sie haben die Theorieprüfung am 31. August 2026 gemacht. Darf die Fahrschule Ihre Prüfungsdaten im März 2028 noch haben?
    **Antwort:** Nein. Die Fahrschule bewahrt sie 18 Monate auf und löscht sie dann (§ 11a Abs 6 FSG), in diesem Beispiel nach dem 29. Februar 2028. Die Behörde anonymisiert ihre Daten drei Jahre nach der Prüfung. -/
theorem frage_pruefungsdaten :
    Fahrpruefungsverwaltung.fahrschuleZuLoeschen ⟨2026, 8, 31⟩ ⟨2028, 3, 1⟩ = true ∧
    Fahrpruefungsverwaltung.fahrschuleZuLoeschen ⟨2026, 8, 31⟩ ⟨2028, 2, 29⟩ = false ∧
    Fahrpruefungsverwaltung.behoerdeZuAnonymisieren ⟨2026, 8, 31⟩ ⟨2029, 9, 1⟩ = .ja ∧
    Fahrpruefungsverwaltung.behoerdeZuAnonymisieren ⟨2026, 8, 31⟩ ⟨2029, 8, 30⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FuehrerscheinMachen
