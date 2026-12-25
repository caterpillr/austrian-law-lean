# Review vor dem PR: NTG, übrige Tarife und Rahmenbestimmungen

Gegenstand: `NTG/Bemessung.lean`, `NTG/Sondertarife.lean`, `NTG/Zahlung.lean`, `NTG/Zeitgebuehr.lean`, `NTG/Zuschlaege.lean`,
`Fragen/NotariatstarifWeitere.lean`, die Änderung an `NTG/Tarif.lean`. Reihenfolge: zuerst Normtexte, Fragen und Signaturen
mit eigenen Antworten und Grenztagen, dann das Modell, zuletzt das frühere Review
(`reviews/2026-12-25-ntg-tarife-ausbau.md`). Nur der Zwischenspeicher `.ris-cache/`, keine Abfragen, kein Build.

## Ergebnis

Ein Fund der Klasse 1, sechs der Klasse 3, Unschärfen der Klasse 4. Die Tarifbeträge, Stufenbreiten, Grenzen und Deckel
der §§ 18 Abs 2, 19, 20, 20a und 22 bis 25 wurden gegen Wortlaut und Anmerkungen verglichen: keine Abweichung. Die Lesart
zu § 20 Abs 2 Z 7 und Z 8 (verrutschte Marken) ist aus der Reihe 2002, 2010, 2023 nachvollziehbar. Die Antworten der
gelesenen Fragen stimmen mit den eigenen überein.

## Klasse 1

### 1. § 5 Abs 8: Die Fassung 2013 wird über ihr Außerkrafttreten hinaus angewandt

`NTG/Bemessung.lean`, `fassung`, `gruendungsGrundlage` (`.neugruendung2013`), Kopf. `NOR40152098` trägt im RIS
„01.07.2013 28.02.2014“. Die nächste gelesene Fassung (`NOR40192167`) gilt ab 1. Juli 2017. Die Fassung dazwischen (1. März
2014 bis 30. Juni 2017; die Gesamtfassung nennt als Änderung BGBl. I Nr. 13/2014) wurde nicht gelesen: Sie liegt nicht im
Zwischenspeicher und steht nicht unter `historisch` in `stand/NTG-10002267.json`. Trotzdem gibt
`gruendungsGrundlage ⟨2015, 1, 1⟩ (beispielNeu 3499999)` sicher `some 100000`, und ein Beispiel hält das fest. Ebenso
ist die Aussage „Sie unterscheiden sich nur in Abs 8 und 8a“ für diese Fassung nicht belegt.

Vorschlag: die Fassung abrufen (`tools/ris.py "Notariatstarifgesetz" § 5 --datum 2015-01-01`) und modellieren, mit
Grenztagen 28. Februar und 1. März 2014. Sonst für diesen Zeitraum `none`.

## Klasse 3

### 2. § 5 Abs 8: Beglaubigung nach der allgemeinen Kapitalregel

`Bemessung.gruendungsGrundlage`. Abs 8 Satz 1 und 2 sprechen nur von der „Beurkundung eines Beschlusses“. Die
Beglaubigung nennen erst der Satz zum Neugründungsfall (2013), Satz 3 und Abs 8a. Laut Docstring gilt die Funktion für
„die Beurkundung oder Beglaubigung“; vor Juli 2013 und in allen nicht begünstigten Fällen gibt sie auch für eine
Beglaubigung den Nennbetrag. Vorschlag: Art der Amtshandlung als Eingabe (Beglaubigung im allgemeinen Fall `none`), oder
den Docstring auf die Beurkundung beschränken und die Erstreckung als Lesart nennen.

### 3. § 5 Abs 10: Welcher Tag zählt, fehlt

`Bemessung.feilbietungGrundlage` (`tag`). Nach Art. XII § 1 BGBl. I Nr. 68/2008 gilt die Änderung für Aufträge, die dem
Notar nach dem 31. Dezember 2008 erteilt werden; Feilbietungen auf Anträge, die vorher bei Gericht eingelangt sind,
bleiben beim alten Recht. Weder Docstring noch Kopf sagen, dass `tag` der Tag der Auftragserteilung ist; wer den Tag der
Feilbietung einsetzt, bekommt für einen Auftrag von 2008 die neue Regel. Vorschlag: im Docstring und unter
„Geltungsbeginn“ nennen.

### 4. § 21 Satz 2: Zuschlag ohne seine Voraussetzung

`Sondertarife.durchfuehrungMitErv` (und `durchfuehrung`). Die 9,10 Euro stehen nur in § 21, für Geschäfte nach den §§ 18
Abs 2, 19 Abs 2 und 20 Abs 2. § 20a Abs 3 Satz 2 (Feilbietung) kennt sie nicht. `durchfuehrung` dient laut Docstring
beiden Fällen, `durchfuehrungMitErv` hat keine Eingabe dafür und gibt für eine Feilbietung 9,10 Euro zu viel. Vorschlag:
Eingabe für den Fall (§ 21 oder § 20a Abs 3) mit Beispiel, mindestens den Satz im Docstring.

### 5. § 13 Abs 1: „kann verlangen“ wird zu einem festen Nein

`Zahlung.faellig`. „Der Notar kann die Zahlung der Gebühr unmittelbar nach beendeter Tätigkeit verlangen.“ Das Modell
gibt vor der Beendigung `false`. Ein Verbot sagt der Satz nicht. Vorschlag: `Wertung` mit `.offen` vor der Beendigung,
oder die Funktion (eine Identität) streichen und die Stelle nur zitieren.

### 6. § 6: Unmögliche Eingabe ergibt eine Gebühr

`Zeitgebuehr.Zeitaufwand.minuten`, `zeitgebuehrAus`. Mehr Minuten mit fester Gebühr als insgesamt klemmen auf 0 und
liefern `some 0`. Vorschlag: `zeitgebuehrAus` gibt dann `none`. Ebenso nimmt `Zuschlaege.nachtzeit` Minuten ab 1440 an
(`.ja`); dort `.offen`.

### 7. Satznamen sagen mehr als der Beweis

* `Zeitgebuehr.wertgebuehr_nur_bei_beurkundung`: zeigt nur an einem Zahlenpaar den Vertrag (Z 3) gegen die Beurkundung,
  nicht Z 1 und Z 2. Vorschlag: Satz für alle `t ≠ .beurkundung` und alle Werte.
* `Zuschlaege.mehrere_geschaefte_summe`: beweist nur den Fall ohne eigenständige Geschäfte, keine Summe. Vorschlag:
  `mehrere_geschaefte_ohne_eigene`, oder die Summe beweisen.

## Klasse 4

* `Fragen/NotariatstarifWeitere.lean`, `frage_testament`: Der Name steht schon in `Faelle/Lehrling.lean`. Satznamen sind
  projektweit eindeutig; etwa `frage_testament_zeitgebuehr`.
* `Sondertarife`, Kopf: „dass er das Dreißigprozentige des Betrags 2010 ist“ ist falsch; es sind 130 vH (30 vH Zuschlag).
* Fassungsangaben: `Sondertarife` (§§ 19, 20, 22, 24, 25), `Zeitgebuehr` (§ 26) und `Zuschlaege` (§ 4a) nennen
  „BGBl. I Nr. 132/2001“; die Dokumente sagen „zuletzt geändert durch BGBl. I Nr. 98/2001“ (132/2001 nur bei § 23, dazu
  § 17a).
* `Zuschlaege.erhoehungZulaessig`: Der Docstring ist verstümmelt („… nicht? Ob weniger … Ist sie innerhalb …“). Er sollte
  auch sagen, dass § 3 Abs 1 nur die Wertgebühr erfasst, nicht die Zeitgebühr.
* `Zuschlaege.nachParagraph9`: Die Eingabe `urkunde` ist nicht erklärt. Eine unbrauchbare Beurkundung, als „Urkunde“
  eingegeben, bleibt gebührenpflichtig.
* `Zuschlaege.pensionierung_kein_verschulden`: entfaltet nur `unvollendet` mit `verschuldet = false`; die Pensionierung
  kommt im Satz nicht vor. Als ausgewiesen kennzeichnen.

## Nachgelesen aus dem Prüfblatt

§ 1 (Anwendungsbereich), § 15 (Verzeichnis; Abs 2 verlangt den Ausweis der Erhöhungen nach § 3, ohne genannte Folge für
den Betrag) und § 36 (gilt für Tätigkeiten nach dem 31. Dezember 1973): Die Einstufung trifft zu.

## Früheres Review

Die Behebungen stehen im Code: § 12 `offen` samt Spannung, `freierTagW` vor 2000 `offen`, Aufrundung nach § 11, der
`@nicht-modelliert`-Tag ist weg, Rundungsbeispiele, `kombiniert` mit drei Lesarten, `lesarten_deckelung_24_25`, die Frage
zur Behinderung, die Modultabelle ohne Börsenkurs. Die Einträge in `stand/` sind da,
`tools/module_erzeugen.py --pruefen` ist grün.

Keine Rechtsauskunft.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| 1 (§ 5, Fassung 2014 bis 2017) | Fassung `NOR40161281` und Art 25, 29 BGBl. I Nr. 13/2014 gelesen; eigene Fassung `neugruendung2014` ohne Grenze beim Stammkapital; für Juli 2013 bis Februar 2014 mit mindestens 35 000 Euro `none` (Lesart im Kopf). |
| 2 (Grundregel bei Beglaubigung) | Als Lesart in der Dokumentation der Funktion genannt. |
| 3 (Stichtag der Feilbietung) | Im Kopf, Geltungsbeginn: Tag der Auftragserteilung. |
| 3 (ERV-Zuschlag) | Dokumentation beschränkt auf § 21. |
| 3 (Fälligkeit) | `faellig` gibt vor Ende der Tätigkeit `offen`. |
| 3 (unmögliche Zeiten) | `zeitgebuehrAus` gibt `none`, `nachtzeit` ab Minute 1440 `offen`. |
| 3 (Satznamen) | `wertgebuehr_nur_bei_beurkundung` für alle anderen Tätigkeiten bewiesen; Satz umbenannt in `mehrere_geschaefte_ohne_eigene`. |
| 4 | Doppelter Name, Prozentangabe, Nummer der Novelle und Dokumentationen berichtigt; `pensionierung_kein_verschulden` ausgewiesen. |

## Nachtrag der Schlussprüfung

* Alle Tarifbeträge und Rahmen der §§ 18 Abs 2 bis 25 mit einer unabhängigen Auswertung der Anmerkungen im RIS verglichen: keine
  Abweichung außer der ausgewiesenen Lesart zu § 20 Abs 2 Z 7 und Z 8.
* Die zitierten Rechtssätze im RIS gelesen. RS0071102 lässt die an der Tätigkeit teilnehmenden und interessierten Personen haften;
  das steht jetzt in der Spannung zu § 12 (Ergebnis bleibt `offen`).
* § 14 Abs 1 Satz 2 und Abs 3 unter „Nicht modelliert“ ergänzt; drei Fragen klarer gefasst.
