# Review: Gesundheitsfonds Steiermark und Oberösterreich, Beschlüsse, 2026-12-30

Nur gelesen (kein RIS, kein lake): `StGFG2017/Beschlussfassung.lean`, `OoGFG2013/Beschlussfassung.lean`,
`Grundlagen/Gremienbeschluss.lean`, `Fragen/Gesundheitsfonds.lean`, gespeicherte RIS-Texte (geltend, frühere Fassungen,
LGBl-Seiten) und Trefferlisten J7 bis J11. Die sechs Fragen wurden zuerst aus dem Gesetz beantwortet. Mehrheiten, Quoren,
Gewicht der Landesstimmen, Vierwochenfrist, Kundmachungs- und Rückwirkungsdaten und die genannten Trefferzahlen stimmen;
eine Entscheidung wird nicht zitiert.

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2 (wesentlich)

1. OÖ `wirksamPlattform`, Vergabe nach früherem Veto ohne neues Veto: `.vergabeAnteil, _ => nachBund.und .offen` gilt auch
   bei `landVeto = false`, `vorveto = .fruehereSitzung`. In beiden Lesarten (Sätze 3 und 4 der Z 5 gelten auch für die
   Vergabe oder nicht) bleibt ein in der späteren Sitzung nicht beeinspruchter Beschluss bestehen: richtig ist `nachBund`
   (im Beispiel `.ja`), nicht `.offen`. Das Beispiel „bei der Vergabe nach einem früheren Veto offen“ hält den Fehler fest.
   Offen bleibt nur `landVeto = true` bzw. `.dieseSitzung`.
2. OÖ, „Geltungsbeginn“: „§ 12 Abs 1 und 2 ebenso“ (in allen Fassungen gleich) ist falsch. In der Fassung zum 1. 1. 2013
   nennt § 12 Abs 2 Z 3 den „Bundes-Zielsteuerungsvertrag“, ab der Fassung 2017 den „Zielsteuerungsvertrag“. Das Ergebnis
   ändert sich nicht (Verstoß ist Eingabe), die Aussage ist zu berichtigen.
3. Steiermark, Befund 1 und Frage 1: „Ausgenommen ist die Vergabe der Mittel“ bzw. nur diese Ausnahme in der Antwort ist
   unvollständig. Gegen die Sozialversicherung geht auch nichts bei Einschränkungen des Leistungsangebots (§ 15 Abs 4 Z 3,
   im Modell selbst `.einvernehmen`). Die Antwort „Ja“ sollte Z 1 Satz 2 und Z 3 nennen; das Vetorecht des Bundes (Z 5)
   bleibt ebenfalls unerwähnt („ist der Beschluss gefasst“, nicht „wirksam“).

## Klasse 3 (klein)

4. `schriftlichesVeto` rechnet die Wochenfrist von Hand (`sitzung.plusTage 7`, eigener Vergleich), entgegen AGENTS.md
   („Fristen nie von Hand rechnen“, `Grundlagen/Fristende`). Das Ergebnis ist vertretbar, weil danach nur `offen` kommt.
5. Steiermark `beschlussfaehigkeit`: unmögliche Eingaben gehen durch. `anwesend = 21, land = 5, sv = 5` liefert `.ja`,
   obwohl außer Land und Sozialversicherung höchstens 9 Stimmberechtigte (Bund 1, übrige 8, abzüglich nicht entsandter)
   da sein können. `quorum_ab_zwoelf` deckt diese Fälle mit ab.
6. Steiermark `lzkBeschluss`: die Enthaltungsprüfung `landJa + landNein < landAnwesend` erkennt eine Enthaltung nicht, wenn
   übertragene Stimmen sie auffüllen (4 anwesend, 2 übertragen, 4 abgegeben: `.ja`). Als Annahme nennen oder die
   übertragenen Stimmen als Eingabe führen.
7. OÖ: warum erst ab 1. 1. 2014 gerechnet wird, obwohl § 21 Abs 1 den 1. 1. 2013 nennt, steht nirgends begründet.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Offen bleibt bei der Vergabe nur ein neuerliches Veto oder dieselbe Sitzung; Beispiel angepasst. |
| 2 | Kopf nennt den Unterschied in § 12 Abs 2 Z 3. |
| 3 | Befund und Frage nennen Z 1, 3, 4 und das Vetorecht des Bundes. |
| 4 | Nicht geändert: Nach der Woche steht ohnehin nur `offen`. |
| 5 | `beschlussfaehigkeit` gibt für mehr Anwesende als mögliche Sitze `offen`; die Sätze tragen die Grenze als Annahme. |
| 6 | Als Annahme genannt. |
| 7 | Begründung im Kopf ergänzt. |

Aus der Prüfung der Lean-Aussagen (eigener Prüfer): `landveto_nur_fonds` heißt jetzt `landveto_nicht_gesundheitspolitisch`,
Docstrings nennen die nicht geprüfte Beschlussfähigkeit, Fragen und Kopf berichtigt; in den Bauprodukte-Modulen sind
Definitionsentfaltungen gekennzeichnet. Nachrechnung ohne Kenntnis des Modells: alle 13 Antworten der drei Gesetzesgruppen
stimmen überein; bei elf Vertretenen liest sie den Wortlaut eher als „nein“, das Modell lässt es offen. Danach
Endprüfung durch einen weiteren KI-Agenten gegen den Gesetzestext: § 13 Abs 1 Satz 1 StGFG (zweimal jährlich) war als
abgedeckt markiert, aber nicht modelliert (jetzt `genugEinberufen`); die Lesart zum ersten Veto bei der Vergabe steht beim
Satz mit Gegenlesart; die Frage zum zweiten Veto nennt die offene Vergabe; die Frage zur Mindeststrafe in Wien verweist auf
§ 20 VStG.
