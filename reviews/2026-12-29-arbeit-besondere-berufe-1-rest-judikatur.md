# Judikatur-Gegenlesung: TAG, GutsAngG, THRG 

Nur gelesen, nichts geändert. „Gelesen“ heißt: Fundstellen per Suche (Paragraph/Gesetz) und deren Absätze, nicht jede Entscheidung ganz.

## Ergebnis
Keine gespeicherte Entscheidung widerlegt eine Rechnung zu TAG §§ 9, 15, 17, 25–27, 44 oder GutsAngG §§ 8, 17, 18, 20, 22, 41. Eine Bedingung zu THRG § 25 gilt im Modell als erledigt (1). Der Rest sind Docstrings/Fragen.

## 1. THRG § 25 Abs 1: Verkürzung (wichtigster Punkt)
OGH 6 Ob 11/93, 6 Ob 275/07w (Stand 26.11.2008), RS0050443, ECLI:AT:OGH0002:1994:RS0050443, Norm u.a. Tir HöfeG § 25: »Voraussetzung für eine Nachtragsabhandlung ist eine Verkürzung des weichenden Miterben gegenüber der normalen nichtbäuerlichen Erbfolge.«
`THRG.Hoefe.nachtragPflicht` liefert sicher `.ja` ohne diese Voraussetzung; der THRG-Kopf nennt sie nicht (die Spannung in `Hoefe/Gemeinsam.lean` nennt nur § 21 KEHG). Gleiches gilt für `KEHG.Erbhof.nachtragPflicht` und `Fragen/HoefeErbe.frage_nachtrag_kaernten`.
Fix: in `nachtragsPflicht` (gemeinsam) eine Wertung `verkuerzung` ohne Voreinstellung `.ja` per `Wertung.und` verknüpfen; Beispiele mit `.ja`/`.offen`. Mindestens: Annahme „Verkürzung liegt vor“ in beide Docstrings und in die Antwort der Kärntner Frage, Spannung auf THRG § 25 erweitern.

## 2. THRG § 25 Abs 4 Z 1: Verwendung
OGH 6 Ob 27/13h, 8.5.2013 (zur Fassung vor BGBl I 87/2015).
- RS0128827, ECLI:AT:OGH0002:2013:RS0128827: Schuldentilgung kann Investition sein, Tilgung der Ausgleichszahlung an die weichenden Erben aber nicht, wenn Hofstelle oder Hofteil veräußert wird.
- RS0128826, ECLI:AT:OGH0002:2013:RS0128826: Eigenleistungen beim Neubau der Hofstelle zählen (Rechtssatz schreibt »§ 25 Abs 1 Z 4«, gemeint Abs 4 Z 1).
`verwendet` ist Eingabe, keine falsche Antwort. Fix: THRG-Kopf („sie sind in dieser Fassung nicht gelesen“) ersetzen und beide Sätze bei `nachtragPflicht` nennen; in `Gemeinsam.lean` („Schuldentilgung und Eigenleistungen als Verwendung … nicht gelesen“) die Ausnahme ergänzen.

## 3. THRG § 25: Tatbestand und Ausnahme (Docstring)
- RS0122789 (6 Ob 171/07a, 6 Ob 275/07w), RS0124373 (6 Ob 275/07w, 26.11.2008, ECLI:AT:OGH0002:2008:RS0124373): nur Rechtsgeschäft des Anerben unter Lebenden; überträgt erst dessen Anerbe, haben nur die Miterben des neuen Anerben Ansprüche. Steht in `Gemeinsam.lean`, nicht im THRG-Kopf.
- RS0012934 T4 (ECLI:AT:OGH0002:1965:RS0012934): bei (teilweise geschenkter) Übergabe unter Lebenden an einen gesetzlichen Erben gelten die Grundsätze der Nachtragserbteilung analog. `nachtragPflicht` setzt einen Erbfall (`tod`) voraus: als „nicht modelliert“ nennen.
- RS0124372 (ECLI:AT:OGH0002:2008:RS0124372): Verwandte gerader Linie bereits als `.offen` geführt, passt. `anFamilie = true → .nein` gilt nur für diesen Erwerb, nicht für die Weiterübertragung (§ 25 Abs 3): in den Docstring.
- §§ 22, 23: kein gespeicherter Rechtssatz. RS0132993 betrifft nur AnerbenG § 18.

## 4. TAG § 27: Kollektivvertrag
OGH 9 ObA 11/22s (24.11.2022, ECLI:AT:OGH0002:2022:009OBA00011.22S.1124.000, Rz 16), 8 ObA 58/22w (21.11.2022, ECLI:AT:OGH0002:2022:008OBA00058.22W.1121.000, Rz 18): nach § 10 Abs 2 Bundestheater-Ballett-KV muss die Mitteilung nach mehr als fünf Jahren bis 15. Oktober der Spielzeit zugehen.
`TAG.Kuendigung.nichtverlaengerungRechtzeitig` gibt dort bis 31. Jänner sicher `.ja`. Der Kopf sagt „Kollektivvertrag nicht eingegeben“, der Funktions-Docstring nicht. Fix: dort „ohne vorverlegenden Kollektivvertrag (§ 27 Abs 3; z. B. § 10 Abs 2 Ballett-KV: 15. Oktober)“. Keine Frage zu § 27 vorhanden.
Hinweis ohne Änderung: beide Entscheidungen umschreiben § 27 Abs 1 mit „für bestimmte Zeit **oder** mindestens für ein Jahr“; der Gesetzestext (NOR40123178) sagt „**und**“. Das Modell folgt dem Text.

## 5. TAG §§ 9, 25–27: Gastverträge, frühere Fassung
OGH 9 ObA 77/22x (24.11.2022, ECLI:AT:OGH0002:2022:009OBA00077.22X.1124.000, Rz 10–11): § 41 **Abs 2** (alt) schließt u.a. § 9 und die Beendigungsregeln für Gäste aus; subsidiär ABGB (§ 40 TAG; §§ 1154b, 1155, 1162b).
Die Köpfe von `TAG/Entgelt.lean` und `TAG/Kuendigung.lean` nennen nur Abs 4/5 (Fassung ab 1.9.2025, NOR40263207). Bis 31.8.2025 (NOR40123192) war es Abs 2, ohne die Ausnahme des heutigen Abs 5. `stufe` rechnet ab 2014. Fix: Satz ergänzen „vor 1.9.2025: § 41 Abs 2 aF, für Gäste gilt § 9 gar nicht“.

## 6. GutsAngG
- § 41 Abs 2: OGH 8 ObA 31/08d (27.5.2008, ECLI:AT:OGH0002:2008:008OBA00031.08D.0527.000; zum AngG/Arbeiterbereich, Analogie): Übertrittsvereinbarung nach § 47 BMVG, noch 2002 geschlossen, ist wirksam. `altesRechtAnwendbar` deckt das (`bmvgAbweichung` → `.offen`). Aber die Antwort zur Abfertigungsfrage in `Fragen/ArbeitBesondereBerufeRest.lean` (9000 Euro) nennt nur „ohne abweichende Verordnung“. Fix: „und ohne Übertrittsvereinbarung nach § 47 BMVG“.
- § 22 Abs 1: OGH 9 ObA 68/07a (7.2.2008, ECLI:AT:OGH0002:2008:009OBA00068.07A.0207.000): Naturalbezüge mit tatsächlichem Wert, KV kann das nicht kürzen; § 22 entspricht weitgehend § 23 AngG. Deckt sich mit dem Kopf.
- §§ 8, 17, 18, 20: in den gespeicherten Volltexten keine Aussage gefunden.

## Köpfe aktualisieren
Alle TAG-Module: „Die Entscheidungen sind nicht inhaltlich ausgewertet“ → die zehn jüngsten wurden auf die modellierten Paragraphen durchsucht (einschlägig nur 9 ObA 11/22s, 8 ObA 58/22w, 9 ObA 77/22x); übrige nicht gelesen. GutsAG/Entgelt und /Kuendigung entsprechend. Die anderen TAG-Entscheidungen betreffen §§ 18, 24, 31, 38, Unionsrecht.

## Gelesen
Die zehn jüngsten Treffer der Wortsuche zum Theaterarbeitsgesetz und Entscheidungen zum Gutsangestelltengesetz (nur die Stellen zu den modellierten Paragraphen), darunter 9 ObA 11/22s, 8 ObA 58/22w, 9 ObA 77/22x, 8 ObA 31/08d, 9 ObA 68/07a; die Rechtssätze zu Höferecht (RS0050443, RS0128826, RS0128827, RS0122789, RS0124373, RS0012934, RS0124372); Gesetzestext TAG §§ 25, 27, 41 und THRG § 25.

## Nicht gelesen / offen
RS0008979 (nur Kurzfassung), die Listen von BVwG und LVwG, die übrigen OGH-Treffer (u. a. 8 ObA 92/20t, 8 ObA 68/20p, 9 ObA 94/16p, 8 ObA 92/10b), die GutsAngG-Rechtssätze 1955 und 1961 im Volltext, 2 Ob 805/50, 4 Ob 35/50.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 Verkürzung | `nachtragsPflicht`, `THRG.Hoefe.nachtragPflicht` und `KEHG.Erbhof.nachtragPflicht` haben die Wertung `verkuerzung` ohne Voreinstellung; Beispiele für `ja`, `offen`, `nein`; Frage und Spannung angepasst. |
| 2 Verwendung | Docstring `nachtragPflicht`, Kopf THRG und `Hoefe/Gemeinsam.lean` nennen RS0128826 und RS0128827. |
| 3 Tatbestand und Ausnahme | Docstring THRG: Rechtsgeschäft unter Lebenden, analoge Anwendung nicht modelliert, Reichweite von `anFamilie`. |
| 4 Ballett-KV | Docstring `nichtverlaengerungRechtzeitig` nennt den Vorbehalt des Kollektivvertrags. |
| 5 § 41 frühere Fassung | Köpfe `TAG/Entgelt` und `TAG/Kuendigung` ergänzt. |
| 6 GutsAngG | Antwort zur Abfertigungsfrage nennt die Übertrittsvereinbarung als Analogie. |
| 7 Köpfe | Lektüre der Entscheidungen so beschrieben, wie sie geschah. |
