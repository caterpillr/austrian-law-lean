# Bericht: Gesellschafter-Ausschlussgesetz vollständig, 26. 12. 2026

Branch `gesausg-paket`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Das Gesetz war bisher nicht im Repo; `UmwG`, `AktG` und `JN` haben es nur erwähnt. Jetzt sind alle Paragraphen abgedeckt. Was keine Berechnung hergibt, steht unter ‚Nicht modelliert‘.

## Was dazukommt

* `GesAusG/Voraussetzungen.lean` (§§ 1, 4, 7 Abs 1, 2 und 4, 8 bis 11): neun Zehntel, Konzern, Verbot im Vertrag, Beschluss, Übernahmeangebot, Übergangsrecht.
* `GesAusG/Vorbereitung.lean` (§ 2 Abs 3, § 3): Treuhänder und Garantien, Berichte, Prüfer, Unterlagen, Auskunft, Verzicht.
* `GesAusG/Abfindung.lean` (§§ 2, 5, 6, 7 Abs 3): Fälligkeit, Zinsen, Verjährung, Eintragung, Klagen, Überprüfung, Preis nach einem Angebot.
* `Fragen/Gesellschafterausschluss.lean`: 5 Fragen. Zwei Fehlerseiten: § 3 Abs 4 verweist auf den aufgehobenen Abs 6, § 1 Abs 3 auf den aufgehobenen § 228 Abs 3 UGB.
* `UmwG` verwendet jetzt die Regeln des GesAusG, statt sie nachzubauen: Anteile verbundener Unternehmen, Verzicht auf den Treuhänder, Hinterlegung vor der Einberufung. Geändertes Ergebnis: Hinterlegung am Tag der Einberufung ist `offen` (CORRECTIONS.md).

Die Module `Voraussetzungen` und `Vorbereitung` importieren `UmwG` nicht, damit `UmwG` sie importieren kann. `Abfindung` baut auf `UmwG.Ablauf` auf.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `anteileMitVerbundenen` | § 1 Abs 3 | verbundene Unternehmen; durchgehend im letzten Jahr |
| `hauptgesellschafter` | § 1 Abs 2 | zum Zeitpunkt der Beschlussfassung; neun Zehntel; eigene Anteile abgezogen |
| `aufheben` | § 1 Abs 4 | Zustimmung aller; ausdrücklich andere Mehrheit; mindestens drei Viertel |
| `sicherungGenuegt`, `zusatzgarantie` | § 2 Abs 3 | vor Einberufung; 18,2 Millionen Euro; 50 vom Hundert; zwei Monate |
| `zinsen` | § 2 Abs 2 | ab dem folgenden Tag; bis zur Fälligkeit; zwei Prozentpunkte über dem Basiszinssatz |
| `unterlagenRechtzeitig` | § 3 Abs 4, 5, 9 | mindestens einen Monat; mindestens 14 Tage |
| `beschlussAngenommen` | § 4 Abs 1 | einfache Mehrheit; Zustimmung des Hauptgesellschafters |
| `inhaberDanach` | § 5 Abs 4 | alle Anteile der Minderheitsgesellschafter |
| `klageMoeglich` | § 6 Abs 1 | nicht darauf gestützt werden |
| `umfang7` | § 7 Abs 2 | 90 vom Hundert des stimmberechtigten Kapitals und der Stimmrechte; zusätzlich des gesamten Grundkapitals |
| `preisNachAngebot` | § 7 Abs 3 | unter dem Wert der höchsten Gegenleistung; mehr als 90 vom Hundert |

## Zweifel

* **§ 4 Abs 1 und die Erläuterungen zu § 1:** Das Gesetz erlaubt dem Vertrag weitere Erfordernisse, die Erläuterungen schließen zusätzliche Bedingungen aus. Beides steht als Sicht im Modell.
* **§ 7 Abs 1, Nachfrist:** Nach den Erläuterungen zählt sie nicht. § 16 Abs 6 und 7 ÜbG nennt sie aber „Verlängerung der Angebotsfrist“. Beschlüsse, die nur mit der Nachfrist rechtzeitig wären, sind `offen`.
* **§ 3 Abs 2, GmbH ohne Aufsichtsrat:** Wer den Antrag auf Bestellung des Prüfers stellt, ist `offen`. Bei der Umwandlung hilft der Verweis auf § 100 Abs 2 GmbHG; hier fehlt er.
* **§ 5 Abs 3 nach Verzicht aller:** Der Verzicht erfasst § 2 Abs 3, nicht § 5 Abs 3 (`offen`).

## Gesucht

Rechtssätze nach Norm zu §§ 1 bis 11 (Justiz, VwGH, VfGH), abgefragt am 26. Dezember 2026: 15, davon einer nur zu einer Spaltung. Beim VfGH heißt das Gesetz „Gesellschafter-AusschlussG“: G 30/2017 und G 13/12 (nachgetragen nach dem Review). Materialien: 1334 BlgNR XXII. GP.

Neu aus dem RIS geholt: das ganze Gesetz samt alten Fassungen. Der `.ris-cache` muss vor dem Gate kopiert werden.

## Nach dem Review von #1421

Was geändert wurde, steht unter ‚Erledigung‘ in `reviews/2026-12-26-pr-1421-review.md`. Die Mutationstabelle unten zeigt den Stand vor dem Review.

## Nach dem Review von #1417

Die Module wurden auf dieselben Muster durchgesehen (`ja` aus einer nur notwendigen Bedingung, unmögliche Eingaben, fest verdrahtete Lesart). Geändert wurde eine Antwort: Beim Preis nennt sie jetzt auch den Antrag eines anderen. Der Beginn der Verjährung (Fälligkeit) steht als Auslegung im Kopf und kommt weiter aus `UmwG.Umwandlung.abfindungVerjaehrt`, weil beide Gesetze denselben Satz haben.

## Prüfungen

* `lake build --wfail` für die drei Module in `GesAusG/`, die vier in `UmwG/`, `Fragen.Gesellschafterausschluss`, `Fragen.Umgruendung`, `Fragen.Spaltung` und `Faelle.Umgruendung` (nach dem Einmischen von main): Exit 0.
* `tools/stellen.py --streng`, `tools/hinweise.py`, `check_sources.sh --ohne-tests`, `hash_gate`, `kernlogik`, `test_ris`, `test_gesetze`, `test_rechtsprechung`: Exit 0. `zitate_gate` meldet nur `BVG/Gleichheit.lean`, das dieser Branch nicht ändert.

Mutationen (`tools/mutiere.py -j 1`):

| Datei | gültig | getötet | überlebt |
|---|---|---|---|
| `GesAusG/Voraussetzungen.lean` | 168 | 166 | 2 |
| `GesAusG/Vorbereitung.lean` | 82 | 79 | 3 |
| `GesAusG/Abfindung.lean` | 72 | 71 | 1 |
| `UmwG/Ablauf.lean`, zwei geänderte Funktionen | 9 | 8 | 1 |

Einer der sieben Überlebenden war echt: Für `aktienJeBieter` fehlte ein Beispiel mit nur einem Bieter. Es ist ergänzt. Die anderen sechs vertauschen nur die Reihenfolge eines ‚und‘ oder ‚oder‘; das Ergebnis bleibt gleich.
