# Review: BB-PG, Ausmaß des Ruhegenusses mit Übergangsrecht und Kürzung (Nacharbeit), Stand vor dem PR

Geprüft: `AustrianLawLean/BBPG/Ruhegenuss.lean` und `AustrianLawLean/Fragen/BundesbahnPensionen.lean` gegen den
Gesetzestext (§§ 1, 2 bis 2b, 3a, 5, 6, 8, 9, 10, 54a, 60c, 62, 64 bis 67, 72; Fassung vom 26. Dezember 2026). Zuerst
wurden die Fragen ohne Antworten aus dem Gesetz nachgerechnet, dann mit dem Modell verglichen. Ohne Lean-Lauf und ohne
RIS-Abfrage.

## Ergebnis

Keine Funde der Klasse 1. Alle sieben Antworten ergeben sich aus dem Text; die Zahlen 75,54, 49,73, 76,66 und 76,77,
83 und 15 Prozent sind nachgerechnet. Die zwölf Wortlautzitate in „…“ im Dateikopf stehen im Gesetzestext. §§ 64 Abs 1,
66 Abs 1 und 2, 5 Abs 2, 3 und 5 und 1 Abs 12 sind angewandt.

## Klasse 2

### 2.1 `frage_vorzeitig_29_monate`: beschreibt fast niemanden und nennt die Voraussetzung nicht

§ 2b Abs 1 verlangt 504 Monate, nach § 60c bei Geburt von April bis Juni 1964 484 Monate. Der früheste Zeitpunkt nach
§ 2 Abs 1 Z 1 setzt 42 Jahre (504 Monate) und den 738. Lebensmonat voraus; der Lebensmonat ist bei § 2b schon
überschritten. Der Abstand ist also höchstens 504 minus die nötige Dienstzeit, ohne Kinder beim Beispiel (Geburt 5. 5.
1964) höchstens 20 Monate. 29 Monate erreicht nur, wessen nötige Dienstzeit nach § 2b Abs 3 (Kindererziehung, höchstens
6 Monate je Kind) auf höchstens 475 Monate sinkt, hier also mit mindestens zwei Kindern. Damit stellt sich die Frage
nach dem Deckel überhaupt erst in solchen Fällen.

Vorschlag: In der Frage Geburtsjahr und „mit zwei Kindern, deren Erziehungszeiten die nötige Dienstzeit nach § 2b Abs 3
verkürzen“ nennen. Im Befund zur Kürzung dazusagen, dass bei § 2b ohne Kinder der Deckel nicht erreicht werden kann.

## Klasse 3

### 3.1 `kuerzung_schwer_grenze` und Befund „Ob der Deckel auch für §§ 2a und 2b gilt“

Bei § 2a (504 Monate, frühestens 60 Jahre) liegt der früheste Zeitpunkt nach § 2 Abs 1 Z 1 höchstens 18 Monate
entfernt (60 Jahre bis 738. Lebensmonat). 100 oder 101 Monate kommen nach dem geltenden Text nicht vor. Der Satz ist als
Rechenaussage richtig, der Befund sollte aber sagen, dass die Frage bei § 2a praktisch nicht auftritt.

### 3.2 § 60c fehlt (`VersetzungsArt.vorzeitig`, Dateikopf „Nicht modelliert“)

Der Docstring sagt „vorzeitig auf Antrag ab 63“. Für Wirksamkeit nach dem 31. Dezember 2025 gelten nach § 60c für die
dort genannten Jahrgänge ein niedrigeres Alter und weniger Monate. Vorschlag: „ab 63, für ältere Jahrgänge nach § 60c
früher“ und § 60c unter „Nicht modelliert“ nennen.

### 3.3 `frage_ausmass`, `frage_parallelrechnung`, `frage_angebrochenes_jahr`: Vordienstzeiten

Die Antworten rechnen die Dienstzeit allein ab 1. Jänner 1989. Angerechnete Ruhegenussvordienstzeiten zählen nach § 6
Abs 1 lit b mit und ändern alle drei Zahlen. Vorschlag: „ohne angerechnete Vordienstzeiten“ in die Fragen oder in den
Kopf der Fragendatei.

## Klasse 4

* `frage_hoechstsatz`: Die Frage nennt kein Geburtsjahr, der Satz setzt 1962. Für Jahrgänge ab 1976 gilt die Antwort
  nicht (§ 1 Abs 12), und bei 1962 gebührt der Ruhebezug nur anteilig (§ 66 Abs 2). Vorschlag: Geburtsjahr nennen.
* `frage_jahrgang_1976`, `frage_parallelrechnung`: „APG“ und „Kontoerstgutschrift“ sind für Laien nicht erklärt
  (Allgemeines Pensionsgesetz; Startguthaben im Pensionskonto).
* Das Beispiel nach `kuerzung_allgemein_deckel` hat als Aussage `15000 ≤ 15000`; es zeigt nur, dass die Annahme erfüllbar
  ist.
* Der im Dateikopf als mutmaßlich bezeichnete Verweisfehler in § 66 Abs 1 („Abschnitt XIII“) hat keine Seite unter
  `site/fehler/` (AGENTS.md, 4.8a). Die Seite braucht ein Issue und vorher die Prüfung der Fassungsgeschichte.

## Nicht geprüft

Die Angaben zu OGH 8 ObA 14/03x, 9 ObA 63/07s und 9 ObA 15/14t und die Aussage, dass zu Monatssatz und angebrochenem
Jahr nichts gefunden wurde: Die Entscheidungstexte liegen nicht im Zwischenspeicher `.ris-cache/`. Auch die früheren
Fassungen der §§ 5 und 8 („Geltungsbeginn“) wurden nicht verglichen.

## Erledigung

| Fund | Behandlung |
|---|---|
| 2.1 | Frage zu 29 Monaten nennt Geburtsmonat, zwei Kinder und die Zeiten der Kindererziehung; Befunde sagen, dass große Abstände selten sein dürften (nicht im Modell geprüft). |
| 3.1, 3.2 | § 60c und die Seltenheit bei § 2a genannt. |
| 3.3 | Fragen-Kopf: ohne angerechnete Vordienstzeiten. |
| 4 | Geburtsjahr in der Frage, APG und Kontoerstgutschrift erklärt. Das Beispiel zum Deckel bleibt (zeigt, dass die Annahmen erfüllbar sind). Verweisfehler § 66 Abs 1 nur vermerkt. |

Eine zweite Durchsicht nur der Lean-Sätze brachte zwölf kleinere Punkte (zu weite Formulierungen in Befunden und Docstrings, fehlende Beispiele für `.offen` und den Stichtag bei `anteil66` und `kuerzung`, § 2a Abs 5 nicht genannt); alle sind behoben.

## Nachtrag: Endkontrolle vor dem PR

§§ 2, 2a, 2b, 54a und 60c im RIS gelesen. Wer im Mai 1964 geboren ist, kann nach § 60c Z 1 mit § 2b Abs 1 frühestens mit Ablauf des
September 2026 gehen; die Frage zu § 2b rechnete mit dem 1. September 2026. Sie nennt jetzt den 1. November 2026. Das Ergebnis
(`offen`) ist gleich.
