# Review: Salzburger UUIG, §§ 1–15 und 35–45 (31. 12. 2026)

Unabhängige Prüfung in zwei Schritten (erst Normtext und Fragen, dann Modell). Gegenstand: `SbgUIG/{Anlagen,Umweltschaden,Strafen}.lean`, `Fragen/SalzburgAnlagenUmweltschaden.lean`, Prüfblatt. Ausgaben der Fälle 2, 5, 6, 7, 8 mit `#eval` nachgerechnet. Klassen: 1 falsches Ergebnis, 2 irreführend oder Bedingung fehlt, 3 gering, 4 Prosa.

## Klasse 1
1. **Berufliche Tätigkeit fehlt** (`Umweltschaden.Taetigkeit`, `tatbestand35`, `frage_fahrlaessig`). § 35 Abs 1 Z 1 lit b verlangt eine „berufliche Tätigkeit“; das Modell hat dafür kein Feld. Eine fahrlässige Schädigung beim Hobby ergibt `.anzuwenden`, und die Antwort „Ja“ nennt die Bedingung nicht. Die Lesart zu § 36 Z 2 kann die Anhang-2-Bindung bei lit b lösen, nicht das Wort „beruflich“.
2. **§ 1 Abs 1 lit f neben lit a bis e** (`erfasstNachAbs1`, `frage_gefluegel`). Lit f erfasst „alle sonstigen Anlagen“ mit Tätigkeiten nach Anhang I EG-PRTR-VO; deren Nr. 7 a lautet „mit 40 000 Plätzen für Geflügel“ (32006R0166 über `tools/cellar.py`), ebenso 2 000, 750, Milch 200 t, Schlachten 50 t, Tierkörper 10 t ohne „mehr als“. Genau am Wert ist „Nein“ daher nicht gesichert (Gegenargument: Art 5 spricht von Überschreiten): `offen`, Lesart nennen.
3. **Dritter Verweisfehler in § 15 Abs 1 Z 4** (`strafe15 .anpassung`). Die Ziffer bestraft die Anpassung „gemäß § 10 Abs 2“; seit 2021 ist Abs 2 die Überprüfungspflicht der Behörde, die Anpassungspflicht des Inhabers steht in Abs 2b (2014 noch in Abs 2, `LSB40016177`). Das Modell antwortet sicher mit 20.000 Euro, bei den gleichartigen Fehlern in § 45 mit `offen`; der Tatbestand „Anpassung“ braucht dieselbe Behandlung.
4. **§ 10 Abs 7** (`geschlossenZuHalten`). Zu schließen ist die Anlage oder der Anlagenteil, „von der bzw welchen eine Umweltverschmutzung ausgeht“. Die Bedingung fehlt; `.ja .nein .nein .nein` ergibt `.ja` auch ohne Verschmutzung.
5. **Rückwärtsfrist 2020** (`anzeigeRechtzeitig`). Jede verspätete Anzeige zu einer berührten Frist ist `offen`, ohne Obergrenze: Ausführung 4. 5. 2020, Anzeige 1. 1. 2025 ergibt `offen`. Eine Anzeige nach der Ausführung ist jedenfalls nicht „vor ihrer Ausführung“.

## Klasse 2
6. **Bundessache fehlt in den Antworten** (§ 1 Abs 2): `frage_erweiterung`, `frage_sbg_aenderungsanzeige`, `frage_bericht`, `frage_strafe_anlage` antworten unbedingt; gerade eine 50-MW-Feuerungsanlage fällt oft unter Bundesrecht.
7. **Postlauf** (§ 33 Abs 3 AVG): `frage_stellungnahme` („Kommt … am 14. April noch rechtzeitig?“, „Nein“) gilt nicht, wenn die Stellungnahme bis 13. April zur Post gegeben wurde. Weder Antwort noch Kopf sagen das (auch § 43 Abs 4).
8. **Erheblichkeit** (§ 36 Z 14, 15): „Schädigung“ setzt erhebliche Auswirkungen bzw. ein erhebliches Gesundheitsrisiko voraus. Weder Eingabe noch ausgewiesene Annahme in `sachlich`/`abschnitt4`.
9. **`vorgehen`** (§ 12 Abs 4–6): Der Text kennt keinen Vorrang von Abs 6 vor Abs 4; bei Verdacht und Gefährdung entfällt im Modell die Aufforderung (`.nein .ja .ja` → nur `sofortmassnahmen`). Steht die Gefährdung fest und ist Abs 5 offen, kommt `.offen`, obwohl sofort zu handeln ist (auch `ohneAufschiebendeWirkung` dann `none` statt `true`).
10. **`berichtRechtzeitig` 2013**: Die Frist (31. 5. 2014) liegt vor dem 1. 6. 2014; laut Kopf sind frühere Tage `offen` und die Vorfassung ist nicht gelesen. Grenze auf Berichtsjahr 2014.
11. **Falsche Begründung**: `@nicht-modelliert …/p1/abs3` spricht von EG-PRTR-Verweis und Kapazitätsberechnung. § 1 Abs 3 bindet Verordnungen der Landesregierung an Art 17 der Industrieemissionsrichtlinie.
12. **Zu weite `@key`**: `p2` (ganzer § 2, modelliert nur Z 2), `p7` (ganzer § 7, nur Z 5), `p37/abs1` und `p38/abs1` (nur Informationspflicht), `p41/abs1` und `abs3` (Rechtsmittelkosten und Ersatzanspruch nicht abgebildet).

## Klasse 3
13. § 40 Abs 1 (Sicherheitsleistung zwingend bei unmittelbarer Anordnung), § 36 Z 3 Satz 2 (Eigentümer tritt an die Stelle des Betreibers) und § 41 Abs 4 sind rechenbare Regeln; § 40 und § 36 haben nicht einmal eine Marke.
14. `stellungnahmeRechtzeitig` gibt für eine Eingabe vor Beginn der Auflage `ja` („innerhalb“); `zukunftstechnikDauerZulaessig` mit Ende vor Beginn `ja`. Unmögliche Eingaben abfangen.
15. `vorgehen`: `fristVerstrichen` allein führt zur Anordnung; Abs 4 Satz 2 verlangt Nichtbefolgung (Name und Docstring anpassen).
16. Zu den Verweisfehlern (§§ 45 und 15) fehlen die Seiten `site/fehler/` und das Issue (AGENTS 8a).

## Klasse 4
17. Kopf `Anlagen`: § 4 wurde auch durch LGBl 14/2024 und 121/2024 geändert (§ 52 Abs 16, 17). „Fristen im Frühjahr 2020: wie in `GrundverkehrFrist`“ gilt für `anpassungRechtzeitig` nicht.
18. `massnahme`: § 38 Abs 4 hat einen anderen Auslöser („nicht ausreichend oder nicht geeignet“ angezeigt) als `versaeumt` beschreibt.

## Ohne Befund
Schwellen der lit a bis e außerhalb von Fund 2; die beiden Verweisfehler in § 45 Abs 1 Z 1 und 2 (Text der §§ 37, 38 bestätigt sie); Strafrahmen §§ 15 und 45; „erreicht“ als `offen`; Rückwärtsfrist § 3 Abs 2 am freien Tag; § 41 Abs 5 Z 1 als zwei Lesarten; Grenztage der Tabelle 4 zu §§ 4, 10, 12, 39, 43, 52.

**Prüfblatt:** Die „no effect“-Einstufungen §§ 14, 32–34 und 44 nachgelesen: bestätigt (§ 9 Abs 2 enthält mit dem 6. 1. 2011 einen Stichtag nur für Referenzdokumente). Rechtsprechungsabfragen in den gespeicherten Dateien wiederholt: Norm „UUIG Slbg 2005“ (VwGH, LVwG) 0 Treffer, LVwG-Titelwörter 8 Treffer: stimmt.

## Erledigung

Mehr als sechs Funde der Klassen 1 und 2: Der schwächste Teil, die Maßnahmen der Behörde gegen den Anlagenbetrieb (§ 10 Abs 7,
§ 12 Abs 4 bis 7), ist aus dem Paket genommen und in `SbgUIG/Anlagen.lean` als nicht modelliert markiert.

| Fund | Erledigung |
|---|---|
| 1 | `Taetigkeit.beruflich` ergänzt; `tatbestand35`, der Satz `tatbestand35_woertlich` und `frage_fahrlaessig` verlangen die berufliche Tätigkeit. |
| 2 | `erfasstNachAbs1` ist genau am Wert der lit b bis e `offen`; die Lesart steht im Kopf, `frage_gefluegel` angepasst. Anhang I der EG-PRTR-Verordnung nachgelesen. |
| 3 | `Tat15.anpassung` von `mitteilungAntrag` getrennt; `verweisfehler15`: ab 7. April 2021 `offen`. Befund und Kopf nennen drei Verweisfehler. |
| 4 | `geschlossenZuHalten` entfernt (§ 10 Abs 7, siehe oben). |
| 5 | `anzeigeRechtzeitig`: ab dem Tag der Ausführung `nein`. |
| 6 | Die Antworten zu Anlagen nennen die Ausnahme für Bundesrecht. |
| 7 | `frage_stellungnahme` und `frage_ersatz` sprechen von der persönlichen Abgabe; die Postlaufzeit steht als nicht gerechnet im Kopf. |
| 8 | Erheblichkeit (§ 36 Z 14, 15) als Annahme im Kopf, bei `sachlich` und in der Frage. |
| 9 | `vorgehen` entfernt (§ 12 Abs 4 bis 7, siehe oben). |
| 10 | `berichtRechtzeitig`: Berichtsjahre vor 2014 `offen`. |
| 11 | Begründung zu § 1 Abs 3 berichtigt. |
| 12 | Schlüssel enger (`p2/z2`, `p7/z5`, `p37/abs1/z2`, `p38/abs1/z1`); § 41 Abs 1 und 3 mit `betreiberTraegt` und `ersatzDesBetreibers` abgebildet. |
| 13 | Nicht geändert: § 36 Z 3, § 40 und § 41 Abs 4 bleiben im Kopf als nicht modelliert ausgewiesen. |
| 14 | Eingang vor Beginn der Auflage und Ende vor Beginn sind `offen`. |
| 15 | Mit Fund 9 entfallen. |
| 16 | Offen: Seiten unter `site/fehler/` verlangen ein Issue, das aus diesem Fork nicht angelegt wird; die drei Stellen stehen in der Beschreibung des Beitrags. |
| 17 | Kopf um die Novellen 2024 zu § 4 und die Behandlung des Frühjahrs 2020 ergänzt. |
| 18 | Docstring von `massnahme` nennt den Auslöser des § 38 Abs 4. |
