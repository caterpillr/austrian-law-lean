<!-- ABSCHNITT einleitung -->
Hat ein Haushalt an alle Steuern und Abgaben gedacht? Die Prüfung vergleicht eine Aufstellung mit dem, was nach den Regeln anfällt.

<!-- ABSCHNITT gesetze -->
Sie meldet, was fehlt, zu viel, doppelt oder mit falschem Betrag angegeben ist, und was sich ohne die Verordnung der Gemeinde nicht prüfen lässt.

<!-- ABSCHNITT formular_text -->
In dieser Aufstellung für 2026 fehlt die Vignette, die Hundeabgabe steht doppelt und mit falschem Betrag, und die Einfuhrumsatzsteuer gehört nicht hinein:

<!-- ABSCHNITT lean_text -->
Geprüft wird die Liste `beispielAufstellung` bzw. `muster` gegen `Faelle.Abgabenjahr.familie`. `formularText` erzeugt die Aufstellung oben direkt aus der Liste `beispielAufstellung`.

Die Lebenslage `familie` stammt aus dem erfundenen Fall `Faelle.Abgabenjahr`: eine Familie mit Wohnung zur Miete in Wien, Hund, Pkw und Urlaub, mit Daten für das Jahr 2026. Welche Abgaben für sie in Frage kommen und bei welchen das Modell keinen Betrag nennt, steht dort in den Sätzen `liste_familie` und `luecken_familie`; diese Seite prüft nur, ob eine Aufstellung dazu passt.

<!-- ABSCHNITT bericht_1 -->
Fehlende Vignette, falsche und doppelte Hundeabgabe, überzählige Einfuhrumsatzsteuer. Grundsteuer und Abfallgebühr sind nicht prüfbar.

<!-- ABSCHNITT bericht_2 -->
Die richtige Aufstellung derselben Familie: Alles stimmt, nur Grundsteuer und Abfallgebühr hängen an der Gemeinde.

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Abgabenliste` importiert, eine eigene `List Eintrag` zusammenstellt und `bericht` gegen eine `Abgaben.Lebenslage.Lebenslage` aufruft. Der Satz `ueberzaehlig_nicht_in_liste` gilt für jede Aufstellung und Lebenslage.
