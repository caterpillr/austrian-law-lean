import AustrianLawLean.VbgLDBG.Fristen
import AustrianLawLean.TirEUBAG.Fristen

/-!
# Fragen: Fristen bei Anerkennung und Dienstleistung in Vorarlberg und Tirol

Beispielfragen an die Module `VbgLDBG.Fristen` und `TirEUBAG.Fristen`. Die Antworten gelten im Modell, Fassung am
29. Dezember 2026 (Geltungsbeginn je Gesetz im Kopf der Module). Die Fristen laufen nach Monaten, ein Ende auf einen
freien Tag ist nach § 33 Abs 2 AVG nicht geregelt und bleibt im Modell offen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.DienstleistungBerufe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgLDBG AustrianLawLean.TirEUBAG

/-- **Frage:** In Vorarlberg habe ich am 31. Jänner 2026 einen vollständigen Antrag auf eine Genehmigung für einen Beruf
    gestellt. Bis wann muss die Behörde entschieden haben?
    **Antwort:** Ja, bis zum 30. April 2026, wenn das Landesgesetz für diesen Beruf keine andere Frist bestimmt (§ 10 Abs 2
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
    Landes-Dienstleistungs- und Berufsrechtsgesetzes). Sieht es sie vor, gilt die Genehmigung am 1. Mai 2026 als erteilt;
    sieht es sie nicht vor, gilt nichts. Ist die Vorsehung ungeklärt, bleibt es offen. -/
theorem frage_vorarlberg_fiktion :
    genehmigungFiktiv .ja ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .ja ∧
    genehmigungFiktiv .nein ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .nein ∧
    genehmigungFiktiv .offen ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ standardMonate false = some .offen := by
  decide +kernel

/-- **Frage:** Ich habe in Tirol am 15. Jänner 2026 alle Unterlagen für die Anerkennung meiner beruflichen Qualifikation
    eingereicht. Bis wann muss entschieden sein?
    **Antwort:** Ja, bis zum 15. Mai 2026 (vier Monate, § 8 Abs 7 des EU-Berufsangelegenheiten-Gesetzes, Tirol). Am
    16. Mai 2026 ist die Entscheidung verspätet. -/
theorem frage_tirol_anerkennung :
    entscheidungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    entscheidungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 5, 16⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Mir wurde in Tirol eine Ergänzungsprüfung auferlegt. Bis wann muss die Behörde mir die Gelegenheit dazu
    geben, und bis wann muss ich sie ablegen?
    **Antwort:** Offen. Nach dem EU-Berufsangelegenheiten-Gesetz, Tirol (§ 9 Abs 2), ist die Gelegenheit innerhalb von
    sechs Monaten nach der Anerkennung zu geben. Wurde die Anerkennung am 10. Februar 2026 ausgesprochen, endet diese
    Frist für die Behörde am 10. August 2026. Eine Frist für Sie, die Prüfung abzulegen, nennt der Wortlaut nicht. Nach
    § 9 Abs 4 ist die Anerkennung innerhalb von vier Jahren durch Ablegung zu erfüllen; ist das nicht geschehen, ist sie
    durch Bescheid für erloschen zu erklären. -/
theorem frage_tirol_ergaenzung :
    ergaenzungspruefungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 8, 10⟩ = some .ja ∧
    ergaenzungspruefungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 8, 11⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.DienstleistungBerufe
