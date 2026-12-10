# Semantisches Review vom 10. Dezember 2026: `AVG/Feiertagskalender` (Kalender der freien Tage nach § 33 Abs 2 AVG)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` (beide Achsen), `AGENTS.md` Abschnitt 3, `PAKET.md` und `CONTRIBUTING.md`. Gegenstand ist der nicht committete Arbeitsbaum des Branches `avg-feiertagskalender`. **Reine Prüfung:** Keine Datei außer diesem Bericht wurde angelegt oder geändert, nichts committet, kein Issue angelegt.

| Datei | Inhalt |
|---|---|
| `AustrianLawLean/AVG/Feiertagskalender.lean` (neu) | `karfreitag`, `heiligerAbend`, `freieTageJahr`, `keineFeiertageJahr`, `kalenderJahre`, `lueckeNachJedemFreienTag`; Sätze über `verschiebe`; Beispiele |
| `AustrianLawLean/Fragen/Feiertagskalender.lean` (neu) | drei Fragen |
| `AVG/Fristen.lean`, `BFAVG/Beschwerde.lean`, `UbG/Fristen.lean`, `StVG/Strafzeit.lean`, `LFG/Strafen.lean` | geänderte Hinweise auf den Beispielkalender |
| `stand.json`, `AustrianLawLean.lean`, `site/module.md`, `site/befunde.md`, `site/build.py`, `PLAN.md` | Einträge |

## Werkzeuge und Quellen

* **RIS, Normen (drei Abfragen):** `ris.py "Feiertagsruhegesetz" § 1` (`NOR40213432`), `ris.py "Allgemeines Verwaltungsverfahrensgesetz" § 33` (`NOR40254631`), dazu für Fund 2 `§ 33 --datum 2015-01-01` (`NOR40148217`).
* **RIS, Judikatur (zwei Abfragen, drei Dokumente):** `judikatur "FeiertagsruheG 1957 §1" --gericht Vwgh` (die Abfrage des Dateikopfs, 4 Treffer); `judikatur "AVG §33 Abs2" --suchworte "Landesfeiertag" --gericht Vwgh` (0 Treffer). Die Rechtssatzdokumente `JWR_1995180497_19950907X01`, `JWR_1995181043_19951221X01` und `JWR_1990060111_19900920X01` einzeln gelesen (alle drei: „Kein RS.“). Insgesamt acht Zugriffe, nacheinander mit Pausen.
* **Volltexte der beiden zitierten Entscheidungen:** die bereitgestellten Dateien `JWT_1995180497_19950907X00.html` und `JWT_1995181043_19951221X00.html`, in Text umgewandelt und Wort für Wort gegen den Dateikopf gehalten.
* **Unabhängige Nachrechnung der Daten:** Python `datetime` mit einer eigenen Osterrechnung (Gauß in der Fassung Lichtenberg, also nicht der Algorithmus des Moduls). Ostertage 2000 bis 2399 als Tageszahlen mit `osterTag` aus Lean verglichen: **alle 400 gleich**; die 30 Tage von `kalenderJahre 2026 2` mit dem unabhängig gebauten Kalender verglichen: gleich.
* **Lean:** zwei Testdateien außerhalb des Repos (`#eval` und kleine `example … := by decide`), über `tools/begrenzt.sh lake env lean -M 2048`. Kein voller Build, kein `ris.py stand`.

## Ergebnis in Kürze

Kein Fund der Klassen 1 und 2. Alle Sätze sagen, was ihre Docstrings sagen (Richtung, Quantoren, Schranken), alle Datumsangaben und Wochentage stimmen, alle fünf Zitate stehen wörtlich in der Quelle. Fünf Funde der Klasse 3 betreffen Prosa, die weiter geht als Satz oder Quelle (Umkehrschluss aus der Rechtsprechung, zeitlicher Geltungsbereich, „für jedes Fristende“, Postlauf in den Fragen, Monatsfristen). Sechs Funde der Klasse 4 sind Ergänzungen und Schärfungen.

## Funde

### Klasse 1: verdrehte Ungleichungen, falsche Rundungsrichtung

Keine. Jede Ungleichung und Implikation wurde mechanisch gelesen und mit Zahlen geprüft (siehe „Geprüft und richtig“).

### Klasse 2: direkte sachliche Widersprüche

Keine.

### Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

1. **`AVG/Feiertagskalender.lean` Z. 31–32 (Kopf), Z. 107–108 (`freieTageJahr`), Z. 82–83 (Nicht modelliert); `site/befunde.md` Z. 180: Die Gleichsetzung geht über die zitierte Entscheidung hinaus.**
   * **Behauptung:** „Darauf stützt sich die Gleichsetzung der gesetzlichen Feiertage des § 33 Abs 2 AVG mit der Liste des Feiertagsruhegesetzes“; Docstring: „Dass die gesetzlichen Feiertage des § 33 Abs 2 AVG die des Feiertagsruhegesetzes sind, folgt VwGH 95/18/0497.“ `site/befunde.md` setzt „VwGH 95/18/0497“ hinter die ganze Aufzählung samt Karfreitag und 24. Dezember.
   * **Quelle:** VwGH 95/18/0497 sagt für einen Tag (Christi Himmelfahrt 1994), er sei „gemäß § 1 Feiertagsruhegesetz ein gesetzlicher Feiertag im Sinne des § 33 Abs. 2 AVG“; 95/18/1043 dasselbe für den 15. August 1994. Das trägt die eine Richtung (ein Tag des § 1 ist ein gesetzlicher Feiertag im Sinn des § 33 Abs 2), für die übrigen elf Tage als Anwendung. Dass es **keine anderen** gesetzlichen Feiertage im Sinn des § 33 Abs 2 gibt (Landesfeiertage), sagt keine der beiden Entscheidungen; das ist ein Umkehrschluss. Zum 24. Dezember sagt die Entscheidung nichts (der Kopf weist selbst darauf hin, dass sie Abs 2 ohne ihn wiedergibt).
   * **Eigene Suche:** `judikatur "AVG §33 Abs2" --suchworte "Landesfeiertag" --gericht Vwgh`: 0 Treffer (nicht gefunden, nicht: gibt es nicht).
   * **Vorschlag:** Im Kopf und im Docstring trennen: „Tage des § 1 sind gesetzliche Feiertage im Sinn des § 33 Abs 2 (VwGH, für zwei Tage entschieden, für die übrigen Anwendung)“ und „keine weiteren Tage: **Lesart** (Umkehrschluss), Rechtsprechung dazu nicht gefunden, Abfrage …“ (`AGENTS.md` 3.2, Wortlauttreue). In `site/befunde.md` die Entscheidung nur zur Liste des Feiertagsruhegesetzes stellen.

2. **`AVG/Feiertagskalender.lean` Z. 73–74 (Annahmen), Z. 118–119 (`kalenderJahre`); `AVG/Fristen.lean` Z. 73–74; `site/befunde.md` Z. 180; `site/module.md` Z. 159: „für beliebige Jahre“ ohne Stichtag des § 33 Abs 2 AVG.**
   * **Behauptung:** Der Kalender gilt „für beliebige Jahre“; die Annahmen schränken nur ein: „für Fristen in früheren Jahren mit einer anderen Liste [des Feiertagsruhegesetzes] gilt der Kalender nicht“.
   * **Tatsächlich:** Das Modell wendet die am 10. Dezember 2026 geltende Fassung **beider** Normen auf jedes Jahr an. Für § 33 Abs 2 AVG ist eine frühere Fassung ohne den 24. Dezember belegt (der Kopf zitiert sie aus der Entscheidung von 1995: „Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag“, Rechtsfolge „der nächste Werktag“). Seit wann die heutige Fassung gilt, stellt das Modul nicht fest. Von mir geprüft ist nur: Am 1. Jänner 2015 lautete Abs 2 schon wie heute (`NOR40148217`).
   * **Beispiel:** `frei (kalenderJahre 2010 1) (tagNr 2010 12 24) = true` (ein Freitag) und `fristEndeTage (kalenderJahre 2010 1) (tagNr 2010 12 10) 14 = tagNr 2010 12 27`. Ob das für 2010 Recht war, ist nicht belegt. Für Jahre vor 2000 fallen die Tageszahlen mit denen des Jahres 2000 zusammen (`tagNr 1994 1 1 = tagNr 2000 1 1`); das nennt der Kopf unter „Nicht modelliert“, die drei Verweise sagen trotzdem „beliebige Jahre“. Dass `osterTag` ein Sonntag ist, ist in der Bibliothek nur für 2000 bis 2060 gezeigt (im Kopf richtig genannt; von mir für 2000 bis 2399 nachgerechnet).
   * **Vorschlag:** Eine Abfrage `§ 33 --datum …` für das Inkrafttreten des heutigen Abs 2, das Datum in die Annahmen; „für beliebige Jahre“ an allen vier Stellen ersetzen durch „für Jahre ab 2000 nach der am 10. Dezember 2026 geltenden Fassung“ (`PAKET.md`, „Stichtag“ und „Befund übertreibt“).

3. **`AVG/Feiertagskalender.lean` Z. 279–281 (`grenze_reicht`): „§ 33 Abs 2 AVG ist dann für jedes rechnerische Fristende vollständig angewendet“.**
   * **Satz:** Besteht `k` die Prüfung, ist `verschiebe k maxVerschiebung t` für jedes `t` nicht frei **im Sinn von `k`**.
   * **Gegenbeispiel:** `kalenderJahre 2026 5` besteht die Prüfung (`grenze_reicht_2026_2030`), aber `verschiebe (kalenderJahre 2026 5) maxVerschiebung (tagNr 2031 1 1) = tagNr 2031 1 1`: Neujahr 2031 (Mittwoch) bleibt letzter Tag der Frist, weil der Kalender das Jahr nicht kennt (`frei (kalenderJahre 2031 1) (tagNr 2031 1 1) = true`). Mit `decide` geprüft. Das Modul zeigt denselben Effekt selbst in `kalender_ohne_folgejahr`.
   * **Vorschlag:** „… ist dann nie ein Tag, den der Kalender als frei führt; ob der Kalender alle Jahre kennt, ist eine eigene Frage (`kalender_ohne_folgejahr`)“.

4. **`Fragen/Feiertagskalender.lean` Z. 15–25 (`frage_frist_endet_karfreitag`), Z. 28–37 (`frage_frist_endet_heiliger_abend`): Die Antwort hängt am Postlauf, die Annahme fehlt.**
   * **Behauptung:** „Ja“, rechtzeitig, wenn das Schreiben am letzten Tag „zur Post“ gegeben wird; der Kopf der Datei schränkt nur ein auf „Fristen, auf die § 33 Abs 2 AVG anzuwenden ist“.
   * **Tatsächlich:** Beide Sätze rechnen mit `rechtzeitigMitPostlauf` (§ 33 Abs 3 Z 1 AVG). Nach dem Kopf von `AVG.Fristen` (VwGH Ra 2024/04/0322) gilt der Postlauf nur für verfahrensrechtliche Fristen und nur bei Übergabe an einen Zustelldienst zur Übermittlung an die Behörde; „der Aufrufer wählt“. Die Frage spricht von einer „Frist im Verwaltungsverfahren“, nicht von einer verfahrensrechtlichen.
   * **Gegenbeispiel im Modell:** `rechtzeitigOhnePostlauf (tagNr 2028 4 18) (tagNr 2028 4 20) = false`: Bei einer materiell-rechtlichen Frist ist das am Dienstag aufgegebene, am Donnerstag eingelangte Schreiben verspätet.
   * **Vorschlag:** In der Frage eine verfahrensrechtliche Frist nennen (etwa eine Rechtsmittelfrist) oder in der Antwort die Annahme („verfahrensrechtliche Frist, Postlauf nach § 33 Abs 3 AVG“); `AGENTS.md` 3.2, „Befunde klar abgrenzen“.

5. **`AVG/Feiertagskalender.lean` Z. 60–61 (Kopf); `site/befunde.md` Z. 180: „Ein späteres Ereignis führt nie zu einem früheren Fristende“ ist für Monats- und Jahresfristen nicht gezeigt.**
   * **Sätze:** `verschiebe_monoton` (späteres rechnerisches Ende), `fristEndeTage_monoton` und `fristEndeWochen_monoton` (gleiche Fristlänge `n`). Für `fristEndeMonate` (§ 32 Abs 2 AVG, mit der Klemmregel am Monatsende) gibt es im Modul keinen Satz. `site/befunde.md` nennt für die Aussage über das „Ereignis“ nur `verschiebe_monoton`.
   * **Kein Gegenbeispiel gefunden** (Stichprobe: Beginn 31. Jänner und 1. Februar 2027, ein Monat, beide Ende 1. März 2027); der Fall ist nur nicht mitbewiesen.
   * **Vorschlag:** Titel einschränken auf „bei Fristen nach Tagen und Wochen“ oder den Satz für Monate ergänzen; in `site/befunde.md` „ein späteres rechnerisches Ende“ schreiben oder `fristEndeTage_monoton` nennen.

### Klasse 4: kleinere Unschärfen

6. **Grenzen nicht überall beidseitig (`PAKET.md` Punkt 3).** Es fehlen, alle mit `decide` geprüft:
   * zur Grenze `n` (Z. 378–389 zeigt nur, dass 3 reicht): `verschiebe (kalenderJahre 2026 2) 2 (tagNr 2027 1 1) = tagNr 2027 1 3 ∧ frei (kalenderJahre 2026 2) (tagNr 2027 1 3) = true` (mit 2 bleibt die Suche auf einem freien Tag stehen; die Voraussetzung von `verschiebe_nicht_frei` und `verschiebe_grenze_egal` ist also nötig);
   * zur Prüfung (Z. 317–321 zeigt nur acht Tage): `lueckeNachJedemFreienTag { freieTage := [100, 101, 102, 103, 104, 105, 106] } = true` (sieben gelistete Tage bestehen noch);
   * zur Voraussetzung von `grenze_reicht`: mit `freieTage := [100, …, 115]` ist `lueckeNachJedemFreienTag k = false`, `verschiebe k maxVerschiebung 100 = 114` und `frei k 114 = true`;
   * Gegenstücke „nicht verschoben“: `verschiebe (kalenderJahre 2028 1) maxVerschiebung (tagNr 2028 4 13) = tagNr 2028 4 13` zu `karfreitag_2028_verschiebt`; `fristEndeWochen (kalenderJahre 2022 1) (tagNr 2022 7 29) 2 = tagNr 2022 8 12` zu `mariae_himmelfahrt_montag`.

7. **`AVG/Feiertagskalender.lean` Z. 62–64, Z. 350–357 (`weihnachten_2025_fuenf_tage`); `site/befunde.md` Z. 180: allgemeiner Wenn-Satz, bewiesen für ein Jahr; der zweite Fall fehlt.** „Fällt der 24. Dezember auf einen Mittwoch (2025), so sind …“ ist als Regel formuliert, der Satz rechnet nur 2025. Fünf freie Tage gibt es auch, wenn der 24. Dezember ein Montag ist: `wtNr (tagNr 2029 12 24) = 0 ∧ verschiebe (kalenderJahre 2029 1) maxVerschiebung (tagNr 2029 12 22) = tagNr 2029 12 27` (22. bis 26. Dezember 2029). Vorschlag: „etwa 2025“ und der Montag als zweites Beispiel.

8. **`AVG/Feiertagskalender.lean` Z. 309–315 (`grenze_reicht_2026_2030`), Kopf Z. 58–59, `site/befunde.md`: „die Kalender der Jahre 2026 bis 2030“.** Geprüft ist ein Kalender (`kalenderJahre 2026 5`, 75 Tage) und `kalender2026` (30 Tage, im Docstring nicht genannt). Die Kalender, mit denen das Modul und die Fragen selbst rechnen (`kalenderJahre 2026 1`, `2022 1`, `2025 1`, `2028 1`), sind keiner von beiden. Vorschlag: „der Kalender für 2026 bis 2030 und `kalender2026`“; wer mag, ergänzt den Satz, dass die Prüfung beim Streichen gelisteter Tage erhalten bleibt.

9. **`site/befunde.md` Z. 180, Titel „… und ‚der nächste Tag‘ ist bewiesen“.** Unbedingt bewiesen ist die Hälfte „überspringt nur freie Tage“. Dass das Ergebnis selbst kein freier Tag ist, gilt nur, wenn die Grenze reicht; das sagt der Text darunter richtig („für alle Jahre nicht bewiesen“). Der Titel sollte die Bedingung tragen (`PAKET.md`, „Befund übertreibt“).

10. **`Fragen/Feiertagskalender.lean` Z. 40–47 (`frage_karfreitag_gesetzlicher_feiertag`): Gegenstand des Satzes ist die Liste des ARG.** Die Antwort spricht von der „Liste des Feiertagsruhegesetzes“, der Satz prüft `ARG.Feiertage.feiertage 2028` (§ 7 Abs 2 ARG). Dass beide Listen dieselben dreizehn Tage nennen, steht nur als Prosa im Docstring von `freieTageJahr_genau` (am Wortlaut geprüft: stimmt). Vorschlag: in der Antwort „(dieselben dreizehn Tage wie § 7 Abs 2 ARG, `freieTageJahr_genau`)“ ergänzen und auf `ARG.Feiertage.karfreitag_kein_feiertag` (2020 bis 2060) verweisen.

11. **`BFAVG/Beschwerde.lean` Z. 37–38, `UbG/Fristen.lean` Z. 53–54, `StVG/Strafzeit.lean` Z. 79–80, `LFG/Strafen.lean` Z. 58: „mit dem Feiertagsruhegesetz abgeglichen“.** Die Aussage ist in allen vier Modulen wahr, aber verkürzt: `kalender2026_aus_gesetz` vergleicht mit der Liste des Feiertagsruhegesetzes **samt Karfreitag und 24. Dezember**; zwei der fünfzehn Tage je Jahr stammen aus § 33 Abs 2 AVG. Vorschlag: „mit der Liste des Feiertagsruhegesetzes, dem Karfreitag und dem 24. Dezember abgeglichen“. Für `UbG/Fristen.lean` siehe unten (die abgeleiteten Kalender stimmen).

## Regelabweichungen (`AGENTS.md`, `PAKET.md`, `CONTRIBUTING.md`)

* **`AGENTS.md` 3.2 „Wortlauttreue“, `CONTRIBUTING.md` „Lesarten kennzeichnen“:** nicht erfüllt bei Fund 1 (Umkehrschluss nicht als Lesart gekennzeichnet).
* **`AGENTS.md` 3.2 „Befunde klar abgrenzen“, `PAKET.md` „Befund übertreibt“ und „Stichtag“:** Funde 2, 3, 4, 5, 9.
* **`PAKET.md` Punkt 3 „Grenzen beidseitig“:** Fund 6. Nicht-Leerheit im Übrigen erfüllt (Z. 378–389 erfüllt die Annahmen der vier `verschiebe`-Sätze, `grenze_reicht_2026_2030` die von `grenze_reicht`; `lueckeNachJedemFreienTag` erreicht `true` und `false`).
* **`AGENTS.md` 2.2 „mindestens ein Rechtsprechungssatz“:** Kein Satz heißt so. Das ist nach 3.2 folgerichtig (die Entscheidungen wenden das Gesetz an, die beiden Sätze heißen „Anwendung“); als Ergänzung zu AP 16 kein eigener Mangel, nur festgehalten.
* **Erfüllt:** wörtliche Zitate mit Dokumentnummer und Fassungsdatum; Abfrage der Judikatur mit Angabe der Abfrage; `## Befunde`, `## Nicht modelliert`, Schlusszeile; jede Definition nennt ihre Norm; „ausgewiesen“ bei `freieTageJahr_genau` und `verschiebe_hoechstens`; drei Fragen im vorgeschriebenen Aufbau, jede Antwort beginnt mit Ja oder Nein; beide RIS-Fassungen und die Judikatur-Abfrage stehen in `stand.json`; Einträge in `AustrianLawLean.lean`, `site/module.md`, `site/befunde.md`, `site/build.py`, `PLAN.md`; Verbots-Grep leer; keine Namen von Privatpersonen.
* **Nicht geprüft:** Überschneidung mit offenen PRs (`CONTRIBUTING.md`), das Gate (laut Auftrag bereits grün).

## Geprüft und richtig

* **Gesetzeszitate:** Art. 1 § 1 Abs 1 Feiertagsruhegesetz 1957 und § 33 Abs 2 AVG stehen wörtlich im RIS-Text vom 10. Dezember 2026; Dokumentnummern stimmen. Die dreizehn Tage decken sich mit § 7 Abs 2 ARG (Zitat im Kopf von `ARG/Feiertage.lean`). `freieTageJahr` setzt jeden Tag richtig um (Ostermontag +1, Christi Himmelfahrt +39, Pfingstmontag +50, Fronleichnam +60).
* **Entscheidungszitate:** Beide langen Zitate und der Klammerzusatz „Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag“ stehen Wort für Wort im Volltext; Geschäftszahlen und Daten (7. September 1995, 21. Dezember 1995) stimmen. Die Abfrage ergibt 4 Treffer; genau diese zwei führen § 33 Abs 2 AVG; ihre Rechtssatzdokumente lauten „Kein RS.“ („beide ohne Rechtssatz“ stimmt). Die ECLI mit der Endung `.X00` stehen nicht in den bereitgestellten Dateien; die Abfrage zeigt für die Rechtssatzdokumente `.X01`. `.X00` entspricht dem Schema des RIS für den Volltext, ist von mir aber nicht an einem Metadatensatz gegengelesen.
* **Daten 1994 (aus den Entscheidungen):** 28. April Donnerstag, 12. Mai Donnerstag und Christi Himmelfahrt (Ostern 3. April), 13. Mai Freitag; 1. und 15. August Montag, 16. August Dienstag.
* **Daten der Docstrings und Fragen, alle richtig:** Karfreitag 3. April 2026, 26. März 2027, 14. April 2028 (Freitage); 1. und 15. August 2022 Montag, 16. August Dienstag; 30. April 2026 Donnerstag, 14. Mai 2026 Donnerstag und Christi Himmelfahrt, 15. Mai Freitag, 29. April und 13. Mai Mittwoch; 23. Dezember 2025 Dienstag, 24. Mittwoch, 29. Montag, 30. Dienstag; 17. März 2028 Freitag, 18. April 2028 Dienstag, 19. April Mittwoch; 4. Dezember 2026 Freitag, 1. Jänner 2027 Freitag, 4. Jänner 2027 Montag.
* **Rechnungen außerhalb der Bibliothek (Kopf, „Nicht modelliert“):** Für jedes Jahr 2000 bis 2399 besteht `kalenderJahre j 2` die Prüfung (`#eval`: `true`; unabhängig in Python: ebenso); die längste Folge freier Tage ist fünf (`#eval` und Python; 115 Folgen dieser Länge in 400 Jahren).
* **Sätze, mechanisch gelesen und mit Zahlen geprüft:**
  * `verschiebe_hoechstens`: Ergebnis ≤ `t + n`.
  * `verschiebe_uebersprungene_frei`: `t ≤ e < Ergebnis` ⟹ `e` frei (Anfang eingeschlossen, Ergebnis ausgeschlossen).
  * `verschiebe_nicht_frei`: Schranke `i ≤ n` ist genau richtig (mit `n = 3` und `i = 3` am 1. Jänner 2027 anwendbar; mit `n = 2` endet die Suche auf dem freien 3. Jänner).
  * `verschiebe_eindeutig`, `verschiebe_grenze_egal`: Voraussetzungen wie im Docstring; „jede größere Grenze“ ist `n ≤ m`.
  * `verschiebe_monoton`, `fristEndeTage_monoton`, `fristEndeWochen_monoton`: Richtung „später ⟹ nicht früher“, schwach.
  * `lueckeNachJedemFreienTag`: Fenster `f + 1` bis `f + 7`. `grenze_reicht`: höchstens 6 Tage bis zum Montag, dann höchstens 7 weitere, also 13 ≤ 14; kein Off-by-one, die Grenze hat einen Tag Luft.
  * `freieTageJahr_genau`: Äquivalenz in beide Richtungen, als „ausgewiesen“ bezeichnet. `kalender2026_aus_gesetz`: beide Felder gleich.
  * `Nat`-Subtraktion `osterTag j - 2`: klemmt nie (Ostern frühestens am 22. März, Tageszahl im Jahr mindestens 80).
* **Die geänderten Hinweise in den fünf Modulen sind wahr.** `BFAVG`, `LFG` und `StVG` rechnen unmittelbar mit `kalender2026`. `UbG/Fristen.lean` sagt genau, dass der Kalender des AVG abgeglichen ist, nicht der eigene; zusätzlich mit `#eval` geprüft: `kalenderWerktag.freieTage = feiertage 2026 ++ feiertage 2027` (die dreizehn Tage des ARG je Jahr), `kalenderFrist` hat 28 Tage ohne den 24. Dezember, `kalenderFrist.keineFeiertage = [karfreitag 2026, karfreitag 2027]`. `AVG/Fristen.lean`: der Docstring von `kalender2026` stimmt; zum Satz in den Annahmen siehe Fund 2.
* **`stand.json`:** Norm `NOR40213432` (Art. 1 § 1), Datei bei AVG § 33 ergänzt, Judikatur-Eintrag in der üblichen Form. Die Gesetzesnummer `10008168` habe ich nicht eigens abgefragt.
* **`site/module.md`, `PLAN.md`:** Alle genannten Sätze existieren unter diesem Namen; der offene Punkt im PLAN („Beweis für alle Jahre“) entspricht dem Kopf.

## Hinweise ohne Fundcharakter

* `verschiebe_monoton` hat dieselbe Aussage wie `BAO.Fristen.verschiebe_mono` (`BAO/Fristen.lean` Z. 152, dort schon als Befund geführt und von `BFAVG`, `UbG` und `AMG` benutzt). Kein Fehler; bei Gelegenheit einen der beiden Sätze auf den anderen verweisen lassen oder den Satz nach `AVG.Fristen` ziehen.
* In den Jahren 2008, 2160, 2228 und 2380 fällt Christi Himmelfahrt auf den 1. Mai; `freieTageJahr` führt den Tag dann zweimal. Für `frei` und `verschiebe` ohne Folge.
* Für 1994 liefert das Modell zufällig die Ergebnisse der beiden Entscheidungen (1994 beginnt wie 2000 an einem Samstag und ist kein Schaltjahr). Der Satz im Kopf, das Modell könne die Fälle nicht nachrechnen, bleibt richtig, weil die Tageszählung vor 2000 nicht gilt.
* Der Docstring von `AVG.Fristen.maxVerschiebung` („mehr als eine Woche aufeinanderfolgender freier Tage gibt es nicht“, nicht Teil des Diffs) könnte nun auf `grenze_reicht` verweisen.

## Erledigung (Nachtrag des Autors, nach dem Review)

Alle Funde sind im selben Commit behoben; die Zeilennummern oben beziehen sich auf den Stand vor den Korrekturen.

| Fund | Erledigung |
|---|---|
| 1 Umkehrschluss | Dateikopf trennt jetzt beide Richtungen: Die Entscheidungen tragen „Tag des § 1 Feiertagsruhegesetz ist gesetzlicher Feiertag“ (entschieden für Christi Himmelfahrt und den 15. August, übrige Tage als Anwendung); „keine weiteren gesetzlichen Feiertage“ ist als **Lesart** mit der Abfrage (0 Treffer) ausgewiesen. Docstring von `freieTageJahr` und `site/befunde.md` entsprechend. |
| 2 Stichtag | Fassungen des § 33 AVG im RIS abgefragt: Abs 2 lautet seit 1. März 2013 wie heute (`NOR40148217`); die Fassung bis 28. Februar 2013 (`NOR40095824`, gelesen) nennt den 24. Dezember nicht und ist im Kopf zitiert. Die Liste des Feiertagsruhegesetzes nennt in der Fassung 1967 bis 2019 (`NOR12094414`, gelesen) dieselben dreizehn Tage. Neuer Absatz „Zeitlicher Geltungsbereich“; „beliebige Jahre“ an allen vier Stellen ersetzt; Altfassungen als `historisch` in `stand.json`. |
| 3 `grenze_reicht` | Docstring und Befund sagen jetzt „nie ein Tag, den dieser Kalender als frei führt“, mit Verweis auf `kalender_ohne_folgejahr`. |
| 4 Postlauf in den Fragen | Beide Fragen nennen eine Rechtsmittelfrist als verfahrensrechtliche Frist; der Kopf der Fragen-Datei nennt die Voraussetzung des § 33 Abs 3 AVG. |
| 5 Monatsfristen | Befund auf Tages- und Wochenfristen eingeschränkt; Monatsfristen stehen unter „Nicht modelliert“. |
| 6 Grenzen beidseitig | Ergänzt: `grenze_zu_klein` (Grenze 2 reicht nicht), Beispiel sieben gegen acht gelistete Tage, `grenze_reicht_braucht_pruefung`, Gegenstücke in `karfreitag_2028_verschiebt` und `mariae_himmelfahrt_montag`. |
| 7 24. Dezember als Regel | Befund auf die Jahre 2025 und 2029 bezogen; Beispiel für 2029 ergänzt. |
| 8 „die Kalender 2026 bis 2030“ | Formulierung berichtigt; `grenze_reicht_beispielkalender` prüft die Kalender der Beispiele und Fragen. |
| 9 Titel in `site/befunde.md` | Titel und Text neu gefasst, die Bedingung steht im Satz. |
| 10 Frage 3 | Antwort nennt, dass mit `ARG.Feiertage.feiertage` gerechnet wird (dieselben dreizehn Tage). |
| 11 „abgeglichen“ | In allen fünf Modulen: „mit der Liste des Feiertagsruhegesetzes, dem Karfreitag und dem 24. Dezember abgeglichen“. |
| Hinweis `verschiebe_mono` | Der eigene Satz `verschiebe_monoton` ist gestrichen; das Modul importiert `BAO.Fristen` und verwendet `BAO.Fristen.verschiebe_mono`. `verschiebe_uebersprungene_frei` ist als Umformung von `BAO.Fristen.verschiebe_le_werktag` ausgewiesen und daraus bewiesen. |
| ECLI `.X00` | Im RIS abgefragt (Judikatur, Suche in Entscheidungstexten nach der Geschäftszahl): `ECLI:AT:VWGH:1995:1995180497.X00` und `ECLI:AT:VWGH:1995:1995181043.X00` gehören zu den Dokumenten `JWT_1995180497_19950907X00` und `JWT_1995181043_19951221X00`. |

Nicht geändert: Christi Himmelfahrt am 1. Mai steht in solchen Jahren zweimal in der Liste (ohne Folge für `frei`); der Docstring von `AVG.Fristen.maxVerschiebung` (nicht Teil dieses Beitrags).
