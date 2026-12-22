# Gesetze

*Inoffiziell, keine Rechtsauskunft (siehe [Haftungsausschluss](index.html#haftungsausschluss)).*

Diese Seite zeigt, **welche Paragraphen eines Gesetzes das Projekt erfasst hat**, und zwar Paragraph für Paragraph. Der Weg dorthin
führt von den **Sachgebieten** unten (Zahlen und Anteil im Modell) auf die Seite eines Sachgebiets mit der Tabelle seiner Gesetze. In jeder
dieser Tabellen führt ein Klick auf das Kürzel zur Seite des Gesetzes mit der Gliederung und den Anteilen und von dort zu den Tabellen aller
Paragraphen mit Überschrift, Status und Lean-Modul; der Titel führt zum Gesetz im RIS. Eine eigene Seite haben die Gesetze der Tabellen, Bundes- wie Landesrecht; ein neu hinzugekommenes Landesgesetz steht
ohne Link da, bis seine Gliederung geholt ist (bei einem
Gesetz mit höchstens 60 Bestimmungen steht die Tabelle aller Bestimmungen gleich dort). [Was die Zahlen heißen](#wie-gezahlt-wird),
steht darunter.

Sehr viele kleine Vorschriften derselben Art (etwa rund 240 Verordnungen, die je eine Notarstelle errichten) stehen gesammelt auf
eigenen Seiten: [Gruppen kleiner Gesetze und Verordnungen](gesetze/gruppen.html), je Gruppe eine Tabelle, bei räumlichem Bezug mit
Österreich-Karte ([Notarstellen](gesetze/gruppen/notare.html), [Gemeindewappen in Niederösterreich](gesetze/gruppen/gemeindewappen-noe.html)).

## Sachgebiete

<!-- GESETZE_TABELLE -->

## Wie gezählt wird

* Gezählt wird jede **geltende Bestimmung des [RIS](https://www.ris.bka.gv.at)**. Eine **Bestimmung** ist ein Dokument des RIS (Paragraph, Artikel, Anlage …;
  der Kopf „§ 0“ mit dem Titel des Gesetzes zählt mit), genau wie auf der [Karte](karte.html).
* Die Bestimmungen, die die Instanzen einer **formal erfassten Gruppe** kleiner Vorschriften nennen (Schema und Instanz in Lean; nicht
  jede Bestimmung der Verordnung), zählen als erfasst, auf der [Karte](karte.html) und in den Summen der [Sachgebiete](gesetze.html#sachgebiete), eine Bestimmung
  höchstens einmal; einzeln stehen sie auf den Seiten ihrer [Gruppe](gesetze/gruppen.html).
* **Erfasst** heißt: Der Paragraph steht in [`stand.json`](stand.json) mit Hash des Normtexts (bei einer Bestimmung ohne Normtext, etwa dem
  Kopf „§ 0“ mit dem Titel des Gesetzes, mit dem Vermerk dazu), und mindestens ein Lean-Modul zitiert ihn (Wortlaut am RIS-Text
  geprüft). **Nicht erfasst** ist alles andere. Der Hash des leeren Textes zählt nicht als Hash.
* Auf den Seiten der Paragraphen zeigt ein **grüner Punkt**, dass der Paragraph erfasst ist: im Modell zitiert, Wortlaut am RIS-Text geprüft.
  Das garantiert keinen Satz im Modell. Steht in der Zelle „erfasst, formalisiert“ (Tooltip: „mindestens eine Stelle formalisiert“), ist
  mehr da: Mindestens eine Stelle des Paragraphen (Absatz, Satz) ist in einem Lean-Modul mit `@key` einer Definition oder einem Satz
  zugeordnet (`tools/stellen.py`); die übrigen Stellen können davon unberührt oder `@nicht-modelliert` sein. Die Zuordnung ist freiwillig,
  ihr Fehlen heißt nicht, dass nichts modelliert ist. Ein **grün umrandeter Punkt** ist ein erfasster, aber nicht formalisierter
  Paragraph: seine Stellen stehen nur mit `@nicht-modelliert` (nur zitiert, Normgeschichte, bewusst nicht), er ist außer Kraft oder es gibt
  statt eines Normtexts nur einen Vermerk. Auch er ist **erfasst** und zählt mit, außer er ist aufgehoben: Eine aufgehobene Bestimmung
  steht nicht in der geltenden Fassung des RIS und zählt dort nicht in die Gesamtzahl; sie steht auf der Seite des Gesetzes unter „Im
  Modell, aber nicht in der geltenden Fassung“, behält ihren umrandeten Punkt und wird nicht mitgezählt. Ein **grauer Punkt** ist unklar:
  Module nennen den Paragraphen, aber es ist kein Hash des Normtexts gespeichert (etwa weil eine künftige Fassung angekündigt ist, dann
  steht das im Tooltip). Kein Punkt heißt nicht erfasst. Das verlinkte Modul zeigt, was genau im Modell steht. Neben dem Modul stehen
  die Fälle, Fragen, Prüfungen und Befunde, die den Paragraphen zitieren, als Links.
* Überschriften und Gliederung der Gesetze stammen aus den Bestimmungen des RIS selbst (`tools/gesetze_gliederung.py`, einmal
  abgeholt und im Repository abgelegt). Die Zahl zeigt **Umfang, nicht Qualität**: Ein erfasster Paragraph ist ein Versuch
  mit Beweisen im Modell und kein geprüftes Recht.
