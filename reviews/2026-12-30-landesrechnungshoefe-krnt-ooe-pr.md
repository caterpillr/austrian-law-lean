# Review: Landesrechnungshöfe Kärnten (K-LRHG) und Oberösterreich (Oö. LRHG 2013)

Geprüft: `AustrianLawLean/KrntLRH/Pruefung.lean`, `AustrianLawLean/OoeLRH/Pruefung.lean`, `AustrianLawLean/Fragen/LandesRechnungshoefe.lean`
gegen den ganzen Text beider Gesetze (RIS, Fassung 31. 12. 2026). Erst Nachrechnung ohne Modell, dann Vergleich. Die Funde beruhen auf
Lesen von Text und Code; Lean wurde nicht ausgeführt. Keine Rechtsauskunft.

## Ergebnis

Die Hauptantworten der Fragen (65er-Grenze, 27. April 2026, 2 Promille, 2. bis 5. Mai 2026, 14. bis 16. Juli 2026, 31. März 2032) stimmen
mit der Nachrechnung überein, mit den Vorbehalten in 2.1 und 3.3.

## Klasse 1: falsches Ergebnis

### 1.1 Schwelle des § 10 Abs 3 K-LRHG schon für Beschlüsse ab 1. 1. 2018

`ausserordentlicheBedeutung`, `fassungStichtagGrossvorhaben` (KrntLRH, Z. 96 und 141). § 21 Abs 10 knüpft an das **Finanzjahr** an: „erstmals
… bei der Erstellung des Landesvoranschlages für das Finanzjahr 2019“. Das Modell prüft stattdessen das Beschlussdatum `≥ 2018-01-01`.
Gegenbeispiel: ein 2018 beschlossener Voranschlag oder Nachtrag für das Finanzjahr 2018, etwa `⟨2018, 1, 15⟩`, gibt `.ja`, obwohl die
Fassung des § 10 erst seit 21. 2. 2018 gilt und die Schwelle erst für 2019 anzuwenden ist. Ob die alte Schwelle anders war, ist hier nicht
geprüft. Vorschlag: Eingabe `finanzjahr : Nat`, `offen` unter 2019.

## Klasse 2: irreführend oder nicht belegt

### 2.1 „Noch im Amt“, obwohl nur der Altersgrund geprüft ist

`amtNachAlterBeendet`, `direktorAmtNachAlterBeendet`, `frage_krnt_altersende`, `frage_ooe_direktor`. § 3 Abs 6 K-LRHG und § 11 Abs 4 Oö.
kennen daneben Verzicht, Wegfall der Voraussetzungen, Abberufung, VfGH-Erkenntnis und den Ablauf der Periode. Das `.nein` heißt nur „nicht
wegen des Alters“. Die Antwort „am 31. Dezember 2026 ist er noch im Amt“ und der Docstring „noch im Amt“ sagen mehr. Ebenso
`frage_ooe_direktor`: „Ja … läuft noch“ gilt nur, wenn die Funktion nicht vorher endet; ohne Geburtsdatum kann das Alter sie beenden.
Auch der Befundtitel „Die Amtszeit endet mit dem Alter, nicht mit der Periode“ ist zu weit: Es kommt darauf an, was früher eintritt.

### 2.2 Feste Tage werden doch verschoben

`rechnungsabschlussRechtzeitig` (KrntLRH, Z. 177), `taetigkeitsberichtRechtzeitig` (OoeLRH, Z. 132). Kopf und Docstrings sagen: fester Tag,
keine Verschiebung, „`nein`: danach“. Der Code ruft `Fristende.rechtzeitigMitOderOhneVerschiebung` auf. Gegenbeispiele: 1. 4. 2023
(Samstag), Zurverfügungstellung am 3. 4. 2023: `.offen` statt `nein`; 15. 4. 2023 (Samstag), Zuleitung am 17. 4. 2023: `.offen`. Entweder
Text oder Code ändern (die vorsichtige Antwort des Codes ist vertretbar).

### 2.3 Frühjahr 2020: sicheres `nein` gegen die eigene Vorsichtsregel

Die beiden Funktionen aus 2.2 rufen `fruehjahr2020Beruehrt` nicht auf, ebenso `wiederbestellungBeschlussRechtzeitig`. Der Kärntner Kopf sagt,
die Funktionen antworten bei Berührung `offen`. Gegenbeispiele: `rechnungsabschlussRechtzeitig 2020 ⟨2020,4,2⟩` und
`taetigkeitsberichtRechtzeitig 2020 ⟨2020,4,20⟩` geben `.nein`.

### 2.4 Docstrings widersprechen den bewiesenen Sätzen

* `beispiel_ooe_wiederbestellung` (OoeLRH, Z. 220): „Am 1. Februar 2031 `ja`“; bewiesen ist `.offen` (der 1. 2. 2031 ist ein Samstag).
  Auch der Docstring der Funktion („an oder vor diesem Tag“, sonst `nein`) und der Abschnitt „Verschiebung“ im Kopf erwähnen das
  Offen-Fenster der Rückwärtsfrist nicht.
* `beispiel_ooe_initiativ` (Z. 176): „Zwei Querschnittsprüfungen unter den vier zählen zusammen als eine: drei, `ja`“; bewiesen ist
  `initiativpruefungenNichtEntgegen … 4 2 = .offen`.
* Befund (Z. 48): „mehrere Querschnittsprüfungen zählen zusammen als eine (Lesart: alle zusammen)“; die Funktion entscheidet diese Lesart
  gerade nicht. Nach dem Wortlaut liegt näher, dass **jede** Querschnittsprüfung als eine zählt (statt je verglichener Gemeinde).

### 2.5 `offen`, obwohl beide Lesarten „nein“ sagen

`initiativpruefungenNichtEntgegen`: Bei `anzahl = 10, querschnitte = 1` (oder 5 und 1) zählen beide Lesarten mehr als drei. Die Funktion gibt
`.offen`. `nein` gehört dorthin, wo `anzahl - querschnitte + min querschnitte 1 > 3`.

### 2.6 § 19 K-LRHG: die Voraussetzung der Berichtspflicht fehlt

`berichtRegierungRechtzeitig` (KrntLRH, Z. 183). Die Pflicht besteht nur, wenn der Bericht „Beanstandungen oder Vorschläge für die
Beseitigung von Mängeln, die die Landesregierung zu vertreten hat“, enthält. Das ist weder Eingabe noch unter „Nicht modelliert“ genannt;
ohne solche Beanstandungen ist das `.nein` falsch.

### 2.7 § 18 Satz 1 K-LRHG fehlt ohne Hinweis

Der Landesrechnungshof hat zum Rechnungsabschluss „innerhalb einer angemessenen, sechs Wochen nicht übersteigenden Frist“ zu berichten.
Das ist eine harte Höchstfrist, weder gerechnet noch unter „Nicht modelliert“ genannt. Die „Zählweise“ erwähnt sogar „sechs Wochen“, und die
Modultabelle führt § 18.

### 2.8 Angabe zur Rechtsprechung trifft nicht zu

Beide Köpfe (KrntLRH Z. 45, OoeLRH Z. 38) sagen, die Suche nach „Landesrechnungshof“ in den Rechtssätzen von Vfgh, Vwgh und Lvwg habe keinen
Treffer ergeben. Eine Abfrage beim Vfgh (Suchworte, Rechtssätze) ergibt zwei: G221/2022 (6. 12. 2022) und KR1/2021 (14. 12. 2022), beide zur
Steiermark (Prüfzuständigkeit kraft Vertrags bei Wohnbauträgern). An den gerechneten Stellen ändern sie nach den gezeigten Rechtssätzen
nichts; für die nicht gerechneten Zuständigkeiten (§ 8 Abs 3 K-LRHG, § 2 Abs 1 Z 6 Oö.) können sie von Bedeutung sein.

## Klasse 3: kleinere Punkte

1. Beide Köpfe: Der Satz „Die Zählweisen und die Verschiebung sind Lesarten …“ steht doppelt.
2. KrntLRH Z. 15: Die Einwohnergrenze sei „ohne Datum“, zugleich nennt der Kopf für § 13 den 1. 4. 2018 und rechnet § 11 damit.
   `ausloeserGemeinde` antwortet ohne Datum auch für Zeiten davor sicher. Der Docstring von `Ausloeser` nennt nur den Beschluss des Landtages,
   nicht das Ersuchen der Landesregierung.
3. `frage_ooe_klub`: § 4 Abs 8 gilt nur für Verlangen nach Abs 3 Z 5 (Klub unter einem Viertel der Abgeordneten). Die Frage sagt das nicht.
4. `frage_ooe_stellungnahme`: Auf „Bis wann …?“ beginnt die Antwort mit „Ja,“.
5. KrntLRH Z. 75: „(zweimal im Jahr; Lesart der Sitzung)“ ist unverständlich.
6. `antragZahlNichtEntgegen`: Die weitere Voraussetzung des § 4 Abs 5 Satz 3 Oö. (auffällige Entwicklung bei Schulden oder Haftungen) steht
   nicht unter „Nicht modelliert“.
7. `wiederbestellungBeschlussRechtzeitig`: Was `ablauf` ist (letzter Tag der Periode oder Tag danach), ist nicht gesagt; die Grenze verschiebt
   sich damit um einen Tag.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 (Finanzjahr statt Beschlussdatum) | `ausserordentlicheBedeutung` nimmt das Finanzjahr; vor 2019 `offen`, mit Beispiel. |
| 2.1 (Altersende) | Docstrings, Befund und Frage sagen, dass nur die Altersgrenze geprüft ist. |
| 2.2 (feste Tage) | Prosa an den Code angeglichen: beide Enden, dazwischen `offen`; Beispiel zum Wochenende. |
| 2.3 (Frühjahr 2020) | `rechnungsabschlussRechtzeitig`, `taetigkeitsberichtRechtzeitig`, `wiederbestellungBeschlussRechtzeitig` antworten für 2020 `offen`. |
| 2.4 (Docstrings gegen Sätze) | berichtigt. |
| 2.5 (Querschnitte) | `nein`, wenn jede Lesart über drei kommt; Beispiel. |
| 2.6 (§ 19 Voraussetzung) | Eingabe `beanstandungen`. |
| 2.7 (§ 18 Satz 1) | unter „Nicht modelliert“. |
| 2.8 (Rechtsprechung) | Abfrage wiederholt (zwei Treffer KR1/2021, G221/2022), Köpfe berichtigt. |
| Klasse 3 | doppelter Satz, unklare Wendungen, Fragen, fehlende Beispiele, Eingang vor Bekanntgabe, Antritt vor Stichtag berichtigt. |

Eine zweite Prüfung der Aussagen in Lean fand dieselben Punkte; ihre Funde sind mit den obigen erledigt.
