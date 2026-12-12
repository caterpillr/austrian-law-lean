# Semantisches Review vom 12. Dezember 2026: FLAG-Kalender, Familienbeihilfe und Fragen (PR-Stand)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3, und nach `AGENTS.md` Abschnitt 3 (Lesarten, ehrliche Ergebnistypen, Rechtsprechungssätze, Wortlauttreue) und Abschnitt 4 (Punkte 8 und 10), dazu `PAKET.md` „Häufige Fehler“. Die WMG-Dateien des Zweigs sind nicht geprüft.

## Gegenstand

* `AustrianLawLean/FLAG/Kalender.lean` (neues Modul, 465 Zeilen)
* `AustrianLawLean/FLAG/Familienbeihilfe.lean` (Änderungen: Kopf zu § 5 Abs 1, Rechtsprechungsabsatz, Befunde „Einkommen des Kindes“ und „Was ein weiteres Kind bringt“, „Nicht modelliert“ mit § 8 Abs 6a, neue Sätze und Beispiele ab `zuschlagSumme`, `kuerzung_grenze_beidseitig`)
* `AustrianLawLean/Fragen/Familie.lean` (vier neue Fragen am Ende)

## Werkzeuge und Prüfungen

* **Wortlaut der Normen (RIS, Fassung vom 12. 12. 2026, je Norm eine Abfrage):** § 2, § 5, § 8 und § 10 FLAG 1967. Die Beträge und Grenzen in § 8 Abs 2, 3, 4 und 8 und in § 5 Abs 1 (17 212 €) stimmen mit den Zitaten und mit dem Modell überein. Die Abfrage des § 8 mit Stichtag 1. 1. 2027 liefert dieselbe Dokumentnummer (`NOR40269646`), die Kopfangabe von `FLAG.Kalender` stimmt also.
* **`tools/zitate.py` über beide Dateien:** Alle Normzitate sind gefunden. Gemeldet werden zwölf Rechtsprechungszitate (Kalender Zeilen 38, 44, 49, 54, 55, 57, 125, 128; Familienbeihilfe Zeilen 59, 66, 71, 72). Das Werkzeug prüft nur Normtexte (AGENTS.md, Notizen zu `zitate.py`). Ich habe die Zitate Satz für Satz im RIS-Volltext nachgelesen (siehe unten); alle stimmen, bis auf die unten genannten Auslassungen. Die Zeilen 125 und 128 (Docstrings) sind Zitate aus 2601/77 und 95/08/0240 und ebenfalls geprüft. Zeile 59 (VwGH Ra 2023/16/0067) steht außerhalb des Diffs und ist nicht geprüft.
* **Rechtsprechung (RIS-Volltext):** `judikatur "FamLAG 1967 §10 Abs2" --gericht Vwgh --text` (37 Treffer, 10 gezeigt), `judikatur "FamLAG 1967 §5 Abs1" --gericht Vwgh --text` (58 Treffer, 10 gezeigt), `judikatur "FamLAG 1967 §2" --suchworte "Geburtstag"` (1 Treffer, 2601/77), `judikatur "FamLAG 1967 §10 Abs2" --suchworte "ex-post"`, `judikatur "AlVG 1977 §31" --suchworte "VORANGEHENDEN"` (95/08/0240, Volltext).
* **Lean:** Kein Build und keine Testdatei. Alle Rechnungen und Beispiele habe ich von Hand nachgerechnet (Zuwachstabelle, Kürzung und Wegfall, Monatszählung, Schaltjahr).

## Gesamturteil

Das Paket ist im Kern richtig. Ich habe keine verdrehte Ungleichung, keine falsche Rundungsrichtung und keine `Nat`-Falle gefunden. Alle Beträge (148 €, 171,80 €, 200,40 €, 138,40 €, die Geschwisterstaffel 8,60 bis 63,10 €, 189,20 € Erhöhung) und die Grenze 17 212 € stimmen mit dem RIS-Text der Fassung vom 12. 12. 2026 überein. Die Grenzen sind beidseitig abgesichert (16. und 17. Lebensjahr, Monatsgrenzen, 17 212/17 213 €, 19 616/19 617 €, 21 887/21 888 €, Kalenderjahr 2026/2027). Die Fragen 1 bis 4 beginnen mit Ja, Offen, Ja und Nein, wie es die Prüfregel verlangt, und stimmen mit ihren Sätzen überein.

Die Funde betreffen drei Stellen. Erstens beschreibt der Rechtsprechungsabsatz zu 95/08/0240 die Lage zu glatt: Der Rechtssatz sagt wörtlich, das Lebensjahr sei „mit Ablauf des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet“, und das trägt für einen am Ersten Geborenen den Vormonat; die „0,00 Uhr“-Passage betrifft das Fristende. Zweitens fehlt der nach AGENTS.md Abschnitt 4, Punkt 8 vorgesehene Eintrag „Spannungen“, obwohl der Rechtssatz selbst „anders“ zu 2601/77 sagt. Drittens ist der Befund zum Geschwisterzuschlag für Kinder, die nicht das erste sind, zu scharf formuliert: Die Schranke 138,40 € wird für ein weiteres Kind nie erreicht.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 6.**

## Geprüft ohne Fund

* **Normwortlaut:** `§ 5 Abs 1 Satz 1 und 2` (Familienbeihilfe Zeilen 30–35 und Kalender Zeilen 24–26) wörtlich. `§ 8 Abs 2, 3, 4, 8` (Familienbeihilfe Zeilen 36–52) wörtlich. `§ 8 Abs 6a` (Zeilen 132–135, erster Satz) wörtlich. `§ 10 Abs 2` (Kalender Zeilen 21–23) und `§ 10 Abs 3` wörtlich. `§ 2 Abs 1 lit b` und `lit h` (Auszüge) wörtlich, mit der Schreibweise „das 25 Lebensjahr“ wie im RIS.
* **Rechtsprechung, wörtlich geprüft und mit Geschäftszahl, Datum und ECLI richtig:** Ra 2023/16/0125 (28. 8. 2025, L01: Zitat wörtlich). Ra 2018/16/0003 (26. 4. 2018, L01: wörtlich). 2601/77 (29. 9. 1978, X01: wörtlich, Normen wie angegeben). 95/08/0240 (19. 3. 1996, X02: „Demnach ist das zweite Lebensjahr …“ und der Satz zum Fristende wörtlich, der Klammerverweis „anders E 29.9.1978, 2601/1977 … ergangen zu § 5 Abs 1 FamLAG“ wörtlich). 2011/16/0086 (29. 9. 2011, X06: „ist für die Antwort … anzustellen“ wörtlich). Ro 2021/16/0003 (20. 4. 2023, J03: die drei Bruchstücke wörtlich). Ra 2018/16/0003 wird in Ra 2022/16/0025 und Ra 2022/16/0035 als Stammrechtssatz angeführt, das Zitat im Modul stammt aber aus dem Rechtssatz L01 selbst.
* **Richtung der Ungleichungen:** `altersgrenzeImMonat` (`k ≤ vollendungsmonat`, Monat der Vollendung zählt noch), `stufenalter` (Stufe ab `vollendungsmonat ≤ k`), `nachJahrDerVollendung` (`jahr` liegt nach dem Vollendungsjahr), `kuerzung_bis_grenze_null` und `kuerzung_grenze_beidseitig` (17 212 € keine Kürzung, 17 213 € ein Euro), `mehr_einkommen_nie_mehr_beihilfe` (`e ≤ e'` gibt `f(e') ≤ f(e)`), `hoechstens_ein_euro_je_euro` (`f(e) ≤ f(e+1) + 100`; die Subtraktion in Cent kann bei Beihilfe unter der Schwelle nichts abschneiden), `wegfall_genau_ab_grenze` (Aufrundung `(jb + 99) / 100` ist die richtige Richtung), `zuschlag_monoton`, `zuschlagSumme_monoton`.
* **Zahlen (von Hand nachgerechnet):** Zuwachstabelle 17,20 / 46,10 / 65,10 / 66,10 / 65,90 / 181,30 / 63,10 (`zuwachs_tabelle`, `zuwachs_ab_sieben`). `zuwachs_nicht_gleichmaessig`: Index 5 ist das sechste Kind (65,90 €), Index 4 das fünfte (66,10 €), das stimmt mit dem Docstring. Kürzung: 19 616 € ergibt 2 404 € Kürzung und 80 Cent Rest, 19 617 € ergibt null. Erheblich Behinderte (12 · 389,60 € = 4 675,20 €): 21 887 € ergibt 20 Cent, 21 888 € ergibt null (`wegfallsgrenzeEuro` mit Aufrundung 4 676 €). Sechs 12-Jährige plus Neugeborenes: 319,70 € Zuwachs. Frage 4: 6 · 43,40 − 5 · 38,90 = 65,90.
* **Monatszählung:** `monatsnummer` ist lückenlos, `monatVon_vortag` stimmt auch am 1. Jänner. Schalttag: 29. Februar 2016 ergibt 28. Februar 2026 (`neunundzwanzigster_februar`). `altersgrenze_monate`: 24 · 12 = 288, also 289 Monate einschließlich beider Enden, und 288 nach `mitAblaufVortag` bei Geburt am Ersten (Monatsbeispiele nachgerechnet).
* **Beidseitigkeit der Schwellen:** Alter 3 und 10 (`stufenwechsel`, beide Lesarten), Alter 19 (`stufenwechsel`, Kürzungsjahr `kuerzungsjahr_erster_jaenner`), Alter 24 (`altersgrenze_letzter_monat`, Beispiel 15. Mai 2002; Frage 2), Alter 25 bei lit h (`lesarten_erster_maerz`), Kürzungsgrenze (`kuerzung_grenze_beidseitig`), Wegfall (`wegfall_genau_ab_grenze`, Beispiel), Zuwachs ab dem siebenten Kind.
* **Ehrliche Ergebnistypen und Defaults:** Kalender.lean hat keine Wertung, keine Bool-Voreinstellung und keine Struktur. Die neuen Sätze in Familienbeihilfe.lean fügen keine `Bool := …` hinzu. `altersgrenzeImMonat` ist als berechnete Tatsache und nicht als Wertung gebaut.
* **Fragen:** Anfang mit Ja, Ja, Offen, Nein, wie gefordert. Die Frage 2 nennt beide Lesarten und die Annahmen (Berufsausbildung, Studienzeit, keine Verlängerung nach lit g, i, j, k). Die Frage 2 Theorem deckt beide Lesarten für 1. März 2002 und 2. März 2002 ab.
* **Frühere Erledigung (Fund 1, 3, 4, 5, 6, 8 und Hinweis):** Siehe Abschnitt „Erledigung des früheren Reviews“.

## Die Funde

### Klasse 3: Überzogene Behauptungen und fehlende Kennzeichnung

**1. Der Rechtsprechungsabsatz zu 95/08/0240 gibt den Rechtssatz nur halb wieder, und die Lesart stützt sich auf einen Zirkelschluss** (`AustrianLawLean/FLAG/Kalender.lean`, Rechtsprechung Zeilen 53–58; Lesarten Zeilen 62–68; Docstring von `Vollendung.amGeburtstag` Zeilen 124–126)

* *Behauptung (Zeilen 55–58):* Der Rechtssatz lasse „die Frist … um 0,00 Uhr … enden, also zu Beginn des Geburtstags“, und 2601/77 sei „abweichend“. „Abweichend ist nur der Tageszeitpunkt (Beginn oder Ende des Geburtstags); beide Zeitpunkte liegen im Monat des Geburtstags.“ Zeilen 67–68: das Modell rechne nach `amGeburtstag`, „das trägt 2601/77 … und ebenso das ‚0,00 Uhr‘ in 95/08/0240“.
* *Gesetz beziehungsweise Rechtssatz (RIS, 95/08/0240, JWR_1995080240_19960319X02):* Der Vollendungssatz lautet: „Demnach ist das zweite Lebensjahr des Kindes mit Ablauf des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet.“ Die „0,00 Uhr“-Passage steht im Satz davor und betrifft das Fristende: „die Frist daher um 0,00 Uhr des nach § 902 Abs 2 ABGB errechneten letzten Tages endet“. Bei einem am 1. März Geborenen ist der Vortag der 28. Februar, also liegt die Vollendung nach dem Wortlaut im Februar. 2601/77 (RIS, X01) sagt dagegen: „Ein Lebensjahr wird am Geburtstag vollendet“. Die beiden Entscheidungen weichen also bei der Vollendung um einen Tag ab, nicht nur im Tageszeitpunkt. Der Rechtssatz 95/08/0240 selbst markiert 2601/77 als „anders“.
* *Warum das Problem ist:* Die Aussage „beide Zeitpunkte liegen im Monat des Geburtstags“ setzt genau die Monatszuordnung voraus, über die gestritten wird. Sie ist deshalb keine Feststellung aus den Entscheidungen. Die Lesart selbst ist richtig als Lesart ausgewiesen (Zeilen 69–74, Docstring `Vollendung.mitAblaufVortag`). Der Absatz über den Rechtssatz dagegen widerspricht dem Wortlaut. Der Wortlaut von 95/08/0240 stützt eher die Gegenlesart; die Wahl von `amGeburtstag` trägt nur 2601/77 (als Anwendung).
* *Vorschlag:* Im Rechtsprechungsabsatz den Vollendungssatz von 95/08/0240 wörtlich nennen und ausdrücklich sagen, dass er für einen Geburtstag am Ersten zum Vormonat führt. Den Satz zum Fristende als eigenen Punkt führen, nicht als Stütze der Vollendungsregel. Die Abweichung als „ein Tag bei der Vollendung“ beschreiben. Im Abschnitt „Lesarten“ `amGeburtstag` auf 2601/77 (Anwendung) stützen und `mitAblaufVortag` auf den Wortlaut von 95/08/0240 (Analogie zum AlVG). Der Satz „beide Zeitpunkte liegen im Monat des Geburtstags“ entfällt. Die Modellwahl bleibt, sie wird nur ehrlich begründet.

**2. Der Eintrag „Spannungen“ fehlt, obwohl ein Höchstgericht ausdrücklich abweicht** (`AustrianLawLean/FLAG/Kalender.lean`, Kopf; Abschnitt „## Spannungen“ fehlt; `AGENTS.md` Abschnitt 4, Punkt 8; `site/build.py`, Seite „Spannungen“)

* *Behauptung/Lage:* Der frühere Review hatte den Abschnitt „Spannungen“ entfernt, mit der Begründung, die beiden Entscheidungen gingen für den Monat nicht auseinander („beide Zeitpunkte liegen im Monat des Geburtstags“). Der Rechtssatz 95/08/0240 sagt aber selbst „anders E 29.9.1978, 2601/1977 …“.
* *Regel:* AGENTS.md Abschnitt 4, Punkt 8 verlangt einen Eintrag „Spannungen“, wenn „Gerichte verschieden entscheiden“. Das ist hier der Fall (Art: Höchstgericht; Wortlaut 95/08/0240 gegen 2601/77). Die Begründung, sie gingen nicht auseinander, ist aus Fund 1 falsch.
* *Vorschlag:* Einen Abschnitt „## Spannungen“ mit Titel als Aussage, etwa „Vollendung am Geburtstag oder mit Ablauf des Vortags“, nach dem Muster aus AGENTS.md führen: Art „Höchstgericht“, Wortlaut 95/08/0240 („mit Ablauf des dem zweiten Geburtstag VORANGEHENDEN Tages vollendet“) und 2601/77 („am Geburtstag vollendet“), Modell mit Verweis auf `lesarten_erster_maerz` und `kuerzungsjahr_erster_jaenner`. Damit erscheint der Befund auf der Seite „Spannungen“. Das ist kein Beleg, dass das Modell falsch rechnet; es ist die Feststellung, dass zwei Entscheidungen verschieden lauten.

**3. „Die Schranke ist scharf“ gilt nur für das erste Kind, nicht für ein weiteres** (`AustrianLawLean/FLAG/Familienbeihilfe.lean`, Befund und Satz `weiteres_kind_mindestens`, Zeilen 265–273)

* *Behauptung (Zeilen 265–269):* „Jedes weitere Kind erhöht den Monatsbetrag um mindestens 138,40 €, den kleinsten Betrag nach § 8 Abs 2 (lit a). Die Schranke ist scharf: Ein Neugeborenes als erstes Kind bringt genau 138,40 €.“
* *Rechnung:* Für ein weiteres Kind (Liste `ks` nicht leer) ist der Zuwachs `zuschlagZuwachs ks.length` nie kleiner als 17,20 € (Tabelle in `zuwachs_tabelle`; das kleinste Glied ist der Schritt vom ersten zum zweiten Kind). Der Zuwachs des Monatsbetrags ist also mindestens 138,40 € + 17,20 € = 155,60 €, und das ist scharf (Neugeborenes zu einem 12-Jährigen). Die Schranke 138,40 € wird für ein weiteres Kind nie erreicht. Gegenprobe: `monatsbetrag [⟨0,false⟩, ⟨12,false⟩] − monatsbetrag [⟨12,false⟩] = 32740 − 17180 = 15560` (Cent). Scharf im Sinn des Docstrings ist die Schranke nur für `ks = []`.
* *Vorschlag:* Den Satz `weiteres_kind_mindestens` nur für das erste Kind scharf nennen (oder nach `ks = []` trennen) und einen zweiten Satz `weiteres_kind_mindestens_zu_zweit` ergänzen: `ks ≠ [] → monatsbetrag ks + 15560 ≤ monatsbetrag (k :: ks)`, mit dem Beispiel oben. Im Befund steht dann: 138,40 € mindestens, für das erste Kind genau, für jedes weitere mindestens 155,60 €. Der Befund „um mindestens 138,40 €“ in Zeile 263 bleibt wahr, ist aber für ein weiteres Kind zu schwach.

### Klasse 4: Kleinere Unschärfen

**4. Kopfangabe „Fassung … 4. Dezember 2026“ ist veraltet** (`AustrianLawLean/FLAG/Familienbeihilfe.lean`, Zeile 4)

* Der Kopf nennt die Fassung vom 4. Dezember 2026; die neuen Zitate und Judikatur stammen vom 12. Dezember 2026 (`Kalender.lean`, Zeile 7). Der Wortlaut ist derselbe, nur die Angabe hinkt.
* *Vorschlag:* „geltende Fassung am 12. Dezember 2026“.

**5. Der Absatz „Nicht modelliert“ zu § 8 Abs 6a gibt den Satz unvollständig wieder und lässt offen, welche Kürzung gilt** (`AustrianLawLean/FLAG/Familienbeihilfe.lean`, Zeilen 132–135)

* Das Zitat stimmt wörtlich mit dem ersten Satz von § 8 Abs 6a. Der zweite Satz fehlt: „Wenn das Einkommen in einem nachfolgenden Kalenderjahr unter der in § 5 Abs. 1 festgelegten Grenze liegt, lebt der Anspruch auf die erhöhte Familienbeihilfe wieder auf.“ Für die Erhöhung ist das der Kern, weil die Regel jahresweise wirkt.
* Der Satz „Für diese Kinder fällt die Erhöhung … ganz weg; die Sätze zu § 5 Abs 1 gelten nur ohne diese Regel“ ist unklar. Die Kürzung nach § 5 Abs 1 Satz 2 trifft auch Kinder nach lit c weiterhin den Grundbetrag (§ 8 Abs 2). Nur die Erhöhung nach § 8 Abs 4 entfällt, und zwar für das Kalenderjahr, nicht dauerhaft.
* *Vorschlag:* Den zweiten Satz ergänzen und die Wirkung so fassen: „Für dieses Kalenderjahr entfällt die Erhöhung nach § 8 Abs 4 schon beim ersten Euro über der Grenze; der Grundbetrag nach § 8 Abs 2 wird nach § 5 Abs 1 weiter gekürzt. Der Sprung im Modell (Befund „Euro für Euro“) gilt deshalb nur ohne diese Regel.“

**6. Allgemeine Sätze ohne konkretes Beispiel** (Nicht-Leerheit, `AGENTS.md` Abschnitt 3.2 und 4.4)

* `AustrianLawLean/FLAG/Familienbeihilfe.lean`: `zuwachs_ab_sieben` (Zeile 232, für alle `n ≥ 7`; das Beispiel `zuwachs_nicht_gleichmaessig` hat nur `n` als Parameter); `mehr_einkommen_nie_mehr_beihilfe` (Zeile 471); `euro_fuer_euro` (Zeile 478); `hoechstens_ein_euro_je_euro` (Zeile 489). Die Befunde zu § 5 Abs 1 haben die Grenzen an Zahlen gezeigt, aber nicht die allgemeinen Sätze.
* `AustrianLawLean/FLAG/Kalender.lean`: `vollendungsmonat_formel` (Zeile 180), `altersgrenze_monate` (Zeile 357; das Beispiel zeigt die 289 Monate nicht als Zahl), `vollendungsjahr_formel` (Zeile 430; nur ein Beispiel am 1. Jänner 2004).
* *Vorschlag:* Je ein Beispiel mit konkreten Daten, etwa `zuwachs_ab_sieben 7 = 6310` (und `zuwachs_ab_sieben 8`); `euro_fuer_euro` und `hoechstens_ein_euro_je_euro` mit `jahresbeihilfe = 240480`, `e = 19616` und `e = 19617`; `altersgrenze_monate` mit `⟨2002, 5, 15⟩`: `vollendungsmonat … 24 = monatsnummer 2026 5`.

**7. Zwei Befunde sind aus den Definitionen unmittelbar folgend, ohne „ausgewiesen“** (`AustrianLawLean/FLAG/Kalender.lean`, `stufenwechsel`, Zeile 232; `AustrianLawLean/FLAG/Familienbeihilfe.lean`, `monatsbetrag_weiteres_kind`, Zeile 259)

* `stufenwechsel` folgt aus der Definition von `stufenalter` (Stufe ab `vollendungsmonat ≤ k`) und der geschlossenen Formel `vollendungsmonat_formel`; der Befund ist eine Rechnung, keine Aussage über das Recht. `monatsbetrag_weiteres_kind` folgt aus der Definition `zuschlagZuwachs` als Differenz von `zuschlagSumme`.
* *Vorschlag:* Im Docstring „ausgewiesen: folgt aus der Definition“ bzw. „Rechnung nach der Definition von …“ ergänzen, wie es bei `altersgrenze_letzter_monat` schon geschieht.

**8. Die Antwort „Nein“ in Frage 4 wird nicht als Satz bewiesen** (`AustrianLawLean/Fragen/Familie.lean`, `frage_beihilfe_sechstes_kind`, Zeilen 146–152)

* Die Frage fragt, ob das sechste Kind den Zuschlag stärker steigert als das fünfte. Die Antwort ist „Nein“ (65,90 € gegen 66,10 €). Das Theorem beweist aber nur drei Zahlenwerte (`zuschlagZuwachs 4 = 6610`, `5 = 6590`, `6 = 18130`); der Vergleich steht nicht im Satz.
* *Vorschlag:* `zuschlagZuwachs 5 < zuschlagZuwachs 4` als Teil des Theorems aufnehmen.

**9. Annahmen der Fragen 3 und 4 nicht vollständig genannt** (`AustrianLawLean/Fragen/Familie.lean`, `frage_beihilfe_einkommen_wegfall`, Zeilen 135–144; `frage_beihilfe_sechstes_kind`, Zeilen 146–152)

* Frage 3 nennt das „zu versteuernde Einkommen“ von 19 616 €. Nach § 5 Abs 1 Satz 4 bleiben bestimmte Bezüge außer Betracht (lit a bis e, etwa Entschädigungen aus einem anerkannten Lehrverhältnis). Die Frage soll sagen, dass das Einkommen nach diesen Ausnahmen gemeint ist. Dass das 19. Lebensjahr vor 2026 vollendet ist, folgt aus dem Alter 21, sollte aber dastehen.
* Frage 4 setzt voraus, dass alle fünf Kinder Familienbeihilfe bekommen (Anspruch auf jedes Kind). Das sollte in der Frage stehen; die Beträge gelten ohne erhebliche Behinderung, auch das ist zu sagen.
* *Vorschlag:* In Frage 3 „nach Abzug der Bezüge nach § 5 Abs 1 Satz 4 FLAG“; in Frage 4 „alle fünf Kinder erhalten Familienbeihilfe, keines ist erheblich behindert“.

## Erledigung des früheren Reviews

Ich habe den früheren Review (`reviews/2026-12-12-flag-familienbeihilfe-kalender.md`) erst nach meinen eigenen Funden gelesen. Stand der Erledigung im heutigen Zweig:

| Früherer Fund | Klasse | Stand heute |
|---|---|---|
| 1 (§ 8 Abs 6a, „Fallbeil“) | 3 | Erledigt. § 8 Abs 6a steht unter „Nicht modelliert“; Befund und Docstring von `hoechstens_ein_euro_je_euro` nennen den Vorbehalt; das Beispiel ist auf lit h beschränkt. Rest: siehe Fund 5 (unvollständiger Satz). |
| 2 (Lesart der Vollendung) | 3 | **Teilweise erledigt.** Die Lesart ist jetzt als Lesart des Modells ausgewiesen, und das ist richtig. Nicht erledigt: Die Begründung „beide Zeitpunkte liegen im Monat des Geburtstags“ ist falsch (Fund 1), und der Eintrag „Spannungen“ ist entfernt, obwohl 95/08/0240 „anders“ sagt (Fund 2). |
| 3 (19. Lebensjahr 2025) | 4 | Erledigt (Befund und Beispiel). |
| 4 (Frage 1 und 2: Konjunktionen) | 4 | Erledigt. Die vier Konjunktionen stehen im Theorem; Frage 2 nennt lit g, i, j, k. |
| 5 („kein Kind bringt mehr als das siebente“) | 4 | Erledigt in der Formulierung „mehr Zuschlag“. Neu: Fund 3 zur Schranke bei weiteren Kindern. |
| 6 (Frage 3: Geschwister) | 4 | Erledigt („einziges Kind“). Offen bleibt Fund 9 (Annahme zu § 5 Abs 1 Satz 4). |
| 7 (`site/befunde.md`) | 4 | Erledigt, soweit geprüft (der Absatz nennt die Lesart, den § 8 Abs 6a und die Analogie zum AlVG; `site/befunde.md` ist nicht Teil des Prüfauftrags). |
| 8 (Kalenderjahr bei 1. Jänner) | 4 | Erledigt (`jahresverlegung`, `jahr_vortag`, `vollendungsjahr_formel`, `nachJahrDerVollendung`, `kuerzungsjahr_erster_jaenner`). Ich habe die Formel nachgerechnet. |
| Hinweis (`zuschlag_monoton`) | – | Erledigt (Docstring „sinkt … nie“). |

Zur Behauptung des früheren Reviews, „`weiteres_kind_mindestens` ist scharf“, siehe Fund 3 oben.

## Erledigung

| Fund | Was geändert ist |
|---|---|
| 3.1 | `FLAG/Kalender.lean`, Rechtsprechung: Der Absatz zu 95/08/0240 sagt jetzt, dass der Vortag bei Geburt am Ersten im Vormonat liegt, zitiert den Zusatz „anders E 29.9.1978, 2601/1977 …“ vollständig und ordnet die Wendung „um 0,00 Uhr“ dem Fristende des § 31 AlVG zu; der Satz „beide Zeitpunkte liegen im Monat des Geburtstags“ ist gestrichen. „Lesarten“: `amGeburtstag` stützt sich nur auf 2601/77 (Anwendung), `mitAblaufVortag` auf den Wortlaut von 95/08/0240 (Analogie); dazu der Hinweis, dass die Konvention in `Grundlagen.Lebensalter` (`vollendetBisAblauf`, „bis zum 31. August“) zur Gegenlesart passt und das Modul für das FLAG davon abweicht. Docstrings von `Vollendung.amGeburtstag` und `Vollendung.mitAblaufVortag`, die Frage `frage_beihilfe_vierundzwanzig_am_ersten` und der Befund in `site/befunde.md` entsprechend. Die Modellwahl bleibt. |
| 3.2 | Neuer Abschnitt `## Spannungen` im Kopf von `FLAG/Kalender.lean` (Art: Gerichte; Wortlaut § 8 Abs 2 und § 10 Abs 2, beide Rechtssätze im Original, Verweis auf `lesarten_genau_am_ersten`, `lesarten_erster_maerz`, `kuerzungsjahr_erster_jaenner`). |
| 3.3 | `weiteres_kind_mindestens`: „scharf nur für das erste Kind“. Neu `zuwachs_mindestens` (ab einem Kind mindestens 17,20 € Zuschlag) und `weiteres_kind_zu_geschwistern` (`ks ≠ []`: mindestens 155,60 €, scharf), mit Beispiel an der Schranke (Neugeborenes zu einem Kind von 12 Jahren); Befund in `site/befunde.md` und Zeile in `site/module.md` ergänzt. |
| 4.4 | Kopf von `FLAG/Familienbeihilfe.lean`: Fassung 4. 12. 2026, § 5 Abs 1, § 8 Abs 6a und die Rechtsprechung zu § 5 Abs 1 am 12. 12. 2026 nachgelesen. |
| 4.5 | § 8 Abs 6a vollständig zitiert (auch der zweite Satz zum Wiederaufleben); Wirkung: Die Erhöhung entfällt für das Kalenderjahr, der Betrag nach § 8 Abs 2 wird weiter nach § 5 Abs 1 gekürzt. |
| 4.6 | Beispiele ergänzt: `zuschlagZuwachs 7` und `8` (`zuwachs_ab_sieben`); 18 000 und 18 001 € sowie 15 000 und 16 000 € (`mehr_einkommen_nie_mehr_beihilfe`, `euro_fuer_euro`, `hoechstens_ein_euro_je_euro`); 288 und 287 Monate mit konkreten Geburtsdaten (`vollendungsmonat_formel`, `altersgrenze_monate`); Kalenderjahr der Vollendung bei Geburt am 1. und 2. Jänner 2007 (`vollendungsjahr_formel`). |
| 4.7 | `stufenwechsel` und `monatsbetrag_weiteres_kind` als ausgewiesen gekennzeichnet (Rechnung aus den Definitionen). |
| 4.8 | `frage_beihilfe_sechstes_kind` beweist jetzt auch `zuschlagZuwachs 5 < zuschlagZuwachs 4`. |
| 4.9 | Frage 3 nennt die Vollendung des 19. Lebensjahres vor 2026 und das Einkommen ohne die Bezüge nach § 5 Abs 1 Satz 4 lit a bis e (der Vorschlag nannte keine Satzzahl; im RIS-Text ist die Aufzählung der vierte Satz); Frage 4 nennt, dass für alle fünf Kinder Beihilfe bezogen wird. Dass keines erheblich behindert ist, betrifft den Zuschlag nicht (§ 8 Abs 3 hängt nur an der Zahl der Kinder) und ist nicht ergänzt. |
| Hinweis zitate.py | Keine Änderung; zusätzlich stehen jetzt bei jedem Normzitat im Kopf von `FLAG/Kalender.lean` und bei § 8 Abs 6a die Dokumentnummern, und das Zitat aus § 5 Abs 1 im Docstring von `nachJahrDerVollendung` ist wörtlich berichtigt („das nach dem Kalenderjahr liegt, in dem …“). |

Keine Rechtsauskunft. Siehe README.
