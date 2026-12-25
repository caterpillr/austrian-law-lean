# Review: NTG, übrige Tarife und Rahmenbestimmungen (§§ 3 bis 34)

Gegenstand: `NTG/Bemessung.lean`, `NTG/Sondertarife.lean`, `NTG/Zahlung.lean`, `NTG/Zeitgebuehr.lean`, `NTG/Zuschlaege.lean`,
`Fragen/NotariatstarifWeitere.lean`, die geänderte Kopfpassage in `NTG/Tarif.lean`. Reihenfolge: zuerst Normtexte (NTG,
BGBl. II Nr. 132/2023) und Signaturen, eigene Antworten und eigene Rechnung, dann das Modell.

## Eigene Antworten vor dem Blick auf das Modell

| Frage | Antwort |
| --- | --- |
| Beglaubigung 2024, Wert nicht bestimmbar | 3,60 Euro |
| Drei Unterschriften, 2 000 Euro | 6,90 voll, zwei halbe; 13,80 Euro, bei Rundung je Unterschrift 13,90 Euro |
| Ein-Personen-GmbH, nur Mindestinhalt, 2024 | 500 Euro |
| Testament, 90 Minuten, falls Zeitgebühr | 116,10 Euro |
| Samstag 26.12.2026, 10 Uhr, auf Verlangen | ja, um die Hälfte |
| Montag Punkt 18 Uhr | offen |
| Teilnehmer mit Einverständnis, ohne Auftrag | Wortlaut ja; Rechtsprechung zu prüfen (ergab: nein, Fund 1) |
| Zurückhalten wegen anderer Rechnung | nein (§ 13 Abs 2, Rechtssatz) |
| Pensionierung | anteiliger Anspruch |
| Darlehen und Kaufvertrag gleich teuer | nein |
| Empfangsbestätigung | keine Schreibgebühr |
| Behinderung | keine höhere tarifmäßige Gebühr; Barauslagen nach § 10 bleiben möglich |

Die Tarife der §§ 18 Abs 1 und 2, 19, 20, 20a, 22, 23, 24 und 25 wurden unabhängig aus Wortlaut und Anmerkungen in Python
nachgerechnet (alle Grenzbeträge je ein Cent darunter, genau und darüber, dazu 1 500 Zufallswerte) und mit den
Lean-Funktionen verglichen: keine Abweichung, sofern die letzte offene Stufe unter dem Deckel als umgrenzter Rahmen
gerechnet wird (Fund 7). Auch die Feldbeträge, Stufenbreiten, Grenzen und Deckel stimmen mit dem Text überein.

## Ergebnis

Drei Funde der Klasse 1, ein Fund der Klasse 2, sechs der Klasse 3, dazu Unschärfen und offene Gate-Punkte.

## Funde

### 1. Klasse 1: Ein Teilnehmer ohne Auftrag haftet nach der Rechtsprechung nicht

`NTG/Zahlung.lean` (`zahlungspflichtig`, `teilnehmer_haftet`, Kopf `## Rechtsprechung`),
`Fragen/NotariatstarifWeitere.lean` (`frage_teilnehmer`). Modell und Frage sagen: Wer mit dem Geschäft einverstanden war,
haftet „auch ohne eigenen Auftrag“, `teilnehmer_haftet` nennt dafür RS0111364. Der Rechtssatz sagt das Gegenteil: »Unter
dem Begriff "Teilnehmer" im Sinn des § 12 NTG werden alle jene Personen verstanden, die dem Notar ausdrücklich einen
Auftrag erteilt haben, und darüberhinaus jene, aus deren Verhalten im Sinn des § 863 ABGB abzuleiten ist, daß sie den
Notar unabhängig von einem durch einen anderen ausdrücklich erteilten Auftrag ihrerseits mit der Ausführung der in
Rechnung gestellten Tätigkeit beauftragt haben.« Die Entscheidung dazu (OGH 2 Ob 166/97v, Volltext in den
Entscheidungsgründen gelesen) hält eine Haftung unabhängig von einem ausdrücklichen oder schlüssigen Auftrag für eine
gleichheitswidrige Privilegierung und hat die Haftung eines Interessenten verneint. Die Kopfzeile „sind auch jene“ lässt
weg, dass die Aufzählung abschließend ist. RS0038203 (Fiktion eines Auftrags) und RS0070815 stehen daneben; die
Entscheidung von 1998 sieht sie nicht im Widerspruch, weil dort jeweils schlüssig beauftragt worden sei.

Vorschlag: Haftung nur bei ausdrücklichem oder schlüssigem Auftrag (Einverständnis allein genügt nicht), RS0038203
daneben anführen, Eintrag unter `## Spannungen` (Wortlaut gegen verfassungskonforme Auslegung), Frage und Satz umdrehen
(Antwort: nur wenn sein Verhalten als Auftrag zu verstehen ist).

### 2. Klasse 1: `freierTag` rechnet vor dem Jahr 2000 mit falschen Wochentagen

`NTG/Zuschlaege.lean` (`freierTag`, `zeitzuschlag`). `zeitzuschlag` gibt ab dem 1. Jänner 1974 eine sichere Antwort.
`Datum.toTag` schneidet Jahre vor 2000 ab (Docstring: sinnvoll ab 2000). Nachgerechnet:

* Mittwoch 9. April 1980, 10 Uhr, auf Verlangen: `zeitzuschlag` gibt `.ja` (Modell: Sonntag).
* Dienstag 13. Juni 1995 wird als Montag gerechnet; Samstage vor 2000 können `.nein` ergeben.

Auch `ARG.Feiertage` nennt „Datum ab 2000“ als Annahme. Vorschlag: vor dem 1. Jänner 2000 `.offen` (mit Grenzsätzen
31.12.1999 und 1.1.2000) und das im Kopf sagen.

### 3. Klasse 1: § 11 wird bei zwei Beträgen nicht angewandt

* `Zahlung.fahrtkosten` ohne Fahrtmöglichkeit: 10 Minuten ergeben `some 1935` (19,35 Euro). Nach § 16 Abs 1 gilt § 11
  sinngemäß für den Ersatzanspruch nach § 10 (Entfernungsgebühren); richtig sind 19,40 Euro.
* `Zuschlaege.unvollendet`: `unvollendet 17430 33 false false = 5751` (57,51 Euro statt 57,60), weil abgerundet wird;
  § 8 gibt einen Teil der Gebühr, § 11 rundet Gebührenbeträge auf.

Ebenso gibt `kombiniert 2370 2370` als ersten Wert 3555. Die Kopftexte von `Zahlung.lean` („§§ 15 bis 17 …
Ordnungs- und Verfahrensvorschriften ohne eigene Rechnung“) und das Prüfblatt übersehen, dass § 16 Abs 1 eine
Verweisnorm mit Rechtsfolge ist (§§ 8, 9, 11 bis 15 und 17 für den Ersatzanspruch). Vorschlag: `aufrunden10`
anwenden, § 16 Abs 1 nennen oder modellieren.

### 4. Klasse 2: § 23 Abs 2 ist als nicht modelliert getaggt, obwohl er modelliert ist

`NTG/Sondertarife.lean`, `## Nicht modelliert`: „@nicht-modelliert 10002267/p23/abs2: modelliert, siehe
`weitereVorlegung`“. Der Tag sagt das Gegenteil des Texts. Er aktiviert außerdem die Satzabdeckung für das Modul:
`tools/stellen.py` meldet Fehler für § 18 Abs 1, § 18 Abs 2 und § 23 Abs 1 („ohne Zuordnung“). Vorschlag: `@key` an die
Definitionen (`t18_2`, `t23`, `weitereVorlegung` usw.), § 18 Abs 1 auf `Tarif` verweisen.

### 5. Klasse 3: Rundung bei halben Unterschriften und Zwölfteln als sichere Zahl ausgegeben

`Sondertarife.beglaubigungMehrere`, `verwahrung`; `frage_drei_unterschriften`. Die Lesart „die Summe wird aufgerundet“
steht im Kopf, aber kein Satz zeigt den Unterschied zur Rundung je Betrag, und die Antwort nennt 13,80 Euro ohne
Annahme (je Unterschrift gerundet: 6,90 + 3,50 + 3,50 = 13,90 Euro). Bei der Verwahrung: `verwahrung 390 14 = 460`,
je Monat gerundet 470. Vorschlag: Annahme in der Antwort nennen, je ein Beispiel für beide Lesarten.

### 6. Klasse 3: `kombiniert` lässt die wörtlich nächste Lesart aus und hat kein Beispiel

`NTG/Zuschlaege.lean`. Die Grenze „das Doppelte“ steht in Abs 1; Abs 2 erhöht „die tarifmäßige Wert- oder Zeitgebühr
um die Hälfte“. Danach liegt die Lesart nahe: erhöhte Gebühr nach Abs 1 plus halbe Tarifgebühr, ohne Deckel. Die
beiden gelieferten Werte sind die gedeckelte Summe und der Zuschlag auf die erhöhte Gebühr. Kein Satz und kein Beispiel
verwendet `kombiniert`. Vorschlag: dritte Lesart ergänzen, Beispiel mit unterschiedlichen Werten.

### 7. Klasse 3: Gegenlesart an den Deckeln ohne Satz

`NTG/Sondertarife.lean`, Lesart zu § 17a. Für § 18 Abs 1 zeigt `Tarif.lesarten_deckelung` den Unterschied, für die neuen
Tarife nichts. Am Deckel (Modell gegen Gegenlesart, Euro): § 18 Abs 2 15 544,60 / 15 695,70; § 19 Abs 1 11 073,50 /
11 149,10; § 19 Abs 2 10 941,50 / 11 017,10; § 23 809,40 / 810,70; § 24 1 056,40 / 1 107,50; § 25 177,00 / 190,70.
Vorschlag: ein Satz je betroffenem Tarif oder wenigstens für §§ 24 und 25.

### 8. Klasse 3: Antwort zur Behinderung zu weit

`frage_behinderung`: „höhere Kosten? Nein.“ § 4a betrifft nur die tarifmäßige Gebühr; Barauslagen nach § 10 (etwa für
Ermittlungen) bleiben unberührt. Vorschlag: „Nein bei der Gebühr des Notars; Barauslagen regelt § 4a nicht.“

### 9. Klasse 3: Anlage der Verordnung nicht gelesen

`NTG/Sondertarife.lean`, `## Beträge und Geltung` und Lesart zu § 20 Abs 2 Z 7 und Z 8. Die Anlage (PDF) stellt die
Beträge fest und würde die Lesart zu den verrutschten Marken entscheiden. Vorschlag: lesen (BGBl-PDF im RIS) und die
Lesart durch die Fundstelle ersetzen.

### 10. Klasse 3: Modultabelle nennt den Börsenkurs

`NTG/Bemessung.lean`, Zeile `-- Modultabelle:`: „Börsenkurs“. § 5 Abs 9 erster Fall (Münzen, Währungen, notierte
Wertpapiere) hat keine Funktion und steht nicht unter `## Nicht modelliert`. Vorschlag: streichen und dort nennen, oder
modellieren.

## Klasse 4: Unschärfen

* `Zeitgebuehr.testament_dreifach`: „Ein Testament kostet für jede Dauer das Dreifache“. Gilt nur, wenn eine
  Zeitgebühr zu entrichten ist, und ohne § 3 Abs 2.
* `Zuschlaege.erhoehungZulaessig`: Docstring „Ohne Merkmal gilt genau die tarifmäßige Gebühr“, die Funktion gibt für
  jeden niedrigeren Betrag `.ja`.
* Unmögliche Eingaben werden nicht abgefangen: `Bemessung.Gruendung` mit `einPersonenErklaerung` ohne
  `gmbhBisVierNatuerliche` ergibt 500 Euro; `Zeitaufwand.mitFesterGebuehr` größer als die Summe klemmt auf 0;
  `zeitzuschlag` nimmt ungültige Daten an.
* `Sondertarife`, Kopf: „davor geben die Funktionen `none`“. `t22`, die `.betrag`-Funktionen, `feilbietungAbs1/2` und
  `durchfuehrung` haben keinen Stichtag; für § 22 gibt es keine datierte Funktion.
* `Sondertarife.durchfuehrung`: Der Docstring nennt nicht, dass § 21 nur Geschäfte nach §§ 18 Abs 2, 19 Abs 2 und
  20 Abs 2 erfasst (daneben § 20a Abs 3) und dass der Zuschlag von 9,10 Euro nur zu § 21 gehört.

## Rechtsprechung, nachgeprüft

Abfrage „NTG §12“ wiederholt (6 Rechtssätze) und Entscheidungstexte mit ‚Notariatstarifgesetz UND Teilnehmer‘
(3 Treffer; 2 Ob 166/97v gelesen, Ergebnis Fund 1). Die wörtlichen Zitate zu RS0070800, RS0070813 und RS0038401
stimmen mit den Rechtssätzen überein.

## Prüfblatt

Nachgelesen: § 1 (ohne Rechnung, trifft zu), § 35 (Rundung, trifft zu), §§ 15 bis 17 (trifft für § 16 Abs 1 nicht zu,
Fund 3).

## Gate

Die sechs neuen Module bauen mit `--wfail`. Noch offen: `tools/module_erzeugen.py --pruefen` schlägt fehl (Importe in
`AustrianLawLean.lean` und Zeilen in `site/module.md` fehlen), die Bestimmungen der neuen Module haben keine Einträge in
`stand/` (`tools/integrieren.py --eintraege`, danach Hashes), und `tools/stellen.py` meldet die Fehler aus Fund 4.
Nicht ausgeführt: voller Build, Axiomprüfung, Zitatabruf am RIS für die neuen Dateien.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| Klasse 1: § 12 Haftung des einverstandenen Teilnehmers | `zahlungspflichtig` und `vonPersonVerlangbar` geben ohne eigenen Auftrag `offen` (Wortlaut und RS0038203 gegen RS0111364); Abschnitt `## Spannungen`, `teilnehmer_ohne_auftrag_offen`, Frage mit Antwort „Offen“. |
| Klasse 1: Wochentage vor 2000 | `freierTagW` ist vor dem 1. 1. 2000 `offen`; ungültige Daten ebenso; Beispiele zum 9. 4. 1980 und 1. 1. 2000. |
| Klasse 1: § 11 und § 16 Abs 1 | Aufrundung in `fahrtkosten`, `entfernungWien`, `gesamtbetrag`, `unvollendet`, `kombiniert`; § 16 Abs 1 im Kopf genannt. |
| Klasse 2: Tag `@nicht-modelliert` § 23 Abs 2 | Zeile entfernt. |
| Klasse 3: Rundung bei Summen | Lesart im Kopf, Beispiel mit beiden Werten, Annahme in der Antwort der Frage. |
| Klasse 3: dritte Lesart § 3 | `kombiniert` nennt drei Lesarten, mit Beispiel. |
| Klasse 3: § 17a am Deckel | `Stufentarif.betragWeit` und Satz `lesarten_deckelung_24_25`. |
| Klasse 3: Frage zur Behinderung | Auf die Gebühr beschränkt, Barauslagen ausgenommen. |
| Klasse 3: Anlage der Verordnung nicht gelesen | Bleibt offen (PDF); die Lesart zu § 20 Abs 2 Z 7 und 8 steht als Lesart im Kopf. |
| Klasse 3: Börsenkurs | Aus der Modultabelle genommen, unter „Nicht modelliert“ genannt. |
| Klasse 4 | Docstrings ergänzt (§ 28 Vorbehalt, § 3 Abs 1, § 6 Abs 3, § 21, Stichtag); Abs 8a verlangt auch die GmbH-Angabe. |
