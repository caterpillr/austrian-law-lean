# Review: Verwaltungsabgaben, Reichweite der Befreiung bei Geburt (Issue #966)

Prüfung durch einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden nur die fünf
Gesetzestexte (`LKT40016143`, `LOO40021239`, `LBG40022449`, `LST40036614`, `LSB40024865`) und die Signatur gelesen und die
Antworten festgehalten, danach Änderung und Modell. Kein Build und kein Gate (ein anderer Lauf baute). Die Funde sind durch Lesen
der Definition belegt. Klasse 2 bis 4 nach der Einteilung des Skills; Klasse 1 hier auch für ein falsches Ergebnis.

Dateien: `LandesAbg/Verwaltungsabgaben.lean` (V), `LandesAbg/VerwaltungsabgabenAllaussagen.lean` (A).

## Übereinstimmungen mit der eigenen Lesung

* Kärnten, Oberösterreich: Der Nachweis nach einer Verleihung an ein sechs Monate altes Kind ist nicht befreit (beide nehmen ihn
  wörtlich aus). Verleihung und Erstreckung ebenso, auf beiden Ebenen.
* Steiermark: Die Amtshandlung zum Nachweis eines drei Monate alten Kindes ist bei den Landesverwaltungsabgaben befreit; die
  Gemeindeverwaltungsabgaben nennt § 1 Abs 5a nicht.
* Steiermark, Nachweis nach Verleihung, Land: `befreit` (§ 1 Abs 5a Z 1 unterscheidet nicht nach der Art des Erwerbs; im Modell
  als Lesart genannt).
* 24 Monate befreit, 25 nicht (bestehende Lesart, Annahme 5); Salzburg nur Bestätigungen, beide Ebenen.
* Die neuen Gesetzeszitate in V und in den Fragen stehen wörtlich im Normtext.

## Funde

| Nr | Klasse | Deklaration | Befund |
|---|---|---|---|
| 1 | 1 | V `Gegenstand.amtshandlungZumNachweis`, `geburtBefreit` (Burgenland, Steiermark) | Mehr Tatsachen verschlechtern das Ergebnis. Nach dem Docstring ist eine mit dem Nachweis zusammenhängende Amtshandlung, die feststehend unmittelbar durch die Geburt veranlasst ist, als `sonstigeAmtshandlung` einzuordnen. `geburtBefreit .steiermark .land .sonstigeAmtshandlung 3` und `.burgenland .land …` liefern `nichtGeregelt`, obwohl beide Gesetze die zusammenhängenden Amtshandlungen befreien (`amtshandlungZumNachweis`: `befreit`). Für eine zusammenhängende Bestätigung in der Steiermark gilt dasselbe (`.bestaetigung` → `nichtGeregelt`). Vorschlag: Zusammenhang und Unmittelbarkeit getrennt führen (zweiter Konstruktor oder Feld), damit Kärnten und Oberösterreich bei Unmittelbarkeit `befreit` behalten und Burgenland und Steiermark bei Zusammenhang immer; dazu ein Satz. |
| 2 | 2 | V `geburtBefreit` (Burgenland), `amtshandlungZumNachweis` | Der Gegenstand schließt einen Nachweis nach Verleihung nicht aus (anders als `nachweis`). Im Burgenland ist dann die Amtshandlung zum Nachweis `befreit`, der Nachweis selbst (`nachweisZurVerleihung`) aber `nichtGeregelt`. Die Klammer in § 2 Abs 4 führt die Amtshandlungen nur im Zusammenhang mit einem Nachweis an, der zu den unmittelbar durch die Geburt veranlassten Schriften gehört. Vorschlag: den Gegenstand auf den Nachweis ohne Verleihung beschränken oder den Verleihungsfall für das Burgenland offen lassen. |
| 3 | 2 | V `geburtBefreit`: Kärnten, Oberösterreich `.amtshandlungZumNachweis`; Burgenland `.land .nachweisZurVerleihung` | Nach 24 Monaten liefert das Modell `nichtGeregelt`, etwa `.kaernten .land .amtshandlungZumNachweis 25`. Die Befreiung bei Geburt scheidet dann aus dem Alter allein fest aus (feststehend schlägt offen, AGENTS.md 3.2): richtig wäre `nichtBefreit`. Im Burgenland gilt das auch für die schon vorher offene `.sonstigeAmtshandlung`. |
| 4 | 4 | V Befunde („fünf Länder, fünf Reichweiten“), Zeile `-- Modultabelle` („fünf Reichweiten“) | Kärnten und Oberösterreich haben jetzt gleichen Wortlaut und denselben Zweig: Es sind vier Reichweiten. |
| 5 | 4 | A `geburt_reichweite_beispiele` (Docstring) | Veraltet: „die Steiermark nur den Nachweis“ (jetzt auch zusammenhängende Amtshandlungen und Nachweis nach Verleihung); das Burgenland hat im Modell nicht nur Bestätigungen. |
| 6 | 4 | V `geburt_zusammenhang_nachweis` (Docstring) | „in Kärnten, Oberösterreich und Salzburg sagt der gelesene Wortlaut zu ihnen nichts“ geht für Kärnten und Oberösterreich zu weit: Die allgemeine Klausel erfasst unmittelbar veranlasste Amtshandlungen. Besser: „nennt sie nicht eigens“. |
| 7 | 4 | V `## Rechtsprechung`, neuer Punkt | „keine Entscheidung gefunden“ ohne die Grenzen der Suche: Normsuchen zu K-LVAG, Burgenland und Steiermark nicht ausgeführt, 13 LVwG-Treffer zum Gesetzesnamen (auch Kärnten, Steiermark) nur als Liste. Außerdem stehen Suchbegriffe in „…“, nach Hausstil ‚…‘. |
| 8 | 4 | V `## Nicht modelliert` | „die steirische Gemeinde-Verwaltungsabgaben-Verordnung 2026 wurde im RIS nicht gefunden“ steht gegen Tabelle und Befund derselben Datei, die aus LGBl. Nr. 92/2026 18 Euro nennen. Gemeint ist: konsolidiert bei der Titelsuche nicht gefunden, auf Befreiungen nicht geprüft. |

## Prüfblatt und RIS-Seiten

* Oberösterreich lit e: Fassungen 31. 12. 2008, 31. 12. 2010 und geltend gleich; Fassung 31. 12. 2002 ohne Geburtsregel;
  LGBl. Nr. 43/2008 Art II (1. Mai 2008, Sachverhalte nach dem 30. April 2008) bestätigt. Die Fassungen 2011 bis 2019 sind nicht gelesen.
* Kärnten: Fassung 22. 12. 2021, § 1 Abs 4 lit g, inhaltlich gleich; geltend ab 23. 12. 2021: bestätigt.
* Rechtsprechung, Stichprobe: VwGH, Suchworte Verwaltungsabgabe Geburt: drei Treffer (2013/01/0048 bis 0050, alle 24. 4. 2013,
  Staatsbürgerschaft): bestätigt. Die Suche nach der Wendung unmittelbar durch die Geburt: keine Treffer: bestätigt.
* Das Prüfblatt nennt bei der LVwG-Normsuche (Oberösterreich, 0 Treffer) nicht, dass die Schreibweise der Norm laut Lesebericht
  unbestätigt ist; die 0 trägt daher nichts.

## Beobachtungen zu Bestehendem (nicht Teil der Änderung)

* `nachweis` ist in Kärnten und Oberösterreich `befreit`, ohne dass die Unmittelbarkeit als Annahme beim Konstruktor steht.
* Salzburg `nachweis` bleibt `nichtGeregelt`; ob der Staatsbürgerschaftsnachweis eine Bestätigung nach § 2 Abs 1 lit e Z 8 ist,
  wurde hier nicht geprüft.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigt durch |
| --- | --- |
| 1 (Klasse 1) | Neuer Gegenstand `veranlassteAmtshandlungZumNachweis` (Zusammenhang und unmittelbare Veranlassung zugleich): Burgenland, Steiermark (Land), Kärnten, Oberösterreich bis 24 Monate befreit; Docstrings von `bestaetigung`, `sonstigeAmtshandlung`, `amtshandlungZumNachweis` abgegrenzt; Fälle in `geburt_zusammenhang_nachweis`. |
| 2 (Klasse 2) | `amtshandlungZumNachweis` bezieht sich ausdrücklich auf `nachweis` (ohne Verleihung); Amtshandlungen zum Nachweis nach Verleihung stehen unter „Nicht modelliert“. |
| 3 (Klasse 2) | Nach 24 Monaten `nichtBefreit` für `amtshandlungZumNachweis` (Kärnten, Oberösterreich) und `nachweisZurVerleihung` (Burgenland, Land), mit Beispielen. |
| 4 | „vier Reichweiten“ in Befunden und Modultabelle. |
| 5, 6 | Docstrings von `geburt_reichweite_beispiele` und `geburt_zusammenhang_nachweis` berichtigt. |
| 7 | Grenzen der Suche im Kopf genannt, Suchworte in ‚…‘; im Prüfblatt die unbestätigte Schreibweise der Norm. |
| 8 | Satz zur steirischen Gemeindeverordnung 2026: Text für diese Frage nicht geprüft. |
