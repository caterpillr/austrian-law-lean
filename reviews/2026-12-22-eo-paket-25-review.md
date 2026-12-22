# Review EO Paket 25 (PR #1247), §§ 484 bis 501, 503, 504

## Befunde

1. **Klasse 1, § 490 Abs 2 und Abs 7** (`p490/abs2`, `p490/abs7`), `EO/Uebergang484.lean`, `zahlung490` samt Kopf („widersprechen einander“) und `zahlung490_beispiele`: Für ein am 1. März 2008 anhängiges Verfahren mit früherer Versteigerung liefert das Modell `offen`, weil es einen Widerspruch annimmt. Richtig wäre `nein`: Abs 2 bestimmt, in welchen Verfahren die Fassung gilt, und wirkt nicht auf eine schon abgehaltene Versteigerung zurück (vor dem 1. März 2008 ist die Fassung nicht in Kraft, Abs 1); Abs 7 bestimmt für § 278 Abs 4 ausdrücklich, welche Versteigerungen erfasst sind. Beides ist nebeneinander erfüllbar. Folge: `zahlung490` fällt mit `p490abs7` zusammen. Wer die Spannung dennoch halten will, braucht sie als benannte Lesart mit beiden Ergebnissen; das ist eine Wertung der Prüfung.

2. **Klasse 2, abgelöste Fassungen** (z. B. `p486/abs11`, `p489/abs2`, `p493/t1`), `Uebergang484.lean` (`anwendbar484`, Kopf „Modellumfang“), ebenso `Uebergang497.lean` (`anwendbar497`): Die Funktionen antworten für jedes Ereignis nach dem Stichtag `ja`, auch wenn die Fassung längst ersetzt ist. Beispiel: `anwendbar484 .p489abs2` mit einem Verfügungsantrag aus 2026 ergibt `ja` für § 382g in der Fassung 2006, obwohl §§ 493 und 501 dieselbe Bestimmung später neu gefasst haben. Es fehlt mindestens die Annahme im Kopf und im Bericht: `ja` heißt nur, dass diese Übergangsregel nicht entgegensteht; spätere Änderungen sind nicht berücksichtigt.

3. **Klasse 4, § 503 Satz 2**, `Uebergang497.lean`, Befund „Beratung auch in alten Verfahren“: „Das geht der allgemeinen Grenze des § 502 Abs 7 vor“ steht als Feststellung. § 502 Abs 7 betrifft nur die Fassung der GREx, § 382f in der hier genannten Fassung stammt aus BGBl. I Nr. 202/2021. Besser als Lesart bezeichnen oder den Satz streichen.

4. **Klasse 4, Bericht**, Abschnitt „Ältere EO-Module, die eine dieser Bestimmungen nicht nennen“: Viele ältere Module nennen §§ 497/498 nicht (etwa zum Aufschiebungsantrag), die Tabelle zeigt nur die Fälle, deren Ereignis vor dem Exekutionsantrag liegen kann. Das Auswahlkriterium sollte dastehen; der Schlusssatz begründet nur die Regeln mit Exekutionsantrag.

Kein Befund bei Stichtagen, Richtungen und Inkrafttretenstagen.

## Zusatzfragen

**1. Stichtage** (Grenztage: letzter alter Tag = Stichtag, erster neuer = Folgetag):

| Bestimmung | Text / Ereignis | Modell (letzter alter Tag) | Urteil |
|---|---|---|---|
| § 486 Abs 1 | nach 31. 12. 2003, Exekutionsantrag oder neuer Vollzug | 31. 12. 2003 | richtig |
| § 486 Abs 2 | nach dem auf die Bekanntmachung folgenden Tag, Antrag | 7. 6. 2003 | richtig (Kundmachung 6. 6. laut Autor) |
| § 486 Abs 4, 5, 7, 8, 9, 10 (beide), 11 | nach 31. 12. 2003: Vollzugshandlung, Auftrag, Verwahrerbestellung, Versteigerung/Verkauf, Nichtvorfinden, Fälligkeit/Entstehen, Verfügungsantrag | 31. 12. 2003 | richtig |
| § 487 | nach 31. 12. 2004, Verstoß | 31. 12. 2004 | richtig |
| § 488 Abs 2 | nach 20. 10. 2005, Antrag | 20. 10. 2005 | richtig |
| § 488 Abs 3 | nach 20. 1. 2005, Titel | 20. 1. 2005 | richtig |
| § 488 Abs 4 bis 11 | nach 31. 8. 2005, je genanntes Ereignis (Abs 9: Ende oder Karenzbeginn) | 31. 8. 2005 | richtig |
| § 489 Abs 2 | nach 30. 6. 2006, Verfügungsantrag | 30. 6. 2006 | richtig |
| § 490 Abs 3, 4, 5, 7 | nach 29. 2. 2008: Antrag, Edikt, Pfändung, Versteigerung | 29. 2. 2008 | richtig |
| § 490 Abs 6 | nach 31. 12. 2007, Verteilungsedikt | 31. 12. 2007 | richtig |
| § 492 Abs 1 | nach 31. 3. 2009, Entscheidung 1. Instanz | 31. 3. 2009 | richtig |
| § 493 / § 494 | nach 31. 5. 2009 / 31. 12. 2009, Antrag | ebenso | richtig |
| § 495 Satz 2 / 3 | nach 30. 6. 2009 Zustellung / 30. 6. 2011 Exekutionsantrag | ebenso | richtig |
| § 497 Abs 1, 2, 5, 6, 8 bis 13 | nach 30. 9. 2014, je genanntes Ereignis | 30. 9. 2014 | richtig |
| § 497 Abs 3, 4 | nach 31. 12. 2014, Schriftsatz / Aufschiebungsantrag | 31. 12. 2014 | richtig |
| § 498 Abs 1 | nach 17. 1. 2017, einleitender Antrag | 17. 1. 2017 | richtig |
| § 498 Abs 3 bis 10 | nach 1. 1. 2017, je genanntes Ereignis | 1. 1. 2017 | richtig |
| § 499 Abs 1 / 2 | nach 31. 7. 2017 Stundungsentscheidung / 31. 12. 2018 Abfrage | ebenso | richtig |
| § 501 (beide Regeln) | nach 1. 1. 2020, Verfügungs- / Anpassungsantrag | 1. 1. 2020 | richtig |

**2. Vollständigkeit:** Alle Absätze und Sätze sind gerechnet oder zugeordnet; die „soweit nichts anderes bestimmt“-Klauseln (§ 486 Abs 1, § 490 Abs 1, § 497 Abs 1) sind durch die Sonderregeln abgebildet (welche Regel für eine Bestimmung gilt, wählt die Eingabe).

**3. Inkrafttreten:** alle 34 Tage der beiden Listen stimmen mit dem Text. `inKraft…` sagt nur „Beginn eingetreten“ (so dokumentiert); zum Überholtsein siehe Befund 2. Aufhebungen (§§ 292f, 292g; § 73a) stimmen. Die Kundmachungstage (6. 6. 2003, 13. 2. 2013, 22. 5. 2019) stehen in Docstrings bzw. Annahmen; offline nicht nachprüfbar.

**4. `nein`:** Vertretbar. Gefragt ist, ob die geänderte Fassung anzuwenden ist, nicht das Ergebnis der Sachnorm; eine Übergangsklausel „ist anzuwenden, wenn … nach dem“ verneint das für frühere Ereignisse. `Uebergang502` gibt „nicht geregelt“ nur für Sachergebnisse, `drittschuldner502` ebenfalls `.nein`. Einheitlich.

**5. § 490:** siehe Befund 1, `offen` trägt nach meiner Lesung nicht.

**6. § 501 am 1. 1. 2020:** `nein` folgt dem Text. Die neue Fassung ist in Kraft, auf diesen Antrag aber nicht anzuwenden; dass dann die alte weitergilt, ist der übliche Schluss, das Modell rechnet ihn nicht. Keine Lücke im Ergebnis.

**7. Allsätze:** stimmen. § 484-Modul: `p486abs1`, `p486abs2`, `p488abs2`, `p488abs5`, `p490abs3`, `p495satz3`; § 497-Modul: `p497abs1`; alle Stichtage vor 2021.

**8. Liste älterer Module:** Für Ereignisse, die vor dem Antrag liegen können, trägt sie (§ 411 ist in `Vollstreckbarerklaerungsrekurs411` genannt; § 80 Z 2 ist als § 407 Z 2 später neu gefasst). Zum Kriterium siehe Befund 4.

**9. `anhaengig502`:** Ergebnis unverändert (`nachStichtag502 t` und „nicht vor dem 1. 7. 2021“ sind für Kalendertage gleich, übrige Zweige identisch).

**10.** Sonst kein Fehler dieser Arten; die Zahlen des Berichts (12 und 8 Sätze, 20 Einträge, 10 Handmutanten) passen zum Code.

## Werkzeuge
* stellen `--streng` (drei Module): 90/90 Absätze, 128/128 Sätze, 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise.
* mutiere: nicht gelaufen (Auftrag: keine Mutation), kein MUTBERICHT; Angaben aus dem Paketbericht: 341/321/321/0/20, 187/169/169/0/18, 83/66/65/1/17 (gleichwertig). Nicht nachgeprüft.

## Satz für Satz
§§ 484, 485, 487, 489, 491, 492, 493, 494, 495, 496, 497, 499, 500, 501, 504: in Ordnung (Befund 2 betrifft die Anwendungsfunktionen allgemein). § 486: in Ordnung. § 488: in Ordnung. § 490: Befund 1. § 498: in Ordnung. § 503: Befund 3 (nur Prosa).

## Eigene Mutanten
Keine (nichts bauen).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
Build, Mutation, Gate; Hashes und Wortlautzitate (Automatik); Kundmachungstage; alte Fassungen; Rechtsprechung.

## Behebung

Commit `b8469812`, vom Hauptagenten am Diff gelesen.

1. `zahlung490` gestrichen; § 278 Abs 4 richtet sich nach § 490 Abs 7 (Lesart, Gegenlesart im Modulkopf), neuer Satz `sonderregel490`.
2. Docstrings, Annahmen und Bericht nennen, dass die Ablösung durch spätere Fassungen nicht gerechnet ist.
3. Satz zum Vorrang vor § 502 Abs 7 gestrichen.
4. Auswahlkriterium im Paketbericht ergänzt.
