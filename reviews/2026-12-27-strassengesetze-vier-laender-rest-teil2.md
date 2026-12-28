# Semantisches Review vom 27. Dezember 2026: Straßengesetze Steiermark und Salzburg (Benützung und Kosten), Teil 2

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

`AustrianLawLean/StmkStrG/Beitraege.lean`, `AustrianLawLean/StmkStrG/Kosten.lean`, `AustrianLawLean/SbgStrG/Benuetzung.lean`,
`AustrianLawLean/SbgStrG/Genossenschaft.lean`, `AustrianLawLean/Fragen/StrassengesetzeRest.lean` (alle Antworten, auch Burgenland und
Niederösterreich).

## Prüfumfang

* Zuerst Normtext und Grenztage, dann Vergleich mit dem Modell. Die „…“-Zitate der vier Module stehen wörtlich im Normtext.
* Als „nicht modelliert“ geführte Stellen nachgelesen: Salzburg §§ 35 bis 37, Steiermark §§ 45, 46 und 54.
* Salzburg § 40 in der Fassung zum 31. 7. 2025 (`LSB40002911`) nachgelesen: Abs 1 Satz 1 und 2 mit lit a und b sind gleich wie heute; der
  Satz über Bringungsanlagen fehlt dort.
* Rechtsprechung (VwGH, Rechtssätze): ‚LStVwG Stmk 1964 §30‘ und ‚LStG Slbg 1972 §34‘ (bisher nicht abgefragt) je 0 Treffer. Die zehn
  gespeicherten Rechtssätze zu Sbg § 40 und die Treffer zu Stmk §§ 18, 23 passen zu dem, was die Köpfe ihnen zuschreiben.
* Kein `lake build`, kein `#eval`: Gegenbeispiele von Hand aus dem Code gerechnet. `tools/stellen.py` lief mangels Texten im
  Zwischenspeicher nicht durch; die Liste in Nr. 12 ist von Hand erstellt.

## Gesamturteil

Die Grundregeln und Schwellen (vier Wochen, fünf Jahre, Drittel, mehr als 50 %, zwanzig Jahre am Jahrestag) stimmen, ebenso die Ergebnisse
aller geprüften Fragen an ihren Beispielwerten. Zu beheben sind vor allem eine Identität als Modell (Nr. 1), ein Widerspruch zwischen
Lesart und Code bei den zwanzig Jahren (Nr. 2), eine zu weite Antwort (Nr. 3) und ein Name, der mehr behauptet als geprüft ist (Nr. 5).

## Funde

### 1. `erhaltungsMehrkostenNochGeschuldet` ist die Identität (mittel)

* **Datei:** `StmkStrG/Beitraege.lean`.
* **Text:** § 18 Abs 1 Satz 2: „In gleicher Weise belasten auch die Mehrkosten für die Erhaltung solcher in kostspieligerer Weise
  ausgeführten Straßen die Unternehmung, insolange und insoweit die Straße der Unternehmung zum Vorteile dient.“
* **Modell:** `dientNochZumVorteil` wird unverändert zurückgegeben. Die Voraussetzungen aus Satz 1 (Einvernehmen, kostspieligere Ausführung
  zum Vorteil) fehlen, ‚insoweit‘ (nur anteilig) auch. `ja` ergibt sich also ohne Einvernehmen und ohne kostspieligere Ausführung.
  `AGENTS.md` 3.2: Eine Identität ist kein Modell.
* **Vorschlag:** Eingaben `einvernehmen`, `zuVorteilBeimBau`, `kostspieliger`, `dientNochZumVorteil` verknüpfen; den Umfang (‚insoweit‘) als
  nicht gerechnet nennen.

### 2. Zwanzig Jahre: `bis` darf nach dem Stichtag liegen (mittel)

* **Datei:** `SbgStrG/Benuetzung.lean`, `zwanzigJahre`, `ausschlussUnzulaessig`; Abschnitt „Lesarten“.
* **Text:** § 40 Abs 1 lit b: „in zumindest zwanzigjähriger Übung … benutzt wurde“.
* **Modell:** Die Lesart sagt: „Die zwanzig Jahre werden bis zum Stichtag gerechnet“. Der Code vergleicht nur `bis` mit `seit` und nie mit
  `stichtag`. Gegenbeispiel: Stichtag 1. 8. 2025, `uebung = (2. 8. 2006, 1. 1. 2030)` ergibt `some ja`, obwohl am Stichtag erst 19 Jahre
  vergangen sind.
* **Vorschlag:** `stichtag.lt bis` abfangen (`none`) oder mit dem früheren der beiden Tage rechnen; Grenzbeispiel ergänzen. Ebenso unmöglich
  und nicht abgefangen: in `mehrkostenNeubauCent` `kostspieliger = ja` bei `kostenCent ≤ notwendigCent` (Ergebnis `some 0`).

### 3. `frage_sbg_strassenzufahrt`: Antwort weiter als Modell und Recht (mittel)

* **Datei:** `Fragen/StrassengesetzeRest.lean`.
* **Text:** lit b verlangt, dass die Straße „allgemein und ungehindert benutzt wurde“; nach VwGH Ra 2014/06/0038 ist für Hinderungen nach
  Ablauf der 20 Jahre § 1488 ABGB analog heranzuziehen; die Ausschließung ist nur „soweit“ gesperrt.
* **Modell:** „Nein. Nach zwanzig Jahren allgemeiner Benützung … darf nicht ausgeschlossen werden, außer bei Bringungsanlagen.“ Das nennt
  als einzige Ausnahme die Bringungsanlage. Frage und Antwort lassen ‚ungehindert‘ und den späteren Verlust weg, den dasselbe Modell mit
  `verlorenDurchHinderung` führt. Die Benützung nur auf Grund von Servituten (Ro 2014/06/0080) zählt ebenfalls nicht.
* **Vorschlag:** In die Frage „ungehindert, nicht nur auf Grund von Wegerechten, seither nie behindert“ aufnehmen und den Vorbehalt
  (Verlust analog § 1488 ABGB) in die Antwort.

### 4. Analogie zu § 1488 ABGB ohne `## Spannungen`; Vorfassung als ungelesen geführt (niedrig bis mittel)

* **Datei:** `SbgStrG/Benuetzung.lean`, Kopf; `verlorenDurchHinderung`.
* **Befund:** Der Wortlaut kennt keinen späteren Verlust, die Rechtsprechung fügt ihn analog hinzu. Das Modell kennzeichnet die Analogie
  richtig und führt sie als Wertung. Bei `ja` kommt aber `nein` heraus, wo der Wortlaut allein `ja` gibt: Das ist nach `AGENTS.md` 4.8 ein
  Eintrag unter `## Spannungen` (Art: Analogie), samt Satz, der den Unterschied zeigt.
* Dass die Rechtsprechung zur Vorfassung weiter passt, lässt sich belegen: § 40 Abs 1 lit a und b sind in `LSB40002911` (Fassung zum
  31. 7. 2025) wortgleich. Der Kopf sagt zweimal, die frühere Fassung sei nicht gelesen. Vorschlag: nachtragen.

### 5. `beitragZulaessig` prüft nur den Deckel; `materialKostenCent` ist falsch benannt (mittel)

* **Datei:** `SbgStrG/Benuetzung.lean`.
* **Text:** § 28 Abs 2 Satz 2: nur Gemeindestraßen II. Klasse, nur Anrainer und Interessenten, nur „nach Maßgabe eines Beschlusses der
  Gemeindevertretung“, Deckel sind die Kosten der „Zufuhr des Bau- und Schottermaterials auf den Verwendungsplatz sowie die Durchführung
  der Straßenerhaltung mit diesem Material“.
* **Modell:** `betrag ≤ materialKostenCent` ergibt „zulässig“, auch für eine Straße I. Klasse oder ohne Beschluss. Der Deckel umfasst Zufuhr
  und Arbeit, nicht den Preis des Materials; der Parametername (und „Zufuhr und Einbau des Materials“ im Docstring) lädt dazu ein, die
  Materialkosten einzusetzen.
* **Vorschlag:** Umbenennen (etwa `beitragImDeckel`, `zufuhrUndErhaltungsKostenCent`) oder Klasse und Beschluss als Eingaben; `betrag` als
  Summe aller Beiträge benennen.

### 6. `entscheidetUeberVerpflichtung`: der Vorbehalt des privaten Rechtstitels trifft auch § 18 (niedrig bis mittel)

* **Datei:** `StmkStrG/Beitraege.lean`.
* **Text:** § 23 Abs 3 schränkt nur die Verpflichtungen nach Abs 1 und 2 auf solche ohne privaten Rechtstitel ein, „sowie über die
  Verpflichtung zur Vergütung von Mehrkosten nach § 18“.
* **Modell:** Keine Eingabe unterscheidet die beiden; `privatrechtstitelVorGericht = true` gibt auch für eine Mehrkostenvergütung nach § 18
  `none`.
* **Vorschlag:** Art der Verpflichtung als Eingabe oder im Docstring festhalten, dass bei § 18 immer `false` zu setzen ist.

### 7. `traeger` und `erhaltungBahnDrittel`: Ausnahme fehlt, Docstring sagt Falsches (niedrig bis mittel)

* **Datei:** `StmkStrG/Kosten.lean`.
* `traeger .landesstrasseBau = .land` nennt die Ausnahme des § 28 Abs 1 nicht (Durchzugsstrecken in Ortschaften: Gemeinde trägt Mehrkosten),
  obwohl dasselbe Modul sie führt. Der Vorbehalt „soweit nichts anderes vereinbart ist“ steht so weder in § 31 Abs 2 noch in § 32 Abs 2
  („trägt das Land allein“). Vorschlag: Docstring auf § 28 und § 31 Abs 3 verweisen, den Vereinbarungsvorbehalt auf § 30 Abs 2 beschränken.
* Docstring zu § 36: „Die übrigen zwei Drittel besorgt das Land (Abs 1).“ Abs 1 sagt, das Land besorgt die Erhaltung, nicht, dass es zwei
  Drittel trägt. „derzeit“ in Abs 2 Satz 2 (Altbeiträge bei Erlassung) sollte genannt werden.

### 8. `erhaltungsbeitragGeschuldet`: Vereinbarung ergibt `nein` (niedrig)

* **Datei:** `SbgStrG/Benuetzung.lean`.
* **Text:** § 7 Abs 5: Beitrag „mangels einer diesbezüglichen besonderen Vereinbarung“.
* **Modell:** Mit Vereinbarung ist „geschuldet“ `nein`, obwohl dann nach der Vereinbarung geschuldet sein kann; der Name verschweigt
  „nach Abs 5“. Auch `ja` heißt noch nicht entstanden (Abs 7).
* **Vorschlag:** eigener Ausgang „richtet sich nach der Vereinbarung“ oder Name und Docstring auf den gesetzlichen Anspruch beschränken.

### 9. Wertungen als `Bool` (niedrig)

`Benuetzer.eisenbahn (bahnbau : Bool)` („besonders stark benützt“, § 19 Abs 2) und `herstellung (nurGemeinden : Bool)` („lediglich …
zugute kommt“ bzw. „zu dienen bestimmt“, § 33 Abs 2) sind Wertungen. `AGENTS.md` 3.2 verlangt `Wertung` mit Offen-Ausgang.

### 10. `bildungPflicht` und `grundstuecksStimme`: Einheit und Eingaben (niedrig)

* `anteilPromille` kann „mehr als 50 %“ nicht fein genug abbilden: 50,04 % wird abgerundet zu 500 und ergibt `nein`. Vorschlag: Zähler und
  Nenner der Anteile.
* Stimmen alle Interessenten zu (`zustimmend = interessenten`) mit weniger als 1000 Promille, ist die Eingabe unmöglich und wird nicht
  abgefangen.
* `grundstuecksStimme` kennt keine Enthaltung: Stimmt ein Miteigentümer nicht ab, sagt das Gesetz nichts; der Kopf nennt das nicht.

### 11. Genossenschaft: Umfangsangaben stimmen nicht (niedrig bis mittel)

* Modultabelle: „§§ 32 bis 35“; der Titel sagt „§§ 32 bis 34“, und § 35 ist ausdrücklich nicht gerechnet. Vorschlag: „§§ 32 bis 34“.
* „§§ 36 bis 39 (Organe, Aufsicht, Auflösung)“ gibt §§ 36 und 37 falsch wieder: Sie regeln nachträgliche Einbeziehung und Ausscheiden.
  § 37 Abs 4 (Erstattung innerhalb von zehn Jahren, Abschreibung 10 % je begonnenes Jahr) ist eine Rechenregel und modellierbar; § 36 Abs 4
  (nachträglicher Beitrag nach Zeitwert) ebenso mit Eingaben. Vorschlag: richtig beschreiben, § 37 Abs 4 als offenes Paket führen.

### 12. Stellen ohne Zuordnung; Aussage in `frage_stmk_bus` ohne Modell (niedrig)

* In den steirischen Modulen haben weder `@key` noch `@nicht-modelliert`: § 18 Abs 2, § 19 Abs 3, § 20 Abs 2 und Abs 3 Satz 1, § 23 Abs 2,
  § 28 Abs 1 Satz 1, Abs 2 Satz 1 und Abs 4 Satz 2, § 32 Abs 1 und 3, § 33 Abs 1, § 36 Abs 1. Nach `tools/stellen.py` prüfen, sobald die
  Texte im Zwischenspeicher liegen. Die Salzburger Module tragen keine Tags.
* `frage_stmk_bus` antwortet auch „Für schuldhaft verursachte Schäden haben sie trotzdem Ersatz zu leisten“ (§ 19 Abs 3). Das trifft zu,
  steht aber weder im Satz noch im Modul. Vorschlag: modellieren oder unter „Nicht modelliert“ und in der Antwort als Hinweis kennzeichnen.

### 13. Köpfe widersprechen sich zum Stichtag; Fristbeispiel ohne freien Tag (niedrig)

* `StmkStrG/Beitraege.lean` und `SbgStrG/Genossenschaft.lean` sagen „Die Funktionen nehmen keinen Stichtag“ und direkt darauf, die
  `…Am`-Funktionen nähmen ihn.
* `einwendungRechtzeitig` hat nur Beispiele mit Ende an einem Montag und Dienstag. `AGENTS.md` 3.2 verlangt einen Grenzfall mit Ende an
  einem freien Tag (etwa Beginn 7. 3. 2026, rechnerisches Ende am Samstag, 4. 4.).

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | `erhaltungsMehrkostenNochGeschuldet` verlangt Einvernehmen, Vorteil, kostspieligere Ausführung und fortdauernden Vorteil; ‚insoweit‘ als nicht gerechnet genannt. |
| 2 | Übung, die nach dem Stichtag endet, gibt `none`; unmögliche Mehrkosten (nicht teurer) geben `none`. |
| 3 | Frage um ungehindert und Wegerechte ergänzt, Antwort um den möglichen Verlust. |
| 4 | Abschnitt „Spannungen“ mit Satz `spannung_verlust`; Vorfassung `LSB40002911` nachgetragen. |
| 5 | `beitragImRahmen` mit Straßenklasse und Beschluss; Parameter nennt Zufuhr und Erhaltung. |
| 6 | Eingabe `mehrkostenNach18`; der Vorbehalt des privaten Rechtstitels trifft § 18 nicht. |
| 7 | Docstrings zu `traeger` und § 36 berichtigt. |
| 8 | Bei besonderer Vereinbarung `none`. |
| 9 | Bahnbau und ‚nur Gemeinden‘ sind `Wertung`. |
| 10 | Anteile als Bruch, unmögliche Zustimmung `none`, Enthaltung im Kopf. |
| 11 | Umfang „§§ 32 bis 34“, §§ 36 und 37 richtig beschrieben und als offen geführt. |
| 12 | Stellen zugeordnet; Satz zum Schadenersatz aus der Antwort genommen. |
| 13 | Köpfe berichtigt; Fristbeispiel mit Ende am Samstag vor Ostern. |
