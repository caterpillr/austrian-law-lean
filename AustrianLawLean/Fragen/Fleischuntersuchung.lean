import AustrianLawLean.StmkFleischUGV.Gebuehren
import AustrianLawLean.KrntFleischUG.Gesetz

/-!
# Fragen: Fleischuntersuchungsgebühren in Kärnten und der Steiermark

Beispielfragen an die Module `StmkFleischUGV.Gebuehren` (StFlUGV 2024, Beträge 2027) und `KrntFleischUG.Gesetz` (Kärntner
Fleischuntersuchungsgebührengesetz 2015). Stand 31. Dezember 2026. Beträge in Cent.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fleischuntersuchung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie führen in der Steiermark einen Schlachtbetrieb und lassen 2027 in einem Schlachtvorgang eine Einheit vor und nach der Schlachtung untersuchen. Zahlen Sie dafür noch 37,60 Euro?
    **Antwort:** Nein, ab 1. Jänner 2027 sind es 38,80 Euro. Ausnahme: Hat der Bund die Gebühr Ihres Betriebs festgesetzt, gilt seine Verordnung; wird höchstens die Hälfte der Tiere untersucht, zahlen Sie die Hälfte. Prüfen Sie Ihre nächste Vorschreibung darauf (§ 2 Abs 2 und 4 StFlUGV 2024, LGBl. Nr. 117/2026). -/
theorem frage_fleisch_stmk_pauschale :
    StmkFleischUGV.Gebuehren.pauschaleErgebnis ⟨2027, 1, 4⟩ ⟨1, false, false, false⟩ = .betrag 3880 ∧
    StmkFleischUGV.Gebuehren.pauschaleErgebnis ⟨2027, 1, 4⟩ ⟨1, true, false, false⟩ = .betrag 1940 ∧
    StmkFleischUGV.Gebuehren.pauschaleErgebnis ⟨2027, 1, 4⟩ ⟨1, false, false, true⟩ = .bundesverordnung := by
  decide

/-- **Frage:** Sie haben in Kärnten die Mitteilung über die Fleischuntersuchungsgebühren am 2. März 2026 bekommen und erst am 1. April einen Bescheid beantragt. Gilt die Mitteilung trotzdem als Ihre Abgabenerklärung?
    **Antwort:** Ja. Ausnahme: Hätten Sie den Antrag bis 16. März zur Post gegeben, gälte sie nicht als Erklärung. Die Frist von zwei Wochen ab Zustellung ist versäumt; die Mitteilung gilt damit als Ihre Erklärung. Lassen Sie bei Fehlern rasch prüfen, was Ihnen noch offensteht (§ 12 Abs 1 Kärntner Fleischuntersuchungsgebührengesetz, § 108 Abs 4 BAO). -/
theorem frage_fleisch_ktn_bescheid :
    KrntFleischUG.Gesetz.istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 1⟩) = .ja ∧
    KrntFleischUG.Gesetz.istErklaerung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 3, 16⟩) = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Fleischuntersuchung
