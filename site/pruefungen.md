# Dokumentenprüfungen

Eine [Frage an das Gesetz](fragen.html) prüft eine einzelne Regel, ein [Fall](faelle.html) einen
Sachverhalt über mehrere Gesetze. Eine **Dokumentenprüfung** nimmt ein konkretes rechtliches Dokument
(etwa Vereinsstatuten oder einen Mietvertrag), bildet dessen Bestimmungen als Datenstruktur ab — wie
ausgefüllte Felder eines Formulars — und prüft es zweistufig:

1. **Vollständigkeit:** Sind alle gesetzlich vorgeschriebenen Pflichtinhalte vorhanden (etwa die elf
   Pflichtpunkte des § 3 Abs 2 VerG 2002)?
2. **Rechtskonformität:** Entsprechen die gesetzten Klauseln zwingendem Gesetzesrecht und der
   Rechtsprechung des OGH?

Ein fehlerfreies Musterdokument zeigt, dass die Regeln erfüllbar sind (`pruefe muster = []`). Gezielte
fehlerhafte Gegenbeispiele beweisen, dass der Prüfer unzulässige Klauseln findet — und allgemeine Sätze
gelten für *jedes* denkbare Dokument. Wo Wertungsfragen bleiben (etwa ob ein Vereinsname irreführend ist),
stehen sie ausdrücklich als Parameter.

Die Beispieldokumente sind frei erfunden. Die Prüfungen gelten **im Modell**, keine Rechtsauskunft.

Die Prüfungen mit einem Bericht als Text kann man selbst ausführen. Die Seite [Ausprobieren](ausprobieren.html) zeigt je
Prüfung das Dokument als Eingabe, den Befehl und den vollständigen Prüfbericht; die Ausgabe erzeugt Lean bei jedem Bau
der Webseite neu:

<!-- AUSPROBIEREN_BEISPIELE -->

<!-- PRUEFUNGEN -->
