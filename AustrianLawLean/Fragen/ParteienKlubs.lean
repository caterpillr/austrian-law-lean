import AustrianLawLean.NOePartFinG.Foerderung
import AustrianLawLean.StmkLKlubFinVG.Zuwendung

/-!
# Fragen: Parteienförderung in Niederösterreich und Klubfinanzierung in der Steiermark

Beispielfragen an die Module `NOePartFinG.Foerderung` und `StmkLKlubFinVG.Zuwendung`. Die Antworten gelten
im Modell (Fassung am 30. Dezember 2026; Beträge zum 1. Juli 2012 in Niederösterreich, Fassung 2026 in der
Steiermark, ohne Valorisierung und ohne Wertsicherung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienKlubs

open AustrianLawLean.NOePartFinG AustrianLawLean.StmkLKlubFinVG

/-- **Frage:** Eine Partei hat bei der letzten Landtagswahl in Niederösterreich 3.000 von 100.000 gültigen
Stimmen erreicht, war in 15 Wahlkreisen mit einem gültigen Wahlvorschlag angetreten und hat einen Prüfbericht
vorgelegt. Bekommt sie Förderung nach § 4 des NÖ Parteienfinanzierungsgesetzes 2012?
    **Antwort:** Ja. Die Partei ist wahlwerbend (mehr als zwei Prozent, 15 Wahlkreise, § 2 Z 2). Sie bekommt
    5,43 Euro je Stimme, also 16.290 Euro (§ 4 Abs 2). Dieser Betrag ist der Stand von 2012, ohne Valorisierung nach § 6.
-/
theorem frage_noe_wahlwerbend :
    wahlwerbendeFoerderung ⟨3000, 100000, 15⟩ true = .betrag 1629000 := by
  decide

/-- **Frage:** Bei der Landtagswahl in Niederösterreich hat eine andere Partei genau zwei Prozent der gültigen Stimmen erreicht (2.000 von 100.000), in 15
Wahlkreisen kandidiert und einen Prüfbericht vorgelegt. Gilt sie als wahlwerbend und bekommt sie Förderung?
    **Antwort:** Nein. Das Gesetz verlangt „mehr als 2 %“ (§ 2 Z 2); bei genau zwei Prozent reicht es nicht,
    und ein Anspruch nach § 4 entsteht nicht.
-/
theorem frage_noe_genau_zwei_prozent :
    wahlwerbendGilt ⟨2000, 100000, 15⟩ = .nein ∧
    wahlwerbendeFoerderung ⟨2000, 100000, 15⟩ true = .keinAnspruch := by
  decide

/-- **Frage:** Ein Landtagsklub in der Steiermark hat zwei von zehn Sitzen. Bei der letzten Landtagswahl gab es
100.000 Wahlberechtigte. Bekommt der Klub 38.000 Euro im Jahr?
    **Antwort:** Ja. Das Gesetz rechnet den Gesamtbetrag mit 1,90 Euro je Wahlberechtigtem, also 190.000 Euro, und
    der Klub erhält zwei Zehntel davon (§ 3 Abs 1 und 2). Dieser Satz gilt seit 2026; die Wertsicherung ist nicht eingerechnet.
-/
theorem frage_stmk_zwei_von_zehn :
    StmkLKlubFinVG.jahresbetragCent 2026 100000 = some 19000000 ∧ klubAnteil 19000000 2 10 = .cent 3800000 := by
  decide

/-- **Frage:** Ein Landtagsklub in der Steiermark hat einen von drei Sitzen, der Gesamtbetrag ist 10.000 Euro. Bekommt der Klub
3.300 Euro, wenn auf volle Hundert Euro gerundet wird?
    **Antwort:** Ja. Sein Anteil ist 3.333,33 Euro, auf volle Hundert Euro gerundet also 3.300 Euro (§ 3 Abs 2
    Satz 3, Lesart „nächste Stufe“). Bei genau 50 Euro über oder unter einer Hunderterstufe wäre die Antwort offen.
-/
theorem frage_stmk_rundung :
    klubAnteil 1000000 1 3 = .cent 330000 := by
  decide

end AustrianLawLean.Fragen.ParteienKlubs
