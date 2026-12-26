# Semantische Prüfung: BB-PG, Ausmaß des Ruhegenusses und Kürzung (Nacharbeit)

Gegenstand: `AustrianLawLean/BBPG/Ruhegenuss.lean`, `AustrianLawLean/Fragen/BundesbahnPensionen.lean`. Klassen: 1 falsche Aussage,
2 fehlende Regel ändert das Ergebnis, 3 Überdehnung, 4 Prosa und Tests. Kein Lean-Build. Zuerst wurden die Fragen ohne Modell
am Gesetzestext beantwortet, dann verglichen.

## Eigene Antworten (vor Kenntnis des Modells)

75,54 %: ja. Voller Ruhebezug: nein, 49,73 % (§ 66 Abs 2). November 1961: offen, 76,66 oder 76,77 %. 23 + 22 Jahre: 83 %.
43 Monate: 15 %. § 2b mit 29 Monaten: Deckel offen (15 oder 15,225 %). Jahrgang 1976: nicht unmittelbar, aber § 72.
Alle Antworten stimmen mit dem Modell überein, bei Jahrgang 1976 mit der Einschränkung in Befund 2.

## Befunde

1. **Klasse 2: `kuerzung` mit `.vorzeitig` prüft § 5 Abs 5 nicht.** § 5 Abs 3 ordnet den Satz „abweichend von Abs. 2“ an, und
   Abs 2 gilt nach Abs 5 nur für nach dem 31. Dezember 1954 Geborene. Vertretbar ist daher auch: keine Kürzung für Ältere.
   Das Modell gibt einen sicheren Wert: `kuerzung ⟨2017,2,1⟩ ⟨1954,12,31⟩ .vorzeitig 12 = .prozent 6300` (Alter 62, nach § 60c
   bzw. dem damaligen § 2b möglich). `.schwerarbeit` ist nur wegen § 2a Abs 5 richtig ausgeschlossen. Vorschlag: für
   `.vorzeitig` und Geburt bis 1954 `offen` mit eigener Begründung, Eintrag unter `## Lesarten`, Grenzsatz 31.12.1954/1.1.1955.
2. **Klasse 3: `frage_jahrgang_1976` verneint zu glatt.** § 72 Abs 2 bildet den Ausgangsbetrag der Kontoerstgutschrift aus dem
   Ruhebezug „nach Abschnitt II“ zum 31. Dezember 2013, also auch mit § 8 (und § 64 Abs 1). Die Pensionshöhe hängt damit
   mittelbar von § 8 ab. Die Antwort nennt § 72, sagt aber „Nein“. Vorschlag: „Nicht unmittelbar; § 8 wirkt über § 72 Abs 2
   in die Kontoerstgutschrift.“
3. **Klasse 1 (klein): Kopf „zuletzt geändert durch BGBl. I Nr. 25/2025“.** Nach § 62 Abs 44 wurde § 37 Abs 13 durch BGBl. I
   Nr. 62/2026 neu gefasst (`NOR40279738`).
4. **Klasse 4: § 10 fehlt unter `## Nicht modelliert`.** § 10 Abs 2 senkt den Ruhegenuss nach einer Verurteilung zu mehr als
   einem Jahr auf 75 %, § 10 Abs 1 wahrt einen günstigeren früheren Ruhegenuss. Beides ändert das Ergebnis von `ruhegenuss`.
5. **Klasse 4: Docstring `VersetzungsArt.allgemein`.** „also § 2 Abs 1 Z 1, 2 oder 3“ lässt die Versetzungen von Dienstes
   wegen nach § 2 Abs 2 Z 1 bis 5 weg, die auch unter § 5 Abs 2 fallen.
6. **Klasse 4: Befund „Mehr Zeit vor 2004 verringert das Ausmaß nie“.** `mehr_altzeit_nie_weniger` gilt für `prozent` bei
   gleicher Zahl von Jahren und Monaten; diese Bedingung fehlt im Befundtext.
7. **Klasse 4: Verweisfehler in § 66 Abs 1 unbemerkt zitiert.** „Abschnitt XIII gilt nur für …“ steht in Abschnitt XII;
   Abschnitt XIII ist heute § 72 (Jahrgänge ab 1976). Stand schon so in `NOR40103817` (Fassung 1. Juni 2013). Das Modell liest
   es richtig als Abschnitt XII, sollte das aber sagen (Kandidat nach AGENTS.md 8a).
8. **Klasse 4: `## Lesarten` unvollständig beschrieben.** (a) Monate vor 2004 anteilig mit 1,7/12 % wird nicht genannt;
   durchgerechnet (60 bis 360 Monate vor, 144 bis 276 ab 2004) liegt diese Lesart nie außerhalb der Spanne und nie neben einem
   sicheren Wert. (b) § 6 Abs 2 je Zeitraum getrennt läge außerhalb (186/258 Monate: 77,24 % statt höchstens 76,01 %); wegen
   „Gesamtdienstzeit“ halte ich das für nicht vertretbar, ein Satz dazu genügt.
9. **Klasse 4 (Arbeitsunterlage):** Zeilen der alten Tabelle in `bbpg-ruhegenuss/PRUEFBLATT.md`, die laut neuem Prüfblatt
   weiter gelten, verweisen auf eine Eingabe `Lage.uebergangsfall`, die es im Modul nicht mehr gibt.

## Geprüft ohne Befund

* Aufteilung § 64 Abs 1 / § 8 Abs 1 (`satz`): 40 % für zehn Jahre, alte Jahre zuerst, 2,2 % nur im 35. Jahr, Deckel 83 %.
* Grenzen: 113/114 Monate; 31.12.1954/1.1.1955/31.12.1975/1.1.1976; 30./31.7.2016; 42/43 Monate; § 2a 100/101; § 2b 28/29.
* `anteil66` (§ 66 Abs 1 und 2): 49,73 %; unter zehn Jahren bis Ende 2004 `nichtGeregelt`.
* OGH 8 ObA 14/03x (Entscheidungstext): AVB seit 1.1.1996, § 67 Abs 3 für nach § 2 BO 1963 Angestellte. Trägt die Aussage.
* OGH 9 ObA 63/07s: Antrag für einen Wirksamkeitsbeginn unter altem Recht und Voraussetzungen damals: alte Bemessung. Trägt.
* OGH 9 ObA 15/14t: § 64 Abs 1 als Übergangsvorschrift zu § 8 Abs 1, alter Prozentsatz ab dem elften Dienstjahr. Trägt.
* Stichproben „ohne Wirkung“ am Text: § 23 (Kinderzulage), § 31 (Ruhen bei Strafhaft, nur Zahlung), § 55 (Ruhen bei
  Erwerbseinkommen, nur Zahlung): kein Einfluss auf das Prozentausmaß.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 `kuerzung` `.vorzeitig`, Jahrgänge bis 1954 | behoben: `offen`, Eintrag unter Lesarten, Grenzfälle in `kuerzung_vorzeitig_grenze` |
| 2 `frage_jahrgang_1976` | behoben: Frage „unmittelbar“, § 72 Abs 2 in der Antwort genannt |
| 3 Novellenstand im Kopf | behoben: BGBl. I Nr. 62/2026 |
| 4 § 10 | unter „Nicht modelliert“ und als Annahme der Fragen |
| 5 `VersetzungsArt.allgemein` | § 2 Abs 2 Z 1 bis 5 ergänzt |
| 6 Befundtext | Einschränkung ergänzt |
| 7 § 66 Abs 1 „Abschnitt XIII“ | im Kopf als mutmaßlicher Verweisfehler genannt |
| 8 weitere Aufteilungen des Jahres | ein Satz unter Lesarten |
| 9 Prüfblatt | Arbeitsunterlage nachgezogen |
