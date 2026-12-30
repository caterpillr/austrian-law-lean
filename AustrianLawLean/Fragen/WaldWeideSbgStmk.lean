import AustrianLawLean.StmkEinfG.Ablosung
import AustrianLawLean.Einforstung.Gemeinsam

/-!
# Fragen: Wald- und Weidenutzungsrechte in der Steiermark

Beispielfragen zum Modul `StmkEinfG/Ablosung.lean` (Steiermärkisches Einforstungs-Landesgesetz 1983). Das Salzburger Gesetz
(10000517) ist mit Ablauf des 31. Dezember 2026 aufgehoben (LGBl Nr 144/2026) und nicht Teil dieses Pakets. Die Antworten gelten nur für die modellierten Sätze (siehe Dateikopf der Module)
und für die Fassungen ab den dort genannten Tagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeideSbgStmk

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StmkEinfG.Ablosung (preisAntragStmk gegenleistungKapitalOhneEntwertungStmk dachholzVorausbezug)

/-! ## Steiermark -/

/-- **Frage:** Sie sind Berechtigter in der Steiermark. Der Preis Ihres Holzbezugs wurde vor vier Jahren festgesetzt, die Wertänderung seither
beträgt 10 Prozent. Dürfen Sie einen Antrag auf Änderung stellen?
    **Antwort:** Nein. Nach § 16 Satz 3 des Steiermärkischen Einforstungs-Landesgesetzes 1983 kann ein solcher Antrag, wenn die
    Wertänderung nicht mehr als 15 Prozent beträgt, nur nach zehn Jahren gestellt werden. Hier sind es vier Jahre. -/
theorem frage_stmk_preis :
    preisAntragStmk ⟨2024, 1, 1⟩ 100 48 = some .nein := by decide

/-- **Frage:** In der Steiermark sind in den Urkunden fünf Kreuzer im Jahr als Gegenleistung festgelegt. Ergibt das bei vier Prozent ein
Kapital von 250 Cent?
    **Antwort:** Das ist offen. Ein Kreuzer gilt als zwei Cent, ohne weiteres ergäben sich 250 Cent; bei der Ablösung ist aber die
    Geldentwertung seit 1914 zu berücksichtigen, und wie, sagt das Gesetz dort nicht (§§ 22 Abs 2 und 37 Steiermärkisches
    Einforstungs-Landesgesetz 1983). -/
theorem frage_stmk_gegenleistung :
    gegenleistungKapitalOhneEntwertungStmk ⟨2024, 1, 1⟩ 5 40 = some 250 := by decide

/-- **Frage:** Ihr Haus in der Steiermark hat ein feuersicheres Dach. Sie möchten 25 Jahre Dachholz im Voraus. Ist das möglich?
    **Antwort:** Nein, nicht nach § 11 Abs 1 Satz 1 des Steiermärkischen Einforstungs-Landesgesetzes 1983: die Agrarbehörde kann einen
    Vorausbezug an Dachholz nur bis zu 20 Jahren bewilligen. Ein Vorausbezug nach der Urkunde (§ 11 Abs 2) ist davon zu unterscheiden. -/
theorem frage_stmk_dachholz :
    dachholzVorausbezug ⟨2024, 1, 1⟩ .ja 300 = some .nein := by decide

end AustrianLawLean.Fragen.WaldWeideSbgStmk
