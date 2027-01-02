# Review: Sbg. Landeswappengesetz 1989 (10000590), Paket SbgWappen

Gelesen: Gesetzestext, Fragen und Signaturen zuerst (eigene Antworten), dann Modell, Arbeitsblatt der Autoren, zwischengespeicherte Vorfassungen. Kein Build, kein RIS.
Eigene Antworten zu den drei Fragen (Schild: nicht erlaubt; Wahlausschluss: erlischt; Sitzverlegung: erlischt nicht, allenfalls Widerruf) stimmen im Ergebnis überein.
Stichtage 28.2./1.3.2017 und 17./18.5.2019 passen. Vorfassungen von § 3 Abs 1, § 4 und § 7 stützen die Aussagen im Kopf.

## Klasse 1

1. `SbgWappen/Landeswappen.lean`, Kopf "Geltungsbeginn" und "Nicht modelliert", Arbeitsblatt der Autoren (Art. 5 Abs 4), `reviews/2027-01-02-ehrungen-2-rest.md` Punkt 10:
   "Art. 5 Abs 4 (Drucksorten, Schilder und Ehrenzeichen mit alter Darstellung bis 31. Dezember 1991) ist abgelaufen" ist falsch. Befristet sind nur Satz 1 (Drucksorten, Siegel, Stempel).
   Satz 2: bei Inkrafttreten bei der Landesregierung vorhandene Schilder, Tafeln, Ehrenzeichen, Medaillen, Ausweisdrucksorten und Wacheabzeichen dürfen "auch über diesen Zeitpunkt hinaus ausgegeben und ... weiter verwendet werden";
   Satz 3: "Sinngemäßes gilt" für Verwaltungsabgabenmarken; Satz 4: ältere bildhauerische Darstellungen bleiben unberührt. Diese Regeln gelten weiter.
   Folge: Wer ein solches altes Schild oder Ehrenzeichen verwendet, begeht keinen Verstoß nach § 7 Abs 2 lit a; Kopf und `verwaltungsuebertretungAbs2` sagen davon nichts.
   Abhilfe: Satz richtigstellen und Abs 4 Satz 2 bis 4 als nicht modelliert (fortgeltend) führen oder als Tatsache bei lit a aufnehmen.

## Klasse 2

2. `wahlausschluss_erlischt_sbg`, Docstring: "bei der Sitzverlegung einer natürlichen Person zählt nichts". Der Satz enthält keine Sitzverlegung (beide Fälle `sitzVerlegt := false`). Satz ergänzen oder Halbsatz streichen.
3. Befund "Gestattete Verwendung ist nie 'nein' (`verwendung_nie_nein_sbg`)": Der Satz handelt nur von `befugnis (...)`, nicht von `verwendungGestattet`.
   Eine Änderung an `verwendungGestattet` bricht ihn nicht. Satz über `verwendungGestattet s e h ≠ some .nein` formulieren.

## Klasse 3

4. Befund "Widerruf bleibt offen, wo eine Wertung offen ist" ist zu weit: Steht ein anderer Grund fest, ist das Ergebnis `ja` (zweite Zeile von `widerruf_offen_bleibt_sbg`). Der Satz zeigt nur ein Beispiel.
5. `verwendung_nie_nein_sbg`, Docstring: "zu 'nicht gestattet'": Das Ergebnis ist `offen`. Bei `herabgesetzt = .ja` steht fest, dass § 5 nicht gestattet; `offen` ist schwach (§ 7 Abs 1 unbefugte Verwendung).
6. `erloschen*`, `@key p4/abs1`: Satz 1 (Recht nicht übertragbar) ist weder modelliert noch als nicht modelliert genannt. Feld `konkursOderAusgleich` deckt laut Definition-Docstring auch die Abweisung mangels Vermögens; am Feld steht das nicht.
7. Kopf "Annahmen": Ob ein Sanierungsverfahren nach der IO unter "Konkurs- oder Ausgleichsverfahren" fällt, ist nicht erwähnt (Aufrufer entscheidet; als offene Frage nennen).
8. `verwaltungsuebertretungAbs2`/`Tatbild`: lit c erfasst nur die Führung (nicht die bloße Verwendung), lit d beides; "Teile davon oder verwechselbar ähnliche Darstellungen" fehlt in Docstring und Kopf.
9. `frage_er2_sbg_sitz`: Antwort erwähnt den möglichen Widerruf nach § 4 Abs 2 lit a nicht (Wegfall der Voraussetzungen). "Nein" zum Erlöschen ist richtig.
10. `verleihungVoraussetzung` ist bis auf den Stichtag die Identität. Das Verbot des Rundsiegels (§ 3 Abs 3) ist eine echte Rechtsfolge; Grund "Form ohne Rechnung" trägt schwach. Ebenso § 6 Abs 3 (Verweisnorm mit Rechtsfolge, nur über den Aufrufer).
11. `Suche nach Nachbarnormen Salzburg 10000590` nennt die Salzburger Tourismus-Auszeichnungsverordnung (20000912, Text nicht vorhanden). Sie steht weder als gelesen noch unter "Nicht modelliert" (könnte zu § 2 Abs 2 "andere landesgesetzliche Vorschrift" gehören).
12. Rechtsprechung: offline nicht wiederholbar (kein Suchergebnis im Zwischenspeicher). Laut Arbeitsblatt der Autoren nur Rechtssätze durchsucht, der Kopf sagt allgemein "kein Treffer"; "Rechtssätze" ergänzen.

## Arbeitsblatt der Autoren "ohne Wirkung" nachgelesen

Art. 5 Abs 4: falsch (Punkt 1). § 3 Abs 3 und § 6 Abs 3: Punkt 10. § 7a: Erlaubnis zur Datenverarbeitung, Auslassung vertretbar.

Gegeneinander geprüft (`fuehrungVerstossFestgestellt`, `landesstrafeAbs1`, `verwaltungsuebertretungAbs2`, `untersagungPflicht`, `verwendungGestattet`): kein Widerspruch im Ergebnis.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben: Kopf nennt Art. 5 Abs 4 Satz 1 als abgelaufen, Satz 2 bis 4 als fortgeltend und nicht modelliert. Die entsprechende Angabe im früheren Bericht (`2027-01-02-ehrungen-2-rest.md`, Punkt 10) ist damit überholt. |
| 2 | Behoben: Halbsatz im Docstring gestrichen. |
| 3 | Behoben: `verwendung_nie_nein_sbg` spricht jetzt über `verwendungGestattet` für alle Eingaben. |
| 4 | Behoben: Befund gestrichen, ebenso der Befund zu den Ehrenzeichen. |
| 5, 7, 8, 10 | Nicht geändert: Ergebnisse `offen` bzw. Form- und Verfahrensregeln wie im Kopf beschrieben. |
| 6 | § 4 Abs 1 Satz 1 unter „Nicht modelliert“ genannt. |
| 9 | Behoben: Die Antwort zur Sitzverlegung nennt den Widerruf nach § 4 Abs 2. |
| 11 | Unter „Nicht modelliert“ genannt: Tourismus-Auszeichnungsverordnung nicht gelesen. |
| 12 | Nicht geändert. |
