# ASVG Paket 23: Einarbeitung des Reviews

Stand 30. Dezember 2026. Alle neun Funde sind bearbeitet, keiner abgelehnt. Inoffiziell, keine Rechtsauskunft.

| Fund | Erledigung |
| --- | --- |
| K3-1 Berufsunfähigkeits- und Knappschaftspensionen | §§ 254, 256, 271, 273, 277, 279 in der Fassung vom 31. Dezember 2013 gelesen. Die Regel gilt nach § 669 Abs 5 auch für § 277 Abs 2, also **vier** Arten (auch die Knappschaftspension, nicht nur die drei des Reviews). Text in Modulkopf, Docstring, Befund und Fristenzeile; keine eigene Eingabe, weil die Rechnung für alle gleich ist. |
| K3-2 vorhandene Rechnung | `UebergangPension658.weitergewaehrung` verwendet jetzt `Knappschaft275.weiterzuerkennung`; diese bekommt statt des Bool die beiden Daten. |
| K2-4 Monatsende | Neuer Baustein `Grundlagen/WegfallFrist` (`rechtzeitigNachWegfall`) für alle drei Module. Sicher rechtzeitig bis zum gleichen Tag drei Monate später, sicher zu spät nach dem spätesten Ende (Monatsletzter bei Ende am Monatsletzten, dann § 33 Abs 2 AVG), dazwischen `offen`. |
| K2-1 `erfasst` | `Option Wertung`: `none`, wenn die Altfallregel nicht einschlägig ist (auch bei Versicherungsfall bis 1955 und bei früher anerkannter Krankheit); nie mehr `nein`. |
| K2-2 „anwendbar“ | Umbenannt in `apg25Abs3Ausgeschlossen` und `mindestgrundlage2013Ausgeschlossen`: nur der sichere Ausschluss durch das Datum. |
| K2-3 Befund zu § 671 | Bedingung (am 1. Jänner 2013 krank oder vorher daran gestorben) steht vorne. |
| K4-1 Frage „Pflege nachholen“ | Stichtag zuerst, Voraussetzungen nach § 18a benannt, Beiträge kostenlos (§ 77 Abs 7 Satz 2: Ausgleichsfonds und Bund), Hinweis zum Stichtag nach früherem Pensionsantrag. Befund ebenso in Anredeform. |
| K4-2 Grund zu § 669 Abs 6 | Stützt das Abgelaufensein auf die Befristung von längstens 24 Monaten (§ 256 Abs 1 aF); RS0130559 nur noch als Fall mit 48 Monaten. |
| K4-3 `Bestandsschutz694` | Doppelter Tag entfernt; Grund zu § 696 Abs 5 nennt das Recht der Versorgungsberechtigten. |

## Weitere Suche nach derselben Fehlerart

Gesehen: `lage694`, `unstaendigBleibt`, `altesMelderecht`, `optionAltrecht`, `rechtslage2010Abs7`, `fassung2010Par607`, `rehageldNeufestsetzung`,
`monatNachholbar` und die Beitragsgrundlage, gegen §§ 669 Abs 3, 677 Abs 2, 689 Abs 4 und 8, 710 Abs 2. Keine weitere Änderung.

## Folgen für die alten Module

* `Witwenpension258.weitergewaehrung`: Endet die Pension am Monatsletzten und liegen die beiden möglichen Fristenden auseinander, ist das
  Ergebnis jetzt `offen` statt `ja` (Beispiel: Ende 28. Februar 2027, Antrag 31. Mai 2027). Bei einem Ende vor dem Monatsletzten gilt jetzt
  der gleiche Tag drei Monate später. Die vorhandenen Sätze, Fragen und die Übersichtszeile bleiben wahr; die Frage zur befristeten
  Witwenpension rät zusätzlich zum früheren Tag.
* `Knappschaft275`: nur die Signatur von `weiterzuerkennung`.
* `UebergangPension658`: Der Antrag am 2. März 2026 bei Ende am 30. November 2025 ist jetzt `offen` (vorher `ja`), weil offen bleibt, ob
  das Ende überhaupt auf einen Werktag rückt.

## Stand und Seite

`stand/` führt die vier historischen Fassungen der §§ 254, 271, 277 und 279 nach. Die vom Review vorgeschlagene Quelle § 256 in der Fassung
2013 steht nicht in der Fristenzeile: Die Seitenprüfung lässt nur geltende Fassungen als Link zu. Die Zeile verlinkt § 669 ASVG.

## Prüfungen

Geänderte Module und alle Importeure mit `--wfail` gebaut; Mutation der geänderten Funktionen: alle gültigen Mutanten getötet; `stellen.py`
gesamt 0 Fehler, `--streng` über die berührten ASVG-Module 0 Fehler, 0 Warnungen; `check_sources.sh`, Übersichtstests, `hinweise.py`,
`zitate.py`, `kernlogik.py`, `zitate_gate.py` und `hash_gate.py` erfolgreich.

## Offen

* Ob neben der Weitergewährung ein Anspruch auf berufliche Rehabilitation (Z 1 der alten Anspruchsparagrafen) entgegensteht, rechnet das
  Modell nicht; im Modulkopf vermerkt.
* Welcher Stichtag für § 669 Abs 3 nach einem abgewiesenen Pensionsantrag zählt.

## Nicht geprüft

Gate, Vollbau, Links; § 357 ASVG (Anwendung von § 33 Abs 2 AVG auf die Antragsfrist); Rechtsprechung zu den neu gelesenen Fassungen; VwGH,
VfGH.
