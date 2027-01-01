import AustrianLawLean.NOeLGBezG.Bezug
import AustrianLawLean.NOeLGBezG.Pension
import AustrianLawLean.OoeBMBezG.Bezug
import AustrianLawLean.OoeBMBezG.Pension

/-!
# Fragen: Bezüge der Bürgermeister in Niederösterreich und Oberösterreich

Beispielfragen an die Module `NOeLGBezG.Bezug`, `NOeLGBezG.Pension`, `OoeBMBezG.Bezug` und `OoeBMBezG.Pension`
(NÖ Landes- und Gemeindebezügegesetz 1997, Gesetzesnummer 20000052; Oö. Bürgermeisterbezügegesetz 1992, Gesetzesnummer 10000344).
Beträge sind Eingaben (Ausgangsbetrag bzw. Gehalt); die Fragen fragen nach Prozentsätzen, Fristen und Zeitpunkten.
Das Burgenländische Bürgermeister-Pensionsgesetz 1979 ist nicht in diesem Paket.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BezuegeBuergermeisterLaender

/-- **Frage (NÖ):** Sie sind Bürgermeister einer niederösterreichischen Gemeinde mit 1.000 Einwohnern. Beträgt Ihr Bezug
    36 v.H. des Ausgangsbetrags, und bekommen Sie in einer Gemeinde mit 1.001 Einwohnern 42 v.H.?
    **Antwort:** Ja. Bis 1.000 Einwohner sind es 36 v.H., von 1.001 bis 2.500 Einwohner 42 v.H. (§ 15 Abs 1 NÖ LBG 1997;
    die Einwohnerzahl ist die des 30. November, § 15 Abs 2). -/
theorem frage_noe_bezug_stufe :
    AustrianLawLean.NOeLGBezG.Bezug.bezugProzent 1000 = 36 ∧ AustrianLawLean.NOeLGBezG.Bezug.bezugProzent 1001 = 42 := by
  decide

/-- **Frage (NÖ):** Sind Sie als Bürgermeister länger als zwei Monate verhindert, wird Ihr Bezug dann auf 80 v.H. gekürzt?
    **Antwort:** Ja, auf 80 v.H. des Bezuges (§ 19 Abs 4 NÖ LBG 1997). Ob die Verhinderung länger als zwei Monate dauert,
    wird nach dem Gesetz nicht näher gezählt; dieser Umstand ist hier vorausgesetzt. -/
theorem frage_noe_verhinderung :
    AustrianLawLean.NOeLGBezG.Bezug.nachVerhinderung 100000 .ja = .cent 80000 := by
  decide

/-- **Frage (NÖ):** Ist die Bezugsfortzahlung nach acht vollen Jahren als Bürgermeister auf sechs Monate begrenzt?
    **Antwort:** Ja. Die Fortzahlung dauert drei Monate und je volles Jahr der Funktion einen Monat mehr, höchstens sechs Monate
    (§ 17 Abs 3 NÖ LBG 1997). Eine Fortzahlung setzt einen rechtzeitigen Antrag voraus (LVwG NÖ 2021, Verfallsfrist). Ob die Fortzahlung nach § 6 überhaupt zusteht (kein Anspruch auf Erwerbstätigkeit), ist hier vorausgesetzt. -/
theorem frage_noe_fortzahlung :
    AustrianLawLean.NOeLGBezG.Bezug.fortzahlungMonate 8 = 6 ∧ AustrianLawLean.NOeLGBezG.Bezug.fortzahlungMonate 2 = 5 := by
  decide

/-- **Frage (NÖ):** Sind Sie 1980 geboren: Beträgt Ihr Pensionsversicherungsbeitrag als Bürgermeister 10,59 v.H. des Bezuges
    einschließlich der Sonderzahlung?
    **Antwort:** Ja (§ 10 Abs 1a NÖ LBG 1997), sofern Sie nicht in einem pensionsversicherungsfreien Dienstverhältnis stehen (§ 10 Abs 2). Für Geburtsjahrgänge ab 1985 sind es 10,35 v.H. (§ 10 Abs 1a). -/
theorem frage_noe_beitrag_1980 :
    AustrianLawLean.NOeLGBezG.Pension.beitragSatz 1980 = 1059 ∧ AustrianLawLean.NOeLGBezG.Pension.beitragSatz 1985 = 1035 := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Sie sind Bürgermeister einer oberösterreichischen Gemeinde mit 2.000 Einwohnern. Beträgt Ihr Amtsbezug
    35 v.H. des Gehaltes eines Gemeindebeamten der Dienstklasse VII, Gehaltsstufe 7, und bei 2.001 Einwohnern 45 v.H.?
    **Antwort:** Ja, wenn Sie unter § 1 fallen (§ 2 Abs 2 Oö. Bürgermeisterbezügegesetz 1992). Das Gehalt ist der Bezugspunkt und nicht im Gesetz
    beziffert; der Betrag ist der jeweils geltende. -/
theorem frage_ooe_amtsbezug :
    AustrianLawLean.OoeBMBezG.Bezug.amtsbezugProzent 2000 = 35 ∧ AustrianLawLean.OoeBMBezG.Bezug.amtsbezugProzent 2001 = 45 := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Waren Sie neun Jahre und sechs Monate Bürgermeister, erfüllen Sie dann die Funktionsdauer von zehn Jahren
    für die laufende Entschädigung?
    **Antwort:** Ja, wenn Sie unter § 1 fallen. Ein Bruchteil von mindestens sechs Monaten zählt als volles Jahr (§ 13 Abs 3). Ein Anspruch besteht nur,
    wenn Sie ihn beantragen (§ 13 Abs 1); mit neun Jahren und fünf Monaten reicht die Funktionsdauer nicht. -/
theorem frage_ooe_funktionsdauer :
    AustrianLawLean.OoeBMBezG.Bezug.funktionsdauerReicht 114 = .ja ∧ AustrianLawLean.OoeBMBezG.Bezug.funktionsdauerReicht 113 = .nein := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Vollenden Sie Ihr 60. Lebensjahr im November 2005: Ist dann das Pensionsalter der Lebensmonat 732, also
    61 Jahre?
    **Antwort:** Ja, wenn Sie unter § 1 fallen (§ 15 Abs 4 Oö. Bürgermeisterbezügegesetz 1992). Vollenden Sie das 60. Lebensjahr im September 2004 oder
    früher, gilt 722; nach Dezember 2012 gilt das 65. Lebensjahr (780 Lebensmonate, § 15 Abs 1). -/
theorem frage_ooe_pensionsalter :
    AustrianLawLean.OoeBMBezG.Pension.lebensmonat 2005 11 = 732 ∧ AustrianLawLean.OoeBMBezG.Pension.lebensmonat 2004 9 = 722 := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Gehen Sie 28 Monate vor Ihrem 65. Geburtstag in den Ruhestand: Ist Ihr Ruhebezug dann um 9,80 v.H. gekürzt?
    **Antwort:** Ja, wenn Sie unter § 1 fallen, nach § 15 Abs 5 (Wortlaut): je Monat 0,35 v.H., hier 28 Monate, also 9,80 v.H. Ab 29 Monaten sind es höchstens
    10 v.H. Ob der Monat des Antritts mitzählt, sagt das Gesetz nicht ausdrücklich, und ob die Tabelle des § 15 Abs 4 an die Stelle des 65. Geburtstags tritt, ist offen. -/
theorem frage_ooe_kuerzung :
    AustrianLawLean.OoeBMBezG.Pension.kuerzungHundertstel 28 = 980 ∧ AustrianLawLean.OoeBMBezG.Pension.kuerzungHundertstel 29 = 1000 := by
  decide

end AustrianLawLean.Fragen.BezuegeBuergermeisterLaender
