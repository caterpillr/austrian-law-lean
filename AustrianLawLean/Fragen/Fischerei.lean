import AustrianLawLean.Fischerei

/-!
# Fragen: Fischerei

Beispielfragen an die Module von AP 43. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fischerei

/-! ## Gastkarte in Niederösterreich -/

open Grundlagen NOeFischG.Fischerkarte in
/-- **Frage:** Ich habe in Niederösterreich am 1. August eine Fischergastkarte bekommen, dazu den Ausweis und
    die Lizenz des Reviers. Darf ich am 31. August, also am 30. Tag nach der Ausfolgung, noch damit fischen?
    Und am 30. August?
    **Antwort:** Nein, am 31. August nicht mehr: Mit der Gastkarte darf pro Kalenderjahr nur 30 Tage gefischt
    werden, gerechnet ab dem Tag der Ausfolgung (§ 16 Abs 6 NÖ Fischereigesetz); im Modell zählt der
    Ausfolgungstag als erster Tag. Am 30. August (29 Tage danach) gilt die Karte noch. -/
theorem frage_gastkarte_noe :
    Gastkarte.gueltig ⟨true, 29⟩ = true ∧ Gastkarte.gueltig ⟨true, 30⟩ = false := by
  decide

/-! ## Kinder und Jugendliche -/

open Grundlagen in
/-- **Frage:** Mein Sohn ist am 1. Juli 2013 geboren, also 13 Jahre alt. Er hat eine Jahresfischerkarte und
    die Lizenz. Darf er am 4. Dezember 2026 an einem Gewässer in Oberösterreich allein fischen, und in
    Niederösterreich?
    **Antwort:** Ja in Oberösterreich: Ab dem vollendeten 12. Lebensjahr braucht er keine Aufsichtsperson
    (§ 13 Abs 4 Oö. Fischereigesetz). Nein in Niederösterreich: Er ist unmündig (unter 14) und darf nur unter
    Aufsicht und Anwesenheit einer volljährigen Person mit Fischereidokumenten fischen (§ 9 Abs 4 NÖ
    Fischereigesetz). -/
theorem frage_sohn_dreizehn :
    OoeFischG.Legitimation.pruefung ⟨2013, 7, 1⟩ ⟨2026, 12, 4⟩ ⟨true, false, false, true, true⟩
      ⟨false, false, false⟩ = .zulaessig ∧
    NOeFischG.Fischerkarte.pruefung ⟨2013, 7, 1⟩ ⟨2026, 12, 4⟩
      { fischerkarte := some ⟨true, true⟩, gastkarte := none, lichtbildausweis := true,
        fremdeLegitimation := false, lizenz := true, ausuebungsberechtigt := false } false
      = .aufsichtFehlt := by
  decide

open Grundlagen in
/-- **Frage:** Meine Tochter wird am 4. Dezember 2026 zwölf Jahre alt (geboren am 4. Dezember 2014). Kann sie
    in Oberösterreich an ihrem Geburtstag schon eine Gastfischerkarte lösen, wenn sie noch keine hatte?
    **Antwort:** Ja, im Modell schon: Das 12. Lebensjahr gilt mit Beginn des Geburtstags als vollendet
    (§ 903 Satz 1 ABGB, angewendet auf § 16 Abs 3 Oö. Fischereigesetz als Analogie; eine Entscheidung dazu gibt
    es nicht). Am Tag davor noch nicht. -/
theorem frage_zwoelf_gastkarte :
    OoeFischG.Legitimation.gastkarteZulaessig ⟨2014, 12, 4⟩ ⟨2026, 12, 4⟩ 0 = true ∧
    OoeFischG.Legitimation.gastkarteZulaessig ⟨2014, 12, 4⟩ ⟨2026, 12, 3⟩ 0 = false := by
  decide

/-! ## Gastkarten in Oberösterreich -/

open OoeFischG.Legitimation in
/-- **Frage:** Ich bin erwachsen und habe heuer in Oberösterreich schon zwei Gastfischerkarten gelöst. Kann ich
    noch eine dritte kaufen?
    **Antwort:** Nein, im Kalenderjahr darf man höchstens zwei Gastfischerkarten lösen (§ 16 Abs 3 Oö.
    Fischereigesetz); wer eine dritte löst, begeht eine Verwaltungsübertretung (bis 2 200 Euro, § 48 Abs 1 Z 12).
    Die erste und die zweite sind erlaubt. -/
theorem frage_dritte_gastkarte :
    gastkarteZulaessig ⟨1985, 5, 5⟩ ⟨2026, 8, 1⟩ 2 = false ∧
    gastkarteZulaessig ⟨1985, 5, 5⟩ ⟨2026, 8, 1⟩ 1 = true := by
  decide

/-! ## Schonzeit und Brittelmaß -/

open _root_.AustrianLawLean.Fischerei in
/-- **Frage:** Ich habe einen Hecht von 45 Zentimetern gefangen; das Brittelmaß beträgt laut Verordnung 50
    Zentimeter, eine Schonzeit gilt nicht, eine Ausnahme liegt nicht vor. Darf ich ihn in Niederösterreich
    oder in Oberösterreich mitnehmen?
    **Antwort:** Nein, in keinem von beiden: In Niederösterreich ist die Aneignung verboten (§ 12 Abs 2 NÖ
    Fischereigesetz), in Oberösterreich ist das Tier sofort zurückzusetzen (§ 30 Abs 2 Oö. Fischereigesetz).
    Mit 55 Zentimetern wäre es erlaubt. Das Brittelmaß selbst steht in der Verordnung, hier ist es angenommen. -/
theorem frage_untermassiger_hecht :
    aneignungErlaubt .niederoesterreich false 450 500 false = some false ∧
    aneignungErlaubt .oberoesterreich false 450 500 false = some false ∧
    aneignungErlaubt .niederoesterreich false 550 500 false = some true ∧
    aneignungErlaubt .oberoesterreich false 550 500 false = some true := by
  decide

/-! ## Strafen -/

open _root_.AustrianLawLean.Fischerei in
/-- **Frage:** Ich habe meine Fischerlegitimation zu Hause vergessen und werde am Wasser kontrolliert. Was
    droht mir höchstens in Niederösterreich, was in Oberösterreich?
    **Antwort:** In Niederösterreich bis zu 7 000 Euro (§ 36 Abs 1 Z 6 und Abs 2 NÖ Fischereigesetz), in
    Oberösterreich bis zu 2 200 Euro (§ 48 Abs 1 Z 8 Oö. Fischereigesetz). Wer ganz ohne gültige Legitimation
    fischt, riskiert in Oberösterreich bis zu 10 000 Euro und den Verfall der Geräte. -/
theorem frage_ausweis_vergessen :
    hoechststrafeNichtMitgefuehrt .niederoesterreich = some 700000 ∧
    hoechststrafeNichtMitgefuehrt .oberoesterreich = some 220000 ∧
    hoechststrafeOhneLegitimation .oberoesterreich = some 1000000 := by
  decide

end AustrianLawLean.Fragen.Fischerei
