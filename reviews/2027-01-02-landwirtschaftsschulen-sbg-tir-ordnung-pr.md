# Review: Land- und forstwirtschaftliche Schulen Salzburg und Tirol (Schulverhältnis), 2. Januar 2027

Zweite, unabhängige Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand: `SbgLWSchG/Schulverhaeltnis.lean`,
`TirLWSchG/Schulverhaeltnis.lean`, `Fragen/LandwirtschaftsschulenSbgTir.lean`. Gelesen wurden die Gesetzestexte (Stand
31. 12. 2026), § 45 Slbg und § 71 Tir. Nicht gebaut; die Gegenbeispiele folgen unmittelbar aus den Definitionen.
Rechtssatzabfrage wiederholt (Salzburg, Landesverwaltungsgerichte; Tirol, Verwaltungsgerichtshof): je 0 Treffer.
Nicht gelesen: Materialien, die Verordnungen neben den Gesetzen.

## Klasse 1

Kein Fund.

## Klasse 2: Widerspruch zum Gesetzestext

1. **Freiwillige Wiederholung: Das frühere, günstigere Zeugnis wirkt weiter.** `TirLWSchG.Schulverhaeltnis.aufsteigen`,
   `nachNoten`, Satz `zwei_nichtGenuegend` („Mit zwei oder mehr ‚Nicht genügend‘ steigt niemand auf“) und
   `SbgLWSchG.Schulverhaeltnis.aufsteigen`. § 90 Abs 2 Satz 4 Tir und § 59 Abs 2 Satz 4 Slbg: „Die Berechtigung … zum Aufsteigen
   richtet sich nach diesem Jahreszeugnis, es sei denn, dass das vor der Wiederholung der Schulstufe ausgestellte … günstiger
   ist.“ Freiwillig wiederholen darf nur, wer schon zum Aufsteigen berechtigt ist (Satz 1). Gegenbeispiel: berechtigt,
   freiwillig wiederholt, im zweiten Durchgang zwei „Nicht genügend“: Nach dem Gesetz bleibt die Berechtigung, das Modell
   sagt `nichtBerechtigt`, und der Satz behauptet das für alle. Vorschlag: Eingabefeld `freiwilligWiederholt` in `Zeugnis`
   (beide Länder), dann `berechtigt`; `zwei_nichtGenuegend` um die Voraussetzung ergänzen; `@key …/p90/abs2/satz4` und
   `…/p59/abs2/satz4` setzen. Die beiden Stellen sind heute weder zugeordnet noch unter „Nicht modelliert“ genannt.

## Klasse 3: zu weit behauptet

2. **`@key` deckt Nichtmodelliertes.** `SbgLWSchG.Schulverhaeltnis.abgemeldet` trägt `@key 20001169/p61/abs2` für den ganzen
   Absatz; abgebildet ist nur lit c. Lit a (schriftliche Abmeldung), b (Ende des Lehrverhältnisses), d und e fehlen auch unter
   „Nicht modelliert“. Ebenso `suspendierung` mit `@key …/p76/abs3/satz2`: Der Halbsatz „sie ist unverzüglich aufzuheben,
   sobald sich … ergibt, dass die Voraussetzungen … nicht oder nicht mehr gegeben sind“ ist nicht abgebildet (in Tirol
   § 106 Abs 4 Satz 3, ohne Zuordnung). Vorschlag: Tag auf `p61/abs2/litc` verengen, übrige Buchstaben und die Aufhebung
   als nicht modelliert nennen (oder die Aufhebung als Eingabe führen).

## Klasse 4: kleinere Unschärfen

3. **Tirol, zweite Wiederholung nach Verlängerung.** `TirLWSchG.Schulverhaeltnis.wiederholen false 1 true = .darf` und
   `frage_tir_zweimal_wiederholen`. § 90 Abs 3 sagt „insgesamt höchstens einmal“ und erlaubt die Verlängerung der
   Höchstdauer; anders als § 59 Abs 3 Satz 2 Slbg sagt er nicht, dass dann nochmals wiederholt werden darf. Die Lesart ist
   vertretbar, steht aber nirgends als Lesart. Vorschlag: unter „Wortlautfragen“ nennen und in der Antwort kennzeichnen,
   oder `offen`.
4. **Nicht genannte Rechtsfolgen.** § 117 Abs 3 und 4 Satz 2 Tir, § 99 Abs 3 und 4 Satz 2 Slbg (vorläufiger Besuch der
   nächsten Stufe bis zur Entscheidung), § 117 Abs 2 bzw. § 99 Abs 2 Sätze 2 bis 4 (Übergang der Zuständigkeit),
   § 102 Abs 5 Satz 2 Tir und § 72 Abs 6 Satz 2 Slbg (Wiederaufnahme) fehlen unter „Nicht modelliert“.
5. **`werktagsfrist` (Slbg): „ohne Samstag“ lässt auch Karfreitag und 24. Dezember aus**, die Werktage sind. Beispiel:
   Beginn 18. 12. 2026, fünf Werktage: mit Samstag 24. 12., ohne Samstag wörtlich 28. 12.; das Modell rechnet 29. 12. und
   gibt dort `offen` statt `nein`. Vorschlag: für die zweite Zählung nur Samstag, Sonntag, Feiertag ausnehmen, oder die
   Annahme nennen.
6. **Wortlaut:** Doc zu `SbgLWSchG…ausschluss` „Muss die Schule ausschließen“: Den Ausschluss spricht die Schulbehörde aus
   (§ 76 Abs 4). Doc zu `TirLWSchG…stundungZulaessig`: „bei lehrgangsmäßige Berufsschulen“. Die Zeile `-- Modultabelle:`
   der Fragen nennt nur die Berufsschulpflicht, führt aber auch die Sätze zum Schulverhältnis.

## Ohne Fund geprüft

§§ 58, 89 (übrige Fälle), 57, 88, 54 Abs 3 und 4, 81 Abs 3, 59, 60, 72 Abs 6 mit § 61 Abs 2 lit c, 102 Abs 5, 76 Abs 1, 106
Abs 1 und 2, 94 Abs 4, 5 Abs 4, 97, 115, 100, 117a, 99 und 117 (Dauern); § 45 Slbg und § 71 Tir; Prüfblatt „keine Wirkung“
(§§ 83, 129 Tir, § 56 Slbg). Die Sätze `berufsschule_braucht_hoehere_stufe`, `schulpflichtige_keine_abmeldung`,
`berufsschule_keine_abmeldung` und `wiederholer_mit_einem_nichtGenuegend` halten, was ihre Docstrings sagen.

Keine Rechtsauskunft.

## Erledigung

| Fund | Erledigung |
|---|---|
| Aufsteigen nach freiwilliger Wiederholung | Neues Pflichtfeld `freiwilligWiederholt` in beiden Ländern; dann `berechtigt`; `zwei_nichtGenuegend` entsprechend eingeschränkt. |
| `abgemeldet` Stellen-Tag | Auf lit c verengt, übrige Buchstaben als nicht modelliert. |
| `suspendierung` Aufhebung | In Docstring und Tag als nicht modelliert genannt. |
| Tirol, Wiederholen nach Verlängerung | `wiederholen` und `freiwilligBewilligen` antworten `offen`; Frage angepasst. |
| Nicht modelliert | Vorläufiger Besuch, Zuständigkeit und Wiederaufnahme genannt. |
| Werktagsfrist, Karfreitag und 24. 12. | Annahme im Docstring genannt; dort bleibt mehr `offen`. |
| Doc-Kommentare, Modultabelle der Fragen | Berichtigt. |
