# Semantische Gegenprüfung: HeimAufG § 5, Arzt und pflegerische Maßnahmen (Issue #131)

Umfang: die Änderungen in `AustrianLawLean/HeimAufG/Freiheitsbeschraenkung.lean` (Annahmen, Spannungen, `Anordnender`, `anordnungsbefugt`,
`pflege_nur_dgkp_mit_betrauung`) und in `AustrianLawLean/Fragen/Unterbringung.lean` (`frage_bettgitter_aerztin`).

Quellen (parlament.gv.at): ErläutRV 601 BlgNR XXIV. GP
(https://www.parlament.gv.at/dokument/XXIV/I/601/fname_178187.pdf, Textgegenüberstellung
https://www.parlament.gv.at/dokument/XXIV/I/601/fname_178188.pdf), Ausschussbericht 608 BlgNR XXIV. GP samt Gesetzestext
(https://www.parlament.gv.at/dokument/XXIV/I/608/fname_180018.pdf, https://www.parlament.gv.at/dokument/XXIV/I/608/fname_180019.pdf),
ErläutRV 353 BlgNR XXII. GP. Geltender Wortlaut nach dem Modulkopf (`NOR40192836`); das RIS wurde nicht neu abgefragt, das OGH-Zitat nicht neu geprüft.

Seitenzählung: Die Angabe ‚N von 25‘ steht in der Textfassung am Kopf der Seite, deren Text darauf folgt.

Zahl je Klasse: **K1: 0, K2: 2, K3: 1, K4: 3**

## Befunde

### 1 (K2) Seitenangabe ‚21 f‘ ist falsch

Stellen: Annahme ‚Kein Arzt für rein pflegerische Maßnahmen‘, Spannung ‚Betraute Pflegeperson‘, Docstrings von `anordnungsbefugt`,
`pflege_nur_dgkp_mit_betrauung` und `frage_bettgitter_aerztin`.

Der zitierte Satz (‚Während nach § 5 Abs. 1 Z 1 …‘) beginnt unten auf S. 20 und endet oben auf S. 21. ‚Zu Z 2 (§ 5 Abs. 1 und 2)‘ beginnt auf S. 19.
S. 22 enthält zur Frage Arzt oder Pflege nur das Weisungsverhältnis.

Korrektur: an allen fünf Stellen ‚20 f‘. Im Annahmenpunkt bei ‚pro forma‘ statt ‚S. 20 f‘ nur ‚S. 20‘.

### 2 (K2) Beschäftigungserfordernis: Das Modell entscheidet doch

Die Spannung sagt, ob eine betraute, aber nicht in der Einrichtung beschäftigte Person anordnen darf, entscheide das Modell nicht. Zugleich heißt
`Anordnender.gehobenerDienstMitBetrauung` jetzt ‚betraut und dort beschäftigt‘. Die betraute, nicht beschäftigte Person ist damit weder dieser
Konstruktor noch `gehobenerDienstOhneBetrauung`. Es bleibt `andere`, und `pflege_nur_dgkp_mit_betrauung` gibt dafür `false`. Die Materialien-Lesart ist so
in den Konstruktor eingebaut, gegen den Wortlaut als Hauptantwort.

Korrektur: Den Konstruktor wie bisher am Wortlaut definieren (betraut). In der Spannung unter **Modell** schreiben: Das Modell folgt dem Wortlaut und
prüft die Beschäftigung nicht; für eine betraute, nicht beschäftigte Person ist sein `true` nach den Materialien zweifelhaft. Denselben Punkt unter
‚Nicht modelliert‘ nennen. Alternative: eigener Konstruktor und ein Ergebnis mit offenem Ausgang.

### 3 (K3) Die Materialien sind weniger eindeutig belegt, als sie sein könnten

a) Gegenstelle, die der Text nicht nennt (S. 20): ‚Ob eine Freiheitsbeschränkung einem Arzt vorbehalten ist oder (auch) von einem Angehörigen des
gehobenen Dienstes für Gesundheits- und Krankenpflege angeordnet werden kann und darf, hängt davon ab, …‘. Das ‚(auch)‘ lässt sich so lesen, dass bei
nicht vorbehaltenen Maßnahmen neben der Pflege auch der Arzt befugt bleibt.

b) Deutlicher für das Modell als der zitierte Satz sind zwei Stellen. S. 6, lit. e: ‚soll die Befugnis der Ärzte zur Anordnung von
Freiheitsbeschränkungen auf jene Bereiche beschränkt werden, die Ärzten gesetzlich vorbehalten sind‘. S. 2: ‚ärztliche Maßnahmen sind von Ärzten,
pflegerische Maßnahmen sind von Angehörigen des gehobenen Dienstes der Gesundheits- und Krankenpflege […] anzuordnen‘.

Ein Widerspruch zu `anordnungsbefugt` folgt daraus nicht: Die beiden Stellen unter b) tragen die Tabelle. Korrektur: S. 6 (und S. 2) im Annahmenpunkt
anführen und die Stelle mit ‚(auch)‘ als mögliche Gegenlesart in einem Satz nennen.

### 4 (K4) Doppelung im Annahmenpunkt

‚im Bereich der Pflege dagegen ‚können diese im Bereich der Pflege …‘‘. Vorschlag: ‚Nach Z 1 ist jeder beschäftigte oder beigezogene Arzt befugt,
während Beschränkungen im Bereich der Pflege nach Z 2 ‚nur von einem … angeordnet werden‘ können.‘

### 5 (K4) ‚Ziel war‘ verkürzt

Die ‚pro forma‘-Anordnung ist einer der genannten Gründe. Daneben stehen die fehlenden pflegerischen und pädagogischen Kenntnisse der Ärzte und Art 1
Abs 3 PersFrG. Vorschlag: ‚Ein Anlass war, …‘.

### 6 (K4) ‚Eine Entscheidung zu einem Arzt ist nicht bekannt‘ ohne Suche

Im Annahmenpunkt und in `frage_bettgitter_aerztin` die Suche dazusagen (etwa ‚in der Abfrage `HeimAufG §5`, Justiz, nicht gefunden‘), sofern sie
das deckt.

## Geprüft und in Ordnung

* Beide wörtlichen Materialzitate im Modul stimmen Wort für Wort; ‚pro forma‘ steht so im Text.
* ‚Der Justizausschuss änderte nur Abs 2‘: § 5 Abs 1 lautet in der Regierungsvorlage und im Ausschusstext gleich, der Abänderungsantrag betrifft
  Abs 2.
* ‚Z 1 und Z 2 gelten seither unverändert‘: Der Ausschusstext gleicht dem geltenden Wortlaut in Z 1 und Z 2 (Endstände verglichen, Zwischenfassungen
  nicht). Z 3 wurde später um die Einrichtungen für Minderjährige erweitert; das behauptet der Text nicht anders.
* ErläutRV 353 BlgNR XXII. GP, ‚Zu § 5‘, behandelt die frühere Regelung nach ärztlicher bzw. pflegerischer Leitung. ‚Hier nicht einschlägig‘ trifft zu.
* Sitzgurte bei starker Sedierung unter Z 1 und der Docstring von `Anordnender.arzt` (beschäftigt oder beigezogen, ius practicandi) sind gedeckt
  (S. 20).
* `frage_bettgitter_aerztin`: Die Antwort ist vom Wortlaut getragen; die Annahme (rein pflegerische Maßnahme) steht in der Frage, die Ausnahme nach
  Z 1 in der Antwort. Die Prosa über Z 1 entspricht dem zweiten Teil des Satzes (`aerztlichVorbehalten`, `arzt`). Dass eine Freiheitsbeschränkung
  vorliegt, setzt die Frage aus dem vorigen Beispiel voraus.

## Erledigung

Alle Funde übernommen; die Seiten wurden seitenweise am PDF nachgeprüft (die Seitenzahl steht am Seitenanfang).

| Fund | Erledigung |
|---|---|
| K2 Seitenangabe | überall „S. 20 f“, der Hinweis auf ‚pro forma‘ „S. 20“ |
| K2 Beschäftigung | Konstruktor wieder nach dem Wortlaut; Spannung und Doc-Kommentar sagen, dass die Beschäftigung nicht geprüft wird |
| K3 Materialien | Gegenstelle S. 20 ‚(auch)‘ im Modulkopf genannt; S. 6 lit e als Stütze angeführt |
| K4 Dopplung | gestrichen |
| K4 ‚Ziel war‘ | jetzt ‚Ein Anlass war‘ |
| K4 Suche | Abfrage `HeimAufG §5` (Justiz) genannt |
