<!-- ABSCHNITT einleitung -->
Ein erfundener Arbeitsvertrag einer Angestellten, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen
Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei;
ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Er nimmt den Vertrag, wie er vorliegt (Tatsachen und Klauseln mit ihren Zahlen und Nummern im Formular), rechnet nach der
Fassung des Abschlusstags und liefert je Mangel einen Befund mit Klausel, Norm samt RIS-Dokumentnummer, Rechtssätzen des
OGH, Rechtsfolge und Frist. Das Modul deckt, was seine Kopfzeilen nennen: AngG (Probezeit § 19, Kündigungsfristen § 20,
Konkurrenzklausel §§ 36 und 37), AVRAG (Ausbildungskosten § 2d, Pauschalentgelt § 2g, Dienstzettel § 2), ABGB (§ 1158,
§ 1159, § 1486), UrlG, AZG und die Beitragsgrundlage nach ASVG, jeweils mit den im Modul genannten Rechtssätzen des OGH.
Der Prüfer baut auf der [Prüfung 4](../pruefungen.html) auf.

<!-- ABSCHNITT formular_text -->
Die Nordlicht Handels GmbH (erfunden) stellt am 2. Februar 2026 eine Angestellte zum 1. März 2026 an. Das Formular hat
vierzehn Klauseln:

<!-- ABSCHNITT lean_text -->
Geprüft wird nicht der Text, sondern dieser Wert. Die Übersetzung vom Formular in den Wert ist von Hand gemacht und gehört
zum Modell. Daneben stehen der zulässige Mustervertrag und das Formular mit dem Abschlusstag 28. Dezember 2015: Die
Konkurrenzklausel und der Ausbildungskostenrückersatz gelten in der Fassung BGBl. I Nr. 152/2015 nur für Vereinbarungen ab
dem 29. Dezember 2015.

<!-- ABSCHNITT bericht_1 -->
Mehrere Klauseln und der Dienstzettel führen zu Befunden; der Satz `beispiel_maengel` hält die Zahl fest.

<!-- ABSCHNITT bericht_2 -->
Derselbe Sachverhalt mit zulässigen Klauseln: kein Befund.

<!-- ABSCHNITT bericht_3 -->
Ein Tag vor dem Stichtag 29. Dezember 2015 abgeschlossen, gilt für die Konkurrenzklausel und die Ausbildungskosten die
alte Rechtslage; der Bericht hat deshalb weniger Befunde.

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Wie beim [Mietvertrag](ausprobieren/mietvertrag.html) legt man eine eigene Datei an, die den Prüfer importiert, den Beispielvertrag mit
`{ beispielVertrag with … }` abwandelt und `bericht` aufruft. Die Sätze am Ende von
`Pruefungen/Arbeitsvertragscheck.lean` gelten dagegen für **jeden** Vertrag, etwa die Monotonie der Ersatzklauseln
(`ersetze_monoton`) und die Stichtage der Konkurrenzklausel und der Ausbildungskosten (`stichtag_konkurrenz_entgelt`,
`stichtag_ausbildung_bindung`).
