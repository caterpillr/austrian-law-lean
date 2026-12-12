<!-- ABSCHNITT einleitung -->
Diese Seite zeigt an einem Beispiel, wie man mit der Bibliothek arbeitet: ein erfundener Wohnungsmietvertrag, der Befehl,
der ihn prüft, und die vollständige Ausgabe. Alles hier ist echt erzeugt: Beim Bau der Webseite führt Lean die Datei aus,
und die Ausgabe unten ist genau das, was dabei herauskommt. Ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Er nimmt einen Vertrag, wie er vorliegt, rechnet nach der Fassung des Abschlusstags und liefert je Mangel einen Befund mit
Klausel, Norm samt RIS-Dokumentnummer, Rechtssätzen des OGH, Rechtsfolge und Frist. Das Modul deckt § 29 MRG (Befristung,
in der Fassung vor und nach dem 5. Mietrechtlichen Inflationslinderungsgesetz, § 49k Abs 4 MRG), § 16 MRG (Hauptmietzins,
Befristungsabschlag, Frist des Abs 8), § 27 MRG (verbotene Ablöse und Rückforderung), das Mieten-Wertsicherungsgesetz, das
KSchG (Wertsicherung, Klauselkontrolle) und das ABGB (etwa § 1096) samt den im Modul genannten Rechtssätzen des OGH. Der
technische Bericht beschreibt den Prüfer in Abschnitt 5.

<!-- ABSCHNITT formular_text -->
Eine Hausverwaltung GmbH vermietet am 1. März 2026 einer Verbraucherin eine Wohnung in einem Wiener Gründerzeithaus. Das
Formular hat fünfzehn Klauseln:

<!-- ABSCHNITT lean_text -->
Geprüft wird nicht der Text, sondern dieser Wert. Die Übersetzung vom Formular in den Wert ist von Hand gemacht und gehört
zum Modell: Jedes Feld entspricht einer Klausel oder einer Tatsache zum Mietgegenstand. Die Klauseln 13 und 15 haben kein
eigenes Feld, weil der Prüfer an ihnen nichts beanstandet. Ob Klausel 14 intransparent ist, ist eine Wertung; sie steht
ausdrücklich im Feld `wertungen`. Der zulässige Mustervertrag zum Vergleich steht darunter.

<!-- ABSCHNITT bericht_1 -->
Mehrere der Klauseln führen zu Befunden; der Satz `beispiel_maengel` hält die Zahl fest.

<!-- ABSCHNITT bericht_2 -->
Derselbe Sachverhalt mit zulässigen Klauseln: kein Befund.

<!-- ABSCHNITT bericht_3 -->
Am Tag vor dem Stichtag des 5. Mietrechtlichen Inflationslinderungsgesetzes abgeschlossen, gilt § 29 MRG in der alten Fassung: Eine Befristung von vier Jahren ist dann wirksam, der
Befund zur Befristung entfällt, und weil die Befristung wirkt, gilt der Befristungsabschlag: Der zulässige Hauptmietzins
sinkt, der unwirksame Mehrbetrag steigt.

<!-- ABSCHNITT nachwort -->
## 4. Selbst ändern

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
