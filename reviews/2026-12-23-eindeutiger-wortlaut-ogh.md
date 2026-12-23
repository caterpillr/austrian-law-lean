# Semantische Gegenprüfung: Eindeutiger Wortlaut bei OGH und VwGH (Issue #399)

Geprüft: `ABGB/AuslegungWortlaut.lean`, `Fragen/AuslegungWortlaut.lean` und die Prosaänderung in `ABGB/Auslegung.lean` gegen die gespeicherten RIS-Seiten (RS0008765, RS0008768, RS0008788, RS0010053, VwGH-Rechtssätze, 4 Ob 72/26f, Trefferlisten). Nichts gebaut, nichts vom RIS geholt.

## Ohne Befund

* Wortlaut der Zitate aus RS0008765 samt T2, RS0008768, RS0008788, RS0010053, den beiden VwGH-Rechtssätzen und 4 Ob 72/26f Rz 22. Im T2 sind nur die inneren Anführungszeichen zu ‚…‘ geändert.
* Zahl der Entscheidungen (13, 6, 17, 21), Stammentscheidungen, T2 bei 5 Ob 118/07z (13. 7. 2007), 5 Ob 6/11k und 9 ObA 27/24x, T4 bei 7 Ob 204/24m (29. 1. 2025), ECLI der VwGH-Rechtssätze und von 4 Ob 72/26f.
* ‚Das‘ im T2 bezieht sich auf T1 (5 Ob 118/07z übernimmt „nur T1“ und setzt den Beisatz dazu). `keineGrenze` liest das richtig.
* RS0008768 ist nur als hinreichende Bedingung geführt. Fehlende Voraussetzungen ergeben nie `.nein`, und `vwghKeinRaum` macht aus Schweigen kein `.nein`.

## Befunde

1. **Klasse 2** – `ABGB/AuslegungWortlaut.lean`, `## Spannungen`, `## Befunde`, Kopf; `ABGB/Auslegung.lean`, Docstring `zulaessige` („Beim OGH gilt das so nicht“): Die OGH-Linie ist einseitig dargestellt. Die eigene Trefferliste (Norm ABGB § 6) enthält RS0031382: „Eine Gesetzesbestimmung erfordert ihre Auslegung nur dann, wenn sie mehrdeutig, mißverständlich oder unvollständig ist. Dabei begründet der äußerste mögliche Wortsinn die Grenze jeglicher Auslegung.“ Dort steht auch RS0008800 (Materialien erst, „wenn die Ausdrucksweise des Gesetzes selbst zweifelhaft ist“), das `ABGB/Auslegung.lean` schon als `rs0008800` führt. Beide stehen auf der Seite des VwGH. Ändern: RS0031382 (Dokument lesen) und RS0008800 aufnehmen, die Spannung auch innerhalb des OGH benennen, den Satz in `zulaessige` abschwächen.
2. **Klasse 2** – `## Befunde` 1: „Der einzige gelesene Ausschlusssatz, RS0008768“. Das Modul selbst führt weitere Ausschlüsse an: 4 Ob 72/26f (OGH, keine teleologische Reduktion), RS0008768 T4 (keine Analogie), RS0008788 (Grenze des Wortsinns) und den VwGH; dazu kommt RS0031382. Richtig wäre höchstens: der einzige modellierte Rechtssatz, der eine ‚korrigierende‘, objektiv-teleologische Auslegung ausdrücklich ausschließt.
3. **Klasse 2** – `## Spannungen`: „Der VwGH spricht von Verwaltungsgesetzen“. Der zitierte Rechtssatz RO2018080001.J03 sagt das nicht (nur „die objektive Auslegung nach dem Wortlaut (Wortsinn)“), und L01 spricht von „Auslegung von Gesetzen“. Ändern: „Der Rechtssatz erging in einer Verwaltungssache“.
4. **Klasse 3** – `korrekturAusgeschlossen`, `ogh_und_vwgh_in_spannung`, `frage_sinnlose_bestimmung`: RS0010053 sagt nichts über einen klaren oder eindeutigen Wortlaut und nichts über ‚objektiv-teleologische Korrektur‘. Er verbietet nur, bei der wörtlichen Auslegung stehenzubleiben. `.nein` und „Bleibt ein Zivilgericht trotzdem beim klaren Wortlaut stehen? Nein“ sind eine Übertragung, die nirgends als **Lesart** bezeichnet ist. T1 (zwei vom Wortlaut gedeckte Varianten) und RS0008788 lassen auch eine engere Lesart zu. Ändern: Lesart im Docstring und in der Frage nennen.
5. **Klasse 3** – `## Befunde` 3: „Im Fall von RS0010053 lässt der OGH das Stehenbleiben beim Wortlaut nicht zu“. Der Satz `ogh_und_vwgh_in_spannung` verlangt zusätzlich nicht übereinstimmende Materialien. Treffen beide Rechtssätze zu oder sind die Voraussetzungen von RS0008768 offen, liefert das Modell `.offen`. Zudem hängt das dritte Konjunkt (`zulaessige true streitBeispiel`) nicht von `l` ab, und das erste entfaltet nur `vwghKeinRaum`. Ändern: Bedingung in den Befund aufnehmen.
6. **Klasse 3** – `## Spannungen`, Titel und Gegenüberstellung: Der Satz aus RS0008765 begründet sich mit der Analogie (‚juristische Argumentation‘), der VwGH spricht von Methoden der Interpretation. Unmittelbarer stünde gegen den VwGH RS0008788, erster Satz: „Die Gesetzesauslegung darf nicht bei der Wortinterpretation stehen bleiben.“ Er fehlt im Zitat und im `leitsatz` von `rs0008788`; der Rechtssatz steht unter `## Rechtsprechung`, spielt aber in Modell und Spannung keine Rolle.
7. **Klasse 3** – `## Befunde` 2 und `frage_grenze_der_argumentation`: „kann … die Argumentation begrenzen“ und die Frage „Grenze jeder juristischen Argumentation, auch der Analogie?“ lesen `keineGrenze = .nein` als Grenze auch für die Analogie. `## Was modelliert ist` sagt dagegen, ‚gilt nicht‘ sei „nicht als Verbot der Analogie“ zu verstehen. Ändern: „auch der Analogie“ streichen, Befund als „der Satz aus RS0008765 gilt oder gilt nicht“ fassen.
8. **Klasse 4** – `## Rechtsprechung`, VwGH J03: „dann »besteht …«“ steht nach dem Punkt zu RS0008788; ‚dann‘ hat keinen Bezug, die Bedingung (klares und eindeutiges Ergebnis des Wortsinns) fehlt.
9. **Klasse 4** – VwGH L01: „(2 Entscheidungen)“ ist laut `vwghWortlautgrenze` eine Untergrenze; so kennzeichnen.
10. **Klasse 4** – `## Spannungen`, Feld **Rechtsprechung**: Die drei Zeilen (VwGH, OGH, Einordnung) brauchen Leerzeilen, sonst werden sie ein Absatz; beim OGH fehlen Datum oder Geschäftszahl.
11. **Klasse 4** – Kopf: Genannt sind nur die Suchen mit 0 Treffern und die Wortsuche ohne Norm. Die weiteren gespeicherten Suchen (Norm ABGB § 6 ohne Worte, erste 100 von 202; „eindeutigen Wortlaut kein Raum“; „Wortlaut eindeutig keine teleologische Reduktion“) und was davon gelesen ist, fehlen.
12. **Klasse 4** – `ABGB/Auslegung.lean`, Befund: „Der OGH sagt nur …“ und unmittelbar danach „Der OGH sagt außerdem …“; ‚nur‘ streichen.
13. **Klasse 4** – `vwghKeinRaum` und `frage_vwgh` bilden fast nur die Identität ab (‚grundsätzlich‘ geht im `.ja` verloren); als ausgewiesene Entfaltung kennzeichnen.
14. **Klasse 4** – Erzeugte Dateien: `AustrianLawLean.lean` importiert das neue Modul nicht, `site/module.md` hat keine Zeile. `python3 tools/module_erzeugen.py` fehlt; `--pruefen` im Gate würde scheitern.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: OGH-Seite einseitig (RS0031382, RS0008800) | RS0031382 und RS0008800 im Modulkopf und in den Spannungen genannt (Wortlaut aus der gespeicherten Trefferliste, als solcher gekennzeichnet); Befunde, Spannungstitel und die Prosa in `ABGB.Auslegung` sagen jetzt, dass die Rechtssätze nicht einheitlich sind. |
| Klasse 2: ‚einzige gelesene Ausschlusssatz‘ | Befund neu gefasst: nur die drei Voraussetzungen von RS0008768; allgemeinere Sätze bildet die Funktion nicht ab. |
| Klasse 2: VwGH ‚spricht von Verwaltungsgesetzen‘ | Ersetzt durch: der Satz erging zum ASVG. |
| Klasse 3: RS0010053 ohne Aussage zum klaren Wortlaut | Als Lesart im Docstring von `korrekturAusgeschlossen` und im Befund gekennzeichnet; `ogh_und_vwgh_in_spannung` zeigt den Unterschied. |
| Klasse 3: fehlende Hypothese im Befund, konstantes drittes Konjunkt | Befund nennt die Hypothesen; Konjunkt gestrichen. |
| Klasse 3: Analogiesatz gegen Methodensatz; RS0008788 Satz 1 fehlte | RS0008788 Satz 1 in die Spannung aufgenommen; RS0008765 als Satz zur Analogie benannt. |
| Klasse 3: ‚Grenze auch der Analogie‘ (Frage 4, Befund 2) | Frage und Befund sprechen nur vom Satz selbst, nicht von der Zulässigkeit einer Analogie. |
| Klasse 4: Formulierungen, Untergrenze der Entscheidungszahl, Leerzeilen, Zitatstellen, `vwghKeinRaum` | Behoben bzw. als ausgewiesen gekennzeichnet. |
| Gate: Import und Modultabelle | Im Integrationscommit erzeugt. |

## Zweite Gegenprüfung (nach der ersten Erledigung)

Ein zweiter Leser prüfte die berichtigte Fassung gegen die gespeicherten RIS-Seiten. Kein Fund der Klasse 1.

| Fund | Erledigung |
|---|---|
| Klasse 2: Antwort zur Frage, ob der klare Wortlaut genügt, übersah RS0031382 und RS0008788 | Antwort gilt jetzt ausdrücklich nur im Modell und nennt die verschiedenen Richtungen. |
| Klasse 3: RS0031382 auf ‚Mehrdeutigkeit‘ verkürzt | Alle drei Merkmale genannt. |
| Klasse 3: Befund zeigte nur eine Richtung | RS0008788 und RS0008765 ergänzt. |
| Klasse 3: Frage zu RS0010053 ohne Hinweis auf die Lesart | Als Lesart gekennzeichnet. |
| Klasse 4: vierte Bedingung, zweiter Satz von RS0031382, erster Satz im Leitsatz von RS0008788, ‚nur‘, Wiedergabe 4 Ob 72/26f | Behoben. |
