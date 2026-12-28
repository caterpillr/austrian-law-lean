# Review: Verfahren der Landtagswahl im Burgenland (LTWO 1995)

Unabhängige Durchsicht durch einen zweiten Agenten: zuerst Gesetzestext und Signaturen mit Fragen, dann das Modell. Ein weiterer
Durchgang betraf drei Module zum Vorarlberger Landtagswahlgesetz (15 Funde, davon 3 der Klasse 1 und 4 der Klasse 2). Weil beide
zusammen zu viele Funde hatten, sind die Vorarlberger Module nicht Teil dieses Stands. Keine Rechtsauskunft.


Gelesen: zuerst Volltext und `schritt1-bgld.md`, danach die Module. Die Beispiele zu 1, 2 und 4 sind mit `#eval` gegen die vorhandenen `.olean` nachgerechnet (Testdatei außerhalb des Projekts, kein Build). Pfade relativ zu `AustrianLawLean/`. Keine Rechtsauskunft.

## Eigene Antworten vor dem Lesen des Codes (Abgleich)

* Kreuz Partei 1, Vorzugsstimme Partei 2: Kreuz zählt nicht (§ 61 Abs 5). Modell gleich (Fundstelle falsch, Fund 7).
* 37. Tag vor dem 26. 1. 2025 (Fr 20. 12. 2024) 13 Uhr: rechtzeitig. Modell gleich.
* 3,9 % ohne Grundmandat: keine Teilnahme (§ 80 Z 1). Modell gleich (Fundstelle falsch, Fund 7).
* Wahl Jänner 2020, Ausschreibung: § 1 gilt laut Prüfblatt unverändert seit 1996, also beurteilbar. Modell: `offen` (Fund 10).

## Funde

### 1. Klasse 1: Ungültige Vorzugsstimmen der einen Liste machen die gültige der anderen ungültig
`BgldLTWO/Stimme.lean`: `einePartei`, `gueltigeVorzugsstimmen`, `pruefe`; Annahme (2).

§ 61 Abs 3 Z 4: „Gibt der Wähler entgegen § 60 Abs. 4 mehreren Wahlwerbern auf der Landesliste Vorzugsstimmen, gibt er aber höchstens drei Wahlwerbern der Wahlkreisliste je eine Vorzugsstimme […], so ist die Vorzugsstimme oder sind die Vorzugsstimmen der Wahlkreisliste dennoch gültig.“ Z 5 ebenso umgekehrt; Abs 4 Z 1 lit a und b: „auch wenn er ungültige Vorzugsstimmen für Wahlwerber der […]liste einer anderen Partei abgegeben hat“.

Beispiele (nachgerechnet):
* `pruefe ⟨[], [1], [2,2,2,2]⟩` = `ungueltig`; richtig `gueltig 1` (Z 5, Abs 4 Z 1 lit a).
* `pruefe ⟨[], [2,2], [1]⟩` = `ungueltig`; richtig `gueltig 1` (Z 4, Abs 4 Z 1 lit b).
* `pruefe ⟨[3], [1], [2,2,2,2]⟩` = `gueltig 3`; nach Z 5 mit Abs 5 (`gueltig 1`, „selbst wenn eine andere Partei bezeichnet wurde“) falsch.

Ursache: `einePartei` prüft die rohen Listen, obwohl Annahme (2) sagt, die Höchstzahl werde vor Z 6 geprüft.
Vorschlag: Z 6 auf `innerhalbHoechstzahl z` anwenden (Einheitlichkeit der verbleibenden Stimmen). Wird dabei die zusätzlich angekreuzte Partei der ungültigen Stimmen relevant (Z 6 gegen Z 5), diesen Fall als Lesart oder `offen` führen. Sätze für die drei Beispiele ergänzen.

### 2. Klasse 2: „Im ersten Verfahren bleibt immer mindestens ein Mandat übrig“ stimmt nicht
`BgldLTWO/Mandate.lean`: `## Befunde`, `restmandat_bleibt`.

§ 75 Abs 2 zählt für die Wahlzahl nur Parteien ab 4 %, § 76 Abs 2 gibt „jede[r] Partei“ Mandate im Wahlkreis. Eine Partei unter 4 % kann ein Grundmandat holen (das Modell kennt den Fall: `nimmtTeil 1 39 1000 true`); ihre Stimmen sind dann nicht in `summe`, die Voraussetzung `kreisstimmen.sum ≤ summe` fehlt.

Beispiel: 9 350 gültige Stimmen, A 8 600, B 400, C 350 (3,7 %). Wahlzahl 251. A in den Kreisen sechsmal 1 255 und einmal 1 004 (34 Mandate), B 400 (1), C 350 (1): **36 Mandate**, kein Restmandat (nachgerechnet).

Vorschlag: Titel und Text einschränken („die Parteien ab 4 % erhalten zusammen höchstens 35 Grundmandate“), Gegenbeispiel als Satz aufnehmen. Ob mehr als 36 möglich sind (zwei kleine Parteien), als nicht geregelt bzw. Verweis auf § 82 Abs 6 benennen.

### 3. Klasse 2: Briefwahlfrist wird still nicht verschoben
`BgldLTWO/Stimme.lean`: `rechtzeitig`, `briefwahlNichtig`.

§ 54c Abs 3 Z 1: „spätestens am zweiten Tag vor dem Wahltag bis 14 Uhr“; § 88 Abs 1: „Fällt das Ende einer Frist auf einen solchen Tag, ist der nächste Werktag als letzter Tag der Frist anzusehen.“ Alle anderen Rückwärtsfristen führt das Paket zweiwertig (`Stichzeit.rueck`), hier gilt ohne Hinweis nur die starre Lesart.

Beispiel: Wahltag Sonntag, 28. 10. 2029; der zweite Tag davor ist der Nationalfeiertag (Fr 26. 10.). Einlangen am Sa 27. 10.: Modell `nichtig = true`, nach der verschobenen Lesart wäre zumindest zu prüfen, ob bis zum nächsten Werktag offen ist. Ebenso bei einem Wahltag an einem Montag-Feiertag (zweiter Tag davor ein Samstag).
Vorschlag: `rueck wahltag 2 840` verwenden und das Ergebnis als `Wertung` führen, oder die starre Lesart mit Gegenlesart und Beispiel ausdrücklich als Annahme nennen.

### 4. Klasse 2: Ein offener Zettel überstimmt feststehende Ergebnisse im Kuvert
`BgldLTWO/Stimme.lean`: `kuvert`.

§ 61 Abs 6 Z 2, § 62 Abs 3. Beispiele (nachgerechnet):
* `kuvert [⟨[1],[],[]⟩, ⟨[2],[],[]⟩, ⟨[],[1,1],[]⟩]` = `offen`; feststehend `ungueltig` (zwei gültige Zettel verschiedener Parteien).
* `kuvert [⟨[1],[],[]⟩, ⟨[],[1,1],[]⟩]` = `offen`; in beiden Lesarten `gueltig 1`.

Vorschlag: zuerst die feststehend gültigen Parteien auswerten; `offen` nur, wenn die Lesart das Ergebnis ändert (dafür braucht `.offen` die betroffene Partei).

### 5. Klasse 2: Beginn der Vier-Tage-Frist wird erfunden
`BgldLTWO/Mandate.lean`: `ersatzNennungRechtzeitig` („ab dem Freiwerden bzw. der Aufforderung“).

§ 85 Abs 3: „kann der Landeswahlbehörde binnen vier Tagen auch ein anderes […] Ersatzmitglied […] bekanntgeben“. Der Text nennt kein auslösendes Ereignis und in § 85 keine Aufforderung (die steht in § 86, mit 14 Tagen).
Beispiel: Mandat frei am 20. 1., Verlautbarung oder Mitteilung am 27. 1.: je nach `ereignis` ja oder nein.
Vorschlag: Docstring und Annahmen: Fristbeginn nicht geregelt, `ereignis` ist die vom Aufrufer gewählte Lesart; „bzw. der Aufforderung“ streichen.

### 6. Klasse 2: Losentscheid wird im Code nach Index entschieden
`BgldLTWO/Mandate.lean`: `restmandate`, Annahme (3).

§ 82 Abs 5: „Wenn nach dieser Berechnung zwei Parteien auf ein Restmandat den gleichen Anspruch haben, entscheidet das Los.“ `restmandate 2 1 (fun _ => 10)` gibt das Mandat fest der Partei 0. Bei § 3 Abs 4 liefert das Modell richtig `.los`.
Vorschlag: Gleichstand erkennen (eigener Ausgang oder Prädikat „Los nötig“) und einen Satz dazu; die Annahme im Kopf reicht nicht.

### 7. Klasse 4: Falsche Fundstellen in den Fragen
`Fragen/LandtagswahlVerfahren.lean`:
* `frage_bgld_vorzug_gegen_kreuz` nennt § 62; die Regel ist **§ 61 Abs 5**.
* `frage_bgld_vier_prozent` nennt § 82 Abs 1; die Regel ist **§ 80 Z 1**. Dieselbe falsche Stelle steht im PRUEFBLATT, Abschnitt 4.

### 8. Klasse 3: Widerspruch § 38 Abs 3 gegen § 40 Abs 1 nicht benannt; Vertreter
`BgldLTWO/Vorschlag.lean`: `listeZulaessig`, `zurueckzuweisen`, `listeNachStreichung`.

§ 38 Abs 3: entspricht der Vorschlag nicht den Voraussetzungen des § 35 Abs 6, „so ist er […] zurückzuweisen“; § 40 Abs 1: bei mehr als doppelt so vielen Bewerbern „sind die überzähligen Bewerber zu streichen“. Wer `listeZulaessig = false` als `angabenVollstaendig = false` einsetzt, bekommt die Zurückweisung. Ebenso § 35 Abs 6 Z 3 (Vertreter): sein Fehlen heilt § 37 Abs 1, ist also kein Zurückweisungsgrund.
Vorschlag: beides im Docstring von `zurueckzuweisen` und in den Annahmen nennen.

### 9. Klasse 3: Fehlende Voraussetzungen und unvollständiges „Nicht modelliert“
* `Vorschlag.kurzbezeichnungZulaessig`: „die ein Wort ergeben können“ fehlt; Annahme (3) nennt es „Wertung des Aufrufers“, es gibt dafür aber keine Eingabe. Als `Wertung`-Parameter führen oder in `…LaengeZulaessig` umbenennen.
* `Vorschlag`: § 81 Abs 1 (nur Parteien, die in einem Wahlkreis kandidieren; Unterschrift eines Vertreters), § 81 Abs 3 und 4 und § 38 Abs 3 Satz 2 (Streichung von Bewerbern) weder modelliert noch als nicht modelliert genannt.
* `Mandate`: § 83 Abs 1 Sätze 2 und 3 (Rest nach Listenreihung; kein Landesmandat für im Wahlkreis Gewählte) fehlen; „Nicht modelliert“ nennt nur § 83 Abs 2 bis 4.
* `Verzeichnis`: § 27 Abs 4 Satz 1 (Verständigung am Folgetag), § 29 Abs 2 (Stellungnahme, zwei Tage) und Abs 3 (Gericht, elf Tage) fehlen und sind nicht genannt.

### 10. Klasse 3: `offen` für ältere Wahlen auch dort, wo die Norm unverändert ist
`BgldLTWO/Verzeichnis.lean`: `ausschreibungZulaessig`, `giltAb`; `Fragen…frage_bgld_alt_offen`.

`giltAb` (3. 9. 2024) begründet sich mit §§ 21, 25, 26, 28; § 1 (`LBG12005800`) gilt laut Prüfblatt seit 1996. Der 26. 1. 2020 war ein Sonntag; bei Stichtag nicht vor der Ausschreibung steht „ja“ fest.
Vorschlag: eigener Geltungsbeginn je Norm (für § 1 die ältere Fassung), andere Beispielfrage für `offen`.

### 11. Klasse 4: Befunde und Köpfe
* `Vorschlag`, Befund „Unterstützung durch ein Landtagsmitglied ersetzt die Unterschriftenzahl (`unterstuetzt_mono`)“: der Satz beweist nur Monotonie. Die Ersetzung braucht `unterstuetzt m 1 0 = true` für alle `m`.
* `Vorschlag`, Befund zum 29. Tag: allgemein formuliert („bei einem Sonntag“), `erklaerungstag_samstag` zeigt nur den 19. 1. 2025.
* `Stimme`, Befund „Die Vorzugsstimme schlägt das Parteikreuz“: die Bedingung des Satzes (alle Vorzugsstimmen für dieselbe Partei) fehlt.
* `Verzeichnis`, „Für eine Wahlausschreibung davor antworten die Funktionen mit `offen`“: `entscheidungsfristEnde`, `auflageBeginn`, `auflageEnde`, `antragsberechtigt` haben keinen solchen Parameter.
* `Stimme`, Geltungsbeginn: „§§ 60 und 62 seit 4. Februar 2010“, das Prüfblatt führt 5. Februar 2010. Eines von beiden berichtigen.

## Geprüft ohne Fund

Wahlzahl (`S / 36 + 1`, auch bei glatter Teilung), 4 % als „mindestens“ (§§ 75, 80, 83), Fristtage und Uhrzeiten der §§ 35, 38, 39, 41, 81, Auflage- und Vorwärtsfristen mit § 88 (Karfreitag ja, 24. Dezember nein), § 3 Abs 4 (Los), § 37.

PRUEFBLATT: Stichproben §§ 16, 36, 89a (dazu 69 und 74): Einordnung vertretbar. § 36 Abs 2 („gilt der Kreiswahlvorschlag als nicht eingebracht“) hat Rechtsfolge, ist aber offen als nicht modelliert geführt. Wiederholte Abfrage (Rechtssätze VfGH, `Bgld LTWO §61`): 0 Treffer, wie angegeben. Zusätzlich LVwG zu § 27 (im Paket nicht abgefragt, obwohl § 29 zum LVwG führt): ebenfalls 0 Treffer.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: `gueltigeVorzugsstimmen` wendet Z 6 auf die Stimmen nach der Höchstzahlprüfung an; Satz `ueberzahl_schadet_nicht`. |
| 2 | Behoben: Befund auf die Parteien ab vier Prozent eingeschränkt; Gegenbeispiel als Satz `kleine_partei_fuellt_alle`. |
| 3 | Behoben: `rechtzeitig` und `briefwahlNichtig` sind `Wertung`, beide Lesarten zu § 88 Abs 1; Satz `briefwahl_feiertag`. |
| 4 | Behoben: `Ergebnis.offen` trägt die Partei, `kuvert` behält Feststehendes; Satz `kuvert_offen`. |
| 5 | Behoben: Docstring und Lesart 4, der Fristbeginn ist nicht geregelt. |
| 6 | Behoben: `restmandate` gibt bei Losfall `none`. |
| 7 | Behoben: Fundstellen § 61 Abs 5 und § 80 Z 1. |
| 8 | Behoben: Lesart 5 und Docstring von `zurueckzuweisen`. |
| 9 | Behoben: Umbenennung in `kurzbezeichnungLaengeZulaessig`; fehlende Teile unter „Nicht modelliert“. |
| 10 | Behoben: `ausschreibungZulaessig` gilt ab der Fassung des § 1 (26. Jänner 1996); andere offene Frage. |
| 11 | Behoben: Befunde eingeschränkt, Satz `mitglied_ersetzt`, Datum 5. Februar 2010, Geltungsbeginn im Verzeichnis. |

Nach der Durchsicht ergänzt: Stimme und Mandate kennen jetzt den Wahltag (`giltAb`, `amWahltag`, `pruefeAm`, `kuvertAm`); vor dem
3. September 2024 ist das Ergebnis `none` bzw. `offen`.
