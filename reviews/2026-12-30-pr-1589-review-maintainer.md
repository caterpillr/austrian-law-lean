# Review PR 1589: Gesundheitsfonds Steiermark und Oberösterreich, Bauprodukte Wien und Vorarlberg

Unabhängiger KI-Leser. Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut (Lean-Sätze und Beispiele nicht nachgeprüft).

## Ergebnis

| Klasse | Zahl |
|---|---|
| K1 falsches Rechtsergebnis | 0 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 3 |
| K3 fehlende Prüfung | 4 |
| K4 Text und Kleines | 4 |

**Vor dem Merge beheben:** 1, 2, 3 und 4. Die übrigen sind wünschenswert.

Die gerechneten Zahlen stimmen: Strafrahmen, Ziffern- und Buchstabenlisten, Stimmgewichte, Mehrheiten, Vetos.

## K2

**1. Frage zu § 21 (Vorarlberg) unterstellt eine Pflicht für Händler** (`AustrianLawLean/Fragen/Bauprodukte.lean`, `frage_vorarlberg_nutzer_unterrichten`)
- § 21: „Hersteller oder Herstellerinnen energieverbrauchsrelevanter Bauprodukte, für die Ökodesign-Anforderungen (§ 18) gelten, haben sicherzustellen, dass die Nutzer über folgende Aspekte unterrichtet werden“.
- Die Frage lautet „Ich habe als Händler … die Nutzer … entgegen den Pflichten nach § 21 nicht unterrichtet“. Die Antwort nennt eine Strafe bis 14.000 Euro. Einen Händler trifft § 21 nicht. § 16 Abs 2 begrenzt nur den Abschnitt auf Personen mit Sitz im Land und verteilt die Pflichten nicht.
- Vorschlag: „als Herstellerin oder Hersteller mit Sitz in Vorarlberg … eines energieverbrauchsrelevanten Bauprodukts mit Ökodesign-Anforderungen“. Dazu „wenn die Tat nicht gerichtlich strafbar ist“, denn das „Nein“ gilt nur dann.

**2. `nichtGeregelt` für Zeiten, in denen § 24 bzw. § 36 in anderer Fassung galt** (`WrBauprodG/Strafen.lean` und `VbgBauprodG/Strafen.lean`, `Ergebnis`, `ergebnis`)
- Wien: Der Modulkopf nennt selbst die Vorfassung `LWI40014631` (13. 2. 2021 bis 12. 7. 2022). Nachgelesen: Z 1 bis 4 bis 20.000, Z 5 bis 21 bis 50.000 Euro, andere Dauerdelikte.
- Vorarlberg: Fassungen 47/2019, 49/2021 und 44/2023.
- „Nicht geregelt“ heißt, das Gesetz schweigt. Richtig ist `offen` bzw. „nicht modelliert“ (PAKET.md, „Zeit und Beträge“).
- Vorschlag: eigener Ausgang `offen` für Taten vor dem Stichtag. Die falsche Ziffer bzw. der falsche Buchstabe behält einen eigenen Ausgang.

**3. Befund behauptet mehr als das Gesetz** (`site/beitraege/befunde/APneu.md`, „Wer entscheidet im Gesundheitsfonds?“)
- „In Angelegenheiten des Fonds setzt sich in der Steiermark das geschlossen stimmende Land durch“ und „in Oberösterreich stimmt dort überhaupt nur das Land“.
- § 15 Abs 4 Z 1 StGFG: „Dies gilt nicht für die Vergabe der Mittel für krankenhausentlastende Maßnahmen … bei welcher im Einvernehmen zwischen Land und Sozialversicherung entschieden wird.“ Außerdem hat der Bund ein Veto (Z 5).
- § 9 Abs 2 Z 3 Oö.: bei der Vergabe nach § 8 Abs 3 auch die Mehrheit der Sozialversicherung.
- Vorschlag: „… außer bei der Vergabe der Mittel für krankenhausentlastende Maßnahmen; bei rechtswidrigen Beschlüssen hat der Bund ein Veto.“

## K3

**4. Beide Bauprodukte-Module haben keine Stellen-Tags.** Es gibt weder `@key` noch `@nicht-modelliert`. `tools/stellen.py --streng` meldet für beide „keine Module mit Stellen-Tags“, das Modul wird also gar nicht geprüft. PAKET.md § 2 verlangt für jede Stelle das eine oder das andere. Betroffen sind unter anderem:
- Wien: Abs 3 Satz 2 (Verjährungsbeginn), Abs 4, Abs 5, die Bedingung in Abs 6, Z 22.
- Vorarlberg: Abs 4, Abs 6 (Versuch).

**5. Dauerdelikt und Stichtag** (beide `ergebnis`, Annahme „Tatzeit ist der Tag, an dem die Tat beginnt“). Eine vor dem Stichtag begonnene und noch andauernde Tat bekommt keine Antwort. Das betrifft in Wien alle Ziffern außer 12. Nach meinem Kenntnisstand gilt beim Dauerdelikt das Recht am Ende der Tat. VStG § 1 und Judikatur dazu habe ich nicht nachgelesen. Vorschlag: prüfen, dann Tatende als Eingabe oder die Gegenlesart nennen.

**6. Oö.: Der Anteil nach § 8 Abs 3 war befristet** (`OoGFG2013/Beschlussfassung.lean`, Geltungsbeginn, `.vergabeAnteil`)
- Fassung `LOO40018245`, abgefragt zum 1. 6. 2023 und zum 1. 6. 2024: „ist jährlich in den Jahren 2013 bis 2022 im Voranschlag gesondert auszuweisen“.
- Die Befristung fehlt erst in `LOO40025875` (ab 14. 3. 2025).
- Das Modell rechnet die Vergabe samt Veto-Lesart auch für Sitzungen von 2023 bis März 2025. Der Kopf vergleicht nur §§ 9 und 12.
- Vorschlag: für diesen Zeitraum `offen` oder die Befristung als Annahme nennen. Art. II des LGBl. Nr. 22/2025 auf Rückwirkung für § 8 prüfen.

**7. `genugEinberufen` sagt für ein laufendes Jahr `nein`** (`StGFG2017/Beschlussfassung.lean`)
- Eine Einberufung am 30. Juni verletzt „jedenfalls aber zweimal jährlich“ noch nicht.
- Die Funktion hat weder eine Eingabe „Jahr abgelaufen“ noch einen Stichtag und antwortet daher auch für Jahre vor 2017.
- Vorschlag: im Docstring „abgelaufenes Kalenderjahr ab 2017“ als Voraussetzung oder das Jahr als Eingabe.

## K4

8. `VbgBauprodG.Strafen.dauerdelikt` liefert für jeden Buchstaben `true`, obwohl Abs 3 „soweit der dadurch geschaffene rechtswidrige Zustand anhält“ sagt. Der Docstring sagt „können sein“, der Name nicht. Vorschlag: `dauerdeliktMoeglich`.
9. Fragen: `frage_wien_bescheid_mindest` antwortet „Ja“ ohne den Vorbehalt der gerichtlichen Strafbarkeit. `frage_stmk_einberufung` hat keine „Sie“- oder „Ich“-Person.
10. `@key 20001413/p20/abs2` deckt Satz 2 (Stimmrechtsübertragung) mit ab, der nur Annahme ist. `@key 20001413/p14/abs5` steht an `moeglich`, das Ersatzmitglied und Vollmacht nicht rechnet.
11. `Gremienbeschluss`:
    - `einig` ähnelt `Grundlagen.Vollendung.einig` und `Grundlagen.Lesarten.sichtBool`, nimmt aber eine Liste.
    - `schriftlichesVeto` rechnet die Woche von Hand. Weil danach nur `offen` kommt, ist das folgenlos.
    - Eigene Bausteine für Mehrheit oder Beschlussfähigkeit gibt es in `Grundlagen` nicht, nur viele Einzelfunktionen in Modulen. Keine nennenswerte Doppelung.

## Zu den Schwerpunkten

**§ 36 Abs 1 lit v, Verweis auf § 23 Abs 2.** Die Beobachtung stimmt. Das Verbot („dürfen nur in Verkehr gebracht werden, wenn“) steht in Abs 1. Abs 2 ist eine Erfüllungsregel für Mindesthygieneanforderungen. Ein eindeutiger Verweisfehler ist es nicht: Man kann „entgegen … Abs. 2“ auf Produkte beziehen, die diese Anforderungen nicht einhalten. Damit wäre lit v enger. Die Zurückhaltung im Modul ist richtig.

**Elf Vertretene in der Steiermark.** Nach dem Wortlaut nicht beschlussfähig. § 14 Abs 1: „besteht aus 22 Mitgliedern“; das Mitglied ohne Stimmrecht „gehört ihr“ an. § 15 Abs 7 sagt nur von anderen Personen, sie seien „nicht Mitglieder“. Elf ist nicht mehr als die Hälfte von 22. Die Lesart mit 21 Stimmberechtigten muss „stimmberechtigt“ ergänzen. `offen` ist vorsichtig und kein falsches Ergebnis; kein Fund.

**Entschiedene Lesarten.**
- Veto bei der Vergabe (Oö.): Gegenlesart und Beispiel stehen beim Satz.
- Gleichstand ohne Stichentscheid (Oö.) und Wochenbeginn beim Veto: als Lesart genannt.
- Stichstimme, Einvernehmen und Drei Viertel (Stmk): am Wortlaut oder `offen`.

**Fassungen ab 1. 1. 2027.** Die RIS-Gesamtlisten zum 30. 12. 2026 und zum 2. 1. 2027 nennen bei allen vier Gesetzen dieselben Dokumentnummern. Keine kundgemachte Änderung mit Geltung bis 2. 1. 2027 gefunden; spätere Stichtage nicht abgefragt.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| Wien `rahmenZ` | Art. 1 § 24 Abs 2 | stimmt |
| Wien `dauerdelikt` | Abs 3 Satz 1 | stimmt |
| Wien `verfallMoeglich` | Abs 6 (Ziffern) | stimmt, Bedingung ausgewiesen |
| Wien `ergebnis` | Abs 1 Eingang | Subsidiarität nur Gericht, stimmt; Zeit: Funde 2, 5 |
| Vbg `hoechst`, `litera` | § 36 Abs 1, 2 | stimmt (o, q, t bis 14.000; a bis y) |
| Vbg `verfallMoeglich` | Abs 5 | stimmt |
| Vbg `dauerdelikt` | Abs 3 | Fund 8 |
| Vbg `ergebnis` | Abs 1, lit y | stimmt; Versuch (Abs 6) nicht gerechnet; Funde 2, 5 |
| Stmk `landStimmen`, `mehrheit` | § 15 Abs 4 Satz 1, 2, Z 1 | stimmt |
| Stmk `beschluss` | Z 1 Satz 2, Z 2, 3, 4 | stimmt; wo Lesarten offen sind, `offen` |
| Stmk `beschlussfaehigkeit` | § 15 Abs 3, § 14 Abs 2 | stimmt |
| Stmk `lzkBeschluss` | § 20 Abs 2 bis 4 | stimmt |
| Stmk `wirksam`, `bundesvetoSchriftlich` | § 15 Abs 4 Z 5, § 20 Abs 5 | stimmt; schriftliches Veto nur in der Zielsteuerungskommission |
| Stmk `einberufungVerlangt`, `einberufungRechtzeitig` | § 13 Abs 1 Satz 2 | stimmt |
| Stmk `genugEinberufen` | § 13 Abs 1 Satz 1 | Fund 7 |
| Stmk Geltungsbeginn | § 29a Abs 5 Z 2, § 28a | stimmt (Kundmachungstag nicht nachgeprüft) |
| Oö `sitze`, `beschluss`, `dreiViertel` | § 6, § 9 Abs 2 Z 1 bis 3, 6 | stimmt; Fund 6 zur Zeit |
| Oö `beschlussfaehigkeit` | § 9 Abs 1, § 6 Abs 4 | stimmt („mindestens die Hälfte“, ≤) |
| Oö `wirksamPlattform` | § 9 Abs 2 Z 4, 5 | stimmt |
| Oö `lzkBeschluss`, `lzkWirksam` | §§ 10, 12 | stimmt |

## Stichprobe behobener Punkte (alle im Code bzw. Text vorhanden)

1. Datum wird vor der Ausnahme nach lit y geprüft.
2. Zitat „§ 36 Abs 1 lit a und Abs 5“.
3. Vergabe nach früherem Veto ohne neues Veto ergibt das Ergebnis nach dem Bundesveto, nicht `offen`.
4. Steiermark: mehr Anwesende als mögliche Sitze ergeben `offen`.
5. Frage Steiermark nennt Z 1, 3, 4 und das Bundesveto. Im neuen Befund APneu fehlt das (Fund 3).
6. Kopf Oö. nennt den Unterschied in § 12 Abs 2 Z 3.

`stand/`: vier neue Dateien, nichts entfernt; die Wiener Vorfassung ist eingetragen.

## Nicht modellierte Teile: Vorschläge

1. § 26 StGFG, Schiedskommission: Streit zwischen Spitalsträgern, Versicherung und Fonds; beschlussfähig nur vollzählig; Antrag und Beschwerde.
2. § 26a StGFG: Daten- und Dokumentationspflichten der Fondskrankenanstalten.
3. § 3a Abs 2 Oö.: Voraussetzungen, unter denen der Fonds Spitalsleistungen abrechnet.
4. § 17a Oö. und § 24 StGFG: Stellungnahmefristen zum Regionalen Strukturplan (vier Wochen).

Eine Patientenentschädigung habe ich in den angesehenen Paragraphen nicht gefunden; nicht alle sind gelesen.

## Übersichtsseiten

Höchstens eine Zeile bei den Beträgen: Höchststrafen für das Bereitstellen mangelhafter Bauprodukte (Wien und Vorarlberg bis 50.000 Euro), weil sie auch kleine Händler treffen. Der Werkzeughinweis zu `einberufungRechtzeitig` (keine Übersichtsseite) ist zu vernachlässigen.

## Werkzeuge

- `vorpruefung.py`: 1 Hinweis (oben).
- `stellen.py --streng`: Steiermark und Oö. je 0 Fehler, 0 Warnungen; Bauprodukte ohne Tags (Fund 4).
- `stellen.py`: 0 Fehler, 217 Warnungen.
- `hinweise.py`: 0 Fehler. `zitate.py --offline`: OK, ein Dokument ohne Text im Zwischenspeicher.
- `kernlogik.py`: 0 harte Verstöße. Doppelte Sätze: keine Meldung.

Die Stmk-Nummer `20001413` trägt in `stand/` auch ein Bundesgesetz (Fernseh-Exklusivrechte). Dessen Modul hat keine Schlüssel, daher derzeit kein Zusammenstoß.

## Nicht geprüft

- Rechtsprechung: Trefferzahlen und „keine Entscheidung“ nicht wiederholt; keine Entscheidung wird zitiert.
- Vorfassungen StGFG 2017 und 2020 und die alten Fassungen von § 36 Vbg.
- Oö. Vorfassungen nur für §§ 6, 8, 9 stichprobenweise.
- VStG §§ 1, 20, 31.
- Die nicht modellierten Paragraphen nur in Auszügen.
