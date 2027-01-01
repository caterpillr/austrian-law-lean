import AustrianLawLean.NOeGBezG.Pension

/-!
# Fragen: Bezüge der Bürgermeister in niederösterreichischen Gemeinden (Altfälle nach dem NÖ Gemeinde-Bezügegesetz)

Beispielfragen an die Module `NOeGBezG.Amtsbezug` und `NOeGBezG.Pension` (NÖ Gemeinde-Bezügegesetz, Gesetzesnummer 20000131).
Das Gesetz gilt nur für Bürgermeister, die vor dem 1. Juli 1998 im Amt waren (§ 22, § 25 Abs 1); für spätere Zeiträume und
für später erstmals betraute Bürgermeister gilt das NÖ Landes- und Gemeindebezügegesetz 1997. Beträge in Cent, Zeiten in
Monaten, Alter in Lebensmonaten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeGBezG

open AustrianLawLean.NOeGBezG.Amtsbezug AustrianLawLean.NOeGBezG.Pension Grundlagen.Wertung

/-- **Frage:** Sie waren vor dem 1. Juli 1998 Bürgermeister einer Gemeinde in Niederösterreich mit 1.200 Einwohnern. Durfte der
    Gemeinderat Ihren Amtsbezug mit 40 v.H. des Bezugsgehaltes festsetzen, oder mit 55 v.H.?
    **Antwort:** Ja für 40 v.H., nein für 55 v.H. In Gemeinden bis 2.500 Einwohner reicht die Spanne von 35 bis 50 v.H.
    (§ 4 Abs 2 NÖ Gemeinde-Bezügegesetz). Innerhalb dieser Spanne entscheidet der Gemeinderat nach seinem Ermessen (§ 4 Abs 3). -/
theorem frage_noe_gbezg_festsetzung :
    festsetzbar 1200 40 = .ja ∧ festsetzbar 1200 55 = .nein := by
  decide

/-- **Frage:** Sie waren in Niederösterreich bis zum 30. Juni 1998 zehn Jahre Bürgermeister und scheiden mit 62 Jahren aus dem
    Amt. Haben Sie Anspruch auf eine Bürgermeisterpension nach diesem Gesetz?
    **Antwort:** Ja. Zehn Amtsjahre bis 30. Juni 1998 sind nach § 22 Abs 1 erfüllt, und mit 62 Jahren ist das 738. Lebensmonat
    überschritten. Die Pension beginnt mit dem Monatsersten nach dem Ausscheiden (§ 12 Abs 1 Z 1). Waren es bis 1998 nur neun Jahre
    und fünf Monate, gibt es keinen Anspruch nach diesem Gesetz. Wer erst nach dem 30. Juni 1998 Bürgermeister wurde, für den gilt
    das NÖ Landes- und Gemeindebezügegesetz 1997 (§ 25 Abs 1 Z 2). -/
theorem frage_noe_gbezg_pension :
    beginn 120 120 744 = .monatNachAusscheiden ∧ beginn 113 113 744 = .keinAnspruch := by
  decide

/-- **Frage:** Ihr Amtsbezug als Bürgermeister in Niederösterreich betrug vor dem 1. Juli 1998 3.000,00 Euro im Monat. Wie hoch
    war die Sonderzahlung für ein Kalendervierteljahr, und wie ist es bei 3.000,01 Euro?
    **Antwort:** Bei 3.000,00 Euro sind es 1.500,00 Euro (50 v.H., § 4 Abs 1). Bei 3.000,01 Euro geht der Betrag nicht ohne Rest
    in Cent auf, und das Gesetz regelt keine Rundung. Die Höhe ist deshalb offen. -/
theorem frage_noe_gbezg_sonderzahlung :
    sonderzahlungQuartal 300000 = .cent 150000 ∧ sonderzahlungQuartal 300001 = .rundungOffen := by
  decide

/-- **Frage:** Sie sind in Niederösterreich vor dem 1. Juli 1998 nach sieben Jahren im Amt ausgeschieden und haben keinen
    Pensionsanspruch. Wie hoch ist die Abfindung?
    **Antwort:** Ja, das Sechsfache Ihres monatlichen Amtsbezuges (§ 11 Abs 1, 7 Jahre). Der aliquote Anteil der Sonderzahlungen,
    der dazukommt, ist im Modell nicht gerechnet; seine Berechnung ist offen. Bei weniger als fünf Jahren gibt es keine Abfindung,
    sondern eine Rückerstattung der Beiträge (§ 11 Abs 2). -/
theorem frage_noe_gbezg_abfindung :
    abfindungsFaktor 84 = some 6 ∧ abfindungsFaktor 48 = none := by
  decide

end AustrianLawLean.Fragen.NOeGBezG
