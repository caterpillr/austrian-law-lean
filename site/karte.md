# Karte: wie weit ist das Projekt?

Das Bild zeigt **alle geltenden Rechtsvorschriften des RIS** als Kästen: eine Fläche je Gesetz, die Größe ist die Zahl
der geltenden Dokumente des Gesetzes im [RIS](https://www.ris.bka.gv.at) (meist Paragraphen, Artikel und Anlagen). Oben
steht der Bund, daneben die neun Länder. **Grün sind die Gesetze, aus denen das Projekt Bestimmungen formalisiert hat**;
je dunkler, desto größer der Anteil der Dokumente im Modell. Auf einen Kasten zeigen genügt für den Titel, ein Klick auf
ein Land oder den Bund zoomt hinein, ein Klick auf ein Gesetz zeigt Einzelheiten samt Link ins RIS.

Die Karte zeigt **Umfang, nicht Qualität**. Ein Paragraph im Modell ist ein Versuch mit Beweisen im Modell und kein
geprüftes Recht (siehe [Haftungsausschluss](index.html#haftungsausschluss)). Das Projekt wählt aus jedem Gesetz die
Bestimmungen, die Alltagsfragen rechnen (Breite vor Tiefe), und deckt darum von sehr vielen Gesetzen nur einen kleinen
Teil ab. Der Anteil an der Gesamtfläche ist deshalb klein, und das ist so gewollt.

<!-- UMFANG_KARTE -->

## Wie gezählt wird

* Gezählt wird mit `tools/ris_umfang.py` über die OGD-Schnittstelle des RIS: alle konsolidierten Dokumente der Fassung
  vom Stichtag, je Gesetzesnummer zusammengefasst, getrennt für das Bundesrecht und das Landesrecht der neun Länder. Das
  sind rund 270 000 Dokumente; die Zählung braucht rund 2700 Abfragen und wird nur gelegentlich erneuert.
* Als „im Modell“ zählt ein Dokument, das [`stand.json`](stand.json) als zitierte Bestimmung führt (Dokumentnummer im RIS).
  Vorschriften, die im RIS nicht mehr gelten (aufgehoben), sind nicht in der Karte.
* Ein Gesetz hat meist mehr Dokumente als Paragraphen, weil Artikel, Anlagen und Überschriften mitzählen; Verordnungen
  stehen als eigene Gesetze neben den Gesetzen. Die Zahl sagt also, wie groß ein Gesetz im RIS ist, nicht, wie schwer es
  zu formalisieren ist.
* Das statische Bild für das README: ![Karte](umfang.svg)
