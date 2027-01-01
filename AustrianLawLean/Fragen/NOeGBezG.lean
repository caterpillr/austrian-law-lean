import AustrianLawLean.NOeGBezG.Pension

/-!
# Fragen: Bezüge der Bürgermeisterinnen und Bürgermeister in niederösterreichischen Gemeinden

Beispielfragen an die Module `NOeGBezG.Amtsbezug` und `NOeGBezG.Pension` (NÖ Gemeinde-Bezügegesetz, Gesetzesnummer 20000131,
Fassung in Kraft am 1. Jänner 2027). Beträge in Cent, Zeiten in Monaten, Alter in Lebensmonaten. Die Antworten gelten im Modell,
nicht für Sachverhalte vor der Fassung 2015 und nicht für die Übergangsrechte der §§ 21 bis 29.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeGBezG

open AustrianLawLean.NOeGBezG.Amtsbezug AustrianLawLean.NOeGBezG.Pension Grundlagen.Wertung

/-- **Frage:** Sie sind Bürgermeister einer Gemeinde in Niederösterreich mit 1.200 Einwohnern. Darf der Gemeinderat Ihren Amtsbezug mit 40 v.H. des
    Bezugsgehaltes festsetzen, oder mit 55 v.H.?
    **Antwort:** Ja für 40 v.H., nein für 55 v.H. In Gemeinden bis 2.500 Einwohner reicht die Spanne von 35 bis 50 v.H.
    (§ 4 Abs 2 NÖ Gemeinde-Bezügegesetz). Innerhalb dieser Spanne entscheidet der Gemeinderat nach seinem Ermessen (§ 4 Abs 3). -/
theorem frage_noe_gbezg_festsetzung :
    festsetzbar 1200 40 = .ja ∧ festsetzbar 1200 55 = .nein := by
  decide

/-- **Frage:** Sie haben in Niederösterreich neun Jahre und sechs Monate als Bürgermeister gedient und scheiden mit 62 Jahren aus dem Amt. Haben Sie
    Anspruch auf eine Bürgermeisterpension?
    **Antwort:** Ja. Neun Jahre und sechs Monate zählen als zehn Jahre (§ 12 Abs 1 Schlussteil), und mit 62 Jahren ist das
    738. Lebensmonat überschritten. Die Pension beginnt mit dem Monatsersten nach dem Ausscheiden (§ 12 Abs 1 Z 1). Mit neun Jahren
    und fünf Monaten gibt es keinen Anspruch, weil das nicht als zehn Jahre zählt. -/
theorem frage_noe_gbezg_pension :
    beginn 114 744 = .monatNachAusscheiden ∧ beginn 113 744 = .keinAnspruch := by
  decide

/-- **Frage:** Ihr Amtsbezug als Bürgermeister in Niederösterreich beträgt 3.000,00 Euro im Monat. Wie hoch ist die Sonderzahlung für ein Kalendervierteljahr, und
    wie ist es bei 3.000,01 Euro?
    **Antwort:** Bei 3.000,00 Euro sind es 1.500,00 Euro (50 v.H., § 4 Abs 1). Bei 3.000,01 Euro geht der Betrag nicht ohne Rest
    in Cent auf, und das Gesetz regelt keine Rundung. Die Höhe ist deshalb offen. -/
theorem frage_noe_gbezg_sonderzahlung :
    sonderzahlungQuartal 300000 = .cent 150000 ∧ sonderzahlungQuartal 300001 = .rundungOffen := by
  decide

/-- **Frage:** Sie scheiden in Niederösterreich nach sieben Jahren im Amt aus und haben keinen Pensionsanspruch. Wie hoch ist die Abfindung?
    **Antwort:** Ja, das Sechsfache Ihres monatlichen Amtsbezuges (§ 11 Abs 1, 7 Jahre). Der aliquote Anteil der Sonderzahlungen,
    der dazukommt, ist im Modell nicht gerechnet; seine Berechnung ist offen. Bei weniger als fünf Jahren gibt es keine Abfindung,
    sondern eine Rückerstattung der Beiträge (§ 11 Abs 2). -/
theorem frage_noe_gbezg_abfindung :
    abfindungsFaktor 84 = some 6 ∧ abfindungsFaktor 48 = none := by
  decide

end AustrianLawLean.Fragen.NOeGBezG
