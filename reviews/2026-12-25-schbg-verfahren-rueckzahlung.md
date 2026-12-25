# Semantisches Review vom 25. Dezember 2026: SchBG §§ 13 bis 23, Verfahren, Änderungen, Rückzahlung und Strafe

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SchBG/Verfahren.lean`, `Aenderung.lean`, `Rueckzahlung.lean`, `AustrianLawLean/Fragen/SchuelerbeihilfeVerfahren.lean`, dazu die geänderten Abschnitte in `SchBG/Anspruch.lean` und `SchBG/Hoehe.lean` und das Prüfblatt.

## Prüfumfang

* Zuerst Gesetzestext (§§ 13 bis 21 und 23, frühere Fassungen, § 26), Fragentexte und Signaturen gelesen und Antworten, Grenztage und abweichende Fälle notiert, dann mit dem Modell verglichen.
* `tools/zitate.py` für die drei Module: ohne Fehler. Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet.
* Rechtsprechung: die gespeicherten Treffer von VwGH und BVwG gelesen. Zahlen 1 250/625 Euro (I413 2296270-1) und 735/441/294 Euro (W203 2232967-2) nachgerechnet, sie stimmen. Abfragen zu § 20a (VwGH) und § 23 (LVwG) selbst gestellt.
* Aus dem Prüfblatt §§ 22, 23a und 23b im RIS nachgelesen.
* Stichtage gegen § 26: 2019, 2018 (Löschung), 2014, 2013, 2012, 2010, 2001, 1985 passen.

**Funde: Klasse 1: 1, Klasse 2: 7, Klasse 3: 8, Klasse 4: 6.**

## Klasse 1: Falsches Ergebnis

**1.1 § 21 Abs 1 Z 1: volle Rückzahlung, auch wenn die falschen Angaben nichts bewirkt haben**
`Rueckzahlung.lean`, `rueckzahlungCent`.
Z 1 erfasst die Beihilfen, „deren Gewährung durch unvollständige oder unwahre Angaben maßgebender Tatsachen veranlaßt oder erschlichen wurde“. Die Funktion gibt bei `.unwahreAngaben` immer `empfangen` zurück, und das Beispiel `rueckzahlungCent .unwahreAngaben 100000 100000 = 100000` legt fest: Auch wer bei richtigen Angaben genau dasselbe bekommen hätte, zahlt alles zurück. Dann war die Gewährung nicht durch die Angaben veranlasst.
Vorschlag: Bei `gebuehrt = empfangen` null. Ob bei `0 < gebuehrt < empfangen` alles oder nur der Überschuss zurückzuzahlen ist, sagt der Text nicht eindeutig; das als Lesart kennzeichnen oder offen lassen.

## Klasse 2: Falsche oder überzogene Aussagen

**2.1 § 20 Satz 2 fehlt, und der Kopf nennt die Höhe unbestimmt**
`Aenderung.lean`, Kopf (Zitat § 20, „Nicht modelliert“), `minderungGeboten`.
§ 20 endet mit „§ 17 Abs. 2 ist sinngemäß anzuwenden.“ Das Zitat lässt den Satz weg, und „Die Höhe ist nicht bestimmt“ stimmt so nicht: Der Verweis regelt die Rechnung nach Zehnteln je folgendem Monat.
Vorschlag: Satz zitieren und die Minderung wie in `erhoehungCent` rechnen, oder mit diesem Grund als nicht modelliert führen.

**2.2 „Die Funktionen … geben davor `none`“**
`Aenderung.lean`, „Geltungsbeginn“.
Einen Tag oder ein Schuljahr nehmen nur `anlass`, `erhoehungBeantragbar` und `fuenftel`. `beendet`, `zehntel`, `cent`, `empfaenger`, `meldepflichtig`, `minderungGeboten`, `erhoehungCent` haben keinen und geben nie wegen des Datums `none`.
Vorschlag: Die betroffenen Funktionen nennen.

**2.3 „davor … zweite Instanz beim Bundesminister“**
`Verfahren.lean`, „Geltungsbeginn“.
Das gilt nur bis Ende 2013. Seit 1. Jänner 2014 (BGBl. I Nr. 75/2013, § 26 Abs 16) entscheidet über Beschwerden das Verwaltungsgericht; das Modul selbst führt § 16 Abs 7, und W227 2167869-1 ist eine Beschwerde gegen den Landesschulrat.

**2.4 `frage_verjaehrung_2030`: „Nein“ ohne den naheliegenden Vorbehalt**
`Fragen/SchuelerbeihilfeVerfahren.lean`.
Verjähren kann der Anspruch; ist aber etwa 2027 ein Rückzahlungsbescheid ergangen, kann daraus auch 2030 noch Exekution geführt werden (§ 21 Abs 6 sieht den Bescheid als Exekutionstitel vor). Die Antwort schließt das nicht aus der Frage aus.
Vorschlag: Annahme „bisher kein Rückzahlungsbescheid und keine Unterbrechung“ in die Antwort.

**2.5 Verjährung nach § 31 VStG „(ein Jahr)“**
`Rueckzahlung.lean`, „Nicht modelliert“; ebenso das Prüfblatt.
Ein Jahr ist die Verfolgungsverjährung (§ 31 Abs 1). Die Strafbarkeitsverjährung beträgt drei Jahre (§ 31 Abs 2).

**2.6 `strafbar` ohne die Tathandlung**
`Rueckzahlung.lean`, `strafbar`.
§ 23 verlangt unwahre oder unvollständige Angaben (oder Hilfe dazu) und eine erlangte oder versuchte Beihilfe. Eingaben sind nur `wissentlich` und `strengerBedroht`; `strafbar .ja .nein t = some .ja` auch dann, wenn jemand wissentlich wahre Angaben macht. Die Voraussetzungen stehen weder als Eingabe noch als Annahme.
Vorschlag: zwei Eingaben ergänzen oder die Annahme im Docstring nennen.

**2.7 Verjährungssätze sagen weniger als ihre Namen und der Befund**
`Rueckzahlung.lean`, `verjaehrung_mindestens`, `verjaehrung_hemmung_schiebt`, „Befunde“.
`verjaehrung_mindestens` faltet nur die Definition für `auslandTage = 0` auf; ein „mindestens“ über alle Auslandstage folgt daraus nicht. `verjaehrung_hemmung_schiebt` ist ein Zahlenbeispiel, der Befund spricht allgemein.
Vorschlag: Monotonie in `auslandTage` beweisen oder die Aussagen auf das Bewiesene kürzen.

## Klasse 3: Unvollständig oder ungekennzeichnet

**3.1 Entgegenstehende Entscheidung I415 2296271-1 fehlt**
`Aenderung.lean` und `Rueckzahlung.lean`, „Rechtsprechung“.
BVwG 20. 2. 2025, I415 2296271-1: Wechsel von einer BHAK/BHAS an ein Gymnasium für Berufstätige ist kein Abbruch, Rückforderung behoben. Sie steht in der eigenen Trefferliste und neben I413 2296270-1 (Abbruch), auf dem `abbruch_i413` beruht. Außerdem hat die Aussage „daher eine Wertung (`Ereignis.abbruch`)“ keine Entsprechung: `abbruch` ist ein Konstruktor, keine `Wertung`.
Vorschlag: I415 nennen, `## Spannungen` (Gerichte), den Satz über die Wertung berichtigen.

**3.2 `entscheidungsfristEnde` legt sich beim Fristende am Wochenende fest**
`Verfahren.lean`. Antrag 12. 9. 2026 ergibt Samstag, 12. 12. 2026. Am Ende dieser Frist hängen Handlungen (Entscheidung, danach Säumnisbeschwerde); nach AGENTS.md wäre das Paar wie in `faelligkeit` oder `offen` anzugeben.

**3.3 § 14 Abs 4: Postenlauf**
`Verfahren.lean`, `antragsstand`, `ergaenzt`. Ob der Tag der Absendung oder des Einlangens gemeint ist, steht nirgends. Wirkt § 33 AVG, zählt eine am letzten Tag zur Post gegebene Ergänzung auch bei späterem Einlangen (§ 33 Abs 3 AVG). Als Annahme festhalten.

**3.4 `antragsform false true = .wirksam`**
Für den Antrag der Eltern eines volljährigen Schülers sagt § 14 Abs 2 nichts; ohne Vollmacht ist er nicht ohne Weiteres richtig eingebracht. Kombination als nicht geregelt führen.

**3.5 `bescheidNichtig` und `monateJeZeitraum`**
`bescheidNichtig` ist die Identität, `monateJeZeitraum` wird von keiner Rechnung verwendet (AGENTS.md: Identität und Konstante sind kein Modell).

**3.6 `rfl`-Satz als Schlüsselsatz**
`ohne_grund_keine_rueckzahlung` entfaltet nur die Definition, ist nicht als ausgewiesen gekennzeichnet und steht in der Modultabelle und als erster Befund. `erhoehung_nie_negativ` ist ebenso nur die abgeschnittene `Nat`-Subtraktion (dort ausgewiesen); der Befundtitel „kann eine Beihilfe nicht senken“ reicht weiter als der Satz.

**3.7 `zinsenCent` nimmt `Bool`**
Die Erschleichung ist in `einbringung` eine `Wertung`, hier ein `Bool`; `.offen` geht dabei verloren.

**3.8 Module nicht eingebunden**
Die drei Module und die Fragen fehlen in `AustrianLawLean.lean`, in `site/module.md` und im Stand (`stand/SchBG-10009531.json`). So baut das Gesamtziel sie nicht, und `module_erzeugen.py --pruefen` schlägt fehl. Vor dem Pull Request integrieren.

## Klasse 4: Prosa und Kleinigkeiten

* `anlass`: Docstring „vor dem 1. September 1983“, Code und Beispielgrenze 9. September 1983.
* `antragsstand`: Docstring „vor dem 1. September 1999“, der Code prüft `unterrichtsjahrEnde < 1. 1. 2000`.
* `frage_hilfe_strafbar`: Bei falschen Angaben, um Geld zu erlangen, liegt § 146 StGB (mit Beitragstäterschaft, § 12) nahe und verdrängt § 23; die Antwort sollte das beim Namen nennen.
* `rueckforderung_w203` rechnet 441 Euro nicht aus `zehntel`, sondern setzt sie ein.
* Prüfblatt § 23b: Nach dem Wortlaut gilt für Schulversuche zur neuen Oberstufe das ganze Gesetz in der Fassung BGBl. I Nr. 9/2012, also auch ohne spätere Änderungen an §§ 13 bis 21. „Ändert keine neue Funktion“ ist zu stark.
* Prüfblatt „13, 20a nicht abgefragt“: Zu § 20a gibt es VwGH 25. 9. 1995, 95/10/0165 (RS X02: die Mitteilung des Ministers ist kein Bescheid). Er stützt den Docstring von `imRahmen` und kann genannt werden.

## Ohne Befund

Zuständigkeit ab 2019, Löschtag nach § 15 Abs 8, § 14 Abs 4 am Freitag und am Wochenende, Zehntel nach § 17 Abs 2 (Jänner bis Juni, 1 200 Euro), § 18 Abs 2 samt spätem Antrag, Beträge und Grenzen nach § 20a, Fälligkeit und Verjährungsenden (31. 12. 2029; 2. 1. 2029 offen), Strafrahmen seit 1. September 2001. §§ 22 und 23a sind im Prüfblatt richtig eingeordnet.

## Erledigung

| Befund | Was geschehen ist |
|---|---|
| 1.1 | `rueckzahlungCent` gibt `Option`: war die Beihilfe richtig, 0 (`nichts_zurueck_wenn_richtig`); stand nur ein Teil zu, `none` bei Z 1; als Lesart im Kopf. |
| 2.1 | § 20 Satz 2 zitiert; `minderungCent` rechnet § 17 Abs 2 sinngemäß (Lesart). |
| 2.2, 2.3 | Texte unter „Geltungsbeginn“ berichtigt. |
| 2.4 | Frage nennt die Annahme, dass noch kein Rückzahlungsbescheid ergangen ist. |
| 2.5 | § 31 VStG: Verfolgung ein Jahr, Strafbarkeit drei Jahre (auch im Prüfblatt). |
| 2.6 | `strafbar` nimmt unwahre Angaben und Erlangen oder Versuch als Eingaben. |
| 2.7 | Satz heißt `verjaehrung_ohne_ausland` und ist als ausgewiesen gekennzeichnet; Befund sagt „im Beispiel“. |
| 3.1 | BVwG I415 2296271-1 ergänzt; die Fälle unterscheiden sich im Bildungsziel, daher keine Spannung. |
| 3.2 | `entscheidungsfristEnde` gibt rechnerisches und verschobenes Ende. |
| 3.3 | Postlauf unter „Nicht modelliert“. |
| 3.4 | `antragsform` gibt für vertretene Volljährige `nichtGeregelt`. |
| 3.5 | `bescheidNichtig` und `monateJeZeitraum` entfernt, als nicht modelliert ausgewiesen. |
| 3.6 | Satz als ausgewiesen gekennzeichnet, nicht mehr Schlüsselsatz; Befund zu `erhoehung_nie_negativ` sagt nur die Grenze null. |
| 3.7 | `zinsenCent` nimmt eine `Wertung`. |
| 3.8 | Integration folgt im eigenen Commit. |
| Klasse 4 | Daten in den Docstrings berichtigt; Frage nennt §§ 12, 146 StGB; `rueckforderung_w203` rechnet 441 Euro aus `zehntel`; Prüfblatt zu § 23b und § 20a (VwGH 95/10/0165 im Kopf) berichtigt. |
