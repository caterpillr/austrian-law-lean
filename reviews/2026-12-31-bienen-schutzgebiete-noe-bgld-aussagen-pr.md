# Aussagen-Review: NÖ Bienenzuchtgesetz und Belegstellen Burgenland (31. 12. 2026)

Geprüft nur die Lean-Aussagen (NOeBZG/*, BgldBelegstellen/Schutzgebiet, Fragen/Bienenzucht); nichts gebaut.
Klassen: 1 falsches oder zu sicheres Ergebnis, 2 Verstoß gegen die Modellierungsregeln, 3 Behauptung größer als der Beweis
oder fehlendes Beispiel, 4 Prosa.

## Klasse 1
1. `Abstand.mindestMeter .grundgrenzeFlugfront true = 10`: Ob § 2 Abs 2 Satz 3 auch diese 10 m auf 4 m senkt, nennt der Kopf
   selbst offen. `genuegt … true 9` antwortet trotzdem sicher `false`. Die Lesart ist fest verdrahtet, ohne `offen`, ohne
   Gegenfunktion und ohne Satz, der den Unterschied zeigt.
2. `Bgld.neueWanderungZulaessig false = true`: Eine bloße Negation macht aus „Verbot greift nicht“ ein „zulässig“
   (auch als Satz in `bgld_beispiel_wanderung`).
3. `Bgld.wandervolkDarfBleiben trachtLaeuft` ist die Identität. „Bei Inkrafttreten im Schutzgebiet“ ist keine Eingabe, ein
   neu eingebrachtes Volk bekäme während der Tracht `true`. Ebenso ist `true` („darf bleiben“) nur ein Umkehrschluss.

## Klasse 2
4. Werktage in `untersagungsfristEnde`: Samstag, Karfreitag und 24. Dezember gelten fest als keine Werktage. Das ist als Lesart
   genannt (§ 33 Abs 2 AVG sagt zu „Werktagen“ nichts), aber weder `offen` noch durch einen Unterschiedssatz gezeigt. Beim
   Samstag ist die Gegenlesart naheliegend; dann endet die Frist früher und `nein`/`ja` kippen.
5. `entfernungAnzuordnen (fristgerecht untersagungsgrund : Bool)`: `meldefristW` kann `offen`, `untersagungsgrund` `none` sein;
   die Funktion erzwingt ein `Bool`. „Nur eine verspätete Meldung … verlangt die Entfernung“ ist ein Umkehrschluss aus „wenn“.
6. `bewilligungVerboten`: „durch die Belegstelle eine Beeinflussung … anzunehmen ist“ ist eine Prognose, steht aber als `Bool`.
   Ebenso `sicherheitGefaehrdet` („gefährdet würde“) in `untersagungsgrund` (Wertung nötig).
7. `strafeZulaessig 0 = true` und „eine niedrigere Strafe ist immer zulässig“: Das steht nicht in § 12 Abs 2 und widerspricht
   der Mindestgeldstrafe nach § 13 VStG (7 Euro; bitte im RIS prüfen).
8. `zuwanderungBewilligt`: Eine Untersagung vor der Meldung (unmöglich) ergibt sicher `nein`. Außerdem prüfen
   `untersagungsfristEnde`/`zuwanderungBewilligt`, `untersagungsgrund` und `wanderkarteUebertretung` die Gültigkeit des Datums
   nicht (30. Februar ergibt eine sichere Antwort). Bei `standvoelkerFrist` (beide) ist zu prüfen, ob `plusJahre` ein
   ungültiges `inkraft`/`erlassung` still gültig macht.
9. `radiusZuGross`/`radiusSollUnterschritten` rechnen in ganzen km: 10,4 km lassen sich nicht eingeben (Bgld nutzt Meter).
10. `wandervolkDarfBleiben` (Identität), `neueWanderungZulaessig` (Negation) und ihre Sätze entfalten nur die Definition, stehen
    aber in der Modultabelle. Dasselbe gilt für `noe_beispiel_hoechststrafe`.

## Klasse 3
11. Befund Strafen „Höchststrafe in den Fassungen unverändert (`noe_beispiel_hoechststrafe`)“: Der Satz sagt nichts über Fassungen.
12. Befund Abstand: `noe_hindernis_senkt` beweist nur `≤`, nicht „nur auf die dort genannten Werte“.
13. Befund Schutzgebiet: `noe_vatervoelker_mono` zeigt nur Monotonie, nicht „10 gilt nur während des Betriebs“.
14. Befund Wanderung „Eine Untersagung nach Fristablauf ändert nichts mehr“: nur ein Beispiel (10. 5.), kein Allsatz.
15. Frage „bewilligt“: „wurde sie untersagt, gilt sie nicht als bewilligt“ ist unbeschränkt. Der Satz daneben zeigt für eine
    Untersagung am 10. 5. gerade `ja`. „Innerhalb der Frist“ ergänzen.
16. `noe_beispiel_wanderung`: „nie zulässig“ ist nur für `haftpflicht = .ja` gezeigt; `.nein` kommt nirgends vor.
17. `noe_beispiel_bewilligung`: `forschungBeeinflusst = true` nie getestet; „auch wenn die Gegend sonst leer ist“ hat keine Eingabe.
18. `noe_beispiel_untersagung`: `sicherheitGefaehrdet = true` nie getestet.
19. Grenzfälle fehlen: `verkehrsflaecheFlugfront` mit Hindernis (9/10 m) gar nicht belegt; `verkehrsflaecheUebrige` mit
    Hindernis 3 m; `noe_beispiel_standvoelker` ohne den Jahrestag 15. 3. 2028, obwohl der Docstring „endet am Jahrestag“ sagt.
20. Ausgänge ohne Beispiel: `offen` bei beiden `standvoelkerFrist`; `offen`/`none` bei `meldefristW`; die COVID-Zweige
    (`fruehjahr2020`) in `meldefristW` und `zuwanderungBewilligt`; `genuegtAm` und `vatervoelkerAm` überhaupt nicht.

## Klasse 4
21. `bewilligungVerboten`: Docstring „gibt die Verbotsfälle … als `nein` aus“; die Funktion gibt `true` (verboten).
22. Kopf Abstand „enthält keinen Stichtag“, es gibt aber `genuegtAm`; `stichtagFassung` ist in beiden Modulen ungenutzt.
23. Docstring NÖ `standvoelkerFrist`: „Gibt die Verbringung am Tag … die Frist ein?“ (gemeint: wahrt).
24. Frage Meldung: „schriftlich gemeldet, genügt sie“, die Schriftform ist keine Eingabe von `meldefristW`.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 bis 4 | `genuegt` dreiwertig; Verbot statt Zulässigkeit (Burgenland); Bestand bei Inkrafttreten als Eingabe; zwei Werktagsenden. |
| 5, 6, 8 | `entfernungspflicht`, `bewilligungVerboten` und `untersagungsgrund` mit Wertungen; unmögliche Daten und Untersagung vor der Meldung `offen`. |
| 7 | `strafeImHoechstmass`; die Mindeststrafe ist als nicht geprüft genannt. |
| 9 | Unverändert: ganze Kilometer, als Lesart im Kopf. |
| 10 bis 24 | Befunde, Fragentext und Docstrings auf das Bewiesene zurückgenommen; fehlende Beispiele ergänzt, `stichtagFassung` entfernt. |
