import AustrianLawLean.NOePartFinG.Foerderung
import AustrianLawLean.StmkLKlubFinVG.Zuwendung

/-!
# Fragen: Parteienförderung in Niederösterreich und Klubfinanzierung in der Steiermark

Beispielfragen an die Module `NOePartFinG.Foerderung` und `StmkLKlubFinVG.Zuwendung`. Die Antworten gelten
im Modell (Fassung am 30. Dezember 2026; Beträge zum 1. Juli 2012 in Niederösterreich, Ausgangsbetrag 2013 in der
Steiermark, ohne Valorisierung und ohne Wertsicherung). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienKlubs

open AustrianLawLean.NOePartFinG AustrianLawLean.StmkLKlubFinVG

/-- **Frage:** Eine nicht im Landtag vertretene Partei hat bei der letzten Landtagswahl in Niederösterreich 3.000
von 100.000 gültigen Stimmen erreicht, war in 15 Wahlkreisen mit einem gültigen Wahlvorschlag angetreten und hat
einen Prüfbericht vorgelegt, der die Verwendung ausschließlich für die Wahlwerbung bestätigt. Bekommt sie
Förderung nach § 4 des NÖ Parteienfinanzierungsgesetzes 2012?
    **Antwort:** Ja, wenn der Antrag samt Prüfbericht innerhalb von sechs Monaten nach der Wahl gestellt ist. Die
    Partei ist wahlwerbend (mehr als zwei Prozent, 15 Wahlkreise, § 2 Z 2). Der Grundbetrag von 2012 ergibt
    5,43 Euro je Stimme, also 16.290 Euro (§ 4 Abs 2); der geltende Betrag ist nach § 6 angepasst. Wäre die Partei
    im Landtag vertreten, bekäme sie nach der authentischen Interpretation nichts nach § 4.
-/
theorem frage_noe_wahlwerbend :
    wahlwerbendeFoerderung ⟨3000, 100000, 15, false⟩ true true = .grundbetrag2012 1629000 ∧
    wahlwerbendeFoerderung ⟨3000, 100000, 15, true⟩ true true = .keinAnspruch := by
  decide

/-- **Frage:** Bei der Landtagswahl in Niederösterreich hat eine andere, nicht im Landtag vertretene Partei genau zwei Prozent der gültigen Stimmen erreicht (2.000 von 100.000), in 15
Wahlkreisen kandidiert und einen Prüfbericht vorgelegt. Gilt sie als wahlwerbend und bekommt sie Förderung?
    **Antwort:** Nein. Das Gesetz verlangt „mehr als 2 %“ (§ 2 Z 2); bei genau zwei Prozent reicht es nicht,
    und ein Anspruch nach § 4 entsteht nicht.
-/
theorem frage_noe_genau_zwei_prozent :
    wahlwerbendGilt ⟨2000, 100000, 15, false⟩ = .nein ∧
    wahlwerbendeFoerderung ⟨2000, 100000, 15, false⟩ true true = .keinAnspruch := by
  decide

/-- **Frage:** Ein Landtagsklub in der Steiermark hat zwei von zehn Sitzen. Bei der letzten Landtagswahl gab es
100.000 Wahlberechtigte. Bekommt der Klub 38.000 Euro für das Jahr 2013, wenn er rechtzeitig beantragt hat?
    **Antwort:** Ja. Der Ausgangsbetrag ist 1,90 Euro je Wahlberechtigtem, also 190.000 Euro, und der Klub erhält
    zwei Zehntel davon (§ 3 Abs 1 und 2). Ohne rechtzeitigen Antrag besteht kein Anspruch (§ 2 Abs 1: bis
    31. Dezember für das Folgejahr, im Jahr einer Landtagswahl binnen drei Monaten ab dem Wahltag). Seit 2014 ist
    der Betrag nach § 3 Abs 3 indexiert; den Betrag für 2026 rechnet das Modell nicht.
-/
theorem frage_stmk_zwei_von_zehn :
    StmkLKlubFinVG.jahresbetragCent 2013 100000 = some 19000000 ∧ klubAnteil 19000000 2 10 = .cent 3800000 ∧
    StmkLKlubFinVG.jahresbetragCent 2026 100000 = none := by
  decide

/-- **Frage:** Ein Landtagsklub in der Steiermark hat einen von drei Sitzen. Angenommen, der Jahresbetrag für die
Klubs wäre 10.000 Euro (ein Rechenbeispiel; das Gesetz ergibt diesen Betrag nicht zwingend). Bekommt der Klub
3.300 Euro, wenn auf volle Hundert Euro gerundet wird?
    **Antwort:** Ja. Sein Anteil ist 3.333,33 Euro, auf volle Hundert Euro gerundet also 3.300 Euro (§ 3 Abs 2
    Satz 3, Lesart „nächste Stufe“). Bei genau 50 Euro über oder unter einer Hunderterstufe wäre die Antwort offen.
-/
theorem frage_stmk_rundung :
    klubAnteil 1000000 1 3 = .cent 330000 := by
  decide

end AustrianLawLean.Fragen.ParteienKlubs
