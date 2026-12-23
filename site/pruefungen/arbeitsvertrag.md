<!-- ABSCHNITT einleitung -->
Welche Klauseln eines Arbeitsvertrags halten? Die Prüfung nennt zu jedem Mangel das Gesetz, die Folge und die Frist.

<!-- ABSCHNITT gesetze -->
Geprüft werden Probezeit, Kündigungsfristen, Konkurrenzklausel, Ausbildungskosten, Pauschalentgelt, Dienstzettel, Urlaub, Arbeitszeit und Verfall von Ansprüchen (AngG, AVRAG, ABGB, UrlG, AZG, ASVG und Rechtsprechung des OGH). Es gilt das Recht am Tag des Abschlusses.

<!-- ABSCHNITT formular_text -->
Die Nordlicht Handels GmbH (erfunden) stellt am 2. Februar 2026 eine Angestellte zum 1. März 2026 an:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Vertrag`), und der Vertragstext oben entsteht direkt daraus über `formularText`: Jedes Feld, das
der Prüfer liest, kommt im Text vor, und der Satz `konkurrenzStatus_offen` hält fest, dass Text und Prüfer eine offene
Konkurrenzklausel gleich einordnen. Der erzeugte Text zeigt nur Klauseln, zu denen der Wert ein Feld hat; die Nummern
folgen dem ursprünglichen Formular mit vierzehn Klauseln. Die Klauseln 4, 9, 12, 13 und 14 (Aufgaben und Dienstort,
Kollektivvertrag, Verschwiegenheit, Datenschutz, Schriftform und Gerichtsstand) haben kein eigenes Feld, weil der Prüfer an
ihnen nichts beanstandet; sie stehen daher nicht im Text. Daneben stehen der zulässige Mustervertrag und das Formular mit dem Abschlusstag 28. Dezember 2015: Die
Konkurrenzklausel und der Ausbildungskostenrückersatz gelten in der Fassung BGBl. I Nr. 152/2015 nur für Vereinbarungen ab
dem 29. Dezember 2015.

<!-- ABSCHNITT bericht_1 -->
Mehrere Klauseln und der Dienstzettel haben Mängel.

<!-- ABSCHNITT bericht_2 -->
Derselbe Sachverhalt mit zulässigen Klauseln: kein Befund.

<!-- ABSCHNITT bericht_3 -->
Ein Tag vor dem Stichtag 29. Dezember 2015 abgeschlossen, gilt für die Konkurrenzklausel und die Ausbildungskosten die
alte Rechtslage; der Bericht hat deshalb weniger Befunde.

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Wie beim [Mietvertrag](ausprobieren/mietvertrag.html) legt man eine eigene Datei an, die den Prüfer importiert, den Beispielvertrag mit
`{ beispielVertrag with … }` abwandelt und `bericht` aufruft. Die Sätze am Ende von
`Pruefungen/Arbeitsvertragscheck.lean` gelten dagegen für **jeden** Vertrag, etwa die Monotonie der Ersatzklauseln
(`ersetze_monoton`) und die Stichtage der Konkurrenzklausel und der Ausbildungskosten (`stichtag_konkurrenz_entgelt`,
`stichtag_ausbildung_bindung`).
