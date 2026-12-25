# Review: PThG 2024, Ausbildung, Übergang, Berufsliste

Stand 25. Dezember 2026. Geprüft: `PsychThG/Eintragung.lean`, `PsychThG/Ausbildung.lean`, `PsychThG/AusbildungUebergang.lean`,
`Fragen/PsychotherapieAusbildung.lean` und das Prüfblatt. Verfahren: zuerst Gesetzestext, eigene Antworten zu den Fragen und
Grenztagen, dann der Vergleich. Keine Rechtsauskunft.

Grenztage und Frageantworten stimmen mit dem Wortlaut überein (§ 24 Abs 3, § 25 Abs 2 und 3, § 60 Abs 1 und 4, § 61 Abs 3, § 62,
§ 67), mit Ausnahme der Funde unten. Die Gegenbeispiele sind aus den Definitionen gelesen, nicht eigens in Lean ausgeführt.

## Klasse 1: falsches Ergebnis

**1. 300-ECTS-Studium wird bei der Eintragung in Fachausbildung nicht berücksichtigt.**
`PsychThG/Ausbildung.lean`, `eintragungFachausbildung`, `abschnittEins`, `abschnittZwei`.
§ 60 Abs 8: Für Absolventen eines Studiums der Psychotherapiewissenschaften mit mindestens 300 ECTS „entfallen bis 30. September
2030 die Voraussetzungen des § 10 Abs. 1 Z 1 und 2“.
Fall: ausländisches Studium mit 300 ECTS, aufgenommen, Stunden und Bestätigung vorhanden, Tag 1. 1. 2027, `Vorbildung` sonst leer.
Modell: `some false`. Gesetz: Die Voraussetzungen der Abschnitte entfallen, also einzutragen. `AusbildungUebergang.studiumErsetzt`
wird nirgends verwendet, und `Vorbildung` hat kein Feld dafür.

**2. Wer ohne Qualifikationsnachweis eingetragen werden darf, ist nach `berechtigt` sicher nicht berechtigt.**
`PsychThG/Eintragung.lean`, `berechtigt` (und `wiedereintragung`).
§ 62: Antrag bis 1. März 2039 „mit Ausnahme des Nachweises nach § 22 Abs. 1 Z 3“. § 25 Abs 2 Satz 2: statt des
Qualifikationsnachweises Ausbildungsnachweise nach altem § 17 Abs 2.
Fall: Absolventin eines alten Fachspezifikums, 2028 nach § 62 eingetragen (oder: aus der alten Liste gestrichen und nach § 25
Abs 2 Satz 2 wieder eingetragen, daher `altListe := false`), alles andere erfüllt, `qualifikation := false`, weil es kein
Abschlusszertifikat nach § 26 gibt. Modell: `some .nein`. Vorschlag: Das Feld oder ein zweites Feld erfasst die Übergangsnachweise;
wo der Wortlaut (§ 22 Abs 1 Z 3 nennt nur §§ 26, 27) Zweifel lässt, `.offen`, nicht `.nein`.

**3. Meldefälle nach § 60 Abs 7 bekommen „nicht einzutragen“.**
`PsychThG/Ausbildung.lean`, `eintragungFachausbildung` (Docstring: „ist einzutragen“).
§ 60 Abs 7: Wer zum 1. Oktober 2026 die Anteile des alten Fachspezifikums erreicht hat, ist zu melden und „in die Berufsliste
(Psychotherapie) gemäß § 23 Abs. 7 einzutragen“.
Fall: zwei Drittel Praktikum, je die Hälfte Selbsterfahrung und Theorie, kein Bachelor und Master nach § 10, nicht in einer
Fachgesellschaft „aufgenommen“ im Sinn des § 17. Modell: `some false`. `meldungNach60Abs7` gibt daneben `true`; nichts verbindet
beide, und weder Docstring noch Kopf nennen die Grenze.

## Klasse 2: erhebliche Lücke oder nicht markierte Lesart

**4. Vertrauenswürdigkeit ohne jeden Strafregisternachweis.** `Eintragung.lean`, `nachweiseVollstaendig`, `vertrauensnachweis`.
§ 24 Abs 4 Satz 1: Der Nachweis „ist durch Vorlage einer Strafregisterbescheinigung ... oder eines vergleichbaren Nachweises ...
zu erbringen“.
Fall: `vertrauensnachweis [] .ja .ja = .ja`, ebenso mit `[⟨6, 0, false⟩]` (Österreich). Der Kopf sagt, auf die österreichische
Bescheinigung werde nicht verzichtet; der Code verzichtet darauf.

**5. Wiedereintragung ohne Versicherung: sicheres „nein“ trotz § 24 Abs 2.** `Eintragung.lean`, `wiedereintragung`.
§ 24 Abs 2: Wird mit dem Antrag die Nichtausübung gemeldet, „kann ... auf den Abschluss einer Berufshaftpflichtversicherung
verzichtet werden“; § 25 Abs 2 verlangt die Nachweise nach § 22 Abs 1 Z 5 als Teil desselben Eintragungsantrags.
Fall: Wiedereintragung mit Nichtausübungsmeldung, `versichert := false`. Modell: `some .nein`. Richtig wäre höchstens `.offen`
(vgl. `ausstattungGenuegt`, das nicht eingebunden ist).

**6. „kann entfallen“ wird als sicher behandelt.** `Eintragung.lean`, `sprachnachweis`.
§ 24 Abs 5 Satz 2: „Der Nachweis der Sprachkenntnisse kann entfallen, wenn ...“.
Fall: nur Matura in deutscher Sprache ergibt `true`. Beim „kann verzichtet werden“ des Abs 2 gibt dasselbe Modul `.offen`. Entweder
ebenso, oder die gebundene Lesart im Docstring nennen.

**7. Umkehrschluss beim Prüfungsstoff.** `Ausbildung.lean`, `medizinIstPruefungsstoff`.
§ 18 Abs 3 Satz 2 sagt nur, für wen medizinische Inhalte „nicht Gegenstand“ der Prüfung sind.
Fall: `.andere` ergibt `true` („ist Prüfungsstoff“). Das steht an dieser Stelle nicht im Gesetz (Inhalt bestimmt die Verordnung).
Besser die Funktion als „ausgenommen“ formulieren oder `none` für die anderen.

**8. `@key p18/abs4` und der Docstring von `vorsitzKreisGross` behaupten mehr, als modelliert ist.** `Ausbildung.lean`.
§ 18 Abs 4: Veto der Vorsitzenden („hat ein Veto einzulegen, sofern sie bzw. er Grund zur Annahme hat ...“), Vertretung bei
Befangenheit nach § 7 AVG, Bestellung „auf die Dauer von fünf Jahren“.
Fall: Prüfung mit begründetem Veto: nichts im Modell; kein `@nicht-modelliert`. Der Docstring von `vorsitzKreisGross` beschreibt
die Fünfjahresdauer samt § 902 ABGB, die Funktion ist nur `n ≥ 20`.

**9. Weitere `@key`-Tags decken Stellen, die nur teilweise abgebildet sind.**
- `p10/abs1` an `abschnittEins`: Abs 1 enthält auch Z 3 (Fachausbildung, Teil nach Eintragung) und Z 4 (Approbationsprüfung).
- `p13/abs2` an `verhaeltnis`: nur die Zahl aus Z 3; theoretische Ausbildung, Versorgungseinrichtung, Selbsterfahrung,
  Schwerpunkt und Prüfung fehlen ohne `@nicht-modelliert`.
- `p27/abs4` an `lehrgangZulaessig`: Die zwei Voraussetzungen (Z 1, Z 2) der Ausgleichsmaßnahme und das Wahlrecht fehlen; die
  Bedingung selbst wird nie ausgelöst.
Fall zu § 27 Abs 4: wesentlich abweichende Ausbildung; das Modell kennt nur die Frage, ob 36 Monate zulässig sind.

**10. `angebotZulaessig` gibt vor 2025 sicher `false` und versteckt die Sechsmonatsfrist.** `AusbildungUebergang.lean`.
§ 61 regelt, was ab dem Übergang noch angeboten werden darf; für die Zeit davor galt das alte Gesetz.
Fall: `angebotZulaessig false true ⟨2024, 12, 31⟩ = false` für eine anerkannte Einrichtung. Besser `none`. Die Aufnahme „innerhalb
von sechs Monaten ab dem Tag der bescheidmäßigen Anerkennung“ (Abs 1 Z 2, Abs 2 Z 2) ist eine Zahl und steckt ungerechnet in
`anerkannt`, ohne `@nicht-modelliert`.

**11. Propädeutikum: vor 2025 Begonnene haben keine Voraussetzungsprüfung.** `AusbildungUebergang.lean`,
`propaedeutikumVoraussetzungenErfuellt`.
§ 60 Abs 2: „Ab Inkrafttreten ... darf“ das alte Propädeutikum nur absolvieren, wer handlungsfähig ist und die
Studienvoraussetzungen nachweist; Abs 3 nimmt Personen nach Abs 1 Z 1 nur von Z 2 aus.
Fall: 2024 begonnen, 2025 nicht handlungsfähig in Belangen der Berufsausübung: Modell `none`, Gesetz nein. Die Funktion nimmt den
Beginn, wo der Text auf das Absolvieren abstellt.

## Klasse 3: Formulierung und Benennung

**12. Frage „Herbst 2030“.** `Fragen/PsychotherapieAusbildung.lean`, `frage_propaedeutikum_herbst_2030`. § 60 Abs 1: „bis längstens
30. September 2030“. Antwort „Nein“; der Herbst beginnt aber vor dem 30. September, ein Abschluss am 25. 9. 2030 ist möglich. Der
Satz prüft nur den 1. Oktober. Frage auf „im Oktober 2030“ ändern oder die Antwort teilen.

**13. „im Modell ab dem 1. Oktober 2026“ steht nicht im Satz.** `frage_psychologie_bachelor`, `abschnittEins`, `abschnittZwei` haben
keinen Tag; der Kopf von `Ausbildung.lean` spricht von Funktionen mit Tag. Die Gleichstellung wird für jeden Zeitpunkt bejaht.

**14. Identische und inhaltsleere Funktionen.** `abschnitteEinsUndZweiGleichgestellt` gibt nur ein Feld zurück (`@key p10/abs3`;
die lit a bis d und Z 2 bis 6 sind nicht unterschieden). `bescheid` übersetzt eine `Wertung` in eine Zeichenkette und trägt
`@key p25/abs1`; keine Funktion setzt die „Voraussetzungen für die Eintragung“ aus § 24 (Zeugnisse, Alter, Sprache, Nachweise)
zusammen.

**15. § 16 Abs 1 Umkehrschluss.** `anrechnungZulaessig false .ja = .nein`. Der Text sagt „sind anzurechnen, wenn keine wesentlichen
Unterschiede“. Das Nein bei Unterschieden ist eine naheliegende, aber nicht genannte Lesart; im Docstring ausweisen.

**16. Drei Monate unverschoben.** `nichtAelterAlsDreiMonate`. Zeugnis vom 2. 10. 2026, der dritte Monat endet Samstag, 2. 1. 2027;
Antrag Montag, 4. 1. 2027: sicheres `false`. Der Kopf nennt die Lesart, nicht die Gegenlesart (§ 33 Abs 2 AVG); am Antrag hängt
eine Handlung, nach den Hausregeln dann eher `offen`, oder die Gegenlesart ausdrücklich nennen.

**17. § 17 Abs 1 Stunden.** Der Kopf sagt, die Zahl sei „nicht eindeutig“, aber nicht warum (RIS: „gleichwertige Art. 5 000
Stunden“). Die Ziffernfolge selbst ist eindeutig; zweifelhaft ist allenfalls ihre Plausibilität. Begründen und, wenn ein
Textfehler vermutet wird, nach AGENTS.md 8a behandeln.

**18. `wiederaufnahme` und `fortbildungFuerWiedereintragung` geben `.ja`.** Gemeint ist „§ 25 verlangt hier nichts (mehr)“, nicht
„darf wieder ausüben“ (Versicherung, Ruhen, Eintragung bleiben). `Besuch.einheiten` bedeutet zudem einmal Fortbildungseinheiten und
einmal Zehntel-ECTS des dritten Abschnitts; zwei Felder oder Typen wären sicherer.

## Klasse 4: Kleinigkeiten

**19.** `PsychThG/Pflichten.lean` führt § 24 Abs 1 bis 6 noch als `@nicht-modelliert`, obwohl `Eintragung.lean` Abs 2 bis 5 jetzt
mit `@key` trägt.

**20.** Noch nicht integriert: die drei Module stehen nicht in `AustrianLawLean.lean`, und `tools/stellen.py` meldet, dass die neuen
NOR-Nummern nicht im Stand stehen; ihre Stellen sind daher noch ungeprüft. Nach `tools/integrieren.py --eintraege` erneut laufen
lassen (vermutlich fehlen dann Zuordnungen, etwa § 24 Abs 1, 6, 7).

**21.** `einheitenSicher`: Besuch am 29. 2. 2028, Antrag am 28. 2. 2029 liegt sicher im letzten Jahr, wird aber durch die
Klemmregel als „am Jahrestag“ geführt. `meldungNach60Abs7` gibt bei Sollwerten 0 `true`.

## Prüfblatt

Nachgelesen: §§ 9, 23 und 65 (dazu 2, 12, 15). §§ 9 und 65 wirken auf kein Ergebnis. § 23: für die gerechneten Ergebnisse ohne
Wirkung, aber Abs 7 ist der Eintragungsweg aus Fund 3, und Abs 6 und 10 enthalten Zehnjahresfristen; „Datenkatalog“ ist zu knapp.
§ 15 Abs 1 („keine Wirkung: Anerkennung“) enthält mit der seit fünf Jahren aufrechten Eintragung der Lehrenden eine Zahl mit
Rechtsfolge. § 2 Abs 2 (Berechtigungsumfang nach ÄrzteG, Psychologengesetz und anderen bleibt unberührt) wäre als Grenze von
`berechtigt` einen Satz im Kopf wert.

Rechtsprechung: `judikatur "PThG 2024 §22" --gericht Vwgh` wiederholt, 0 Treffer, wie im Prüfblatt. Das Zitat zu
Ra 2023/11/0042 (L02) stimmt mit dem Rechtssatz überein.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `eintragungFachausbildung` wendet § 60 Abs 8 an (`studiumErsetzt`), Beispiele zu beiden Seiten des 30. September 2030. |
| 2 | Neues Feld `Person.ohneNachweisEingetragen` (§ 62, § 25 Abs 2 Satz 2): Ergebnis offen; als Wortlautfrage unter Spannungen. |
| 3 | Neues Feld `meldefallNach60Abs7`: einzutragen nach § 23 Abs 7, unabhängig von § 17 Abs 1. |
| 4 | Ohne jede Bescheinigung kein vollständiger Nachweis. |
| 5 | Versicherung bei Wiedereintragung mit gemeldeter Nichtausübung offen. |
| 6 | `sprachnachweis` ist eine Wertung, die vier Ausnahmen ergeben offen. |
| 7 | Medizinischer Prüfungsstoff für andere: offen. |
| 8 | Befangenheit in `kommissionZulaessig`, neu `bestanden` (Veto) und `bestellungLaeuft`. |
| 9 | `@key` auf Ziffern eingeschränkt (§ 10 Abs 1, § 13 Abs 2), Rest mit Grund als nicht modelliert; § 27 Abs 4 nur Höchstdauer. |
| 10 | `angebotZulaessig` gibt vor 2025 `none`; Sechsmonatsfrist als Teil der Eingabe `anerkannt` genannt. |
| 11 | § 60 Abs 2 knüpft an den Tag des Absolvierens; Beginn vor 2025 befreit nur von der Studienvoraussetzung. |
| 12 | Frage nennt den 1. Oktober 2030. |
| 13 | Antwort sagt, dass nur die Vorbildung geprüft wird. |
| 14 | Identitätsfunktion entfernt; `bescheid` hat einen eigenen Ergebnistyp. |
| 15 | § 16 Abs 1: bei Unterschieden offen. |
| 16 | Gegenlesart (Verschiebung) im Kopf genannt. |
| 17 | Kopf sagt nur, dass der Satz so nicht flüssig lesbar ist. |
| 18 | Docstring erklärt „ja“ und die Zehntel-ECTS. |
| 19 | Nicht geändert: `PsychThG/Pflichten.lean` nennt § 24 und § 53 Abs 1 weiterhin als nicht modelliert; offener Punkt für einen Nachtrag. |
| 20 | Integration und Stand-Einträge folgen mit diesem Beitrag; die Stellenprüfung läuft danach. |
| 21 | Sollwert 0 meldet nicht mehr; die Schaltjahr-Ecke bleibt (Klemmregel 29. Februar). |
