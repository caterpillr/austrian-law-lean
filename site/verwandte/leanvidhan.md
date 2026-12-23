# Indien: die Verfassung mit ihrer ganzen Geschichte

[← Verwandte Projekte](verwandte.md)

**[leanvidhan](https://github.com/Kuberwastaken/leanvidhan)** erfasst einen einzigen Text, die Verfassung Indiens, dafür mit
allen Änderungen seit 1949. Man beginnt mit dem Text von 1949, wendet alle 106 Änderungsgesetze der Reihe nach an und erhält
Wort für Wort die heutige amtliche Ausgabe. Das ist in Lean bewiesen. Alle Zahlen stammen vom Projekt, wir haben die
Beschreibung gelesen, nicht die einzelnen Beweise.

Darauf baut das Projekt auf:

* **Regeln:** Ein Sprachmodell hat aus dem Text 2 623 Regeln gelesen, wer was muss, darf oder nicht darf. Lean prüft, dass jedes
  Zitat stimmt, aber nicht, ob die Regel richtig verstanden ist.
* **Gesetzesentwürfe:** Lean nimmt einen Entwurf nur an, wenn die Worte, die er ersetzen will, wirklich im Artikel stehen.
* **Fallstudien:** Ein Entwurf wollte die Zahl der Sitze um die Hälfte erhöhen. Für 19 von 36 Bundesstaaten und Territorien
  ergibt das keine ganze Zahl.

**Der Unterschied:** leanvidhan geht bei einem Text bis ins einzelne Wort. Dieses Projekt nimmt viele Gesetze und beschreibt,
was sie für einen Sachverhalt bedeuten, samt Rechtsprechung. Die fehlt dort noch.

[Seite des Projekts (englisch)](https://leanvidhan.kuber.studio)

[← Verwandte Projekte](verwandte.md)
