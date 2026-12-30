# Review: IngG 2017, IngG-DV 2018, Fragen MesswesenTechnik (30. 12. 2026)

Abkürzungen: G = `IngG/Ingenieurgesetz2017.lean`, V = `IngG/Durchfuehrung2018.lean`, F = `Fragen/MesswesenTechnik.lean`. Klasse 1 = falsches Ergebnis, 2 = irreführend, 3 = Formulierung. Geprüft gegen die Textdateien, nicht gebaut.

| Nr | Kl. | Stelle | Text | Modell | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | G `praxisWertung`, `Praxis.nachAbschluss`, `beispiel_praxis`; F `frage_praxis_vor_pruefung_offen` | § 2 Z 1 lit b: „Absolvierung einer nachfolgenden, mindestens dreijährigen … Praxistätigkeit“ (ebenso Z 2, Z 3) | Praxis, die vor dem Abschluss begann, ist `offen`, gestützt auf Rechtssätze zum IngG 2006, dessen lit b „nachfolgend“ nicht kennt. Auch 36 Monate, die ganz davor liegen, sind `offen`; 36 Monate danach (Beginn davor) ebenfalls. | `monate` = vollendete Monate nach dem Abschluss; Monate davor zählen nicht (nein). Feld `nachAbschluss` streichen, VwGH 2013 als überholte Rechtslage nennen. |
| 2 | 2 | G Kopf `## Rechtsprechung` | IngG 2006 § 2 Z 1 lit b: „eine mindestens dreijährige fachbezogene Praxis absolviert haben, die gehobene Kenntnisse … voraussetzt“ | Behauptet, der Wortlaut stimme mit 2017 überein (falsch: „nachfolgend“, 20 Wochenstunden neu; „gehobene Kenntnisse“ weg). Behauptet, 2012/04/0156.X02 „setzt voraus, dass die Praxis vor der Prüfung liegt“; der Satz sagt, sie müsse nicht erst danach erworben werden („kann nicht erst nach …“), und nennt Bedingungen für Praxis davor. | Beide Sätze korrigieren. |
| 3 | 1 | G `rueckzahlung`; V Kopf, `taxe`, `funktionsanteil`; F `frage_taxe_*` | DV § 3 verweist auf „§ 6 Abs. 3 Z 5“ IngG und die Hochschule für Agrar- und Umweltpädagogik; IngG § 9 Abs 1: Taxe durch die „jeweils zuständige“ Ministerin bzw. den Minister | Die DV-Taxe und der 50-%-Anteil gelten ohne Einschränkung für alle. Sie regeln nur land-/forstwirtschaftliche (samt umweltbezogene) Verfahren; für technische und gewerbliche Fachrichtungen ist die Taxe anderswo festgelegt. | `rueckzahlung` den Funktionsanteil als Eingabe geben (oder Fachbereich als Parameter, technisch = `none`); in V, F und Befunden „land- und forstwirtschaftlich“ sagen. |
| 4 | 1 | F `frage_ing_ohne_titel_strafbar` | § 12 Z 1: „führt …, ohne dazu berechtigt zu sein“ | Frage „Darf ich mich ‚Ing.‘ nennen?“, Antwort „Ja, das ist eine Verwaltungsübertretung“: liest sich als Erlaubnis. | „Nein. …“ |
| 5 | 2 | G `wiederholungZulaessig` | § 5 Abs 5: „Falls das Fachgespräch nicht erfolgreich absolviert wurde …“; „kann … einmal wiederholt werden“ | `true` nach einem Versuch, auch wenn er bestanden wurde. | Eingabe `bestanden : Bool` (bzw. Wertung); bestanden = keine Wiederholung. |
| 6 | 2 | G `zulassung` (Docstring), F Überschrift und `frage_antrag_ja`, `frage_zu_kurze_praxis_nein` | § 2: „Personen können das Zertifizierungsverfahren … absolvieren, wenn“; § 5 Abs 8: bei fehlenden Voraussetzungen Bescheid | „Der Antrag kann gestellt werden“ / „Darf ich den Antrag stellen?“ Nein. Stellen darf man ihn; er führt nur nicht zum Fachgespräch. Zudem gibt es kein „§ 2 Abs 1“. | „Werde ich zum Fachgespräch zugelassen?“; Docstring „§ 2“ (mit § 5 Abs 3). |
| 7 | 2 | V Kopf `## Nicht modelliert` | DV § 2 Abs 2: „ist ein wesentlicher Teil … durch nachstehend aufgelistete Praxistätigkeiten … nachzuweisen“; Abs 1: Anrechnung, „wenn das … Wissen angewandt und mit persönlichen Berufserfahrungen verknüpft wird“ | § 2 ganz als Katalog ohne eigenes Ergebnis bezeichnet; G `Praxis.fachbezogen` nennt ebenso nur den Katalog (er gilt auch nicht für technische Praxis, § 3 Abs 1 IngG). Auch „angewandt, vertieft und erweitert“ (§ 2 Z 1 lit b IngG) fehlt. | Abs 1 und 2 als Wertungen führen oder ausdrücklich als nicht modellierte Voraussetzungen nennen. |
| 8 | 2 | V `taxeAm` (Docstring) | DV § 5 Abs 2 Satz 2: alte VO gilt weiter für Anträge, die „bis zum Inkrafttreten des Ingenieurgesetzes 2017“ eingelangt sind | „vor dem Inkrafttreten gilt die Verordnung zum IngG 2006 weiter“: für Anträge zwischen 1. 5. 2017 und 18. 6. 2018 sagt Satz 2 das nicht. | Auf den Satz-2-Fall beschränken, sonst „nicht geregelt“. |
| 9 | 2 | G `unwahr_strafbar`, `verstossWertung` | § 12: Verwaltungsübertretung; Verschulden nach VStG | „ohne weiteres strafbar“; bewiesen ist nur der Tatbestand. | „erfüllt den Tatbestand (Verschulden, Verjährung nicht geprüft)“. |
| 10 | 2 | F `frage_taxe_hoehe` | DV § 3: „auf jeweils den nächsthöheren Zehnerbetrag gerundet“ | „auf den nächsten Zehnerbetrag“; beginnt mit „Ja“, obwohl „Wie hoch …?“ gefragt ist (auch `frage_taxe_aufteilung`). | „nächsthöheren“; als Ja/Nein-Frage stellen. |
| 11 | 3 | F `frage_praxis_vor_pruefung_offen` | Antworten beginnen mit Ja, Nein, Offen | „Das ist offen.“ (entfällt mit Nr. 1: „Nein“) | „Offen.“ bzw. „Nein.“ |
| 12 | 3 | V Befunde, Modultabelle; G Modultabelle | Namen in Code-Schrift müssen existieren | `aufteilung_vollstaendig`, `funktion_je_mitglied` (als Satz), `beispiel_strafe` gibt es nicht. | `taxe_aufteilung_vollstaendig`, `funktion_je_mitglied_haelfte`, `beispiel_verstoss_strafe`. |
| 13 | 3 | V `taxe_grenzfall`, Kopf | Lesart „bleibt“ gegen „streng höher“ | Kopf sagt, das Beispiel zeige den Unterschied; der Satz zeigt nur eine Lesart. | Gegenlesart im Satz mitrechnen oder Behauptung streichen. |
| 14 | 3 | G Kopf | § 5 Abs 5: Wiederholung ist der siebte Satz | „Satz 6“ (auch Docstring); § 5 Abs 6 Zitat ist nur Satz 2, § 9 Abs 2 Zitat nur Satz 2 und 3; überflüssige Klammer zum Wortlaut. | Satzzahlen berichtigen. |
| 15 | 3 | G `befangenheit_*`, `beispiel_praxis`, `beispiel_verstoss_strafe` | | „länger als 24 Monate“ (Satz nimmt genau 24); zweiter Docstring unverständlich; Rückzahlung im falschen Docstring; „Fünf Tatbestände“, getestet vier. | Docstrings anpassen. |
| 16 | 3 | G `rueckzahlung`, `Ausbildung.reifeDiplom`, `## Nicht modelliert` | § 9 Abs 2: „Findet kein Fachgespräch statt“; § 2 Z 1 lit a: auch „gewerblichen“ und vergleichbare BHS | `fachgespraechFand` und `terminVersaeumt` zugleich wahr wird still angenommen; Docstring nennt „gewerblich“ und vergleichbare BHS nicht; § 5 Abs 1 bis 8 „ohne eigene Rechtsfolge“ stimmt nicht (Abs 5 Einstimmigkeit, Abs 8 Bescheid). | Widerspruch abfangen oder nennen; Texte ergänzen. |

## Phase 1 vs Phase 2
(a) 36 Monate, 20 Stunden, nach der Prüfung: zugelassen (Z 1, Z 2; bei Z 3 erst 72). Gleich.
(b) 35 Monate: nicht zugelassen. Gleich.
(c) Beginn vor der Prüfung: nur die Zeit danach zählt. **Abweichung:** Modell stets `offen` (Nr. 1).
(d) Wiederholung einmal je Antragsverfahren, nur nach Nichtbestehen. **Abweichung:** Modell prüft das Nichtbestehen nicht (Nr. 5).
(e) Ohne Verschulden 6 Tage: Funktionsanteil zurück; 7 Tage: zurück; 6 Tage mit Verschulden: verfällt. Gleich. **Abweichung:** die Höhe 50 % folgt nur aus der DV für land-/forstwirtschaftliche Verfahren (Nr. 3).
(f) 200 bis 15 000 Euro für Z 1 bis 5. Gleich.
(g) 100 000 bzw. 101 000 Cent; 50 % (je Mitglied 25 %), 45 %, 5 %. Gleich, mit derselben Einschränkung wie (e).
(h) IngG ab 1. 5. 2017, DV ab 19. 6. 2018 (Datum laut INDEX). Gleich.

Sonst stimmen Zahlen und Grenzen (36/72 Monate, 20 Stunden inklusiv, 7 Tage inklusiv, 24 Monate als genannte Lesart, Strafrahmen). Die zitierten Rechtssätze stehen in der Auszugsdatei.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Nicht geändert: Die Praxis vor der Reifeprüfung bleibt `offen` (Wortlaut „nachfolgend“ gegen VwGH 2013 zum IngG 2006). Der Kopf nennt den Widerspruch jetzt; Entscheidung offen, siehe PR.md. |
| 2 | Kopf korrigiert: Der Wortlaut der Fassung 2006 ist nicht geprüft; Übertragung als Analogie; Rechtssatz zitiert wie in der Auszugsdatei. |
| 3 | Behoben: Die Taxe nach § 3 DV gilt für das Verfahren nach § 6 (Hochschule); `rueckzahlung` nimmt den Anteil als Eingabe; das Modell rechnet die Taxe für § 5 nicht. |
| 4 | Behoben: Antwort „Nein“. |
| 5 | Behoben: `wiederholungZulaessig` nimmt `bestanden` auf. |
| 6 | Behoben: Fragen fragen nach dem Beginn des Verfahrens, nicht nach dem Antrag. |
| 7 | Teilweise: § 2 DV Abs 1 und 2 im Kopf genannt; die Fachbezogenheit bleibt Wertung. |
| 8 | Behoben: Altfälle vor 1. 5. 2017 und die Übergangsregel des § 5 Abs 2 Satz 2 sind als `none` angegeben. |
| 9 | Behoben: „Tatbestand erfüllt“, Verschulden nicht geprüft. |
| 10 | Behoben: „nächsthöheren“; Frage als Antwort mit Wert. |
| 11 | Behoben: Antworten beginnen mit Ja, Nein oder Offen. |
| 12 | Behoben: Namen in Befunden und Modultabelle geändert; geprüft mit dem Namensprüfer. |
| 13 | Behoben: Grenzfall-Kommentar auf die Lesart beschränkt. |
| 14 | Behoben: Satz 7 (Wiederholung), Satz 2 (§ 5 Abs 6), Satz 2 und 3 (§ 9 Abs 2). |
| 15 | Behoben: Docstrings angepasst; fünf Tatbestände mit Beispiel. |
| 16 | Teilweise: Gleichzeitiges Fachgespräch und Versäumnis ist als unsinnig benannt; § 5 Abs 8 als eigene Rechtsfolge genannt; „gewerblich“ und Schulliste ergänzt. |
