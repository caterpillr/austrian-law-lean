# Semantische Prüfung: FLAG §§ 30f bis 30p, 31 bis 31h, 38a, 38b, 41 (26. 12. 2026)

Geprüft: `AustrianLawLean/FLAG/{Freifahrten,Lehrlingsfahrtenbeihilfe,Schulbuecher,Haerteausgleich,BeitragsAusnahmen}.lean`,
`Fragen/Freifahrten.lean`, die Änderungen an `Dienstgeberbeitrag.lean` und `Schulfahrtbeihilfe.lean`. Erst wurden Gesetzestexte,
Fragen und Signaturen gelesen, dann der Unterschied. Kein `lake build`. Klassen: 1 falsches Ergebnis, 2 irreführend oder zu weit,
3 Kleinigkeit.

Beträge, Stufen und Grenzrichtungen (29,60 €, 24/36 €, 19 bis 58 €, 1 460/1 095 €, 3 %/100 €, 15 %, 10/3/4/50, 60 %,
Stichtage 1. 9. 2026 und 1. 1. 2026) stimmen mit dem Text überein. Die Antworten in `Fragen/` decken sich mit der eigenen Lösung.

## Klasse 1

### 1. `Schulbuecher.anspruch`: Schulen nach § 31 Abs 4 brauchen im Modell das Öffentlichkeitsrecht
Wortlaut Abs 4: „Als Schulen im Sinne des Abs. 1 gelten auch Schulen, die gemäß § 12 des Schulpflichtgesetzes als zur Erfüllung
der Schulpflicht geeignet anerkannt wurden, sowie Privatschulen, denen die Führung einer gesetzlich geregelten Schulartbezeichnung
bewilligt wurde“. `anspruch` rechnet `schule && oeffentlich && ordentlich` für jede Schulart. Für eine anerkannte Schule ohne
Öffentlichkeitsrecht ist das Ergebnis `some false`: `anspruch ⟨2026,9,1⟩ true false true true false`. Ob Abs 4 auch das Erfordernis
des Öffentlichkeitsrechts ersetzt, sagt der Wortlaut nicht ausdrücklich; liest man es als weiter nötig, hat Abs 4 wenig eigenen
Inhalt. `anerkanntNachAbs4` ist zudem nicht mit `anspruch` verbunden (dort nur `schule : Bool`).
Vorschlag: `anspruch` die `Schulart` übergeben; bei `anerkanntNachAbs4` ohne Öffentlichkeitsrecht `none` (offene Lesart, im Kopf
genannt).

## Klasse 2

### 2. `Freifahrten.wohnungImInland`: die zitierte Entscheidung nimmt die heutige Zeit ausdrücklich aus
`.familienwohnung => .ja` „auch bei einer Zweitunterkunft (VwGH 2003/15/0134)“. Der Rechtssatz X02 sagt, das Argument aus
82/14/0050 (keine Freifahrt neben der Heimfahrtbeihilfe) greife nicht mehr, aber »hinsichtlich der Zeiträume, bevor der
Gesetzgeber mit BGBl I 158/2002 ab 1. September 2002 neuerlich eine "Heimfahrtbeihilfe" nach § 30c Abs 4 FLAG eingeführt hat«.
2004/15/0008 X02 sagt dasselbe für Lehrlinge (§ 30n Abs 2). Heute gibt es beide Beihilfen. Der Kopfsatz „nach 2003/15/0134 ist
das Argument ... mit deren Entfall weggefallen“ verschweigt die Wiedereinführung.
Vorschlag: Eingabe „Zweitunterkunft am Schul- bzw. Ausbildungsort“; Familienwohnung mit Zweitunterkunft `.offen` (oder `.ja` als
genannte Lesart mit Gegenlesart); Kopf und Doc-Kommentar um die Einschränkung ergänzen.

### 3. `Lehrlingsfahrtenbeihilfe.verbundCent`: Höchstbetrag als Betrag, unstimmige Eingaben
§ 30o Abs 4 Satz 1: „steht eine Fahrtenbeihilfe nach § 30n für insgesamt höchstens 11 Monate pro Kalenderjahr und höchstens bis zu
jenem, um den pauschalen Eigenanteil ... reduzierten Betrag zu“. Bei `.ja` liefert die Funktion diesen Höchstbetrag als
Anspruch. Beispiel: Pass 500 €, Weg 12 km: Modell 470,40 €; liest man Satz 1 als § 30n-Betrag mit Deckel, sind es 11 × 36 € =
396 €. Satz 2 spricht für die Modelllesart, sie ist aber nicht als Lesart genannt. Außerdem prüft `.ja` die Monate nicht:
`verbundCent 2027 50000 1 false .ja = some 47040` (voller Jahresbetrag für einen Monat, auch für 0 Monate).
Vorschlag: Lesart unter `## Lesarten` nennen (oder `none`); `.ja` nur bei `monate = 11`, sonst `none`.

### 4. `restwegCent`, `heimfahrtCent`: welche Strecke die Stufe bestimmt, ist offen
Satz 2 und 4: „um die zustehende monatliche Pauschalabgeltung nach § 30n Abs. 1“ bzw. „Abs. 2 aufgestockt“. Das Modell nimmt die
Stufe nach der Länge des Restwegs. „zustehend“ kann auch die ganze Strecke meinen (Zweitunterkunft 350 km, Rest 15 km: 19 € gegen
50 €; Weg 12 km, Rest 3 km: 24 € gegen 36 €). Der Befund `heimfahrt_sprung` („mindestens 19 €“) hängt daran.
Vorschlag: als Lesart nennen, mit Gegenlesart.

### 5. `Haerteausgleich.empfaengerKreis`: offene Lesart fest verdrahtet
`.drittstaat _ _ => true`, also auch Flüchtlinge ohne Aussicht auf dauerhaften Verbleib. Abs 3 nennt „Flüchtlinge ..., die
voraussichtlich dauerhaft im Bundesgebiet bleiben werden“ eigens; man kann das als Sonderregel lesen, die allen anderen
Flüchtlingen den Zugang nimmt. Die Lesart ist genannt, aber nach AGENTS.md (offene Lesarten) wäre der Ausgang dreiwertig.
Vorschlag: `.drittstaat true false` als `.offen`.

### 6. `kein_anspruch_nach_abs4` beweist nichts über das Modell
Der Satz zählt alle Konstruktoren von `Ergebnis` auf und gilt für jede denkbare Definition von `pruefenHeute`. Er steht als
Schlüsselsatz im Befund „Nie ein Anspruch“ und in der Modultabelle. Vorschlag: z. B. „alle Voraussetzungen `.ja` ergibt
`gewaehrungMoeglich`“ beweisen und den Befund mit dem Ergebnistyp begründen.

### 7. `covidCent`: „gibt auch dann keinen Anspruch“
Derselbe Abs 9 sagt „Anspruchsberechtigt sind Eltern mit Hauptwohnsitz in Österreich, wenn ...“ und „Als Zuwendung werden
gewährt“. Der Doc-Kommentar stützt sich nur auf „sollen ... erhalten können“ und erklärt damit `none`.
Vorschlag: den Widerspruch im Wortlaut (auch zu Abs 4) nennen, statt ihn zu entscheiden.

## Klasse 3

- `Schulbuecher.regelschule_ohne_umfang` und `Haerteausgleich.fluechtling_als_drittstaat` sind `rfl`-Sätze, stehen aber als
  Schlüsselsätze in Modultabelle und Befunden; im Doc-Kommentar nicht als Entfaltung ausgewiesen.
- `BeitragsAusnahmen.grundlageRoh_append` handelt nicht von `grundlageRoh` (nur Summe über `++`).
- `beitragCent ... .offen = none` auch dann, wenn die Grundlage 0 ist und der Beitrag in jedem Fall 0 wäre.
- `@key 10008220/p30f/abs3` und `p30j/abs1` an `eigenanteilCent` decken ganze Absätze; modelliert ist nur der Betrag (nicht
  die Voraussetzung „kein geeignetes öffentliches Verkehrsmittel“, nicht der Deckel in lit b, nicht lit a des § 30j Abs 1).
- § 30j Abs 1 lit b „für jedes Lehrjahr“, in Kraft „ab dem Schuljahr 2026/27“: für ein vor dem 1. 9. 2026 begonnenes Lehrjahr
  ist offen, ob 19,60 € oder 29,60 € gelten; `eigenanteilCent` sagt 29,60 €.
- `antragsfrist`: kein Beispiel, in dem die Verschiebung wirkt (Jahr 2027: 31. 12. 2028 ist ein Sonntag).
- `Lehrlingsfahrtenbeihilfe`, Abschnitt Rechtsprechung, und Prüfblatt nennen §§ 30n und 30o nicht. Wiederholte Abfrage:
  § 30o 0 Treffer; § 30n 1 Treffer (2004/15/0008 X02, einschlägig für Fund 2).
- `Haerteausgleich.abFassung` 1. 4. 2021 steht nicht im Abschnitt „Geltungsbeginn“ (dort kein Beleg für das Datum).
- `Fragen.frage_eigenanteil`: Die Antwort beginnt mit „Ja“ auf eine Was-Frage.
- `tools/stellen.py`: § 38a Abs 2 Satz 2 ohne Tag (im Kopf nur in Prosa). Die Fassungen der neuen Module stehen noch nicht in
  `stand/`; erst nach `integrieren.py --eintraege` werden alle Stellen geprüft. § 31c steht in der Fassungszeile von
  `Schulbuecher`, hat aber keinen Tag und dürfte dann als Fehler erscheinen.

## Prüfblatt, Stichproben

§§ 30i, 31c, 38c nachgelesen: „no effect“ trifft zu (Unpfändbarkeit und Gebühren; Ausgabe, Aufzeichnungen und Zuständigkeit;
Richtlinien). § 31c Abs 1 Satz 2 und Abs 4 sind Pflicht der Schulerhalter und Verfahren, keine Voraussetzung des Anspruchs.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 (`Schulbuecher.anspruch`, § 31 Abs 4) | Die Funktion nimmt Schulart und Umfang; eine Schule nach Abs 4 ohne Öffentlichkeitsrecht ergibt `none`, Beispiel. |
| 2 (`Freifahrten.wohnungImInland`, VwGH 2003/15/0134) | Neuer Fall „Familienwohnung bei Zweitunterkunft“, `offen`; die zeitliche Grenze der Entscheidungen steht im Kopf. |
| 3 (`verbundCent`) | Nimmt den Monatsbetrag nach § 30n; Höchstbetrag begrenzt ihn; weicht das Zwölftel nach oben ab, `none`. |
| 4 (`restwegCent`, `heimfahrtCent`) | Als Lesart mit Gegenlesart und Beispiel im Kopf genannt. |
| 5 (`empfaengerKreis`) | Gibt eine `Wertung`; Flüchtling aus Drittstaat ohne Dauerbleibeaussicht `offen`. |
| 6 (`kein_anspruch_nach_abs4`) | Satz gestrichen. |
| 7 (`covidCent`) | Docstring berichtigt. |
| Klasse 3 | Entfaltungssätze ausgewiesen und aus der Modultabelle genommen; `anteile_append` umbenannt; `beitragCent` gibt bei Grundlage 0 auch bei offener Wertung 0; `@key` zu § 30f Abs 3 und § 30j Abs 1 enger, Rest mit Grund; `eigenanteilLehrjahrCent` (`none` für vorher begonnene Lehrjahre); Verschiebungsbeispiel zur Antragsfrist; Rechtsprechung zu §§ 30n, 30o; Geltungsbeginn § 38a; Frage umformuliert; § 38a Abs 2 Satz 2 und § 31c zugeordnet. |
