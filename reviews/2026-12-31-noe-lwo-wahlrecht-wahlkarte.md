# Semantische Prüfung: NÖ LWO 2018, Wählerverzeichnis, Wahlvorschläge, Wahlkarte, Stimmzettel

Geprüfte Dateien:

* `AustrianLawLean/NOeLWO/Termine.lean`
* `AustrianLawLean/NOeLWO/Waehlerverzeichnis.lean`
* `AustrianLawLean/NOeLWO/Wahlvorschlag.lean`
* `AustrianLawLean/NOeLWO/Stimmabgabe.lean`
* `AustrianLawLean/NOeLWO/Stimmzettel.lean`
* `AustrianLawLean/Fragen/LandwirtschaftskammerwahlNOe.lean`

Grundlage ist der Gesamttext der NÖ LWO 2018 (Gesetzesnummer 20001219) mit Stand 31. 12. 2026 und die Fassungsübersicht dazu. Ohne
Netz, ohne RIS und ohne Build. Frühere Fassungen und die Rechtsprechung wurden nicht gelesen.

**Zur Rechtsprechung:** Die Köpfe von vier Modulen sagen ‚Abgefragt im RIS, siehe‘ diesen Bericht. Diese Prüfung hat nichts abgefragt
(siehe Fund 20).

## Blindrechnung

Die Ergebnisse wurden aus dem Gesetzestext gerechnet, bevor eine Lean-Datei geöffnet war. Wahltag Sonntag, 3. 3. 2030, Stichtag
4. 12. 2029.

| Fall | aus dem Text | Modell | gleich? |
|---|---|---|---|
| a) Vorlage Wahlvorschlag | 4. 2., 13 Uhr | 4. 2., 13:00 | ja |
| b) Ergänzung, Zurücknahme | 8. 2. | 8. 2. | ja (§ 8 Abs 4: Fund 4) |
| c) Abschluss | 12. bis 13. 2. | 12. bis 13. 2. | ja |
| d) Wahlkarte schriftlich / mündlich | 27. 2. / 1. 3., 12 Uhr | ebenso | ja |
| e) Briefwahlkarte | Gemeindewahlbehörde bis 3. 3., 6:30, oder Sprengelwahlbehörde bis Wahlschluss; ohne Sprengel ist die Gemeindewahlbehörde zugleich Sprengelwahlbehörde (§ 5 Abs 4) | ebenso, § 5 Abs 4 fehlt | teilweise (Fund 1) |
| f) Anlegung bis | 22. 12. 2029 | 22. 12. | ja |
| f) Auflegung ab | 25. 12. (Feiertag, verlangt sind Werktage); zweite Lesart 27. 12. | nur 25. 12. | teilweise (Fund 3) |
| f) Berichtigungsantrag bis | 4. 1. (bei 25. 12.); zweite Lesart bis 6. 1. | bis 3. 1. ja, 4. 1. offen, ab 5. 1. nein | teilweise (Fund 3) |
| f) Entscheidung bis | 11. 1.; folgt der offenen Zählweise | 11. 1. | teilweise (Fund 3) |
| f) Abschriften verlangen bis | 11. 12. 2029 | 11. 12. | ja |
| g) Beschwerde, Zustellung 3. 1. 2030 | 6. 1. | 6. 1. | ja |
| h) Unterschriften bei 50 / 51 / 100 | 25 / 26 / 40 | ebenso | ja |
| i) Erklärung, Aufforderung 20. 1. / 5. 2. | 28. 1. / 8. 2. | ebenso | ja |
| j) Liste 1 und Liste 2 (gleiche Wahl) | eine ungültige Stimme | ungültig | ja |
| j) Liste 1 und unklares Zeichen | offen (§ 59 Abs 1 Z 2) | offen | ja |
| j) Liste 3 und leerer Zettel | gültig für 3 | gültig 3 | ja |

## Funde

Klasse 1: falsches Ergebnis. Klasse 2: fehlende Voraussetzung oder Ausnahme. Klasse 3: Modellierungsschwäche. Klasse 4: Prosa.

### Klasse 1

**1. Die Antwort zur verspäteten Wahlkarte ist in Gemeinden ohne Sprengel falsch.**
`Fragen/LandwirtschaftskammerwahlNOe.lean`, `lwo_frage_wahlkarte_spaet`; `NOeLWO/Stimmabgabe.lean`, `Ziel`,
`rechtzeitigEingelangt`.
Stelle: § 5 Abs 4, § 56 Abs 2 letzter Satz und Abs 4 Z 2.
Die Frage lautet: Die Karte kommt um 8 Uhr ‚bei der Gemeindewahlbehörde‘ an. Die Antwort ist ein unbedingtes Nein. In einer nicht in
Sprengel unterteilten Gemeinde erledigt aber die Gemeindewahlbehörde die Aufgaben der Sprengelwahlbehörde. Kommt die Karte dort vor
Schließen des Wahllokals an, ist sie rechtzeitig. Dasselbe gilt für den Sprengel nach § 6 Abs 3.
Vorschlag: Die Frage auf eine in Sprengel unterteilte Gemeinde einschränken (Karte um 8 Uhr beim Gemeindeamt, nicht beim eigenen
Wahllokal), oder die Antwort mit der Ausnahme geben. Im Docstring von `Ziel.eigenerSprengel` § 5 Abs 4 und § 6 Abs 3 nennen.

**2. Eine in der Vollversammlung vertretene Partei kann im Modell ihren Vorschlag nicht zurückziehen.**
`NOeLWO/Wahlvorschlag.lean`, `zurueckgezogen`.
Stelle: § 35 Abs 1 mit § 28 Abs 2 letzter Satz.
Die Bedingung `0 < unterzeichner` steht nicht im Text. Vertretene Parteien brauchen keine Unterschriften. Für sie ergibt
`zurueckgezogen ⟨2030,3,3⟩ ⟨2030,2,8⟩ true false 0 0` den Wert `some false`, ein festes Nein. Die Hälfte von null Unterzeichnern ist
leer erfüllt oder die Frage ist ungeregelt.
Vorschlag: Bei null Unterzeichnern `offen` (oder ‚nicht geregelt‘), mit der zustellungsbevollmächtigten Vertretung als Eingabe. Als
Wortlautfrage im Kopf festhalten.

**3. Fällt der 21. Tag nicht auf einen Werktag, legt das Modell eine Lesart fest und sagt dann ‚nein‘.**
`NOeLWO/Waehlerverzeichnis.lean`, `auflageBeginn`, `berichtigungBis`, `berichtigungRechtzeitig`, `entscheidungBis`,
`lwo_berichtigung_grenze`.
Stelle: § 18 Abs 1, § 20 Abs 1, § 22 Abs 1.
Im Beispiel ist der 21. Tag der Christtag. Aufzulegen ist ‚an fünf Werktagen‘, die zehn Tage laufen ‚ab Beginn der Einsichtsfrist‘.
Beginnt diese erst am ersten Werktag (27. 12.), endet die Frist erst am 6. 1. Das Modell sagt für den 5. 1. trotzdem `.nein`.
Außerdem geben `berichtigungBis` und `entscheidungBis` einen einzelnen Tag, obwohl die Zählweise schon laut Annahme (1) offen ist
(Entscheidung dann 10. oder 11. 1.).
Vorschlag: Den Beginn der Einsichtsfrist als Eingabe führen (tatsächlich bestimmter erster Auflagetag) oder zwischen beiden Lesarten
`offen` geben. Die Enden als Spanne führen.

**4. Eine vom Landeswahlleiter zugelassene Überschreitung wirkt unbegrenzt.**
`NOeLWO/Wahlvorschlag.lean`, `ergaenzungZulaessig`.
Stelle: § 8 Abs 4, beide Sätze.
`ueberschreitungZugelassen = true` macht jedes Einlangen zulässig: `ergaenzungZulaessig ⟨2030,3,3⟩ ⟨2030,4,1⟩ true false true` ergibt
`some true`, also nach dem Wahltag. Der zweite Satz sagt, dass andere Termine und Fristen (hier der Abschluss nach § 34 bis
13. 2.) nicht beeinträchtigt werden dürfen.
Vorschlag: Statt des `Bool` den zugelassenen letzten Tag als `Option Datum` führen und bei Tagen ab dem Abschlussfenster höchstens
`offen` geben.

### Klasse 2

**5. Die Antwort zu den fehlenden Belegen übergeht § 13 Abs 3 AVG.**
`Fragen/LandwirtschaftskammerwahlNOe.lean`, `lwo_frage_belege`.
Stelle: § 20 Abs 3 und § 22 Abs 1 zweiter Satz.
Der Text verlangt nur, auch mangelhaft belegte Anträge entgegenzunehmen und weiterzuleiten. § 22 Abs 1 erklärt § 13 Abs 3 AVG für
anwendbar (Mängelbehebung; der AVG-Text wurde hier nicht gelesen). Nach ungenützter Frist kann ein mangelhafter Antrag danach
zurückgewiesen werden. ‚Darf die Gemeinde ihn zurückweisen, weil Belege fehlen? Nein.‘ reicht weiter als der Satz.
Vorschlag: ‚Darf die Gemeinde die Annahme verweigern?‘ und in der Antwort auf den Mängelbehebungsauftrag hinweisen.

**6. Der Befund zu den behebbaren Mängeln ist für zwei Mängel falsch.**
`NOeLWO/Wahlvorschlag.lean`, Befund ‚Zwei Arten von Mängeln‘, `behebungBis`.
Stelle: § 31 Abs 4.
‚andere Mängel können binnen drei Tagen behoben werden‘: Bei nicht wählbaren Bewerbern und bei fehlender schriftlicher Erklärung
wird gestrichen, und es ist ‚keine Mängelbehebung durchzuführen‘ (offen bleibt nur der Ergänzungsvorschlag nach § 32). Der genannte
Satz `lwo_nicht_eingebracht_vor_behebung` beweist zur Behebung zudem nichts.
Vorschlag: Ausnahme nennen, als Ausgang modellieren, den Satz nur für die vier Gründe anführen.

**7. ‚Nicht vor dem 8. 11. 2022‘ gilt für viele Funktionen nicht.**
`NOeLWO/Termine.lean`, Abschnitt ‚Geltungsbeginn‘; ebenso die Köpfe von Wahlvorschlag und Wählerverzeichnis.
Stelle: Fassungsübersicht zu §§ 18, 28, 31, 44.
Der Kopf sagt, Funktionen zu diesen Bestimmungen gäben für frühere Wahltage `none`. Ohne Datum und damit für jeden Tag in heutiger
Regel antworten `vorlageBis`, `unterschriftenErforderlich`, `listeHoechstens`, `bewerberAufnehmbar`, `nichtEingebracht`
(§§ 28, 31), `auflageBeginn`, `berichtigungBis`, `entscheidungBis`, `abschriftVerlangenBis` (alle über § 18),
`berichtigungRechtzeitig` (Stichtage von Mai 2020 bis November 2022) und `duplikatZulaessig` (§ 44). Auch Funktionen zu den
unveränderten §§ (etwa `verfahrenEntfaellt`, `anlegungBis`, `teilnahme`) haben keine Sperre vor dem 24. 10. 2019.
Vorschlag: Datumsabhängig machen oder den Satz im Kopf auf die tatsächlich gesperrten Funktionen beschränken.

**8. Die Auskunft über die Wahlkarte verlangt die Eintragung im Wählerverzeichnis.**
`NOeLWO/Stimmabgabe.lean`, `auskunftPflichtig`.
Stelle: § 44 Abs 6: ‚gegenüber jedem oder jeder im Wählerverzeichnis eingetragenen Wahlberechtigten‘.
Die Funktion sagt `some true` auch für nicht Eingetragene.
Vorschlag: Eingabe `eingetragen`.

**9. § 16 Abs 1: Die amtswegige Änderung bis einen Tag vor der Auflage fehlt.**
`NOeLWO/Waehlerverzeichnis.lean`, `anlegungBis`.
Der Schlüssel `p16/abs1` beansprucht den ganzen Absatz. Modelliert ist nur der Termin der Eintragung. ‚Nicht modelliert‘ nennt
Sätze 1 und 3 als Zuständigkeit, die Änderung bis zum Tag vor Beginn der Auflage (im Beispiel 24. 12.) steht in Satz 2.
Vorschlag: Termin ergänzen und den Schlüssel auf den Satz einschränken.

**10. Die 25er-Grenze steht in § 37 Abs 3, nicht für die Pflichtsprengel nach Abs 2.**
`NOeLWO/Stimmabgabe.lean`, `sprengelNichtZuKlein`.
‚Darf ein Sprengel mit dieser Zahl gebildet werden?‘ gibt unter 25 ein Nein. Abs 2 verlangt die Teilung bei mehreren
Bezirksbauernkammern ohne Mindestzahl im selben Absatz. Ob die Grenze dort gilt, ist offen.
Vorschlag: Eingabe für die Art der Teilung; bei Abs 2 `offen`.

**11. ‚Gilt als nicht eingebracht‘ kennt nur § 31 Abs 2.**
`NOeLWO/Wahlvorschlag.lean`, `nichtEingebracht` und Docstring von `lwo_nicht_eingebracht_vor_behebung`.
§ 29 Abs 3 kennt einen weiteren Grund (Namensliste ohne anderen Listenführer). Die Funktion ist mit § 31 Abs 2 bezeichnet, der
Satz sagt aber ‚gilt als eingebracht‘.
Vorschlag: ‚kein Grund nach § 31 Abs 2‘.

**12. Beim Ergänzungsvorschlag fehlt die Unterschrift.**
`ergaenzungZulaessig`. § 32 Abs 1 verlangt die Unterschrift der zustellungsbevollmächtigten Vertretung. Ohne diese Eingabe heißt das
Ergebnis trotzdem ‚zulässig‘. Vorschlag: Eingabe ergänzen. Ähnlich, aber geringer, fehlen bei `bevollmaechtigteUebernahmeZulaessig`
die schriftliche Vollmacht (§ 44 Abs 3).

### Klasse 3

**13. Falscher Stellen-Schlüssel.** `unterschriftenErforderlich` trägt `@key p28/abs2/satz7`. § 28 Abs 2 hat nach
`tools/saetze.py` sechs Sätze; ‚Keiner Unterstützungserklärung …‘ ist Satz 6. Der Docstring von `unterschriftZurueckziehbar` nennt
‚Satz 5 und 6‘, richtig ist Satz 5. Außerdem trägt keines der Module einen `@nicht-modelliert`-Tag, die Ausschlüsse stehen nur im
Kopf. `tools/stellen.py` dürfte daher unzugeordnete Absätze melden (hier nicht prüfbar, die Einzeltexte fehlen im
Zwischenspeicher; vor dem Commit holen und laufen lassen).

**14. `einsichtAusreichend` sagt `.ja`, ohne Werktage zu prüfen.** Die Eingabe ist nur eine Liste von Stunden. Annahme (2) nennt
das, das Ergebnis trägt es aber nicht. Vorschlag: je Tag ‚Werktag‘ als Eingabe. Ähnlich behauptet `wahlzeitZulaessig` ‚zulässig‘
ohne die erste Voraussetzung des § 42 (Ausübung für alle gesichert).

### Klasse 4

**15.** `lwo_frist_am_sonntag_nicht_verschoben`: Der Docstring spricht vom vierten Tag, der Satz rechnet den siebenten (der vierte
ist ein Mittwoch). Der Satz zeigt nur ein Datum und einen Wochentag, keine Fristregel. Zusammen mit
`lwo_vorWahltag_ist_frueher` (ein Zahlenbeispiel unter allgemeinem Namen) sollte er nicht als Schlüsselsatz in der Modultabelle
stehen.

**16.** `lwo_ungueltigkeitsgruende`: ‚Die vier Ungültigkeitsgründe einzeln‘. § 60 Abs 1 hat sechs; einzeln gezeigt sind drei, die
zwei weiteren Fälle ergeben `offen`.

**17.** Befund ‚Nur ein Zettel je Wahl zählt‘: ‚höchstens eine gültige Stimme‘ folgt schon aus dem Typ `Stimme`.
`lwo_hoechstens_eine_stimme` beweist etwas anderes, nämlich dass die gezählte Liste von einem amtlichen Zettel stammt. Befund oder
Namen anpassen. Ebenso steht im Wählerverzeichnis ein `rfl`-Satz (`lwo_mangelhaft_belegt_entgegenzunehmen`) als Befund.

**18.** `Stimmzettel.lean`, ‚Geltungsbeginn‘: ‚Die Funktionen … nehmen keinen Tag‘, aber `stimme` nimmt einen Wahltag. Annahme (1)
ist sprachlich verunglückt: Ein Zettel, der ‚eindeutig etwas anderes‘ erkennen lässt, führt im Modell zu ungültig, nicht zu offen.

**19.** In „…“ stehen Texte, die nicht wörtlich im Gesetz stehen: „Zwei Wochen vor der Auflegung“ (Wählerverzeichnis, Annahme 3),
„bis 6:30 Uhr“ und „bis zum 29. Tag nach dem Wahltag“ (Stimmabgabe, Annahmen; Großschreibung bzw. anderer Wortlaut). Alle
übrigen Zitate der fünf Module wurden gegen den Gesamttext gefunden oder sind mit Auslassungszeichen gekürzt.

**20.** ‚Rechtsprechung: Abgefragt im RIS, siehe `reviews/2026-12-31-noe-lwo-wahlrecht-wahlkarte.md`‘ (vier Module): Dieser Bericht
enthält keine Abfrage. Die Fassungsübersicht nennt als Fund zur Vorgängerordnung 1975 nur LVwG-W-11/001-2015 (zu § 25). Entweder
Abfrage mit Treffern nachtragen oder den Satz in den Köpfen berichtigen. Ein Rechtsprechungssatz fehlt in allen Modulen.

## Ohne Befund

Die Tageszahlen und Grenzen (18, 21, 14, 10, 7, 3, 4, 8 Tage; 27, 23, 19/18, 5, 4, 2, 29; 13 Uhr, 12 Uhr, 6:30 Uhr; 25, 40, 100 m,
120 Minuten, zehn Wahlunterlagen, 360 Euro und eine Woche) stimmen auf beiden Seiten mit dem Text. Die Nichtigkeitsgründe des
§ 56 Abs 4, die Zählung der Stimmzettel in den Fällen der Blindrechnung und die Fragen zu Verzeichnis, Telefon, Unterschrift,
verlorener Karte, zwei Kreuzen und 39 Unterschriften haben keinen Fund ergeben.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Frage zur verspäteten Wahlkarte neu gefasst: ohne Sprengel führt auch die Gemeindewahlbehörde bis Wahlschluss zum Ziel; Docstring `Ziel.eigenerSprengel` nennt §§ 5 Abs 4 und 6 Abs 3. |
| 2 | `zurueckgezogen`: ohne Unterzeichnende `offen`, außer alle Wahlwerbenden haben verzichtet. |
| 3 | Der erste Auflagetag ist Eingabe von `berichtigungBis`, `entscheidungBis`, `abschriftVerlangenBis`; Beispiele mit dem 27. Dezember. |
| 4 | `ergaenzungZulaessig`: nach dem 18. Tag vor dem Wahltag `nein`, dazwischen mit zugelassener Überschreitung `offen`; § 8 Abs 4 zitiert. |
| 5 | Frage zu den Belegen auf das Entgegennehmen des Antrags beschränkt. |
| 6 | Befund zu § 31 Abs 3 und 4 richtiggestellt. |
| 7 | Frühere Fassungen der §§ 18, 21, 28, 31 bis 35, 42, 44, 56 gelesen. Anders waren die Tageszahlen der §§ 28, 32, 34, 35: `vorlageBis` sperrt jetzt frühere Wahltage. Die Köpfe nennen die sperrenden Funktionen einzeln. |
| 8 | `auskunftPflichtig` verlangt die Eintragung der anfragenden Person. |
| 9 bis 12 | Amtswegige Änderung, Pflichtsprengel unter 25, § 29 Abs 3 und Unterschrift bei Ergänzungen wie vorgeschlagen ergänzt. |
| 13 | Schlüssel berichtigt; die übrigen Stellen haben `@nicht-modelliert` mit Grund. |
| 14 bis 16 | Docstrings und Modultabelle berichtigt. |
| 17 | Befund zum einen Zettel je Wahl berichtigt. Der Satz zu mangelhaften Belegen bleibt als ausgewiesene unmittelbare Wiedergabe. |
| 18, 19 | Geltungsbeginn und Annahme der Stimmzettel berichtigt; nicht wörtliche Wendungen ohne Anführungszeichen. |
| 20 | Rechtsprechung im RIS gesucht (Website, 31. Dezember 2026), Ergebnis in den Köpfen. |

Suchanfragen: Normsuche „LWKWO NÖ 2018“ bei VfGH, VwGH, LVwG ohne Treffer. LVwG: „Landwirtschaftskammer-Wahlordnung Wählerverzeichnis“ zwei
Treffer (einer zu einem anderen Gesetz, LVwG-W-11/001-2015); „Landwirtschaftskammerwahl Wahlkarte“ und „… Wahlvorschlag“ ohne Treffer.
VwGH: alle drei ohne Treffer. VfGH: WI2/2025, WI-4/70, WI-9/70. Die beiden Entscheidungen von 1970 sind nicht gelesen.
