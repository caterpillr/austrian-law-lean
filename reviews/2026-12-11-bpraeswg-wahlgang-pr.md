# Semantisches Review vom 11. Dezember 2026: Bundespräsidentenwahlgesetz 1971 (PR `pr/bpraeswg-wahlgang`, zweiter Reviewer)

Reviewer: zweiter Reviewer, anderes Modell. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitte 3 und 4), `CONTRIBUTING.md`, `PAKET.md` („Häufige Fehler“, Format der Fragen) und `PLAN.md` („Wann ein Modul fertig ist“).

Gegenstand: der Beitrag nach dem ersten Review und der Neuaufsetzung auf den aktuellen `main` (10 Dateien, +1488/−2): `AustrianLawLean/BPraesWG/Wahlvorschlag.lean`, `BPraesWG/Ergebnis.lean`, `Fragen/Bundespraesidentenwahl.lean`, `Faelle/Bundespraesidentenwahl.lean`, die Integration (`stand.json`, `AustrianLawLean.lean`, `site/befunde.md`, `site/module.md`, `site/build.py`) und `reviews/2026-12-11-bpraeswg-wahlgang.md`.

Quellen: nur offline. Gesetzestexte aus dem RIS-Abruf vom 11. 12. 2026 und aus `.ris-cache/`; VfGH-Rechtssätze aus den RIS-Abfragen zu §§ 7 und 21 und der Volltextsuche „Bundespräsidentenwahl“; Volltexte von vfgh.gv.at. RIS, `ris.py` und `zitate.py` wurden nicht aufgerufen, kein Web-Zugriff. Lean wurde nicht neu gebaut; die Beweise wurden nicht neu geprüft. Geprüft wurden Theorem-Aussagen gegen Docstrings und Befunde, Zahlen, Wochentage und Grenzen von Hand bzw. mit dem Python-Kalender. Geändert wurde nur diese Datei.

## Gesamturteil: übernehmen mit Korrekturen

Der **Rechenkern ist richtig**. Alle Schwellen (35. Lebensjahr am Wahltag, Wiederwahl, 37. Tag bis 17 Uhr, 6 000 Unterstützungserklärungen, 3 600 Euro, 42 bis 70 Tage, „mehr als die Hälfte“, „übersteigt“, vierter und fünfter Sonntag, Briefwahl ab dem neunten Tag, Anordnung bis zum achten Tag, Anfechtungsfrist eine Woche) sind richtig übersetzt und beidseitig abgesichert. Die Zählregel `platz` für § 18 stimmt in allen durchgerechneten Konstellationen. Alle wörtlichen Zitate aus Gesetzen und VfGH-Rechtssätzen, die offline vorliegen, stimmen (Ausnahmen: „Braucht das RIS“).

Die Fehler liegen in der **Prosa**, nicht im Beweis: ein Befund stützt die Verbesserungsfrist auf ein Gesetz, das für sie nicht gilt (Fund 1); eine Spannung gibt die Rechtsprechung zu § 35 VfGG zu eindeutig wieder (Fund 2); eine Zuschreibung an WI-15/92 ist im Rechtssatz nicht belegt (Fund 3). Die übrigen Funde sind Kennzeichnungen (Lesart, Annahme, Schluss) und Editorial.

Funde: Klasse 1: 1. Klasse 2: 2. Klasse 3: 5. Klasse 4: 7.

## Funde

### Klasse 1

**Fund 1 (Klasse 1): Verbesserungsfrist am Sonntag: der Befund beruft sich auf den AVG, der für diese Frist nicht gilt.**

Ort: `Wahlvorschlag.lean` Z. 95–97 (Befund), Z. 346–354 (Docstring und Theorem `verbesserungsfrist_sonntag`). Dagegen `Faelle/Bundespraesidentenwahl.lean` Z. 28–30.

Behauptung: „Die drei Tage der Verbesserungsfrist … enden auch an einem Sonntag; nach § 33 Abs 2 AVG würde sich das Ende auf den Montag verschieben (`verbesserungsfrist_sonntag` …).“ Der Docstring sagt zusätzlich: „Die Frist endet am Sonntag, 6. Dezember 2026, und bleibt dort.“

Beleg:
* § 24 Abs 1 BPräsWG (RIS): „Die Bestimmungen der §§ 122, 123, 125 und 126 NRWO sind auf die Wahl des Bundespräsidenten anzuwenden.“
* § 123 Abs 1 Satz 3 NRWO (RIS): „Fällt das Ende einer Frist auf einen Samstag, auf einen Sonntag oder einen gesetzlichen Feiertag, so haben die mit dem Wahlverfahren befaßten Behörden entsprechend vorzusorgen, daß ihnen die befristeten Handlungen auch an diesen Tagen zur Kenntnis gelangen könnten.“ Die Regel setzt ein Fristende am Sonntag voraus. Sie ordnet keine Verschiebung an.
* Der Befund nennt keine Norm, die den AVG auf die Bundeswahlbehörde anwendbar macht. Der AVG-Text im Repo (`AVG/Fristen.lean`) zählt in § 33 Abs 3 Z 1 AVG den Postlauf nicht ein, also das Gegenteil von § 123 Abs 2 NRWO. Das zeigt, dass der AVG hier nicht die maßgebliche Regel ist.
* Das Modell selbst rechnet das Ende als Sonntag (`verbesserungsfristEnde`, Z. 344), und der Fall sagt: die Nachreichung am Montag ist „nicht mehr“ rechtzeitig (`Faelle/` Z. 28–30). Befund und Fall widersprechen sich.

Vorschlag: Den AVG-Satz aus Befund (Z. 95–97) und Docstring (Z. 346–348) streichen. Stattdessen im Befund schreiben: „Das Ende fällt auf den Sonntag; § 123 Abs 1 Satz 3 NRWO (über § 24 Abs 1 BPräsWG) verlangt nur, dass die Behörde am Sonntag erreichbar ist.“ Das Theorem auf die Konjunkte 1 und 2 kürzen, oder den dritten Konjunkt im Docstring als „Gegenmodell (AVG, nicht angewendet)“ ausweisen. Die Fall-Aussage bleibt.

### Klasse 2

**Fund 2 (Klasse 2): Die Spannung sagt, der VfGH rechne § 35 Abs 2 VfGG nicht ein. Die Rechtsprechung sagt nur, dass WI11/2022 § 35 VfGG nicht nennt; WI6/2016 geht in die andere Richtung.**

Ort: `Ergebnis.lean` Z. 155 (Titel „… Der VfGH rechnet ihn ein, § 35 Abs 2 VfGG nicht“), Z. 162–165 (Rechtsprechung), Z. 167–171 (Modell); Z. 117–119 (WI6/2016 nur mit der Aufhebung zitiert). Dazu `site/befunde.md` Z. 238 („… zählt das Einlangen beim VfGH, nicht die Postaufgabe“) ohne Hinweis auf die Spannung.

Beleg:
* WI11/2022 (Rechtssatz im RIS, Volltext auf vfgh.gv.at, Rz 4 und 6): § 35 VfGG kommt nicht vor. Das belegt „nicht erwähnt“, nicht „nicht eingerechnet“.
* WI6/2016 vom 1. 7. 2016 (VfSlg 20071; Rechtssatz im RIS): „Daraus, dass es sich bei den in §21 Abs2 letzter Satz BPräsWG ausdrücklich für sinngemäß anwendbar erklärten §§68 Abs2, 69, 70 Abs1 und 4 VfGG um spezifische, die Anfechtung von Wahlen betreffende Verfahrensbestimmungen handelt, kann nicht geschlossen werden, dass die allgemeinen Bestimmungen betreffend das Verfahren vor dem VfGH nicht anwendbar wären. §21 Abs2 BPräsWG ist somit hinsichtlich des Zeitpunktes, in dem die einwöchige Anfechtungsfrist endet, hinreichend determiniert.“ Das ist die einzige Aussage des Höchstgerichts zum Verhältnis von § 21 Abs 2 zu den allgemeinen VfGG-Regeln für die Frist. Sie fehlt im Eintrag.

Vorschlag: Titel etwa „Postlauf bei der Anfechtung der Bundespräsidentenwahl: WI11/2022 rechnet ihn nach § 123 Abs 2 NRWO ein, § 35 Abs 2 VfGG wird nicht genannt“. WI6/2016 mit Zitat und Fundstelle in die Rechtsprechung aufnehmen, und im Modell: „WI6/2016 hält die allgemeinen VfGH-Regeln für nicht ausgeschlossen und die Frist des § 21 Abs 2 für bestimmt. Ob § 24 Abs 1 BPräsWG als besondere Regel vorgeht, ist Lesart des Modells.“ `site/befunde.md` Z. 238 um „nach WI11/2022“ ergänzen. Ein Code-Fix ist nicht nötig, die Lesart ist bereits als solche markiert.

**Fund 3 (Klasse 2): Die Legitimation ohne Kostenbeitrag wird WI-15/92 zugeschrieben, dessen Rechtssatz das nicht sagt.**

Ort: `Ergebnis.lean` Z. 510–515 (Rechtsprechungssatz zu `anfechtung_legitimation`): „… (so entschieden in WI-15/92, WI-9/98 und WI5/2016: zu Recht nicht veröffentlicht, daher keine Legitimation)“.

Beleg: Der Rechtssatz WI-15/92 (RIS-Abfrage zu § 21; im Kopf von `Ergebnis.lean` zitiert) sagt: der Vorschlag gilt kraft Gesetzes als nicht eingebracht, die Nichtveröffentlichung war rechtmäßig. Eine Aussage zur Legitimation des Vertreters enthält er nicht. Leitsatz und Spruch fehlen offline (siehe „Braucht das RIS“, Nr. 3). Für WI5/2016 trägt der Rechtssatz (Zurückweisung der Vertreterin mangels Legitimation, Kostenbeitrag nicht verbesserungsfähig) die Zuordnung. WI-9/98 ist offline nicht prüfbar (Nr. 1).

Vorschlag: WI-15/92 und WI-9/98 aus dem Klammersatz streichen, bis Leitsatz und Text geprüft sind. Etwa: „(so entschieden in WI5/2016; WI-15/92 hält die Nichtveröffentlichung für rechtmäßig)“.

### Klasse 3

**Fund 4 (Klasse 3): „Einlangen statt Postaufgabe“ und die Wochenfrist sind als Rechtssatz bzw. als Gesetz ausgegeben; die Kennzeichnung als Lesart fehlt im Befund.**

Ort: `Ergebnis.lean` Z. 135–137 (Befund: „Die Anfechtungsfrist endet am gleichen Wochentag der folgenden Woche …“), Z. 441–444 (Docstring `vfgh_wi11_2022`, überschrieben „Rechtsprechungssatz“, mit „Dazu die Grenze: Einlangen am 24. Oktober rechtzeitig, am 25. Oktober nicht.“). `Faelle/Bundespraesidentenwahl.lean` Z. 39–40: „Es zählt das Einlangen (§ 123 Abs 2 NRWO, VfGH WI11/2022).“

Beleg: Der Rechtssatz WI11/2022 sagt, dass Postlauftage „in die Frist einzurechnen“ sind und die Postaufgabe am letzten Tag nicht genügt. Die Grenzen 24. und 25. Oktober und der Wochentags-Schluss (`anfechtungsfristEnde` = +7) stehen darin nicht; der Docstring von `anfechtungsfristEnde` (Z. 424–427) markiert sie selbst als Lesart, der Befund nicht. § 123 Abs 2 NRWO sagt nur, dass die Postlauftage zählen. „Danach zählt das Einlangen“ ist ein Schluss aus der Entscheidung, nicht Wortlaut des Gesetzes.

Vorschlag: Docstring `vfgh_wi11_2022` in zwei Teile trennen: „Rechtsprechungssatz“ (Frist nicht gewahrt, wenn der Schriftsatz nach dem Fristende einlangt) und „Anwendung“ (die Grenzen). Befund Z. 135–137 um „(Lesart für die Wochenfrist; WI11/2022 und WI12/2016 rechnen so)“ ergänzen. Fall Z. 40: „(§ 123 Abs 2 NRWO; nach VfGH WI11/2022 zählt damit das Einlangen)“.

**Fund 5 (Klasse 3): „Höchstens ein Wahlwerber hat die Mehrheit“ setzt voraus, dass alle gültigen Stimmen auf die Wahlwerber entfallen. Der Befund nennt diese Annahme nicht.**

Ort: `Ergebnis.lean` Z. 123–124 (Befund: „bei jeder Zahl von Wahlwerbern und jeder Stimmenverteilung“), Z. 226–227 (Docstring: „die gültigen Stimmen sind ihre Summe, § 14 Abs 1 lit c und d“). Ebenso Z. 357–362 (`abstimmung_wie_mehrheit`: „wenn die gültigen Stimmen die Ja- und Nein-Stimmen sind“, das ist dort gekennzeichnet).

Beleg: § 14 Abs 1 BPräsWG (RIS) führt „c) die Summe der abgegebenen gültigen Stimmen“ und „d) die Summe der … Wahlwerbersummen“ als zwei getrennte Feststellungen. Eine Gleichsetzung steht dort nicht; sie folgt daraus, dass jede gültige Stimme einem Wahlwerber gilt. Der Satz nimmt `l.sum` als gültige Stimmen, also diese Annahme. Gleiches gilt für `zwei_wahlwerber_mehrheit` und die Befunde zum zweiten Wahlgang.

Vorschlag: Befund: „… bei jeder Zahl von Wahlwerbern und jeder Stimmenverteilung, wenn jede gültige Stimme einem Wahlwerber gilt (Annahme; § 14 Abs 1 lit c und d)“. Docstring Z. 226–227 entsprechend: „Annahme: jede gültige Stimme gilt einem Wahlwerber“.

**Fund 6 (Klasse 3): § 21 Abs 2 wird ohne seinen letzten Satz zitiert. Dieser Satz nennt genau die VfGG-Vorschriften, die für das Verfahren gelten, und nicht § 35.**

Ort: `Ergebnis.lean` Z. 56–62 (Zitat § 21 Abs 2), Z. 155–171 (Spannung).

Beleg: § 21 Abs 2 letzter Satz (RIS): „Auf das Verfahren über solche Anfechtungen sind die Bestimmungen der §§ 68 Abs. 2, 69, 70 Abs. 1 und 4 des Verfassungsgerichtshofgesetzes 1953 sinngemäß anzuwenden.“ Das ist die Fundstelle für das Lesart-Argument aus Fund 2. Das Zitat endet vor diesem Satz, ohne Auslassungszeichen.

Vorschlag: Den Satz in das Zitat aufnehmen (oder mit „[…]“ kennzeichnen) und in der Spannung als Wortlaut-Argument nennen.

**Fund 7 (Klasse 3): Rechtsprechungssatz zum Kostenbeitrag: „gleich wie viele Unterstützungserklärungen er hat“ steht im Rechtssatz nicht.**

Ort: `Wahlvorschlag.lean` Z. 324–327 (Docstring `kostenbeitrag_nicht_verbesserungsfaehig`).

Beleg: Die zitierten Rechtssätze (WI5/2016, WI-15/92) sagen: Kein Erlag, gilt als nicht eingebracht, „nicht verbesserungsfähig“. Die Ausweitung auf jede Zahl von Unterstützungserklärungen ist eine Folgerung. AGENTS 3.2 verlangt dafür die Kennzeichnung als Schluss.

Vorschlag: Im Docstring nach dem Zitat „Schluss aus dem Rechtssatz: gleich wie viele Unterstützungserklärungen …“ schreiben.

**Fund 8 (Klasse 3): „Nicht modelliert“ lässt die Auslösung der Verschiebung (§ 8 Abs 4 Satz 1) und die neue Vorlage aus. Die Lesart des „verschobenen Termins“ ist nicht markiert.**

Ort: `Wahlvorschlag.lean` Z. 103–118 (Nicht modelliert), Z. 101 (Befund), Z. 369–379 (`neuerTerminZulaessig`, `verschiebung_grenzen`).

Beleg: § 8 Abs 4 (RIS): „Wenn ein Wahlwerber nach dem im § 7 Abs. 1 erster Satz genannten Zeitpunkt stirbt, ist die Wahl zu verschieben.“ Weiter: „Ein neuer Wahlvorschlag kann nur vom zustellungsbevollmächtigten Vertreter … vorgelegt werden … Auch der neue Wahlvorschlag muß von mindestens 6 000 Wahlberechtigten unterstützt sein.“ Die Liste nennt nur „§ 8 Abs 4 und 5“ bei der Wiederverwendung von Erklärungen. Das Modell prüft allein die Terminlage. Außerdem liest es „nach dem verschobenen Termin“ als „nach dem alten Termin“ (`alt`); das Gesetz lässt das offen.

Vorschlag: In „Nicht modelliert“ ergänzen: Auslöser (Tod nach dem Zeitpunkt des § 7 Abs 1), neue Vorlage und 6 000-Erfordernis (§ 8 Abs 4 Satz 3 bis 5), Ergänzung nach § 8 Abs 5 Satz 2. Im Docstring von `verschiebung_grenzen`: „Lesart: der verschobene Termin ist der ursprüngliche Wahltag.“

### Klasse 4

**Fund 9 (Klasse 4): `briefwahl_nach_anordnung` ist nur die Ungleichung 9 > 8. Der Befund verkauft sie als Zusammenhang „nach der Anordnung“.**
Ort: `Ergebnis.lean` Z. 411–420 (Theorem und Docstring), Z. 131–134 (Befund). Vorschlag: Im Docstring „ausgewiesen (folgt aus den Tageszahlen)“ schreiben; der Befund stützt sich besser auf `briefwahl_grenzen` allein.

**Fund 10 (Klasse 4): Docstring `pruefung_ausgaenge` sagt „Jeder Ausgang der Prüfung kommt vor“, nennt aber nur drei der fünf Mängel.**
Ort: `Wahlvorschlag.lean` Z. 315–322. `entspricht` und `zuWenigUnterstuetzungen` stehen in anderen Sätzen (Z. 309–313). Vorschlag: „Die Ausgänge kommen im Ganzen vor (siehe `unterstuetzungen_grenze`)“, oder die Liste vervollständigen.

**Fund 11 (Klasse 4): Frage 1 und `altersgrenze_35` setzen die Lesart „vollendet mit dem Beginn des Geburtstags“ ohne Hinweis.**
Ort: `Fragen/Bundespraesidentenwahl.lean` Z. 19–20 („Wer am 14. Mai 1993 geboren ist, kann gewählt werden.“); `Wahlvorschlag.lean` Z. 164–165. `waehlbar` (Z. 152–154) markiert die Lesart, die Antwort nicht. Vorschlag: „(Lesart des Modells: Vollendung mit dem Beginn des Geburtstags)“ in die Antwort.

**Fund 12 (Klasse 4): Frage 3 sagt „anders als bei fehlenden Unterschriften gibt es keinen Auftrag“. Der Beweis prüft nur das Ergebnis `entspricht … = false`.**
Ort: `Fragen/Bundespraesidentenwahl.lean` Z. 42–47. Den Auftrag deckt `kostenbeitrag_nicht_verbesserungsfaehig` (Wahlvorschlag Z. 328–331), aber die Frage beweist es nicht selbst. Vorschlag: Im Theorem `pruefen { musterVorschlag with kostenbeitragErlegt := false } = .nichtEingebracht .keinKostenbeitrag` ergänzen.

**Fund 13 (Klasse 4): Fall: „Verwendete Normen“ fehlt § 10 (Briefwahl). Der Sachverhalt sagt nicht, dass der Vorschlag für A veröffentlicht ist, und der Einreichungszeitpunkt von D steht nur im Code.**
Ort: `Faelle/Bundespraesidentenwahl.lean` Z. 45–46 (Normen; auch § 10 Abs 4 wird im Theorem `termine` gebraucht), Z. 11 und 22–24 (A), Z. 17–18 (D), Z. 69–71 (`vorschlagD`: `tageVorWahltag := 40`, `minute := 9 * 60`). Vorschlag: im Sachverhalt ergänzen, dass der Vorschlag für A veröffentlicht wird (§ 9), und den Zeitpunkt für D nennen (40. Tag vor dem Wahltag, 9 Uhr).

**Fund 14 (Klasse 4): WI-6/04: „blieb unerfüllt“ überzieht. Der Rechtssatz sagt „nicht (vollständig) nach“.**
Ort: `Wahlvorschlag.lean` Z. 78–81. Vorschlag: „wurde nicht (vollständig) erfüllt“.

**Fund 15 (Klasse 4): `site/module.md` nennt für den Wahlvorschlag § 42 NRWO nicht, obwohl `stand.json` und der Befund ihn führen.**
Ort: `site/module.md`, Zeile für `BPraesWG/Wahlvorschlag.lean` (Normenspalte). Vorschlag: „§ 42 Abs 1 NRWO“ ergänzen.

## Braucht das RIS

1. **VfGH WI-9/98** (9. 6. 1998, `ECLI:AT:VFGH:1998:WI9.1998`, VfSlg 15168): der Wortlaut der Zitate in `Wahlvorschlag.lean` Z. 65–68 („Ein derartiger Mangel ist nicht verbesserungsfähig. Es hatte daher …“), die Angabe „§ 7 Abs 4, Kostenbeitrag 50 000 Schilling“, und der Rechtssatz, der `kostenbeitrag_nicht_verbesserungsfaehig` und die Zuschreibung in Fund 3 trägt. Offline waren nur die Metadaten der RIS-Abfragen vorhanden.
2. **VfGH WI-11/98** (9. 6. 1998, `ECLI:AT:VFGH:1998:WI11.1998`, VfSlg 15169): der Sachverhalt „einzige Unterstützung“ und das Zitat „oder von wenigstens fünf Mitgliedern des Nationalrates unterschrieben“ (`Wahlvorschlag.lean` Z. 82–86). Offline nur Metadaten der RIS-Abfrage zu § 7.
3. **VfGH WI-15/92** (10. 6. 1992, `ECLI:AT:VFGH:1992:WI15.1992`): Leitsatz und Spruch, ob die Anfechtung „mangels Legitimation“ zurückgewiesen wurde (für Fund 3).
4. **VfGH WI6/2016** vom 1. 7. 2016 (VfSlg 20071, `JFR_20160701_16W_I00006_01`): die Begründung zu § 21 Abs 2 letzter Satz und zur Frist, über den offline vorhandenen Rechtssatz hinaus (für Fund 2; der frühere Review nennt dafür Rz 128).
5. Optional für Fund 1: Judikatur, ob § 33 AVG in Wahlverfahren nach dem BPräsWG gilt (Suche „Bundespräsidentenwahl“ mit „AVG“ oder „§ 123 NRWO Sonntag“). Fund 1 ist auch ohne diese Entscheidung ein Textbefund.

## Früherer Review

Die Funde 1 bis 4 aus `reviews/2026-12-11-bpraeswg-wahlgang.md` sind im Stand dieses PR umgesetzt: Postlauf nach WI11/2022 (Fund 1), WI12/2016 als Anwendung gekennzeichnet (Fund 2), Judikatur unter `BundespräsidentenwahlG 1971` (Fund 3), `legitimation` nur `nurNichtzulassung` für den Vertreter eines nicht veröffentlichten Vorschlags (Fund 4, WI9/2022). Fund 6 des früheren Reviews (Nachzahlung, Hinweis auf § 42 NRWO) ist im Wesentlichen erledigt; der Rest steht als Fund 12 hier.

## Geprüft ohne Befund

* **Zitate Gesetz** (Wortlaut gegen die offline RIS-Texte): Art 60 Abs 2, 3, 5 und der letzte Satz des Abs 6 B-VG; BPräsWG §§ 1, 4, 6, 7 (Abs 1, 2 bis 9 gekürzt mit „[…]“), 8 (Abs 3 bis 5), 9 (Abs 1, 3), 10 Abs 4, 11 Abs 4, 14 Abs 1 und 2, 17, 18, 19 Abs 1, 20 Abs 2 und 3, 24 Abs 1; NRWO §§ 41 Abs 1, 42 Abs 1 (Teilsatz), 123 Abs 1 und 2; VfGG § 35 Abs 1 und 2. Alle stimmen wörtlich, gekürzte Stellen sind mit „[…]“ markiert. Die Gesetzesnummer 10000494 steht in den `.ris-cache`-Dateien.
* **VfGH-Zitate gegen die Rechtssatztexte**: WI11/2022 (Rechtssatz und Volltext), WI9/2022, WI14/2016, WI6/2016 (Aufhebung „zur Gänze“, „Wahlen zu einem Staatsoberhaupt …“), WI12/2016 (Kundmachung, Frist, Post am 2. 7.), WI5/2016 (beide Zitate), WI-6/04 (Zitat und Klammer zu § 123 NRWO), WI-15/92 (drei Zitate). Die Zitate in diesen Texten stimmen. Die Abfragezahlen (13, 16, 21 Treffer) stimmen mit den Ergebnissen der RIS-Abfragen.
* **Ungleichungen und Grenzen**, je mit beiden Richtungen: `mehrheit` (`gueltige < 2 * stimmen`: 50/100 nein, 51/100 ja, 50/101 nein, 51/101 ja), `rechtzeitig` (17:00 ja, 17:01 nein, 36. Tag nein, 38. Tag 23:59 ja), `neuerTerminZulaessig` (41 nein, 42 und 70 ja, 71 nein), `anordnungRechtzeitig` und Briefwahl (8 und 9), `verbesserungsfristEnde` (+3), `abstimmung` (500/500 nein, 501/500 ja), `engereWahl` (1 000 000 gleich, 1 000 001 vorn), `anfechtungRechtzeitig` (24. und 25. Oktober 2022), `rueckerstattung`, `unterstuetzungen` (5 999 Auftrag, 6 000 ja).
* **Rundung**: keine Division und keine Prozentsätze in den Definitionen; keine Rundungsfalle.
* **`platz`** (§ 18): durchgerechnet für [40,30,30], [40,40,20], [40,40,40], [50,30,30], [40,30,25,25], [30,30,30,10], [40,30,20,10], [40,30,30,20]. Ergebnisse (sicher, los, ausgeschieden) stimmen. Die Lesart ist im Docstring markiert.
* **`zweiterWahlgang`**: vierter Sonntag (25. 4. 2027 zu 23. 5. 2027), fünfter Sonntag (26. 10. 2026 zu 29. 11. 2026, 34 Tage), 28 bis 34 Tage allgemein.
* **Wochentage und Tageszahlen** (alle geprüft): 23. 4. 2034 Sonntag; 15. 3. Mittwoch; 16. 3. Donnerstag; 19. 3. Sonntag; 20. 3. Montag; 21. 5. Sonntag; 24. 5. Mittwoch; 31. 5. Mittwoch; 2. 6. Freitag; 2. 5. Dienstag; 25. 4. 2027 Sonntag; 3. 5. 2027 Montag; 4. 5. 2027 Dienstag; 23. 5. 2027 Sonntag; 17. 10. 2022 Montag; 24. 10. 2022 Montag; 28. 10. 2022 Freitag; 1. 6. 2016 Mittwoch; 8. 6. 2016 Mittwoch; 3. 12. 2026 Donnerstag; 6. 12. 2026 Sonntag; 7. 12. 2026 Montag; 26. 10. 2026 Montag; 29. 11. 2026 Sonntag; 14. 5. 2028 Sonntag. Alle korrekt. Die Fristen 37, 34 und 31 Tage mit den Abständen 3 und 6 stimmen.
* **Ergebnistypen**: keine Bool-Voreinstellungen in den Strukturen; `gewaehlt` gibt `none` für „keine Mehrheit, es folgt die engere Wahl“; `Abstimmung.nichtGewaehlt` ist mit „was dann folgt, bildet das Modell nicht ab“ ausgewiesen; `Engere.wiederholen` und `Platz.los` sind eigene Konstruktoren; die Anfechtungsrolle ist ohne Voreinstellung.
* **Fragen**: alle sechs Antworten beginnen mit „Nein“. Die Begriffe sind die des Gesetzes (Briefwahl, engere Wahl, Kostenbeitrag, Unterstützungserklärungen). Sechs Fragen liegen im Rahmen von PAKET.md (3 bis 6); AGENTS.md nennt 2 bis 4. Die beiden Dokumente widersprechen sich, das ist kein Fehler dieses PR.
* **Fall**: Ablauf und Ergebnisse stimmen mit den Lean-Werten überein (bis auf Fund 13). Beteiligte heißen Wahlwerberin A bis Wahlwerber D; keine Privatpersonen. Die fehlende Fallnummer folgt der Regel „Fall ohne selbst vergebene Nummer“ (CONTRIBUTING.md; Nachtrag im ersten Review).
* **Spannungen-Format** (Art, Wortlaut mit RIS-Nummern, Rechtsprechung, Modell mit Beispielsatz): vollständig, Felder durch Leerzeilen getrennt.
* **Befundnamen**: alle in Backticks genannten Bezeichner (`waehlbar_dann_achtzehn`, `hoechstens_zwoelf_jahre`, `verschiebung_grenzen`, `anfechtung_legitimation`, `vfgh_wi11_2022`, `vfgg_wortlaut_anders` u. a.) existieren als Deklaration. Die Aussagen, die sie belegen, stimmen, soweit nicht in den Funden 1, 4, 9 und 11 anders vermerkt.
* **Integration**: `build.py` (BPraesWG in `THEMA_GESETZ` Gruppe 7; `Bundespraesidentenwahl` in `FRAGEN_GRUPPE` 7); `AustrianLawLean.lean` importiert die vier neuen Module; `stand.json` führt die zitierten Normen mit Dokumentnummern; die Judikatur-Einträge tragen den RIS-Namen `BundespräsidentenwahlG 1971`. Die leere `gesichtet`-Liste entspricht dem Stand von `integrieren.py`.
* **Verbotene Tokens und Namen**: im Diff keine `sorry`, `axiom`, `native_decide`, `#exit`, `debug`; kein deutsches `-/` in Kommentaren; keine Namen von Privatpersonen (auch nicht aus den Quellen übernommen); Dateinamen ohne Umlaut.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Jeder Fund wurde zuerst an der Quelle geprüft. Offline lagen dafür vor: die Gesetzestexte der RIS-Abfrage vom
11. 12. 2026, die vollständigen Rechtssatztexte derselben Abfrage einschließlich der Volltextsuche „Bundespräsidentenwahl“ (WI-9/98, WI-11/98 und der
Leitsatz von WI-15/92 stehen dort im Wortlaut; der Reviewer hatte diese Texte nicht) und die Volltexte von
WI11/2022, WI9/2022, WI10/2022 und WI6/2016 auf vfgh.gv.at. Die Zitate aus den Rechtssätzen stehen alle wörtlich in
diesen Texten (Skriptvergleich).

| Fund | Erledigung |
|---|---|
| 1 | Übernommen, aber nicht Klasse 1: Modell und Fall setzen das Fristende auf den Sonntag, der Befund nannte den AVG nur als Gegensatz. Missverständlich war die Form. Im Befund steht jetzt § 123 Abs 1 NRWO mit Satz 3 (die Behörde hat vorzusorgen, dass ihr die Behebung auch am Sonntag zur Kenntnis gelangen kann). Der AVG heißt jetzt ausdrücklich „zum Vergleich, gilt hier nicht“. Satz 3 steht im Zitat des Kopfes. |
| 2 | Übernommen. Neuer Titel der Spannung: „WI11/2022 rechnet ihn nach § 123 Abs 2 NRWO ein, § 35 Abs 2 VfGG rechnet ihn nicht ein“. Der Rechtssatz WI6/2016 steht mit Zitat in Kopf und Spannung, dazu der Volltext Rz 128 (über § 35 Abs 1 VfGG gilt § 125 Abs 2 ZPO für das Ende der Wochenfrist; zu Postlauf, § 35 Abs 2 VfGG und § 123 NRWO sagt die Entscheidung nichts). Ebenso, dass WI11/2022 § 35 VfGG auch im Volltext nicht nennt. Im Befund steht „nach VfGH WI11/2022“. |
| 3 | Übernommen in anderer Form. Die Zuschreibung ist belegt: Der Leitsatz von WI-15/92 lautet „Zurückweisung … mangels Legitimation; Wahlvorschlag mangels Barerlag … zu Recht nicht veröffentlicht“, der von WI-9/98 „Zurückweisung … mangels Legitimation; Wertung des Wahlvorschlags als nicht eingebracht mangels Erlegung des Wahlkostenbeitrags“. Dazu kommt WI10/2022 (Volltext Rz 13 und 14). Die Leitsätze stehen jetzt wörtlich im Docstring von `anfechtung_legitimation`. |
| 4 | Übernommen. Bei `vfgh_wi11_2022` sind entschiedener Fall und Anwendung (die Grenze am 24./25. Oktober) getrennt; der Docstring sagt, dass die Regel in `anfechtungRechtzeitig` steckt. Die Wochenfrist hat jetzt eine Quelle: WI6/2016 Rz 128 (§ 125 Abs 2 ZPO über § 35 Abs 1 VfGG). Befund und Fall wie vorgeschlagen. |
| 5 | Übernommen (Annahme „jede gültige Stimme gilt einem Wahlwerber“ in Befund und Docstring; ebenso für zwei Wahlwerber). |
| 6 | Übernommen: Der letzte Satz von § 21 Abs 2 steht im Zitat und in der Spannung. |
| 7 | Übernommen: „Schluss aus dem Rechtssatz: … gleich wie viele Unterstützungserklärungen“. |
| 8 | Übernommen: „Nicht modelliert“ nennt den Auslöser und die neue Vorlage (§ 8 Abs 4 Satz 3 bis 6) sowie die Ergänzung (§ 8 Abs 5). Die Lesart „verschobener Termin = ursprünglicher Wahltag“ steht in Docstring und Befund. Dazu kommen §§ 2, 3, 8 Abs 2, 24a und 25. |
| 9 | Übernommen in anderer Form. `briefwahl_nach_anordnung` beweist jetzt zusätzlich, dass jede rechtzeitige Anordnung vor jedem Tag der Briefwahl liegt (∀ anordnung). Der Docstring sagt, dass das aus den Tageszahlen 8 und 9 folgt. |
| 10 | Übernommen (Docstring von `pruefung_ausgaenge`, mit Verweis auf `unterstuetzungen_grenze`). |
| 11 | Übernommen (Lesart und Annahmen in Frage 1). |
| 12 | Übernommen (`pruefen … = .nichtEingebracht .keinKostenbeitrag` in `frage_kostenbeitrag_nachzahlen`). |
| 13 | Übernommen: § 10 unter den Normen. Im Sachverhalt veröffentlicht die Behörde die Vorschläge für A, B und C; die Zeitpunkte für A (45. Tag, 10 Uhr) und D (40. Tag, 9 Uhr) stehen dort. Die Rolle des Vertreters von A wird aus `vorschlagA` berechnet. Die Briefwahl prüft der Fall beidseitig (1. und 2. Mai). |
| 14 | Übernommen („wurde nicht (vollständig) erfüllt“). |
| 15 | Übernommen (§ 42 Abs 1 NRWO in der Zeile von `site/module.md`). |
| „Braucht das RIS“ 1 bis 3 | Erledigt aus den Rechtssatztexten der Volltextsuche (siehe oben). Punkt 4 (WI6/2016) ist aus dem Volltext auf vfgh.gv.at erledigt. Punkt 5 bleibt offen: Rechtsprechung zu § 33 AVG im Verfahren nach dem BPräsWG wurde nicht gesucht. Das Modell wendet den AVG nicht an. |

### Lean-Review (dritter Reviewer, nur die Aussagen der Sätze)

Ein weiterer frischer Reviewer (anderes Modell) hat nur die Lean-Aussagen geprüft (leere Annahmen, bloße
Definitionsfolgen, Prosa über dem Satz). Er fand 0/9/12/6 Funde (Schwere 1 bis 4). Erledigung:

| Fund | Erledigung |
|---|---|
| 2.1 | Nicht übernommen. `hoechstens_einer_gewaehlt`, `wiederholen_genau_bei_gleichstand`, `abstimmung_wie_mehrheit`, `zweiter_wahlgang_sonntag`, `waehlbar_dann_achtzehn` und `zwei_wahlwerber_mehrheit` sind Aussagen für alle Eingaben mit eigenem Beweis (Listeninduktion, Monotonie des Lebensalters, Fallunterscheidung über den Wochentag). Sie entfalten nicht bloß eine Definition (`PAKET.md`: „`rfl`, oder sie folgen unmittelbar aus einer `def`“). `verschiebung_grenzen` und `haelfte_reicht_nie` sind Grenzsätze und heißen auch so. |
| 2.2 | Übernommen: `kostenbeitrag_nicht_verbesserungsfaehig` ist als ausgewiesen gekennzeichnet (die Rechtsprechung steckt in der Reihenfolge von `pruefen`). |
| 2.3 | Übernommen (wie Fund 4 oben). |
| 2.4 | Übernommen (wie Fund 3 oben). |
| 2.5 | Übernommen (wie Fund 9 oben). |
| 2.6 | Übernommen: neuer Satz `verbesserungsfrist_am_34_tag` verbindet `verbesserungsfristEnde` mit den Terminen (für jeden Wahltag). |
| 2.7 | Übernommen: Der Docstring von `entsprichtNachPruefung` sagt, dass `behoben` nach Ablauf der drei Tage festgestellt wird und die Funktion vorher nicht anzuwenden ist. |
| 2.8 | Übernommen: `rechtzeitig_jede_uhrzeit` (für alle Tage und Minuten). |
| 2.9 | Übernommen: `rechtzeitigNachVfGGWortlaut` ist als Lesart gekennzeichnet. |
| 3.1 | Übernommen: `waehlbar_staatsbuergerschaft_ausschluss`. |
| 3.2 | Übernommen: `zustimmung_verbesserungsfaehig`. |
| 3.3 | Übernommen: `.sonstige` und der veröffentlichte Vorschlag (für jeden Vorschlag) in `anfechtung_legitimation`. |
| 3.4 bis 3.12 | Übernommen wie Funde 12, 13, 5, 8, 11 des zweiten Reviewers, dazu die Vorbedingungen im Befund zu 5 999 Erklärungen und der AVG als „zum Vergleich“. 3.6: Der Vorlagezeitpunkt von D steht im Sachverhalt. |
| 4.1 bis 4.6 | Übernommen: `rueckerstattung_faelle` vollständig, Docstring `pruefung_ausgaenge`. `vfgh_wi12_2016` gilt jetzt für jedes Einlangen ab dem 2. Juli. Art 60 Abs 6 letzter Satz B-VG steht jetzt wörtlich im Kopf von `Wahlvorschlag.lean`. Mehrere Mängel: Der Docstring von `pruefen` nennt die Reihenfolge. Im Docstring von `waehlbar` steht der Hinweis zu § 41 NRWO. |

## Nachtrag: Entscheidungstexte und Paragraphenliste aus dem RIS (11. 12. 2026)

Offen waren noch (Abschnitt „Braucht das RIS“ und die Prüfung vor dem PR): die Liste aller Paragraphen des
BPräsWG, die übrigen nach § 24 BPräsWG anzuwendenden Bestimmungen der NRWO, angekündigte künftige Fassungen und
die Entscheidungstexte WI5/2016, WI12/2016, WI6/2022, WI14/2016 und WI-6/04. Gelesen auf der Webseite des RIS:
das ganze BPräsWG und die ganze NRWO in der Fassung vom 11. 12. 2026 und zum 1. 1. 2029 (BPräsWG, Art 60 B-VG,
§ 35 VfGG ohne Unterschied; in der NRWO nur § 52 Abs 6, nicht modelliert), die fünf Entscheidungstexte und die
Normsuche der VfGH-Judikatur zu §§ 17, 18, 20 und 21 BPräsWG.

Ergebnis: Ein Zitat war falsch zugeordnet. „Ausdrückliche und abschließende Regelung über die
Anfechtungslegitimation in §21 Abs2 BPräsWG“ ist der Rechtssatz zu WI14/2016; im Text von WI6/2022 kommt
„abschließend“ nicht vor. WI6/2022 steht jetzt mit seinem eigenen Text (Punkt 3.1: „allein auf Grund dieser –
gegenüber §67 Abs2 VfGG speziellen – Regelung (lex specialis) des §21 Abs2 BPräsWG zu beurteilen“). Das Ergebnis
des Modells ändert sich nicht. Alle anderen Zitate stehen wörtlich in den Texten. Die Köpfe nennen jetzt auch die
nicht modellierten §§ 10a, 10b, 25a bis 28 (§ 23 ist mit Ablauf des 30. Juni 2007 außer Kraft getreten) und die
§§ 12 Abs 6, 122, 125, 126 NRWO.

Diese Ergänzungen hat ein weiteres Modell gegen dieselben RIS-Texte geprüft: 3/0/7/1 Funde (Klasse 1 bis 4).

| Fund | Erledigung |
|---|---|
| 1, 2 (Klasse 1) | Übernommen. Der Satz über die NRWO-Bestimmungen ließ § 123 NRWO aus und behauptete, die Fristen „stehen im BPräsWG selbst“; nach WI11/2022 rechnet sie § 123 NRWO. Neu: § 123 NRWO ist die Rechenregel des Modells, §§ 122, 125, 126 NRWO regeln keine Frist. |
| 3 (Klasse 1) | Übernommen. § 28 Abs 16 setzt die geltende Fassung (BGBl. I Nr. 7/2023) mit 1. 1. 2024 in Kraft; der Kopf sagt das jetzt und nur, dass § 28 keine Übergangsregel für eine künftige Wahl enthält. |
| 4 | Übernommen: § 12 Abs 6 NRWO mit Liste der Termine, Bedingung und zweitem Satz wiedergegeben. |
| 5, 6, 7 | Übernommen: § 26b mit Überschrift und Abs 7, 8; § 25a als Ausschluss der Rechte nach Art 18 und 21 DSGVO; § 10a mit Wahlkartenwähler und elektronischem Abstimmungsverzeichnis. |
| 8, 9 | Übernommen: Die Normsuche der Webseite (Rechtssätze und Entscheidungstexte, 23 Entscheidungen zu § 21) steht getrennt von der Abfrage mit 21 Rechtssätzen; die jüngsten Entscheidungen sind genannt. |
| 10 | Übernommen: Docstring von `legitimation` ordnet Wahlwerber und Partei WI5/2016 zu, die Anfechtung im eigenen Namen WI6/2022. |
| 11 | Übernommen: „außer Kraft getreten“ statt „aufgehoben“. |
