Gemini nicht verfügbar; Review durch Claude-Subagent.

# Review: ArbVG Betriebsrat, Größe (§ 50) und Freistellung (§ 117), alle Eingaben

Gegenstand: `AustrianLawLean/ArbVG/BetriebsratAllaussagen.lean` und die zwei neuen Fragen am Ende von `AustrianLawLean/Fragen/Betriebsrat.lean`
(`frage_betriebsrat_ein_mehr`, `frage_freistellung_getrennt`). Quellen: `.ris-cache/NOR40123089.txt` (§ 50), `.ris-cache/NOR40123102.txt` (§ 117);
Modell in `AustrianLawLean/ArbVG/Betriebsrat.lean`. Kein RIS- und Webzugriff; die Lean-Dateien wurden nicht gebaut, die Zahlen von Hand nachgerechnet.

## Ergebnis in Kürze

Kein Fehler der Klasse 1. Alle Sätze beweisen, was die Richtungen in Docstrings und Befunden behaupten; die Zahlenbeispiele stimmen. Zwei Aussagen sind
ungenau (Klasse 2), eine Lücke in der Einbindung (Klasse 3), einige Prosa-Punkte (Klasse 4).

## Prüfungen

1. **Aussage gegen Theorem.**
   * `mitgliederzahl_schritt`: `m n ≤ m (n+1) ≤ m n + 1`, stimmt mit Docstring. Der Befund sagt „höchstens ein Mitglied, nie mehr und nie weniger“ (siehe Fund 4).
   * `mitgliederzahl_sprung_gdw`: nachgerechnet. 5, 10, 20, 51 sind die Sprünge der Staffel; 101, 201, …, 901 (`4 + (n-1)/100` springt bei `n % 100 = 0 → 1`, also an `n+1 = 101, 201, …, 901`);
     ab 1001: `13 + (n-601)/400` springt bei 1001, 1401, 1801 (`(n+1) % 400 = 201`). Der Fall `n = 1000` (Übergang 1000 zu 1001) ist durch den zweiten Zweig (`1000 ≤ n`) erfasst, der erste (`n < 1000`) schließt ihn zu Recht aus.
     Die Prosa im Befund („101 bis 1000 von 101 an eine Hunderterstelle“) deckt das.
   * `freistellung_pos_iff`, `freistellung_mono`, `freistellung_getrennt_mono`: Richtungen und Grenzen (`150 < n`) stimmen mit `freistellungMindestens` und § 117 Abs 1.
   * `freistellung_le_mitgliederzahl`: stimmt (`≤`). Der Zusatz „Die Schranke ist nie scharf“ am Beispielsatz ist falsch, siehe Fund 1.
   * `freistellung_getrennt_unvergleichbar` und `mitgliederzahl_gruppen_unvergleichbar`: beide Existenzaussagen stimmen mit den genannten Zahlen (0 gegen 1; 2 gegen 1; 0 gegen 1; 8 gegen 5), die Richtung `<` ist jeweils richtig zugeordnet.
2. **Gesetzestext.**
   * Wortlaut der Zitate im Kopf (§ 50 Abs 1 zweiter und dritter Satz, § 117 Abs 1, § 117 Abs 2) stimmt Zeichen für Zeichen mit dem Zwischenspeicher. Das Zitat aus § 50 Abs 1 gibt zwei Sätze mit Auslassung des ersten (Staffel bis 100) als einen Absatzteil wieder; für die Prüfung unschädlich.
   * Lesart „keine Bruchteile in § 117“: Der Wortlaut regelt Bruchteile nicht ausdrücklich (im Gegensatz zu § 50 Abs 1 Satz 3), die Lesart ist im Kopf der Allaussagen und im Basismodul als Lesart gekennzeichnet; der Wortlaut gibt sie als Untergrenze her. Sätze, die von ihr abhängen (`freistellung_pos_iff`, `_mono`, `_le_mitgliederzahl`, `_getrennt_*`), sind im Befund so gekennzeichnet. `freistellung_pos_iff` und die Beispiele (151, 701, 3001) hängen von ihr nicht ab; die Lesart wirkt erst ab 6 000 (nicht aussagekräftig für die hier genannten Sätze außer ggf. `_mono`).
   * § 50 je Gruppe: „Betrieben (Arbeitnehmergruppen)“ trägt die Anwendung wörtlich; sie ist als „Anwendung“ gekennzeichnet. In Ordnung.
3. **Fragen.** Rechnung und Antworten stimmen (12, 13, 13; 2, 1, 0, 1). Vorbehalte siehe Funde 2 und 3.
4. **Wörtlichkeit.** Alle wörtlichen Zitate stimmen mit dem Zwischenspeicher. Der Hinweis auf § 50 Abs 2 in der Antwort der ersten Frage gibt den Inhalt sinngemäß wieder, nicht wörtlich, und steht auch nicht in Anführungszeichen.

## Funde

| Nr | Klasse | Datei / Deklaration | Fund | Vorschlag |
|----|--------|---------------------|------|-----------|
| 1 | 2 (irreführend) | `BetriebsratAllaussagen.lean`, `freistellung_le_mitgliederzahl_beispiele` (Docstring „Die Schranke ist nie scharf“) | Bei weniger als 5 Arbeitnehmern sind beide Seiten 0, die Schranke ist dort scharf (`freistellungMindestens n = 0 = mitgliederzahl n` für `n < 5`). Für `n ≥ 5` ist sie tatsächlich echt kleiner. | „nie scharf“ ersetzen durch „bei `n ≥ 5` echt kleiner“ (oder einen Satz `5 ≤ n → freistellungMindestens n < mitgliederzahl n` ergänzen, falls gewollt). |
| 2 | 2 (irreführend) | `Fragen/Betriebsrat.lean`, `frage_betriebsrat_ein_mehr` | Frage „Wächst der Betriebsrat, wenn wir einen Arbeitnehmer mehr einstellen?“: Nach § 50 Abs 2 Satz 2 ist eine spätere Änderung ohne Einfluss auf einen bestehenden Betriebsrat; das Ergebnis `12 → 13` gilt nur für die Zahl am Stichtag (Wahl). Die Antwort „Ja“ steht vorn, der Vorbehalt am Ende; ohne Stichtag ist „Ja“ für einen schon gewählten Betriebsrat falsch. Zudem „Beschäftigte“ in der Frage statt „Arbeitnehmer“ (§ 36 Abs 2: Organmitglieder, leitende Angestellte zählen nicht). | Frage am Stichtag formulieren („Bei der Wahl des Wahlvorstandes gibt es 900 Arbeitnehmer. Hat der künftige Betriebsrat mehr Mitglieder, wenn am Stichtag einer mehr beschäftigt ist?“), Fachbegriff „Arbeitnehmer“ verwenden (so schon die Notiz zu AP 10 in AGENTS.md). |
| 3 | 3 (Lücke) | `Fragen/Betriebsrat.lean`, `frage_freistellung_getrennt` | Antwort sagt „werden freigestellt“; § 117 Abs 1 verlangt einen Antrag des Betriebsrates (Wortlaut „Auf Antrag des Betriebsrates“), das Theorem berechnet nur die Zahl, auf die Anspruch besteht. Ob getrennte oder gemeinsame Betriebsräte bestehen, hängt vom Beschluss nach § 40 Abs 2 ab (im Basismodul als Wertung), das fehlt in der Frage und im Theorem. | In Frage/Antwort „können auf Antrag verlangen“ schreiben und die Voraussetzung (getrennte Betriebsräte bestehen) nennen. |
| 4 | 4 (Prosa) | `BetriebsratAllaussagen.lean`, Befund „Die Mitgliederzahl wächst in Einerschritten“ | „um höchstens ein Mitglied, nie mehr und nie weniger“ liest sich wie „genau eines“; der Satz sagt `≤ n + 1` und Monotonie (Sprünge sind nur an den Stellen von `mitgliederzahl_sprung_gdw`). | „höchstens ein Mitglied mehr und nie weniger“. |
| 5 | 4 (Prosa) | `BetriebsratAllaussagen.lean`, Befund „Beides unter der Lesart …“ | Gilt für `freistellung_mono`, trifft für `freistellung_pos_iff` nicht zu (unabhängig von der Lesart, da nur die Schwellen 150/700/3 000 eingehen). | „Die Monotonie unter der Lesart …“. |
| 6 | 4 (Prosa) | `BetriebsratAllaussagen.lean`, Befunde zu Gruppen | Die Beispiele „zwei Gruppen zu je 4 haben keinen Betriebsrat“ gelten nur bei Anwendung des § 50 je Gruppe; ob so kleine Gruppen einen eigenen Betriebsrat wählen können (§ 40, § 41 Abs 3), steht in „Nicht modelliert“. Ein Querverweis am Beispiel würde das deutlicher machen. | Kurzer Hinweis am Beispiel. |
| 7 | 3 (Lücke, Integration) | `AustrianLawLean/ArbVG/BetriebsratAllaussagen.lean` | Das Modul ist nur von `Fragen/Betriebsrat.lean` importiert; weder `AustrianLawLean.lean`, `site/module.md`, `stand.json` (dateien bei den Einträgen § 50 / § 117), `PLAN.md` noch `site/befunde.md` verweisen darauf (Suche im Arbeitsbaum ohne Treffer). Außerdem fehlt `CORRECTIONS.md`-Eintrag nicht (keine Korrektur), aber ein Stellen-Tag (`@key`) an den Sätzen ist nicht nötig, da das Modul keine Stellen beansprucht. | Beim Integrieren ergänzen (`tools/integrieren.py --eintraege`, Tabelle, Befundseite). |

## Nicht gefunden

Keine verdrehte Ungleichung, kein Rundungsfehler, keine stillen Defaults, kein `sorry`/`axiom`. Das Modul ändert keine Definition. Im Dateikopf stehende Zitate stimmen wörtlich.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Nr | Was geschah |
|----|-------------|
| 1 | Docstring von `freistellung_le_mitgliederzahl_beispiele`: „ab fünf Arbeitnehmern nie scharf“, unter fünf beide 0. |
| 2 | Frage `frage_betriebsrat_ein_mehr` auf den Stichtag und „Arbeitnehmer“ umformuliert, Antwort „Ja, für die Zahl an diesem Stichtag“. |
| 3 | Frage `frage_freistellung_getrennt`: „können auf Antrag freistellen lassen“, Antrag nach § 117 Abs 1 genannt; Voraussetzung getrennter Räte steht in der Frage. |
| 4 | Befund: „höchstens ein Mitglied und senkt sie nie“. |
| 5 | Befund: Lesart nur für Monotonie und Schranke; Beginn über 150 davon unabhängig. |
| 6 | Hinweis auf §§ 40, 41 Abs 3 am Beispiel der kleinen Gruppen. |
| 7 | Integration (stand.json, `AustrianLawLean.lean`, `site/module.md`) im letzten Commit. |

Mutationstest an `ArbVG/Betriebsrat.lean` (Definitionen `mitgliederzahl`, `freistellungMindestens`, `freistellungGetrennt`): 5 Überlebende gegen die alten Sätze (Grenzen 100/101, 1000/1001 und die Summe in `freistellungGetrennt`); die neuen Sätze und Beispiele (`mitgliederzahl_sprung_gdw`, `mitgliederzahl_sprung_beispiele`, `freistellung_getrennt_unvergleichbar`) töten sie.
