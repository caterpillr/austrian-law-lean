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

* **Zweite Runde bei der Überprüfung (§ 225e Abs 2 AktG):** Die Regel verweist auf § 225c Abs 3 AktG, den § 2 Abs 3 UmwG ausnimmt. Außerdem ist die Gesellschaft beim Antrag schon erloschen. Das Modell sagt für alle `offen`.
* **Prüfer bei der GmbH ohne Aufsichtsrat:** aus § 100 Abs 2 GmbHG geschlossen.
* **20. Mai 2006** (§ 6 Abs 2): Ein Beschluss an diesem Tag folgt im Modell dem neuen Recht.
* **Gesellschafter-Ausschlussgesetz (GesAusG):** § 2 Abs 3 Z 7 und § 5 Abs 2 verweisen darauf. Gebraucht sind § 1 Abs 3, § 2 Abs 3 und § 3 Abs 10; die Nummern stehen im Kopf und in `stand/`. Das ganze Gesetz kommt als eigenes Paket.

## Nach dem Review (`2026-12-26-pr-1415-review.md`)

Alle 18 Befunde tragen und sind umgesetzt.

* **K1-1:** `genugZustimmung` kennt eigene Anteile. Bei der Zustimmung aller fehlen sie nicht, beim „gesamten Grundkapital“ bleibt der Nenner.
* **K2-1:** `pruefe` rechnet über `neunZehntelErreicht`. Neuer Ausgang `offen` für die GmbH mit eigenen Anteilen (CORRECTIONS.md).
* **K2-2:** Die zweite Antragsrunde ist für alle `offen`. Die Lesart ‚beteiligt bis zur Eintragung‘ steht nur unter ‚Auslegung‘.
* **K2-3:** Eine zurückgenommene Klage erspart das Warten auf das Monatsende nicht. Behoben in `AktG.VerschmelzungEintragung223` (CORRECTIONS.md). Beide Gesetze rufen jetzt `klagefreiStand225` auf; `erklaerungMoeglich225` selbst hätte erst ab 2018 ein Ergebnis. Andere Aufrufer gibt es nicht.
* **K2-4:** `berichtFehlt` nennt auch die Punkte des § 220a AktG. `alleAngemeldet` verlangt zwei Gesellschafter, `personenzahlGenuegt` ersetzt `besetzungMoeglich`. Ohne jede Einlage ist `einlagenGenuegen` nach den Erläuterungen `offen`.
* **K3:** Hinweis in der Einberufung, Form der Beilagen und Hinterlegung vor der Einberufung werden gerechnet; § 1, § 2 Abs 3 Z 2 und § 6 Abs 1 Satz 1 stehen unter ‚Nicht modelliert‘. Die Beispiele zum 2. und 4. Mai 2026 sind ergänzt.
* **K4:** wie vorgeschlagen. Die Frage zur Verjährung ist keine Spannung mehr, sondern eine Wortlautfrage.
* **Selbst gefunden:** `personengesellschaftZulaessig` nahm mehr Anteile als das Kapital an; jetzt kein Ergebnis.

## Gesucht

77 Rechtssätze nach Norm zu §§ 1 bis 6 (Justiz und VwGH), abgefragt am 25. Dezember 2026. Materialien: 32 BlgNR XX. GP, 1334 BlgNR XXII. GP, 171 BlgNR XXIII. GP.

Neu aus dem RIS geholt: §§ 3, 4 und 6 und zwei alte Fassungen von § 5 (`NOR12038594`, `NOR40078505`). Der `.ris-cache` muss vor dem Gate kopiert werden.

## Prüfungen

Stand nach dem Review:

* `lake build --wfail` für die vier Module in `UmwG/`, `AktG.VerschmelzungEintragung223`, `Fragen.Umgruendung` und `Faelle.Umgruendung`: Exit 0.
* `tools/stellen.py --streng`, `tools/hinweise.py`, `check_sources.sh --ohne-tests`, `hash_gate`, `kernlogik`, `test_ris`, `test_gesetze`, `test_rechtsprechung`: Exit 0. `zitate_gate` meldet nur `BVG/Gleichheit.lean`, das dieser Branch nicht ändert.

Mutationen (`tools/mutiere.py -j 1`):

| Datei | gültig | getötet | überlebt |
|---|---|---|---|
| `UmwG/Ablauf.lean` | 101 | 99 | 2 |
| `UmwG/Errichtung.lean` | 69 | 69 | 0 |
| `UmwG/Umwandlung.lean` | 90 | 90 | 0 |
| `UmwG/Uebergang.lean` (vor dem Review; keine Funktion geändert) | 62 | 62 | 0 |
| `AktG/VerschmelzungEintragung223.lean`, zwei geänderte Funktionen | 6 | 6 | 0 |

Die zwei Überlebenden vertauschen in `auskunft` und `gutachtenVorlegen` nur die Reihenfolge eines ‚und‘; das Ergebnis bleibt gleich.

## Gate

Volles Gate am 26. Dezember 2026 auf `7129b2d4a`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
