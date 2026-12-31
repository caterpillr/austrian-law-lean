# Review: Landessymbole Kärnten, Oberösterreich, Vorarlberg

K = `KrntLSG/Landessymbole.lean`, O = `OoeLSG/Landessymbole.lean`, V = `VlbgLSG/Landessymbole.lean`, F = `Fragen/EhrungenSymbole.lean`.
Gelesen: die drei Gesetze in der Gesamtfassung vom 30. 12. 2026, danach die vier Dateien. Die Zahlen (2180, 2.200, 2.000 Euro) und die
Inkrafttretensdaten (1. 5. 2003, 1. 5. 2025, 1. 11. 1997, 13. 3. 1996, 1. 1. 2014) stimmen mit dem RIS überein.

## Klasse 1 (falsche Aussage oder falsches Ergebnis)

1.1 F `frage_vlbg_geschaeftsschild`, §§ 2, 4, 9 LS-G. Antwort „Das ist offen“, obwohl der Sachverhalt das Geschäftsschild „als wäre er
staatlich beauftragt“ nennt. Ist der Gebrauch Führung (§ 2 Abs 1 nennt Schilder; es genügt, dass der Eindruck „erweckt werden kann“),
ist er ohne Grundlage verboten. Ist er keine Führung, ist er Verwendung, die geeignet ist, die Betrauung mit öffentlichen Aufgaben
vorzutäuschen, und nach § 9 Abs 1 lit a unzulässig. Richtig: Nein. Beheben: Antwort und Docstring ändern, Satz
`fuehrungVerboten ja .keine = ja ∧ verwendungUnzulaessig false ja offen = ja`.

1.2 V `Widerrufslage.voraussetzungenNieGegeben`, § 5 Abs 5 lit b. Docstring: „es steht fest oder ist zu erwarten, dass die
Voraussetzungen nie gegeben waren“. Das Gesetz verlangt: „nachträglich bekannt wird, dass die Voraussetzungen für die Verleihung nicht
gegeben waren“. Eine bloße Erwartung genügt nicht. Beheben: Docstring auf diesen Wortlaut setzen.

## Klasse 2 (Grenze, Aufzählung, Wertung)

2.1 O `Befugnis.organ`, § 7 Abs 1 LSG OÖ. Der Docstring lässt die „durch Landesgesetz eingerichtete Personalvertretung der Bediensteten
des Landes“ und die „Institute“ weg und macht aus den „durch Landesgesetz eingerichteten Körperschaften öffentlichen Rechts“
„Körperschaften des Landes“. Wer danach eingibt, stuft die Personalvertretung als `.keine` ein und erhält „verboten“. Beheben:
die Aufzählung vollständig nach dem Wortlaut.

## Klasse 3 (Formulierung)

3.1 V `widerrufPflicht` und Lesart „Ein Tatsachenausdruck schlägt die Wertungen“: „Eine festgestellte Tatsache (lit b, d) ergibt `ja`“,
„(lit a, c)“ als Wertungen. Im Code ist nur lit d (`abweichend`) Tatsache; lit b ist eine Wertung im Kleene-Oder mit a und c.
3.2 K `erlischt` und `widerrufPflicht`: § 8 Abs 2 und 3 gelten für das „nach § 6“ verliehene Recht, nicht für die Befugnisse nach § 5
Abs 1 lit a, b und dem ersten Fall der lit c. Die Docstrings sagen „Das Recht“ und „Die Berechtigungen“ ohne diese Einschränkung.
3.3 `geldstrafeZulaessig`: Die Vorbehalte fehlen. V § 11 Abs 1 „soweit die Tat nicht nach anderen Verwaltungsvorschriften zu ahnden
ist“; K § 14 Abs 1 „sofern die Tat nicht“ gerichtlich strafbar ist; O § 13 Abs 1 Z 2 „soweit es sich nicht um Angelegenheiten handelt,
die … Bundessache sind“. Je ein Satz unter „Nicht modelliert“.
3.4 F `frage_ooe_aufloesung`: „Eine bloße Auflösung mit Abwicklung ist davon nicht gedeckt“ steht als Gesetzesinhalt, ist aber die unter
„Annahmen“ in O genannte Lesart. „Nach der Lesart des Modells“ ergänzen.

## Klasse 4 (kleinere Unschärfen)

4.1 Übergang alter Berechtigungen fehlt unter „Nicht modelliert“: K § 16 Abs 3 (Bewilligungen nach dem Wappengesetz von 1985 gelten
als Berechtigungen nach diesem Gesetz), O § 14 Abs 2 (im Kopf als „Außerkrafttreten“ bezeichnet). Beide fallen unter `.verliehen`.
4.2 V Kopf, „Modelliert“: § 9 Abs 2 (Siegel) ist in `verwendungUnzulaessig` gerechnet, aber nur § 9 Abs 1 genannt.

Nicht geprüft: Anlagen, frühere Fassungen, Materialien, Rechtsprechung, Build und Gate.

## Erledigung

* 1.1 und 1.2 behoben (Antwort ‚Nein‘ zum Geschäftsschild; Docstring mit dem Wortlaut von § 5 Abs 5 lit b).
* 2.1 behoben (Aufzählung nach § 7 Abs 1).
* 3.3, 3.4, 4.1, 4.2 behoben (Vorbehalte, Lesart zur Auflösung, alte Berechtigungen, § 9 Abs 2). 3.1 und 3.2 offen: Wortwahl in Docstrings.
