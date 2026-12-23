# Review: Musikschulgesetze Kärnten, NÖ, OÖ, Tirol (Schulgeld), 23. 12. 2026

Geprüft gegen die gespeicherten RIS-Texte (G1–G4, W2, L7), ohne Lean-Lauf und ohne neue Abfragen. Klassen: 1 falsches Ergebnis oder falsche Aussage, 2 fehlende Voraussetzung oder ungenannte Lesart, 3 Wortlaut/Überdehnung, 4 Stil.
Die Gesetzeszitate (§-Zitate in „…“) in den vier Modulen stimmen wörtlich. Die blinden Antworten entstanden nur aus Normtext und Deklarationssignaturen.

## Kärnten (`KtnMSchG/Schulgeld.lean`)
Blind (a): Die Landesregierung „kann“ nach Anhörung der Musikschule aus besonders berücksichtigungswürdigen Gründen im Einzelfall ermäßigen oder erlassen. Beim Abbruch aus solchen Gründen „hat“ sie vollständig geleistetes Schulgeld anteilig zu erstatten (ohne Anhörung nach Satz 2).

1. **Klasse 1** `rueckerstattungPflicht`, `Fragen.ktnRueckerstattungAntwort`: Es fehlt „das … bereits **vollständig geleistete** Schulgeld“ (§ 12 Abs 3 Satz 2). `rueckerstattungPflicht true .ja = .ja` gilt auch, wenn nichts oder nur ein Teil gezahlt ist; die Frage antwortet ebenso „Ja“. Zahlung als Eingabe (bei Teilzahlung offen). ABGLEICH („keine weitere Bedingung stillschweigend erfüllt“) trifft nicht zu.
2. **Klasse 1** Dateikopf „Frühere Fassungen des Gesetzes gibt es nicht“: falsch. G1 nennt LGBl 29/2015 und 36/2022; laut L7 gelten § 2 ab 1. 1. 2022 und §§ 3, 5 bis 9, 15 ab 1. 7. 2015. PRUEFBLATT Tabelle 1 schreibt bei §§ 2, 3, 5 bis 9, 15 ebenso falsch „seit 1.9.2012“. Nur § 12 ist unverändert.
3. **Klasse 1** Dateikopf „Befreiung für Schüler mit eigenem Einkommen (§ 9 Abs 3 bis 7)“, ebenso PRUEFBLATT Zeile 9: verkehrt. Abs 6 befreit die **Gemeinden** von der Beitragspflicht; nach Abs 7 ist gerade von diesen Schülern (und Schülern aus anderen Bundesländern) ein Beitrag zum Sachaufwand einzuheben.
4. **Klasse 2** § 9 Abs 7 letzter Satz: „§ 12 Abs. 3 gilt sinngemäß.“ Ermäßigung, Erlass und Rückerstattung gelten also auch für diesen Sachaufwandsbeitrag. Weder modelliert noch genannt (auch nicht in PRUEFBLATT).
5. **Klasse 2** `Fragen.ktnErlassAntwort`: Gefragt ist „Muss … erlassen“, Antwort im Text „Nein“, die Funktion gibt aber für `true .ja` den Wert `.ja` (sie beantwortet „darf“). Frage oder Funktion angleichen.
6. **Klasse 2** (unsicher) `rueckerstattungBetrag := none`: Der Text sagt „anteilsmäßig“; offen ist nur die Einheit. Eine Konstante ist kein Modell (AGENTS 3.2); mit Anteil als Eingabe rechenbar, sonst Deklaration streichen.

## Niederösterreich (`NOeMSchG/Schulgeld.lean`)
Blind (b): höchstens die Hälfte, bei ungeradem Cent abgerundet; voller Erlass aus diesen Gründen nicht. (c): volljährig, entscheidungsfähig **und** eigenes Einkommen, außerdem Personen mit Hauptwohnsitz außerhalb; vor 18. 11. 2020 „eigenberechtigt“ statt „volljährig und entscheidungsfähig“.

7. **Klasse 2** `ermaessigungZulaessig .nein …` = `.nein`: Abs 4 erlaubt Ermäßigungen aus sozialen Gründen und für Förderungswürdige; er verbietet andere Ermäßigungen (etwa nach Abs 2) nicht ausdrücklich. Fehlender Grund sollte „nach Abs 4 nicht gedeckt“ heißen (Name/Docstring) oder offen sein. Zwei Merkmale in einer Wertung.
8. **Klasse 2** (unsicher) Lesart „voller Erlass unzulässig“: Der Kopf sagt, der Wortlaut entscheide es nicht, der Code entscheidet `.nein`. Entweder mit „bis zu 50 %“ als Wortlaut begründen oder offen führen. Gegenindiz nennen: § 13 Abs 3 Z 4 rechnet damit, dass für Ergänzungsfächer „kein Schulgeld“ eingehoben wird.
9. **Klasse 2** (unsicher) `erhoehungNachStichtag false … = none`: Für Auswärtige (`a = true`) war der Wortlaut bis 17. 11. 2020 gleich und bekannt. „nicht geregelt in der Fassung dieses Tages“ ist falsch (sie regelte, nur anders); „vor 2015 ungeprüft“ und „2015–2020“ sind vermischt.
10. **Klasse 3** Docstring `erhoehungWortlautErfasst`: „durch „oder“ getrennt“. Der Text sagt „**und** für Personen, die …“. Die Disjunktion ist richtig, die Begründung nicht.
11. **Klasse 3** „Nicht modelliert“: Der III. Abschnitt beginnt bei § 12 (nicht § 11, das ist der Beirat); der Musikschulplan ist § 10 (§ 9: Aufgaben des Landes).

## Oberösterreich (`OoeMSchG/Schulgeld.lean`)
Blind (d): Ohne Antrag keine Ermäßigung, kein Erlass; das Schulgeld ist einzuheben. Modell stimmt überein.

12. **Klasse 1** Dateikopf § 9 Z 5: „Sitzgemeinde einer Landesmusikschule“ ist falsch. § 9 („Verpflichtungen der Gemeinde“, II. Abschnitt) ist Förderungsvoraussetzung für die Gemeinde „hinsichtlich **ihrer** Musikschule“, also für Gemeindemusikschulen.
13. **Klasse 1** „Aufnahme und Zugang (§ 3, § 3a)“: Ein § 3a gibt es nicht (§§ 1 bis 16). PRUEFBLATT „13 bis 16 … seit 28.6.1977“ ist für § 13 falsch (L7: 24. 12. 2021).

## Tirol (`TirMSchG/Schulgeld.lean`)
Blind (e): § 9 kennt keine Ermäßigung im Einzelfall; Abs 2 verlangt aber „allgemeine familiäre Gesichtspunkte“ bei der Festsetzung. Abs 4: die **ganzen** Einnahmen an die Gemeinde(n), bei mehreren nach Leistungen; keine Rundungsregel.

14. **Klasse 1** `Fragen.tirAnteilAntwort`: „Wie teilen sich **Land** und beteiligte Gemeinden die Einnahmen“. Das Land bekommt nichts; es „hat die Einnahmen … zu überlassen“ (Abs 4).
15. **Klasse 1** PRUEFBLATT Zeile § 11: „Richtlinien regeln u. a. das Schulgeld“. § 11 Abs 1 lit a bis e nennt Aufgaben, Ausbildung, Personal, Unterrichtsbetrieb, Aufnahme; das Schulgeld nicht.
16. **Klasse 2** `anteilCent`: Abrunden lässt einen Rest (1/3: 3 × 333 = 999), den das Land nach Abs 4 nicht behalten darf; der Rest ist ungenannt, und die Frage-Antwort gibt das Abrunden ohne Hinweis auf die Lesart. `gesamt = 0` liefert 0 statt `none`.
17. **Klasse 2** Kopf „Keine Ermäßigung“ und Frage: Abs 2 „nach … allgemeinen familiären Gesichtspunkten“ als mögliche Staffelung nennen. § 13 Abs 1 lit d (gleiches Schulgeld an geförderten Gemeindemusikschulen) fehlt, auch in PRUEFBLATT („ohne Wirkung für das Landes-Schulgeld“ ist eng richtig).

## Prüfblätter und Form
18. **Klasse 1** PRUEFBLATT Tabelle 1: NÖ § 9 ist „Aufgaben des Landes“, nicht „Förderung“; NÖ § 14 ist „Geschlechtsspezifische Bezeichnungen“, nicht Förderung. „Nicht gelesen / Überschrift nicht eindeutig“ (NÖ §§ 1, 2, 9; TMG §§ 4, 12, 17, 21) stimmt nicht: Die Überschriften stehen klar in G2/G4 (Errichtung, Förderungsempfänger, Einrichtung, Datenverarbeitung); entweder lesen oder nur „nicht gelesen“.
19. **Klasse 3** Tabelle 4 nennt ein Beispiel „1 001 Cent“, das es nicht gibt. „Im Befund genannt“ (NÖ § 5, OÖ § 9): `site/befunde.md` hat keinen Eintrag.
20. **Klasse 3** `ja_nur_mit_anhoerung` entfaltet nur die Definition und ist nicht als „ausgewiesen“ markiert. K, OÖ und Tirol haben keinen nicht-trivialen Satz (AGENTS 2, Quelle B).
21. **Klasse 4** Eigene Wörter in „…“ („nein“, „nicht geregelt“; Hausstil ‚…‘); Abschnitte `## Rechtsprechung`/`## Befunde`/`## Nicht modelliert`, Zeile `-- Modultabelle:` und Import in `AustrianLawLean.lean` fehlen; Frage „Wie viel …“ antwortet mit „Ja“.

## Erledigung

| Nr | Befund | Erledigung |
|---|---|---|
| 1 | K: vollständig geleistet fehlt | `rueckerstattungPflicht` hat die Eingabe `vollstaendigGeleistet`; Teilzahlung nach Satz 2 ‚nein‘ (Lesart im Kopf) |
| 2 | K: „keine frühere Fassung“ falsch | Kopf korrigiert: § 12 seit 1.9.2012 unverändert, andere §§ 2, 3, 5 bis 9, 15 mit Fassungsdaten aus L7 |
| 3 | K: Befreiung mit eigenem Einkommen falsch zugeordnet | Kopf und PRUEFBLATT: § 9 Abs 6 befreit die Gemeinde, Abs 7 sieht den Beitrag |
| 4 | K: § 9 Abs 7 verweist auf § 12 Abs 3 | im Kopf unter „Nicht modelliert“ genannt |
| 5 | K: Erlass-Frage und Funktion | Frage umformuliert (Befugnis); Antwort mit Anhörung und Grund |
| 6 | K: `rueckerstattungBetrag := none` als Konstante | Konstante gestrichen, nur im Kopf erwähnt |
| 7 | NÖ: `nein` aus Schweigen | Zwei Wertungen (sozial, förderungswürdig), Oder; über der Hälfte ‚nein‘ nur als ‚nach Abs 4 nicht gedeckt‘ |
| 8 | NÖ: voller Erlass | voller Erlass jetzt ‚offen‘ (Lesart, Gegenindiz § 13 Abs 3 Z 4 im Kopf) |
| 9 | NÖ: Fassung vor 2020 | `NOeFassung` mit drei Ständen; vor 2015 `none`, 2015 bis 2020 wie heute (Lesart) |
| 10 | NÖ: „oder“ im Wortlaut | Kopf: Zwei Gruppen als Alternativen, ausdrücklich Lesart |
| 11 | NÖ: Abschnitt III und Musikschulplan | §§ 12 ff. und § 10 korrigiert |
| 12 | OÖ: § 9 Z 5 „Sitzgemeinde“ | Paraphrase ohne Anführungszeichen, Gemeinde-eigene geförderte Musikschule |
| 13 | OÖ: § 3a gibt es nicht | ersetzt durch §§ 3 und 4; Fassungsdatum § 13 (24.12.2021) in PRUEFBLATT |
| 14 | TMG: Land bekommt Einnahmen | Frage: Gemeinde-Anteil; Land behält nichts (§ 9 Abs 4) |
| 15 | TMG: § 11 regelt kein Schulgeld | PRUEFBLATT berichtigt, Schulgeld für Gemeindemusikschulen in § 13 |
| 16 | TMG: Rest und Null | `anteilCent` liefert `Option`, Gesamtleistung null: `none`; Rest im Kopf genannt |
| 17 | TMG: familiäre Gesichtspunkte | im Kopf als Lesart |
| 18 | PRUEFBLATT Überschriften | Überschriften aus dem Text übernommen; nicht eindeutige als „erschlossen“ gekennzeichnet |
| 19 | Tabelle 4 „1 001 Cent“, Befund-Hinweis | Beispiel gestrichen; Befundhinweis nur, wo `site/befunde.md` einen Eintrag hat |
| 20 | `ja_nur_mit_anhoerung` ohne Ausweisung | als ausgewiesen gekennzeichnet; keine weitere Behauptung |
| 21 | Stil, Fehlendes | Wörter ‚…‘, Abschnitte Rechtsprechung und Befunde, Modultabelle, Import, Fragen mit Ja/Nein |

Zusätzlich aus dem Gate: `zeit` verlangt einen Abschnitt „Geltungsbeginn“ und eine Funktion mit `stichtag` (je Gesetz ergänzt).
