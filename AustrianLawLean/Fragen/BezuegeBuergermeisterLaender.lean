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
    die Einwohnerzahl ist die des 30. November, § 15 Abs 2). Vorausgesetzt ist, dass keine Erklärung zur freiwilligen
    Pensionsvorsorge abgegeben wurde (§ 22 Abs 2 mit § 13 Abs 2; sonst zehn Elftel). -/
theorem frage_noe_bezug_stufe :
    AustrianLawLean.NOeLGBezG.Bezug.bezugProzent 1000 = 36 ∧ AustrianLawLean.NOeLGBezG.Bezug.bezugProzent 1001 = 42 := by
  decide

/-- **Frage (NÖ):** Sie sind Bürgermeister in Niederösterreich und seit mehr als zwei Monaten verhindert, ohne in Karenz zu sein.
    Wird Ihr Bezug gekürzt?
    **Antwort:** Ja, auf 80 v.H. In einer Karenzzeit zur Kinderbetreuung sind es 50 v.H. oder weniger. (§ 19 Abs 4 und 4b
    NÖ Landes- und Gemeindebezügegesetz 1997) -/
theorem frage_noe_verhinderung :
    AustrianLawLean.NOeLGBezG.Bezug.nachVerhinderung 2027 100000 false .ja = some (.cent 80000) ∧
      AustrianLawLean.NOeLGBezG.Bezug.karenzBezugCent 2027 100000 none = some (.cent 50000) := by
  decide

/-- **Frage (NÖ):** Sie hören in Niederösterreich nach acht vollen, zusammenhängenden Jahren als Bürgermeister auf. Bekommen Sie
    höchstens sechs Monate lang weiter Geld?
    **Antwort:** Ja, höchstens sechs Monate lang 75 v.H. Ihres Bezugs samt anteiliger Sonderzahlungen. Das gibt es nur auf
    rechtzeitigen Antrag und wenn Sie keinen Anspruch haben, eine Erwerbstätigkeit fortzusetzen. Andere Einkünfte oder
    Bezüge werden abgezogen oder beenden den Anspruch. (§§ 6 und 17 Abs 3 NÖ Landes- und Gemeindebezügegesetz 1997) -/
theorem frage_noe_fortzahlung :
    AustrianLawLean.NOeLGBezG.Bezug.fortzahlungMonateStichtag 2027 8 = some 6 ∧
      AustrianLawLean.NOeLGBezG.Bezug.fortzahlung 100000 0 .ja .ja .ja .ja = .cent 75000 ∧
      AustrianLawLean.NOeLGBezG.Bezug.fortzahlung 100000 0 .ja .ja .nein .ja = .nichtAnwendbar := by
  decide

/-- **Frage (NÖ):** Sie sind 1980 geboren und erstmals nach Juni 1998 Bürgermeister in Niederösterreich. Zahlen Sie 10,59 v.H. Ihres
    Bezugs als Pensionsbeitrag?
    **Antwort:** Ja, vom Bezug samt Sonderzahlung, aber nur bis zur Höchstbeitragsgrundlage der Sozialversicherung. In einem
    pensionsversicherungsfreien Dienstverhältnis zahlen Sie diesen Beitrag nicht. (§§ 10 und 22 Abs 1 NÖ Landes- und
    Gemeindebezügegesetz 1997) -/
theorem frage_noe_beitrag_1980 :
    AustrianLawLean.NOeLGBezG.Pension.pensionsBeitrag 2027 100000 1980 .keiner .nein = some (.cent 10590) ∧
      AustrianLawLean.NOeLGBezG.Pension.pensionsBeitrag 2027 100000 1980 .keiner .ja = some .nichtAnwendbar := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Sie sind Bürgermeister einer oberösterreichischen Gemeinde mit 2.000 Einwohnern. Beträgt Ihr Amtsbezug
    35 v.H. des Gehaltes eines Gemeindebeamten der Dienstklasse VII, Gehaltsstufe 7, und bei 2.001 Einwohnern 45 v.H.?
    **Antwort:** Ja, wenn Sie unter § 1 fallen (§ 2 Abs 2 Oö. Bürgermeisterbezügegesetz 1992). Das Gehalt ist der Bezugspunkt und nicht im Gesetz
    beziffert; der Betrag ist der jeweils geltende. -/
theorem frage_ooe_amtsbezug :
    AustrianLawLean.OoeBMBezG.Bezug.amtsbezugProzent 2000 = 35 ∧ AustrianLawLean.OoeBMBezG.Bezug.amtsbezugProzent 2001 = 45 := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Waren Sie neun Jahre und sechs Monate Bürgermeister, erfüllen Sie dann die
    Funktionsdauer von zehn Jahren für die laufende Entschädigung?
    **Antwort:** Ja, wenn Sie unter § 1 fallen: Ein Bruchteil von mindestens sechs Monaten zählt als volles Jahr. Zeiten, für
    die Sie schon eine einmalige Entschädigung bekommen haben, zählen aber nur, wenn Sie diese zurückzahlen. Das Geld gibt
    es nur auf Antrag. (§ 13 Oö. Bürgermeisterbezügegesetz 1992) -/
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

/-- **Frage (OÖ, Bürgermeister nach § 1):** Sie wurden in Oberösterreich bis 1952 geboren und haben Ihren Ruhebezug so früh
    genommen, dass bis zum Monatsersten nach Ihrem 65. Geburtstag noch 28 Monate fehlten. Wird er um 9,80 v.H. gekürzt?
    **Antwort:** Ja, wenn Sie unter § 1 fallen: je Monat 0,35 v.H., ab 29 Monaten 10 v.H. Wer wegen Unfähigkeit ausgeschieden
    ist, für den gilt eine eigene Kürzung. (§ 15 Abs 3 bis 5 Oö. Bürgermeisterbezügegesetz 1992) -/
theorem frage_ooe_kuerzung :
    AustrianLawLean.OoeBMBezG.Pension.kuerzungHundertstel 28 = 980 ∧ AustrianLawLean.OoeBMBezG.Pension.kuerzungHundertstel 29 = 1000 := by
  decide

end AustrianLawLean.Fragen.BezuegeBuergermeisterLaender
