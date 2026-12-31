import AustrianLawLean.StmkSportEhrenzV.Auszeichnungen
import AustrianLawLean.StmkEhrenzG.Ehrenzeichen

/-!
# Fragen: Sportehrenzeichen und Ehrenzeichen des Landes Steiermark

Beispielfragen an die Module `StmkSportEhrenzV.Auszeichnungen` (Verordnung über die Sportehrenzeichen) und
`StmkEhrenzG.Ehrenzeichen` (Ehrenzeichengesetz). Die Antworten gelten für die Fassungen am 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EhrungenStmk

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkSportEhrenzV.Auszeichnungen
open AustrianLawLean.StmkEhrenzG.Ehrenzeichen

/-- **Frage:** Sie sind seit zwölf Jahren Funktionärin in einem Sportverein in der Steiermark. Bekommen Sie ein
    Sportverdienstzeichen?
    **Antwort:** Ja, in Bronze: Dafür genügen zehn Jahre im Verein (§ 4 Abs 1). Das ist eine Voraussetzung; verliehen wird die
    Auszeichnung nur auf Vorschlag und durch die Landesregierung (§ 1 Abs 2, § 7). In Silber nein, wenn Sie
    nur im Verein tätig waren: Dafür braucht es 15 Jahre (§ 4 Abs 2 Z 1). -/
theorem frage_stmk_sport_verdienst :
    verdienstBronze ⟨144, 0, 0⟩ = .ja ∧ verdienstSilber ⟨144, 0, 0⟩ = .nein := ⟨rfl, rfl⟩

/-- **Frage:** Ihre Sportlerin ist in der Steiermark bei den Olympischen Spielen Sechste geworden. Erfüllt das die Voraussetzung
    für eine Sportleistungsmedaille in Gold?
    **Antwort:** Ja, die Platzvorgabe der Tabelle ist erfüllt: Olympische Spiele und Paralympics stehen in § 3 Abs 3 Z 1 mit
    „1.–6. Platz“. Ein siebter Platz erfüllt die Tabelle nicht; Ausnahmen lässt § 5 Abs 1 zu. Ob die Medaille verliehen wird, entscheidet die Landesregierung, und der Kreis
    des § 5 Abs 2 (Mitglied eines steirischen Fachverbandes) ist noch zu prüfen. -/
theorem frage_stmk_sport_olympia :
    leistungsStufe? .olympiaUndParalympics 6 = some .gold ∧
    leistungsStufe? .olympiaUndParalympics 7 = none := by
  decide

/-- **Frage:** Sie wollen in der Steiermark einen Verein für eine Sportehrung vorschlagen, der Ehrungstermin ist am 26. März 2027.
    Bis wann muss die Einladung bei den Dach- und Fachverbänden bzw. beim Landessportbüro sein?
    **Antwort:** Spätestens am Freitag, 29. Jänner 2027: Das sind acht Wochen vor dem Termin (§ 7 Abs 2 der Verordnung). Einen Tag
    später ist es zu spät. -/
theorem frage_stmk_sport_einladung :
    einladungRechtzeitig ⟨2027, 1, 29⟩ ⟨2027, 3, 26⟩ = true ∧
    einladungRechtzeitig ⟨2027, 1, 30⟩ ⟨2027, 3, 26⟩ = false := by
  decide +kernel

/-- **Frage:** Ein inländisches Gericht hat Sie in der Steiermark rechtskräftig zu einer unbedingten Freiheitsstrafe von sieben
    Monaten verurteilt, wegen eines vorsätzlich begangenen Offizialdelikts. Verlieren Sie in der Steiermark Ihr Landes-Ehrenzeichen?
    **Antwort:** Ja. Das Ehrenzeichen gilt von Gesetzes wegen als widerrufen (§ 4a Abs 1 Z 1); die Landesregierung fordert es
    nur noch zurück (§ 4a Abs 2). -/
theorem frage_stmk_ehrenzeichen_widerruf :
    widerruf beispielSiebenMonate = .ja := rfl

/-- **Frage:** Dieselbe Strafe von sieben Monaten, aber bedingt nachgesehen. Gilt das steirische Ehrenzeichen dann auch als widerrufen?
    **Antwort:** Nein, nicht allein wegen der Strafe. Die Grenze von sechs Monaten gilt nur für eine unbedingte Strafe
    (§ 4a Abs 1 Z 1). Ein Widerruf wäre nur möglich, wenn die Tat zu einer der Gruppen Z 2 bis 4 gehört (etwa Gewalt gegen Leib
    und Leben mit Vorsatz); dazu sagt die Frage nichts. -/
theorem frage_stmk_ehrenzeichen_bedingt :
    widerruf beispielSiebenMonateBedingt = .nein := rfl

end AustrianLawLean.Fragen.EhrungenStmk
