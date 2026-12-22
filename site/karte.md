# Karte: wie weit ist das Projekt?

Das Bild zeigt **alle geltenden Rechtsvorschriften des RIS** als Kästen: eine Fläche je Gesetz, die Größe ist die Zahl
der geltenden Bestimmungen des Gesetzes im [RIS](https://www.ris.bka.gv.at). Eine **Bestimmung** ist ein Dokument des RIS (meist ein Paragraph, ein Artikel oder eine Anlage). Oben
steht der Bund, daneben die neun Länder. **Grün sind die Gesetze, aus denen das Projekt Bestimmungen formalisiert hat**;
je dunkler, desto größer der Anteil der Bestimmungen im Modell. Auf einen Kasten zeigen genügt für den Titel, ein Klick auf
ein Land oder den Bund zoomt hinein, ein Klick auf ein Gesetz zeigt Einzelheiten samt Link ins RIS. Ein **gestrichelter Rand** heißt
„als Gruppe erfasst“: Die Vorschrift (meist eine kleine Verordnung) ist Instanz einer
[formal erfassten Gruppe](gesetze/gruppen.html), etwa einer der Notarstellen-, Kaufkraft- oder Münzverordnungen; sie hat denselben
Farbton. Gezählt werden die Bestimmungen, die die Instanz nennt, nicht jede Bestimmung der Verordnung (bei den Scheidemünzen etwa nur der
Kopf der Verordnung, nicht die Anlagen).

Die Karte zeigt **Umfang, nicht Qualität**. Ein Paragraph im Modell ist ein Versuch mit Beweisen im Modell und kein
geprüftes Recht (siehe [Haftungsausschluss](index.html#haftungsausschluss)). Das Projekt wählt aus jedem Gesetz die
Bestimmungen, die Alltagsfragen rechnen (Breite vor Tiefe), und deckt darum von sehr vielen Gesetzen nur einen kleinen
Teil ab. Der Anteil an der Gesamtfläche ist deshalb klein, das ist gewollt.

<!-- UMFANG_KARTE -->

## Kataloge und Vordrucke

Manche Bestimmungen zählen nur auf, was jemand lernen oder können soll, zum Beispiel Lehrstoff in Lehrplänen. Solche
**Kataloge** werden nicht Satz für Satz formalisiert, ebenso wenig **Vordrucke** und Muster. Deshalb gibt es zwei Anteile:
den am **Regelungsgehalt** (das Ziel des Projekts: Voraussetzungen, Folgen, Fristen, Beträge, Zuständigkeiten, Verfahren)
und den an **allen Bestimmungen**. Im Zweifel zählt eine Bestimmung zum Regelungsgehalt.

<!-- KATALOGE -->

## Wie gezählt wird

* Gezählt wird mit `tools/ris_umfang.py` über die OGD-Schnittstelle des RIS: alle konsolidierten Bestimmungen der Fassung
  vom Stichtag, je Gesetzesnummer zusammengefasst, getrennt für das Bundesrecht und das Landesrecht der neun Länder. Das
  sind rund 270 000 Bestimmungen; die Zählung braucht rund 2700 Abfragen und wird nur gelegentlich erneuert.
* Als „im Modell“ zählt eine Bestimmung, die [`stand.json`](stand.json) als zitierte Bestimmung führt (Dokumentnummer im RIS),
  und eine Bestimmung, deren Nummer die Instanz einer **formal erfassten Gruppe** kleiner Vorschriften nennt (Schema und je
  Vorschrift eine Instanz in Lean, `AustrianLawLean/Gruppen/`; gelesen mit `tools/gruppen_erfasst.py`). Von einer solchen Vorschrift
  zählen also nur die Bestimmungen, die ihre Instanz nennt, nicht jede Bestimmung der Verordnung. Eine Bestimmung zählt höchstens einmal, auch wenn beide sie nennen. Eine Gruppe, die nur der Navigation
  dient, zählt nicht. Vorschriften, die im RIS nicht mehr gelten (aufgehoben), sind nicht in der Karte.
* Zum **Regelungsgehalt** zählen alle Bestimmungen außer den oben abgezogenen: Kataloge, Vordrucke, Staatsverträge und
  Kundmachungen über ihren Geltungsbereich (Ausnahmen oben). Das Fristenberechnungs-Übereinkommen, das ADR samt
  Sondervereinbarungen und die Pariser Verbandsübereinkunft zählen noch nicht; sie sind ein eigenes späteres Vorhaben.
  Kataloge sind nur im Bundesrecht geprüft, das Landesrecht noch nicht.
* Ein Gesetz hat meist mehr Bestimmungen als Paragraphen, weil Artikel, Anlagen und Überschriften mitzählen; Verordnungen
  stehen als eigene Gesetze neben den Gesetzen. Die Zahl sagt also, wie groß ein Gesetz im RIS ist, nicht, wie schwer es
  zu formalisieren ist.
* Das statische Bild für das README: ![Karte](umfang.svg)
