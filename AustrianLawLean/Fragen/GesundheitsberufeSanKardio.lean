import AustrianLawLean.SanG.Berufsberechtigung
import AustrianLawLean.SanG.Ausbildung
import AustrianLawLean.SanG.Strafen
import AustrianLawLean.KardioG.Berufsberechtigung
import AustrianLawLean.KardioG.Ausbildung

/-!
# Fragen: Berufsrecht der Sanitäter und Kardiotechniker

Beispielfragen zum Sanitätergesetz (SanG) und zum Kardiotechnikergesetz (KTG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitsberufeSanKardio

/-! ## Sanitäter: Berufsberechtigung und Ausbildung -/

open AustrianLawLean.SanG.Berufsberechtigung in
/-- **Frage:** Ich bin seit 20. Dezember 2026 erstmals Rettungssanitäter in Österreich und habe keinen anders festgesetzten Stichtag. Sind Fortbildung
und Rezertifizierung am 31. Dezember 2027 noch innerhalb der Toleranzfrist?
**Antwort:** Ja. Die Frist zählt ab dem 1. Jänner 2027, und selbst nach der strengsten Zählung reicht die Toleranzfrist bis zum
31. Dezember 2027 (§ 15 Abs 1 und 2 SanG). Für spätere Tage ist die Rechtslage nicht eindeutig. -/
theorem frage_toleranz_sanitaeter : toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2027, 12, 31⟩ = .ja := by decide

open AustrianLawLean.SanG.Ausbildung in
/-- **Frage:** Ich mache in Österreich die Ausbildung zum Notfallsanitäter in Teilen, vom 1. Jänner 2027 bis zum 31. Dezember 2028. Ist das noch
rechtzeitig?
**Antwort:** Ja. Das sind 24 Monate, so lange darf die aufgeteilte Ausbildung höchstens dauern (§ 29 Abs 2 SanG). -/
theorem frage_notfallsanitaeter_ja : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2028, 12, 31⟩ = .ja := by decide

open AustrianLawLean.SanG.Ausbildung in
/-- **Frage:** Darf die in Österreich in Teilen absolvierte Ausbildung zum Notfallsanitäter vom 1. Jänner 2027 bis zum 31. Jänner 2029 dauern?
**Antwort:** Nein. Das sind 25 Monate; § 29 Abs 2 SanG erlaubt längstens 24. -/
theorem frage_notfallsanitaeter_nein : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2029, 1, 31⟩ = .nein := by decide

/-! ## Sanitäter: Strafe -/

open AustrianLawLean.SanG.Strafen in
/-- **Frage:** Ich bin in Österreich ohne Berechtigung als Rettungssanitäter tätig, habe keine Vorstrafen, und es ist keine schwer wiegende
Gefahr für Leben, Gesundheit oder körperliche Sicherheit eines anderen entstanden. Kann die Verwaltungsstrafe über 3 600 Euro gehen?
**Antwort:** Nein, die Obergrenze liegt bei 3 600 Euro (§ 53 Abs 1 SanG). -/
theorem frage_strafe_sanitaeter :
    hoechstbetrag .taetigkeitOhneBerechtigung ⟨.nein, 0, false⟩ = some ⟨3600, 3600⟩ := by decide

/-! ## Kardiotechniker: Vertrauenswürdigkeit und Ausbildung -/

open AustrianLawLean.KardioG.Berufsberechtigung in
/-- **Frage:** Ich lebe in Österreich und wurde wegen einer vorsätzlichen Tat zu genau einem Jahr Freiheitsstrafe verurteilt, die Verurteilung ist nicht
getilgt. Bin ich schon deshalb nach § 9 Abs 2 KTG als Kardiotechniker nicht vertrauenswürdig?
**Antwort:** Nein. Die Bestimmung verlangt eine mehr als einjährige Freiheitsstrafe. Ob Vertrauenswürdigkeit oder gesundheitliche
Eignung (§ 9 Abs 1 Z 2 KTG) aus anderen Gründen fehlen, ist damit nicht gesagt. -/
theorem frage_vertrauen_kardio : ausschlussgrundAbs2 true (mehrAlsEinJahr 12 0) true .offen = .nein := by decide

open AustrianLawLean.KardioG.Ausbildung in
/-- **Frage:** Meine Ausbildung zum Kardiotechniker in Österreich dauerte 17 Monate und endete 1998; als Kardiotechniker gearbeitet
habe ich bis Ende 1998 weder davor noch danach. Ist sie nach der Übergangsregel anzuerkennen?
**Antwort:** Nein. Die Übergangsregel verlangt mindestens 18 Monate (§ 35 Abs 1 KTG). -/
theorem frage_anerkennung_kardio : anerkennbarVorInkraft ⟨1997, 1, 1⟩ ⟨1998, 5, 31⟩ = some false := by decide

end AustrianLawLean.Fragen.GesundheitsberufeSanKardio
