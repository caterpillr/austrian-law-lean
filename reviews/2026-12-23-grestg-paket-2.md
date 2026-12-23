# GrEStG Paket 2: §§ 1 und 3 (23. Dezember 2026)

Branch `grestg-2`. Kein Gate, kein Vollbau, kein Seitenbau und keine Linkprüfung.

## Umfang

| Modul | Bestimmungen |
|---|---|
| `GrEStG/Abtretung` | § 1 Abs 1 Z 3 bis 5 |
| `GrEStG/Verwertungsbefugnis` | § 1 Abs 2 |
| `GrEStG/Mehrfacherwerb` | § 1 Abs 4 und 5, § 18 Abs 2w letzter Satz |
| `GrEStG/Gesellschaftsgrundstueck` | § 1 Abs 3 Z 2 Schlussteil Satz 2 und 3, Z 3 Satz 2, Z 5, 8, 9, § 18 Abs 2p Satz 6 / 2w vorletzter Satz |
| `GrEStG/Befreiungen` | § 3 Abs 1 Z 1, 3 bis 6, 8, 9 |
| `GrEStG/Betriebsfreibetrag` | § 3 Abs 1 Z 2 und 2a (samt Nacherhebung und Anzeigefrist) |
| `GrEStG/Ehewohnung` | § 3 Abs 1 Z 7 und 7a |
| `GrEStG/Realteilung` | § 3 Abs 2 |
| `Fragen/Wohnungskauf` | zwei Fragen: Hälfte an die Ehefrau, Betrieb der Mutter |

Was schon gerechnet war (`GrEStG/Steuer`: § 1 Abs 1 Z 1 und 2; `GrEStG/Anteile`: § 1 Abs 3 Z 1, 2, 4, 6, 7), ist nicht neu modelliert; die
Zuordnung steht als „siehe Modul“ in den neuen Modulen. `Anteile` und `Steuer` bleiben ohne Stellen-Marken, weil sonst die §§ 4 bis 7
(Paket 3) streng geprüft würden.

## Schnittstelle zu Paket 3 (§§ 4 bis 7)

* `Betriebsfreibetrag.steuerNachFreibetrag` und `Mehrfacherwerb` nehmen Bemessung und Gegenleistung als Zahlen; die Ermittlung (§§ 4 bis 6) ist
  Paket 3. `Betriebsfreibetrag` setzt auf `Steuer.einstufung`, `stufenSteuer` und `regelSteuer` auf.
* `Ehewohnung` und `Befreiungen` liefern den befreiten Wert; wie er in Stufentarif und Zusammenrechnung (§ 7) eingeht, ist offen.
* `Realteilung.steuerpflichtigerWert` liefert den Teil, auf den die Steuer erhoben wird.

## Lesarten

* **§ 1 Abs 1 Z 3:** Ob der Anspruch aus einem Meistbot ein Übereignungsanspruch ist, ist Eingabe (keine Entscheidung gefunden).
* **§ 1 Abs 2:** Bei bloßer Nutzung zählen nur besondere Umstände (VwGH 2004/16/0250, 2006/16/0004).
* **§ 1 Abs 4:** Gleiche Vertragspartner und dasselbe Grundstück als Voraussetzung (VwGH 2001/16/0477, 98/16/0377); ein älterer Rechtssatz zur
  Treuhand steht dagegen (Spannung im Modul). Für nicht genannte Paare: „nicht geregelt“.
* **§ 1 Abs 5 bis 30. Juni 2025:** Nur die Unternehmensgruppe ist genannt; ein Einzelerwerber ohne Gruppe bleibt offen, weder Gruppe noch derselbe
  Erwerber kürzt nicht. Die Fassung 2018 (Abs 2a und 3) knüpft mangels Anwendungsregel an die Entstehung der Steuerschuld an.
* **§ 1 Abs 3 Z 8 von August 2018 bis Juni 2025:** nur der Erwerb nach Abs 1 oder 2 (Wortlaut, ErläutRV 190 BlgNR 26. GP ‚nur dann‘).
* **§ 3 Abs 1 Z 2 lit d dritter Teilstrich:** übertragenes Viertel oder Beteiligung des Übergebers: beide Lesarten, offen bei Abweichung.
* **§ 3 Abs 1 Z 2 lit c Satz 2:** Verhältnis entgeltlich zu Grundstückswert; Cent abgerundet.
* **§ 3 Abs 1 Z 2 lit f:** Ende der fünf Jahre: der Tag zählt, die Verschiebung nach § 108 Abs 3 BAO bleibt offen (wie § 17).
* **§ 3 Abs 1 Z 7 und 7a über 150 m²:** befreit im Verhältnis 150 zur Fläche (keine Entscheidung gefunden).
* **§ 3 Abs 1 Z 7 Satz 2:** Ende der fünf Jahre wie bei Z 2; die fehlende Aufgabe der alten Rechte ist erst nach Ablauf der Dreimonatsfrist entscheidend.
* **§ 3 Abs 2:** sachenrechtliche oder wirtschaftliche Einheit (VfGH B 371/92 gegen VwGH).
* **§ 3 Abs 1 Z 3:** teilentgeltlich offen.

## Übergangsrecht

| Regel | Grundlage | Verhalten |
|---|---|---|
| Z 1 lit a | § 18 Abs 2d, verwirklicht ab 1. 1. 2002 | davor `none` |
| Z 1 lit b | § 18 Abs 2k, Entstehung ab 1. 1. 2013 | davor nur lit a |
| Z 2, 2a | § 18 Abs 2p, verwirklicht oder Tod ab 1. 1. 2016 | davor nicht gerechnet |
| Z 3 | § 18 Abs 2q, Entstehung ab 2016 | davor `none` |
| Z 4 | § 18 Abs 2t Z 2, ab 2020 | davor `none` |
| Z 7 | 2016 „soweit“; ab 1. 6. 2014 (§ 18 Abs 2m) „höchstens 150 m²“ samt alter Bemessung | davor nicht gerechnet |
| Z 7a | § 18 Abs 2p Satz 2, Tod ab 2016; § 18 Abs 2r ab 15. 8. 2018 | Schenkung auf den Todesfall bei Tod vor dem 15. 8. 2018 nicht befreit |
| Z 8, 9 | § 18 Abs 2m, ab 1. 6. 2014 | davor `none` |
| Abs 1 Z 3 bis 5, Abs 2, § 3 Z 5, 6, Abs 2 | Wortlaut ab 2002 gleich | ohne Stichtag |
| Abs 4 Satz 3 | § 18 Abs 2p Satz 1, Verwirklichung oder Tod ab 2016 Bemessungsgrundlage, davor Gegenleistung | gerechnet |
| Abs 5 | 2016 (Verwirklichung oder Tod); 15. 8. 2018 auch Abs 2a (Entstehung); 1. 7. 2025 Erwerber oder Erwerbergruppe (Entstehung) | vor 2016 nicht geregelt |
| Abs 3 Z 5 | ab 1. 7. 2025 | davor nein |
| Abs 3 Z 2 Schlussteil, Z 3 Satz 2 | ab 1. 7. 2025 (Entstehung) | davor kein Ergebnis |
| Abs 3 Z 8 | ab 1. 7. 2025 auch selbst hergestellt; 15. 8. 2018 nur Erwerb nach Abs 1 oder 2 | vor dem 15. 8. 2018 kein Ergebnis |
| Abs 3 Z 9 | ab 1. 7. 2025 | davor offen |
| Z 2 lit f (Nacherhebung) | Erwerb ab 2016 | davor kein Ergebnis |

`Uebergang` regelt die Stichtage; neu ist dort nur die Regel zu § 18 Abs 2r (15. August 2018). § 18 Abs 2w Satz 8 wird in `Mehrfacherwerb`, 2p Satz 6
und 2w Satz 7 in `Gesellschaftsgrundstueck` angewendet.

## Rechtsprechung

Am 23. 12. 2026: VwGH-Rechtssätze zu §1 (324), §1 Abs2 (46), §1 Abs4 (6), §3 (49), §3 Abs1 Z2 (14), §3 Abs2 (15) und VfGH zu §1 (3) und §3 (3)
geholt; gelesen wurden die zu den gerechneten Stellen passenden. Zu §3 Abs1 Z7 und 7a: 0 Treffer.

## Nicht modelliert

* Gemeinnützigkeit (§§ 34 ff BAO), behördliche Maßnahmen, Erwerbsunfähigkeit, Verwertungsbefugnis: Wertungen.
* Höhe der nachzuerhebenden Steuer (Z 2 lit f, Z 7), Wahlrecht § 18 Abs 2p Satz 3.
* Z 3 vor 2016, Z 4 vor 2020, Z 2, 2a vor 2016, Z 7 vor Juni 2014; § 18 Abs 2g und 2t Z 1.
* `Erklaerung` nimmt die Befreiung nach Z 1 lit b weiter als Eingabe.

## Mutation

Stand vor der Review-Behebung; die danach geänderten Definitionen stehen im Review-Bericht, Abschnitt ‚Erledigung‘.

`tools/mutiere.py`, `-j 1`, nach den Ergänzungen (Verwertungsbefugnis: erster Lauf, unverändert). Vorher 61 Überlebende, die Testlücken sind mit
zusätzlichen Sätzen geschlossen.

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| Abtretung | 21 | 18 | 3 |
| Verwertungsbefugnis | 8 | 7 | 1 |
| Mehrfacherwerb | 34 | 33 | 1 |
| Gesellschaftsgrundstueck | 34 | 31 | 3 |
| Befreiungen | 49 | 46 | 3 |
| Betriebsfreibetrag | 120 | 108 | 12 |
| Ehewohnung | 78 | 73 | 5 |
| Realteilung | 7 | 7 | 0 |

Die Überlebenden sind gleichwertig oder ohne rechtlichen Gehalt:
* vertauschte Argumente von `und`, `oder` und `||` (Abtretung, Verwertungsbefugnis, Mehrfacherwerb, Gesellschaftsgrundstueck samt
  `jeGrundstueck`, Befreiungen, Betriebsfreibetrag, Ehewohnung);
* Ehewohnung: die Grenze 150 m² als `≤ 149` bzw. `< 150` (bei 150 m² liefert die Verhältnisrechnung denselben Betrag), der 2014er Zweig ohne
  Verwirklichungstag (die Schuld entsteht nie vor der Verwirklichung; das Modell prüft diese Reihenfolge nicht), `wegfall` ohne Bezug (die erste
  Teilfrage ist dann schon offen oder bejaht);
* Betriebsfreibetrag: sieben Mutanten am Testhelfer `uebergabe`.

## Geänderte Ergebnisse

Keine veröffentlichten: `Uebergang` erhielt eine zusätzliche Regel (§ 18 Abs 2r), bestehende Ergebnisse bleiben. Die acht Module sind unveröffentlicht.

## Geänderte Signaturen

Nur an den neuen Modulen (Review-Bericht, Abschnitt ‚Erledigung‘).

## Nicht geprüft

* Gate, Vollbau, Website, Linkprüfung.
* Die älteren Fassungen nur so weit, wie die Stichtage sie brauchen.
* OGH-Entscheidungen nur aus der Vorbereitung eingeordnet, nicht neu abgefragt.

## Gate

Vollständiger Lauf am 23. Dezember 2026 auf Stand ae96798f (main a370d0fe enthalten): alle Prüfungen grün; die Negativkontrollen
wurden übersprungen, weil sich der Prüfcode nicht geändert hat. Dauer rund 25 Minuten.
