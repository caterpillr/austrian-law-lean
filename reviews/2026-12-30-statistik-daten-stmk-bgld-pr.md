# Review vor dem PR: Stmk. Dokumenten-Weiterverwendungsgesetz (20000057), `StmkDWG`, Fragen StatistikDaten1 (30. 12. 2026)

Unabhängig, ohne Build. Blind nachgerechnet: einig bei 31. 12. 2026, 3./4. 1. 2027, 15. 12. 2026, 26. 1. 2027, EZB + 5, 14 Tagen, 120 Monaten, 18./19. 7. 2043; uneinig bei Nr 1, 3, 4 und 5.

| Nr | Kl | Datei, Deklaration | Satz des Gesetzes, Eingabe | Fund → Behebung |
|---|---|---|---|---|
| 1 | 2 | `Fragen/StatistikDaten1`, `frage_stmk_bearbeitungsfrist` | § 10 Abs 2: „kann die Frist um weitere vier Wochen verlängern“; § 10 Abs 1 Satz 2: Beginn mit Einlangen bzw. fristgerechter Verbesserung | Antwort „Ja“ auf „muss die Behörde bis 31. 12. entscheiden?“. Bei komplexem Antrag (rechtzeitig mitgeteilt) oder Verbesserungsauftrag: nein. → „Nein, nicht in jedem Fall“, beide Ausnahmen und „am 3. Dezember eingelangt“ nennen; „nicht berechnet“ (Modellsprache) streichen. |
| 2 | 2 | ebenda, `frage_stmk_sonntag` | § 10 Abs 2 wie oben | „am 4. Jänner nur, wenn das Ende verschoben wird“ ist falsch: auch nach einer Verlängerung ist der 4. 1. rechtzeitig. → „ohne Verlängerung“ ergänzen, ebenso im Docstring von `bearbeitungsfrist`. |
| 3 | 2 | `StmkDWG/Entgelt`, `ausnahmeAusschliesslichkeit` | § 8 Abs 2 Satz 3: „ist jedenfalls eine Bestimmung aufzunehmen“, ohne genannte Rechtsfolge. Eingabe `false .ja .nein` | Ergebnis `some .nein`; die Ungültigkeit ohne Klausel steht nicht im Gesetz (AGENTS: Ordnungsvorschrift ist kein Ausschlussgrund; fest verdrahtete Lesart ohne Beispiel). → `offen` bei fehlender Klausel. Zudem meint das Gesetz ein „besonderes Kündigungsrecht“ für den Wegfall des Grundes, nicht irgendeines (Frage und Docstring). |
| 4 | 2 | ebenda, `einnahmenObergrenze` | § 6 Abs 3: „zuzüglich einer angemessenen Gewinnspanne nicht übersteigen“. Eingabe `100000 110000 1000`, EZB 200 | Ergebnis `true`, obwohl höchstens 7 % angemessen sind, also 107 000 Cent. → `ezbZins` als Eingabe, mit `min gewinnspanne (ezbZins + 500)` rechnen. |
| 5 | 2 | `StmkDWG/Verfahren`, `rechtsschutzantragFrist` und Beispiel | § 12 Abs 2: AVG anzuwenden. Zugang 1. 12., Antrag am 15. 12. zur Post, Einlangen 17. 12. | Modell und Beispiel sagen ab 16. 12. sicher `nein`; nach § 33 Abs 3 AVG zählt der Postlauf nicht. Außerdem ist § 33 Abs 2 hier `offen`, beim Bescheid fest. → Postlauf rechnen (`rechtzeitigMitPostlauf`, Ende fest) oder beides ausdrücklich als offene Lesart mit `offen`. |
| 6 | 2 | beide Module | § 1 Abs 2, § 2: „Dieses Gesetz gilt … nicht für“ (z. B. Z 4, geistiges Eigentum Dritter). Eingabe: solches Dokument, `false .nein .ja` | `some .nein`, obwohl § 8 dafür nicht gilt. Geltungsbereich ist weder Eingabe noch Annahme noch unter „Nicht modelliert“; Prüfblatt „§ 2 keine Wirkung“ trifft nicht zu. → Annahme „Dokument fällt unter das Gesetz“ in Köpfe und Fragen, § 2 samt Vorbehalt Rechtsschutz nennen. |
| 7 | 3 | `gewinnspanneZulaessig` | § 3 Z 10: „von der Europäischen Zentralbank festgesetzten Zinssatz“ | Welcher EZB-Satz, ist nicht gesagt (keine Annahme dazu); ein negativer Satz ist als `Nat` nicht eingebbar, mit 0 wird die Grenze zu hoch. → `Int` oder Annahme. |
| 8 | 3 | `Entgelt`, „Rechtsprechung“ | — | „Nicht abgefragt … beim Reader angefordert“ widerspricht `Verfahren` (Suche am 30. 12.). Wiederholt mit „Dokumenten-Weiterverwendungsgesetz“: VwGH 0, VfGH 0, LVwG 1 (Vorarlberg, Auskunftspflicht); Justiz nicht gesucht. → Köpfe angleichen; Prüfblatt, PR-Text und Übergabe ebenso („ausstehend“, „nicht abgefragt“). |
| 9 | 3 | `Entgelt`, „Nicht modelliert“ | § 8 Abs 2 Satz 2: „mindestens jedoch alle drei Jahre zu prüfen“; Sätze 4 und 5: Veröffentlichung | „§ 8 Abs 2 Satz 3 … alle sieben Jahre“ ist falsch (Satz 3 ist das Kündigungsrecht; sieben Jahre nur Abs 3). Dreijahresprüfung, Zweimonats-Veröffentlichung und Stichtag 15. 7. 2019 fehlen. → berichtigen. |
| 10 | 3 | `Entgelt`, „Geltungsbeginn“ | § 18 Abs 3 nennt „§ 8 Abs. 2, 3 und 4“, nicht Abs 1 | § 8 Abs 2 und 3 stehen zugleich „ab 29. Jänner 2022“ und „ab 18. Juli 2015“; „keine Antwort“ für Älteres stimmt nicht, `einnahmenObergrenze` und `ausnahmeAusschliesslichkeit` haben kein Datum. → Satz neu fassen. |
| 11 | 3 | `Entgelt` „Befunde“, `Verfahren` „Geltungsbeginn“ | Zitatform | „jedenfalls aufzunehmen“ steht nicht so im Gesetz; „Geltungsbeginn“ ist kein Normwortlaut. → ‚…‘. |
| 12 | 3 | `frage_stmk_ausschliesslich` | — | „Ja oder nein“-Frage, Antwort beginnt mit „Nur ausnahmsweise“. → mit „Ja“, „Nein“ oder „Offen“ beginnen. |
| 13 | 3 | `Verfahren`, Modultabelle und „Befunde“ | — | `rechtsschutz_kuerzer_als_bearbeitung` ist reine Arithmetik (Fristen mit verschiedenem Beginn) und kein Schlüsselsatz. „ein Ende nur als `offen`“ gilt nur bei freiem Endtag. → ändern. |
| 14 | 3 | `Verfahren`, `wochenEnde` | Art 5 EuFrÜb (`Grundlagen/Fristende`): Verlängerung bei Fristen, vor deren Ablauf zu handeln ist, auch im Verwaltungsrecht | Als Grund für eine Verschiebung nicht erwähnt; „das Gesetz sagt nicht“ ohne diesen Hinweis. `offen` ist vertretbar. → als Gegenlesart nennen. |
| 15 | 3 | alle drei Dateien | — | Kein einziger Tag `@key`/`@nicht-modelliert`, der PR-Text behauptet Stellen-Tags. → Tags setzen oder Satz streichen. |

Ohne Fund: übrige Gesetzeszitate (maschinell gegen den Volltext), 14-Tage-Grenze, Höchstendtag, Bescheidfrist; Prüfblatt §§ 7a, 11, 12b erneut gelesen.

## Erledigung (30. Dezember 2026)

Befunde 1 bis 14 bearbeitet, die Wortlaute der §§ 3 Z 10, 6, 8, 10 und 18 neu nachgelesen: Fragen neu gefasst (1, 2, 12); fehlende
Kündigungsklausel `offen` mit Satz `ausnahme_ohne_klausel_offen` (3); Einnahmengrenze mit EZB-Satz und Deckel (4); Postlauf als
offene Lesart in `rechtsschutzantragRechtzeitig` (5); Geltungsbereich als Annahme (6); EZB-Satz als `Int` mit Annahme (7); Köpfe zu
Rechtsprechung, Nicht modelliert, Geltungsbeginn und Zitatform berichtigt (8 bis 11); der Arithmetik-Satz ist gestrichen (13);
Art 5 EuFrÜb als Lesart genannt (14). Befund 15: Es werden keine Stellen-Tags behauptet.

Nachtrag der Schlusskontrolle (30. Dezember 2026): Zu Befund 5 bleibt jetzt auch das Ende der achtwöchigen Bescheidfrist an einem freien
Tag `offen` (`bescheidFrist`), weil nicht belegt ist, dass § 33 Abs 2 AVG die Entscheidungsfrist der Behörde verschiebt; und auch bei der
Verbesserung nach § 9 Abs 3 ist der Postlauf `offen` (`eingabeRechtzeitig`).
