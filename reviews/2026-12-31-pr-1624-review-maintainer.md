# Review PR 1624 (Tiroler Bergsportführergesetz, Vbg. Volksabstimmung, Vbg. Spielapparate, Oö. Verordnung)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

## Ergebnis

| Klasse | Zahl |
|---|---|
| K1 falsches Rechtsergebnis | 0 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 3 |
| K3 fehlende Prüfung | 5 |
| K4 Text | 7 |

**Vor dem Merge beheben: 1 bis 5.** Die übrigen können folgen.

## K2

### 1. `erteilbar` sagt `ja` aus nur notwendigen Bedingungen
`AustrianLawLean/VbgSpielG/Bewilligung.lean:133` (und das Beispiel `erteilbar … = ja`, um Zeile 223).
Norm, § 2 Abs 2: „Eine Bewilligung darf nur erteilt werden, wenn …“
Die Funktion prüft Abs 2 und 3, nicht die Obergrenzen des Abs 5 und nicht das Verbot des § 4. `ja` wirkt wie „ist zu erteilen“.
Vorschlag: nur `nein` oder `offen` liefern (bzw. ein Typ „kein Hindernis nach Abs 2 und 3 ersichtlich“) oder Abs 5 und § 4 einbeziehen.

### 2. „Kein Gewinn“: Umkehrschluss auf das Bundesrecht
`AustrianLawLean/Fragen/Spielapparate.lean:29`, `site/beitraege/befunde/APneu.md:96`.
„Ausgenommen sind nur die Fälle, in denen das Gesetz wegen Bundesrecht oder für bestimmte Spiele nicht gilt“ liest sich, als wäre der Automat dann erlaubt. Gerade dann gilt das Glücksspielgesetz des Bundes: Glücksspielautomaten außerhalb einer Bewilligung oder Konzession sind verboten, und § 52 GSpG droht viel höhere Strafen an (bis 60.000 Euro, je Gerät Mindeststrafen, Verfall).
Vorschlag, anfügen: „Dann gilt das Glücksspielgesetz des Bundes, das solche Automaten ohne Bewilligung oder Konzession verbietet und viel strenger bestraft.“
Dasselbe in der Strafen-Frage (`Fragen/Spielapparate.lean:55` ff.): Die 3.000 Euro gelten nicht für Geldspielautomaten nach Bundesrecht.

### 3. Zwei Antworten zum 16. Geburtstag
`AustrianLawLean/VbgVolksabstG/Abstimmung.lean:255` (`sechzehnJahreAm`, Test Zeile 407) gegen `VbgVolksabstG/Stimmrecht.lean:99` (`sechzehnAm`).
Die alte Funktion sagt am Vortag des 16. Geburtstags „vollendet“, die neue `offen` (VwGH 95/08/0240 gegen 84/03/0354).
§ 2 Abs 1 verlangt, dass das 16. Lebensjahr vollendet ist; der Vortag ist nach dem neuen Modul ungeklärt.
Vorschlag: `sechzehnJahreAm` entfernen oder aus `sechzehnAm` ableiten, Test anpassen.

## K3

### 4. Oö: die Rechtsfolge fehlt und ist falsch verortet
`AustrianLawLean/OoeSpielV/Aggression.lean:47`; `Fragen/Spielapparate.lean:69` ff. und 82 ff.
Der Modulkopf sagt, die Folge ergebe sich „etwa“ aus dem Oö. Spielapparategesetz 1999. Sie steht im Oö. Jugendschutzgesetz 2001, der Grundlage der Verordnung:
- § 9 Abs 1: solche Gegenstände dürfen Jugendlichen nicht angeboten oder zugänglich gemacht werden; Abs 3: Anbieter müssen sie ausschließen (LOO40013925).
- § 9 Abs 3a: „Jugendlichen ist der Erwerb, Besitz und Gebrauch von Medien, Datenträgern und Gegenständen sowie die Inanspruchnahme von Dienstleistungen gemäß Abs. 2 verboten.“
- § 2 Z 1: Jugendliche sind unter 18 (LOO40027111).
- Strafen: Erwachsene bis 7.000 Euro (§ 12 Abs 1, LOO40024479); Jugendliche begehen eine Verwaltungsübertretung (§ 13 Abs 1 Z 8, LOO40024480; Absehen und soziale Leistungen möglich).

Vorschlag: Kopf berichtigen; in beiden Fragen als Ergebnis und nächsten Schritt nennen: „Ein solches Spiel dürfen Sie unter 18 weder erwerben noch besitzen oder benutzen, und niemand darf es Ihnen zugänglich machen (§ 9 Oö. Jugendschutzgesetz 2001).“

### 5. Vorarlberg: eine Ausnahmeverordnung fehlt ganz
`AustrianLawLean/VbgSpielG/Bewilligung.lean:39` und 68; `Fragen/Spielapparate.lean:46`.
Verordnung über eine Ausnahme von Spielapparaten von der Bewilligungspflicht (Gesetzesnummer 20001504, seit 27. August 2019), § 1 (LVB40038643): „Von der Bewilligungspflicht nach § 2 des Spielapparategesetzes ausgenommen sind: a) Pfeilwurfsportgeräte, b) Tischfußballspielgeräte, c) Tischkegelbahnen, d) Tisch-Airhockeygeräte.“
Wer Dart oder Tischfußball aufstellt, findet das im PR nicht.
Vorschlag: Verordnung aufnehmen; in der Frage: „Dart, Tischfußball, Tischkegelbahnen und Tisch-Airhockey brauchen keine Bewilligung.“

### 6. §§ 5 bis 8 des Spielapparategesetzes
`VbgSpielG/Bewilligung.lean:60` ff. („Nicht modelliert“), `Strafen.lean:60`.
Die Pflichten des Inhabers (§ 5: ständige Überwachung, Stellvertreter; § 6: Zutritt und Überprüfung) sind strafbar (§ 9 Abs 1 lit b), aber nicht gerechnet und in der Liste nur teilweise genannt. § 7 Abs 2 ist nur als „nicht in diesem Paket“ vermerkt: Wer einen entfernten Apparat nicht innerhalb der veröffentlichten Frist von mindestens einem Monat anmeldet, verliert das Eigentum samt Geld an das Land.
Vorschlag: §§ 5 bis 8 und 10 je mit Grund auflisten; § 7 Abs 2 als Frist rechnen.

### 7. Aufsichtsorgane: § 4 Abs 2 ist mehr als eine Wertung
`AustrianLawLean/TirBSFG/Aufsichtsorgane.lean:64` und 157.
§ 25l Abs 2: „Hinsichtlich der Verlässlichkeit und der körperlichen und geistigen Eignung gilt § 4 Abs. 2 und 3 sinngemäß.“
§ 4 Abs 2 enthält harte Ausschlüsse (Verurteilungen), und der Baustein `unverlaesslich` in `Befugnis.lean` besteht schon. `bestellbar` nimmt nur eine freie Wertung; der Grund „hier Wertungen“ trägt nicht.
Vorschlag: Baustein verwenden.

### 8. Versicherungsschutz bei offenem Beitrag: zweite Entscheidung fehlt
`AustrianLawLean/TirBSFG/Verband.lean:175`.
LVwG Tirol 28. 4. 2025, LVwG-2025/41/0722-2: Nach Nichtzahlung wurde das Mitglied aus der Gruppenversicherung genommen, der Schutz fiel weg; die Entziehung wurde aufgehoben, nachdem die Zahlung den Schutz wiederhergestellt hatte. Das Modul zeigt nur LVwG-2023/29/0988-7, wonach der Schutz trotz offenem Beitrag bestand.
Vorschlag: ergänzen. Praktischer Hinweis: Ein offener Beitrag kann den Versicherungsschutz und damit die Befugnis kosten.

## K4

9. `OoeSpielV/Aggression.lean:14` und 62: § 1 verweist auf § 2 Abs 1 Oö. Spielapparategesetz 1999, das im konsolidierten Recht zum 31. 12. 2026 nicht mehr zu finden ist (vorhanden sind das Glücksspielautomatengesetz 2011 und das Wettgesetz). Die Verordnung selbst gilt. Das sollte im Kopf stehen. Entwurf Fehlerseite (Aufhebungs-LGBl. vorher prüfen): titel „Oö. Verordnung über aggressionsfördernde Spielapparate verweist auf ein Gesetz, das nicht mehr gilt“; bestimmung „§ 1 Oö. Verordnung über aggressionsfördernde Arten von Spielapparaten und -automaten“; art „Verweis ins Leere“; issue (noch anzulegen); modul `AustrianLawLean/OoeSpielV/Aggression.lean`; kurz „§ 1 beschreibt die erfassten Geräte mit einem Verweis auf § 2 Abs 1 Oö. Spielapparategesetz 1999. Dieses Gesetz steht nicht mehr im geltenden Recht; welche Geräte gemeint sind, muss man aus der alten Fassung erschließen.“
10. `VbgSpielG/Strafen.lean:43`: VwGH 2009/02/0350 war nicht auffindbar (gefunden: 2009/02/0337 und 2009/02/0343). Zahl prüfen.
11. `VbgSpielG/Geldspielapparat.lean:46`: Die Übertragbarkeit nach der GSpG-Novelle 2010 ist als ungeprüft bezeichnet. VwGH 2011/02/0224 (27. 4. 2012) wendet dieselbe Linie nach der Novelle an und sollte zitiert werden.
12. `Fragen/BergsportTirolAusbildung.lean:64`: Der Personenkreis fehlt (nach § 36 Abs 7 nur, wer als Wahlberechtigter bei der Wahl anwesend war), ebenso, dass die Landesregierung binnen zwei Monaten noch von Amts wegen aufheben kann.
13. `site/beitraege/befunde/TirBSFG.md:2`: „Dort darf das Attest …“ liest sich als Bergwanderführer-Lehrgang. Besser: „Für die anderen Lehrgänge darf das Attest höchstens drei Monate alt sein.“
14. `VbgVolksabstG/Strafen.lean:44`: „Anders als sonst im Verwaltungsstrafrecht ist der Versuch ausdrücklich strafbar“ streichen bis auf „Der Versuch ist strafbar (§ 95 Abs 4)“.
15. `TirBSFG/Ausbildung.lean:71`: Die Novelle LGBl. Nr. 102/2026 ist jetzt gelesen (siehe unten).

## Tiroler Verordnung, Novelle LGBl. Nr. 102/2026

Kundgemacht 21. 12. 2026, in Kraft 22. 12. 2026. Sie ändert § 12 Abs 1 (Bergwanderführer-Lehrgang „mindestens 14 und höchstens 18 Tage“ statt 12 bis 16), § 30 Abs 2 und § 30b Abs 2 (Abzeichen) und ersetzt die Anlagen 9 bis 13a. Keine Auswirkung auf die gerechneten Funktionen.
Für die Fragen nützlich (freiwillig): Nach § 9 Abs 4 der Verordnung wird das Können für den Bergwanderführer-Lehrgang durch eine Bergwanderung zu Kursbeginn nachgewiesen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `erteilbar` | Vbg SpielapparateG § 2 Abs 2, 3 | Voraussetzungen stimmen, Ergebnisart nicht (Fund 1) |
| `befristungZulaessig` | § 2 Abs 4 | stimmt |
| Obergrenzen | § 2 Abs 5 | stimmt |
| `aggressionsfoerdernd` | Oö. VO § 1 | stimmt |
| Alter, Stimmrecht | Vbg LVolksabstG § 2 | stimmt; Fund 3 |
| Stimmkarte | §§ 49 Abs 3, 50 Abs 4, 54 | stimmt |
| Ermittlung, Volksbegehren, Strafen | §§ 14, 19 bis 23, 42, 43, 95 | stimmt |
| Verleihung, Ausbildung, Befugnisse | TirBSFG §§ 10, 11, 16, 18, 19, 21, 23, 24, 25b, 25e bis 25k, 26 | stimmt (Alter 18, Attest höchstens drei Monate, Praktika, Verlängerung) |
| `bestellbar`, Erlöschen | §§ 25l bis 25n | stimmt bis auf Fund 7 |
| Verband, Aufsicht | §§ 29 bis 33, 36, 38 | stimmt; Fund 12 |

Die angeführten Entscheidungen LVwG-2024/29/0071-16, 2021/47/0691-13, 2023/29/0988-7 und VwGH 2005/05/0376, 2008/02/0359, 2009/02/0337, 2011/02/0127 gibt es; die LVwG-Beschreibungen passen. Am Text des Tiroler Gesetzes kein Fehler, der eine Fehlerseite verlangt. Die Befunde geben das Gesetz richtig wieder. EU-Anerkennung und Dienstleistung aus anderen Ländern: kein Widerspruch zu den vorhandenen Modulen. Zu den Volksrechten: kein Widerspruch gefunden.

## Fragen

Nützlich: Attest, Bergwanderführer ohne Attest, ältere Prüfung, Unionsbürger, zehn Jahre im Ausland, Wählen mit 16, Stimmkarte per Post, Erklärung nicht unterschrieben, „Kein Gewinn“, Anzahl und Dauer der Bewilligung.
Streichen oder zusammenlegen (wenig Alltagsnutzen): Umlauf und Schweigen, Wirksamkeit eines Verbandsbeschlusses, Wahlanfechtung; die zwei Oö-Fragen zu einer; „neun Gemeinden“ ist ein Randfall.

## Übersichtsseiten (höchstens fünf Vorschläge)

1. Altersgrenzen, 18, Oö: Unter 18 keine aggressionsfördernden Spiele erwerben, besitzen oder benutzen (§ 9 Abs 3a JSchG 2001, § 1 VO).
2. Altersgrenzen, 18, Tirol: Befugnis und Lehrgang für Bergwanderführer, Schluchtenführer, Sportkletterlehrer (§§ 16, 18, 21, 23, 25b); bisher stehen nur Berg- und Schiführer und Anwärter.
3. Altersgrenzen, 18, Vbg: Bewilligung für einen Spielapparat (§ 2 Abs 2 Z 2).
4. Fristen, Vbg: Stimmkarte schriftlich bis Mittwoch vor der Abstimmung, mündlich bis Freitag 12 Uhr; sie muss bis zum Schließen des letzten Abstimmungslokals beim Gemeindeamt sein (§§ 49 Abs 3, 50 Abs 4).
5. Fristen, Vbg: Entfernten Spielapparat innerhalb der veröffentlichten Frist melden, sonst geht das Eigentum ans Land (§ 7 Abs 2).

`tools/vorpruefung.py` meldet vier Fristfunktionen ohne Übersichtsverweis (`verstaendigungRechtzeitig`, `befristungZulaessig`, `broschuereLandRechtzeitig`, `weiterleitungRechtzeitig`); sie betreffen überwiegend Behörden und Verband.

## Stand-Dateien, Fassungen, Werkzeuge

- Gegen `origin/main` ging in den `stand/`-Dateien nichts verloren (Vbg LVolksabstG, Tir BergsportführerG).
- Index „21 Veranstaltungswesen“ fehlt in `stand/Vlbg-SpielapparateG-20000256.json` (bestätigt). Beim Oö-Dokument liefert das RIS kein Indexfeld.
- Gesetzesnummern sind zwischen Ländern doppelt (10000261 auch Sbg. Gemeindeordnung, 20000076 auch ein Wiener Gesetz); die Schlüssel `10000261/…` sind damit nicht eindeutig. Das bestand schon vorher, `stellen.py` meldet nichts.
- Künftige Fassungen: Vergleich 31. 12. 2026 gegen 31. 12. 2027 für alle vier Gesetzesnummern ohne Unterschied.
- `stellen.py --streng` (Module des PR, Texte nachgeladen): 201/201 Absätze, 507/507 Sätze, 0 Fehler, 0 Warnungen. Ohne Nachladen: nur „kein Text im Zwischenspeicher“.
- `hinweise.py`: 0 Fehler. `zitate.py --offline`: OK. `verify/kernlogik.py`: 0 harte Verstöße. Prüfung auf doppelte Sätze: sauber.
- Stichprobe behobener Punkte aus den mitgelieferten Reviews (Geltung bei `ueberlassenStrafbar`, Versuch gelesen, `gegenstandAm` nur `ja`/`offen`, Aufstellung in Vorarlberg, `sechzehnAm` am Vortag `offen`, Einsicht am Wochenende `offen`, Praktikum ohne Aufsicht `offen`): im Code vorhanden.

## Nicht geprüft

Kein Build, Gate oder Mutationslauf. Ausschlussgründe nach Landesverfassung und Landtagswahlgesetz (Eingabe). Gemeindliche Vergnügungssteuer in Vorarlberg (in der Landessuche kein Treffer zu Spielapparaten in Kriegsopferabgabe, Vergnügungssteuer oder Kinder- und Jugendgesetz; §§ 13 bis 15 KiJuG schließen Jugendliche allgemein von gefährdenden Anlagen und Gegenständen aus). Aufhebung des Oö. Spielapparategesetzes 1999 (LGBl. nicht nachgesehen). Verordnungen nach § 1 Abs 4 und Materialien.
