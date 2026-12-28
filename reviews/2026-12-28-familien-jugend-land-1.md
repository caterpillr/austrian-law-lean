# Review: Familien, Kinderbetreuung, Gewaltschutz der Länder (K-FFG, StKBFG 2019, StGschEG, WTBG Wien)
Checked against the RIS texts of 28.12.2026. Not checked: any Verordnung (K-FFG § 6 Abs 4, WTBG § 5), StKBBG, case law, a Lean build. Class 1 wrong result, 2 wrong/overstated claim, 3 wording.

## K-FFG (KFFG/Familienzuschuss.lean)
- K1 [2] l.54: Befund cites `grenze_1143_50_offen`; no such theorem exists. Fix: add it (exact 1143,50 rounds to 1144, `betragZu` = none) or drop the citation and state the reading.
- K2 [2] l.55-57: "die wörtliche Summe 2,6 würde den Zuschuss halbieren" is false and unproven: a larger factor LOWERS per-capita income, so the amount rises or stays. `alleinerzieher_nicht_summe` only shows 210. Fix: "ergäbe ein niedrigeres Pro-Kopf-Einkommen und damit eher einen höheren Zuschuss", with an example.
- K3 [1, reading] `alterZahlbar` l.141-143: § 8 Abs 6 pays in the month in which the child completes the 10th year. A child born on the 1st (if completion is at the start of the birthday) has 120 months at that month's start, so the model refuses that month. Fix: take "completes in this month" as input, or name the reading; also note that § 5 Abs 1 lit a vs § 8 Abs 6 differ within the month.
- K4 [2] Fragen l.20-25: "Bekommt … Ja, 60 Euro". § 2 Abs 1 says "können … gewährt werden", § 5 Abs 1 "darf … nur gewährt werden, wenn": necessary conditions, no stated entitlement. Also whether the amount is per family or per child is not said (unnamed reading). Fix: "Ja, er kann gewährt werden; Höhe laut Gesetzestext 60 Euro", name both points.
- K5 [3] l.202: 360000 cents is 3 600 Euro a year, the docstring says 3 000.
- K6 [3] "Nicht modelliert" omits § 9 (Meldung binnen vier Wochen), § 8 Abs 4 (Frist mindestens zwei Wochen), § 9a Abs 2, § 3 Abs 3. `monatsbetrag` accepts `kinder = 0`. The § 7 Abs 2 cross-reference note is correct.

## StKBFG 2019 (StKBFG/Betreuung.lean)
- S1 [1] `rueckzahlung` l.209-213: `rueckzahlung 4 3 false = .offen`, but § 13 Abs 3 "weniger als zehn Jahre aufrechterhalten … aliquot … zurückzuzahlen" decides it; Stilllegung > 2 is only open when 10 operating years are reached. Likewise `rueckzahlung 12 0 true = .offen` although nothing is repayable. Fix: test `10 ≤ betriebsJahre` / `< 10` first; offen only where the text is silent.
- S2 [1] `pflichtjahrSummeAm` l.226-228: returns 150,54 x months as the sum on a 2026 date, but § 8 Abs 4 makes it "wertgesichert" with yearly adjustment. Fix: return none/offen for dated amounts, or name it "Grundbetrag, nicht der Zahlbetrag".
- S3 [2] l.51-52, l.226: 150,54 does not apply "ab 14. September 2026": § 29a Abs 7 changes only "§ 8 Abs. 3" then; § 8 Abs 1 dates from 11.9.2023 (§ 29a Abs 1 Z 1). Fix the text and the Stichtag.
- S4 [2] Fragen l.65-70, `kostenbeitrag`: "Darf … eingehoben werden? Nein". § 8 Abs 1 Z 2 (also § 4 Abs 1 lit e) is a condition of the funding ("unter folgenden Voraussetzungen"), not a ban. Fix: "Nicht ohne die Förderung zu verlieren" / rename `.frei` accordingly.
- S5 [2] Fragen l.52-63: "Nein" for too few children ignores § 4 Abs 1 lit b ("einschließlich allfälliger Ausnahmegenehmigungen") and Abs 4 (exemptions from "-mindestzahlen"). Fix: add "Annahme: keine Ausnahmegenehmigung".
- S6 [2] l.73-75 Befund "nur bei Stilllegung von mehr als zwei Jahren offen": the model is also offen for `vorzeitigVonAussen` (§ 13 Abs 4). l.61 "Ganztag kleiner als für die Gruppe": Krippe is 3 and 3, and no theorem shows the Ganztag five (`erfuelltGanztag` has none).
- S7 [2] `erfuelltGanztag` l.127-129: every non-Krippe needs 5, but § 5 Abs 2 names only "Kindergarten, Hort, Kinderhaus und Alterserweiterte Gruppe"; heilpädagogisch is silent. Fix: take `Gruppe`, return Option.
- S8 [2] "Nicht modelliert" omits § 3 Abs 5 and 6 (Überbrückungshilfe, 5,69 Euro, 100 to 407 h), § 4 Abs 2 to 5 (exclusion, repayment, cuts 10 to 100 %), § 1 Abs 7 (190 Euro). Modultabelle says "§ 3". [3] "§ 6 Abs 1 Z 4" is lit d; „nicht geregelt“, „erlaubt“ are own words in quotation marks.

## StGschEG (StGschEG/Hilfe.lean)
- G1 [2] Fragen l.94-95: "die dritte Verlängerung ist eine Ermessensentscheidung". There are only two extensions; the second (§ 4 Abs 3, third step) is discretionary.
- G2 [2, reading] l.56-57: "längstens zwei Wochen vor Fristablauf" ordinarily means "spätestens"; "frühestens" is hardly supportable. Fix: model as spätestens, or call the other reading remote.
- G3 [3] `tagsatzStopp` does not say from when the 14 days run (the text does not either; say so). `verstaendigungRechtzeitig 4 = false` ignores a possible weekend shift (name it). § 3 Abs 3 (glaubhaft machen) and Abschnitt 3 missing in "Nicht modelliert"; Abs 3-requires-Abs 2 is listed there although modelled. "Männer" should read "erwachsene Männer". „spätestens“ and the capitalised quote: own word in quotation marks.

## WTBG Wien (WTBG/Tagesbetreuung.lean)
- W1 [1] `bewilligung` l.140-146: `bewilligung true .nein = .ja` although § 3 Abs 3 "Die Bewilligung ist nicht zu erteilen, wenn … Insolvenzverfahren …". Fix: add the input. "Nicht modelliert" l.74 also says insolvency is "nicht als eigene Funktion" although `widerrufWegenInsolvenz` exists.
- W2 [1] `beendigungAnzeigepflichtig`: § 4 Abs 1 "die Dauer von zwei Monaten überschreitende"; in whole months, 2 months and 10 days gives false. Same unit problem in `entwicklungsplanRechtzeitig` (3 months 10 days gives true). Fix: days, or "more than two months begun" as input.
- W3 [1] `durchAnderesRecht` docstring l.107: omits the counter-exception of § 1 Abs 1 Z 4 "oder die Betreuung im Auftrag der Stadt Wien an öffentlichen Pflichtschulen erfolgt" (that IS Tagesbetreuung), and Horte/Schülerheime. Fix the docstring or add the field.
- W4 [1] `alterTageskind` l.90-92, l.57: "zu Monatsbeginn" is not in the law; after a 16th birthday mid-month the model still says Tageskind. Fix: age on the day of care.
- W5 [1] `entwicklungsplanRechtzeitig`: ignores the one extension of § 6a Abs 3 ("Diese Frist kann einmalig … verlängert werden"), so 4 months = false. Add an input. [reading] `inklusionGedeckt 2 15 = false` ignores § 33 Abs 2 AVG (day 14 on a weekend).
- W6 [2] l.61-63: "gedeckt" rests only on number and 14 days; § 6a also needs diagnosis, increased need, contents of the notice (Abs 2 Z 1-4) and Abs 3. "braucht drei Monate" should be "ist binnen drei Monaten vorzulegen".
- W7 [2] l.72-76: § 3 Abs 2 is not just an example list without consequence ("Es dürfen … insbesondere keine … vorliegen"); § 3b Abs 1 Z 1-4 is not "Ermessen" ("ist … zu widerrufen"; Z 4 has no cure period). l.78 `Rahmen` names nothing in this module (resolves to the Wirtschaftstreuhand module's structure).
- W8 [2] l.55-56 and header: "Partner im Haushalt" is not the text ("in einer eingetragenen Partnerschaft lebenden Person"); "Verschwägerte" without the third-degree limit.
- W9 [2] Folder `AustrianLawLean/WTBG/` already belongs to the Wirtschaftstreuhandberufsgesetz 2017 (stand/WTBG-2017-20009983.json). Move to e.g. `WrTBG/`.

## Questions (Fragen/FamilieJugendLand.lean)
- Q1 [3] l.116-121: "die Tagesmutter die Bewilligung widerrufen lassen" is garbled; ask "Muss der Magistrat die Bewilligung widerrufen". l.72-76 names no Land. See K4, S4, S5, G1. Answers otherwise begin with Ja/Nein and match their theorems.

## Erledigung

Stand 28. 12. 2026, Branch `fleet/familien-jugend-land-1`. Jeder Fund ist gegen den Code und die Texte in
`/root/leanmaxxing/fleet/state/topics/familien-jugend-1/` geprüft. Die Rechtsprechung ist nachgeholt (Abschnitt
„Rechtsprechung“ im Modul). Nicht erledigt: Verordnungen nach K-FFG § 6 Abs 4 und StKBFG (Valorisierung).

| Fund | Erledigung |
| --- | --- |
| K1 | Schon in b27dbe5b4 erledigt: der Verweis auf den fehlenden Satz ist entfernt, der Befund sagt „kein eigener Satz im Modell“. |
| K2 | Befund korrigiert: 210 statt 310 bei einem Kind (vorher 260); der Pro-Kopf-Betrag sinkt, der Zuschuss steigt eher. `alleinerzieher_nicht_summe` unverändert. |
| K3 | `alterZahlbar` nimmt `vollendetInMonat`: nach § 8 Abs 6 ist der Monat der Vollendung der letzte zahlbare, auch bei 120 Monaten zu Monatsbeginn. Satz `monat_zahlbar_grenze` erweitert, Frage angepasst. |
| K4 | Frage: „Ja, er kann gewährt werden“ (§ 2 Abs 1, § 5 Abs 1). Ob der Betrag je Haushalt oder je Kind gilt, sagt § 6 Abs 1 nicht; als Annahme genannt. |
| K5 | Schon in b27dbe5b4 erledigt (3 600 Euro im Jahr). |
| K6 | „Nicht modelliert“ ergänzt: § 3 (Antrag, Unpfändbarkeit), § 8 (Frist mindestens zwei Wochen), § 9 (vier Wochen), § 9a Abs 2. `monatsbetrag` gibt ohne Kind `none` (Beispiel `monatsbetrag … 0 …`). |
| S1 | `rueckzahlung`: zuerst der Zehn-Jahres-Fall, dann die vorzeitige Schließung. Satz `rueckzahlung_vorzeitig_offen` (mit 12 Betriebsjahren: keine). Der Teil „4 Jahre, 3 Stilllegung“ war schon in b27dbe5b4 erledigt. |
| S2 | `pflichtjahrSummeAm` heißt `pflichtjahrGrundbetragAm`; der Docstring sagt Grundbetrag, nominal, ohne Wertsicherung nach Abs 4. |
| S3 | Stichtag 11. 9. 2023 (§ 29a Abs 1 Z 1, LGBl. Nr. 71/2023). Die Fassung 2026 nennt nach § 29a Abs 7 nur § 8 Abs 3. Kopf und „Geltungsbeginn“ korrigiert. |
| S4 | Frage: „Ja“, die Einhebung entfällt als Voraussetzung des Beitragsersatzes (§ 8 Abs 1 Z 2). `kostenbeitrag` unverändert. |
| S5 | Fragen Kindergarten und Integration nennen die Annahme „keine Ausnahmegenehmigung (§ 4 Abs 1 lit b)“. „Nicht modelliert“ nennt Ausnahmen (§ 4 Abs 1 lit b, Abs 4). |
| S6 | Befund zur Rückzahlung benennt die vorzeitige Schließung und den Abs 4. Ganztag-Befund: nur der Kindergarten (fünf statt zehn), Satz `ganztag_fuenf`. |
| S7 | `erfuelltGanztag` nimmt die Gruppe und gibt `Option Bool` (heilpädagogische Gruppen: `none`, Satz `ganztag_heilpaed_nicht_geregelt`). |
| S8 | „Nicht modelliert“ ergänzt: § 3 Abs 5 (5,69 Euro je Stunde, 100 bis 407 Stunden), § 1 Abs 7 (190 Euro), § 4 Abs 2 bis 5. Modultabelle „§ 3 Abs 1 und 2“. Eigene Wörter in ‚…‘. „§ 6 Abs 1 Z 4“ entfernt, weil nicht am Text geprüft. |
| G1 | Schon in b27dbe5b4 erledigt: die Frage nennt die zweite Verlängerung (§ 4 Abs 3) als Ermessen. |
| G2 | Offen, mit beiden Lesarten im Befund („nicht früher als zwei Wochen vor“ oder „spätestens zwei Wochen vor“), wörtlich aus § 4 Abs 4. |
| G3 | `tagsatzStopp`: der Start der 14 Tage fehlt im Text, benannt. `verstaendigungRechtzeitig`: keine Verschiebung, als Lesart benannt. Nicht modelliert: § 3 Abs 3 (Glaubhaftmachung), 3. und 4. Abschnitt. „erwachsene Männer“ statt „Männer“. |
| W1 bis W9 | Nicht im Paket: das Wiener Tagesbetreuungsgesetz ist entfernt (`git rm -r AustrianLawLean/WienTBG`). Es hat fünf Befunde der Klasse 1 (Bewilligung, Monate statt Tage, Verlängerung, Alter am Monatsanfang), die einen Umbau brauchen. W9 ist damit erledigt; der Ordner `WTBG/` gehört dem Wirtschaftstreuhandberufsgesetz. Begründung in `PR.md`. |
| Q1 | `Fragen/FamilieJugendLand.lean` neu geschrieben, die Wien-Fragen entfallen, die unklare Tagesmutter-Frage mit ihnen. |
