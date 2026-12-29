# Semantische Prüfung: Stmk. KBBG 2019 (Aufnahme, Aufsicht, Errichtung, Tageseltern), 28. 12. 2026

## Gegenstand

- `AustrianLawLean/StmkKBBG/Aufnahme.lean` (§§ 27a, 28, 33, 40)
- `AustrianLawLean/StmkKBBG/Aufsicht.lean` (§ 23)
- `AustrianLawLean/StmkKBBG/Errichtung.lean` (§§ 42 bis 44, 59, 60, 62)
- `AustrianLawLean/StmkKBBG/Tageseltern.lean` (§§ 50 bis 52)
- `AustrianLawLean/Fragen/KinderbetreuungSteiermark.lean`

## Vorgehen

1. Zuerst nur Gesetzestext und Signaturen samt Fragen ohne Antworten gelesen, eigene Antworten und Grenztage festgehalten. Bei allen neun
   Fragen stimmen die Antworten der Datei mit den eigenen überein (bei der Vorrangfrage vorbehaltlich Befund 3, bei der Vormerkung
   nach der Zählung ‚Tage ohne Betreuung‘).
2. Danach die Module verglichen und die Gegenbeispiele zu den Befunden 1, 2, 9, 10, 11 und 13 mit `#eval` nachgerechnet. Die übrigen
   Befunde sind am Quelltext geprüft.
3. Geltungsbeginn gegen §§ 69 und 69a gelesen.
4. Aus den als ‚ohne Wirkung‘ eingestuften Bestimmungen nachgelesen: § 32 (Einschreibung) und §§ 45, 46 (Auflassung, Stilllegung):
   Einstufung bestätigt. § 68a: Der Text liegt nicht bei den abgerufenen Gesetzestexten, die Einstufung ist damit nicht belegt
   (dasselbe gilt für § 68b).
5. Rechtsprechungsabfrage ‚StKBBG‘ (LVwG) wiederholt: 2 Treffer, beide LVwG 41.25-5860/2022 zu § 37. Die Angabe in den Modulköpfen
   stimmt für diese Abfrage.

## Befunde

Klasse 1: falsches Ergebnis. Klasse 2: irreführend oder fehlende Voraussetzung. Klasse 3: Lesart nicht ausgewiesen. Klasse 4: Prosa.

### 1. Klasse 1: Kind unter drei, das eingeschrieben, aber abwesend ist

`Tageseltern.lean`, `Belegung.unterDrei`, `inTabelle`, `abs4Eingehalten`.

§ 51 Abs 2: „eingeschriebene Kinder zu den vertraglich vereinbarten Zeiten jedenfalls auch dann mitzurechnen sind, wenn sie nicht
anwesend sind“. § 51 Abs 4 dagegen zählt die „anwesenden Kinder unter drei Jahren“ und stellt auf „mehr als vier gleichzeitig
anwesenden Kindern“ ab.

Das Feld `unterDrei` ist als „anwesende Kinder unter drei“ beschrieben, wählt aber auch die Tabellenzeile des Abs 2 und 3. Abs 4 prüft
umgekehrt die Gesamtzahl mit den eingeschriebenen Kindern (`tageskinder + eigene`).

Gegenbeispiele: Vier Tageskinder, davon eines unter drei und zur vereinbarten Zeit abwesend, zwei eigene Kinder über drei. Nach der
Feldbeschreibung `⟨4, 2, 0, 0, false⟩`, Modell `ja`; das Gesetz erlaubt wegen der Zeile ‚1 Kind < 3‘ nur vier insgesamt. Umgekehrt:
`⟨5, 0, 4, 0, false⟩` (Schuljahr, begründet) gibt `nein`, auch wenn nur vier Kinder anwesend sind und Abs 4 dann nicht greift.
Abhilfe: eingeschriebene und anwesende Zahlen als getrennte Felder.

### 2. Klasse 1: Vorrang gegenüber schulpflichtigen Kindern

`Aufnahme.lean`, `reihung`, Satz `stmk_vorrang`.

§ 28 Abs 2: „Von jenen Kindern, die demnach für die Aufnahme in Betracht kommen, müssen die altersmäßig dem Schuleintritt am nächsten
stehenden, nicht schulpflichtigen Kinder vorrangig einen Betreuungsplatz erhalten.“

Der Vorrang gilt unter allen in Betracht kommenden Kindern, also auch gegenüber schulpflichtigen (etwa in einem Kinderhaus oder einer
Alterserweiterten Gruppe). `reihung ⟨true, false, 48⟩ ⟨true, true, 90⟩` gibt `nichtGeregelt` (‚Der Text ordnet keine Reihung an‘),
richtig wäre `ersteVor`. Der Satz und sein Docstring schreiben das falsche Ergebnis fest.

### 3. Klasse 2: Vorzug eigener Arbeitskräfte fehlt

`Aufnahme.lean`, `reihung`, `Anmeldung`, Frage `frage_vorrang`.

§ 28 Abs 2: Bei Einrichtungen, die vorwiegend für die Kinder der eigenen Arbeitskräfte errichtet sind, „kann die Erhalterin/der Erhalter
diese Kinder bevorzugt berücksichtigen“.

Weder Eingabe noch Annahme noch ‚Nicht modelliert‘. In einem Betriebskindergarten sagt das Modell, das externe fünfjährige Kind müsse
dem vierjährigen Kind einer Arbeitskraft vorgehen.

### 4. Klasse 2: Alter in Monaten

`Aufnahme.lean`, `Anmeldung.alterMonate`.

„altersmäßig dem Schuleintritt am nächsten“ unterscheidet nach dem Alter, nicht nach vollen Monaten. Zwei Kinder, die wenige Tage
auseinander geboren sind, haben dieselbe Monatszahl; das Modell antwortet `nichtGeregelt`, obwohl das ältere vorgeht. Eingabe in
Tagen oder Geburtsdatum.

### 5. Klasse 2: Geltungsbeginn zu pauschal

`Errichtung.lean` und `Tageseltern.lean`, Abschnitt ‚Geltungsbeginn‘; `bewilligungZuErteilen`, `ersatzraum`, `raeumeEingehalten`,
`kleingruppenraeume`, `inEinrichtung`.

§ 69a Abs 11 nennt nur einzelne Teile. Die Köpfe behaupten den 14. 9. 2026 für ganze Paragraphen:

| Stelle | Wirklicher Stand nach §§ 69, 69a | Modell vor dem 14. 9. 2026 |
|---|---|---|
| § 52 Abs 5 und 9 | von LGBl 83/2026 nicht geändert (nur Abs 3 zweiter Satz außer Kraft); gilt seit 1. 9. 2020 | `none` |
| § 43 Abs 9 | nicht in Abs 11 genannt (nur Abs 1, 5, 6, 11) | `none` |
| § 42 Abs 1 lit a | nicht in Abs 11 genannt (nur lit b bis g) | `none` |
| § 42 Abs 2 lit a | seit 11. 9. 2023 (Abs 4) | `none` |
| § 50 Abs 3 Satz 1, 2 und 4 | zuletzt 11. 9. 2023 (Abs 4); 83/2026 nur dritter Satz | `none` |

Es entsteht kein falsches Ja oder Nein, aber die Aussage in den Köpfen stimmt nicht. Beispiel: `bewilligungZuErteilen ⟨2026, 9, 1⟩ …`
ist beantwortbar.

### 6. Klasse 3: Meldung als Bedingung der Ersatzräume

`Errichtung.lean`, `ersatzraum`.

§ 43 Abs 9: Die Fortführung ist „längstens jedoch für vier Wochen, möglich und muss der Landesregierung gemeldet werden“. Eine
Rechtsfolge der unterlassenen Meldung nennt der Text nicht. `gemeldet = false` ergibt trotzdem `some false`. Bei § 60 behandelt
dasselbe Modul die Anzeige als ‚Pflicht ohne genannte Folge‘. Entweder als Lesart ausweisen oder die Meldepflicht getrennt führen.

### 7. Klasse 3: 30 Quadratmeter bei Tageseltern ohne Abweichung

`Tageseltern.lean`, `bewilligungZuErteilen`.

§ 42 Abs 6: „In begründeten Fällen ist ein Abgehen von den vorgegebenen Flächen möglich“. Ob das auch für die Flächen des Abs 4 gilt,
auf den § 52 Abs 3 verweist, ist offen. Das Modell sagt bei 29 m² fest `nein`, ohne die Lesart zu nennen (bei `raeumeEingehalten` ist
der Vorbehalt ausgewiesen).

### 8. Klasse 2: Haushaltsangehörige bei der Strafregisterbescheinigung

`Tageseltern.lean`, `Antrag.strafregister`, `Antrag.verlaesslich`.

§ 52 Abs 5 lit b verlangt die Eignung samt Bescheinigung bei der Bewerberin „und den mit ihr/ihm im gemeinsamen Haushalt lebenden
Personen“. Bei `gesund` ist der Haushalt genannt, bei Bescheinigung und Verlässlichkeit nicht. Eine vier Monate alte Bescheinigung
eines Haushaltsmitglieds bleibt unsichtbar. Mindestens im Feld-Docstring festlegen: ältester Ausstellungstag aller Personen.

### 9. Klasse 2: Bewilligung nach § 51 Abs 5

`Tageseltern.lean`, `belegungZulaessig`, Abschnitt ‚Nicht modelliert‘.

Der Kopf sagt: „die Funktion antwortet dann `offen`, wenn ein Bescheid behauptet wird“. Das tut sie nicht: `bescheid = some n` schränkt
nur ein. `belegungZulaessig … .regel .offen (some 5) ⟨5, 0, 0, 0, false⟩` gibt `nein`. Eine bewilligte geringfügige Überschreitung
(§ 51 Abs 5 Satz 1) lässt sich gar nicht eingeben und wird als unzulässig beantwortet. Dazu kommt: Abs 5 Satz 2 erlaubt eine
Einschränkung der „Kinderhöchstzahlen“, das Modell kennt sie nur für die Tageskinder.

### 10. Klasse 3: Therapieräume ‚statt‘ Kleingruppenräume

`Errichtung.lean`, `kleingruppenraeume`.

§ 42 Abs 2 lit a: „für je drei Gruppen ein Kleingruppenraum, der auch als Therapieraum genutzt werden kann, … ; in Heilpädagogischen
Kindergärten und Heilpädagogischen Horten je mindestens zwei Therapieräume“. ‚Mindestens zwei‘ kann eine Untergrenze neben der
Grundregel sein. `kleingruppenraeume … true 9 2` gibt `ja`; nach der anderen Lesart braucht es drei. Die Lesart steht nur als
Behauptung im Docstring.

### 11. Klasse 3: Ende der zwei Jahre

`Errichtung.lean`, `Erloeschen.ruhtSeit`, `erloschen`, Frage `frage_erloschen`.

§ 44 Abs 2 lit a: „nach Ablauf von zwei Jahren“. `beginn` heißt ‚seit diesem Tag stillgelegt‘. Ist das der erste volle Tag ohne
Betrieb (1. 3. 2025), sind die zwei Jahre mit dem 28. 2. 2027 abgelaufen, das Modell sagt am 1. 3. 2027 noch `false`. Ist es der Tag
des Ereignisses, stimmt das Modell. Die Zählung steht nicht unter ‚Lesarten‘ und hat keine Gegenlesart.

### 12. Klasse 3: Organe bei Körperschaften und Kirchen

`Errichtung.lean`, `Erhalter.juristisch`.

§ 59 Abs 1 lit b reiht Körperschaften öffentlichen Rechtes, Kirchen und „jeder sonstigen juristischen Person, deren vertretungsbefugte
Organe die Voraussetzung nach lit. a erbringen“. Ob der Relativsatz alle drei Gruppen oder nur die letzte trifft, ist nicht
eindeutig. Das Modell verlangt die Organvoraussetzung von allen, ohne die Lesart zu nennen.

### 13. Klasse 2: Widersprüchliche Eingaben werden beantwortet

| Deklaration | Eingabe | Ergebnis |
|---|---|---|
| `aufsichtReicht` | 0 Personen, aber `musterSpaziergang .ja` mit 2 Personen aus dem Personal | `reicht` |
| `freispielflaeche` | 2 Gruppen, 50 Kinder ‚ab der vierten‘, 500 m² | `voll` |
| `privatBerechtigt` | Bescheinigung vom 1. 6. 2027 am 1. 3. 2027 | `true` |
| `betriebstageseltern` | 4 Tageskinder, davon 5 Betriebskinder | `ja` |
| `belegungZulaessig` | Phase `.schuljahr` mit `ferienOhneNeuaufnahme` | vier unter Dreijährige zulässig |

### 14. Klasse 3: „nach Maßgabe der örtlichen Gegebenheiten“

`Errichtung.lean`, `freispielflaeche`, `Freiflaeche.zuKlein`. § 42 Abs 3 Z 4 stellt die 20 bzw. 10 Quadratmeter unter diesen
Vorbehalt. Der Kopf zitiert ihn, die Funktion behandelt die Größe als feste Grenze, ohne das als Annahme zu nennen.

### 15. Klasse 4: Kleinere Punkte

- `befristung` rechnet in ganzen Jahren; fünf Jahre und ein Monat lassen sich nicht eingeben.
- `gemeinderaum` mit `befreiungBis`: § 68c Abs 4 befreit nur von der Trennung der Räume; die übrigen Anforderungen des § 42 Abs 4
  lit b prüft die Funktion nicht und sagt das nur mittelbar.
- Die Köpfe sagen, für frühere Stichtage antworteten die Funktionen `none`; `reihung` und `zaehlt` haben keine solche Grenze.

## Ohne Befund

Aufsichtsschlüssel und Kindergartenausnahme (abgesehen von 13), § 23 Abs 4 und 6, Vormerkung samt drei Monaten, Teilbeträge des § 33,
§ 40 Abs 1 und 3, Mindestflächen des § 42 Abs 1, Befristung nach § 43 Abs 6, § 62 Abs 2, Höchstzahlen der Tabelle in § 51 und
7. Monat, Zahlen in § 50 Abs 2 lit c und Abs 4, Alter der Strafregisterbescheinigung (15. 4. ja, 16. 4. nein).

## Erledigung

| Befund | Was getan wurde |
|---|---|
| 1 | `Belegung` hat getrennte Felder für die eingeschriebenen (Tabelle) und die anwesenden Kinder (`anwesend`, `unterDreiAnwesend`, Abs 4); Gegenbeispiel in `stmk_tageseltern_zusatz`. |
| 2 | `reihung` reiht das nicht schulpflichtige Kind vor das schulpflichtige, als Lesart mit Gegenlesart ausgewiesen. |
| 3 | § 28 Abs 2 Satz 3 unter „Nicht modelliert“ und als Annahme in `reihung` und in der Frage. |
| 4 | `Anmeldung` führt den Geburtstag statt des Alters in Monaten. |
| 5 | Stichtage je Bestimmung nach § 69a berichtigt (Kinderkrippe, Kleingruppenräume, Ersatzräume, § 50 Abs 3, § 52). |
| 6 | `ersatzraum`: ohne Meldung `offen` statt `nein`. |
| 7 | Eingabe `abgehen` (§ 42 Abs 6) in `Antrag`, als Lesart genannt. |
| 8 | `strafregister` ist die älteste Bescheinigung aller Personen im Haushalt, `verlaesslich` gilt für alle. |
| 9 | Eingabe `mehrBewilligt` (§ 51 Abs 5 Satz 1), Ergebnis dann `offen`; Kopf berichtigt. |
| 10 | Heilpädagogische Einrichtungen: zwischen beiden Lesarten `offen`. |
| 11, 12, 14 | Lesarten in den Docstrings von `erloschen`, `Erhalter.juristisch`, `freispielflaeche` genannt. |
| 13 | Widersprüchliche Eingaben geben `none` (`aufsichtReicht`, `freispielflaeche`, `belegungZulaessig`, `betriebstageseltern`). Eine Bescheinigung mit späterem Datum wird nicht geprüft. |
| 15 | Ganze Jahre, übrige Raumanforderungen und fehlender Stichtag von `reihung` und `zaehlt` in Docstrings und Köpfen genannt. |

Zum Prüfblatt: §§ 68a und 68b wurden im RIS nachgelesen (LST40032735, LST40035009); beide ändern kein modelliertes Ergebnis.
