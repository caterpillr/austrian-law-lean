# Bericht: Umwandlungsgesetz vollständig, 25. 12. 2026

Branch `umwg-paket`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Das Umwandlungsgesetz war bisher nur mit §§ 1, 2 Abs 1 und Teilen von § 2 Abs 2 und § 5 vertreten. Jetzt sind alle sechs Paragraphen abgedeckt. Was keine Berechnung hergibt, steht unter ‚Nicht modelliert‘.

## Was dazukommt

* `UmwG/Umwandlung.lean` (erweitert): eigene Aktien (§ 2 Abs 1 Satz 2), Verjährung der Barabfindung, Anteile verbundener Unternehmen bei § 5 Abs 2.
* `UmwG/Ablauf.lean` (neu, §§ 2 bis 4): Wirkungen der Eintragung, Verweise auf das Verschmelzungsrecht, Überprüfung der Barabfindung, Bericht, Prüfer, Auskunft, Treuhänder, Anmeldung mit Beilagen, Firma.
* `UmwG/Errichtung.lean` (neu, § 5): Zustimmung in drei Monaten, Besetzung, Einlagen, Inhalt des Beschlusses, Anmeldung, Entstehung.
* `UmwG/Uebergang.lean` (neu, § 6): welche Fassung nach welchem Tag gilt.
* `Fragen/Umgruendung.lean`: 5 neue Fragen. `site/fehler/umwg-6-abs-2-verweis-5-abs-5.md`: § 6 Abs 2 nennt eine Änderung, die es nicht gab.

## Was sich an veröffentlichten Ergebnissen ändert

Kein Rechenergebnis. Der Kopf von `UmwG/Umwandlung.lean` sagte, der Beginn der Verjährung sei nicht bestimmt. Die Erläuterungen (32 BlgNR XX. GP) nennen ihn: die Fälligkeit. Das wird jetzt gerechnet.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `neunZehntelErreicht` | § 2 Abs 1 Satz 2 | eigene Aktien; nach dem Verhältnis ihrer Anteilsrechte zugerechnet |
| `abfindungVerjaehrt` | § 2 Abs 2 Z 3 Satz 4 | zwei Monate nach dem Tag; innerhalb von drei Jahren |
| `eingetreten`, `formInOrdnung` | § 2 Abs 2 Z 1, 2, 4, Abs 4 | mit der Eintragung bei der übertragenden Gesellschaft; geheilt |
| `verweisung` | § 2 Abs 3 Einleitung | §§ 220 bis 221a, 225a Abs 2, 225b bis 225m mit drei Ausnahmen, 226 bis 232 AktG, 97, 98, 100 GmbHG |
| `antragUeberpruefung` | § 2 Abs 3 Z 3 | auch wenn sie dem Beschluss zustimmen |
| `prueferBestellbar` | § 2 Abs 3 Z 4 | gemeinsamer Antrag des Aufsichtsrats und des Hauptgesellschafters |
| `auskunft` | § 2 Abs 3 Z 6 | wesentliche Angelegenheiten; bei der GmbH auch außerhalb |
| `beilagen`, `klagefreiErklaerung` | § 3 Abs 1 Z 1 bis 8 | alle acht; innerhalb eines Monats nicht erhoben oder zurückgenommen |
| `gerichtsakte` | § 3 Abs 2 | nicht im selben Gerichtssprengel |
| `zustimmungAusserhalb` | § 5 Abs 2 Satz 3 | innerhalb dreier Monate ab Beschlussfassung; beglaubigt |
| `beschlussFehlt` | § 5 Abs 3 | Namen, Ausmaß der Beteiligung, Firma, Rechtsform, Sitz |
| `neueFassung` | § 6 | Tag der Anmeldung, des Beschlusses oder der Einberufung |

## Zweifel

* **Zweite Runde bei der Überprüfung (§ 225e Abs 2 AktG):** Die Regel verweist auf § 225c Abs 3 AktG, den § 2 Abs 3 UmwG ausnimmt. Wer durchgehend beteiligt war, darf im Modell nachziehen, sonst `offen`.
* **Prüfer bei der GmbH ohne Aufsichtsrat:** aus § 100 Abs 2 GmbHG geschlossen.
* **20. Mai 2006** (§ 6 Abs 2): Ein Beschluss an diesem Tag folgt im Modell dem neuen Recht.
* **Gesellschafter-Ausschlussgesetz (GesAusG):** § 2 Abs 3 Z 7 und § 5 Abs 2 verweisen darauf. Es ist nicht im Repo. Beschrieben sind nur die zwei gebrauchten Regeln, ohne Zitat und ohne Dokumentnummer. Es wäre ein eigenes kleines Paket.

## Gesucht

77 Rechtssätze nach Norm zu §§ 1 bis 6 (Justiz und VwGH), abgefragt am 25. Dezember 2026. Materialien: 32 BlgNR XX. GP, 1334 BlgNR XXII. GP, 171 BlgNR XXIII. GP.

Neu aus dem RIS geholt: §§ 3, 4 und 6 und zwei alte Fassungen von § 5 (`NOR12038594`, `NOR40078505`). Der `.ris-cache` muss vor dem Gate kopiert werden.

## Prüfungen

* `lake build --wfail` für die vier Module in `UmwG/`, `Fragen.Umgruendung` und `Faelle.Umgruendung`: Exit 0.
* `tools/stellen.py --streng`, `tools/hinweise.py`, `check_sources.sh --ohne-tests`, `hash_gate`, `kernlogik`, `test_ris`, `test_gesetze`, `test_rechtsprechung`: Exit 0. `zitate_gate` meldet nur `BVG/Gleichheit.lean`, das dieser Branch nicht ändert.

Mutationen (`tools/mutiere.py -j 1`), nach der Nacharbeit:

| Datei | gültig | getötet | überlebt |
|---|---|---|---|
| `Ablauf.lean` | 89 | 87 | 2 |
| `Errichtung.lean` | 54 | 54 | 0 |
| `Uebergang.lean` | 62 | 62 | 0 |
| `Umwandlung.lean`, drei neue Funktionen | 38 | 38 | 0 |

Die zwei Überlebenden vertauschen in `auskunft` und `gutachtenVorlegen` nur die Reihenfolge eines ‚und‘; das Ergebnis bleibt gleich. Fünf andere Überlebende des ersten Laufs sind durch neue Beispiele geschlossen. Diese Funktionen liefen danach einzeln noch einmal.
