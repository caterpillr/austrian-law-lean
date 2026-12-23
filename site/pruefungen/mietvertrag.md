<!-- ABSCHNITT einleitung -->
Was an diesem Mietvertrag hält nicht? Die Prüfung nennt zu jedem Mangel das Gesetz, die Folge und die Frist.

<!-- ABSCHNITT gesetze -->
Geprüft werden Befristung, Höhe der Miete, Wertsicherung, Kaution, Ablöse und typische Klauseln wie die Ausmalpflicht (§§ 16, 27, 29 MRG, Mieten-Wertsicherungsgesetz, KSchG, ABGB und Rechtsprechung des OGH). Es gilt das Recht am Tag des Abschlusses.

<!-- ABSCHNITT formular_text -->
Eine Hausverwaltung GmbH vermietet am 1. März 2026 einer Verbraucherin eine Wohnung in einem Wiener Gründerzeithaus:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Vertrag`), und der Vertragstext oben entsteht direkt daraus über `formularText`: Jedes Feld, das
der Prüfer liest, kommt im Text vor, und der Satz `ausmalenStatus_offen` hält fest, dass Text und Prüfer die offene
Gröblichkeitswertung der Ausmalpflicht gleich einordnen. Der erzeugte Text zeigt nur Klauseln, zu denen der Wert ein Feld
hat; die Nummern folgen dem ursprünglichen Formular mit fünfzehn Klauseln. Die Klauseln 13 und 15 (Abrechnung der
Betriebskosten, Schriftform und Gerichtsstand) haben kein eigenes Feld, weil der Prüfer an ihnen nichts beanstandet; sie
stehen daher nicht im Text. Ob Klausel 14 intransparent ist, ist eine Wertung; sie steht
ausdrücklich im Feld `wertungen`. Der zulässige Mustervertrag zum Vergleich steht darunter.

<!-- ABSCHNITT bericht_1 -->
Mehrere Klauseln haben Mängel.

<!-- ABSCHNITT bericht_2 -->
Derselbe Sachverhalt mit zulässigen Klauseln: kein Befund.

<!-- ABSCHNITT bericht_3 -->
Am Tag vor dem Stichtag des 5. Mietrechtlichen Inflationslinderungsgesetzes abgeschlossen, gilt § 29 MRG in der alten Fassung: Eine Befristung von vier Jahren ist dann wirksam, der
Befund zur Befristung entfällt, und weil die Befristung wirkt, gilt der Befristungsabschlag: Der zulässige Hauptmietzins
sinkt, der unwirksame Mehrbetrag steigt.

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Am einfachsten legt man eine eigene Datei an, die den Prüfer importiert und den Beispielvertrag abwandelt. Die Datei
[`site/beispiele/MeinVertrag.lean`](site/beispiele/MeinVertrag.lean) im Repository macht das:

{{beispiel_quelle}}

```sh
lake env lean site/beispiele/MeinVertrag.lean
```

{{beispiel_ausgabe}}

Die letzte Zeile der Datei behauptet, dass der Bericht genau 13 Befunde hat, und `decide` beweist das, indem es
nachrechnet. Schreibt man stattdessen 12, bricht Lean mit einem Fehler ab („Tactic `decide` proved that the
proposition … is false“). So lässt sich jede Erwartung an den Prüfer als Behauptung hinschreiben und von Lean
entscheiden.

Weitere Felder zum Ausprobieren, alle in `Vertrag` beschrieben:

* `abschluss := ⟨2025, 12, 31⟩`: der Abschlusstag; er bestimmt die Fassung des § 29 MRG.
* `zins := zinsAltbauWien 63420`: der Hauptmietzins in Cent; 634,20 Euro ist im Beispiel der zulässige Höchstbetrag.
* `kaution := some ⟨204000, .fruchtbringendMitZinsen⟩`: die Kaution in Cent und wie sie veranlagt wird.
* `vermieterUnternehmer := false`: eine private Vermieterin; dann gelten andere Mindestfristen, und das KSchG ist
  nicht anwendbar.

Ein Beispiel rechnet einen Vertrag durch. Die Sätze am Ende von `Pruefungen/Mietvertragscheck.lean` gelten dagegen für
**jeden** Vertrag, etwa dass eine Ersatzklausel nie einen neuen Mangel bringt (`ersetze_monoton`) oder dass die
Mindestdauer der Befristung genau am 1. Jänner 2026 wechselt (`stichtag_befristung`). Sie sind der eigentliche Grund,
das in einem Beweisassistenten zu machen.
