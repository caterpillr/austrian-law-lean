# Review: Abschussplan und Jagdverbote, Niederösterreich und Oberösterreich

Geprüft: `AustrianLawLean/NOeJagdG/Abschuss.lean`, `NOeJagdG/Verbote.lean`, `OoeJagdG/Abschuss.lean`, `OoeJagdG/Verbote.lean`
und die NÖ- und OÖ-Fragen in `Fragen/JagdAbschussNoeOoeBgldVbg.lean`, gegen die Gesetzestexte vom 27. Dezember 2026.
Zuerst wurden Normtext und Fragen ohne die Funktionsrümpfe gelesen, dann der Code. Die Gegenbeispiele sind aus den Definitionen
von Hand gerechnet, nicht mit Lean ausgeführt. Keine Rechtsauskunft.

## Klasse 1 (falsches Ergebnis)

### 1.1 Auer- und Birkhahnen im Wildgehege
`NOeJagdG/Abschuss.lean`, `verfuegungNoetig` (und `verfuegungNoetigAm`). § 83 Abs 7: „Auf das in Wildgehegen gehaltene
Schalenwild finden die Abs. 1 bis 5 keine Anwendung.“ Die Funktion nimmt mit `!imWildgehege && …` auch Auer- und Birkhahnen aus:
`verfuegungNoetig .auerBirkhahn true = false`, obwohl § 83 Abs 1 für sie weiter gilt.
**Vorschlag:** `w == .auerBirkhahn || (w == .schalenwild && !imWildgehege)`, dazu Beispiel `verfuegungNoetig .auerBirkhahn true = true`.

### 1.2 Bleischrot auf dem Weg zur Jagd
`OoeJagdG/Verbote.lean`, `bleischrotVerbot`. § 60 Abs 1 Z 15 lit b verbietet „das Mitführen solcher Munition während der Jagd in
Feuchtgebieten oder auf dem Weg zur Jagd in Feuchtgebieten“. Die Grenze `meter ≤ 100` gilt im Code auch für den Weg:
`bleischrotVerbot 1 1000 false true false = false`. Wer auf dem Weg ist, ist meist weiter als 100 m entfernt.
**Vorschlag:** Den Weg als eigene Eingabe ohne Abstandsbedingung führen:
`1 ≤ blei && ((meter ≤ 100 && (verschiessen || jagdDort && !dargelegt)) || (aufDemWeg && !dargelegt))`.

### 1.3 Treibjagd mit Tattag
`NOeJagdG/Verbote.lean`, `treibenVerbotenAm`. Monat und Tag kommen aus `t`, nicht aus dem Stichtag (anders als bei
`brackierVerbotenAm` und `treibjagdSperrzeitAm`). Für den Stichtag 1. Mai 2026 und `t.monat = 10` ist das Ergebnis `some false`,
obwohl die Sperrzeit des § 95 Abs 1 Z 6 („1. Februar bis 15. September“) läuft.
**Vorschlag:** `treibenVerboten { t with monat := stichtag.monat, tag := stichtag.tag }`.

## Klasse 2 (zu bestimmt oder Bedingung fehlt)

### 2.1 Nachtzielhilfe bei Rotwild nur auf Kahlwild
`OoeJagdG/Verbote.lean`, `nachtzielhilfeErlaubt`. § 60 Abs 1 Z 5: „die Bewilligung ist auf Kahlwild einzuschränken, es sei denn,
dass der für die Bewilligung maßgebliche Zweck durch Abschuss von Kahlwild nicht erreicht wird“. `bewilligungZ5 && w == .rotwild`
erlaubt auch den Hirsch. **Vorschlag:** `bewilligungZ5` als „Bewilligung, die Nachtzielhilfe und dieses Stück umfasst“ ausweisen
oder eine Eingabe `vonBewilligungUmfasst` ergänzen.

### 2.2 Frage zum Nachtzielgerät in Niederösterreich
`frage_noe_nachtziel`. Die Frage sagt nichts über den Schulungskurs, die Antwort beginnt trotzdem mit „Nein“. „Mit Kurs wäre es,
bei Jagdkarte und schriftlicher Zustimmung, erlaubt“ lässt weg, dass nur Geräte verwendet werden dürfen, die die Verordnung nach
§ 95 Abs 1 Z 4 festlegt (nicht modelliert). Bei Jagdgesellschaften braucht es die Zustimmung des Jagdleiters.
**Vorschlag:** In die Frage „ohne Schulungskurs“ aufnehmen und die Antwort um „mit einem nach der Verordnung zugelassenen Gerät“
ergänzen.

### 2.3 Meldung nach zwei Wochen trotz „unverzüglich“
`OoeJagdG/Abschuss.lean`, `meldungSchalenwild`. Ein Abschuss nach § 46 Abs 4 (kümmerndes oder verletztes Wild) „ist der
Bezirksverwaltungsbehörde unverzüglich zu melden“, ebenso der Abschuss nach § 43 Abs 1. Die Funktion gibt am 14. Tag `ja`.
**Vorschlag:** Im Docstring sagen, dass sie nur die Frist des § 46 Abs 1 meint und diese beiden Fälle nicht erfasst.

### 2.4 Planpflicht ohne den ausdrücklichen Vorbehalt
`NOeJagdG/Abschuss.lean`, `planPflicht`: `false` im zweiten Jahr, obwohl § 81 Abs 1a für revierübergreifende Abschüsse „jährlich
bis längstens 31. März“ einen Plan verlangt. `OoeJagdG/Abschuss.lean`, `planNoetig`: `false` für anderes Wild, obwohl die
Verordnung nach § 45 Abs 7 den Kreis erweitern kann. Beides steht nur unter „Nicht modelliert“.
**Vorschlag:** In beiden Docstrings nennen („nach Abs 1; Abs 1a bzw. Verordnung nach Abs 7 nicht erfasst“).

### 2.5 Fangschuss in der Kastenfalle
`NOeJagdG/Verbote.lean`, `schussVerboten`: § 95 Abs 2 nimmt auch „Langwaffen zur Abgabe von Fangschüssen auf in Kastenfallen
gefangenes Schwarzwild“ aus; die Funktion gibt dort etwa bei Posten `true`. Im Dateikopf erklärt, im Docstring nicht.
**Vorschlag:** Im Docstring ergänzen oder eine Eingabe `kastenfalleLangwaffe` führen.

## Klasse 3 (fehlende Prüfung)

Keine eigenen Funde; die Sätze zu 1.1 bis 1.3 gehören zu den Korrekturen (je ein Grenzbeispiel).

## Klasse 4 (Text)

### 4.1 `planGeltung`: Docstring widerspricht dem Code
`OoeJagdG/Abschuss.lean`. Der Docstring sagt „Das Ende der Behördenfrist wird nicht verschoben …, ein Bescheid am 57. Tag kommt zu
spät.“ Der Code ruft `rechtzeitigMitOderOhneVerschiebung` und gibt auf freien Tagen `none`: Mit `beginn` 15. April 2028 endet die
Frist am Samstag, 10. Juni; ein Bescheid am 11. Juni (57. Tag) ergibt `none`.
**Vorschlag:** Entweder ohne Verschiebung rechnen (`Datum.le f ende`) oder den Docstring auf „dazwischen offen“ ändern. Wird
ohne Verschiebung gerechnet, ist das Ergebnis eine Lesart und gehört auch zu den Wortlautfragen im Dateikopf.

### 4.2 Werkzeugsprache in der Antwort
`frage_noe_nacht`: „… sagt das Modell nicht.“ **Vorschlag:** „Ob der Schuss sonst weidgerecht ist, ist damit nicht gesagt.“

### 4.3 Oberösterreich: „nein“ ist keine Erlaubnis
`OoeJagdG/Verbote.lean`, Dateikopf: Der Hinweis, den `NOeJagdG/Verbote.lean` hat (`false` oder `nein` heißt nicht, dass die
Schussabgabe erlaubt ist), fehlt. Er ist auch hier nötig (Schonzeit § 42, örtliche Verbote § 61, Verordnung nach § 56 Abs 5).

## Prüfblatt und Rechtsprechung

Stichproben zu „kein Einfluss“: NÖ §§ 1, 3, 142 und OÖ §§ 42, 47, 51, 54, 55 ändern keine der gerechneten Regeln. Die Abfrage
‚JagdG NÖ 1974 §95‘ (VwGH) wurde wiederholt: 5 Treffer wie angegeben.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1.1 | behoben: `verfuegungNoetig` nimmt für Wildgehege nur Schalenwild aus |
| 1.2 | behoben: `bleischrotVerbot` führt den Weg zur Jagd als eigene Eingabe ohne Abstandsbedingung |
| 1.3 | behoben: `treibenVerbotenAm` nimmt Monat und Tag aus dem Stichtag |
| 2.1 | behoben: Eingabe `bewilligungFuerDiesesStueck`, Kahlwild-Einschränkung im Doc-Kommentar |
| 2.2 | behoben: Frage nennt „ohne Schulungskurs“, Antwort die Geräte laut Verordnung |
| 2.3 | behoben: `meldungSchalenwild` nennt die Fälle mit unverzüglicher Meldung |
| 2.4 | Doc-Kommentare von `planPflicht` und `planNoetig` nennen den Vorbehalt |
| 2.5 | Doc-Kommentar von `schussVerboten` nennt die Kastenfallen-Ausnahme |
| 4.1 | behoben: Doc-Kommentar folgt dem Code (freies Ende offen) |
| 4.2 | behoben |
| 4.3 | behoben: Hinweis im Dateikopf |
