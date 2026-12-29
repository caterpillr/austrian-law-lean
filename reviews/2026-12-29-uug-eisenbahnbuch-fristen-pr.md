# Review vor dem PR: UUG (Schiene) und EisbuchG-Verfahrensfristen

Zweistufig: zuerst nur Gesetzestext und Fragen gelöst, dann mit dem Modell verglichen, erst danach das frühere Review gelesen. Ohne Lean-Build; alle Funde sind am Quelltext abgelesen.
Übereinstimmung: Zugkollision mit einem Todesopfer ist ein schwerer Unfall; 20/10 Jahre; Anmeldung am 13. 4. 2026 rechtzeitig; 42 Tage bis drei Monate; 30. 3. 2026 als letzter Verständigungstag.
UUG = `UUG/Sicherheitsuntersuchung.lean`, EB = `EisbuchG/Verfahren.lean`, Fragen = `Fragen/OeffisBahn1Rest.lean`.

## Klasse 1 (falsches Rechtsergebnis)

1. **EB `recursEnde`: die Unterbrechung 2020 fehlt.** Zustellung am 20. 3. 2020 ergibt ein Fristende Anfang April. Nach § 1 Abs 1 1. COVID-19-JuBG begann die Frist am 1. 5. neu und endete am 15. 5. 2020.
   Behebung: über `Grundlagen.GerichtsfristFruehjahr2020` rechnen (`unterbrochen zugestellt.toTag (ende (zugestellt.plusTage 14)).spaet`, dann ab 1. 5. 2020), mit Beispiel.
2. **Fragen `frage_bahn_weitergabe_strafe`: „Droht Ihnen … im Jahr 2020“ → „Ja“.** Heute droht für eine Tat aus 2020 keine Strafe mehr: Verfolgungsverjährung ein Jahr, Strafbarkeitsverjährung drei Jahre (§ 31 Abs 1 und 2 VStG; Hemmungen ausgenommen).
   Behebung: „im Dezember 2026“, `⟨2026, 12, 1⟩`; im Satz zusätzlich `∧ geldstrafeHoechstEuro = 20000`, denn die 20 000 Euro stehen derzeit in keinem Teil der Aussage.

## Klasse 2 (Prosa und Modell passen nicht, oder eine Bedingung fehlt)

3. **UUG Kopf, „Rechtsprechung“:** Das Bundesverwaltungsgericht wurde nicht abgefragt. Die Suche „Unfalluntersuchungsgesetz“ (BVwG, Entscheidungstexte) gibt 3 Treffer. W187 2271707-1 (1. 8. 2023) betrifft § 17: Die Mitteilung, keine Wiederaufnahme vorzunehmen, ist kein Bescheid, die Beschwerde wurde zurückgewiesen (Fall aus der Luftfahrt). W219 2003444-1 (31. 10. 2014) betrifft einen Antrag nach § 17 (Verfahren eingestellt). Der Satz „keine Entscheidung zu den Fristen der §§ 9, 17, 18“ ist um das Gericht und diese zwei Entscheidungen zu ergänzen; bei § 17 gehört dazu: kein Antragsrecht Beteiligter im Modell abgebildet.
4. **Fragen `frage_bahn_sonstiger_unfall`:** „die Sicherheit des Betriebes nicht offensichtlich berührt“ → „Nein“. § 5 Abs 3 nennt auch „oder das Sicherheitsmanagement“. Frage und Antwort: „weder die Sicherheit des Betriebes oder Verkehrs noch das Sicherheitsmanagement“. Ebenso der zweite Befund in UUG.
5. **UUG `untersuchungPflicht`:** § 9 Abs 2 Satz 3 und 4: Im Bereich Schiene „kann“ die Stelle entscheiden, ob sie einen Vorfall untersucht, der unter leicht veränderten Bedingungen zu einem schweren Unfall hätte führen können. Ist dabei eine neue Erkenntnis zu erwarten, sagt das Modell „ja“ (Satz 2 vor Satz 4), ohne diese Lesart zu nennen.
   Behebung: Eingabe `beinaheSchwer`; `schwer = .ja` → `.ja`; `neueErkenntnis = .ja` und `beinaheSchwer = .nein` → `.ja`; sonst `.offen`.
6. **UUG `aufbewahrungBis`, Docstring:** „die übrigen Akten über Vorfälle … haben keine Frist im Gesetz“. § 18 Abs 2: „Alle anderen Akten sind 10 Jahre aufzubewahren.“ Das erfasst nach naheliegender Lesart gerade die „anderen Akten über Vorfälle“ des Abs 1. Satz ersetzen: „Die Funktion rechnet nur Untersuchungsakten; für andere Akten über Vorfälle liegt nach Satz 2 eine Frist von 10 Jahren nahe.“
7. **UUG Kopf:** „Der Bereich Schiene ist hier vollständig“ ist falsch: §§ 6 bis 8, 9 Abs 4 bis 6, 14 (mindestens vier Wochen), 15 Abs 5 (Beweisverwertungsverbot), 16, 20 und 20a fehlen. Satz streichen.
8. **UUG `Geltung.militaerisch`:** Die Felder haben keine Docstrings. § 1 Abs 4 nimmt Vorfälle mit Heeresfahrzeugen nur aus, „wenn diese Vorfälle durch militärische Untersuchungskommissionen untersucht werden“. Das Feld so beschreiben (oder `heerVonMilitaerUntersucht`); die übrigen Felder ebenso.
9. **UUG `verstaendigungEnde`:** § 9 Abs 7 gilt nur, wenn eine Untersuchung **eingeleitet** wird. Das fehlt im Docstring und als Eingabe; ergänzen („`entscheidung`: Tag der Entscheidung, eine Untersuchung einzuleiten“).
10. **UUG erster Befund:** nennt Kollision und Entgleisung, `zug_toetung_genuegt` beweist nur die Kollision. Voraussetzung `ha : v.art ≠ .anderer`.
11. **EB zweiter Satz in „Befunde“ zum Widerspruch:** „nur dann, wenn zu spät, keine Zustimmung und zu verständigen“; `widerspruch_ja_nur_bei_spaeter_verstaendigung` beweist nur die erste Bedingung. Schluss verstärken: `verstaendigungRechtzeitig … = .nein ∧ z = .nein ∧ v = .ja`.
12. **EB `gesuchEnde19`:** Liegt `grundeinloesungEnde` vor der Wirksamkeit, gibt die Funktion ein Ende drei Monate danach (vor 1874). § 19 Abs 1 gibt dann sechs Monate ab Wirksamkeit. Behebung: `if Datum.lt grundeinloesungEnde wirksamkeit then gesuchEnde19Bereits else …`.
13. **EB `unberuecksichtigt`:** § 23 Abs 1 verlangt ein dingliches Recht, das „gegen die Besitzvorgänger der Unternehmung“ erworben wird; die Funktion sagt für jeden späteren Erwerb „ja“. Eingabe ergänzen oder die Voraussetzung im Docstring als Annahme nennen; Abs 2 (Wirkung, wenn die Aufnahme unterbleibt) unter „Nicht modelliert“.
14. **EB `anmeldungRechtzeitig`, COVID:** „war … gehemmt (… §§ 1 und 2; … nicht … gelesen, siehe Kopf)“. Im Kopf steht dazu nichts (die Erledigung des früheren Reviews ist insoweit nicht ausgeführt). § 1 Abs 1 ordnet eine **Unterbrechung** mit Neubeginn an, keine Hemmung, und ist im Repo belegt (`Grundlagen.GerichtsfristFruehjahr2020`). Wortlaut korrigieren, darauf verweisen, unter „Geltungsbeginn“ nennen.
15. **EB Stellenangaben:** § 23 ist modelliert, fehlt aber in der „Fassung:“-Angabe und in `stand/EisbuchG-10011186.json`; § 35 fehlt in der Angabe und in der Überschrift. „§ 23 (`NOR12144005`)“ und „§ 35 (`NOR12144017`)“ ergänzen, Stand-Eintrag für § 23 mit `tools/integrieren.py --eintraege`.
16. **EB „Nicht modelliert“:** §§ 1 bis 18 fehlen ganz, darunter Fristen: § 12 Abs 1 und 2 (drei Monate für die vorläufige Einlage) und § 16 Abs 2 (Edictalfrist drei Monate). Der Grund im Prüfblatt („1874 vorbei“) trifft § 12 Abs 2 nicht: Die Frist läuft ab der späteren Bestimmung der Bahnrichtung. Aufnehmen oder modellieren.

## Klasse 3

17. Ohne ein einziges Beispiel: `gilt`, `stoerung`, `schwererUnfallZum`, `entscheidungRechtzeitig`, `verstaendigungEnde`, `wiederaufnahmeRechtzeitig`, `wiederaufnahmeAnzuordnen`, `gesuchEnde19`, `gesuchEnde19Bereits`, `vorlageEnde35`, `gesuchEnde36`, `unberuecksichtigt`, `recursEnde`, der COVID-Zweig von `anmeldungRechtzeitig`. Die Datums- und Grenzfälle sind damit ungesichert.
18. UUG „Nicht modelliert“: Die Zwischenberichte nach § 15 Abs 3 („ist … jährlich ein Zwischenbericht zu erstellen“) sind eine Pflicht und stehen ohne Grund da.
19. EB `verstaendigungRechtzeitig`: „nie verständigt“ ist nicht ausdrückbar (§ 25 Abs 4 erfasst auch diesen Fall); im Docstring nennen.

## Klasse 4

20. UUG: Docstring `schwererUnfallZum` „die frühere Fassung ist nicht gelesen“ widerspricht dem Kopf („Gelesen sind inzwischen“). Im Kopf gehört zu § 17 `NOR40069557`, nicht nur `NOR40069558`.
21. § 15 Abs 4 Z 4 verweist auf „§ 9 Abs. 5“ (Staatsanwaltschaft). Das Strafverfahren steht seit der Neufassung 2020 in Abs 6; bis 2020 war es Abs 5. Mutmaßlicher Redaktionsfehler (Kandidat für `site/fehler`, Issue nur durch den Eigentümer).
22. Das Prüfblatt nennt `nachAnschlagErworbenFestgestellt`; die Funktion heißt `unberuecksichtigt`.

## Geprüft ohne Befund

Wortlaut-Zitate beider Köpfe gegen den Gesetzestext; `schwererUnfall`, `folgen`, `edictFristZulaessig`, `widerspruchFiktiv`, `verlaengerbar`, die übrigen Fragen; „keine Wirkung“ bei UUG §§ 4, 26 und 30. Rechtsprechung Justiz „Eisenbahnbuchanlegung“ (Entscheidungstexte): 0 Treffer.

## Erledigung

Geprüft gegen den Arbeitsstand am 29. 12. 2026, ohne Lean-Build und ohne RIS-Zugriff.

| Fund | Stand | Wo / Grund |
|---|---|---|
| 1 | behoben | `recursEnde` mit `GerichtsfristFruehjahr2020`, Beispiel |
| 2 | behoben | `frage_bahn_weitergabe_strafe`: Dezember 2026, 20 000 Euro in der Aussage |
| 3 | teilweise | BVwG-Entscheidungen genannt; das fehlende Antragsrecht Beteiligter bei § 17 nicht ausdrücklich |
| 4 | behoben | `frage_bahn_sonstiger_unfall`, Befund |
| 5 | behoben | `untersuchungPflicht` mit `beinaheSchwer` |
| 6 | behoben | Docstring `aufbewahrungBis` |
| 7 | behoben | Satz gestrichen; § 20a fehlt in der Aufzählung weiterhin |
| 8 | teilweise | Sammel-Docstring und Kommentar zu `militaerisch`; die Felder von `Geltung` haben keine Docstrings |
| 9 | teilweise | Bedingung im Docstring `verstaendigungEnde`; Bedeutung von `entscheidung` nicht beschrieben, keine Eingabe |
| 10 | behoben | `zug_toetung_genuegt` mit `v.art ≠ .anderer` |
| 11 | behoben | `widerspruch_ja_nur_bei_spaeter_verstaendigung` verstärkt |
| 12 | behoben | `gesuchEnde19` |
| 13 | behoben | Annahme im Docstring `unberuecksichtigt`; § 23 Abs 2 unter „Nicht modelliert“ |
| 14 | teilweise | Kopf und Docstring sagen „unterbrochen“; `anmeldungRechtzeitigOhneHemmung` spricht noch von Hemmung |
| 15 | teilweise | Kopf ergänzt; `stand/EisbuchG-10011186.json` hat keinen Eintrag § 23, Modultabelle ohne § 23 |
| 16 | behoben | §§ 1 bis 18 mit §§ 12 und 16 unter „Nicht modelliert“ |
| 17 | teilweise | Beispiele für `gilt`, `entscheidungRechtzeitig`, `unberuecksichtigt`, `recursEnde`; für die übrigen genannten Funktionen und den COVID-Zweig keine |
| 18 | offen | Zwischenberichte stehen weiter ohne Grund als „nicht modelliert“ |
| 19 | behoben | Docstring `verstaendigungRechtzeitig` |
| 20 | teilweise | `NOR40069557` im Kopf; Docstring `schwererUnfallZum` sagt noch „nicht gelesen“ |
| 21 | offen | Verweis in § 15 Abs 4 Z 4 nirgends festgehalten |
| 22 | offen | Prüfblatt (außerhalb des Repos) nennt noch `nachAnschlagErworbenFestgestellt` |

Nachtrag beim Zusammenbau: `wiederaufnahmeRechtzeitig` verschiebt die Höchstfrist nicht mehr still; fällt das rechnerische Ende auf einen arbeitsfreien Tag, ist der verschobene Tag `offen`.
