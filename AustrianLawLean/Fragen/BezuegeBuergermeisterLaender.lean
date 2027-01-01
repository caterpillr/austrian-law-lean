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
    **Antwort:** Ja, höchstens sechs Monate lang 75 v.H. Ihres Bezugs samt anteiliger Sonderzahlungen, wenn Sie den Antrag rechtzeitig stellen und keine
    Erwerbstätigkeit fortsetzen können. Nach dem Landesverwaltungsgericht verfällt der Anspruch drei Monate nach Ende der Funktion. Andere Einkünfte oder
    Bezüge werden abgezogen oder beenden den Anspruch. (§§ 6 und 17 Abs 3 NÖ Landes- und Gemeindebezügegesetz 1997) -/
theorem frage_noe_fortzahlung :
    AustrianLawLean.NOeLGBezG.Bezug.fortzahlungMonateStichtag 2027 8 = some 6 ∧
      AustrianLawLean.NOeLGBezG.Bezug.fortzahlung 100000 0 .ja .ja .ja .ja = .cent 75000 ∧
      AustrianLawLean.NOeLGBezG.Bezug.fortzahlung 100000 0 .ja .ja .nein .ja = .nichtAnwendbar ∧
      AustrianLawLean.NOeLGBezG.Bezug.noeLbg_antragFristNachLvwg ⟨2027, 3, 31⟩ ⟨2027, 7, 1⟩ = .nein := by
  decide +kernel

/-- **Frage (NÖ):** Sie sind 1980 geboren und erstmals nach Juni 1998 Bürgermeister in Niederösterreich. Zahlen Sie 10,59 v.H. Ihres
    Bezugs als Pensionsbeitrag?
    **Antwort:** Ja, vom Bezug samt Sonderzahlung, aber nur bis zur Höchstbeitragsgrundlage der Sozialversicherung. In einem
    pensionsversicherungsfreien Dienstverhältnis zahlen Sie diesen Beitrag nicht. (§§ 10 und 22 Abs 1 NÖ Landes- und
    Gemeindebezügegesetz 1997) -/
theorem frage_noe_beitrag_1980 :
    AustrianLawLean.NOeLGBezG.Pension.pensionsBeitrag 2027 100000 1980 .keiner .nein = some (.cent 10590) ∧
      AustrianLawLean.NOeLGBezG.Pension.pensionsBeitrag 2027 100000 1980 .keiner .ja = some .nichtAnwendbar := by
  decide

/-- **Frage (OÖ, Bürgermeister nach § 1):** Waren Sie neun Jahre und sechs Monate Bürgermeister, erfüllen Sie dann die
    Funktionsdauer von zehn Jahren für die laufende Entschädigung?
    **Antwort:** Ja, wenn Sie unter § 1 fallen: Ein Bruchteil von mindestens sechs Monaten zählt als volles Jahr, Zeiten einer einmaligen Entschädigung
    nur nach Rückzahlung. Stellen Sie den Antrag binnen sechs Monaten nach dem Anfall, sonst gebührt das Geld erst ab dem folgenden Monatsersten.
    Rückstände verjähren drei Jahre nach ihrer Entstehung. (§§ 13, 15 Abs 2 und 19 Oö. Bürgermeisterbezügegesetz 1992) -/
theorem frage_ooe_funktionsdauer :
    AustrianLawLean.OoeBMBezG.Bezug.funktionsdauerReicht 114 = .ja ∧ AustrianLawLean.OoeBMBezG.Bezug.funktionsdauerReicht 113 = .nein ∧
    AustrianLawLean.OoeBMBezG.Pension.ooeBmbezg_entschaedigungAb ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = some ⟨2027, 8, 1⟩ ∧
    AustrianLawLean.OoeBMBezG.Pension.ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2030, 3, 5⟩ .nein = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.BezuegeBuergermeisterLaender
