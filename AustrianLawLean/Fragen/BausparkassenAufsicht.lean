import AustrianLawLean.BSpG.Strafe
import AustrianLawLean.BSpG.Geschaeft
import AustrianLawLean.BSpG.Konzession

/-!
# Fragen: Bausparkassen (Geschäft, Konzession, Strafe)

Beispielfragen an die Module `BSpG.Strafe`, `BSpG.Geschaeft` und `BSpG.Konzession`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BausparkassenAufsicht

open AustrianLawLean.Grundlagen.Wertung

open BSpG.Strafe in
/-- **Frage:** Eine österreichische Bausparkasse hat im Jänner 2012 bei der Zuteilung von ihren Bedingungen abgewichen, um andere
    Sparer zu bevorzugen. Galt für diese Tat eine Höchststrafe von 60 000 Euro?
    **Antwort:** Nein, am Tattag galten 30 000 Euro. -/
theorem frage_bspg_alte_tat : hoechststrafe ⟨2012, 1, 15⟩ = some (.euro 30000) := by decide

open BSpG.Geschaeft in
/-- **Frage:** Eine Bausparkasse vergibt andere Wohnbaudarlehen aus dem Geld, aus dem sie auch Bauspardarlehen zahlt. Darf sie
    davon bis zum Sechsfachen ihrer eigenen Mittel vergeben?
    **Antwort:** Nein, die Grenze liegt beim Fünffachen. -/
theorem frage_sechsfach : sonstigeDarlehenImRahmen ⟨2026, 12, 25⟩ 600000000 0 100000000 = some false := by decide

open BSpG.Konzession in
/-- **Frage:** Ihre Bausparkasse ändert die Gebühren in ihren Allgemeinen Bedingungen. Braucht sie dafür eine Bewilligung der
    Finanzmarktaufsicht?
    **Antwort:** Nein, die Gebühren gehören nicht zu den Teilen, die sie bewilligen lassen muss. Ob die neue Gebühr für Ihren
    Vertrag gilt, ist damit nicht beantwortet. -/
theorem frage_gebuehren : bewilligungspflichtig (.bedingung .gebuehren) = false := by decide

open BSpG.Konzession in
/-- **Frage:** Sie sparen in einen Bausparvertrag, und Ihre Bausparkasse überträgt ihren Bestand auf eine andere. Müssen Sie
    zustimmen, damit das wirksam wird?
    **Antwort:** Nein, nötig sind ein schriftlicher Vertrag der beiden Kassen und die Bewilligung der Finanzmarktaufsicht. -/
theorem frage_zustimmung : uebertragungWirksam true true true false = true := by decide

open BSpG.Konzession in
/-- **Frage:** Eine Bausparkasse zeigt am 31. Jänner 2027 eine Änderung ihrer Gebühren an. Sie will sie am 28. Februar anwenden.
    War die Anzeige rechtzeitig?
    **Antwort:** Offen, weil unklar ist, ob der Monat vom 31. Jänner vorwärts oder vom 28. Februar rückwärts gezählt wird. -/
theorem frage_monatsende : anzeigeRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some .offen := by decide

end AustrianLawLean.Fragen.BausparkassenAufsicht
