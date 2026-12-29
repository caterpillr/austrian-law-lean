# Semantisches Review vom 29. Dezember 2026: Stmk. Landes-Straßenverwaltungsgesetz 1964, Öffentlichkeit, Träger, Enteignung

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Normtext, öffentliche
Fragen, Signaturen und Grenzwerttabelle mit eigenen Antworten, dann der Vergleich mit dem Modell. Kein `lake`-Lauf, Gegenbeispiele von Hand.
Rechtsprechung aus den gespeicherten Rechtssätzen; eigene RIS-Abfragen: VwGH zu § 25a (0 Treffer), § 39 (2), § 48 (36), § 54 (5).

## Gegenstand

`AustrianLawLean/StmkStrG/Oeffentlichkeit.lean`, `Traeger.lean`, `Enteignungsverfahren.lean`,
`AustrianLawLean/Fragen/StmkStrassenOeffentlich.lean`, die geänderten Köpfe von `Enteignung.lean`, `Kosten.lean`, `Pflichten.lean` und das
Prüfblatt.

## Gesamturteil

Die Zuständigkeiten in §§ 8, 49, 51 und die Grenztage stimmen mit der Blindrechnung überein, keine verdrehte Ungleichung. Zwei
Ergebnisse sind falsch: die Antwort zur Garageneinfahrt (§ 25a, im selben Repository modelliert, ist übersehen) und das Verkehrsbedürfnis
bei einer Zufahrt, die nur privatrechtlich Berechtigte benützen. Dazu kommen einige zu starke Ja/Nein-Ergebnisse.

## Klasse 1: falsches Ergebnis

### 1. Garageneinfahrt: § 25a fehlt (`Fragen/StmkStrassenOeffentlich.lean` `frage_garage`; `Oeffentlichkeit.gehsteigUeberfahrenBestimmungsgemaess`)

Die Antwort lautet: »Nein«, keine Zustimmung der Straßenverwaltung, wenn es kein ausdrückliches Verbot gibt. § 25a Abs 1 Satz 1 verlangt
aber für das **Anlegen oder Abändern** von Zu- und Abfahrten zu einzelnen Grundstücken an Landesstraßen die Zustimmung des Landes, an
Verkehrsflächen der Gemeinde die der Gemeinde. `StmkStrG.Anrainer.zustimmungVon .gemeindeflaeche true = some .gemeinde` sagt das
Gegenteil der neuen Antwort.

Der Rechtssatz VwGH 82/06/0159 (1985) betrifft nur § 54 und ist älter als § 25a (eingefügt durch LGBl. Nr. 89/2002, seit 20. 8. 2002).
Er sagt außerdem ‚sofern nicht ein ausdrückliches Verbot besteht‘ zum Frontrecht; § 25a ist ein Zustimmungsvorbehalt. AGENTS.md verlangt,
Rechtssätze auf die Fassung zu prüfen.

Gegenbeispiel: Jemand legt an einer Gemeindestraße mit Gehsteig eine neue Garagenzufahrt an und liest ‚keine Zustimmung nötig‘. Die
Folge wäre ein Beseitigungsauftrag (§ 25a Abs 2 Satz 3).

Vorschlag: Frage und Antwort trennen: »Für die Zufahrt selbst (anlegen, ändern) brauchen Sie die Zustimmung nach § 25a Abs 1. Das
Überfahren auf einer zulässigen Zufahrt ist keine besondere Benützung nach § 54 (VwGH 82/06/0159, vor Einführung des § 25a).« Den Satz an
`Anrainer.zustimmungVon` binden, einen `## Spannungen`- oder Fassungshinweis im Kopf ergänzen. Die StVO (§ 8 Abs 4, Gehsteige) als nicht
geprüft nennen.

### 2. Einzige Zufahrt genügt auch, wenn nur privatrechtlich Berechtigte sie benützen (`Oeffentlichkeit.bedarf`, Lesart ‚Einzige Zufahrt‘)

`bedarf s = oder (ofBool s.einzigeZufahrtBebaut) s.dringenderBedarf`: Bei `einzigeZufahrtBebaut = true` ist das Ergebnis immer `ja`.
VwGH 20. 9. 2012, 2009/06/0092 (X05): Die einzige Zufahrt genügt, »wobei aber die Benützung durch zivilrechtlich Berechtigte außer
Betracht zu bleiben hat« (ebenso X03, X06; VwGH 2007/06/0082: Eine Wegedienstbarkeit der Hinterlieger deckt deren Bedürfnis).

Gegenbeispiel: Alle Hausbesitzer am Weg haben ein verbüchertes Geh- und Fahrrecht, sonst braucht den Weg niemand. Modell: `ja`;
Rechtsprechung: kein dringendes Verkehrsbedürfnis.

Der Punkt unter `## Nicht modelliert` behauptet, das ‚steckt in der Eingabe zum Bedarf‘. Das stimmt nicht: Die Eingabe `dringenderBedarf`
kann das `oder` nicht aufheben. Auch der Längsteil (87/17/0185) hat mit dem Bedarf nichts zu tun.

Vorschlag: Das Feld als ‚einzige Zufahrt, gemessen an Benützern ohne privaten Rechtstitel‘ definieren (oder ein zweites Feld
`benuetzerNurZivilrechtlich`, dann nicht `ja`), den Vorbehalt in Lesart und Frage nennen, ein Gegenbeispiel aufnehmen.

## Klasse 2: irreführend oder zu stark

### 3. Enteignung für die Erhaltung wird verneint (`Enteignungsverfahren.enteignungsanspruch`, `Antrag`)

§ 48 Abs 1 Satz 1 gibt den Anspruch auch »für die Erhaltung solcher Straßen und Anlagen«. § 47 kennt nur Neuanlage, Verlegung und Umbau;
für die Erhaltung gibt es also keinen Bescheid nach § 47 Abs 3. `Antrag` hat keinen Anlass, und ohne `bewilligungRechtskraeftig` ist das
Ergebnis immer `nein`. VwGH 94/06/0248 erging zu einem Straßenbauvorhaben. Dasselbe `nein` trifft die übernommenen Bundesstraßen
(Satz 2, als nicht modelliert geführt). Vorschlag: Feld `anlass`; für Erhaltung ohne Bescheid `offen`.

Dazu Interessentenwege: § 47 gilt für sie nicht (`bewilligungsbehoerde .interessentenweg = none`), trotzdem verlangt die Funktion einen
rechtskräftigen Bescheid und deutet das Feld im Doc-Kommentar in ‚Bedingungen nach Abs 1 erfüllt‘ um. Auch die Verordnung stützt sich
dort auf einen Rechtssatz zu Gemeindestraßen (96/06/0217); das ist als Analogie zu kennzeichnen.

### 4. Zufahrtstraße: Verwaltung ‚nicht geregelt‘ (`Traeger.verwaltung`, Lesart ‚§ 11 und Zufahrtstraßen‘)

§ 37 wendet ‚die Bestimmungen über Eisenbahn-Zufahrtstraßen‘ ohne Einschränkung sinngemäß an und weicht ausdrücklich nur bei
Kostentragung und Erhaltung ab (§ 33 Abs 2, § 36). § 11 ist eine solche Bestimmung. Meine Blindantwort war: Landes-Straßenverwaltung.
Dass dies ‚offen‘ sei, braucht einen Grund (etwa die Stellung des § 37 im Kostenabschnitt); der Kopf nennt keinen. Vorschlag:
`some .landesStrassenverwaltung` als Lesart mit Gegenlesart, oder die Gegenlesart begründen.

### 5. Streitbehörde ohne den Gerichtsvorbehalt (`Traeger.streitbehoerde`)

§ 39 Abs 2 Satz 3 verweist auf die ‚im § 23 Abs. 3 genannte Behörde‘. § 23 Abs 3 nimmt Verpflichtungen aus, die auf einem privaten
Rechtstitel beruhen und vor den ordentlichen Gerichten auszutragen sind. `streitbehoerde .gemeindestrasse` sagt immer
Bezirksverwaltungsbehörde. Gegenbeispiel: Streit aus einem privatrechtlichen Erhaltungsvertrag. `Beitraege.entscheidetUeberVerpflichtung`
führt für § 23 Abs 3 den Parameter `privatrechtstitelVorGericht`. Vorschlag: denselben Parameter (dann `none`) oder die bestehende Funktion
verwenden.

### 6. Spazierweg: privatrechtliches Recht nicht erwähnt (`frage_spazierweg`)

›Nein‹ stimmt für die Öffentlichkeit nach § 2. Wer 30 Jahre über fremden Grund geht, kann aber ein Wegerecht ersessen haben (ABGB;
VwGH 90/06/0180 nennt die 30 Jahre, 2014/06/0010 trennt Ersitzung und Öffentlichkeit). Ein Laie kann die Antwort als ‚kein Recht‘ lesen.
Vorschlag: ein Satz »Ob Sie ein privates Wegerecht ersessen haben, ist eine andere, hier nicht geprüfte Frage.« In `frage_zufahrt_oeffentlich`
ebenso ›ununterbrochen‹ und den Vorbehalt aus Fund 2 nennen.

### 7. Sätze, die nur eine Definition entfalten, als Befund und Schlüsselsatz

`staendige_bezuege_unerheblich` und `gemeindestrasse_zwei_behoerden` sind `rfl`, stehen aber in `## Befunde` und in der Zeile
`-- Modultabelle:`, ohne Kennzeichnung (AGENTS.md, ‚Namen, Überschriften und Befunde halten, was bewiesen ist‘). `Traeger` hat damit keinen
nicht-trivialen Satz. Ebenso sind `anspruchAufFeststellung`, `nachbarrechtAusVorsorge` (Konstanten) und `schadenErsatzpflicht` (Identität)
nach AGENTS.md kein Modell. Vorschlag: als ausgewiesen kennzeichnen, aus der Modultabelle nehmen, Konstanten an Eingaben binden oder als
Text führen.

## Klasse 3: kleinere Lücken

8. **§ 6 Abs 1 Satz 2** (Entschädigung und Vorarbeiten nach §§ 50, 51 entsprechend) ist weder modelliert noch unter `## Nicht modelliert`;
   `@key 20000068/p6/abs1` an `erklaerbar` deckt ihn scheinbar ab. Die Verweisnorm übernehmen oder den Tag auf `satz1` einschränken.
9. **§ 45 Abs 2** (`Traeger.lastAm`): Der Tag `p45/abs2` steht an einer Funktion, die weder Antrag/Amtswegigkeit noch die Entscheidung der
   Gemeinde abbildet.
10. **Rückübereignung** (`## Nicht modelliert` in `Enteignungsverfahren`): 96/06/0217 sagt nach dem Anspruch auch ‚Dies gilt nicht‘, wenn
    aus dem Bescheid ein anderer Enteignungszweck ableitbar ist. Die Ausnahme fehlt in der Wiedergabe.
11. **Lärmschutz** (`frage_laermschutz`): richtig, aber nach Ro 2014/06/0041 sind die Interessen des Nachbarn im Verfahren nach § 47 Abs 3
    den öffentlichen gegenüberzustellen. Ein Satz dazu hilft Laien.
12. **`flaecheZulaessig`, `erkenntnisGenuegt`**: Die Namen sagen mehr als geprüft wird (Notwendigkeit und EisbEG-Grundsätze fehlen).
13. **Prüfblatt, ‚ohne Wirkung‘** (nachgelesen: §§ 9, 13, 14, 34): §§ 9, 13 und 34 passen (Verzeichnisse, Gemeindeaufsicht, Ausführung
    durch die Landesregierung). § 14 ist falsch eingeordnet: Abs 2 verlangt bei Brücken ab 6 m Lichtweite und größeren Vorhaben das
    Einvernehmen mit der Militärbehörde, eine rechenbare Pflicht mit Zahl; sie fehlt im Modell und unter ‚Nicht modelliert‘. § 1 (keine
    Anwendung auf Bundesstraßen) ist eine Geltungsvoraussetzung aller neuen Funktionen und sollte als Annahme im Kopf stehen.

## Klasse 4: Prosa und Stand

14. `Enteignungsverfahren`, ‚Geltungsbeginn‘: Für §§ 47 und 51 gibt es keine `…Am`-Funktion, nur für § 49.
15. Die neuen Module stehen weder in `AustrianLawLean.lean` noch haben die neuen Paragraphen Einträge in `stand/` (nur die früheren
    Bestimmungen). `tools/stellen.py` auf die neuen Dateien meldet derzeit Fehler »kein Text … im Zwischenspeicher«. Vor dem Commit
    integrieren und das Gate laufen lassen.
16. Ein Diff gegen die Spitze von `main` zeigt eine Änderung an `BPGG/PflegegeldAllaussagen.lean`. Sie gehört nicht zum Paket: `main` ist
    seit dem Abzweigen weitergegangen. Beim Zusammenführen nicht zurückdrehen.

## Geprüft ohne Befund

Grenztabelle des Prüfblatts (119/120 Monate, 4./5. 7. 2008, 16./17. 7. 2021, 25./26. 11. 2016, ein oder zwei Bezirke) stimmt mit der
Blindrechnung. §§ 3, 4, 5, 6 Abs 2, 8 Abs 1 bis 5, 10 bis 12 (außer Fund 4), 35 Satz 2, 38 Abs 2 bis 5, 43 Abs 2, 45 Abs 3 und 4, 46, 49,
50 Abs 2 und 51 entsprechen dem Text. Die Fragen zu Straßenfest, Auflassung und Vorliebe sind richtig. Die gelesenen Rechtssätze zu
2009/06/0092, 97/06/0184, 91/06/0244, Ra 2026/06/0183, 94/06/0248, 96/06/0217, 2006/06/0327, 2010/06/0217 und 2004/06/0128 tragen die
Zuschreibung (Einschränkungen in Fund 2 und 3). Die wiederholte Abfrage zu § 54 ergibt wie im Prüfblatt 5 Treffer.

## Erledigung

Sieben Funde der Klassen 1 und 2 liegen an der Grenze, ab der das Paket als zu breit gilt. Alle sind behoben und kein Teil ist
weggelassen; das Paket sollte mit diesem Wissen durchgesehen werden.

| Fund | Erledigung |
|---|---|
| 1 | Behoben. `frage_garage` fragt jetzt nach dem Anlegen der Zufahrt (Ja, § 25a Abs 1, gebunden an `Anrainer.zustimmungVon`) und trennt davon das Überfahren (§ 54). Lesart und Doc-Kommentar nennen Alter des Rechtssatzes und StVO als nicht geprüft. |
| 2 | Behoben. Neues Pflichtfeld `nurPrivatBerechtigte`, Satz `privatberechtigte_zaehlen_nicht` mit VwGH 2009/06/0092, Gegenbeispiele, Vorbehalt in Lesart und Frage; der falsche Punkt unter ‚Nicht modelliert‘ ist gestrichen. Landwirtschaftlich genutzte Grundstücke sind im Feld `einzigeZufahrt` miterfasst. |
| 3 | Behoben. Feld `anlass`; Erhaltung und Interessentenwege ohne Bescheid sind offen, die Verordnung beim Interessentenweg ist als Analogie bezeichnet und ergibt ohne sie offen. Satz `erhaltung_nein_nur_ohne_notwendigkeit`. |
| 4 | Behoben. Zufahrtstraßen: Landes-Straßenverwaltung, mit Gegenlesart. |
| 5 | Behoben. `streitbehoerde` hat den Parameter `privatrechtstitelVorGericht` (dann `none`). |
| 6 | Behoben. Beide Fragen ergänzt. |
| 7 | Behoben. `rfl`-Sätze und reine Wiedergaben als ‚Ausgewiesen‘ gekennzeichnet und aus Modultabelle und Befunden genommen; `Traeger` hat `landtag_gdw`. |
| 8 | Behoben. `@key` auf Satz 1 eingeschränkt, Satz 2 unter ‚Nicht modelliert‘. |
| 9 | Behoben. `beitragsentscheidung` bildet § 45 Abs 2 ab; der Tag an `lastAm` ist entfernt. |
| 10 | Behoben. Ausnahme ergänzt. |
| 11 | Behoben. Satz zu § 47 Abs 3 in der Antwort. |
| 12 | Behoben. Umbenannt in `flaecheImErforderlichen` und `erkenntnisBestimmtEntschaedigung`. |
| 13 | Prüfblatt berichtigt, § 1 als Annahme in den Köpfen, § 14 Abs 2 unter ‚Nicht modelliert‘ genannt. Nicht modelliert bleibt § 14 Abs 2 selbst (offener Punkt). |
| 14 | Behoben. Geltungsbeginn nennt nur die vorhandene Funktion. |
| 15 | Integration folgt als eigener Commit, danach volles Gate. |
| 16 | Keine Änderung nötig: stammt aus `main`, nicht aus diesem Paket. |
