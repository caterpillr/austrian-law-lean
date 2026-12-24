# Unabhängige Gegenprüfung: KHVG, Fristende an freien Tagen (§§ 14, 14a, 16, 27, 29)

Gegenstand: `KHVG/Laufzeit.lean`, `KHVG/Direktanspruch.lean`, `KHVG/LaufzeitAllaussagen.lean`, `Fragen/Kfzversicherung.lean`, der
Befund in `site/befunde.md` und das Prüfblatt. Quellen: die gespeicherte RIS-Gesamtfassung und die gespeicherten Einzelseiten;
kein neuer RIS-Abruf, kein Lean-Lauf (alle Werte unten sind aus den Definitionen von Hand gerechnet). Ablauf: erst Gesetzestext
und eigene Grenztage, dann der Diff; das frühere Review `reviews/2026-12-24-khvg-fristende.md` erst danach.

Die eigenen Grenztage (§ 14a: 28. 1. 2027 bis 1. 3.; § 16: 30. 1. bis 15. 2.; § 29: 30. 1. bis 1. 3.; § 27: 6. 3. 2028 bis
8. 3. 2038; § 14: 27. 2. ja, 28. 2. offen; Karfreitag 2027 offen bis 30. 3.) stimmen mit dem Modell überein. Die Funde liegen
bei den gesuchten anderen Fällen.

## Klasse 1: falsches Ergebnis

### 1. `verjaehrungEnde` rechnet die COVID-Hemmung pauschal mit 40 Tagen

`KHVG/Direktanspruch.lean`, `verjaehrungEnde`, `covidLaeuft`. § 2 1. COVID-19-JuBG: „Die Zeit vom Inkrafttreten dieses
Bundesgesetzes bis zum Ablauf des 30. April 2020 wird […] nicht eingerechnet.“ Nicht eingerechnet werden kann nur Zeit, in der die
Frist schon lief. Schadenereignis am 30. April 2020: Das Modell gibt `offen` zwischen 30. 4. 2030 und 11. 6. 2030. Die Hemmung
kann dort höchstens null Tage beitragen; eine Klage am 1. 6. 2030 ist nach jeder Lesart zu spät (ohne die Hemmung nach § 27
Abs 2). Das Repository rechnet das in `AHG.Haftung.covidTage` richtig (`covidBis - max beginn (covidVon - 1)`).

Vorschlag: im verlängerten Ende `covidTage` statt `40` verwenden; Beispiel mit Schadenereignis 30. 4. 2020.

### 2. Ende am Samstag, 21. März 2020: entschieden, obwohl die Frist in die Hemmung reichen kann

`covidLaeuft`. Schadenereignis am 21. März 2010: Der zehnte Jahrestag ist Samstag, der 21. 3. 2020, `covidLaeuft` ist `false`,
Ergebnis `.am` 23. 3. 2020. Nach der Verschiebung, die das Modell selbst anwendet, lief die Frist am 22. März noch.
`AHG.Haftung.covidTage` führt genau diesen Fall als zweite Lesart (`guenstig`, „Ende am 21. März 2020“). Vorschlag: mit Fund 1
über `covidTage … false` und `… true` rechnen (oder `ABGB.VerjaehrungKlage.endeMitCovid` wiederverwenden, dann `offen`, weil die
Anwendung auf § 27 offen ist).

### 3. § 14a: Mitteilungen 1995 bis 1999 ergeben `ja` Jahre nach Fristablauf

`KHVG/Laufzeit.lean`, Abschnitt `## Geltungsbeginn`: „die Funktionen haben darum keine zeitliche Schranke“, gestützt auf die
Fassung ab 12. April 1995. `Datum.toTag` ist vor 2000 unbrauchbar (`tageVorJahr` klemmt bei 2000).
`kuendigungBeiErhoehung ⟨1996, 1, 10⟩ ⟨1999, 1, 20⟩`: Tageszahlen 9, 19, Fristende 40, Ergebnis `.ja`, drei Jahre zu spät. Die
alte `Bool`-Funktion rechnete ebenso; neu ist die Zusage, die Funktion gelte ohne Schranke.
Außerdem sagt der Abschnitt nichts über die Zeit vor dem 12. April 1995 (dort § 36 Abs 3 und § 37a Abs 1), die Funktion antwortet
aber auch dafür.

Vorschlag: `offen` für Mitteilungen vor dem 1. Jänner 2000 (wie bei § 16 vor 2007) oder mindestens die Annahme „alle Daten ab
2000“ wie in `KHVG/Direktanspruch.lean`; den Satz im Geltungsbeginn entsprechend ändern.

## Klasse 2: Widerspruch oder unehrlicher Typ

Keiner.

## Klasse 3: fehlender Teil

### 4. § 17 Abs 2: Prämienerhöhung ohne Kündigungsrecht nach § 14a

`kuendigungBeiErhoehung`, Annahme 4, `frage_kuendigung_praemienerhoehung`. § 17 Abs 2 (Prämienerhöhung nach Bestandsübertragung zur
Sanierung): „Der Versicherungsnehmer kann den Versicherungsvertrag, sobald er diese Mitteilung erhalten hat, zum Ende der
Versicherungsperiode kündigen. § 14a ist nicht anzuwenden.“ Das Modell antwortet auch dort mit der Monatsfrist des § 14a und
`kuendigungWirksamAb`. Das Modul nennt die Ausnahme nirgends; das Prüfblatt führt § 17 als „kein Effekt: nicht modelliert“.
Vorschlag: in Annahme 4 und „Nicht modelliert“ nennen.

## Klasse 4: Text

### 5. „zählt der Montag“

`site/befunde.md`, Überschrift „Endet die Kfz-Frist am Wochenende, zählt der Montag.“ Mitteilung am 27. 2. 2027: Ende Samstag,
27. 3., der Montag ist Ostermontag, letzter Tag ist Dienstag, der 30. 3. Vorschlag: „zählt der nächste Werktag“.

## Hinweise (Bestand, nicht gezählt)

* `kuendigungBeiErhoehung` gibt vor der Mitteilung `.nein`. Der Text sagt nur, wann die Frist zu laufen beginnt.
* `kuendigungWirksamAb ⟨2027, 1, 28⟩` enthält den 28. 2. als möglichen Wirkungstag, auch wenn erst am 1. 3. gekündigt wird
  (Folge der Lesart in Annahme 3; die Funktion kennt den Tag der Erklärung nicht).

## Prüfblatt

Drei Einträge „ohne Wirkung“ nachgelesen:

* §§ 1 bis 13: Die Wochenfrist des § 6 Abs 1 ist in `KHVG/Obliegenheit.lean` schon verschoben. Stimmt.
* §§ 15, 17 bis 23: keine geänderte Funktion rechnet diese Fristen; § 17 Abs 2 schränkt aber § 14a ein (Fund 4).
* §§ 29a, 29b: Dreimonatsfrist des Versicherers, von keiner Funktion gerechnet und unter „Nicht modelliert“ genannt. Stimmt.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | behoben: `covidHoechstTage` zählt nur die Tage der COVID-Zeit nach dem Schadenereignis; Beispiel an den Grenzen |
| 2 | behoben: `covidLaeuft` erfasst den Jahrestag am Samstag, 21. März 2020 (als Lesart genannt) |
| 3 | Text berichtigt: Die Funktionen haben keine zeitliche Schranke und setzen Daten ab 2000 voraus; die Rechnung selbst ist unverändert |
| 4 | § 17 Abs 2 in Annahme 4, unter „Nicht modelliert“ und in der Frage genannt |
| 5 | „nächste Werktag“ statt „Montag“ |
