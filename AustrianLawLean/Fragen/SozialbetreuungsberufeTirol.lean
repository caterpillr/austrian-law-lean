import AustrianLawLean.TirSBBG.Zulassung
import AustrianLawLean.TirSBBAV.Ausbildung

/-!
# Fragen: Sozialbetreuungsberufe in Tirol

Beispielfragen an die Module `TirSBBG.Zulassung` (Tiroler Sozialbetreuungsberufegesetz) und `TirSBBAV.Ausbildung`
(Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung). Fassung am 29. Dezember 2026, Stellen seit 24. Mai 2025 bzw.
31. Mai 2025; für frühere Stichtage antworten `altersErfuellt` und `darfFuehren` mit `offen`. Die Antworten gelten für Tirol.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialbetreuungsberufeTirol

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind am 1. März 2007 geboren. Dürfen Sie am 1. Juni 2025 in Tirol die Bezeichnung
    ‚Fach-Sozialbetreuerin‘ führen, was das Alter angeht?
    **Antwort:** Ja, das Alter stimmt: Sie haben am 1. März 2025 das 18. Lebensjahr vollendet (§ 8 lit a Tiroler SBBG).
    Ob Sie die Bezeichnung führen dürfen, hängt auch an Ausbildung, Eignung und Vertrauenswürdigkeit. -/
theorem frage_tir_alter_fach :
    TirSBBG.altersErfuellt .fach ⟨2007, 3, 1⟩ ⟨2025, 6, 1⟩ = .ja := by decide

/-- **Frage:** Sie wollen als Heimhelferin in Tirol arbeiten. Wie viele Stunden Fortbildung müssen Sie in zwei Jahren nachweisen?
    **Antwort:** Mindestens 16 Stunden innerhalb von zwei Jahren (§ 45 Abs 2 lit a Tiroler SBBG). -/
theorem frage_tir_heimhelfer_fortbildung :
    TirSBBG.fortbildungStunden .heimhelfer = 16 := by decide

/-- **Frage:** Ihr Strafregisterauszug wurde am 30. November 2026 ausgestellt. Bis wann dürfen Sie ihn in Tirol noch vorlegen?
    **Antwort:** Offen für den 1. März 2027. Bis zum 28. Februar 2027 ist der Nachweis nicht älter als drei Monate (§ 13 Abs 3
    Tiroler SBBG). Ob der 1. März 2027 noch dazugehört, lässt der Text offen, weil der Februar keinen 30. Tag hat und der 28. Februar 2027 ein Sonntag ist; das Modell nennt ihn
    deshalb `offen`. -/
theorem frage_tir_strafregister_frist :
    TirSBBG.nachweisFrist ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .offen := by decide

/-- **Frage:** Jemand führt in Tirol ohne Berechtigung die Bezeichnung ‚Diplom-Sozialbetreuerin‘. Wie hoch kann die Geldstrafe sein?
    **Antwort:** Bis zu 500 Euro (§ 59 Abs 1 lit a Tiroler SBBG). Wer einen Ausbildungslehrgang ohne Bewilligung anbietet,
    zahlt bis zu 5 000 Euro (§ 59 Abs 2). -/
theorem frage_tir_strafe_fuehren :
    TirSBBG.hoechstbetragCent .fuehrenOhne = 50000 ∧ TirSBBG.hoechstbetragCent .ausbildungOhne = 500000 := by decide

/-- **Frage:** Wie viele Unterrichtseinheiten umfasst die Ausbildung zur Fach-Sozialbetreuerin mit Schwerpunkt Altenarbeit (A) oder
    Behindertenarbeit (BA) in Tirol, und wie viele davon sind außerhalb der integrierten Ausbildung Pflicht?
    **Antwort:** Insgesamt zumindest 1 200 Unterrichtseinheiten theoretisch (§ 20 Abs 1 lit a Tiroler SBBG), davon mindestens
    400 außerhalb der integrierten Pflegeassistenz (§ 2 Abs 3 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung). -/
theorem frage_tir_fach_ue :
    TirSBBG.theorieUE .fach = 1200 ∧ TirSBBAV.fachTheorieAusserhalbUE = 400 := by decide

end AustrianLawLean.Fragen.SozialbetreuungsberufeTirol
