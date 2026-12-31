import AustrianLawLean.BgldKraehenG.Erlegung
import AustrianLawLean.KrntAWSG.Wolf
import AustrianLawLean.SbgKlaerschlamm.Verwendung

/-!
# Fragen: Krähen, Wölfe und Klärschlamm (Burgenland, Kärnten, Salzburg)

Beispielfragen an die Module zum Burgenländischen Krähenvögelgesetz 2024, zum Kärntner Alm- und Weideschutz-Gesetz und zur
Salzburger Klärschlamm-Bodenschutzverordnung. Die Antworten gelten im Modell (siehe Dateikopf der Module), in der Fassung
vom 1. Jänner 2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeldschutzBodenRest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Burgenland: Krähenvögelgesetz 2024 -/

open AustrianLawLean.BgldKraehenG in
/-- **Frage:** Sie sind Jagdausübungsberechtigter im Burgenland und möchten am 16. März eine Aaskrähe erlegen. Dürfen Sie das?
**Antwort:** Nein. Der Eingriffszeitraum endet am 15. März (§ 2 Abs 1 Burgenländisches Krähenvögelgesetz 2024). -/
theorem frage_bgld_kraehen_16_maerz :
    imEingriffszeitraum ⟨2027, 3, 16⟩ = false := by decide

open AustrianLawLean.BgldKraehenG in
/-- **Frage:** Im Burgenland möchten Sie Elstern in einer Lebendfalle fangen, ohne Bescheid der Landesregierung. Ist das erlaubt?
**Antwort:** Nein. Lebendfallen sind nur mit einem Bescheid zulässig, und andere Fallen sind grundsätzlich verboten (§ 3 Abs 3). -/
theorem frage_bgld_kraehen_falle_ohne_bescheid :
    methodeZulaessig (.falle .kleinerElsterfang nein) = nein := rfl

/-! ## Kärnten: Alm- und Weideschutz-Gesetz -/

open AustrianLawLean.KrntAWSG in
/-- **Frage:** Sie haben am 1. Juni auf Ihrer Alm in Kärnten einen Riss durch einen Wolf festgestellt. Dürfen Sie den Wolf am
15. Juni entnehmen, wenn Sie Jagdkarte und Jagdausübungsrecht haben? **Antwort:** Ja, wenn die übrigen Voraussetzungen des
§ 5 Abs 1 Z 2 K-AWSG erfüllt sind (Wolf im Umkreis, Verständigung der Landesregierung, keine Bekanntmachung). Die Frist von vier
Wochen ist eingehalten. -/
theorem frage_krnt_awsg_entnahme_frist :
    innerhalbVierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja := by decide

open AustrianLawLean.KrntAWSG in
/-- **Frage:** In Kärnten möchten Sie auf einer Weide einen Wolf mit einem Warnschuss vertreiben. Sie haben keine Jagdkarte.
Ist das erlaubt? **Antwort:** Nein. Der Schuss ist nur Inhabern einer gültigen Jagdkarte vorbehalten; Signale darf jede Person
setzen (§ 4 Abs 1 K-AWSG). -/
theorem frage_krnt_awsg_warnschuss_ohne_jagdkarte :
    vergraemungErlaubt ja nein (.schuss nein) = nein := rfl

/-! ## Salzburg: Klärschlamm-Bodenschutzverordnung -/

open AustrianLawLean.SbgKlaerschlamm in
/-- **Frage:** Sie möchten im Dezember Klärschlammkompost auf Ihrer Wiese im Land Salzburg ausbringen. Ist das erlaubt?
**Antwort:** Nein. Die Verwendung von Klärschlammkompost ist vom 1. November bis 31. März verboten (§ 4 Z 1 Klärschlamm-Bodenschutzverordnung). -/
theorem frage_sbg_klaerschlamm_dezember :
    kompostErlaubt ⟨2026, 12, 1⟩ nein nein ja = nein := by decide

open AustrianLawLean.SbgKlaerschlamm in
/-- **Frage:** Sie bekommen im Juli Qualitätsklärschlammkompost der Klasse A direkt vom Hersteller für Ihr Ackerland in Salzburg.
Die Höchstmengen halten Sie ein, das Feld dient nicht der Nahrungsmittelproduktion, und die Sperre von vier Jahren ist abgelaufen.
Dürfen Sie das ausbringen? **Antwort:** Ja (§ 5 Abs 1 Klärschlamm-Bodenschutzverordnung), wenn alle diese Angaben stimmen. -/
theorem frage_sbg_klaerschlamm_juli :
    kompostErlaubt ⟨2026, 7, 1⟩ nein nein (zulaessigLandwirtschaft ja ja ja nein nein ja) = ja := by decide

open AustrianLawLean.SbgKlaerschlamm in
/-- **Frage:** Sie möchten rohen Klärschlamm, nicht Kompost, auf einen Acker in Salzburg aufbringen. Ist das verboten?
**Antwort:** Ja. Klärschlamm und Klärschlammmischungen dürfen auf Böden nicht verwendet werden (§ 3 Abs 1); die Ausnahmen des § 3 Abs 2
betreffen nur Klärgruben und Hausabwasser des eigenen landwirtschaftlichen Betriebes sowie Einzelobjekte in Extremlagen. -/
theorem frage_sbg_klaerschlamm_roh_verboten :
    klaerschlammVerboten nein nein = ja := by decide

end AustrianLawLean.Fragen.FeldschutzBodenRest
