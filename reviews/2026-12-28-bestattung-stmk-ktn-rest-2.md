# Semantische Prüfung: Kärntner Bestattungsgesetz (Anzeige, Anlagen), zweiter Durchgang (28. 12. 2026)

Geprüft: `AustrianLawLean/KtnBStG/{Anzeige,Anlagen}.lean`, die Kärntner Fragen in
`Fragen/BestattungStmkKtnRest.lean` und die geänderten Köpfe in `KtnBStG/{Grab,Totenbeschau,Bestimmung}.lean`, gegen die
zwischengespeicherten RIS-Texte (Gesetzesnummer 10000046). Kein `lake build`. Zuerst eigene Antworten aus Normtext, Fragen
und Signaturen, danach die Rümpfe. Der steirische Teil war nicht Gegenstand.

Die Antworten der Kärntner Fragen und die Grenztage zu § 9 und § 20 Abs 7 (alt) stimmen überein. Die Stichtage passen zu den
Fassungsseiten, soweit gespeichert.

## Klasse 1: falsches Ergebnis

1. **`Anlagen.bestattungsortZulaessig`: Leiche in einer Naturbestattungsanlage wird erlaubt.** § 17 Abs 3 Satz 2:
   Naturbestattungsanlagen sind Friedhöfe, die ausschließlich Naturbestattungen (§ 13 Abs 4, also Asche) dienen. `Anlage`
   kennt nur `friedhof`, und `some .friedhof` gibt immer `.ja`, auch mit `leiche = true`. Der Docstring sagt „§ 17 steht
   nicht entgegen“; hier steht er entgegen. `einfriedung` führt das Merkmal schon als Eingabe.
   Vorschlag: Eingabe `naturbestattungsanlage`; `friedhof` mit ihr und `leiche` gibt `.nein`, dazu ein Beispiel.

## Klasse 2: Prosa widerspricht dem Code

2. **`Anzeige.niederschriftVollstaendig`.** Docstring: „Muss die Niederschrift noch ergänzt werden?“ Die Funktion gibt
   `some true`, wenn sie vollständig ist, also nichts zu ergänzen ist. Vorschlag: „Ist die Niederschrift vollständig?“
3. **`Anlagen.entgeltZulaessig`.** Docstring: „Überschreitet das Entgelt der Gemeinde die Grenze?“ `some true` heißt, es
   überschreitet sie nicht. Vorschlag: „Hält das Entgelt … die Grenze ein?“

## Klasse 3: Lücken und zu weite Angaben

4. **§ 20 Abs 9 fehlt.** Die Überschrift in `Anlagen.lean` heißt „§ 20 Abs 8 und 9“, eine Definition zu Abs 9 (freigelegte
   Reste, Kosten des Rechtsträgers der aufgelassenen Anlage) gibt es nicht, und `## Nicht modelliert` nennt ihn nicht.
5. **Weitere Absätze weder modelliert noch als nicht modelliert genannt:** § 20 Abs 1 (Bewilligungspflicht), § 21 Abs 1
   (Fertigstellung unverzüglich anzeigen), § 22 Abs 1 (jede Beisetzung in einer Sonderanlage braucht eine Bewilligung,
   Antrag durch den Rechtsträger). Der Docstring von `beisetzungNichtZuVersagen` nennt „§ 22 Abs 1 und 3“, bildet Abs 1 aber
   nicht ab. `Grab.lean` und `Totenbeschau.lean` verweisen für diese Paragraphen auf `Anlagen` („in Teilen“).
6. **`frage_ktn_familie`.** „Ja“ gilt für die Familie nach § 17 Abs 6. Die Frage spricht von der Bestattung in der eigenen
   Familiengruft; dafür zählen auch der in der Bewilligung festgelegte Personenkreis (§ 20 Abs 5) und die Bewilligung der
   Beisetzung (§ 22 Abs 1). Vorschlag: ein Satz dazu in der Antwort.

## Klasse 4: kleinere Unschärfen

7. **§ 23, Ende des Übergangsjahres.** Art III Abs 2 LGBl 50/1998: „bis zum Ablauf eines Jahres nach“ dem 1. 9. 1998. Nach
   der Zählung des § 902 Abs 2 ABGB kann der 1. 9. 1999 noch dazugehören; `sargZulaessig` verbietet den Holzsarg in der
   ausgemauerten Grabstelle schon an diesem Tag. Die Zählweise ist nicht als Lesart genannt. Vorschlag: ab 2. 9. 1999
   rechnen oder die Annahme nennen.
8. **Köpfe ohne `## Rechtsprechung`.** `Anzeige.lean` sagt nichts zur Suche (auch keine `## Befunde`); `Anlagen.lean` nennt
   VwGH 2003/11/0079 nur unter den Lesarten.
9. **Prüfblatt:** § 26 Abs 1 bis 3 und 7 stehen als „nicht“ ohne Grund; Abs 3 zählt Pflichtinhalte der Ordnung auf.

## Nachgelesen

* Prüfblatt „ohne Wirkung“: § 28 (eigener Wirkungsbereich), § 30 (Mitwirkung der Bundespolizei), § 31a (statische
  Verweisungen auf Bundesgesetze). Keine eigene Folge für die modellierten Regeln.
* Rechtsprechung: gespeicherte VwGH-Trefferliste zum Wort „Kärntner Bestattungsgesetz“ (fünf Zeilen, Ra 2018/04/0146
  zweimal) und der Text 2003/11/0079 vom 24. 9. 2003. Datum, ECLI und die Wiedergabe der Stellungnahme in `Anlagen.lean`
  stimmen.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | `bestattungsortZulaessig`: neue Eingabe `naturbestattungsanlage`; eine Leiche ist dort `nein`, mit Beispiel. |
| 2, 3 | Docstrings von `niederschriftVollstaendig` und `entgeltZulaessig` berichtigt. |
| 4, 5 | § 20 Abs 1 und 9, § 21 Abs 1 und § 22 Abs 1 stehen unter ‚Nicht modelliert‘; Überschrift und Docstring berichtigt. |
| 6 | Antwort von `frage_ktn_familie` nennt Personenkreis und Bewilligung. |
| 7 | § 23 wird erst ab 2. 9. 1999 gerechnet; Zählweise als Lesart genannt. |
| 8 | `## Rechtsprechung` in den neuen Köpfen ergänzt. |
| 9 | Grund im Prüfblatt ergänzt. |
