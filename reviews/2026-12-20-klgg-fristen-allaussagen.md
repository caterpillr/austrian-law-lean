# Review: KlGG Fristen-Allaussagen (`KlGG/FristenAllaussagen.lean`, `Fragen/KleingartenFristen.lean`)

Keine Rechtsauskunft. Siehe README.

Geprüft: beide neuen Dateien gegen `KlGG/Kuendigung.lean` (`rueckstandUeberFrist`, `fristEndeAb`), `KlGG/Pachtzins.lean`
(`rueckforderungInFrist`) und die dort wörtlich zitierten Normtexte (§ 6 Abs 2 lit d, § 12 Abs 2 lit a, § 5 Abs 4, § 11 Abs 5 und 6).
Beide Module bauen mit `--wfail`. Das RIS wurde nicht abgefragt; es gilt der Wortlaut aus den Modulköpfen.

## Gesamturteil

Alle Sätze sind bewiesen, und ich habe keinen falschen Satz gefunden. Die Beweise führen die Richtung korrekt:
`ja` einer längeren Frist folgt `ja` der kürzeren, `nein` der kürzeren folgt `nein` der längeren.
Die Hypothesen (`gueltig`, Jahr ≥ 2000) stammen aus `Datum.plusMonate_mono(_monate)`. Sie sind genannt und nötig.
`rueckstand_ja_mono_stichtag` braucht keine und hat keine. Bei `rueckstand_ja_mono_mahnung` genügt `2000 ≤ mahnung.jahr` für die frühere Mahnung.
Die Beispielstage habe ich nachgerechnet:

* 15. 1. 2027 ist ein Freitag. Das Ende der drei Monate ist Donnerstag, 15. 4.; das Ende des einen Monats ist Montag, 15. 2.
* Der 31. 1. 2027 ist ein Sonntag. Der 28. 2. 2027 ist ebenfalls ein Sonntag und rückt auf Montag, 1. 3. Das gilt für die Mahnung vom 30. und vom 31. 1. gleich (Klemmregel).
* Der 11. 5. 2030 ist ein Samstag; das Ende liegt am Freitag, 10. 5., so dass `nein` stimmt.

Die Beispiele wenden die Sätze tatsächlich an. Die Schwächen liegen in der Sprache der Fragen und im Rechtsgehalt der Aussagen,
nicht im Beweis.

## Befunde

### Klasse 2 (Aussage zu stark oder irreführend)

1. **`Fragen/KleingartenFristen.lean`, `frage_rueckstand_monate`, Antworttext: „Nach vier Monaten kann ein Rückstand von mehr als einem Monat
   bestehen, ohne dass drei Monate überschritten sind“.** Das Beispiel (`rueckstand_umkehrung_gilt_nicht`) ist Mahnung 15. 1., Stichtag 1. 3., also
   rund sechseinhalb Wochen nach der Mahnung, nicht vier Monate. Nach vier Monaten sind drei Monate immer überschritten. Der Satz ist
   falsch und muss lauten „nach gut sechs Wochen“ (oder „am 1. März bei einer Mahnung vom 15. Jänner“).
2. **`frage_rueckstand_monate`, Fragestellung: Generalpächter und Unterpächter in einer Frage.** „Mein Generalpächter ist … im Rückstand. Ist dann auch der
   Unterpächter-Rückstand bei derselben Mahnung länger als einen Monat?“ Der Fragesteller ist nach dem Wortlaut Unterpächter. Der Rückstand des
   Generalpächters (gegenüber dem Verpächter, § 6 Abs 2 lit d) und der des Unterpächters (gegenüber dem Generalpächter, § 12 Abs 2 lit a)
   sind verschiedene Schulden mit verschiedenen Mahnungen. Rechtlich folgt aus dem einen nichts für den anderen. Der Satz
   `generalpaechter_ja_dann_unterpaechter_ja` sagt nur etwas über die Fristrechnung, nämlich dass bei **gleichem Mahndatum und Stichtag** die kürzere
   Frist früher abläuft. Die Frage sollte so gestellt werden („Bei gleichem Mahndatum: Wenn die Dreimonatsfrist abgelaufen ist, ist dann auch die
   Einmonatsfrist abgelaufen?“) oder ausdrücklich sagen, dass es um die Rechnung geht. Gleiches gilt für den Docstring von
   `generalpaechter_ja_dann_unterpaechter_ja`: Er nennt „bei gleicher Mahnung“, die Frage nicht.
3. **`frage_abloese_pachtzins` und `abloese_ja_dann_pachtzins_ja`: „aus derselben Leistung“.** Eine Ablöse (§ 11 Abs 5 Satz 2: Ablöseleistungen über den Ersatz
   nach § 16 Abs 1 hinaus) und ein überhöhter (Unter-)Pachtzins (§ 5 Abs 4; § 11 Abs 6) sind nach dem Wortlaut verschiedene Leistungen mit verschiedenen
   Ansprüchen. Der Satz ist ein Vergleich zweier Fristen ab demselben Tag. Der Docstring von `abloese_ja_dann_pachtzins_ja` und die
   Frage lesen sich, als hänge die Rückforderbarkeit des einen Anspruchs rechtlich am anderen. Das Modulkopf-Wort „Die Ablöse ist nur rückforderbar, solange der überhöhte Pachtzins es ist“ ist in dieser Form falsch: Dazu gibt es
   keine Verknüpfung im Gesetz. Zu formulieren: „Bei gleichem Leistungstag endet die Jahresfrist nie nach der Dreijahresfrist.“ Die Frage
   „Nie ist es umgekehrt“ stützt sich auf einen Satz mit Hypothesen (Datum gültig, ab 2000, nur Fristrechnung im Modell) und sollte „im Modell“ sagen.
4. **Hemmung beim Satz `pachtzins_nein_dann_abloese_nein`.** `pachtzinsRueckforderbar` rechnet ohne Hemmung (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2, in
   `Pachtzins.lean` als `@nicht-modelliert` geführt). Ein `nein` des Pachtzinses im Modell kann bei einem anhängigen Verfahren in Wirklichkeit ein `ja` sein.
   Dann ist der Satz im Modell wahr, sagt aber über das Gesetz weniger, als der Docstring „nicht mehr rückforderbar“ nahelegt. Der Kopf nennt die Hemmung
   nur unter „Nicht modelliert“, der Satz selbst nicht. Den Hinweis in den Docstring von `pachtzins_nein_dann_abloese_nein` aufnehmen (die `ja`-Richtung ist
   von der Hemmung nicht berührt, denn die Hemmung verlängert nur).

### Klasse 3 (Genauigkeit, Vollständigkeit)

5. **Kopf, Aufzählung erster Punkt.** „Wer länger als drei Monate im Rückstand ist, ist es auch länger als einen Monat“ lässt „bei gleicher Mahnung“ weg
   (der Satz darunter hat es). Ergänzen.
6. **Kopf, „Für jedes gültige Datum ab 2000 gilt“ und `abloese_ja_dann_pachtzins_ja`.** Der Kopf trägt die Einschränkung auf gültige Daten ab 2000 korrekt vor die
   Liste, aber `rueckstand_ja_mono_stichtag` gilt ohne diese Voraussetzung. Das ist nur eine Unschärfe zugunsten der Vorsicht, kein Fehler.
7. **Aufnahme in die Erzeugnisse.** `AustrianLawLean.lean` und `site/module.md` enthalten die neuen Module noch nicht. `python3 tools/module_erzeugen.py`
   ist zu laufen (3d), sonst schlägt `--pruefen` im Gate fehl. Die Zeile `-- Modultabelle:` steht im Modul. Ob `PLAN.md` und `site/befunde.md` den Befund
   tragen, habe ich nicht geprüft (nicht im Auftrag).
8. **Offen-Ausgang nicht eigens bewiesen.** Der Kopf sagt, `offen` bleibe „dazwischen“, aber kein Satz zeigt etwas über `offen` (zum Beispiel, dass ein
   `offen` der Einmonatsfrist `ja` der Dreimonatsfrist ausschließt, was aus `rueckstand_ja_mono_monate` folgt). Das ist keine Fehlbehauptung, weil die Aussage nur im
   Kopf steht. Vorschlag: den Halbsatz mit dem Beleg versehen oder streichen.
9. **Beispiele.** `example` zu `rueckstand_ja_mono_stichtag` (Stichtag 16. 2. gegen 20. 2.) und zu `rueckstand_ja_mono_mahnung` (Mahnung 30. und 31. 1.) sind
   zulässig, aber schwach: Bei der Mahnung sind beide Enden gleich (Klemmregel), der Satz wird also an einem Fall angewandt, in dem die Monotonie nicht streng ist.
   Das ist gerade der Grenzfall und gut, nur der Docstring könnte sagen, dass beide Enden gleich sind.

### Klasse 4 (Prosa, Stil)

10. **`frage_abloese_pachtzins`:** „Pachtzins“ ist für den Unterpächter der Unterpachtzins (§ 11 Abs 6); § 5 Abs 4 betrifft Generalpachtverträge. Die Frage
    sollte den Begriff des Gesetzes nennen (Fragen müssen Fachbegriffe verwenden, AGENTS 3). „Vor zwei Jahren“ ist im Satz als Datumspaar (10. 5. 2027 bis 10. 5. 2029) belegt, aber
    nicht allgemein bewiesen; dass jedes Stichtag zwei Jahre nach der Leistung `nein` für die Ablöse ergibt, folgt hier nur aus dem Beispiel.
11. **Lesart-Kennzeichnung:** Der Fristbeginn ab Mahnung ist ausgewiesen (`rueckstandUeberFrist`). Das Jahr als `plusJahre` ab Leistung (Lesart § 902 ABGB) steht im
    Docstring von `rueckforderungInFrist`, aber nicht im neuen Kopf. Ein Verweis genügt.

## Zusammenfassung

* Alle Sätze: richtig, mit genannten und nötigen Hypothesen, Richtungen korrekt, kein Satz mit Ja/Nein/Offen vermischt.
* Handlungsbedarf vor dem Merge: Klasse 2 (Nr. 1 bis 4, vor allem die falsche „vier Monate“-Aussage und die Entkopplung von Rechnung und Rechtsfolge in
  Fragen und Docstrings) und Nr. 7 (Erzeugnisse).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, Nr. 1 (`frage_rueckstand_monate`, „nach vier Monaten“) | Antworttext neu: Mahnung 15. Jänner, Stichtag 1. März, mehr als ein Monat, noch nicht drei. |
| Klasse 2, Nr. 2 (Fragestellung verbindet verschiedene Schulden) | Frage nennt gleiches Mahndatum und Stichtag und sagt, dass nur die Fristen verglichen werden. |
| Klasse 2, Nr. 3 (Ablöse/Pachtzins als verknüpft; „nie“ ohne „im Modell“) | Docstring, Kopf und Frage: getrennte Ansprüche, gleicher Leistungstag, „im Modell“. |
| Klasse 2, Nr. 4 (`pachtzins_nein_dann_abloese_nein` ohne Hemmung) | Docstring nennt die fehlende Hemmung (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2). |
| Klasse 3/4: „bei gleicher Mahnung“ im Kopf, „Unterpachtzins“, Lesart § 902 ABGB | Im Kopf und Docstring ergänzt. |
| Klasse 3/4: schwache Beispiele, `offen` ohne eigenen Satz | Nicht geändert: Die Sätze sind allgemein bewiesen, die Beispiele wenden sie an; `offen` ist im Kopf als Rest benannt, kein Satz behauptet es. |
