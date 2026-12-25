Reviewer: Claude-Subagent (nur lesend bis auf diese Datei, kein Build)

# Review: FLAG 1967 §§ 2a, 4, 5 Abs 2 bis 4, 6, 9 bis 9b, 25, 26, 30a bis 30e samt Fragen (Endstand)

Datum: 25. 12. 2026. Maßstab: `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md 3.2.

## Gegenstand und Methode

Module `AustrianLawLean/FLAG/{Anspruchsberechtigte,Ausland,Mehrkindzuschlag,Rueckforderung,Schulfahrtbeihilfe,Waisen}.lean`, `AustrianLawLean/Fragen/FamilienbeihilfeAnspruch.lean`. Geprüft ist auch, was nach dem Review `2026-12-25-flag-anspruch-zuschlag.md` geändert wurde. Zuerst wurden die Fragen aus Gesetzestext und § 55 beantwortet, dann das Modell verglichen. Zusätzlich gelesen: § 2 (Abs 8, 10), §§ 3, 7, 10 FLAG, § 26 BAO; VwGH-Rechtssätze zu § 5 Abs 3, § 6, § 6 Abs 1, § 9a (wieder 0 Treffer). Die Gegenbeispiele sind aus den Definitionen abgelesen, nicht gebaut.

Keine verdrehte Ungleichung. Meldefrist (4. 12. und 9. 12. 2026), Antragsfrist (30. 6. 2027), Fünfjahresfrist, Stufen der Zweitunterkunft, 10-km-Grenze stimmen.

## Klasse 1: verdrehte Ungleichungen / falsche Rundungsrichtung

Keine.

## Klasse 2: direkte sachliche Widersprüche

### 1. Die beiden Fragen zum Mehrkindzuschlag rechnen mit falschen Beträgen

* `Fragen/FamilienbeihilfeAnspruch.lean`, Beispiele zu „55 001 €“ und „genau 55 000 €“.
* `monatsbetragCent` erwartet Cent (seit der Korrektur zu Fund 15 des ersten Reviews). Übergeben werden `550000001` (5 500 000,01 €) und `55000` (550 €). Keine der beiden Fragen wird an der Grenze geprüft; die Beispiele gingen auch bei einer falschen Grenze durch.
* Fix: `5500100` mit `some 0`, `5500000` mit `some 2440`.

### 2. Vollwaise und Kind ohne Elternunterhalt: Grundversorgung und Mittelpunkt der Lebensinteressen fehlen

* `FLAG/Waisen.lean`, `AnspruchLage`, `anspruch`; Frage zur minderjährigen Vollwaise.
* § 2 Abs 10 Satz 2 (`NOR40280887`, seit 17. 10. 2026): „Kein Anspruch auf Familienbeihilfe besteht für Kinder, die Leistungen aus der Grundversorgung erhalten.“ § 2 Abs 8 Satz 1: Anspruch nur mit Mittelpunkt der Lebensinteressen im Bundesgebiet. Der im Modulkopf selbst zitierte Rechtssatz Ra 2025/16/0041 (`…L01`) nennt § 2 Abs 8 für den Anspruchsberechtigten, auch beim Eigenanspruch.
* Gegenbeispiel: minderjährige Vollwaise in Grundversorgung, oder mit Nebenwohnsitz in Österreich und Lebensmittelpunkt im Ausland: `some true`.
* Beide Bestimmungen stehen auch nicht unter `## Nicht modelliert`, und kein anderes FLAG-Modul führt sie (entgegen Prüfblatt „§ 2 schon modelliert“).
* Fix: Felder `grundversorgung` und `lebensmittelpunktInland` in `AnspruchLage` (die Ausnahme des § 2 Abs 10 Satz 3 für erheblich behinderte Kinder beachten, notfalls `none`), in die Frage aufnehmen.

### 3. „Kein Anspruch bei ständigem Aufenthalt außerhalb des EWR“ gilt nicht für Kinder von Auslandsbeamten

* `FLAG/Ausland.lean`, `kindAusgeschlossen`, `## Nicht modelliert` („§ 53 Abs 5 … Wohnsitzbegriff“); Frage zum Aufenthalt außerhalb des EWR.
* Der ständige Aufenthalt nach § 5 Abs 3 ist nach § 26 Abs 2 BAO zu beurteilen (VwGH Ra 2025/16/0023, `…L02`). § 26 Abs 3 BAO behandelt Auslandsbeamte und ihre zum Haushalt gehörenden minderjährigen Kinder so, als hätten sie den gewöhnlichen Aufenthalt am Ort der die Bezüge anweisenden Stelle. § 53 Abs 5 Satz 2 FLAG hält das für Personen im Auftrag einer Gebietskörperschaft mit Dienstort im Ausland und deren Kinder aufrecht.
* Gegenbeispiel: minderjähriges Kind einer österreichischen Diplomatin im gemeinsamen Haushalt in einem Drittstaat: `some true` (ausgeschlossen), Antwort „Nein“.
* Fix: Eingabe `auslandsbediensteteNach53Abs5` (dann nicht wegen des Aufenthalts ausschließen oder `none`) und die Ausnahme in der Antwort nennen.

## Klasse 3: überzogene Behauptungen, fehlende Voraussetzungen

### 4. „1,9 km Schulweg: Nein“ übergeht die Zweitunterkunft

* Frage zum 1,9-km-Schulweg; `FLAG/Schulfahrtbeihilfe.lean`, `anspruch`, `Lage`.
* § 30a Abs 1: mindestens 2 km muss der Schulweg „bzw.“ der Weg zwischen Wohnung und Zweitwohnsitz sein. Wer am Schulort in einer Zweitunterkunft 1,9 km von der Schule wohnt, kann für die Strecke zur Wohnung Anspruch haben (§ 30c Abs 4).
* Fix: Antwort „Nein, wenn kein Zweitwohnsitz am Schulort besteht“; unter `## Nicht modelliert` nennen, dass `anspruch` die zweite Alternative und § 30b Abs 1 Satz 2 nicht prüft.

### 5. „45 € im Monat: Ja“ nennt die entscheidende Annahme nicht

* Letzte Frage. Die Antwort nennt Pauschalpreis und Aufwand, nicht aber: keine unentgeltliche Beförderung und keine Schülerfreifahrt auf der Strecke (§ 30b Abs 1, der häufigste Ausschluss; VwGH 92/14/0004) und keine nachgewiesenen höheren Fahrtkosten (§ 30c Abs 3, dann ist es nicht der Pauschbetrag). Auch Familienbeihilfe und erfasste Schule werden vorausgesetzt.
* Fix: diese Annahmen in die Antwort.

### 6. Unterhalt aus öffentlicher Hand: Ausnahmen und Reichweite

* Frage zum Kind, dessen Unterhalt die öffentliche Hand trägt; `Waisen.anspruch`, `sozialwaise`.
* § 6 Abs 5 Satz 2 knüpft bei erheblich behinderten Kindern mit eigenständigem Haushalt nicht an die öffentliche Kostentragung an. Die Antwort „Nein“ und `anspruch` (`some false` statt `none`) übergehen das; nur der Kopf nennt Satz 2 als nicht modelliert.
* Für die Vollwaise zeigt das zweite Beispiel `some true` bei voller öffentlicher Tragung. Der Wortlaut des § 6 Abs 1 trägt das, der Rechtssatz Ro 2020/16/0048 spricht aber allgemein vom Unterhalt „einer Person“ und „sämtlichen Fallkonstellationen“. Ob das Vollwaisen erfasst, ist nicht belegt.
* Fix: Antwort um „ohne erhebliche Behinderung mit eigenem Haushalt“ ergänzen; im Feld `unterhaltGanzOeffentlich` festhalten, dass ein eigener Beitrag des Kindes die gänzliche Tragung aufhebt (Ra 2024/16/0082); für die Vollwaise eine Spannung eintragen oder `none` liefern und das zweite Beispiel samt Satz der Antwort anpassen.

### 7. Rückforderung: Verjährung als Annahme

* Frage „auch ohne Verschulden zurückzahlen: Ja“. Die Verjährung (§§ 207, 209 BAO) ist nicht modelliert; das „Ja“ gilt nur für nicht verjährte Bezüge.
* Fix: in der Antwort „soweit nicht verjährt“.

## Klasse 4: kleinere Unschärfen

8. `Fragen/FamilienbeihilfeAnspruch.lean`: keine Marken `**Frage:**`/`**Antwort:**` wie in den übrigen Fragendateien; „im Modell“, „gibt das Modell keine Antwort“ (erste, dritte, vierte Frage) ist keine Alltagssprache. Fix: Form angleichen, etwa „dazu wird hier nichts gesagt“; die dritte Antwort „ohne Unionsrecht“ als „wenn kein EU-Recht vorgeht“.
9. Ebenda, Frage zur Vollwaise: verdorbener Satz „wenn sie ihr kein Unterhalt vom Ehegatten zu leisten ist“; außerdem „keine andere Person die Beihilfe bekommt“ statt „keiner anderen Person zu gewähren ist“ (§ 6 Abs 1 lit c). Auch Ehegatten: „oder früheren Ehegatten“.
10. Ebenda, Mehrkindzuschlag „Ja“: Annahmen fehlen (drei Kinder mit Familienbeihilfe, ständig in Österreich oder im EWR; Antrag nach § 9b).
11. `FLAG/Schulfahrtbeihilfe.lean`: Das Zitat „§ 30d Abs 4 Satz 1“ steht unter `## Rechtsprechung`; gehört zu den Zitaten.
12. `FLAG/Waisen.lean`, Feld `strafvollzug`: Nach VwGH Ra 2022/16/0065 erfasst § 6 Abs 6 auch Untersuchungshaft und vorläufige Anhaltung; im Docstring nennen, sonst setzt der Aufrufer `false`.
13. Ohne Zuordnung (`tools/stellen.py`, Warnungen): u. a. § 2a Abs 2 Satz 3 (Widerruf, im Docstring von `verzicht_dreht` verwendet, Tag fehlt), § 30b Abs 1 Satz 2, § 30d Abs 2 Satz 2 und 3, Abs 3 Satz 3 (schon bezahlter Eigenanteil), Abs 4 Satz 2 bis 4, § 30e Abs 1 Satz 3 und 4 (§ 10 Abs 5). Fix: `@key` bzw. `@nicht-modelliert` setzen.

## Prüfblatt: Stichproben

* § 3 („no effect“ außer Waisen): Der Text passt zu `staatsangehoerigkeitErfuellt`. Übersehen wurde daneben § 2 Abs 8 und 10 (Fund 2).
* § 7: „Für ein Kind wird Familienbeihilfe nur einer Person gewährt.“ Keine Auswirkung außer `andererPersonZuGewaehren`; zutreffend.
* § 10: Abs 2 und 3 betreffen die neuen Funktionen nicht; Abs 5 ist über § 30e Abs 1 Satz 4 anwendbar und nirgends vermerkt (Fund 13).
* Judikatur `FamLAG 1967 §9a` (ohne „UND“): wieder 0 Treffer. Die geprüften ECLI-Angaben der Modulköpfe stehen so in den gespeicherten Rechtssätzen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Beträge in Cent berichtigt (5500100 und 5500000). |
| 2 | `AnspruchLage` hat `lebensmittelpunktInland` und `grundversorgung`; Grundversorgung vor dem 17. Oktober 2026 gibt `none`. Die Ausnahme des § 2 Abs 10 Satz 3 steht unter „Nicht modelliert“. Frage ergänzt. |
| 3 | `kindAusgeschlossen` hat die Eingabe `auslandsdienst` (dann `none`); Antwort nennt die Ausnahme. |
| 4 | Feld `zweitunterkunftAmSchulort` (ohne Anspruch für den Schulweg `none`); Frage nennt die Annahme. |
| 5 | Annahmen in der Antwort. |
| 6 | § 6 Abs 5 Satz 2 betrifft Kinder nach § 2 Abs 1 lit c (Volljährige), die `anspruch` nicht beantwortet: in „Nicht modelliert“ festgehalten, keine Codeänderung. Eigener Beitrag im Feld-Docstring und in der Antwort; Vollwaise mit voller öffentlicher Tragung gibt `none` (Wortlautfrage im Kopf). |
| 7 | „soweit nicht verjährt“ ergänzt. |
| 8 | Fragen mit **Frage:**/**Antwort:** und Überschriften, Alltagssprache. |
| 9 | Vollwaisen-Antwort neu gefasst. |
| 10 | Annahmen ergänzt. |
| 11 | Zitat zu den Zitaten verschoben. |
| 12 | Docstring von `strafvollzug` ergänzt. |
| 13 | `@key` bzw. `@nicht-modelliert` für die genannten Stellen gesetzt. |
