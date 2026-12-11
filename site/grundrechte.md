# Karte Grundrechte

Diese Seite zeigt, **welche Grundrechte das Projekt wie weit modelliert hat**: das Staatsgrundgesetz, die Europäische
Menschenrechtskonvention mit ihren Zusatzprotokollen, die Grundrechte im B-VG und in Bundesverfassungsgesetzen, die
Minderheitenrechte, den Datenschutz und die Gleichbehandlung. Zu jeder Bestimmung steht, welches Modul sie abbildet,
mit welcher Prüfschablone, welchen Rang das Modul ihr zuschreibt, welche Einfachgesetze daran hängen und in welchen
Fragen, Fällen und Praxisfällen sie vorkommt. **Lücken stehen offen da**: Was nicht modelliert ist, steht als „nicht
modelliert“ oder „nur im Wortlaut“, mit Grund.

Die Seite ist **keine Rechtsauskunft** und keine Bewertung von Grundrechten (siehe
[Haftungsausschluss](index.html#haftungsausschluss)). Sie zeigt Umfang und Stand der Modellierung, nicht, ob ein Modul
das Recht vollständig oder richtig abbildet. „Modelliert“ heißt nur: Das Modul enthält eine Prüfschablone oder
Entscheidungsfunktion, die in der Tabelle benannt ist.

## Zählung und Lücken

<!-- GRUNDRECHTE_ZAEHLUNG -->

## Prüfschablonen

Die Module rechnen Grundrechte nach den Schablonen dieser Tabelle. Jede Zeile der Tabellen unten nennt, welche
Schablone gilt und welche Funktionen sie ausführen.

<!-- GRUNDRECHTE_SCHABLONEN -->

<!-- GRUNDRECHTE_KATALOGE -->

## Wie die Karte gepflegt und geprüft wird

* Die Karte steht in einer Tabelle, [`site/grundrechte.json`](https://github.com/haraldschilly/austrian-law-lean/blob/main/site/grundrechte.json).
  Jede Zeile nennt Katalog, Artikel, Titel, Stand, Module und Prüfschablone, auf Wunsch Rang und Lücken. Die Seite
  entsteht beim Bau aus dieser Tabelle; die Zählung oben wird aus ihr berechnet und nicht von Hand geführt.
* `python3 tools/grundrechte_karte.py --pruefen` prüft die Tabelle gegen die Dateien: Jedes genannte Modul existiert und
  ist in der Bibliothek importiert. Jeder genannte Name einer Schablone ist im Modul deklariert. Jede Textstelle, mit der
  ein Rang, eine Lücke oder ein Grund belegt wird, steht in der genannten Datei. Jedes Modul zitiert eine Norm des
  Eintrags (laut `stand.json`). „Modelliert“ verlangt eine Schablone, „nur im Wortlaut“, „nicht modelliert“ und „ohne
  Geltung“ verlangen einen belegten Grund. Eine Datei in einem Grundrechte-Verzeichnis, die in der Tabelle fehlt, ist ein
  Fehler. Ein Bau mit einem Link auf eine Frage, einen Fall oder einen Praxisfall, den es nicht gibt, bricht ab.
* **Rang**: Nur, was ein Modul oder das RIS selbst sagt, steht in der Spalte „Rang“, jeweils mit der Stelle. Wo das Modul
  keinen Rang belegt, steht „im Modul nicht belegt“. Der Rang des Staatsgrundgesetzes als Verfassungsgesetz ist ein
  Zitat aus Art 149 B-VG im RIS, an dem angegebenen Tag gelesen und nicht automatisch geprüft.
* **Einfachgesetze, Fragen, Fälle, Praxisfälle** leitet das Skript ab: aus den Dateien, die `stand.json` je Norm
  führt, aus den Importen der Module und aus dem Artikelverweis im Text der Fragen, Fälle und Praxisfälle. Es ist eine
  Heuristik: Ein Artikel kann in einem Text vorkommen, ohne dass der Fall ihn rechnet, und ein Fall kann einen Artikel
  rechnen, ohne ihn im Wortlaut zu nennen.
* **Titel** der Artikel stammen aus den Köpfen der Module und sind Kurztitel des Projekts, nicht die amtlichen Überschriften.
* **Nicht untersucht** sind Grundrechte außerhalb dieser Kataloge, etwa weitere Bestimmungen des B-VG (zum Beispiel
  Art 8 und Art 26) und das Informationsfreiheitsgesetz. Das Fehlen auf dieser Seite sagt nicht, dass es dazu nichts im
  Projekt gäbe.
* Die Charta der Grundrechte der Europäischen Union, das Protokoll Nr. 12 zur EMRK und die Datenschutz-Grundverordnung
  stehen nur als Hinweis unter den Katalogen, mit dem, was das Projekt dazu hat oder nicht hat.
