import AustrianLawLean.GSVG.PvAusgleichszulageVerfahren
import AustrianLawLean.GSVG.PvRehabilitation
import AustrianLawLean.GSVG.PvGesundheitsvorsorge

/-!
# Fragen: Ausgleichszulage, Rehabilitation und Kur für Selbständige (GSVG)

Beispielfragen an die Module `GSVG/PvAusgleichszulage.lean`, `GSVG/PvAusgleichszulageVerfahren.lean`,
`GSVG/PvRehabilitation.lean` und `GSVG/PvGesundheitsvorsorge.lean`. Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichAusgleichszulageReha

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG

/-! ## Ausgleichszulage -/

/-- **Frage:** Sie bekommen in Österreich eine kleine Pension aus Ihrer Selbständigkeit und wollen die Ausgleichszulage. Ihr Ehepartner lebt mit Ihnen, hält sich rechtmäßig in Österreich auf und legt sein Einkommen nicht offen. Womit wird gerechnet?
    **Antwort:** Mit der Höchstbeitragsgrundlage, 2027 sind das 8 645 Euro im Monat (§ 151 Abs 4 GSVG). Damit bekommen Sie keine Ausgleichszulage, solange das Einkommen nicht belegt ist. Legen Sie deshalb die Nachweise vor. -/
theorem frage_partner_ohne_nachweis :
    PvAusgleichszulage.partnerEinkommen none ASVG.Beitragsgrundlage.hbgTag2027 = 864500 ∧
    PvAusgleichszulage.anspruch 50000 0 0 213224 ja (.imHaushalt true none ASVG.Beitragsgrundlage.hbgTag2027 .keine) = nein ∧
    PvAusgleichszulage.anspruch 50000 0 0 213224 ja (.imHaushalt true (some 0) ASVG.Beitragsgrundlage.hbgTag2027 .keine) = ja := by
  decide

/-- **Frage:** Sie beziehen in Österreich eine Pension aus Ihrer Selbständigkeit mit Ausgleichszulage und nehmen nebenbei eine Arbeit an. Bis wann müssen Sie das melden?
    **Antwort:** Binnen sieben Tagen, auch wenn Sie noch nicht wissen, wie viel Sie verdienen werden (§ 155 Abs 1 mit § 20 GSVG). Das gilt nicht für eine Waisenpension, dort sind es zwei Wochen. Andere Änderungen beim Einkommen melden Sie ebenfalls binnen zwei Wochen. -/
theorem frage_ausgleichszulage_arbeit_melden :
    PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage true true = some (.tage 7) ∧
    PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage false true = some (.wochen 2) ∧
    PvAusgleichszulageVerfahren.anzeigeFristAusgleichszulage true false = some (.wochen 2) := by decide

/-! ## Rehabilitation und Kur -/

/-- **Frage:** Sie sind in Österreich als Selbständige versichert und machen eine medizinische Rehabilitation der Pensionsversicherung. Bekommen Sie Geld zum Leben?
    **Antwort:** Ja, ein Übergangsgeld für die Dauer der Maßnahme (§ 164 GSVG). Es entspricht der Erwerbsunfähigkeitspension, die Ihnen zustünde, mit Zuschlägen für Partner und Angehörige, und mindestens dem Richtsatz. Erwerbseinkommen, Geld aus der Arbeitslosenversicherung und Beihilfen des Arbeitsmarktservice werden abgezogen. -/
theorem frage_uebergangsgeld_gsvg_rehabilitation :
    PvRehabilitation.uebergangsgeld .medizinisch true 100000 false 0 135157 0 0 0 = some 13515700 ∧
    PvRehabilitation.uebergangsgeld .medizinisch true 200000 true 1 135157 50000 0 0 = some 18000000 := by decide

/-- **Frage:** Sie beziehen in Österreich die Alterspension. Bekommen Sie von der Pensionsversicherung der Selbständigen noch Rehabilitation?
    **Antwort:** Nur medizinische Maßnahmen, stationär in einer Reha-Einrichtung oder ambulant, und das seit 30. Juli 2026 (§ 157 Abs 1 GSVG). Berufliche Maßnahmen gibt es nicht. Ob Sie eine bestimmte Maßnahme bekommen, entscheidet der Träger nach Ermessen. -/
theorem frage_reha_in_alterspension :
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .alterspension .klinik nein nein = offen ∧
    PvRehabilitation.anspruch ⟨2027, 1, 1⟩ .alterspension .beruflich ja nein = nein := by decide

/-- **Frage:** Sie haben ein Gewerbe in Österreich und kommen auf Kosten der Pensionsversicherung auf Kur. Bekommen Sie während des Aufenthalts Geld?
    **Antwort:** Nur unter Bedingungen. Sie müssen das Ruhen des Gewerbes angezeigt haben, Ihre eigene Arbeit muss vorher für den Betrieb nötig gewesen sein, und ein Krankengeld muss weggefallen sein (§ 170 GSVG). Dann gibt es 1,96 Euro Familiengeld je Tag, wenn ein Angehöriger im Inland die Einkommensgrenze einhält, sonst 0,87 Euro Taggeld. Ob der Wegfall des Krankengelds auch für das Familiengeld nötig ist, ist offen. -/
theorem frage_kur_geld :
    PvGesundheitsvorsorge.unterbringungsgeld true true true true ja true false false false = .familiengeld ∧
    PvGesundheitsvorsorge.unterbringungsgeld true true true false ja true false false false = .keines ∧
    PvGesundheitsvorsorge.unterbringungsgeld true true false true ja true false false false = .offen ∧
    PvGesundheitsvorsorge.tagessatz .familiengeld = some 196 ∧ PvGesundheitsvorsorge.tagessatz .taggeld = some 87 := by decide

end AustrianLawLean.Fragen.GewerblichAusgleichszulageReha
