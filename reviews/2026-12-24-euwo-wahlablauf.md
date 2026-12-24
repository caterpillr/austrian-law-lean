# Review: EuWO, Wahlablauf (24. 12. 2026)

Umfang: `AustrianLawLean/EuWO/Waehlerverzeichnis.lean`, `Wahlkarte.lean`, `Stimmzettel.lean`, `Nachruecken.lean` und
`AustrianLawLean/Fragen/EuropawahlAblauf.lean`. Zuerst wurden Gesetzestext und Fragen ohne die Antworten gelesen und die Fragen und
Grenztage selbst beantwortet, danach das Modell verglichen. Verglichen mit der Gesamtfassung der EuWO, den gespeicherten RIS-Seiten
(frühere Fassung von § 65, Rechtssätze und Trefferlisten des VfGH und VwGH) und dem Prüfblatt. Keine neuen RIS-Abrufe, kein Build,
keine Änderung am Code. Keine Rechtsauskunft.

## Ergebnis

Klasse 1: keine. Klasse 2: zwei Funde. Klasse 3: drei Funde. Klasse 4: acht Punkte.

Die eigenen Antworten auf die acht Fragen und die Grenztage zur Wahl am 9. Juni 2024 (Einsicht 16. bis 25. April, verkürzt ab
19. April; Entscheidung nach § 18 bis 1. Mai; Wahlkarte schriftlich bis 5. Juni, mündlich bis 7. Juni 12 Uhr; Daten nach § 15 Abs 5
vom 18. bis 27. Mai; Weiterleitung bis 3. Juni bzw. 31. Mai; Briefwahl bis 9. Juni 17 Uhr; Auskunft bis 8. Juli) stimmen mit dem
Modell überein. Ein Vorbehalt betrifft den Postlauf (Fund 5).

## Klasse 2: Ergebnis oder Aussage widerspricht der Quelle

### 1. Das beschriftete Wahlkuvert fehlt
`EuWO/Stimmzettel.lean`: `kuvert`, `kuvertStimme`, `Blatt`.

§ 65 Abs 2 Satz 1: „Leere oder abgesehen vom Aufdruck gemäß § 50 Abs. 1 beschriftete Wahlkuverts zählen als ungültige
Stimmzettel.“ Der Dateikopf zitiert den Satz, `kuvert` trägt `@key 10001436/p65/abs2`. Die Funktion bekommt aber nur die Liste der
Zettel. Eine Beschriftung des Kuverts kann man nicht eingeben.

Gegenbeispiel: Ein blaues Wahlkuvert, auf das ein Wort geschrieben ist, enthält einen gültigen Zettel für Partei 1.
`kuvertStimme 9.6.2024 [.gueltig 1] = some (.fuer 1)`. Nach dem Text ist es eine ungültige Stimme. § 46 Abs 3 Z 9 (in `gruende`)
deckt nur die Briefwahl ab, nicht die Stimmabgabe im Wahllokal. Der Teil über die Beschriftung ist neu gegenüber der Fassung bis
31. Dezember 2023, die nur leere Kuverts nannte.

Vorschlag: `kuvert` um das Pflichtfeld `beschriftet : Bool` ergänzen (dann `.ungueltig`), `kuvertStimme` ebenso, dazu ein Beispiel
und ein Satz für jede Zettelliste.

### 2. „WI2/2014 nennt § 46 nur in der Normenzeile“ trifft nicht zu
`EuWO/Wahlkarte.lean`, Kopf, `## Rechtsprechung`; ebenso das Prüfblatt, Abschnitt 3 (Zeile „§§ 20, 46, 62–65, 81 … kein
Rechtssatz“).

Der gespeicherte Rechtssatz zu WI2/2014 enthält eigene Aussagen zur Briefwahl, unter anderem: »Die für eine Stimmabgabe mittels
Briefwahl verwendeten Wahlkarten sind nach Einlangen bei der Bezirkswahlbehörde bis zur Auszählung amtlich unter Verschluss zu
verwahren.« Er erklärt außerdem, dass gegen die Ausgestaltung der Briefwahl in der EuWO keine unionsrechtlichen Bedenken bestehen,
dass die Stimmabgabe vor dem Wahltag dem System der Briefwahl immanent ist und dass ein fehlender einheitlicher Zustelltermin für
Wahlkarten unbedenklich ist.

Vorschlag: Den Satz ersetzen und diese Aussagen unter `## Rechtsprechung` mit ECLI wiedergeben. Keine davon ändert eine Funktion.
Sie erging 2014 zu einer früheren Fassung des § 46; das dazuschreiben.

## Klasse 3: Aussagen weiter als Quellen oder Satz

### 3. `teilnahme` macht aus einer notwendigen Bedingung eine hinreichende
`EuWO/Waehlerverzeichnis.lean`: `teilnahme`, `teilnahme_nur_verzeichnis`, `## Befunde` (dritter Punkt).

§ 24 Abs 1 („nur Wahlberechtigte …, deren Namen im abgeschlossenen Wählerverzeichnis enthalten sind“) sagt, wer nicht teilnimmt.
`teilnahme true _ = true` sagt darüber hinaus, dass jeder Eingetragene teilnimmt, auch wenn er sich etwa nicht ausweist (§§ 53, 54
Abs 1, § 57). Der Befund schreibt dem Satz `teilnahme_nur_verzeichnis` außerdem zu, die Eintragung werde im Anfechtungsverfahren
nicht mehr geprüft. Der Satz ist `rfl` über einen nicht gelesenen Parameter und sagt über kein Verfahren etwas.

Vorschlag: In `imVerzeichnisErfuellt` oder ähnlich umbenennen oder im Docstring klarstellen, dass `true` nur die Voraussetzung
des § 24 Abs 1 meint. Im Befund die Aussage zur Anfechtung dem Rechtssatz zuschreiben, nicht dem Satz, und `rfl` ausweisen.

### 4. „Der Ablehnende ist wieder der Erste“ gilt nicht allgemein
`EuWO/Nachruecken.lean`: `## Befunde`, Docstring von `ablehnung_bleibt`.

Der Satz rechnet ein Beispiel. Allgemein ist die Aussage auch im Modell falsch. Gegenbeispiel:
`berufen 1000 [10, 0, 60, 20] [] [] [2, 0] = some 1`. Platz 0 hat abgelehnt, bei der nächsten Besetzung ist aber Platz 2 der Erste
(`berufen 1000 [10, 0, 60, 20] [] [] [] = some 2`). Der Ablehnende behält nur seinen Platz in der Reihe (§ 81 Abs 3).

Vorschlag: „behält seinen Platz in der Reihe“; als allgemeiner Satz genügt, dass `nachrueckerReihe` von `ablehnend` nicht abhängt
(ausgewiesen). Für die Streichung den allgemeinen Satz `berufen_nicht_im_mandat` nennen.

### 5. Der Postlauf (§ 84 Abs 2) fehlt
`EuWO/Waehlerverzeichnis.lean`: `beschwerdeZulaessig`, `einwendungRechtzeitig`; `EuWO/Wahlkarte.lean`: `antragswegUndFrist`;
`Fragen/EuropawahlAblauf.lean`: `frage_beschwerde`.

§ 84 Abs 2: „Die Tage des Postlaufes werden in die Frist eingerechnet.“ Die neuen Module zitieren nur Abs 1 und sagen nicht, dass
`tag` der Tag des Einlangens ist. Anders als nach § 33 Abs 3 AVG genügt die Aufgabe zur Post nicht. Wer die Frage liest („Kann ich
am Freitag noch Beschwerde einbringen?“) und am Freitag einen Brief aufgibt, bekommt „Ja“ und ist nach dieser Lesart zu spät.
`EuWO/Wahlvorschlag.lean` liest § 84 Abs 2 bereits so (dort als Lesart).

Vorschlag: § 84 Abs 2 in den Kopf beider Module und in die Lesarten („`tag` = Einlangen“), die Docstrings ergänzen, in der Antwort
„muss am Freitag bei der Gemeinde einlangen“.

## Klasse 4: kleinere Unschärfen

1. `Stimmzettel.lean`, `vorzugsstimme`: Bei angezeichneter Partei wird `zeile` des Eintrags nicht beachtet (ein Bewerber der
   gewählten Partei in fremder Zeile zählt). Als Lesart nennen.
2. `Stimmzettel.lean`, `eintragungEindeutig`: Der Docstring sagt „muss die Reihungsnummer enthalten sein“, das Modell gibt ohne
   sie `none` (offen). Das „jedenfalls“ des § 63 Abs 2 ist ein hinreichender Fall; den Docstring anpassen.
3. `Waehlerverzeichnis.lean`, `## Geltungsbeginn`: Nach § 91 Abs 17 wurden von § 13 nur Abs 2, 3 und 5 geändert, von § 15 nur
   Abs 1 und 5. § 18 Abs 1 wurde geändert, `entscheidungRechtzeitig` hat aber keine Datumsgrenze und wird dort nicht als Ausnahme
   erklärt; `nach16bis20` (§ 21) ebenso.
4. `Waehlerverzeichnis.lean`, Befund „Für jeden Stichtag …“: `entscheidung_spaetestens` gilt nur für Stichtage ab 1. Jänner 2024.
   Gemeint ist „muss spätestens ergehen“, nicht „liegt“.
5. `Waehlerverzeichnis.lean`, `nach16bis20`: Eine Entscheidung am ersten Tag des Einsichtszeitraums gilt als „zu Beginn noch
   nicht entschieden“. Diese Lesart steht nicht im Kopf.
6. `Wahlkarte.lean`, `auskunftsPflicht`: Die Voraussetzungen des § 28 Abs 1 (im Wählerverzeichnis eingetragen, Anfrage, Identität
   glaubhaft) sind weder Eingabe noch genannt. `datenAusfolgung` lässt Zweck und Kostenersatz (§ 15 Abs 5) ebenso ungenannt.
7. `Wahlkarte.lean`, `## Geltungsbeginn`: „Alle Funktionen mit einem Wahltag liefern … `none`“, aber `besucherRechtzeitig` hat einen
   Wahltag und keine Grenze (im Satz danach genannt). Den ersten Satz einschränken.
8. Prüfblatt, Abschnitt 1, Zeile „50, 54–60 no effect“: § 56 Abs 3 regelt die Entgegennahme von Briefwahlkarten in jedem Wahllokal
   während der Öffnungszeiten und betrifft damit `z5` (`.wahllokal`); § 50 Abs 1 betrifft Fund 1. Die Zeilen 19, 22 und 25 („no
   effect“) wurden nachgelesen und halten.

## Ohne Befund

Die Grenzen der §§ 13, 14, 15 Abs 5, 16, 17, 20, 27 Abs 1 und 46 Abs 3 Z 5; die Weiterleitung nach § 46 Abs 2 (österreichische
Einheit stets sechs Tage); die Gründe Z 1 bis 4 und 6 bis 9 in `gruende`; `pruefe` nach § 65 Abs 1; `erledigung` nach § 79 Abs 2
bis 4; die beiden Zitate aus WI2/2014 (Wortlaut im gespeicherten Rechtssatz gefunden); die Trefferzahlen (VfGH 15 Treffer,
8 Entscheidungen; VwGH keine).

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 | `Stimmzettel.kuvert`, `kuvertStimme`: Eingabe `beschriftet`, Satz `kuvert_beschriftet`, Beispiel. |
| 2 | Kopf `Wahlkarte.lean`: Aussagen aus VfGH WI2/2014 aufgenommen, falscher Satz entfernt. |
| 3 | Umbenannt in `verzeichnisErfuellt` (notwendige Bedingung), Satz als ausgewiesen, Befund neu gefasst. |
| 4 | Befund in `Nachruecken.lean` eingeschränkt. |
| 5 | § 84 Abs 2 als Lesart und in Docstrings; Frage zur Beschwerde neu gestellt. |
| 6, 7 | Lesart zur Zeile ergänzt, Docstring `eintragungEindeutig` berichtigt. |
| 8, 9, 10 | Geltungsbeginn und Befund berichtigt, Lesart zu § 21 ergänzt. |
| 11, 12 | Nicht geprüfte Voraussetzungen genannt, Aufzählung im Geltungsbeginn eingeschränkt. |
| 13 | Prüfblatt berichtigt. |
