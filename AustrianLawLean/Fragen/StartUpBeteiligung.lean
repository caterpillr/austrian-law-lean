import AustrianLawLean.EStG.StartUpBeteiligungAllaussagen

/-!
# Fragen: Start-Up-Mitarbeiterbeteiligung (§ 67a EStG 1988)

Beispielfragen an die Module `EStG.StartUpBeteiligung` und `EStG.StartUpBeteiligungAllaussagen`.
Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StartUpBeteiligung

open AustrianLawLean.EStG.StartUpBeteiligung AustrianLawLean.EStG.StartUpBeteiligungAllaussagen in
/-- **Frage:** Mein Arbeitgeber hat 100 Arbeitnehmer im Jahresdurchschnitt und gehört keinem Konzern an, aber das Wirtschaftsjahr war nur acht Monate lang (neu gegründet). Darf
    der Umsatz dann noch bei 30 Millionen Euro liegen?
    **Antwort:** Nein (nach dem Modell). Bei einem Wirtschaftsjahr unter zwölf Monaten wird der Wert aliquotiert (§ 67a Abs 2 Z 2); das Modell rechnet 40 Millionen Euro mal 8/12, also höchstens
    rund 26,67 Millionen Euro (`litb_gdw`). Mit mehr Monaten ist nie weniger erlaubt (`litb_mono_monate`). Wie genau aliquotiert wird, sagt der Text nicht: das ist eine **Lesart** des Modells. -/
theorem frage_umsatz_kurzes_wirtschaftsjahr :
    litb { arbeitnehmerImDurchschnitt := 100, umsatzerloeseCent := 3000000000, wirtschaftsjahrMonate := 8,
           vollInKonzernabschluss := false, konzernanteilKapitalBp := 0, konzernanteilStimmrechteBp := 0 } = false ∧
    litb { arbeitnehmerImDurchschnitt := 100, umsatzerloeseCent := 2666666666, wirtschaftsjahrMonate := 8,
           vollInKonzernabschluss := false, konzernanteilKapitalBp := 0, konzernanteilStimmrechteBp := 0 } = true := by
  decide

open AustrianLawLean.EStG.StartUpBeteiligung AustrianLawLean.EStG.StartUpBeteiligungAllaussagen in
/-- **Frage:** Ich habe Anteile im Jahr 2030 erhalten, das Unternehmen wurde 2020 gegründet. Wie sieht es mit der Zehnjahresfrist aus, wenn die Anteile 2031 gewährt worden wären,
    und wenn das Gründungsjahr nicht klar ist?
    **Antwort:** 2030: Ja, 2031: Nein; ohne feststehendes Gründungsjahr: Offen (nach dem Modell). Die Anteile müssen „innerhalb von zehn Jahren nach Ablauf des Kalenderjahres der Gründung“
    gewährt werden (§ 67a Abs 2 Z 3 EStG); das Modell rechnet die zehn Kalenderjahre nach dem Gründungsjahr (2021 bis 2030). Für jedes Gründungsjahr und jeden Abgabetag ist das so
    beschrieben (`zehnJahresfrist_ja_gdw`, `zehnJahresfrist_nein_gdw`). Eine Abgabe im Gründungsjahr selbst lässt das Modell `offen` (`zehnJahresfrist_offen_gdw`). -/
theorem frage_zehnjahresfrist :
    zehnJahresfrist (some 2020) ⟨2030, 3, 1⟩ = .ja ∧ zehnJahresfrist (some 2020) ⟨2031, 3, 1⟩ = .nein ∧
    zehnJahresfrist none ⟨2030, 3, 1⟩ = .offen := by decide

open AustrianLawLean.EStG.StartUpBeteiligung AustrianLawLean.EStG.StartUpBeteiligungAllaussagen in
/-- **Frage:** Der geldwerte Vorteil beträgt 100 000 Euro (keine Zahlungen nach Abs 2 Z 1). Wie hoch ist die Steuer auf den Teil mit dem festen Satz von 27,5 %, wenn der feste Satz gilt, und kann sie
    je 100 Euro Vorteil jemals mehr als 20,625 Euro betragen?
    **Antwort:** 20 625 Euro; und nein (nach dem Modell). 75 % des Vorteils werden mit 27,5 % erfasst (§ 67a Abs 4 Z 2), das sind 20,625 % des Vorteils; mehr kann es für keinen Vorteil werden
    (`festSteuer_obere_schranke`), bei Vielfachen von 8 Euro wird dieser Wert genau erreicht (`festSteuer_scharf`). Die übrigen 25 % erfasst das Modell nach § 67 Abs 10 (**Lesart**, der Text sagt
    es für den Rest nur mit „soweit“). -/
theorem frage_fester_satz_hoechstens :
    festSteuerCent 10000000 = 2062500 ∧ 160 * festSteuerCent 10000000 ≤ 33 * 10000000 := by decide

end AustrianLawLean.Fragen.StartUpBeteiligung
