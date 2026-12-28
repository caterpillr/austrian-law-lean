# Review: SchBG §§ 1b, 9 Abs 1 und 11 Abs 1 (Schulbegriff, Semesterformen, Heimgründe)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Gelesen: zuerst nur der Gesetzestext (ganzes geltendes SchBG) und das Forstgesetz 1975 (§§ 117 bis 121 und die Inkrafttretensbestimmungen), mit eigenen Antworten auf die sieben Fragen ohne Lösungen; danach `SchBG/Schulbegriff.lean`, `SchBG/Heimgruende.lean`, `Fragen/Schulbegriff.lean`, das Prüfblatt und die berührten Stellen von `SchBG/Anspruch.lean`. Am Code nichts geändert; der Fund K1-1 ist mit `#eval` nachgerechnet. Kurzform: `SchBG/` = `AustrianLawLean/SchBG/`.

Die blinden Antworten stimmen in allen sieben Fragen mit dem Modell überein. Ebenso die Grenzen (8 Monate und 30 Wochenstunden, 1 200 und 500 Stunden), Abs 2 Z 1 und 2, Abs 4, der letzte Satz des § 11 Abs 1, der 16. September 2017 für § 1b und die Aufhebung des § 123 Forstgesetz (§ 179 Abs 5a, BGBl. I Nr. 59/2002).

**Zahl je Klasse: K1 1 · K2 0 · K3 1 · K4 6.**

## K1: falsches Rechtsergebnis

### K1-1 Ein einziges Unterrichtsjahr gilt als „mehrere Unterrichtsjahre“
Stellen: `SchBG/Schulbegriff.lean`, `Umfang.mehrJahre`, `genugStunden`; damit auch `giltAlsSchule`.

- Norm, § 1b Abs 1: „entweder in einem Unterrichtsjahr mindestens acht Monate mit mindestens 30 Wochenstunden oder in mehreren Unterrichtsjahren insgesamt mindestens 1 200 Unterrichtsstunden“.
- `genugStunden (.mehrJahre 1200 [] 0)` ist `true`, und `giltAlsSchule ⟨2026, 9, 1⟩ ⟨.gesetzlicheSchulart, .oeffentlich, .mehrJahre 1200 [] 0⟩` ist `some .ja`. Das ist eine Ausbildung mit genau einem Unterrichtsjahr, für die nur die erste Alternative offensteht (etwa sieben Monate zu 43 Wochenstunden: richtig wäre nein).
- Vorschlag: In der zweiten Alternative mindestens zwei Jahre verlangen (`!w.isEmpty || 0 < rest`), mit Satz für beide Seiten (`.mehrJahre 1200 [] 0` nein, `.mehrJahre 700 [500] 0` ja). Sauberer sind zwei Listen (volle Jahre, nicht volle Jahre) mit zusammen mindestens zwei Einträgen: Derzeit ist auch eine Ausbildung ohne volles Unterrichtsjahr nicht darstellbar, weil `erstesVolles` Pflicht ist und unter 500 alles kippt.

## K3: fehlende Ausnahme

### K3-1 § 23b (Schulversuche zur neuen Oberstufe) fehlt, das Prüfblatt nennt ihn wirkungslos
Stellen: `SchBG/Schulbegriff.lean` (Geltungsbeginn, Nicht modelliert), `SchBG/Heimgruende.lean`, Prüfblatt Abschnitt 1.

- Norm, § 23b: Auf Schulversuche zur neuen Oberstufe finden „die Bestimmungen dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 9/2012 Anwendung“.
- Das erfasst auch §§ 1b, 9 und 11. `giltAlsSchule` und `auswaerts` rechnen für jeden Schüler am Stichtag die heutige Fassung.
- `SchBG/Anspruch.lean` führt § 23b unter „Nicht modelliert“; die neuen Module nicht. Ob heute noch solche Schulversuche laufen, wurde nicht geprüft.
- Vorschlag: In beiden Köpfen unter „Nicht modelliert“ nennen und die Zeile im Prüfblatt berichtigen.

## K4: Prosa und Unschärfen

### K4-1 `SchBG/Anspruch.lean` ist jetzt überholt
„Nicht modelliert“ nennt weiterhin § 1b, Abs 4, § 11 Abs 1 Z 3 und 4 und die Waisen; der Docstring von `schuleFuerSchulbeihilfe` sagt „Semester-Sonderformen nicht modelliert“. Auf die neuen Module verweisen und dazusagen, dass `grund` sie nicht aufruft (`schulart`, `ordentlicherSchueler` und `auswaerts` bleiben Eingaben).

### K4-2 Z 3: zwei Belege fehlen, und das Feld passt nicht zur Frage
- § 24 („in der jeweils geltenden Fassung“) stützt, dass der Verweis auf § 123 Forstgesetz ins Leere geht. Die Anlage zu § 15 Abs 6 (Z 8.11) erhebt dagegen noch, ob jemand Internatsschüler „einer Forstfachschule mit angeschlossenem Schüler/innenheim“ ist. Beides gehört zum Befund; die Anlage stützt, `offen` statt `nein` zu antworten. Das Prüfblatt führt § 24 als wirkungslos.
- `Lage.forstSchuelerheim` heißt laut Docstring „auf Grund des § 123 Forstgesetz … untergebracht“. Das kann heute niemand sein. `frage_forstheim` setzt das Feld für bloßes Wohnen im Heim. Docstring: „im Schülerheim einer Forstfachschule untergebracht“.

### K4-3 „außerhalb des Wohnortes“: Gegenlesart fehlt
`SchBG/Anspruch.lean` (Annahme 3) nennt eine zweite Lesart: Die Bedingung bezieht sich nur auf die Schulen nach § 9 Abs 1. `SchBG/Heimgruende.lean` hält `am_wohnort_nie` ohne diesen Vorbehalt fest. Dort einen Satz mit Verweis ergänzen.

### K4-4 Geltungsbeginn des § 11 Abs 1
`fassungAb` und der Abschnitt „Geltungsbeginn“ knüpfen an BGBl. I Nr. 161/2022. Diese Novelle änderte in § 11 nur den Abs 2 (§ 26 Abs 22 Z 1). Abs 1 wurde zuletzt mit 1. September 2013 geändert (§ 26 Abs 17). Das `none` davor ist vorsichtig und nicht falsch; der Text sollte sagen, dass es die Fassung des Paragraphen ist und nicht eine Änderung des Abs 1.

### K4-5 Überschießende Formulierungen
- `semester_unterschied`: „nach dem Wortlaut“. Laut Dateikopf ist es eine Lesart mit Gegenlesart; so auch im Docstring sagen.
- `frage_privatschule`: Die Frage lautet, ob es „schon Schülerbeihilfe geben“ kann, die Antwort „Ja“. Bewiesen ist nur, dass die Schule als Schule gilt (§§ 1a und 2 bleiben). `frage_semester` sagt das dazu, hier fehlt es.

### K4-6 Rechtsprechung
Beide Köpfe sagen „Noch nicht ausgewertet“, die Tabelle im Prüfblatt ist leer. Für §§ 9 und 11 liegen Abfragen schon in `SchBG/Anspruch.lean` (VwGH ohne Treffer, BVwG mit Entscheidungen zu § 11). Für § 1b fehlt eine Abfrage; im Review war die RIS-Schnittstelle gesperrt. Ohne Rechtsprechungssatz ist der Mindestumfang nach AGENTS.md nicht erreicht; das gehört mit der Suche benannt.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1-1 (ein Unterrichtsjahr als „mehrere“) | Behoben in `SchBG/Schulbegriff.lean`: `Umfang.mehrJahre` führt volle und nicht volle Jahre als zwei Listen, `genugStunden` verlangt zusammen mindestens zwei; Satz `ein_jahr_ist_nicht_mehrere`, Grenzbeispiele. |
| K3-1 (§ 23b) | In „Nicht modelliert“ beider neuen Module genannt. |
| K4-1 (Anspruch veraltet) | Kopf und Docstring in `SchBG/Anspruch.lean` verweisen auf die neuen Module; `grund` bleibt unverändert, seine Eingaben werden dort bestimmt (im Kopf gesagt). |
| K4-2 (Z 3) | Befund nennt § 24 und Punkt 8.11.8 der Anlage; Docstring von `forstSchuelerheim` angepasst. |
| K4-3 (Gegenlesart) | In den Lesarten von `SchBG/Heimgruende.lean` ergänzt. |
| K4-4 (Geltungsbeginn § 11) | Als vorsichtige Grenze benannt. |
| K4-5 (Wortlaut/Lesart, Frage) | Docstring von `semester_unterschied` und `frage_privatschule` berichtigt. |
| K4-6 (Rechtsprechung) | Abfragen nach der Prüfung nachgeholt und mit Trefferzahlen in beiden Modulköpfen vermerkt; Volltexte der BVwG-Treffer nicht gelesen (so gesagt). Kein Rechtsprechungssatz. |
