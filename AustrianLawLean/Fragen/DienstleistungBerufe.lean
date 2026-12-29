import AustrianLawLean.VbgLDBG.Fristen
import AustrianLawLean.TirEUBAG.Fristen

/-!
# Fragen: Fristen bei Anerkennung und Dienstleistung in Vorarlberg und Tirol

Beispielfragen an die Module `VbgLDBG.Fristen` und `TirEUBAG.Fristen`. Die Antworten gelten im Modell, Fassung am
29. Dezember 2026 (Geltungsbeginn je Gesetz im Kopf der Module). Endet eine
Entscheidungsfrist an einem Samstag, Sonntag oder Feiertag, zählt der nächste Werktag (§ 33 Abs 2 AVG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.DienstleistungBerufe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgLDBG AustrianLawLean.TirEUBAG

/-- **Frage:** In Vorarlberg habe ich am 31. Jänner 2026 einen vollständigen schriftlichen Antrag auf eine Genehmigung für einen Beruf
    gestellt. Bis wann muss die Behörde entschieden haben?
    **Antwort:** Bis zum 30. April 2026, wenn das Landesgesetz für diesen Beruf keine andere Frist bestimmt (§ 10 Abs 2
    des Landes-Dienstleistungs- und Berufsrechtsgesetzes). Am 1. Mai 2026 ist die Entscheidung verspätet, außer die Frist
    wurde verlängert (dann offen). -/
theorem frage_vorarlberg_genehmigungsfrist :
    genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ standardMonate false = some .ja ∧
    genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .nein ∧
    genehmigungRechtzeitig ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate true = some .offen := by
  decide +kernel

/-- **Frage:** Die Vorarlberger Behörde hat über meinen Antrag vom 31. Jänner 2026 bis zum 1. Mai 2026 nicht entschieden.
    Gilt die Genehmigung dann automatisch?
    **Antwort:** Offen. Nur wenn das Gesetz, das den Beruf regelt, die Genehmigungsfiktion vorsieht (§ 10 Abs 1 des
    Landes-Dienstleistungs- und Berufsrechtsgesetzes). Sieht es sie vor, war der Antrag am 31. Jänner schriftlich und mängelfrei, wurde die Frist
    nicht verlängert und bestimmt das Gesetz keine andere Frist, gilt die Genehmigung am 1. Mai 2026 als erteilt;
    sieht es sie nicht vor, gilt nichts. Ist die Vorsehung ungeklärt, bleibt es offen. -/
theorem frage_vorarlberg_fiktion :
    genehmigungFiktiv .ja ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .ja ∧
    genehmigungFiktiv .nein ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .nein ∧
    genehmigungFiktiv .offen ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .offen := by
  decide +kernel

/-- **Frage:** Ich habe in Tirol am 15. Jänner 2026 alle Unterlagen für die Anerkennung meiner beruflichen Qualifikation
    eingereicht. Bis wann muss entschieden sein?
    **Antwort:** Bis zum 15. Mai 2026 (vier Monate, § 8 Abs 7 des EU-Berufsangelegenheiten-Gesetzes, Tirol). Am
    16. Mai 2026 ist die Entscheidung verspätet. -/
theorem frage_tirol_anerkennung :
    entscheidungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Mir wurde in Tirol am 10. Februar 2026 eine Anerkennung mit Ergänzungsprüfung ausgesprochen. Muss ich die
    Prüfung schon in sechs Monaten abgelegt haben?
    **Antwort:** Nein. Die sechs Monate (bis 10. August 2026) sind die Zeit, in der Ihnen die Gelegenheit zu geben ist (§ 9
    Abs 2 des EU-Berufsangelegenheiten-Gesetzes, Tirol). Ablegen müssen Sie sie innerhalb von vier Jahren nach der
    Anerkennung (§ 9 Abs 4), hier bis 10. Februar 2030; weil das ein Sonntag ist, ist offen, ob es am 11. Februar noch reicht. -/
theorem frage_tirol_ergaenzung :
    ergaenzungspruefungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 8, 10⟩ = some .ja ∧
    ergaenzungspruefungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 8, 11⟩ = some .nein ∧
    absolvierungRechtzeitig ⟨2026, 2, 10⟩ ⟨2030, 2, 10⟩ = some .ja ∧
    absolvierungRechtzeitig ⟨2026, 2, 10⟩ ⟨2030, 2, 11⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.DienstleistungBerufe
