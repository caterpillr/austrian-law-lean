# Bericht: Eigenkapitalersatz-Gesetz vollständig, 26. 12. 2026

Branch `ekeg-paket`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Bisher waren §§ 1 bis 5, 14 und 18 zum Teil erfasst. Jetzt ist jeder Paragraph gerechnet oder mit Grund unter ‚Nicht modelliert‘.

## Was dazukommt

* `EKEG/Gesellschafter.lean` (§§ 5 bis 13): Kontrolle, Absprachen, Treuhand, mittelbare Beteiligung, Konzern, stille Gesellschaft, Ausnahmen, Sanierungsprivileg.
* `EKEG/Sicherheiten.lean` (§§ 14 Abs 2, 15, 16): Kontokorrent, Bürgschaft und Pfand, Ersatz, Freistellung, Erstattung, Wissen des Dritten.
* `EKEG/Eigenkapitalersatz.lean`: ergänzt um § 2 Abs 3 und § 3 Abs 3, Schlüssel je Satz. Seit dem Review von PR #1422 rechnet es auch das Frühjahr 2020 und die besonderen Eigenmittelregeln; beides steht in `CORRECTIONS.md`.
* `Fragen/Gesellschafterdarlehen.lean`: 4 Fragen.

* `UmwG/Umwandlung.lean`: `abfindungVerjaehrt` rechnet mit dem letzten Zahltag wie das GesAusG. `letzterZahltag` steht jetzt dort, `GesAusG/Abfindung.lean` ruft es auf. Ein veröffentlichtes Ergebnis ändert sich (Zeile in `CORRECTIONS.md`).
* `site/fehler/ekeg-12-z-1-beteiligungsfondsgesetz.md`: § 12 Z 1 nennt ein 2013 aufgehobenes Gesetz.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `einflussVermutet` | § 5 Abs 2 Z 5 | zumindest 25% der Stimmrechte; kein anderer zumindest gleichwertig |
| `durchAbsprache` | § 6 | zusammen im Ausmaß des § 5; Vermutung bei Angehörigen und Konzern |
| `giltAlsGesellschafter` | § 7 Abs 1 | Daneben auch der Treuhänder; schriftlich im Kreditvertrag |
| `ersetzenderTeil` | § 7 Abs 3 | soweit |
| `mittelbarErfasst` | § 8 | zumindest 33%; kontrollierend an einer Gesellschaft mit zumindest 25% |
| `durchKonzern`, `erstattung` | § 9 | auf Weisung; Anspruch auf Erstattung der Kreditsumme |
| `stillerErfasst` | § 10 Abs 2 | zumindest 25% am Unternehmenswert und Mitbestimmung; oder beherrschender Einfluss |
| `kontokorrent` | § 14 Abs 2 | Differenz zum höchsten Tagessaldo; zuzüglich Zinsen, soweit nicht im Saldo |
| `direktZugreifen`, `regress` | § 15 Abs 1 | trotz entgegenstehender Vereinbarung; solange nicht saniert; Quote |
| `erstattungSicherheit` | § 15 Abs 3 | dadurch frei geworden; wird frei, wenn er die Gegenstände zur Verfügung stellt |
| `vonDerGesellschaft` | § 16 | Ausfall erlitten hat oder hätte |

## Zweifel

* **Künftige Gesellschafter:** 12 Os 42/19x lässt den konkret geplanten Einstieg genügen, 17 Ob 1/20a nur ausnahmsweise den vereinbarten. Das Modell sagt in beiden Fällen `offen`.
* **§ 13, bisherige Gesellschafter:** Der Wortlaut schützt auch sie, die Erläuterungen nicht. Beides steht als Sicht im Modell.
* **§ 15 Abs 3 nach der Sanierung:** Der Wortlaut macht keine Einschränkung, die Erläuterungen sprechen von Zahlung in der Krise. Ebenso als Sicht.
* **§ 8 Z 2:** Wie mittelbare Anteile zu rechnen sind, sagt das Gesetz nicht (Eingabe).

* **§ 13 bei Sicherheiten:** Das Gesetz sagt nicht, ob auch die Bürgschaft geschützt ist. Das Modell sagt `offen`.
* **§ 3 bei Sicherheiten:** Das Modell wendet die Ausnahmen an. Dafür fand sich nur eine Entscheidung erster Instanz (LG Klagenfurt 27 Cg 113/11p) zur Sicherheit aus der Zeit vor der Krise, keine zu den 60 Tagen.

## Gesucht

Rechtssätze nach Norm zu §§ 1 bis 19 (Justiz, VwGH, VfGH), abgefragt am 26. Dezember 2026: 12 der Justiz, einer des VwGH. Materialien: 124 BlgNR XXII. GP, S. 15 bis 21 (gescannt, von einem KI-Agenten als Bild gelesen).

Neu aus dem RIS geholt: das ganze Gesetz samt alten Fassungen. Der `.ris-cache` muss vor dem Gate kopiert werden.

## Prüfungen

* `lake build --wfail` für die drei Module in `EKEG/`, `Fragen.Gesellschafterdarlehen`, `Fragen.Insolvenz` und `Faelle.Insolvenzantrag`: Exit 0.
* `tools/stellen.py --streng` (46 Absätze, 82 Sätze), `tools/hinweise.py`, `check_sources.sh --ohne-tests`, `hash_gate`, `kernlogik`, `test_ris`, `test_gesetze`, `test_rechtsprechung`: Exit 0. `zitate_gate` meldet nur `BVG/Gleichheit.lean`, das dieser Branch nicht ändert.

Mutationen (`tools/mutiere.py -j 1`):

| Datei | gültig | getötet | überlebt |
|---|---|---|---|
| `EKEG/Gesellschafter.lean` | 128 | 116 | 12 |
| `EKEG/Sicherheiten.lean` | 55 | 54 | 1 |
| `EKEG/Eigenkapitalersatz.lean`, zwei neue Funktionen | 6 | 6 | 0 |

Ein Überlebender war echt: Für die 33 Prozent in `mittelbarErfasst` fehlte ein Beispiel knapp unter der Grenze (327 von 1000). Es ist ergänzt, die Funktion danach neu geprüft. Die anderen zwölf vertauschen nur die Reihenfolge eines ‚und‘ oder ‚oder‘; das Ergebnis bleibt gleich.

Danach geändert und eigens geprüft: `kreditTreuhaenderErfasst` (2 gültig, 1 getötet), `ersetzendeSicherheit` mit `privileg` (4 gültig, 3 getötet), `abfindungVerjaehrt` und `letzterZahltag` in `UmwG/Umwandlung.lean` (13 von 13 getötet). Die zwei Überlebenden vertauschen die Seiten eines ‚oder‘ und eines ‚und‘. `lake build --wfail` für `EKEG/`, `GesAusG/Abfindung`, `UmwG/Errichtung`, `UmwG/Ablauf`, `Faelle.Umgruendung` und die Fragen zu Gesellschafterausschluss, Gesellschafterdarlehen, Umgründung und Spaltung: Exit 0.
