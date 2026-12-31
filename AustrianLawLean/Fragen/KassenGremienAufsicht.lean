import AustrianLawLean.ASVG.Verwaltungskoerper420
import AustrianLawLean.ASVG.Vorsitz430
import AustrianLawLean.ASVG.Aufsicht448
import AustrianLawLean.ASVG.Mitwirkung457

/-!
# Fragen: Gremien und Aufsicht der Sozialversicherung

Beispielfragen an die Module zu den §§ 418 bis 459i ASVG. Wo der Text schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KassenGremienAufsicht

open AustrianLawLean.ASVG
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Wer in den Gremien der Kasse sitzt -/

/-- **Frage:** Wie viele Personen sitzen im Verwaltungsrat der Österreichischen Gesundheitskasse, und von wem kommen sie?
    **Antwort:** Zwölf, je zur Hälfte Vertreter der Dienstnehmer und der Dienstgeber (§§ 426 und 427 ASVG). Entsendet werden sie von den Interessenvertretungen wie den Kammern. -/
theorem frage_verwaltungsrat_zusammensetzung :
    Verwaltungskoerper420.verwaltungsratZahl .oegk = some 12 ∧ Verwaltungskoerper420.jeGruppe 12 = (6, 6) := by decide

/-- **Frage:** Darf ein Nationalratsabgeordneter in Österreich für die Krankenkasse Versicherungsvertreter werden?
    **Antwort:** Nein. Mitglieder des Nationalrates, des Bundesrates, der Landtage, der Regierungen und des Europäischen Parlaments sind ausgeschlossen (§ 420 Abs 6 ASVG). Das gilt auch für Bedienstete eines Versicherungsträgers. -/
theorem frage_abgeordnete_ausgeschlossen (p q : Verwaltungskoerper420.Person) (h : p.abgeordneterOderRegierung = true)
    (hq : q.bediensteterDesTraegersOderDachverbands = true) :
    Verwaltungskoerper420.bestellbar p = false ∧ Verwaltungskoerper420.bestellbar q = false :=
  ⟨Verwaltungskoerper420.asvg_vk_nie_bei_ausschluss p (by simp [Verwaltungskoerper420.ausgeschlossen, h]),
   Verwaltungskoerper420.asvg_vk_nie_bei_ausschluss q (by simp [Verwaltungskoerper420.ausgeschlossen, hq])⟩

/-! ## Wie beschlossen wird -/

/-- **Frage:** Was passiert in der Österreichischen Gesundheitskasse, wenn der Verwaltungsrat genau halb und halb abstimmt?
    **Antwort:** Dann ist der Antrag nicht beschlossen. Weil der Vorsitz alle sechs Monate wechselt, entscheidet seine Stimme nicht (§ 435 Abs 3 ASVG). Bei der Unfallversicherungsanstalt entscheidet sie. -/
theorem frage_gleichstand : Vorsitz430.angenommen .oegk 6 6 true = some false ∧ Vorsitz430.angenommen .auva 6 6 true = some true := by
  decide

/-! ## Wer kontrolliert -/

/-- **Frage:** Wer kontrolliert in Österreich die Krankenkasse?
    **Antwort:** Der Bund, ausgeübt durch die Sozialministerin (§ 448 ASVG). Ihr Vertreter kann zum Beispiel gegen einen rechtswidrigen Beschluss Einspruch erheben, der ihn vorerst aufschiebt (§ 448 Abs 4 ASVG). -/
theorem frage_wer_beaufsichtigt :
    Aufsicht448.aufsichtUnterliegt true false 0 = .ja ∧ Aufsicht448.einspruch .sozial .ja .nein .nein = .ja := by decide

/-! ## Auskunft anderer Stellen -/

/-- **Frage:** Müssen die Behörden der Arbeitslosenversicherung in Österreich der Sozialversicherung Auskunft über Sie geben?
    **Antwort:** Ja, über alle Tatsachen aus ihrem Bereich, die für Ihre Pensionsansprüche aus der Pensionsversicherung wichtig sind (§ 458 ASVG). Dasselbe gilt für die Kriegsopferversorgung. -/
theorem frage_auskunft_alv :
    Mitwirkung457.mussBekanntgeben .arbeitslosenversicherung true = .ja ∧ Mitwirkung457.mussBekanntgeben .kriegsopferversorgung true = .ja := by
  decide

end AustrianLawLean.Fragen.KassenGremienAufsicht
