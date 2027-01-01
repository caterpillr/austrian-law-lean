# Review vor dem PR: Pflichtschulen OÖ und Steiermark

Keine Rechtsauskunft. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand: Oö. POG 1992 §§ 3b, 3c, 25,
27b, 47, 51, 52, StPEG 2004 §§ 10a, 33, 37a, 46, 53 und die zwei Zeilen in `site/beitraege/fristen/OOePOG.md`. Texte aus dem
gespeicherten Bestand, keine RIS-Abfrage.

## Schritt 1: eigene Antworten (nur Gesetzestext, Fragesätze, Signaturen)

Die Docstrings der Fragen und die zwei Übersichtszeilen standen im selben Ausschnitt; ganz blind war dieser Schritt nicht.

1. Antrag 7. 7. 2027 für Besuch ab 6. 9. 2027: verspätet (letzter Tag Dienstag, 6. 7.). Nicht für Berufsschulen (§ 47 Abs 1
   und 7), andere Länder und Ausgeschlossene (Abs 8). Innerhalb einer Gemeinde (Abs 2 und 3) hat der Antrag keine Frist.
2. Mindestzahl unterschritten: zu versagen (Abs 4 Z 2), auch bei überwiegenden Vorteilen.
3. Acht Kinder derselben Feststellung ohne Sprachförderkonzept: Klasse einzurichten (§ 3b Abs 2).
4. Zustellung 1. 3. 2027, Einspruch 16. 3.: verspätet (Montag, 15. 3.).
5. Zuschuss über 3.000 Euro je Gruppe: nein.
6. Privatschule nach Lehrplan einer allgemein bildenden Pflichtschule: unzulässig, auch mit Bewilligung.
7. Fünf Wochen Auslagerung nach § 53 Abs 6: nein; der Text verlangt außerdem geeignete Gebäude, keine Gefährdung und
   zumutbaren Unterricht.
8. Neun Schulen im Cluster nach § 10a Abs 3 oder 4: nein.

## Schritt 2: Funde

Pfade unter `AustrianLawLean/`, soweit nicht anders angegeben.

### Klasse 1

Keine.

### Klasse 2

**P1. `site/beitraege/fristen/OOePOG.md`, Zeile zu § 47: Die Frist gilt nicht für alle, die die Zeile anspricht.**
Die Zeile spricht von „eine Pflichtschule außerhalb des Schulsprengels“ mit dem Zusatz „wenn keine Einigung zustande kommt“.
§ 47 Abs 1 nimmt öffentliche Berufsschulen aus (sie sind Pflichtschulen; dort Zustimmung des Erhalters nach Abs 7). Er gilt
auch nicht, wenn Abs 2 und 3 anzuwenden sind: Liegen beide Schulen in derselben Gemeinde und überschreiten die Sprengel die
Gemeindegrenze nicht, geht das Gesuch an die Schulleitung; die zwei Monate binden deren Mitteilung, der Antrag an die
Bildungsdirektion hat keine Frist. Abs 8: nicht für Kinder aus anderen Ländern und Ausgeschlossene. Das Modul sagt das im
Docstring von `antragRechtzeitig`, die Übersichtsseite nicht.
Vorschlag: „… außerhalb des Schulsprengels (nicht Berufsschule; nicht beim Wechsel innerhalb derselben Gemeinde nach § 47
Abs 2 und 3)“. Prüfsumme in `verify/beitraege/fristen/OOePOG.json` nachziehen.

**P2. `OOePflichtschulorgG/Sprengelfremd.lean`, `erhalterZustimmungNoetig .keiner = some false`.**
Der Docstring fragt, ob die Zustimmung des Erhalters der aufnehmenden Schule Voraussetzung ist. Im gewöhnlichen Fall ist die
Bewilligung nach § 47 Abs 4 Z 1 zu versagen, wenn dieser Erhalter die Aufnahme verweigert (Ausnahme nur
sonderpädagogischer Förderbedarf). „Nein“ ist daher falsch zu lesen und widerspricht `abs4`.
Vorschlag: für `.keiner` `none` mit Hinweis auf Abs 4 Z 1, oder Funktion und Docstring auf „eigene Zustimmung nach Abs 7
oder 8“ umbenennen.

### Klasse 3

**P3. `StmkPflSchErhG/Schulliegenschaften.lean`, `auslagerung`: „geeignete Gebäude“ fehlt.**
§ 53 Abs 6 erlaubt die Auslagerung „in geeignete Gebäude“. Eingaben sind nur Unbenutzbarkeit, Gefährdung, Zumutbarkeit und
Tage; `auslagerung s 7 .ja .ja .ja = some .ja` gilt also auch für ein ungeeignetes Gebäude. Eine notwendige Voraussetzung
fehlt. Vorschlag: vierte Wertung `geeignet` oder als Annahme im Docstring nennen.

**P4. Übersichtszeile § 47, Spalte Folge: „Das Gesetz nennt keine Folge“.**
Abs 1 sagt, der Besuch sei „nur auf Grund“ einer spätestens zwei Monate vorher zu beantragenden Bewilligung zulässig. Eine
ausdrückliche Zurückweisung verspäteter Anträge steht nicht da, die Zeile klingt aber, als schade die Verspätung nicht.
Vorschlag: „Ohne rechtzeitig beantragte Bewilligung ist der Besuch nicht zulässig; was mit einem späten Antrag geschieht,
sagt das Gesetz nicht“.

### Klasse 4

**P5. Früheres Review: Erledigung unvollständig** (`reviews/2027-01-01-pflichtschulen-sprengel-cluster.md`).
* F5: „allgemein bildend“ fehlt weiter im Kopf von `Schulliegenschaften.lean` („überwiegend nach Pflichtschullehrplan
  geführte Privatschule“) und in den Docstrings von `widmungAufhebbar`, `privatschule_nie`, `beispielPrivatschule`.
* F12: In `Erhaltungsbeitraege.lean` fehlen unter „Nicht modelliert“ § 52 Abs 2 Z 3 (Stichtag 1. Dezember) und die
  Zurechnung zur Wohnsitzgemeinde der Eltern (§ 51 Abs 2).
* F19: Die Lesart „Stichtag der Kopfquote“ handelt weiter von der Rundung. Im Kopf von `Sprengelfremd.lean` steht weiter der
  verunglückte Satz „verlangt die Bewilligung, die … zu beantragenden Bewilligung ist“.
Die übrigen Funde (F1 bis F4, F6 bis F11, F13 bis F18, F20) sind im Code nachvollziehbar behoben oder ausgewiesen.

**P6. Übersichtszeile § 51, Spalte „nicht sicher, früher handeln“** (`Alltagsfristen/OOePOG.lean`, `frei = .offen`), während
`einspruchRechtzeitig` bei Ende am Samstag den Montag mit `ja` beantwortet (Beispiel 20./22. 3. 2027). Vorsichtig, aber
uneinheitlich; entweder in `frei` die Verschiebung eintragen oder im Modul begründen.

**P7. `Fragen/PflichtschulenOoeStmk.lean`, `frage_stmk_auslagerung`:** „ohne dass etwas anderes geregelt wird?“ ist nicht
verständlich. Vorschlag: „… allein auf Grund der Unbenutzbarkeit fünf Wochen lang …“. `frage_ooe_mindestzahl`: „in
Oberösterreich zur Schule geht“ schließt Kinder aus anderen Ländern nicht aus (Abs 8 stellt auf die Herkunft ab); besser
„in Oberösterreich wohnt“.

**P8. `StmkPflSchErhG/Cluster.lean`:** § 46 Abs 5 (Ausschuss der Polytechnischen Schulen, Abs 2 sinngemäß) ist weder gerechnet
noch unter „Nicht modelliert“. `infrastrukturSchwelle` antwortet `ja` allein nach dem Betrag; dass es eine Auszahlung für ein
Schulinfrastrukturvorhaben ist, sollte der Docstring als Annahme nennen.

**P9. `Sprengelfremd.entscheidungsfristBeginn`:** Bei Beginn am Monatsletzten (30. 6.) nimmt die Funktion still die frühere
Lesart (30. 3. statt 31. 3.), während der Kopf diese Frage beim Antrag offen lässt.

## Geprüft ohne Fund

* Zitate in „…“ und »…« der neuen Dateien stehen wörtlich in den gespeicherten Texten.
* Versagungsgründe § 47 Abs 4 und 5, Rückwärtsfrist samt Wochenendfall, Fristbeginn nach Abs 6, Einspruchsfrist, 1. Juni,
  Vorauszahlung und Deckel der Kopfquote, halber Beitrag bei Berufsschulen.
* Schwellen 8, 200, 1.300, 2.500, 3 Schulen, 5 km, 100 Kinder; vier Wochenstunden; ein Zehntel; 600 und 3.000 Euro; Schwelle
  § 33; Auflösungsbeschluss; drei Monate und 28 Tage in § 53.
* Sätze passen zu ihren Docstrings. Die Beträge der Fragen stimmen mit den Sätzen überein.
* Nicht gebaut; Gate und `lake build` waren nicht Teil des Auftrags.

## Erledigung

| Fund | Was geschah |
|---|---|
| P1 | Übersichtszeile zu § 47 nennt Berufsschulen, Kinder aus anderen Bundesländern und den Wechsel innerhalb einer Gemeinde als nicht erfasst. |
| P2 | `erhalterZustimmungNoetig .keiner` ist `none`; der Docstring verweist auf § 47 Abs 4 Z 1 (`abs4`). |
| P3 | `auslagerung` hat die vierte Wertung `geeignet` (geeignete Gebäude), mit Beispiel. |
| P4 | Folge der Zeile: ohne Bewilligung nicht zulässig; was mit einem späten Antrag geschieht, sagt das Gesetz nicht. |
| P5 | „allgemein bildend“ in Kopf und Docstrings von `Schulliegenschaften`; § 52 Abs 2 Z 3 und die Zurechnung zur Wohnsitzgemeinde unter „Nicht modelliert“; Lesart heißt „Rundung der Anteile“; Satz im Kopf von `Sprengelfremd` neu gefasst. |
| P6 | Begründung am `frei` der Übersichtszeilen ergänzt; die vorsichtige Angabe bleibt. |
| P7 | Beide Fragesätze umformuliert. |
| P8 | § 46 Abs 5 unter „Nicht modelliert“; Annahme am Docstring von `infrastrukturSchwelle`. |
| P9 | `entscheidungsfristLaeuft` rechnet am Monatsletzten beide Lesarten und gibt `offen`, wenn sie auseinandergehen, mit Beispiel. |
