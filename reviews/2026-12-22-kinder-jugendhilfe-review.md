# Review PR #1252: Kinder- und Jugendhilfe (B-KJHG §§ 37, 39, 41, 44; WKJHG §§ 33, 36; K-KJHG §§ 4, 48)

Stand: Branch pr-1252 (828f06bf), nur gelesen. Kein Build, keine Mutation, kein Gate.

**Befunde: K1 0, K2 1, K3 2, K4 5.** Die Normtexte stimmen, die Rechenregeln zu §§ 37, 39, 41, 44, 33 und 48 tragen.

## Befunde

### 1. K3: „Keine Rechtsprechung“ zu § 37 B-KJHG ist falsch
`AustrianLawLean/BKJHG/Mitteilung.lean:40-45` und `:94` („Justiz und VwGH ohne Treffer“), erzeugte Zeile in `site/module.md`, PR-Text.

Die Abfragen liefen nur über Rechtssätze. `judikatur --suchworte "B-KJHG 2013 § 37" --gericht Justiz --entscheidungstexte` liefert 15 Treffer, darunter:

* **OGH 8Ob46/26m**, 24. 6. 2026, ECLI:AT:OGH0002:2026:0080OB00046.26M.0624.000: »§ 37 B-KJHG 2013 […] regelt die Pflicht bestimmter, explizit aufgelisteter Personen und Institutionen, Gefährdungsmeldungen an den KJHT zu erstatten. Nach ihrem klaren Wortlaut befasst sich diese Bestimmung nicht damit, welche Maßnahmen der KJHT im Rahmen der Gefährdungsabklärung durchzuführen hat.«
* **OLG Innsbruck 1R6/26f**, 12. 8. 2026, ECLI:AT:OLG0819:2026:00100R00006.26F.0812.000 (zweite Instanz): Die beklagte Sachverständige war nach § 37 Abs 3 Z 3 und Abs 5 (mit § 37 Abs 3 PsychologenG) „prinzipiell“ zur schriftlichen Meldung verpflichtet; Haftung nur bei wissentlich falscher Meldung.
* **OGH 6Ob24/17y**, 27. 2. 2017, ECLI:AT:OGH0002:2017:0060OB00024.17Y.0227.000: obiter zu § 37 Abs 1 und 5 (dort „Anzeigepflicht“ genannt), Verschwiegenheit steht nicht entgegen; § 1330 ABGB: Gefährdungsmitteilung gerechtfertigt, außer wissentlich falsch.
* **OGH 1Ob39/24b**, 27. 5. 2024, ECLI:AT:OGH0002:2024:0010OB00039.24B.0527.000: § 37 und Polizei. Das Berufungsgericht verneinte eine Verletzung; in der Revision wurde der Vorwurf nicht mehr verfolgt. Also kein OGH-Satz dazu.
* 1Ob179/17f, 5Ob17/17m: § 37 als Auslöser der Gefährdungsabklärung.

Vorschlag: Abschnitt `## Rechtsprechung` neu schreiben (8Ob46/26m und 6Ob24/17y lesen und einordnen, OLG als zweite Instanz kennzeichnen), mindestens ein Rechtsprechungssatz oder begründen, warum keiner, Modultabellen-Zeile ändern, `module_erzeugen.py`, PR-Text. Zu §§ 39, 41, 44 bestätigt: 0 Treffer (Justiz und VwGH, Norm und Entscheidungstexte); `Verfahren.lean` kann „41 und 44 nicht abgefragt“ ersetzen.

### 2. K3: Gesetzesseiten fehlen (B-KJHG 2013, WKJHG 2013, K-KJHG)
`site/gesetze/liste.json` hat kein B-KJHG 2013 (20008375), obwohl der Kopf sagt „jedes Bundesgesetz der Tabellen steht hier“. `site/gesetze/land/liste.json` und `land/{wien,kaernten}/` fehlen WKJHG 2013 und K-KJHG. `verify/test_gesetze.py` ist grün, meldet aber zwei Hinweise („K-KJHG hat noch keine Seite“, „WKJHG 2013 hat noch keine Seite“). Für das Bundesgesetz warnt nichts.
Vorschlag: wie Commit 1e175ea4: Einträge in beide Listen, dann `gesetze_gliederung.py abholen --gesetz "B-KJHG 2013"`, `liste-land` und `abholen --land Wien|Kärnten --fehlende`.

### 3. K2: Schule, Elterngespräch: Antwort „Offen“ ohne § 48 Abs 2 SchUG; Beispiel verharmlosend
`Fragen/Kinderschutz.lean` (`frage_elterngespraech`), `Faelle/Kindeswohlmitteilung.lean` (Sachverhalt, `schule_offen`, `schule_anders_verhinderbar`).

§ 48 Abs 2 SchUG (NOR40273729), wörtlich: „Wenn die Erziehungsberechtigten ihre Pflichten offenbar nicht erfüllen oder in wichtigen Fragen uneinig sind, so hat die Schulleitung dies dem zuständigen Kinder- und Jugendhilfeträger gemäß § 37 des Bundes-Kinder- und Jugendhilfegesetzes 2013 mitzuteilen.“

Für eine Schule, die Schläge zu Hause annimmt, liegt das nahe, und dieser Satz verlangt nicht „anders nicht verhindert“. Die Frage „ob sie überhaupt melden muss“ bekommt „Offen“, ohne „nach § 37“ und ohne Hinweis auf § 48. Außerdem stellt der Fall bei blauen Flecken und berichteten Schlägen durch die Eltern ein Elterngespräch als möglichen Weg dar, nach dem die Meldung entfällt („Annahme: ein Gespräch genügt“). Das kann ein Laie als „erst mit den Eltern reden“ lesen, was dem Kind schaden kann.
Vorschlag: Antwort auf „Offen nach § 37“ begrenzen und § 48 Abs 2 SchUG nennen (auch unter „Nicht modelliert“ in Mitteilung und Fall). Für die Subsidiarität ein harmloseres Beispiel wählen (Vernachlässigung, bei der eine schon laufende Hilfe greift) oder deutlich sagen, dass bei Schlägen durch die Eltern ein bloßes Gespräch nicht als gesichert ausreichend gilt und das Modell nichts dazu entscheidet.

### 4. K4: Hausärztin: Anzeigepflicht fehlt in Frage und Fall; § 78 StPO kommt nirgends vor
`Fragen/Kinderschutz.lean` (`frage_hausaerztin`, Verdacht auf sexuellen Missbrauch).
§ 54 Abs 4 ÄrzteG: „zur Anzeige an die Kriminalpolizei oder die Staatsanwaltschaft verpflichtet, wenn […] 2. Kinder oder Jugendliche misshandelt, gequält, vernachlässigt oder sexuell missbraucht werden oder worden sind“ (mit den Ausnahmen Abs 5 und 6, im Modul `AerzteG/Verschwiegenheit` gerechnet).
Die Antwort „Ja“ zur Mitteilung stimmt, liest sich aber als vollständig. Vorschlag: ein Satz „Daneben kann die Anzeigepflicht nach § 54 Abs 4 ÄrzteG bestehen“; bei Behörden und öffentlichen Dienststellen § 78 StPO unter „Nicht modelliert“ nennen.

### 5. K4: Nachbarin und Kindergarten: unklar, wohin man sich wendet
`Fragen/Kinderschutz.lean` (`frage_nachbarin`), Fall 1.30, `site/befunde.md`. „Das heißt nicht, dass sie nicht melden darf“ ist zu schwach für jemanden, der Schläge hört.
Vorschlag (als Hinweis, nicht als Modellaussage): Jede Person kann sich an den örtlich zuständigen Kinder- und Jugendhilfeträger wenden; bei akuter Gefahr Polizei (Notruf 133). In den Antworten „örtlich zuständig“ ergänzen.

### 6. K4: Befund in `site/befunde.md:565`
Zwei Befunde (Hilfen für junge Erwachsene; Mitteilungspflicht) stehen in einem Listenpunkt. Die Kurzfassung der Pflicht lässt „begründet“ und „konkrete erhebliche Gefährdung eines bestimmten Kindes“ weg: „bei Verdacht in Ausübung des Berufs und wenn die Gefährdung anders nicht verhindert werden kann“.
Vorschlag: in zwei Punkte teilen, „bei begründetem Verdacht einer konkreten erheblichen Gefährdung eines bestimmten Kindes oder Jugendlichen“.

### 7. K4: `rueckwirkendMoeglich` liefert `ja` bei Geltendmachung vor der Leistung
`WKJHG/JungeErwachsene.lean`, `rueckwirkendMoeglich`. Der Docstring setzt „nicht vor der Leistung“ nur voraus. AGENTS 3.2: unmögliche Eingaben abfangen.
Vorschlag: bei `geltendmachung < leistung` `.offen` und ein Beispiel.

### 8. K4: PR-Text
„Offene Lesart, von der zwei Fragen abhängen“: Von `nurWenn` hängt nur `frage_wien_ohne_erziehungshilfe_offen` ab.

## Antworten zu den Prüfpunkten

**2. Übergangsrecht.** § 47 (NOR40218042) Abs 5: „§ 37 Abs. 1a und 2 in der Fassung des BGBl. I Nr. 105/2019 treten mit 1. Jänner 2020 in Kraft.“ Für heutige Fälle ohne Folge; der Modulkopf nennt „Fassung ab 1. 1. 2020“, keine Frage behandelt Altfälle. Art 151 Abs 63 B-VG: Zitat wörtlich im gespeicherten Text. § 37 verweist nicht ausdrücklich auf Paragraphen des 1. Teils; die Begriffe Kind/Jugendlicher sind als Tatsache geführt. WKJHG § 56 (Abs 1 bis 5 gelesen: Außerkrafttreten, anhängige Verfahren 2013, Bewilligungen, Kinderschutzkonzept bis 31. 5. 2027) und § 57, K-KJHG § 69: für §§ 33, 36 und 48 heute ohne Folge. (K-KJHG § 69 Abs 12 betrifft Kostentragung für Leistungen bis 30. 12. 2013, nicht modelliert.) Dokumentnummern aller zehn modellierten Bestimmungen sind laut RIS aktuell.

**3. § 37.** Alle Ziffern in Abs 1 (1 bis 6) und Abs 3 (1 bis 3) stimmen, einschließlich „sofern … nicht in einer … Einrichtung“; Abs 1a, „erforderlichenfalls … zumindest zwei“, Abs 4, Abs 5 (nur Abs 1 und 3) wörtlich und richtig gerechnet. `nein` ist auf „nach dieser Norm“ begrenzt (der Hinweis von `hinweise.py` zu `pflicht_nein_wenn_rolle_sonstige` ist bei abschließender Aufzählung vertretbar). Alltagsirrtümer: Lehrer (Pflicht der Einrichtung, aber Befund 3), Ärztin (Befund 4), Nachbar (Befund 5). Verein und private Tagesmutter haben keine eigene Frage; die Zuordnung ist Eingabe (freiberuflich: Abs 3 Z 1; ehrenamtlich: nicht „berufliche Tätigkeit“). Eine Frage dazu wäre nützlich.

**4. §§ 39, 41, 44.** „Jeder Geber zu jedem Gegenstand“ ist eine fest verdrahtete Lesart; der Text („so haben die Träger der Sozialversicherung, das Arbeitsmarktservice sowie die Arbeitgeber … Auskunft zu geben“) lässt auch die verteilende Lesart zu. Sie ist als Lesart genannt und hat den Unterschiedssatz `auskunft_arbeitgeber_arbeitslosigkeit`, damit nach AGENTS zulässig; kein Befund. § 41: die drei Schriftstücke und drei Abgaben vollständig. § 44: Abs 1 und Abs 3 Satz 1 und 2 richtig, Widerruf beim anderen Träger offen.

**5. §§ 33, 48.** Grenzen 17/18 und 20/21 in vollendeten Jahren richtig. „Offen“ bei fehlender Bedingung des Abs 1 ist mit dem Projektgrundsatz (ohne „nur“ kein Umkehrschluss) vereinbar und als Lesart mit Eingabe geführt; kein Befund. „Nur“ in Abs 2 ist richtig als notwendig gelesen. Zustimmung richtig; Fortsetzung/erstmalige Hilfe ist als Eingabe ausgewiesen; „ja“ als Befugnis, nicht Anspruch. § 36 Abs 1 Satz 2: drei Zählweisen, Schalttag und Sonntag 1. 3. 2026 nachgerechnet, richtig (Befund 7 als Randfall). § 48 Abs 3 bleibt ausdrücklich offen.

**6. Andere Module.** Keine doppelten oder widersprechenden Rechenergebnisse. `GuKG/Pflichten`, `AerzteG/Verschwiegenheit` und `EO/Kosten74` verweisen auf §§ 37, 42, 43 B-KJHG verträglich. § 48 SchUG ist nirgends modelliert (Befund 3).

**8. Einordnung.** `stand/` vollständig, `test_ris.py` 88 OK, `hash_gate.py` Ausgang 0. `test_gesetze.py` 58 OK mit zwei Hinweisen (Befund 2). `gesetze_gliederung.py pruefen`: keine KJHG-Warnung. `THEMA_GESETZ` und `FRAGEN_GRUPPE` ergänzt. Kürzel „B-KJHG 2013“ und „K-KJHG“ entsprechen dem RIS. Befund siehe Nr. 6.

**9. Rechtsprechung.** § 37: Befund 1. §§ 39, 41, 44: 0. §§ 33 WKJHG, 48 K-KJHG (Entscheidungstexte, Justiz/VwGH/LVwG): nichts Einschlägiges (ein LVwG-Wien-Treffer zur Auskunftspflicht, VGW-101/032/11502/2023). OGH 10Ob36/25d zitiert § 36 Abs 1 Satz 1 WKJHG (nicht modellierter Satz).

**10. Werkzeuge.** `stellen.py --streng` 0 Fehler, 0 Warnungen. `zitate.py --offline`: keine Meldung zu den neuen Dateien (ganze Ausgabe durchsucht; die übrigen Meldungen betreffen andere Module). `hinweise.py`: ein Hinweis (siehe 3.). `kernlogik.py`: 0 harte Verstöße. Keine lokalen Pfade in den geänderten Dateien.

Keine toten Parameter, keine `Wertung`-Voreinstellung außer `.offen`, keine `Bool`-Voreinstellungen.

## Definitionen für eine Mutation (sollten an Sätzen/Beispielen brechen)
`Rolle.abs1`, `Rolle.abs3`, `pflicht` (jede Konjunktion), `pflichtAbs1a`, `abs2Eingehalten`, `maengel`, `entsprichtAbs1Und4`, `verschwiegenheit`; `Gegenstand.erfasst`, `Auskunftgeber.genannt`, `auskunft`, `befreiung`, `beurkundung`; `hilfeMoeglich` und `jungerErwachsener` (Wien und Kärnten), `dreiJahreZurueck`, `rueckwirkendMoeglich`.

## Nicht geprüft
* Kein Build, keine Axiome, keine Mutation, keine Negativkontrollen, keine Schnappschüsse, Links, Seitengröße.
* Materialien (ErläutRV zu § 37, § 29 B-KJHG, WKJHG, K-KJHG) nicht gelesen.
* Die Wortsuche im ganzen WKJHG nach einer Definition „junge Erwachsene“ nicht wiederholt.
* Die 15 Justiz-Treffer nur an den Fundstellen zu § 37 gelesen, nicht im Volltext; Treffer jenseits der ersten 20 und LVwG zu § 37 nicht abgefragt.
