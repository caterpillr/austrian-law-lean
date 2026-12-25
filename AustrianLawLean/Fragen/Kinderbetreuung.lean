import AustrianLawLean.SbgKBBG.Besuchspflicht
import AustrianLawLean.StmkKBBG.Besuchspflicht
import AustrianLawLean.BgldKBBG.Besuchspflicht

/-!
# Fragen: Besuchspflicht in der Kinderbetreuung (Salzburg, Steiermark, Burgenland)

Beispielfragen an die Module des Pakets Besuchspflicht (Salzburg § 22, Steiermark §§ 10, 36 bis 38, Burgenland §§ 16, 24).
Die Antworten gelten im Modell (siehe Dateikopf der Module, Lesarten und Geltungsbeginn). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderbetreuung

/-! ## Salzburg -/

open AustrianLawLean.SbgKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen in Salzburg, und Ihr Kind ist am 1. September 2020 geboren: Muss es schon ab September 2025 in den
Kindergarten?
**Antwort:** Offen. Für Kinder, die genau am 1. September geboren sind, ist in Salzburg nicht klar, ob die Pflicht 2025 oder
erst 2026 beginnt. Es kommt darauf an, ob Ihr Kind schon am 31. August 2025 fünf Jahre alt war. -/
theorem frage_sbg_1_september : pflicht musterKind = .offen 2025 2026 := by
  decide

open AustrianLawLean.SbgKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen in Salzburg, und Ihr Kind ist am 2. September 2020 geboren: Muss es schon ab September 2025 in den
Kindergarten?
**Antwort:** Nein. In Salzburg beginnt die Pflicht für Ihr Kind erst im September 2026. Es war am 31. August 2025 noch nicht
fünf Jahre alt. Ein anderer Satz im Gesetz klingt anders, für 2026 sprechen aber die besseren Gründe. -/
theorem frage_sbg_2_september : pflicht musterKindZweiterSeptember = .beginntIn 2026 := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen in der Steiermark, und Ihr Kind ist am 1. September 2020 geboren: Muss es schon ab September 2025
in den Kindergarten?
**Antwort:** Offen. Für Kinder, die genau am 1. September geboren sind, ist in der Steiermark nicht klar, ob die Pflicht 2025
oder erst 2026 beginnt. Es kommt darauf an, ob Ihr Kind schon am 31. August 2025 fünf Jahre alt war. -/
theorem frage_stmk_1_september : pflicht musterKind = .offen 2025 2026 := by
  decide

open AustrianLawLean.StmkKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen in der Steiermark: Reicht es, wenn Ihr kindergartenpflichtiges Kind nur an vier Tagen pro Woche
zusammen 20 Stunden hingeht?
**Antwort:** Nein. In der Steiermark sind fünf Tage pro Woche und zusammen 20 Stunden verlangt. Anderes gilt, wenn Ihnen eine
Ausnahme bewilligt wurde, etwa für Tageseltern oder häusliche Erziehung. -/
theorem frage_stmk_vier_tage : umfang 4 20 = .nein := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen im Burgenland, Ihr Kind ist am 1. September 2020 geboren und wird im Folgejahr schulpflichtig: Muss
es schon ab September 2025 in den Kindergarten?
**Antwort:** Offen. Für Kinder, die genau am 1. September geboren sind, ist im Burgenland nicht klar, ob die Pflicht schon
2025 gilt. Es kommt darauf an, ob Ihr Kind schon am 31. August 2025 fünf Jahre alt war. -/
theorem frage_bgld_1_september : pflichtig musterKindErsterSeptember 2025 = .offen := by
  decide

open AustrianLawLean.BgldKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen im Burgenland, Ihr Kind ist am 15. Oktober 2020 geboren und wird 2027 schulpflichtig: Muss es schon
ab September 2025 in den Kindergarten?
**Antwort:** Nein. Im Burgenland beginnt die Pflicht für Ihr Kind erst im September 2026. Es war am 31. August 2025 noch nicht
fünf Jahre alt. -/
theorem frage_bgld_15_oktober :
    pflichtig ⟨true, ⟨2020, 10, 15⟩, true, false⟩ 2025 = .nein ∧
    pflichtig ⟨true, ⟨2020, 10, 15⟩, false, false⟩ 2025 = .nein ∧
    pflichtig ⟨true, ⟨2020, 10, 15⟩, true, false⟩ 2026 = .ja := by
  decide

open AustrianLawLean.BgldKBBG.Besuchspflicht in
/-- **Frage:** Sie wohnen im Burgenland: Darf für Ihr kindergartenpflichtiges Kind eine Besuchszeit von vier Tagen pro Woche
mit zusammen 20 Stunden festgelegt werden?
**Antwort:** Ja. Im Burgenland sind vier Tage pro Woche und 20 Stunden das Mindestmaß. -/
theorem frage_bgld_umfang : umfangZulaessig 4 20 = .ja := by
  decide

end AustrianLawLean.Fragen.Kinderbetreuung
