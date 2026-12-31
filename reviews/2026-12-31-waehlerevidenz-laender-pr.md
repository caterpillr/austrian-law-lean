# Review: Wählerevidenz und Wählerkartei (Burgenland, Vorarlberg, Oberösterreich)

Geprüft gegen die zwischengespeicherten RIS-Texte, ohne neue Abfragen und ohne Lake-Build. Erst eigene Antworten aus dem
Gesetzestext, dann Vergleich mit dem Modell. Klassen: 1 falsches Ergebnis, 2 falsche oder überzogene Aussage, 3/4 kleiner.

## Klasse 1

1. `AustrianLawLean/VlbgWKG/Eintragung.lean`, `ehemaligeAufnahme` und Kopf (Absatz „Aufnahme“).
   Der Kopf sagt, Alter **und** Wahlrechtsausschluss stünden im Einleitungssatz des § 3 Abs 1 und gälten deshalb auch für
   ehemalige Landesbürger. Im Einleitungssatz steht nur das Alter. Der Ausschluss (§ 20 LTWG) steht in lit a, der für
   Unionsbürger in lit b. § 3 Abs 2 ist ein eigener Absatz („Neben Landesbürgern nach Abs. 1 lit. a … sofern a) … b) …“) und
   nennt weder Alter noch Ausschluss. Trotzdem liefert `ehemaligeAufnahme` bei `wahlrecht = .nein` und unter 14 Jahren
   fest `nein`. Vorschlag: In diesen beiden Fällen `offen` (mit Satz), oder die Lesart als Eingabe mit Voreinstellung
   `.offen`. Den Satz im Kopf berichtigen.

## Klasse 2

2. `AustrianLawLean/Fragen/WaehlerevidenzLaender.lean`, `frage_bgld_neujahr_offen`. Die Frage lautet „Werden Sie 2024 in die
   Landes-Wählerevidenz aufgenommen?“, die Antwort „Das ist offen“. Der Satz prüft nur `vierzehnVorJahr`. § 2 Abs 2 bleibt
   unerwähnt: Wer in der Bundes-Wählerevidenz der Gemeinde steht, ist „jedenfalls“ einzutragen. Das Bundesmodell
   (`WEviG/Eintragung.lean`, `vierzehnVorJahresbeginn`) zählt am 1. Jänner Geborene mit, also wäre die Antwort für diese
   Person mit Hauptwohnsitz „ja“. Vorschlag: Frage auf die Altersvoraussetzung des § 2 Abs 1 Z 2 einschränken und § 2 Abs 2
   samt Abweichung zum Bundesmodell nennen. `frage_bgld_zweiter_jaenner_nein` bleibt im Ergebnis richtig, sollte aber
   ebenfalls nur die Voraussetzung des Abs 1 beantworten.

## Klasse 3

3. `BgldWEG/Eintragung.lean`, `beschwerdeRechtzeitig` und Kopf („ob ein freier Tag das Ende verschiebt, ist … offen“).
   Für die Beschwerde an das Landesverwaltungsgericht gelten nach § 17 VwGVG die §§ 32 und 33 AVG (aus allgemeinem Wissen,
   hier nicht nachgelesen). Dass das Landesgesetz nicht auf das AVG verweist, lässt die Verschiebung also nicht offen.
   Ein Ende an einem Samstag oder Sonntag ergibt heute `offen` statt `ja`. Für die Entscheidungsfrist des § 6 Abs 5 kann
   `offen` bleiben.
4. `BgldWEG/Eintragung.lean`, Kopf „Geltungsbeginn“, `entscheidungRechtzeitig`, `entscheidung_vor_2025_offen`. „Welche
   Änderung Abs 4 und 5 betraf, ist nicht gelesen“: Die Fußzeile von § 6 (`LBG40028403`) sagt „zu Abs. 5: LGBl. Nr. 1/2014“,
   und § 15 Abs 3 setzt § 6 Abs 1 bis 5 auf den 1. Jänner 2014. LGBl. Nr. 58/2025 betrifft nur Abs 3. Die Dreimonatsfrist ist
   also seit 2014 unverändert, und der Stichtag 1. September 2025 gibt unnötig `offen`. Daneben: § 7 Abs 1 gehört zu § 15
   Abs 3, nicht nur Abs 2.

## Klasse 4

5. `BgldWEG.entscheidungRechtzeitig`: `fruehjahr2020Offen` ist dort unerreichbar (Einlangen erst ab 1. September 2025).
   Das Prüfblatt nennt die Hemmung auch für die Entscheidung als umgesetzt. `entscheidung_fruehjahr2020_offen` prüft nur
   die Hilfsfunktion.
6. `BgldWEG`: Kein Satz hat ein Fristende an einem freien Tag, der `offen`-Zweig beider Fristen ist also nicht abgesichert
   (etwa Zustellung 12. September 2026, Ende Samstag 26. September).
7. `BgldWEG.landesVoraussetzungen`: Mit `inBundesWaehlerevidenz = .ja` ergibt auch `oesterreich = false` ein `ja`
   (unmögliche Eingabe). Auch `landtagswahlrecht = .nein` wird übergangen. Das folgt aus „jedenfalls“, ist aber nicht als
   Lesart genannt und hat keinen Satz.
8. `VlbgWKG`, Kopf: „nachstehenden Personen“ steht in Zitatzeichen, der Text sagt „nachstehende Personen“. § 6 Abs 2
   (Festnahme: Eintragung bleibt trotz Abmeldung) fehlt als Hinweis zur Eingabe `hauptwohnsitz`.
9. `OoeUWEVKV.bauschbetrag_monoton`: Der Doc-Kommentar „wächst nicht mit weniger Personen“ ist verdreht formuliert.
   Gemeint ist: mehr Personen ergeben nie weniger.

## Drei „keine Wirkung“-Zeilen des Prüfblatts

- Bgld § 4: Die Begründung (nur Form und Wahlsprengel) ist unvollständig. Abs 4 (Präsenz- und Zivildienst) bestimmt, in
  welcher Gemeinde eingetragen wird. Der Modulkopf nennt das richtig.
- Vlbg § 6: „Keine Wirkung“ trifft nicht ganz zu. Abs 1 ordnet die Eintragung nach einem Umzug an, Abs 2 hält die Eintragung
  bei Festnahme aufrecht (Punkt 8).
- Bgld § 8: zutreffend (amtswegige Änderungen, Verständigung, Wahlkarten).

## Ohne Befund

Altersgrenze (1. und 2. Jänner, 31. Dezember), Unionsbürger mit und ohne Antrag, zehn Jahre (Jahrestag inklusive), Ende am
Sonntag nach AVG in Vorarlberg, Ausschluss der Beschwerde (§ 10 Abs 4), Bauschbetrag 2,18 Euro, die Antworten zu den
Fragen zu Unionsbürgern, zehn Jahren, Beschwerde und Bauschbetrag.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `ehemaligeAufnahme` antwortet `offen`, wenn Alter oder Wahlrecht nicht feststehen oder fehlen; Kopf berichtigt, Satz `ehemalige_ausgeschlossen_offen`. |
| 2 | Behoben: Beide Fragen fragen nur nach der Altersvoraussetzung und nennen § 2 Abs 2. |
| 3 | Behoben: § 17 VwGVG und VwGH Fr 2025/20/0024 stehen schon in `VwGVG/Beschwerde.lean`; die Beschwerdefrist rückt auf den nächsten Werktag. Für die Entscheidungsfrist (§ 6 Abs 5) bleibt die Verschiebung `offen`. |
| 4 | Behoben: § 6 Abs 5 gilt seit 1. Jänner 2014 (§ 15 Abs 3); Stichtag und Kopf berichtigt. |
| 5 | Mit 4 erledigt: Der Frühjahr-2020-Zweig ist erreichbar. |
| 6 | Behoben: Sätze `beschwerde_samstag_verschoben` und `entscheidung_samstag_offen`. |
| 7 | Behoben: Abs 2 gilt nur für Österreicher; die Lesart ‚jedenfalls‘ ist genannt und hat den Satz `landes_bundes_trotz_ausschluss`. |
| 8 | Behoben: Schreibweise und § 6 Abs 2 im Kopf. |
| 9 | Behoben. |
