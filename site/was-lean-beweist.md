# Was Lean hier beweist (und was nicht)

<div class="warnung">
<b>Kurz gesagt:</b> Ein Beweis zeigt, dass eine Aussage <i>im Modell</i> gilt, also aus den aufgeschriebenen Regeln folgt. Er
zeigt nicht, dass diese Regeln das Gesetz richtig wiedergeben. Keine Rechtsauskunft, siehe
<a href="index.html#haftungsausschluss">Haftungsausschluss</a>.
</div>

## Was bewiesen ist

Jede Aussage, die hier als Satz steht, hat Lean Schritt für Schritt geprüft. Einen Beweis mit einer Lücke nimmt es nicht an.
Viele Sätze gelten für alle denkbaren Fälle, nicht nur für ein paar ausprobierte: für jedes Einkommen, jedes Datum, jede Zahl von
Stimmen. Andere halten fest, was in einem bestimmten Fall herauskommt, etwa am letzten Tag einer Frist.

Lean kennt aber weder das Bundesgesetzblatt noch die Rechtsprechung. Ist eine Regel falsch aufgeschrieben, beweist es
fehlerfrei, was aus der falschen Regel folgt.

## Was geprüft, aber nicht bewiesen ist

Ob die aufgeschriebenen Regeln dem Gesetz entsprechen, lässt sich nicht beweisen, nur sorgfältig prüfen:

* **Wortlaut:** Zitate aus dem Gesetz werden mit dem Text im RIS verglichen, neue Fassungen fallen beim Abgleich auf.
* **Gegenlesen:** Gesetz, Rechtsprechung und Modell werden nebeneinander gelesen, meist von einem weiteren KI-Agenten. Dabei werden
  auch absichtlich Fehler eingebaut, um zu sehen, ob sie auffallen.
* **Echte Fälle:** Das Modell rechnet Entscheidungen von OGH, VwGH und VfGH nach. Kommt etwas anderes heraus,
  wird es korrigiert oder der Widerspruch offen ausgewiesen, siehe [Praxisfälle](praxisfaelle.html).

## Was bewusst offen bleibt

* **Tatsachen.** Ob etwas passiert ist und ob man es beweisen kann, entscheidet nicht das Modell. Man gibt es ein.
* **Wertungen.** Ob etwas „zumutbar“ oder „sittenwidrig“ ist, entscheiden Gerichte. Das Modell kennt dafür drei Antworten: ja,
  nein und **offen**. *Offen* heißt nie „erlaubt“ oder „wirksam“, sondern: Hier fehlt eine Entscheidung.
* **Strittiges.** Wo Wortlaut und Rechtsprechung auseinandergehen oder mehrere Auslegungen möglich sind, sagt das Modell, welche
  es verwendet, und der Widerspruch steht unter [Spannungen](spannungen.html).
* **Lücken.** Was ein Modell weglässt, steht bei dem jeweiligen Modell unter „Nicht modelliert“. Fehler, die nach der
  Veröffentlichung gefunden wurden, stehen in der [Liste der Korrekturen](CORRECTIONS.md).

## In Zahlen

Wie viele Sätze, Beispiele und Bestimmungen es gibt und wie bewiesen wird, steht auf der Seite [Statistik](statistik.html).
