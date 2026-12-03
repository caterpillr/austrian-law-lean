# Fälle

Eine [Frage an das Gesetz](fragen.html) prüft eine einzelne Regel. Ein **Fall** ist ein Sachverhalt wie in einer
Prüfung im Jusstudium: Mehrere Personen tun nacheinander mehrere Dinge, und die Lösung braucht Regeln aus
verschiedenen Gesetzen, die ineinandergreifen. Hier wird jeder Schritt der Lösung zu einem Satz, den Lean prüft.

## Wie ein Fall aufgebaut ist

1. **Der Sachverhalt wird zu Daten.** Personen und Sachen sind Aufzählungen, die Ereignisse eine Folge von
   Schritten (leihen, verkaufen, schenken). Was der Sachverhalt offenlässt (genehmigen die Eltern?), wird ein
   Parameter.
2. **Die Module rechnen zusammen.** Ob ein Vertrag wirksam ist, kommt aus dem Modul zur Geschäftsfähigkeit, und das
   Ergebnis geht als Titel in das Modul zum Eigentumserwerb ein. So, wie ein Gesetz auf ein anderes verweist,
   importiert eine Lean-Datei die andere.
3. **Rechtsprechung wird Teil des Modells.** Ein Rechtssatz des OGH wird zu einem Satz, der für alle Fälle bewiesen
   ist (etwa: das Wissen des Nachmanns schadet nicht), oder zu einer Definition (etwa: Vertrauensmann ist nur, wem
   die Sache mit Willen des Eigentümers gegeben wurde).
4. **Die Lösung ist bewiesen.** Jede Antwort ist ein Lean-Satz. Hängt sie an einem offenen Umstand, ist bewiesen,
   *wie* sie davon abhängt. Darüber hinaus lassen sich Sätze über *alle* Varianten des Falls beweisen, was eine
   Musterlösung auf Papier nicht leisten kann.

Die Fälle sind ausgedacht, im Stil von Prüfungsfällen, aber keine echten Prüfungsangaben. Die Antworten gelten
**im Modell**, keine Rechtsauskunft. Was nicht modelliert ist, steht bei jedem Fall.

<!-- FAELLE -->
