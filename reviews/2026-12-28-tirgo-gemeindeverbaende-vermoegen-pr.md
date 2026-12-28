# Review vor dem PR: Tiroler Gemeindeordnung 2001, Gemeinderat, Verbände, Gemeindegut, Ortspolizei

Stand 28. Dezember 2026. Zweite semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne RIS-Abfragen (nur gespeicherte
Texte). Keine Rechtsauskunft. Klassen: 1 falsches Ergebnis, 2 zu fest oder Prüfung fehlt, 3 kleiner, 4 Text.

Klasse 1: kein Fund.

## Klasse 2

### 1. Überprüfungsausschuss des Verbandes „zulässig“ ohne die Unvereinbarkeiten

`TirGO/Verband.lean`, `ueberpruefungsausschussZulaessig`. § 140: Für die Verbandsorgane gelten die Bestimmungen über die Gemeindeorgane
sinngemäß, für „dem Überprüfungsausschuss nach § 109 der Überprüfungsausschuss nach § 138“. § 109 Abs 1: „Der Bürgermeister, der (die)
Bürgermeister-Stellvertreter, sonstige zur Anordnung Bevollmächtigte, der Amtsleiter, der Finanzverwalter und Kassenbedienstete dürfen dem
Überprüfungsausschuss nicht angehören.“ Die Funktion prüft nur Zahl und Gemeinderatsmandat und sagt `true`, auch wenn der Verbandsobmann im
Ausschuss sitzt. Vorschlag: in `ueberpruefungsausschussZahlUndMandat` umbenennen, im Docstring § 140 mit § 109 Abs 1 als nicht geprüft nennen
(oder Eingabe „Mitglied ist nach § 109 Abs 1 ausgeschlossen“).

### 2. Haftung „gedeckt“ ohne die Verordnung nach § 86 Abs 3

`TirGO/Gemeindegut.lean`, `haftungGedeckt`. § 86 Abs 3: „Die Landesregierung hat durch Verordnung Voraussetzungen für die Übernahme von
Haftungen, insbesondere eine Haftungsobergrenze, festzulegen.“ Der Docstring fragt „Darf eine Haftung übernommen werden?“, das Ergebnis ist
`.ja`, obwohl Voraussetzungen und Obergrenze der Verordnung nicht geprüft sind (nur unter „Nicht modelliert“ genannt). Vorschlag: Eingabe
`verordnungErfuellt : Wertung`, oder Docstring „Sind die Voraussetzungen des § 86 Abs 1 und 2 erfüllt? Die Verordnung nach Abs 3 ist nicht
geprüft“ und Name entsprechend.

### 3. „Marktbestimmt“ aus notwendigen Anforderungen

`TirGO/Gemeindegut.lean`, `marktbestimmt`. § 75 Abs 2: „Sie müssen eine dem Europäischen System volkswirtschaftlicher Gesamtrechnung
entsprechende Kostendeckung von mindestens 50 v. H., eine weitgehende Entscheidungsfreiheit und eine eigene Rechnungsführung aufweisen.“ Aus
dem „müssen aufweisen“ folgt nicht, dass jede Einrichtung mit diesen Merkmalen ein Betrieb mit marktbestimmter Tätigkeit ist; die Funktion
gibt dafür `.ja`. Vorschlag: `marktbestimmtAnforderungenErfuellt` mit Docstring „`ja` heißt nur: die drei Anforderungen sind erfüllt“.

## Klasse 3

4. `Ortspolizei.wirksamAm`: Ein „anderer Beginn“ vor der Kundmachung ergibt `true` auch für Tage vor der Kundmachung. Ob eine
   Verlautbarung (etwa eine Strafbestimmung nach § 18) zurückwirken darf, sagt § 60 Abs 5 nicht. Vorschlag: `b` vor der Kundmachung: `offen`
   bzw. `none`, oder die Annahme „nicht rückwirkend“ nennen.
5. `Ortspolizei.aushangBeginn`: Eine Störung, die erst nach vollendeten zwei Wochen behoben wird, setzt die Frist neu in Gang
   (Anschlag 4. 1., letzter Tag 18. 1., behoben 1. 3.: `.nein`). Die Eingabe kennt den Beginn der Störung nicht. Vorschlag: Annahme
   „Störung während der laufenden Frist“ im Docstring, sonst `offen`.
6. Ohne Geltungsbeginn, obwohl die Bestimmung erst ab einem Tag modelliert ist: `Verband.weitereSitzungRechtzeitig` (§ 135, ab 30. 6. 2025;
   antwortet auch für 2022) und `Ortspolizei.verzichtWirkt` (§ 60d, ab 20. 11. 2021). Vorschlag: `seit beginn135` bzw. `seit beginn18`.
7. `Verband.beschlussVersammlung`: `.angenommen` auch ohne Beschlussfähigkeit (1 Ja, 1 anwesend, 9 Mitglieder). Docstring: Beschlussfähigkeit
   ist vorausgesetzt (`versammlungBeschlussfaehig`), ebenso die Zuleitung an alle im Umlaufweg.
8. § 132: „Dieses Gesetz gilt für die durch Landesgesetze gebildeten Gemeindeverbände nur insoweit, als darin keine abweichenden Bestimmungen
   enthalten sind.“ `Verband.lean` und die Fragen zu Ausschuss und Haftung sprechen von jedem Gemeindeverband. Der Vorbehalt gehört in den Kopf.
   Das Prüfblatt führt §§ 130 bis 132 als „keine Wirkung“; für § 132 trifft das nicht zu.
9. Satznamen nicht projektweit eindeutig (AGENTS.md): `Mandat.nur_einmal` (auch `StGB/Strafrahmenaenderung.lean`),
   `Mandat.verzicht_grenzen` (auch `StmkGO/Mandate.lean`), `frage_amtstafel` (auch `Fragen/Befunde.lean`). Vorschlag: etwa
   `verlaengerung_nur_einmal`, `mandatsverzicht_grenzen`, `frage_amtstafel_tirol`.
10. `Mandat.mitgliederZahl`: Jede Einzelwahl in einer Gemeinde bis 100 Einwohner bleibt `none`, auch lange nach den nächsten allgemeinen
    Wahlen, wenn Art II Abs 2 sicher verbraucht ist. Vorsichtig, aber eine Lücke; im Kopf nennen.

## Klasse 4

11. `frage_verzicht_geburt`, `frage_kundmachung`, `frage_amtstafel`: Weder Frage noch Antwort nennen Tirol.
12. `Verband.zweite_immer`: „immer“ gilt nur mit Ladung, Obmann oder Stellvertreter, mindestens einem Anwesenden und ohne abweichende
    Satzung. Vorschlag: `zweite_ohne_quorum`.
13. `Verband.festsetzungsantragRechtzeitig`: Im Docstring sagen, dass `antrag` der Tag ist, der nach § 33 Abs 3 AVG zählt (Aufgabe zur Post),
    sonst wirkt das `.ja` beim Rückstandsausweis zu fest.
14. § 86 Abs 2 gilt für Haftungen „im Verantwortungsbereich der Gemeinde“; die Einschränkung fehlt in Docstring und `frage_haftung_unbefristet`.
15. `Verband.lean`, Kopf: VwGH Ra 2015/01/0184 steht ohne ECLI, und der Text liegt nicht bei den gespeicherten Entscheidungen; die Aussage
    zur Parteistellung konnte nicht nachgeprüft werden. Text speichern und prüfen, sonst den Satz streichen.

## Geprüft ohne Fund

* §§ 22, 23 Abs 6, 24, 26 (Stufen, Stichtage, 56 Tage, Monatsfrist, eine Woche), § 135 Abs 1, 3 und 5, § 141 Abs 2 bis 4 mit den Grenztagen,
  §§ 70, 72, 73, 81, 85, 87, §§ 18, 60b, 60d Abs 2. Die Antworten der Fragen stimmen in der Sache.
* Rechtsprechung: LVwG-2014/37/1480-9 (Zitat wörtlich im Rechtssatz), LVwG-2018/35/0382-10 (Verbot der Beweidung aufgehoben, örtliche
  Übung), VwGH 2009/17/0020 (frühere Kundmachung), LVwG-2018/23/0748-11 (frühere Fassung) stimmen mit den gespeicherten Texten.
* PRUEFBLATT „keine Wirkung“, nachgelesen: § 27 und § 60f bestätigt; §§ 130 bis 132 nicht (Fund 8).
* `site/fristen.md`, `altersgrenzen.md`, `meldepflichten.md`, `betraege.md`: keine zwingende Ergänzung.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Umbenannt in `ueberpruefungsausschussZahlUndMandat`; Docstring nennt § 140 mit § 109 Abs 1 als nicht geprüft. |
| 2 | Neue Eingabe `verordnungErfuellt : Wertung` in `haftungGedeckt`; Beispiele für `ja`, `offen`, `nein`. |
| 3 | Umbenannt in `marktbestimmtAnforderungenErfuellt`; Docstring: `ja` heißt nur, dass die Anforderungen erfüllt sind. |
| 4 | `wirksamAm` gibt bei einem früheren „anderen Beginn“ für Tage bis zur Kundmachung `none`. |
| 5 | Annahme „Störung während der laufenden Frist“ in Docstring und Lesarten. |
| 6 | `weitereSitzungRechtzeitig` und `verzichtWirkt` geben vor dem Geltungsbeginn `none`. |
| 7 | Docstring von `beschlussVersammlung` nennt die vorausgesetzte Beschlussfähigkeit und Zuleitung. |
| 8 | § 132 als Vorbehalt unter „Nicht modelliert“ und in der Fragendatei. |
| 9 | Umbenannt: `verlaengerung_nur_einmal`, `mandatsverzicht_grenzen`, `frage_amtstafel_tirol`. |
| 10 | Lücke unter „Nicht modelliert“ genannt. |
| 11 | Die drei Fragen nennen Tirol. |
| 12 | Umbenannt in `zweite_ohne_quorum`. |
| 13 | Docstring: maßgeblich ist bei Postaufgabe der Tag der Aufgabe. |
| 14 | Docstring und Frage nennen den Verantwortungsbereich der Gemeinde. |
| 15 | Rechtssatz vom RIS (gespeicherte Abfrage vom 28. 12. 2026) gelesen: er trägt die Aussage; ECLI im Dateikopf ergänzt. |
