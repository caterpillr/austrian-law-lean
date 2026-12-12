# Semantisches Review vom 12. Dezember 2026: Wählerevidenzgesetz 2018 (Eintragung, Berichtigung, Kosten, Fragen, Fall)

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md`
Abschnitt 3.

## Gegenstand

* `AustrianLawLean/WEviG/Eintragung.lean` (§§ 2, 3, 13 WEviG 2018)
* `AustrianLawLean/WEviG/Berichtigung.lean` (§§ 4, 6 bis 11, 13)
* `AustrianLawLean/WEviG/Kosten.lean` (§§ 14, 19)
* `AustrianLawLean/Fragen/Waehlerevidenz.lean`, `AustrianLawLean/Faelle/Waehlerevidenz.lean`

Nicht Gegenstand sind die noch nicht committeten Integrationsänderungen (`stand.json`, `site/module.md`, `site/befunde.md`,
`AustrianLawLean.lean`, `site/build.py`). Wo ein Fund dorthin durchschlägt, steht ein Hinweis.

## Prüfumfang

* **Wortlaut:** RIS-Texte vom 12. 12. 2026 (§§ 1 bis 19 WEviG 2018, Arbeitsdateien des Pakets), kein eigener RIS-Abruf. Alle
  Zitate in `„…“` der fünf Dateien habe ich maschinell (Leerzeichen normalisiert, `[…]` als Trenner) gegen diese Texte abgeglichen:
  Jedes Normzitat steht wörtlich im RIS-Text, auch die Anmerkung 1 zu § 14 Abs 1. Die Nicht-Treffer waren nur Suchbegriffe
  („Wählerevidenz Berichtigungsantrag“) und eigene Paraphrasen mit Auslassung.
* **Rechtsprechung:** VfGH WIV90/2020 und WIV2/2016 im Wortlaut der Arbeitsdateien. Beide Zitate stimmen wörtlich. Die
  Kennzeichnung als „Anwendung“ bzw. „Analogie“ ist vorhanden (zu Fund 4 siehe unten).
* **Daten:** Alle Wochentage in Modulen, Fragen und Fall habe ich mit Python `datetime` nachgerechnet. Alle stimmen, etwa
  10. 12. 2026 Do, 24. 12. 2026 Do, 26. 12. 2026 Sa, 28. 12. 2026 Mo, 20. 3. 2026 Fr, 3. 4. 2026 Fr (Karfreitag), 7. 4. 2026 Di,
  16. 3. 2036 So, 17. 3. 2036 Mo, 15. 3. 2042 Sa, 17. 3. 2042 Mo, 29. 12. 2026 Di, 12. 1. 2027 Di, 31. 12. 2027 Fr,
  31. 12. 2026 Do. Auch die Beträge stimmen: 6 400 000 × 54 = 345 600 000 Cent, 250 000 × 54 = 13 500 000 Cent,
  40 × 1228 / 1000 = 49,12, 40 × 1237 / 1000 = 49,48, 40 × 1238 / 1000 = 49,52.
* **Lean:** Die fünf Module bauen mit `--wfail` (22 Jobs). Getestet wurden 27 Mutanten in Kopien unter `/tmp` (siehe Abschnitt
  „Mutationstest“) und zwei Testdateien mit Gegenbeispielen und einem Gegensatz (siehe Fund 1 und Klasse 4).

## Gesamturteil

Die Übersetzung der Grundregeln ist sorgfältig:

* Die Voraussetzungen des § 2 Abs 1 und des § 3 Abs 1 gelten kumulativ.
* Die drei Stufen des § 3 Abs 1 und der Vorrang von Abs 1 vor Abs 2 stimmen.
* Die Zehn-Prozent-Schwelle ist richtig exklusiv („nicht übersteigen“), in beiden Richtungen und beidseitig abgesichert.
* Die kaufmännische Rundung ist richtig gerechnet.
* Die Fristen laufen über §§ 32, 33 AVG.

Keine Ungleichung ist verdreht.

Zwei Funde sind aber inhaltlich falsch. Der erste ist der hervorgehobene Befund „Inland und Ausland gleich außer am 1. Jänner“: Er
entsteht nur daraus, dass das Modell für zwei Wendungen desselben Gesetzes zwei verschiedene Konventionen zur Vollendung des
Lebensjahres verwendet. Der zweite ist der Befund, der mutwillige Berichtigungsantrag sei auch bei gerichtlicher Strafbarkeit zu
bestrafen: Er übersieht § 22 Abs 1 VStG. Der einzige Rechtsprechungssatz gilt nur kraft Konstruktion, und die Aussagen „keine
Rechtsprechung“ stützen sich auf Abfragen mit einer Normbezeichnung, die das RIS nach eigener Angabe des Moduls nicht führt.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 9.**

## Klasse 2: Direkte sachliche Widersprüche

**1. Der Neujahrs-Unterschied zwischen Inland und Ausland kommt aus zwei verschiedenen Alterskonventionen, nicht aus dem Gesetz**
(`AustrianLawLean/WEviG/Eintragung.lean`, `alterAusland` Z. 214, `inland_gleich_ausland_ausser_neujahr` Z. 252, `neujahr_geboren`
Z. 259, das `example` Z. 266 ff. „am 1. Jänner 2012 Geborene noch nicht“, Befund „Zwei Jahrgangsgrenzen, eine Linie“ Z. 70 ff.)

* *Beleg:* § 2 Abs 1: „vor dem 1. Jänner des Jahres der Eintragung das 14. Lebensjahr vollendet haben“. § 3 Abs 1: „das
  15. Lebensjahr im Jahr der Eintragung vollenden oder vor dem 1. Jänner des Jahres der Eintragung vollendet haben“.
* *Modell:* `vierzehnVorJahresbeginn` folgt der Konvention des Repositories, also VwGH 95/08/0240: Das Lebensjahr ist „mit Ablauf
  des dem … Geburtstag VORANGEHENDEN Tages vollendet“ (`vollendetAmAnfang`). Wer am 1. 1. 2012 geboren ist, hat danach das
  14. Lebensjahr mit Ablauf des 31. 12. 2025 vollendet und ist 2026 im Inland einzutragen.
  Das erste Glied von `alterAusland` prüft dagegen `(geburtstag geb 15).jahr == eintragung.jahr`, also das Kalenderjahr des
  Geburtstags selbst. Nach derselben Konvention vollendet aber, wer am 1. 1. 2012 geboren ist, das 15. Lebensjahr mit Ablauf des
  31. 12. **2026**, also „im Jahr der Eintragung“ 2026. Das Modell sagt für das Ausland 2026 „nein“.
* Der Docstring von `alterAusland` behauptet „für das zweite gilt dieselbe Lesart wie bei `vierzehnVorJahresbeginn`“. Für das erste
  Glied gilt stillschweigend eine andere, und der Abschnitt „Lesarten“ (Z. 86 ff.) erörtert nur § 2 Abs 1.
* *Gegenprobe in Lean* (Testdatei unter `/tmp`, grün). Mit der einheitlichen Konvention
  `alterAuslandKonsistent geb d := vollendetAmAnfang geb ⟨d.jahr + 1, 1, 1⟩ 15` (vollendet spätestens mit Ablauf des 31. 12. des
  Eintragungsjahres) gilt für jedes gültige Geburtsdatum
  `vierzehnVorJahresbeginn geb d = true ↔ alterAuslandKonsistent geb d = true`. In- und Auslandsregel fallen dann **ohne Ausnahme**
  zusammen. Ebenso fallen sie zusammen, wenn man beide Wendungen streng liest (vollendet erst am oder mit Ablauf des Geburtstags):
  Dann wird die am 1. 1. 2012 Geborene in beiden Fällen erst 2027 erfasst. Ein Unterschied entsteht nur aus der Mischung.
* *Mutant E1* (die einheitliche Konvention im Ausland) wird von `alterAusland_iff`, `neujahr_geboren` und dem Ausland-`example`
  getötet. Diese drei Sätze halten also genau die Mischung fest.
* *Zusätzlich im Repository widersprüchlich:* `VoBG.Eintragung.inWaehlerevidenz` (`AustrianLawLean/VoBG/Eintragung.lean`,
  Annahme 2) liest dieselben zwei Wendungen als „beides gleichbedeutend mit ‚Geburtsjahr höchstens Jahr minus 15‘“. Für die am
  1. Jänner Geborenen widersprechen sich jetzt zwei Modelle derselben Norm.
* *Folgewirkung:* Die Commit-Nachricht, der Befund im Kopf von `Eintragung.lean` und die neue (nicht committete) Zeile in
  `site/befunde.md` („nur wer am 1. Jänner geboren ist, wird im Inland ein Jahr früher erfasst“) tragen den Fehler weiter.
* *Vorschlag:* Das erste Glied von `alterAusland` mit derselben Konvention schreiben, etwa
  `vollendetAmAnfang geb ⟨eintragung.jahr + 1, 1, 1⟩ 15`, oder `alterAusland := vollendetAmAnfang geb ⟨eintragung.jahr + 1, 1, 1⟩ 15`,
  denn das zweite Glied ist dann darin enthalten. Danach:
  * `inland_gleich_ausland_ausser_neujahr` durch einen Gleichheitssatz `inland_gleich_ausland` ersetzen (Beweis wie oben).
  * `alterAusland_iff` auf „Jahrgang ≤ J − 15 oder Geburt am 1. 1. J − 14“ umstellen.
  * `neujahr_geboren` und das `example` anpassen.
  * Den Befund umschreiben: „Nach der Konvention des Repositories erfassen § 2 Abs 1 und § 3 Abs 1 genau dieselben Personen; die
    Grenze ist der 1. Jänner des Jahres J − 14.“ Der Abschnitt „Lesarten“ nennt dann beide Wendungen.
  * Den Widerspruch zu `VoBG.Eintragung.inWaehlerevidenz` auflösen, durch Angleichen oder durch eine ausdrücklich genannte Lesart
    dort.
  * Die Zeile in `site/befunde.md` neu fassen.

**2. „Der mutwillige Antrag ist auch dann zu bestrafen, wenn eine gerichtlich zu bestrafende Handlung vorläge“ übersieht
§ 22 Abs 1 VStG**
(`AustrianLawLean/WEviG/Berichtigung.lean`, `mutwillig_ohne_subsidiaritaet` Z. 322 mit Docstring, Befund Z. 89 bis 92, Docstring von
`strafeMutwillig`)

* *Beleg:* § 6 Abs 4 WEviG: „Wer offensichtlich mutwillig Berichtigungsanträge stellt, begeht eine Verwaltungsübertretung und ist
  von der Bezirksverwaltungsbehörde … zu bestrafen.“ Die Klausel des Abs 5 fehlt dort, das stimmt. § 22 Abs 1 VStG, im Repository
  wörtlich zitiert in `AustrianLawLean/EMRK/Doppelbestrafung.lean` (`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht
  anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die
  Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ § 6 Abs 4 bestimmt nichts anderes. Ihn vollzieht die
  Bezirksverwaltungsbehörde, also gilt das VStG. Die allgemeine Subsidiarität greift deshalb auch hier.
* *Tatsächlich bewiesen:* nur `strafeMutwillig .ja = .verwaltungsstrafe rahmenAntrag`. Das Modell hat für Abs 4 keinen Eingang
  „gerichtlich zu bestrafen“. Der Docstring macht daraus die Rechtsaussage, die Strafe sei „auch dann“ zu verhängen. Das ist falsch.
  Richtig ist nur die Wortlautbeobachtung, dass Abs 4 die Klausel nicht selbst enthält.
* *Gegenbeispiel:* Ein mutwilliger Berichtigungsantrag, der zugleich eine gerichtlich strafbare Handlung erfüllt (etwa wenn er
  Teil einer gerichtlich strafbaren Täuschung der Wahlbehörde ist; die Einordnung ist hier nur ein Beispiel für den Eingang,
  keine geprüfte Subsumtion). Nach § 22 Abs 1 VStG ist er nicht als Verwaltungsübertretung strafbar, das Modell gibt
  `.verwaltungsstrafe`.
* *Vorschlag:* `strafeMutwillig` bekommt einen Eingang `gerichtlichZuBestrafen` mit Verweis auf § 22 Abs 1 VStG. Der Satz wird zu
  einer Aussage über den Wortlaut umformuliert („die Klausel steht in Abs 5 und § 4 Abs 4 ausdrücklich, für Abs 4 folgt dasselbe
  aus § 22 Abs 1 VStG“). Der Befund wird gestrichen oder umgedreht: Im Ergebnis gilt die Subsidiarität für alle drei Tatbestände.
  § 22 VStG kommt in den Kopf, und der Fall kommt in `CORRECTIONS.md`, falls er vor der Korrektur veröffentlicht wird.

## Klasse 3: Überzogene Behauptungen

**3. „Keine Rechtsprechung“ zu §§ 3, 6 bis 10 und 14 stützt sich auf Abfragen mit der falschen Normbezeichnung**
(`AustrianLawLean/WEviG/Berichtigung.lean`, `## Rechtsprechung` Z. 61: „Zu §§ 6 bis 10 WEviG 2018 … fand sich im RIS keine
Entscheidung“. `AustrianLawLean/WEviG/Kosten.lean`, `## Rechtsprechung` Z. 41: „Zu § 14 WEviG 2018 gibt es im RIS keine
Entscheidung“. Sinngemäß auch § 3 in `Eintragung.lean`.)

* *Beleg:* Der Kopf von `Eintragung.lean` sagt selbst: „mit ‚WEviG 2018 §…‘ und ‚WEviG §…‘ je 0 Treffer, das RIS führt die Norm als
  ‚WählerevidenzG 2018‘“. Die Abfrageprotokolle des Pakets zeigen mit der RIS-Bezeichnung nur `WählerevidenzG 2018 §2` (VfGH,
  1 Treffer). §§ 3, 6, 10 wurden nur als „WEviG 2018 §…“ bzw. „WEviG §…“ abgefragt, § 14 gar nicht. Die Treffer null für VwGH,
  BVwG und LVwG zu „WählerevidenzG 2018 §2“ sind in den Protokollen nicht belegt (dort steht nur die VfGH-Abfrage).
  Gerade das BVwG entscheidet nach § 10 Abs 2 über die Beschwerden im Berichtigungsverfahren.
* *Regel:* SKILL.md 2.6: „‚Nicht gefunden‘ darf nie als ‚gibt es nicht‘ … erscheinen“.
* *Vorschlag:* `ris.py judikatur "WählerevidenzG 2018 §3"`, `"…§6"`, `"…§7"`, `"…§10"`, `"…§14"` mit `--gericht Bvwg|Vwgh|Vfgh`
  abfragen (sparsam, eine Abfrage je Norm und Gericht mit Treffern). Bis dahin heißt es „mit der Bezeichnung … nicht gefunden“
  statt „gibt es keine“.

**4. Der einzige Rechtsprechungssatz gilt kraft Konstruktion und bestätigt nur den Wortlaut**
(`AustrianLawLean/WEviG/Eintragung.lean`, `auskunftssperre_unerheblich` Z. 162, Beweis `rfl`; Befund „Die melderechtliche
Auskunftssperre ändert … nichts“. `Fragen/Waehlerevidenz.lean`, `frage_auskunftssperre`.)

* `Inlandsperson.melderechtlicheAuskunftssperre` wird von `eintragbarImInland` nie gelesen. Der Satz gilt deshalb für jedes
  denkbare Urteil und folgt schon aus der abschließenden Aufzählung in § 2 Abs 1. Nach AGENTS.md 3.2 („Urteile, die den
  Gesetzeswortlaut bloß bestätigen, gehören als Quelle in den Dateikopf, nicht als ‚Rechtsprechungssatz‘“) ist das kein
  Rechtsprechungssatz. Damit fehlt dem Paket der geforderte Rechtsprechungssatz (Mindestumfang, AGENTS.md 2 B.2).
* Das zitierte zweite Stück („für eine solche Ausnahme von der öffentlichen Einsicht keine gesetzliche Grundlage“) betrifft die
  öffentliche **Einsicht** (§ 5 WEviG, im Modell nicht modelliert), nicht die Eintragung. Direkt einschlägig wäre der Leitsatz der
  Entscheidung, den das Modul nicht zitiert: „Möglichkeit der rechtmäßigen Eintragung in das Wählerverzeichnis für Personen mit
  Hauptwohnsitz in Wien trotz melderechtlicher Auskunftssperre“.
* Über den Wortlaut hinaus geht eher die zweite Aussage des Rechtssatzes: Im Berichtigungsverfahren kommen die Regeln zur
  Meldeauskunft nicht zur Anwendung („denkunmöglich“), und maßgeblich ist der Hauptwohnsitz nach den Akten und dem
  Melderegisterauszug, nicht die Auskunft „keine Daten“.
* *Vorschlag:* Den Leitsatz zitieren. `auskunftssperre_unerheblich` als „Gesetzessatz, bestätigt durch VfGH WIV90/2020
  (Anwendung)“ ausweisen. Für einen echten Rechtsprechungssatz die Einsicht modellieren (§ 5 Abs 1: Einsicht in die Angaben des
  § 1 Abs 3, keine Ausnahme bei Auskunftssperre, Suchanfragen unzulässig) oder den Grundsatz „Melderegister statt Meldeauskunft“ im
  Berichtigungsverfahren als Parameter abbilden. Andernfalls im Kopf offen sagen, dass das Paket keinen Satz hat, der über den
  Wortlaut hinausgeht.

## Klasse 4: Kleinere Unschärfen

**5. Im Fall fallen Antrag und Eintragung auf denselben Tag, ohne dass das gesagt wird**
(`AustrianLawLean/Faelle/Waehlerevidenz.lean`, Sachverhalt Z. 19 „beantragt sie ihre Eintragung“, `mira_ausland` Z. 80 ff.)

* § 3 Abs 3 rechnet „vom Tag der Eintragung“. `mira_ausland` setzt den Tag des Antrags (15. 3. 2032) als Tag der Eintragung ein.
  Das Ende 17. 3. 2042 stimmt nur, wenn die Gemeinde am Tag des Antrags einträgt.
* *Vorschlag:* Im Sachverhalt „die Gemeinde trägt sie am selben Tag ein“ ergänzen oder einen späteren Eintragungstag nehmen und
  nachrechnen.

**6. `frage_weihnachten` fragt nach einem Antrag gegen eine Eintragung und nimmt einen Antrag auf Aufnahme an**
(`AustrianLawLean/Fragen/Waehlerevidenz.lean`, Z. 72 bis 77)

* Die Frage lautet „gegen die Eintragung meines Nachbarn einen Berichtigungsantrag gestellt“, ist also ein Streichungsantrag. Die
  Annahme lautet „Berichtigungsantrag zur Aufnahme einer Person (§ 7 Abs 1)“. § 7 Abs 1 spricht von den Personen, „zu deren
  Eintragung … ein Berichtigungsantrag gestellt wurde“. Das Modell unterscheidet die beiden Arten nicht.
* *Vorschlag:* Frage und Annahme angleichen. Sonst sagen, dass die Zwei-Wochen-Frist im Modell für beide Arten gleich läuft und
  welche Lesart von „zu deren Eintragung“ dahintersteht.

**7. Vier der sechs Fristfunktionen haben im Modul kein Beispiel; die Lesart zu § 11 Abs 2 ist ungetestet**
(`AustrianLawLean/WEviG/Berichtigung.lean`, `einwendungsfristEnde` Z. 137, `beschwerdegegnerVerstaendigungEnde` Z. 147,
`stellungnahmefristEnde` Z. 153, `streichungsVerstaendigungEnde` Z. 158)

* Mutanten B2 bis B5 überleben im Modul:
  * Bei § 11 Abs 2 zählt der Tag der Streichung mit (die im Kopf genannte Gegenlesart).
  * Stellungnahme drei statt zwei Wochen.
  * Verständigung des Beschwerdegegners drei statt zwei Wochen.
  * Einwendungen drei statt zwei Wochen (nur der Fall `antrag_fristen` würde das fangen).
* *Vorschlag:* je ein `decide`-Beispiel pro Funktion. Für `streichungsVerstaendigungEnde` zusätzlich ein Beispiel, das beide
  Lesarten von „ab dem Tage der Streichung“ gegenüberstellt (Ende am Wochentag der Streichung gegen den Tag davor).

**8. Die Reihenfolge der Lebensbeziehungen ist nur für Z 1, Z 2 und je ein Paar getestet**
(`AustrianLawLean/WEviG/Eintragung.lean`, `Lebensbeziehung.reihenfolge`, `eintragungsort` Z. 333, `geburtsort_vor_ehegatte` Z. 383)

* Mutanten E4 (Z 3/Z 4 vertauscht), E5 (Z 5/Z 6) und E6 (Z 6/Z 7) überleben. Der Befund „in der Reihenfolge des Gesetzes“ ruht für
  Z 3 bis Z 7 allein auf der Definition der Liste.
* Nicht ausgewiesen ist außerdem, was bei zwei Einträgen derselben Art gilt (etwa nächste Verwandte in zwei Gemeinden):
  `List.lookup` nimmt dann den ersten Eintrag im Antrag. Das Gesetz sagt dazu nichts.
* *Vorschlag:* ein allgemeiner Satz der Form „liefert `eintragungsort` die Beziehung `b`, so hat der Antrag keine in der Liste
  frühere Beziehung“, oder `decide`-Beispiele für jedes benachbarte Paar. Die Wahl bei gleichartigen Einträgen kommt unter
  „Lesarten“.

**9. Die kaufmännische Rundung ist am Gleichstand nie getestet**
(`AustrianLawLean/WEviG/Kosten.lean`, `neuerSatz` Z. 161, `rechenbeispiel` Z. 193, `neuerSatz_gleicher_index`)

* Mit Satz 40 und Basis 1000 ist 40 · a / 1000 = a / 25 nie genau x,5. Mutant K3 (halb **ab** runden:
  `(2·s·a + i − 1) / (2·i)`) besteht `rechenbeispiel` und ist auch mit `neuerSatz_gleicher_index` inhaltlich verträglich. Er fiel nur,
  weil der `rw`-Beweis syntaktisch nicht mehr passte.
* *Vorschlag:* ein Beispiel mit Gleichstand, etwa `neuerSatz 40 800 1010 = 51` (40 · 1010 / 800 = 50,5; mit `decide` in einer
  Testdatei bestätigt), dazu den Gegenwert 50 bei halb ab im Docstring nennen.

**10. „Das Gesetz regelt diesen Fall nicht“ übersieht § 3 Abs 6; eintragbar ohne Ort bleibt unverbunden**
(`AustrianLawLean/WEviG/Eintragung.lean`, `keine_anknuepfung_kein_ort` Z. 368, Docstring von `eintragungsort`, Befund „Reihenfolge der
Zuordnung“)

* § 3 Abs 6 Satz 3: „Sie haben einen Antragsteller in Kenntnis zu setzen, wenn sein Antrag nicht zur Eintragung in eine
  Wählerevidenz geführt hat.“ Das Gesetz rechnet also mit Anträgen ohne Eintragung. Wahr ist nur, dass es keinen Ersatzort nennt.
* Zugleich ergibt `eintragbarImAusland ⟨⟨2000,1,5⟩, true, true, false, true⟩ ⟨2026,6,1⟩ = true` bei
  `eintragungsort ⟨none, none, none, []⟩ = none`. Das Modell sagt „eintragbar“, ohne dass eine Gemeinde bestimmbar ist (in einer
  Testdatei bestätigt).
* *Vorschlag:* „das Gesetz nennt dafür keinen Ort; der Antragsteller ist nach § 3 Abs 6 zu verständigen“. Außerdem im Docstring von
  `eintragbarImAusland` sagen, dass die Eintragung zusätzlich einen Ort nach `eintragungsort` braucht, oder beides in einer
  Funktion mit Ergebnis `Option` verbinden.

**11. Zehnjahresfrist: Wiederholung nicht erwähnt, Monatsende bei „drei Monate vor“ ungeprüft**
(`AustrianLawLean/WEviG/Eintragung.lean`, `erklaerungsfristEnde`, `informationRechtzeitig` Z. 414, `## Nicht modelliert`)

* „spätestens **alle** zehn Jahre“ ist ein wiederkehrender Takt. Modelliert ist nur die erste Frist ab Eintragung. Ob die nächste
  ab der Erklärung oder ab der Eintragung läuft, sagt das Modell nicht, und `## Nicht modelliert` erwähnt es nicht.
* `informationRechtzeitig` rechnet „Information plus drei Monate ≤ Streichung“ mit der Klemmregel von `plusMonate`. Dadurch gilt
  `informationRechtzeitig ⟨2035, 8, 31⟩ ⟨2035, 11, 30⟩ = true` (31. 8. plus drei Monate wird zum 30. 11.), obwohl der Tag drei
  Monate vor dem 30. 11. der 30. 8. ist. Rückwärts gerechnet wäre die Information am 31. 8. verspätet. Die Lesart ist als Lesart
  gekennzeichnet, dieser Randfall aber nicht.
* *Vorschlag:* Beides in „Lesarten“ und „Nicht modelliert“ nennen und ein Beispiel am Monatsende ergänzen.

**12. Strafen: gerichtliche Strafbarkeit als `Bool`; § 10 Abs 3 fehlt in „Nicht modelliert“**
(`AustrianLawLean/WEviG/Berichtigung.lean`, `strafeUnwahreAngabe` Z. 288, `strafeZeWaeR`)

* Ob eine Handlung den Tatbestand einer gerichtlich strafbaren Handlung erfüllt, ist eine Rechtsfrage. AGENTS.md 3.2 verlangt dafür
  eine `Wertung` mit Offen-Ausgang. „Offensichtlich mutwillig“ ist folgerichtig `Wertung`, die gerichtliche Strafbarkeit nicht.
  Nach Fund 2 gehört derselbe Eingang auch zu `strafeMutwillig`.
* § 10 Abs 3: „Die Bestimmungen des § 6 Abs. 3 und 4 … finden sinngemäß Anwendung.“ Auch mutwillige Beschwerden sind also
  strafbar. Das steht weder im Modell noch unter „Nicht modelliert“.
* *Vorschlag:* `gerichtlichZuBestrafen : Wertung` mit Ausgang `offen`, wobei ein feststehender fehlender Tatbestand vor `offen` geht
  (AGENTS.md 3.2). § 10 Abs 3 kommt unter „Nicht modelliert“ oder als zweiter Anwendungsfall dazu.

**13. Kosten: verunglückter Satz im Docstring und eine Antwort ohne den Betrag der Gegenlesart**
(`AustrianLawLean/WEviG/Kosten.lean`, Docstring von `anweisungsfrist_beispiel` Z. 208; `Fragen/Waehlerevidenz.lean`,
`frage_pauschale_2026`; Sachverhalt im Fall)

* „Beide sind keine freien Tage im Kalender der Jahre 2026 und 2027 mit Ausnahme der gesetzlichen Feiertage; der 31. Dezember ist
  kein Feiertag.“ Der Satz ist so nicht verständlich. Gemeint ist wohl: „Beide Tage sind Werktage und im Kalender `kalender2026`
  nicht frei; die Frist verschiebt sich nicht.“
* `frage_pauschale_2026` antwortet „3 456 000 Euro“ und nennt die Lesart. Nach der Gegenlesart („dieses Jahres“ = Jahr der Erfassung,
  31. 12. 2025: 49 Cent) wären es 3 136 000 Euro. Dass das Ergebnis an der Lesart hängt, sieht der Leser erst mit diesem Betrag. Der
  Sachverhalt des Falls stellt „54 Cent je … Person zu zahlen“ als Tatsache hin. Dort gehört „nach der Lesart des Modells“ dazu.
* *Vorschlag:* Den Satz neu fassen und in Frage und Fall den Alternativbetrag nennen. § 14 Abs 3 letzter Satz ist ein
  Issue-Kandidat (unten).

## Mutationstest

Kopien unter `/tmp`, je mit `lake env lean -M 2048` übersetzt. „Getötet“ heißt: mindestens ein Satz oder Beispiel des Moduls
scheitert.

| Mutant | Ergebnis |
|---|---|
| E1 Ausland: Vollendung mit Ablauf des Vortags (wie Inland) | getötet (`alterAusland_iff`, `neujahr_geboren`, Ausland-`example`), siehe Fund 1 |
| E2 Inland: strenge Lesart (`vollendetNachAblauf`) | getötet (`vierzehn_iff`, `neujahr_geboren`) |
| E3 Elternteil vor letztem Hauptwohnsitz | getötet |
| E4 Z 3/Z 4 vertauscht | **überlebt** (Fund 8) |
| E5 Z 5/Z 6 vertauscht | **überlebt** (Fund 8) |
| E6 Z 6/Z 7 vertauscht | **überlebt** (Fund 8) |
| E7 Information: `lt` statt `le` | getötet |
| E8 Streichung schon am Fristende | getötet |
| E9 zehn Jahre = 121 Monate | getötet |
| E10 Ausland ohne Prüfung des Hauptwohnsitzes | getötet |
| B1 zwei Wochen = 13 Tage | getötet |
| B2 § 11 Abs 2: Tag der Streichung zählt mit | **überlebt** (Fund 7) |
| B3 Stellungnahme drei Wochen | **überlebt** (Fund 7) |
| B4 Verständigung Beschwerdegegner drei Wochen | **überlebt** (Fund 7) |
| B5 Einwendungen drei Wochen | **überlebt im Modul**, nur der Fall fängt ihn (Fund 7) |
| B6 Quartal `monat / 3 + 1` | getötet |
| B7 `offen` → `keinTatbestand` | getötet |
| B8 Abs 5: gerichtliche Strafbarkeit vor dem Tatbestand | getötet |
| B9 Einberufung schon bei 0 Anträgen | getötet |
| K1 Schwelle oben inklusiv | getötet |
| K2 Schwelle unten inklusiv | getötet |
| K3 Rundung halb ab | nur syntaktisch getötet (`rw` in `neuerSatz_gleicher_index`), inhaltlich **überlebt** (Fund 9) |
| K4 Rundung ab | getötet |
| K5 Satz des 31. 12. des Vorjahres (Gegenlesart § 14 Abs 3) | getötet (die Lesart ist festgehalten) |
| K6 Anweisung 23 Monate | getötet |
| K7 Anweisung ab 31. 12. des Jahres | getötet |
| K8 49 Cent ab 2. 4. 2023 | getötet |

## Befund zur Abdeckung

Modelliert sind:

* § 2 Abs 1 Satz 1: vier Voraussetzungen, Altersgrenze.
* § 3 Abs 1: Alter, Antrag, Hauptwohnsitz im Ausland, Ausschluss, drei Stufen des Orts.
* § 3 Abs 2: Reihenfolge Z 1 bis 7.
* § 3 Abs 3 Sätze 1 und 2: erste Zehnjahresfrist, früheste Streichung, Information drei Monate vorher.
* § 4 Abs 4, § 6 Abs 4 und 5: Strafrahmen.
* § 7 Abs 1, § 10 Abs 1, § 11 Abs 2: sechs Zwei-Wochen-Fristen.
* § 8 Sätze 2 und 3: Kalendervierteljahr, Einberufung.
* § 13 Abs 1: Verweis auf §§ 32, 33 AVG.
* § 14 Abs 1 bis 3: Sätze nach Anmerkung 1, Schwelle, Rundung, Anweisungsfrist.
* § 19 Abs 1 Z 2: Beginn 1. 1. 2018.

Nur zitiert, nicht modelliert: § 9 Abs 1 und 3, § 10 Abs 2.

Nicht modelliert und so ausgewiesen:

* §§ 1, 5, 12 und 15 bis 18.
* § 2 Abs 1 Sätze 2 und 3, Abs 2, 3, 5 bis 8.
* § 3 Abs 4 bis 6.
* § 4 Abs 1 bis 3, 5, 6.
* § 6 Abs 1 bis 3, § 7 Abs 2, § 11 Abs 1, 3, 4, § 13 Abs 2, § 14 Abs 4.

Nicht ausgewiesen sind § 10 Abs 3 (Fund 12), die Wiederholung der Zehnjahresfrist (Fund 11) und § 3 Abs 6 Satz 3 (Fund 10). Mit
den Anwendungsfällen in `VoBG/` decken die Module den für Bürger sichtbaren Kern ab: wer in der Wählerevidenz steht, wo, wie lange,
und wie man berichtigt. Die Kosten sind Verwaltungsinnenrecht mit geringer Alltagsrelevanz.

## Issue-Kandidaten (nach den Korrekturen)

* § 14 Abs 3 letzter Satz: Ist „dieses Jahres“ das Jahr der Zahlung oder das der Erfassung (31. 12. des Vorjahres)? Die
  Kundmachungen BGBl. II Nr. 80/2023 und Nr. 94/2026 (im Paket „nicht gelesen“) zeigen vielleicht, wie der Bund rechnet.
* § 11 Abs 2 „binnen zwei Wochen ab dem Tage der Streichung“: Zählt der Tag der Streichung mit?

## Hinweise für den Hauptagenten

* **Kandidaten für die Seite „Fehler“ (AGENTS.md 8a), nicht geprüft, zuerst gegen Übergangsrecht und Fassungsgeschichte prüfen
  (`Grundlagen.Verweispruefung`):**
  * § 2 Abs 3 WEviG verweist „zum Zweck der Übermittlung einer Information durch die Gemeinden gemäß § 3 Abs. 4 vorletzter und
    letzter Satz“ und „Für deren Wiedereintragung gilt § 3 Abs. 4“. § 3 Abs 4 hat aber nur zwei Sätze über die Mitteilung der
    Adresse durch die Person. Die Information durch die Gemeinden und die „Wiedereintragung“ stehen in § 3 Abs 3; § 3 Abs 4 selbst
    verweist richtig auf „Abs. 3 vorletzter und letzter Satz“.
  * § 19 Abs 1 Z 1 nennt „§ 17 Abs. 1“, § 17 hat heute keinen Absatz (Sprachliche Gleichbehandlung, seit BGBl. I Nr. 30/2018).
  * § 13 Abs 2 und § 16 haben denselben Wortlaut.
* Nach Fund 1 die nicht committete Zeile in `site/befunde.md` und die Zeile in `site/module.md` (`inland_gleich_ausland_ausser_neujahr`)
  nachziehen. Bei einer Umbenennung meldet `verify/check_links.sh` die Texte.
* Eine Zeile in `CORRECTIONS.md` ist nur nötig, wenn das Paket vor der Korrektur veröffentlicht wird.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 2) | Behoben: `alterAusland` rechnet jetzt mit derselben Konvention wie `vierzehnVorJahresbeginn` (`vollendetAmAnfang geb ⟨Jahr + 1, 1, 1⟩ 15`). `inland_gleich_ausland_ausser_neujahr` ist durch `inland_gleich_ausland` (Gleichheit für jedes gültige Geburtsdatum) ersetzt, `alterAusland_iff`, `neujahr_geboren`, das Ausland-Beispiel, der Befund und die Lesarten sind angepasst. Der Widerspruch zu `VoBG.Eintragung.inWaehlerevidenz` (dort Jahrgang höchstens `J - 15`, ohne die am 1. Jänner Geborenen) bleibt außerhalb dieses Pakets und steht als offener Punkt im PR-Text. |
| 2 (Klasse 2) | Behoben: `mutwillig_ohne_subsidiaritaet` ist gestrichen. Alle drei Strafbestimmungen laufen über `strafausgang` mit einer Wertung „gerichtlich strafbar“; für § 6 Abs 4 gilt die Subsidiarität nach § 22 Abs 1 VStG (Wortlaut im Kopf zitiert, als Lesart gekennzeichnet). |
| 3 (Klasse 3) | Behoben: Abfragen mit der RIS-Bezeichnung „WählerevidenzG 2018“ zu §§ 3, 6, 7, 10, 14 bei VfGH, VwGH und BVwG (je 0 Treffer); die Aussage nennt, was abgefragt wurde. |
| 4 (Klasse 3) | Behoben: `auskunftssperre_unerheblich` ist als Gesetzessatz ausgewiesen, den die Entscheidung bestätigt; der Leitsatz ist zitiert; der Kopf sagt, dass das Paket keinen Rechtsprechungssatz über den Wortlaut hinaus enthält. |
| 5 | Behoben: Der Fall sagt, dass die Gemeinde am selben Tag einträgt. |
| 6 | Behoben: Frage und Annahme sprechen von der Aufnahme; die Frist für die Streichung läuft im Modell gleich (Hinweis, „Nicht modelliert“). |
| 7 | Behoben: `zweiWochen_beispiele` (vier Funktionen, beide Lesarten zu § 11 Abs 2). |
| 8 | Behoben: `reihenfolge_benachbart` (jedes benachbarte Paar in beiden Reihenfolgen); die Wahl bei gleichartigen Einträgen steht unter Lesarten. |
| 9 | Behoben: `rundung_gleichstand` (50,5 Cent wird 51). |
| 10 | Behoben: Docstrings und Befund nennen § 3 Abs 6 Satz 3; `eintragbarImAusland` prüft nur persönliche Voraussetzungen, der Ort ist eigene Voraussetzung. |
| 11 | Behoben: Wiederholung unter „Nicht modelliert“, Monatsende unter Lesarten mit `information_monatsende`. |
| 12 | Behoben: „gerichtlich zu bestrafen“ ist eine `Wertung` mit Offen-Ausgang; `strafausgang_monoton` (die Exaktheit ist nicht bewiesen); § 10 Abs 3 unter „Nicht modelliert“. |
| 13 | Behoben: Docstring neu gefasst; Frage und Fall nennen die Gegenlesart (3 136 000 Euro bzw. 49 Cent). |
| Hinweise | Die Verweisfehler-Kandidaten (§ 2 Abs 3 auf „§ 3 Abs. 4“, § 19 Abs 1 Z 1 auf „§ 17 Abs. 1“) sind nicht geprüft und nicht Teil des Pakets. |
