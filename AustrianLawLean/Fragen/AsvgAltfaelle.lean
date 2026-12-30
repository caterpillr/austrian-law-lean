import AustrianLawLean.ASVG.PflegeKindNachtraeglich669
import AustrianLawLean.ASVG.Berufskrankheit671
import AustrianLawLean.ASVG.UebergangPension658

/-!
# Fragen: Alte Ansprüche aus der Sozialversicherung

Beispielfragen an die Module `ASVG/PflegeKindNachtraeglich669.lean` (§ 669 Abs 3 ASVG), `ASVG/Berufskrankheit671.lean` (§ 671 Abs 3
ASVG) und `ASVG/UebergangPension658.lean` (§ 669 Abs 5 ASVG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AsvgAltfaelle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Pflege eines behinderten Kindes nachholen -/

/-- **Frage:** Sie haben in Österreich jahrelang ein behindertes Kind gepflegt und waren dafür nie in der Pension versichert. Können Sie das heute noch nachholen?
    **Antwort:** Ja, solange Ihr Pensionsstichtag noch nicht vorbei ist: für bis zu 120 Monate seit 1988, und die Beiträge kosten Sie nichts, sie zahlen der Ausgleichsfonds für Familienbeihilfen und der Bund. Es zählen Monate, in denen für das Kind erhöhte Familienbeihilfe gewährt wurde, die Pflege zu Hause Ihre Arbeitskraft überwiegend beansprucht hat, Sie in Österreich gewohnt haben und das Kind noch nicht 40 war; Zeiten mit eigener Pension zählen nicht. Stellen Sie den Antrag bald beim Pensionsversicherungsträger. Haben Sie schon einmal eine Pension beantragt, fragen Sie dort, welcher Stichtag zählt. -/
theorem frage_pflegekind_nachholen :
    PflegeKindNachtraeglich669.monatNachholbar ⟨2000, 1, 1⟩ ⟨2026, 5, 4⟩ none ja 0 = ja ∧
    PflegeKindNachtraeglich669.nachholbareMonate 200 200 = 120 ∧
    PflegeKindNachtraeglich669.monatNachholbar ⟨2000, 1, 1⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 6, 1⟩) ja 0 = nein := by decide

/-! ## Berufskrankheit von früher -/

/-- **Frage:** Ihre Mutter ist 1998 in Österreich an einer Krankheit gestorben, die erst seit der Novelle von 2012 als Berufskrankheit gilt. Gibt es dafür noch Leistungen?
    **Antwort:** Ja, die Unfallversicherung muss für diesen Fall leisten, wenn die übrigen Voraussetzungen der jeweiligen Leistung vorliegen. Wer erst jetzt den Antrag stellt, bekommt sie frühestens ab dem Tag des Antrags, stellen Sie ihn also gleich. -/
theorem frage_berufskrankheit_altfall :
    Berufskrankheit671.erfasst ja false true ⟨1998, 1, 1⟩ = some ja ∧
    Berufskrankheit671.fruehesterBeginn ⟨2027, 3, 8⟩ = ⟨2027, 3, 8⟩ := by decide

/-! ## Befristete Invaliditätspension der älteren Jahrgänge -/

/-- **Frage:** Sie sind 1963 geboren, Ihre befristete Invaliditätspension in Österreich endete am 30. Juni 2026. Sie beantragen die Weitergewährung erst am 1. Oktober 2026. Reicht das?
    **Antwort:** Nein, die Weitergewährung mussten Sie bis 30. September 2026 beantragen. Fragen Sie beim Pensionsversicherungsträger, ob ein neuer Antrag auf Invaliditätspension möglich ist, und lassen Sie sich beraten. -/
theorem frage_weitergewaehrung_zu_spaet :
    UebergangPension658.weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 9, 30⟩ ja = some ja ∧
    UebergangPension658.weitergewaehrung ⟨1963, 5, 1⟩ ⟨2026, 6, 30⟩ ⟨2026, 10, 1⟩ ja = some nein := by decide +kernel

end AustrianLawLean.Fragen.AsvgAltfaelle
