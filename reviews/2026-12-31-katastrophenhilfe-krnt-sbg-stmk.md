# Review: Katastrophenhilfe Kärnten, Salzburg, Steiermark (31. 12. 2026)

## Vorgehen
Zuerst blind aus den drei Gesetzestexten und dem INDEX beantwortet, dann die sechs Dateien gegen Text und INDEX gelesen. Kein Build, kein RIS, keine Rechtsprechung geprüft. Pfade relativ zu `AustrianLawLean/`.

## Befunde
1. `Fragen/Katastrophenhilfe.lean` (ganze Datei), Klasse 1: Die bestehende Datei wurde überschrieben. Alle Fragen und Sätze zu Burgenland, Vorarlberg und Tirol (`git diff`: 109 Zeilen weg) sind gelöscht. Wiederherstellen und die neuen Fragen anhängen.
2. `KtnKHG/Entschaedigung.lean:70-74`, Klasse 1: `nichtInDerLage = .nein` ergibt nach Fristende immer `.offen`, auch Jahre später. § 8 Abs 5 S 2 verlangt dann „nein“. Höchstens der nächste Werktag nach einem Wochenende/Feiertag darf offen sein (`Grundlagen/Fristende`). Befund „Ein nein gibt es hier nicht“ ebenso.
3. `Fragen/…` (Frage `…nach_frist`), Klasse 1: „Sonst ist es offen“ wegen Feiertags ist falsch: Der 26. 2. 2026 ist ein Donnerstag, am 27. 2. ist die Frist sicher abgelaufen.
4. `KtnKHG/Notfallplaene.lean:80-85`, Klasse 1: `auflageReicht` verlangt `erster + 42 ≤ letzter`, also 43 Auflagetage. 1. 1. bis 11. 2. 2026 (genau sechs Wochen) ergibt `.nein`. Befund „42 Tage genügen“, Beispiel „Genau 42 Tage“ (12. 2. = 43) und die 40-Tage-Frage (1. 1.–10. 2. = 41 Tage) sind falsch. Richtig: `+ 41`, oder die Gegenlesart benennen und offen lassen.
5. `KtnKHG/Notfallplaene.lean:50,74-78`, Klasse 1: „für sie gibt § 2a Abs 4 nur eine angemessene Frist ohne Tag“ ist falsch. Abs 4 S 2 gibt für nachträglich planpflichtige Betriebe längstens zwei Jahre ab Anwendbarkeit von Abs 1 (strafbewehrt, § 9 Abs 1 lit f). „Nicht modelliert“ verwechselt S 1 und S 2. „angemessene Frist“ steht in „…“, der Text sagt „angemessenen Frist“.
6. `KtnKHG/Notfallplaene.lean:68-72`, Klasse 1: `planRechtzeitig` bleibt auch Jahre nach Fristende `.offen` (etwa 1. 3. 2024 → 1. 1. 2030). Nur der Verschiebungsrahmen ist offen.
7. `KtnKHG/Strafen.lean:59-63`, Klasse 1: S 30.000 ab 1. 1. 2000 ist nicht belegt. Art II LGBl. 60/2000 trat erst an einem Monatsersten nach der Kundmachung (im Jahr 2000, Tag nicht gelesen) in Kraft. Beispiel 1. 6. 2000 entsprechend; Zeit bis Ende 2000 `offen`.
8. `SbgKatBeirat/Sitzung.lean:53-55,91`, Klasse 1: „Ohne Quorum ist die Sitzung sicher nicht beschlussfähig“ ist falsch (§ 3 Abs 4 S 2). `beschlussfaehigRegulaer` liefert nur den ersten Weg; so benennen.
9. `SbgKatBeirat/Sitzung.lean:15`, Klasse 1: Inkrafttreten steht in § 10, nicht „§ 6 der Verordnung“.
10. `SbgKatBeirat/Sitzung.lean:70`, Klasse 1 (Zitat): „angemessene Vorlaufzeit“ steht nicht im Text („angemessener Vorlaufzeit“).
11. `SbgKatBeirat/Sitzung.lean:95-97`, Klasse 2: `beschlussfaehigNachWartezeit` hat weder „30 Minuten“ noch „Antrag des Vorsitzes“ als Eingabe und gibt trotzdem `.ja`. Dass auch hier ordnungsgemäß geladen sein muss, ist eine unbenannte Lesart.
12. `SbgKatBeirat/Sitzung.lean:113`, Klasse 2: `einberufungVerlangt 3 = true` ohne „unter gleichzeitiger Angabe des Grundes“.
13. `SbgKatBeirat/Sitzung.lean:110`, Klasse 2: `ordentlicheSitzungFaellig`: Der Tag „letzte + 2 Jahre“ ist der späteste, nicht der erste fällige; „nicht fällig“ davor verkennt „mindestens“. Keine Fassungsgrenze (letzte Sitzung vor 2022), Frage Einberufung/Sitzung unbenannt.
14. `SbgKatBeirat/Sitzung.lean:80-85`, Klasse 2: `.ja` ohne „schriftlich“ und „Tagesordnung“; die Rückwärtsfrist wird fest nicht verschoben (AGENTS: beide Enden, dazwischen `offen`). `beschluss 0 0 true = .ja` und Stimmenthaltung des Vorsitzes sind nicht abgefangen.
15. `KtnKHG/Notfallplaene.lean:88-90`, Klasse 2: `.ja` ohne „angemessenen Abständen“ und „wesentliche Änderungen“ (nur in Befunden genannt). Ende ohne Verschiebung, anders als beim Plan.
16. `KtnKHG/Entschaedigung.lean:73`, Klasse 2: „nicht in der Lage“ erlaubt unbefristete Anmeldung; dass nach Wegfall des Hindernisses keine Frist läuft, ist eine unbenannte Lesart.
17. `KtnKHG/Notfallplaene.lean` („Nicht modelliert“), Klasse 2: Es fehlen Anl. 1 Art II Abs 3 LGBl. 60/2000 (1. 2. 2001) und Art II Abs 2 LGBl. 54/2005 (Fristbeginn). § 2b gilt nach Abs 3 sinngemäß für Abs 5 und 6 („eigener Gegenstand“ trägt nicht).
18. `SbgKatBeirat/Sitzung.lean:6,70`, Klasse 2: Titel „§§ 3, 4“, aber § 4 ist nicht modelliert; „kein Tag im Text“ übergeht Quorum, 15 Minuten und Mehrheit (§ 4 Abs 4, 6).
19. `StmkKatMedaille/Verleihung.lean:73`, Klasse 2: `verleihbar … = .ja` prüft nur Abs 3, nicht Abs 4 und „kann“; im Namen/Docstring sagen.
20. Klasse 3: COVID-19-VwBG (`Entschaedigung.lean` Befunde, `Sitzung.lean` Geltungsbeginn) ist unbelegt und bei einer Verordnung ab Dezember 2022 gegenstandslos. „31 Tage Jänner und 25 Tage Feber“ → 30 und 26. `LKT40009376` ist § 9, nicht „Gesamtfassung“. Reste „(rueckwaerts)“. `RIS-WANT.md` im Dateikopf. Überschrift „Spannung zum Wortlaut“ ohne Spannung. Module ohne `theorem` und ohne `-- Modultabelle:`.

Geprüft und richtig: übrige Wortlautzitate, Dokumentnummern gegen INDEX, Stmk § 1 Abs 3 und 4, Ladung 14./15. 6., Quorum 7/8, Höchstbetrag 2.180 Euro.

## Fragen aus Schritt 1 mit Abweichungen
| Frage | eigene Antwort | Modell | abweichend |
| --- | --- | --- | --- |
| Q1 26. 2. / 27. 2. ohne / mit Hindernis | rechtzeitig / verspätet / zulässig | ja / offen / ja | ja (ohne) |
| Q2 40 / 42 Tage (beide Tage mitgezählt) | nein / ja | nein / nein | ja (42) |
| Q3 2020 / vor 2000 / 2005 | 2.180 € / nicht aus Text / 2.180 € nur mittelbar (Anl.), Fassung ungelesen | 2180 / offen / offen | nein |
| Q4 Ende am Wochenende | Text schweigt: nur dort offen | jeder spätere Tag offen | ja |
| Q5 7 / 8 von 15; nach 30 Min. | nein (regulär) / ja; ja bei Mehrheit auf Antrag | nein / ja; ja ohne Zeit und Antrag | teils |
| Q6 14. / 15. 6. | nein / ja | nein / ja | nein |
| Q7 2. Bronze; 2 Jahre 2020 / 2019 | nein; ausgeschlossen / offen | gleich | nein |
| § 2a Abs 6, letzte 1. 6. 2024 | 1. 6. 2027 noch, 2. 6. zu spät (ohne kürzeren „angemessenen“ Abstand) | gleich, ohne Vorbehalt | teils |
| Sbg § 3 Abs 1, letzte 1. 6. 2025 | spätestens 1. 6. 2027 | „fällig ab“ 1. 6. 2027 | ja |

## Nicht modelliert, aber mit Rechtsfolge
- K-KHG § 2a Abs 4 S 2: zwei Jahre, Datum berechenbar, strafbewehrt (Befund 5).
- K-KHG Anl. 1 Art II Abs 3 (60/2000): 1. 2. 2001, fester Tag; Art II Abs 2 (54/2005): Beginn der Frist.
- K-KHG § 2b Abs 3: sechs Wochen und drei Jahre gelten auch für Abfallentsorgungseinrichtungen.
- Sbg § 4 Abs 4 und 6: Hälfte, 15 Minuten, Mehrheit; wie § 3 modellierbar.
- Sbg § 2 Abs 5: Funktionsperiode fünf Jahre; Ende aus dem Bestellungstag berechenbar.
- Stmk § 5: Aberkennung („ist … abzuerkennen“), mit den Merkmalen des § 1 Abs 3/4 modellierbar.
- Ohne eigenes Datum bzw. ohne Rechtsfolge, Auslassung vertretbar: K-KHG §§ 2b Abs 5, 3 Abs 1 („unverzüglich“), 8 Abs 1 bis 4; Stmk §§ 2, 8.

## Erledigung

| Befund | Was geschehen ist |
| --- | --- |
| 1 (Fragen überschrieben) | Dateien `AustrianLawLean/Fragen/Katastrophenhilfe.lean` aus dem Hauptzweig wiederhergestellt (`git checkout`); die neuen Fragen stehen in `AustrianLawLean/Fragen/KatastrophenhilfeKrntSbgStmk.lean`. |
| 2 (§ 8 Abs 5 „nein“ bleibt offen) | Gefixt: `anmeldungRechtzeitig` gibt `nein`, wenn „nicht in der Lage“ verneint ist und das Ende sicher ein Werktag ist (`SicherWerktag.sicherWerktag`). Beispiel 26. 2. 2026 (Donnerstag) und 27. 2. mit `nein`. |
| 3 (Auflage 42 Tage) | Gefixt: beide Auflagetage gezählt (`plusTage 41`). 1. 1. bis 10. 2. (41 Tage) `nein`; bis 11. 2. (42 Tage) `ja`. |
| 4 (§ 2a Abs 4 S 2) | Gefixt: `informationenFristSpaeter` (zwei Jahre nach dem Tag, ab dem Abs 1 anzuwenden ist); „ohne Tag“ aus Nicht-modelliert gestrichen. |
| 5 (`planRechtzeitig` offen nach Ende) | Gefixt: nach dem Ende `nein`, wenn das Ende sicher ein Werktag ist; Sonntags- und Feiertagsenden bleiben `offen` (Verschiebung ungeregelt). |
| 6 (S 30.000 ab 1. 1. 2000) | Gefixt: das Jahr 2000 ist `offen` (Inkrafttreten LGBl. 60/2000 unbekannt); S 30.000 gilt 2001. |
| 7 (Sbg Quorum, § 10, Zitat) | Gefixt: Befund sagt jetzt, dass der erste Satz allein nicht genügt; Ausschluss nur für den ersten Satz. Inkrafttreten als § 10. Zitat auf „angemessener Vorlaufzeit“ korrigiert. Frage 5 sagt „nach dem ersten Satz nein“. |
| 8 (Sbg Nachwartezeit, Grund, Frist, Beschluss 0:0) | Teils: 30 Minuten und Antrag sind jetzt Eingaben; Grund bei Einberufung ist Eingabe; Stimmen 0:0 ergeben `offen`; Ladung: spätester Ladetag als Rechnung, Verschiebung auf Werktag als Lesart. „Schriftlich“ und „Tagesordnung“ bleiben ungeprüft (Befund in Nicht-modelliert nicht ergänzt). |
| 9 (Überprüfung, Verleihbar) | Befunde ergänzt: „angemessen“ und wesentliche Änderung nicht eingerechnet; `verleihbar` prüft nur Abs 3; Theorem `verleihbar_ja_nicht_bisher`. |
| 10 (Nicht modelliert unvollständig) | Ergänzt: Anl. 1 Art II Abs 3 LGBl. 60/2000 (1. 2. 2001), § 2b Abs 3, § 2 Abs 5 (Sbg), § 3 Abs 1 S 2 (Sbg), § 5 (Stmk). Anl. 1 Art II Abs 2 LGBl. 54/2005 (für Betriebe ist das Inkrafttreten von Art I der maßgebliche Tag für die Informationsfrist) ist nicht modelliert; die Eingabe für diesen Stichtag fehlt. |
| 11 (K3, Kosmetik) | Erledigt: „31 + 25 Tage“ präzisiert; „Spannung“ umbenannt („Wortlautfrage ohne Rechtssatz“); Fassungsnummern für nicht gelesene Fassungen aus den Dateiköpfen gestrichen; „RIS-WANT.md“ aus den Dateiköpfen; „Gesamtfassung“ korrigiert. Offen: `-- Modultabelle:`-Zeilen (kommt mit der Integration). |

## Nachtrag nach der Abfrage des Lesers (31. 12. 2026)

| Punkt | Was der Leser fand und was geändert wurde |
| --- | --- |
| K-KHG § 9 Abs 2, 2002 bis 2013 | Die Fassungen ab 1980 und vom 26. 1. 2013 bis 31. 12. 2013 nennen 2.180 Euro; mit Anl. 1 Art II Abs 2 ab 2002 gilt dieser Betrag. `hoechstbetrag` sagt 2002 bis 2013 `2.180 Euro`; nur vor 2000 bleibt es `offen`. |
| Steiermark § 1 vor 4. 5. 2019 | Die Fassung vom 3. 5. 2019 hat keinen Abs 4 (kein Ausschluss durch Verurteilung), der Abs 1 nennt Naturkatastrophen. `ausschlussDurchStrafe` sagt vor dem 4. 5. 2019 `nein`. |
| Salzburg LGBl. 149/2026 | Verordnung vom 21. 12. 2026, in Kraft 1. 1. 2027 für § 3 Abs 9 und 10, § 4, § 6, § 8, § 9. Die modellierten Absätze 1, 2, 4 und 6 bleiben gleich; Abs 4 verweist auf Abs 9 (virtuelle Teilnahme), das ist als Eingabe offen. Im Modulkopf zitiert. |
| K-KHG § 2a früher | Die Fassungen vor 15. 7. 2015 nennen keine Zwei-Jahres-Frist (dort ein Jahr für Abs 4, drei Jahre für Abs 6); die Funktionen sagen davor `offen`. |
| Rechtsprechung | Keine Treffer bei OGH, VwGH, VfGH, BVwG und LVwG für Beirat und Medaille; OGH für K-KHG 0 Treffer. VwGH und LVwG für K-KHG offen. |
