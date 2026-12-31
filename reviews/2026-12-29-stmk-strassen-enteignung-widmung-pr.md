# Zweites semantisches Review vom 29. Dezember 2026: Stmk. Landes-Straßenverwaltungsgesetz 1964, Öffentlichkeit, Träger, Enteignung

Reviewer: ein KI-Modell, unabhängig vom Autor und vom ersten Review. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`:
zuerst §§ 2 bis 6, 8, 10 bis 12, 16a, 35 bis 57 und die Fragen ohne die Definitionen beantwortet, dann Klausel für Klausel verglichen,
dann die Erledigungen des ersten Reviews im Code nachgeprüft. Rechtsprechung zu § 2 und § 48 aus den gespeicherten VwGH-Rechtssätzen
neu gelesen. Kein RIS-Abruf, kein `lake`-Lauf; Gegenbeispiele von Hand.

## Gesamturteil

Zuständigkeiten, Grenztage und Zahlen stimmen, keine verdrehte Ungleichung. Zwei Ergebnisse widersprechen dem Recht oder der eigenen
Lesart (Funde 1 und 2). Beides hängt an Korrekturen aus dem ersten Review, die zu kurz greifen.

## Klasse 2: sachlicher Widerspruch

### 1. Erhaltung einer Gemeindestraße ohne Verordnung ergibt ‚nein‘

`AustrianLawLean/StmkStrG/Enteignungsverfahren.lean`, `voraussetzungFehltFeststehend`, `enteignungsanspruch`.

Die Bedingung `brauchtVerordnung a.gattung && !a.verordnung` gilt ohne Rücksicht auf `a.anlass`. § 8 Abs 3 verlangt die Verordnung für
Einreihung, Neuanlage, Verlegung, Umbau, Verbreiterung, wesentliche Verbesserung und Auflassung, nicht für die Erhaltung. Die Rechtssätze
(94/06/0248, 96/06/0217) knüpfen an das Bewilligungs- und das anschließende Enteignungsverfahren an. Öffentliche Straßen ohne Einreihung
gelten zudem kraft Gesetzes als Gemeindestraßen (VwGH 87/17/0185, `…X06`), haben also gar keine solche Verordnung.

Gegenbeispiel: `⟨.gemeindestrasse, .erhaltung, false, false, ja⟩` ergibt `nein`. § 48 Abs 1 gibt den Anspruch auch für die Erhaltung, und
die Lesart ‚Erhaltung‘ im Dateikopf sagt, ohne Bescheid sei er offen, nicht verneint. Dasselbe gilt für Begleitstraßen.

Vorschlag: die Verordnung nur beim Anlass `bau` als feststehende Voraussetzung führen; bei `erhaltung` ohne Verordnung `offen`
(`voraussetzungUngeklaert` ergänzen), dazu ein Beispiel.

### 2. Besucher und Zusteller der privat Berechtigten

`AustrianLawLean/StmkStrG/Oeffentlichkeit.lean`, Feld `Strasse.nurPrivatBerechtigte`, Lesart ‚Einzige Zufahrt‘, Befund zu
`privatberechtigte_zaehlen_nicht`; `AustrianLawLean/Fragen/StmkStrassenOeffentlich.lean`, `frage_zufahrt_oeffentlich`.

Das Feld meint Zufahrten, die ‚nur Personen, die zivilrechtlich dazu berechtigt sind‘, brauchen. VwGH 2009/06/0092
(`ECLI:AT:VWGH:2012:2009060092.X06`) sagt zu einer liegenschaftsgebundenen Vereinbarung: Verwandte, Besucher, Professionisten, Ärzte,
Einsatzfahrzeuge, Post und Zustelldienste benützen den Weg dann ebenfalls auf Grund der Vereinbarung, »und die Benutzung durch solche
Personen ruft somit kein dringendes Verkehrsbedürfnis hervor«. Der Rechtssatz fehlt im Modul.

Gegenbeispiel: Alle Anrainer haben ein verbüchertes Fahrrecht, sonst kommen nur ihre Besucher und der Postbote. Wer nach dem Feld und
der Antwort (»nicht nur Leute …, die ohnehin ein eigenes Wegerecht haben«) geht, verneint den Vorbehalt, weil Postbote und Besucher kein
eigenes Recht haben, und erhält `ja`. Nach dem Rechtssatz fehlt das Bedürfnis.

Vorschlag: Doc-Kommentar des Feldes, Lesart, Befund und Antwort um ‚samt denen, die wegen des Wohnens oder der Bewirtschaftung zu den
Berechtigten kommen (Besucher, Handwerker, Zusteller)‘ ergänzen und `…X06` unter `## Rechtsprechung` führen.

## Klasse 3: überzogen oder unvollständig

### 3. Übernommene Bundesstraßen: festes ‚nein‘

`enteignungsanspruch`. § 48 Abs 1 Satz 2 gibt den Anspruch für übernommene Landesstraßen mit früherer Verordnung nach § 4 BStG 1971. Der
Satz steht unter `## Nicht modelliert`, die Funktion antwortet für eine solche Straße ohne Bescheid nach § 47 trotzdem `nein`. Das erste
Review nannte das unter seinem Fund 3; behoben wurde nur die Erhaltung. Vorschlag: ein Pflichtfeld für diesen Fall (dann höchstens
`offen`) oder die Annahme ‚keine nach Satz 2 übernommene Straße‘ im Doc-Kommentar und im Kopf.

### 4. § 38 Abs 3 Satz 2 ist getaggt, aber nicht modelliert

`AustrianLawLean/StmkStrG/Traeger.lean`, `teilleistungenNach`. `@key 20000068/p38/abs3` deckt auch Satz 2 (Einvernehmen mit der
Dienststelle des Bundes bei Bundesleistungen). Vorschlag: Tag auf `p38/abs3/satz1`, Satz 2 modellieren oder mit Grund als nicht
modelliert führen.

## Klasse 4: Prosa und Stand

5. `frage_zufahrt_oeffentlich`: § 2 Abs 1 verlangt Unabhängigkeit vom Willen des Grundeigentümers »und dritter Personen«; die Antwort
   nennt nur den Grundeigentümer.
6. `AustrianLawLean/StmkStrG/Pflichten.lean`, `@nicht-modelliert 20000068/p47/abs3/satz2-4`: Satz 2 ist eine zwingende Inhaltsvorschrift
   (der Bescheid hat künftige Bestimmung und Erhaltung entzogener Straßenteile zu regeln); ‚Abwägung ohne Maßstab‘ trägt dafür nicht.
7. `AustrianLawLean.lean` importiert `StmkStrG.Oeffentlichkeit`, `Traeger` und `Enteignungsverfahren` noch nicht, und `stand/` führt
   diese Dateien nicht. Vor der Endprüfung integrieren und das Gate laufen lassen.

## Erledigungen des ersten Reviews

| Fund | Ergebnis der Nachprüfung |
|---|---|
| 1 Garage | Stimmt (`frage_garage`, an `Anrainer.zustimmungVon` gebunden, § 54 getrennt). |
| 2 Privatberechtigte | Feld und Satz stimmen; Reichweite zu eng beschrieben (Fund 2). |
| 3 Erhaltung, Interessentenwege | Landesstraßen und Interessentenwege stimmen; Gemeinde- und Begleitstraßen nicht (Fund 1); übernommene Straßen offen (Fund 3). |
| 4 bis 7 | Stimmen. |
| 8 bis 12 | Stimmen. |
| 13 bis 14 | Stimmen (§ 14 Abs 2 steht als nicht modelliert, § 1 als Annahme). |
| 15 | Noch offen (Fund 7). |

## Geprüft ohne Befund

§§ 3, 4, 5, 6, 54, § 8 Abs 1 bis 5, §§ 10 bis 12, 35 Satz 2, 37, 38 Abs 2, 4, 5, 39, 43 Abs 2, 45, 46, 57, § 16a Abs 1 bis 3, § 47 Abs 3
Satz 1, § 49, § 50 Abs 1 Satz 2 und Abs 2, § 51. Die übrigen Fragen (Spazierweg, Straßenfest, Auflassung, Vorliebe, Lärmschutz, Garage)
stimmen mit den eigenen Antworten. Wiederholte Lesung zu § 2: zehn Jahre (97/06/0184), Kumulation (2007/06/0248), einzige Zufahrt
(2011/06/0096, 2009/06/0092) tragen die Zuschreibung; Ergänzung siehe Fund 2. Wiederholte Lesung zu § 48: 94/06/0248, 96/06/0217 und
2006/06/0327 tragen die Zuschreibung für Bauvorhaben; Reichweite bei der Erhaltung siehe Fund 1.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Behoben: Eine fehlende Verordnung schließt nur bei Bau aus; bei Erhaltung von Gemeinde- und Begleitstraßen `offen`; Beispiel und Lesart ergänzt. |
| 2 | Besucher, Handwerker, Ärzte, Post und Zustelldienste der Berechtigten in Feldbeschreibung, Lesart, Befund und Antwort; Rechtssatz X06 angeführt. |
| 3 | Behoben: Pflichtfeld `uebernommeneBundesstrasse`; ohne Bescheid `offen` statt `nein`; Beispiel und Lesart ergänzt. |
| 4 | `@key` auf Satz 1 eingeschränkt, Satz 2 als nicht modelliert geführt. |
| 5 | Antwort nennt „und dritter Personen“. |
| 6 | Begründung in `Pflichten` berichtigt. |
| 7 | Importe und Stand entstehen mit dem Integrationsschritt. |
