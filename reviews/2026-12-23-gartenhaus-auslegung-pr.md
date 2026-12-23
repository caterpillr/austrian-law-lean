# Review: Gartenhaus (Stmk, Bgld) und eindeutiger Wortlaut (§ 6 ABGB)

**Hinweis:** Der Teil zum eindeutigen Wortlaut (`ABGB/…`, B1 bis B6) ist nicht in diesem Beitrag, sondern in einem eigenen; hier
gelten die Funde zum Gartenhaus.
Zu diesem Beitrag gehören A1 und in Klasse 4 die Punkte zu `verfahren_stimmt_mit_beurteilung_nein` und `StmkBauG`.

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md` gegen die gespeicherten Gesetzestexte, Rechtssätze und
Trefferlisten; keine neuen Abfragen, nichts gebaut. Die Antworten auf die Grenzfälle wurden vor dem Lesen der Definitionen
aus dem Text gebildet. Die Grenzen 40 m², 40,01 m², First 5,00 m und 5,01 m, die Lücke bei verletzten Abständen und die
Burgenländer Regel (§ 16 Abs 1, § 17 Abs 1) stimmen mit dem Text überein.

## Klasse 1 (falsches Ergebnis)
**A1. `StmkBauG.verfahren`: vereinfachtes Verfahren ohne die Zustimmung der Nachbarn.** Für Nebengebäude und Schutzdächer
(§ 20 Z 2 lit c, d) verlangt § 33 Abs 2 Z 1 die Zustimmung der angrenzenden Eigentümer; fehlt sie, ist nach § 33 Abs 5 das
ordentliche Verfahren einzuleiten. Das Modell antwortet für ein Häuschen im Grünland und für einen Carport über 40 m²
(dieser Fall bestand schon vorher) ohne Bedingung `bewilligungVereinfacht`. Weder `Lage` noch `## Nicht modelliert` nennen
die Zustimmung. Das Prüfblatt führt § 33 als „keine Wirkung auf die Wahl des Verfahrens“; das trifft nicht zu.
Mindestens als Annahme („Zustimmungen liegen vor“) in Kopf, Befund und Docstring ausweisen, besser als Eingabe führen.

## Klasse 2 (irreführend)
**B1. RS0031382 nur zur Hälfte wiedergegeben (`ABGB/AuslegungWortlaut.lean`, `## Rechtsprechung`, `## Spannungen`).** Der
Rechtssatz hat einen zweiten Satz: „Dabei begründet der äußerste mögliche Wortsinn die Grenze jeglicher Auslegung.“ Er
fehlt ohne Auslassungszeichen. Das ist dieselbe Grenze wie in RS0008788. Die Gegenüberstellung (RS0031382 nahe beim VwGH,
RS0008788 in Spannung; in `ABGB/Auslegung.lean`, `zulaessige`: „RS0031382 gegen RS0008788“) muss das offenlegen.

**B2. RS0031382 verkürzt.** `site/befunde.md` („nur bei Mehrdeutigkeit“) und der Befund in `ABGB/Auslegung.lean` („nur bei
mehrdeutigen Bestimmungen“) lassen „mißverständlich oder unvollständig“ weg und behaupten damit eine engere Regel.

**B3. `Fragen/AuslegungWortlaut.lean`, `frage_wortlaut_allein`.** „Dass der klare Wortlaut allein genügt, sagt keiner von
ihnen“ widerspricht dem gelesenen RS0031382 (Auslegung nur bei Mehrdeutigkeit, Missverständlichkeit oder Unvollständigkeit).
Die Antwort kann „Offen“ bleiben, muss aber sagen: Die Rechtssätze gehen auseinander, modelliert sind nur RS0008768 und
RS0010053. Der Satz „…, dass er nicht genügt, ebenso wenig“ ist zudem unverständlich.

**B4. „erst ausgeschlossen, wenn“ (`site/befunde.md`; `## Befunde` des Moduls).** RS0008768 nennt eine hinreichende Lage für
den Ausschluss, keine notwendige. Das Modell macht daraus richtig nie `.nein`; die Prosa sagt das Gegenteil des Schweigens.
Vorschlag: „RS0008768 schließt sie aus, wenn …; zu anderen Fällen sagt er nichts“.

## Klasse 3 (ungenau)
**B5. RS0008765, Beisatz T2.** Spätere Entscheidungen der Kette (10 ObS 82/23s, 10 ObS 81/25x, 10 ObS 120/25g,
10 ObS 56/26x) übernehmen T1 („Beisatz wie T1“ bzw. „nur T1“) ohne die Einschränkung. `keineGrenze` führt T2 als feste
Bedingung; das gehört als Lesart mit diesem Hinweis in Kopf oder Docstring.

**B6. `frage_sinnlose_bestimmung`.** RS0010053 spricht nicht von einem klaren Wortlaut. Docstring und Modulkopf nennen die
Übertragung eine Lesart, die Antwort „Nein, nach OGH RS0010053 …“ nicht.

## Klasse 4 (Prosa)
* `AuslegungWortlaut`: RS0031382 ist laut Dokumentnummer der Trefferliste 10 ObS 262/94 („Entscheidungszahl nicht erhoben“
  ist unnötig). In derselben Liste steht RS0008806 (Absicht erst bei zweifelhafter Ausdrucksweise), nicht erwähnt.
* `ABGB/Auslegung.lean`: T2 ist eine Ausnahme, keine „Gegenausnahme“.
* Entfaltungen als Befund: `verfahren_stimmt_mit_beurteilung_nein` vergleicht nur zwei Definitionen und zeigt nicht, dass die
  Liste die Beurteilung „voraussetzt“; der VwGH-Teil von `ogh_und_vwgh_in_spannung` folgt unmittelbar aus `vwghKeinRaum`.
* `StmkBauG`, `## Befunde`: „bis 40 m² und 5,0 m nur meldepflichtig“ braucht auch Geschoßhöhe bis 3,0 m und die
  Gesamtfläche aller Nebengebäude (beides steht nur unter „Nicht modelliert“).

## Ohne Fund

* Zitate: Die Wortlaut-, Rechtssatz- und Entscheidungszitate der drei Module stehen so in den gespeicherten Texten (§ 6 ABGB
  in der zwischengespeicherten Gesamtfassung). Die ECLI-Zuordnung J03 bzw. L01 stimmt.
* Zahl der Entscheidungen: RS0008765 13, RS0008788 21, RS0010053 17. Die Trefferliste zu § 16 Bgld. BauG zeigt 20 Dokumente
  aus acht Entscheidungen, wie im Modul angegeben.
* Prüfblatt: § 18 Bgld. BauG (Verhandlung) und die Übergangsbestimmungen (anhängige Verfahren) ändern das Ergebnis nicht;
  § 33 siehe A1.
* Die übrigen Fragen beginnen mit Ja, Nein oder Offen und decken sich mit ihren Sätzen.

## Erledigung

| Fund | Erledigung |
|---|---|
| A1 (Klasse 1, § 33 Abs 2 Z 1, Abs 5) | Als Annahme in Kopf (eigener Abschnitt), Befund, Docstring von `gartenhaus_randfaelle` und in der Frage zum Carport ausgewiesen; keine neue Eingabe, die Verfahrensfunktion fragt die Zustimmungen nicht ab. |
| B1, B2 (RS0031382) | Beide Sätze zitiert; Verhältnis zu RS0008788 in den Spannungen, in `zulaessige` und in den Befunden ergänzt. |
| B3 (`frage_wortlaut_allein`) | Antwort neu gefasst, RS0031382 als nicht abgebildet genannt. |
| B4 (notwendig statt hinreichend) | Befunde in Modul und Befundliste nennen die Einschränkung auf das Modell bzw. „schließt aus, wenn“. |
| B5 (T1 ohne T2) | Unter „Rechtsprechung“ genannt. |
| B6 (Lesart in der Frage) | Ergänzt. |
| Klasse 4 | 10 ObS 262/94 ergänzt, „Ausnahme“ statt „Gegenausnahme“, VwGH-Teil als ausgewiesen gekennzeichnet, Befund zu Geschoßhöhe und Gesamtfläche ergänzt. RS0008806 nicht aufgenommen (gleiche Richtung wie RS0031382, Vollständigkeit wird nicht behauptet). `verfahren_stimmt_mit_beurteilung_nein` bleibt: Es verbindet zwei Funktionen und ist keine bloße Entfaltung. |
