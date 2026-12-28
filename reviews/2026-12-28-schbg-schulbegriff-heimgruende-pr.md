# Gegenprüfung: SchBG Schulbegriff, Semesterformen, Heimgründe

Inoffiziell, keine Rechtsauskunft.

Geprüft: Diff zu § 1b, § 9 Abs 1 und § 11 Abs 1 SchBG samt Fragen und Befund, gegen die gespeicherten RIS-Seiten (ohne neuen Abruf, ohne `lake`).

## Klasse 2: sachliche Widersprüche

**1. `grund` sagt bei Semester-Sonderformen sicher „nein“, der Hinweis darauf ist weggefallen.**
`AustrianLawLean/SchBG/Anspruch.lean:199-202` und `:648`.
Wortlaut § 9 Abs 1: „ab der 10. Schulstufe oder von in Semester gegliederten Sonderformen“.
`grund` rechnet `schuleFuerSchulbeihilfe .mittlereOderHoehere schulstufe` und hat keine Eingabe für Semester-Sonderformen. Für Studierende im ersten Semester liefert es `schulbeihilfe = nein`; das neue Modul und `frage_semester` sagen das Gegenteil. Der neue Satz „Seine Eingaben `schulart`, `ordentlicherSchueler` und `auswaerts` werden dort bestimmt“ hilft nicht, denn keine dieser Eingaben bildet die Semesterform ab. Bisher stand „Semester und Module“ unter „Nicht modelliert“.
Vorschlag: ausdrücklich schreiben, dass `grund` Semester-Sonderformen nicht kennt und für sie unter der 10. Schulstufe zu Unrecht (nach der Lesart des Moduls) „nein“ gibt, oder `grund` um das Merkmal ergänzen.

## Klasse 3: überzogene Aussagen

**2. Der Befund der Webseite ist zu weit.**
`site/befunde.md:1228`: „wer sonst keinen Grund hat, bekommt im Modell „offen““.
`offen` gibt es nur mit `forstSchuelerheim = true` (Unterbringung im Schülerheim einer Forstfachschule) und Schule außerhalb des maßgeblichen Wohnorts. Alle anderen ohne Grund bekommen „nein“ (`auswaerts_ausgaenge`, zweiter Fall).
Vorschlag: „wer nur im Schülerheim einer Forstfachschule untergebracht ist, bekommt im Modell „offen““.

## Klasse 4: kleinere Unschärfen

**3. Falsche Fundstelle in der Anlage.** `AustrianLawLean/SchBG/Heimgruende.lean:34`: „in Punkt 8.11.8“. Die Anlage hat Punkt 8.11. Die gespeicherte Seite zeigt „8.11.“ und dahinter den Vorlesetext „8 Punkt 11“, der im Textauszug zu „8.11.8 Punkt 11“ verklebt ist. Vorschlag: „Punkt 8.11“.

**4. Frage zur Heimpflicht kann Laien irreführen.** `AustrianLawLean/Fragen/Schulbegriff.lean:45-46`: „weil die Schule das gesetzlich vorschreibt“. Wortlaut § 11 Abs 1 Z 4: „gesetzlich verpflichtet sind“. Eine Internatsregel der Schule allein genügt nicht. Vorschlag: „weil ein Gesetz das für diese Schule vorschreibt“.

**5. Hinweis: Fehlerseite.** Der Verweis auf den aufgehobenen § 123 (und „Fortgesetzes“ statt Forstgesetzes) ist ein Fall für AGENTS.md 8a (`site/fehler/`). Im Diff gibt es keine. Ein Issue darf ohne den Eigentümer nicht angelegt werden; das im PR oder in der Übergabe nennen.

## Geprüft ohne Fund

* § 1b Abs 1: 8 Monate, 30 Wochenstunden, 1 200 und 500 Stunden jeweils inklusiv, „entweder … oder“, Z 1 bis 5; Z 3 ohne Öffentlichkeitsrecht (Lesart genannt).
* § 1b Abs 2: Z 1 oder Z 2, in Z 2 „verliehen und nicht entzogen sowie angesucht“. Abs 4: „nur wegen“ (Lesart genannt).
* § 11 Abs 1: „außerhalb des Wohnortes“ und Z 1, 3 oder 4; letzter Satz.
* Der Verweis ins Leere trägt: § 24 SchBG ordnet die jeweils geltende Fassung an, und § 123 Forstgesetz ist nach BGBl. I Nr. 59/2002 mit 1. Juni 2002 außer Kraft. Der geltende § 117 Abs 3 Z 1 nennt nur die Möglichkeit der Unterbringung. Das Modell lässt die Folge richtig offen. Das Zitat aus § 123 alt (Abs 1) stimmt.
* § 23b ist als nicht geprüft ausgewiesen; §§ 24 bis 26 ergeben für den modellierten Zeitraum nichts Abweichendes.

## Erledigung

1: Kopf und Docstring von `SchBG.Anspruch.grund` sagen nun, dass die Semester-Sonderformen dort nicht geprüft werden, und nennen
die zuständigen Funktionen (keine neue Eingabe in `Antrag`). 2 bis 4 im Text berichtigt. 5: Eine Fehlerseite braucht ein Issue;
offen als Hinweis im PR-Text.
