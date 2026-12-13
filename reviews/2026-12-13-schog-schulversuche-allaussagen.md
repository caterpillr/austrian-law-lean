Gemini nicht verfügbar (Kontingent); Review durch Claude-Subagent.

# Review: SchOG Schulversuche, Aussagen für alle Eingaben (§ 7 SchOG)

Geprüft: `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean`, `AustrianLawLean/Fragen/Schulversuche.lean`, gegen
`AustrianLawLean/SchOG/Schulversuche.lean` (Zitate Abs 1, 3, 7, 8) und `AustrianLawLean/SchOG/Mindestzahlen.lean` (`zweiDrittel`).
Nur Lesen, kein RIS-Zugriff; die Gesetzestexte wurden aus dem Kopf des Ausgangsmoduls genommen.

Ergebnis: Die Beweise stimmen im Kern mit dem Wortlaut überein. Ungleichungsrichtungen und die Abrundung (`Klassen / 20`,
`(2 · n + 2) / 3`) sind richtig. Es gibt einen sachlichen Fehler in der Prosa (Fund 1), eine Frage, deren Text nicht zu ihrem Satz passt
(Fund 2), und mehrere Unschärfen.

## Funde

### 1. Klasse 2 (Prosa widerspricht dem Satz und dem Wortlaut): falsche Zahlen für 40 und 41 bis 59 Klassen

* Datei: `AustrianLawLean/SchOG/SchulversucheAllaussagen.lean`, Kopf, Befund „Fünf von hundert“ (Zeilen 44 bis 46), und Docstring von
  `klassenanteil_unter_zwanzig` (Zeilen 177 und 178).
* Kopf: „bei 39 Klassen ist keine Versuchsklasse über einer Klasse zulässig, **bei 40 Klassen genau eine, bei 41 bis 59 weiterhin eine**.“
* Der Satz beweist das Gegenteil: `klassenanteilZulaessig 2 40 = true` und `klassenanteilZulaessig 3 40 = false`. Bei 40 Klassen sind
  **zwei** zulässig (`20 · 2 ≤ 40`), bei 41 bis 59 weiterhin **zwei**, erst ab 60 drei. Gegenbeispiel: 40 Klassen, 2 Versuchsklassen,
  5 vH von 40 sind genau 2.
* Der Docstring des Satzes ist ebenfalls unklar: „bei 39 Klassen ist keine Versuchsklasse über einer zulässig …, bei 40 Klassen
  **ebenfalls** (zwei Klassen sind genau 5 vH)“. „Ebenfalls“ widerspricht dem Klammersatz und dem bewiesenen `2 40 = true`.
* Vorschlag: Kopf: „bei 39 Klassen ist höchstens eine Versuchsklasse zulässig (zwei wären 5,13 vH), bei 40 bis 59 Klassen zwei, ab 60
  drei.“ Docstring entsprechend. Der Satzname `klassenanteil_unter_zwanzig` passt nicht zum Inhalt (39, 40, 59). Besser `klassenanteil_grenzfaelle`.
  Der Satz ist außerdem ein `theorem` mit der Beschriftung „Beispiel“; ein `example` oder die Beschriftung „Grenzbeispiele“ wäre ehrlicher.

### 2. Klasse 3 (Frage und Satz passen nicht zusammen): `frage_verlaengerung_hilft`

* Datei: `AustrianLawLean/Fragen/Schulversuche.lean`, Zeilen 26 bis 32.
* Die Frage sagt: „Ein Schulversuch … ist **zehn** Schuljahre alt und wurde noch nicht verlängert … Hilft die Verlängerung?“ Bei vier
  Schulstufen sind zehn Schuljahre ohne Verlängerung zulässig (`hoechstdauer 4 false = 10`). Die Verlängerung ist dann nicht nötig, und
  die Antwort „Ja“ passt nicht. Der Satz prüft Dauer **12** (12 ohne Verlängerung: `dauerZuLang`; 12 mit: kein Hindernis; 13 mit: `dauerZuLang`).
  Der Fragetext nennt also die falsche Zahl. Außerdem ist „zehn Schuljahre alt“ eine andere Größe als die „Dauer“ des Schulversuchs
  im Gesetz (§ 7 Abs 3: die Dauer eines Schulversuchs, nicht bisheriges Alter).
* Vorschlag: Frage „Ein Schulversuch an einer Schule mit vier Schulstufen soll zwölf Schuljahre dauern und ist noch nicht verlängert. …
  Dreizehn …“. Die Antwort enthält die Zahlen schon richtig (10, 12, 13).

### 3. Klasse 4 (Definitionssätze als „Befund“, tautologischer Satz)

* `dauer_scharf` (Zeilen 87 bis 92): Die ersten beiden Konjunkte `hoechstdauer n v ≤ hoechstdauer n v` und
  `¬ (hoechstdauer n v + 1 ≤ hoechstdauer n v)` sind reine Tautologien. Der Inhalt liegt in den beiden Gleichungen
  `= 2 * n + 2` bzw. `= 2 * n + 4`, und die entfalten nur die Definition (schon in `hoechstdauer_formel` im Ausgangsmodul). Der Satz ist
  „Befund (scharfe Grenze, beidseitig …)“ und im Kopf als allgemeine Folgerung aufgeführt, aber nicht als „ausgewiesen“ gekennzeichnet. Die
  eigentliche beidseitige Grenze steht in `dauerZulaessig_gdw`. Vorschlag: `dauer_scharf` als „ausgewiesen“ kennzeichnen oder umformulieren
  zu `d ≤ hoechstdauer n v ↔ …` mit `d = 2n + 2` ja und `2n + 3` nein.
* `hindernisse_leer_gdw` (Zeilen 218 bis 228): Im Docstring und im Kopf unter „Befunde“ geführt, ist aber eine Entfaltung von `hindernisse`.
  Im Kopf (Zeilen 31 bis 33) gelten „`…_gdw`“ zwar pauschal als „ausgewiesen“, die Befundliste und der Docstring „Befund:“ widersprechen dem. Einheitlich als
  „Kennzeichnung (ausgewiesen)“ beschriften. Gleiches gilt für `hindernisse_laenge_hoechstens_vier` (reine Konstruktionseigenschaft der
  Liste mit vier Summanden); der Satz ist harmlos, sollte aber nicht als Befund zählen.
* `zustimmung_scharf` ist vollständig beidseitig; keine Beanstandung (die Voraussetzungen `0 < s`, `0 < n` stehen im Docstring: „Bei nichtleeren Gruppen“).

### 4. Klasse 4 (Lesart leere Gesamtheit)

Die Lesart ist ehrlich gekennzeichnet: Kopf („Lesart (Annahme des Ausgangsmoduls, hier als Satz sichtbar) … kein Satz des Gesetzes“), beide
Sätze `zustimmung_ohne_schueler_nie` und `zustimmung_ohne_lehrer_nie` („Lesart des Ausgangsmoduls als Satz“) und die Antwort in
`frage_zustimmung_klasse`. Keine Beanstandung der Kennzeichnung. Zwei Hinweise:

* Die Ergebnisse sind `Bool`; „nicht geregelt“ erscheint als `false` und im Ausgangsmodul als Hindernis `zustimmungFehlt`. Das ist
  die Lesart, aber nach AGENTS.md (ehrliche Ergebnistypen) nur über Docstring abgesichert, nicht im Typ. Für die Allaussagen reicht
  die Kennzeichnung; erwägenswert für eine spätere Berührung des Ausgangsmoduls (eigener Ausgang für leere Gesamtheit).
* Beide Sätze quantifizieren über beliebige zustimmende Zahl `e` bzw. `l` (auch `e > 0` bei `s = 0`), also auch über unmögliche Eingaben;
  für eine Lesart unschädlich.

### 5. Klasse 4 (Berufsschule und Integration)

* Der Fall der Berufsschule (Abs 7 Satz 3) ist im Kopf des neuen Moduls unter „Nicht modelliert“ richtig genannt. Die Befunde und die Frage
  zur Zustimmung sprechen durchgehend von „Erziehungsberechtigten“; die Fragen betreffen eine Mittelschule, daher keine Falschaussage. Im Kopf
  sollte der Satz zu `zustimmung_gdw` den Hinweis aus Annahme 4 des Ausgangsmoduls (die Zahl der Zustimmenden ist bei Berufsschulen die der
  Schüler) kurz wiederholen, weil die Befunde („Erziehungsberechtigte“) sonst allgemeiner klingen als das Modell.
* Beide neuen Dateien sind noch nicht in `AustrianLawLean.lean` (dort nur `SchOG.Schulversuche`, Zeile 1244) bzw. `AustrianLawLean/Fragen.lean`
  eingetragen, ebenso nicht in `stand.json` und `site/module.md`. Das ist beim Einpflegen nachzuholen.

## Geprüft, ohne Beanstandung

* Richtungstest: `dauerZulaessig_gdw` (`d ≤ 2n+2 ∨ (v ∧ d ≤ 2n+4)` entspricht „darf das Doppelte … zuzüglich zwei nicht übersteigen“ und
  „einmalige Verlängerung um zwei weitere“), `klassenanteil_gdw` (`100 v ≤ 5 k ↔ 20 v ≤ k`, „nicht übersteigen“ ist `≤`), `zweiDrittel`
  (`2 · gesamt ≤ 3 · zahl`, „mindestens zwei Drittel“), Monotonien in der richtigen Richtung (mehr Klassen, weniger Versuchsklassen,
  mehr Zustimmende, mehr Schulstufen).
* Rundung: `Klassen / 20` ist die größte zulässige Zahl, `(2 · n + 2) / 3` die kleinste genügende Zahl. Zahlenbeispiele nachgerechnet:
  22 Schüler: 15 genügen (45 ≥ 44), 14 nicht (42 < 44); 7 Lehrer: 5 genügen (15 ≥ 14), 4 nicht (12 < 14); 39 Klassen: 1 zulässig (20 ≤ 39), 2 nicht
  (40 > 39); sechs Schulstufen: 14 und 16.
* Antworten der Fragen zu § 7 Abs 7 und Abs 8 stimmen mit dem Wortlaut überein (beide Gruppen getrennt, `20 · v ≤ k`, 39 Klassen höchstens eine, 40 Klassen
  zwei). Das Beispiel „5 vH von 39 sind weniger als zwei Klassen; zwei Klassen sind 5,13 vH“ stimmt (2/39 = 5,128).
* Grenzbeispiele sind beidseitig vorhanden für Dauer (`dauer_scharf`, Beispiel mit sechs Schulstufen, Ausgangsmodul 4 und 5), Zustimmung beider Gruppen
  (`zustimmung_scharf`, Beispiel 22/7) und Klassenanteil (39, 40, 59 sowie jede Klassenzahl). Eine fehlende Randprobe: Dauer ist nur über das Ausgangsmodul
  und das Zahlenbeispiel 6 beidseitig an einer konkreten Zahl belegt; `dauerZulaessig_gdw` deckt es für alle Zahlen ab.
* Kein `sorry`, kein `axiom`; Bezeichner im Kopf (`dauerZulaessig_gdw`, `zustimmung_ohne_schueler_nie`, `hindernisse_leer_kuerzere_dauer`
  usw.) existieren unter genau diesem Namen.

## Kurzliste

1. Klasse 2: falsche Zahlen für 40 und 41 bis 59 Klassen im Kopf und im Docstring von `klassenanteil_unter_zwanzig` (richtig: zwei, nicht eine).
2. Klasse 3: `frage_verlaengerung_hilft` nennt „zehn Schuljahre“, der Satz prüft zwölf; Frage umformulieren.
3. Klasse 4: `dauer_scharf` teils Tautologie, `hindernisse_leer_gdw` und `hindernisse_laenge_hoechstens_vier` als „Befund“ statt „ausgewiesen“.
4. Klasse 4: Lesart zur leeren Gesamtheit ehrlich gekennzeichnet (keine Beanstandung), Hinweis auf `Bool`-Ausgang.
5. Klasse 4: Hinweis auf Berufsschule bei den Zustimmungs-Befunden ergänzen; Einpflegen in `AustrianLawLean.lean`, `Fragen.lean`, `stand.json` steht aus.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Klasse 2, Zahlen 40 und 41 bis 59 Klassen) | Kopf berichtigt (39: höchstens eine; 40 bis 59: zwei; ab 60: drei); Docstring neu gefasst; Satz umbenannt in `klassenanteil_grenzfaelle`. |
| 2 (Klasse 3, `frage_verlaengerung_hilft`) | Frage nennt jetzt zwölf Schuljahre (Dauer, nicht „alt“); Antwort „Nur mit der Verlängerung“. |
| 3 (Klasse 4, Tautologie, Befund/ausgewiesen) | `dauer_scharf` neu als echte beidseitige Grenze (`2n + 2` ja, `2n + 3` nein; verlängert `2n + 4` ja, `2n + 5` nein); `hindernisse_leer_gdw` und `hindernisse_laenge_hoechstens_vier` als „ausgewiesen“ gekennzeichnet. |
| 4 (Klasse 4, Lesart leere Gesamtheit) | Keine Beanstandung; der `Bool`-Ausgang bleibt wie im Ausgangsmodul (Hinweis für eine spätere Berührung). |
| 5 (Klasse 4, Berufsschule, Einpflegen) | Hinweis auf Annahme 4 unter „Nicht modelliert“ ergänzt; Einpflegen in der Integration. |
