import AustrianLawLean.SanG.Berufsberechtigung
import AustrianLawLean.SanG.Ausbildung
import AustrianLawLean.SanG.Strafen
import AustrianLawLean.KardioG.Berufsberechtigung
import AustrianLawLean.KardioG.Ausbildung

/-!
# Fragen: Berufsrecht der Sanitäter und Kardiotechniker

Beispielfragen an die Module von Sanitätergesetz (SanG) und Kardiotechnikergesetz (KTG). Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitsberufeSanKardio

/-! ## Sanitäter: Berufsberechtigung und Ausbildung -/

open AustrianLawLean.SanG.Berufsberechtigung in
/-- **Frage:** Ich habe meine Berechtigung als Rettungssanitäter am 20. Dezember 2026 erhalten. Reicht ein Nachweis der
Fortbildung und Rezertifizierung am 31. Jänner 2028 noch, damit die Toleranzfrist gilt?
**Antwort:** Ja, nach dem Modell (§ 15 Abs 2 SanG; Stichtag 1. Jänner 2027, Toleranzfrist bis zum Ende des zwölften
Monats danach, also 31. Jänner 2028). Die Lesart der Nachfrist steht im Dateikopf von `SanG.Berufsberechtigung` (offen). -/
theorem frage_toleranz_sanitaeter : toleranzRechtzeitig ⟨2026, 12, 20⟩ ⟨2028, 1, 31⟩ = .ja := by decide

open AustrianLawLean.SanG.Ausbildung in
/-- **Frage:** Ich beginne am 1. Jänner 2027 die Ausbildung zum Notfallsanitäter. Ist sie noch zulässig, wenn sie
am 31. Dezember 2028 endet?
**Antwort:** Ja, nach dem Modell: das sind 24 Monate, die höchstens zulässige Dauer (§ 29 Abs 2 SanG). -/
theorem frage_notfallsanitaeter_ja : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2028, 12, 31⟩ = true := by decide

open AustrianLawLean.SanG.Ausbildung in
/-- **Frage:** Und wenn sie erst am 31. Jänner 2029 endet?
**Antwort:** Nein, nach dem Modell: das sind 25 Monate, mehr als die 24 Monate des § 29 Abs 2 SanG. -/
theorem frage_notfallsanitaeter_nein : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2029, 1, 31⟩ = false := by decide

/-! ## Sanitäter: Strafe -/

open AustrianLawLean.SanG.Strafen in
/-- **Frage:** Ich bin ohne Berechtigung als Rettungssanitäter tätig, habe keine Vorstrafen, und es ist keine schwer wiegende
Gefahr für Leben, Gesundheit oder körperliche Sicherheit eines anderen entstanden. Kann die Verwaltungsstrafe über 3 600 Euro gehen?
**Antwort:** Nein, nach dem Modell liegt die Obergrenze bei 3 600 Euro (§ 53 Abs 1 SanG). -/
theorem frage_strafe_sanitaeter :
    hoechstbetrag .taetigkeitOhneBerechtigung ⟨.nein, 0, false⟩ = some ⟨3600, 3600⟩ := by decide

/-! ## Kardiotechniker: Vertrauenswürdigkeit und Ausbildung -/

open AustrianLawLean.KardioG.Berufsberechtigung in
/-- **Frage:** Ich wurde wegen einer vorsätzlichen Tat zu einer Freiheitsstrafe von einem Jahr verurteilt (vom 1. Jänner 2027
bis zum 31. Dezember 2027), die nicht getilgt ist. Schließt das nach § 9 Abs 2 KTG die Berufsausübung als Kardiotechniker aus, wenn noch offen
ist, ob weitere Taten zu befürchten sind?
**Antwort:** Nein, der Ausschlussgrund des § 9 Abs 2 KTG liegt nach dem Modell nicht vor: Eine Freiheitsstrafe von einem Jahr
ist nicht mehr als einjährig (Lesart der Zählung). Andere Gründe, etwa Eignung oder Eintragung in die Liste, sind nicht geprüft. -/
theorem frage_vertrauen_kardio :
    ausschlussgrundAbs2 true (mehrAlsEinJahr ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩) true .offen = .nein := by decide

open AustrianLawLean.KardioG.Ausbildung in
/-- **Frage:** Eine Ausbildung zum Kardiotechniker im Inland hat 17 Monate gedauert und wurde vor dem 1. Jänner 1999
abgeschlossen. Wird sie anerkannt?
**Antwort:** Nein, nach dem Modell: Anerkennung verlangt mindestens 18 Monate (§ 35 Abs 1 KTG). -/
theorem frage_anerkennung_kardio : anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1999, 5, 31⟩ = false := by decide

end AustrianLawLean.Fragen.GesundheitsberufeSanKardio
