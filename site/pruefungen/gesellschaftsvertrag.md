<!-- ABSCHNITT einleitung -->
Taugt dieser Vertrag für die Gründung einer GmbH?

<!-- ABSCHNITT gesetze -->
Die Prüfung hat zwei Stufen. **Stufe 1:** Mindestinhalt, Stammkapital, Einlagen, Einzahlung und Notariatsakt (§§ 3, 4, 6, 6a, 9a, 10 GmbHG). **Stufe 2:** unzulässige Klauseln und ihre Folgen (§ 4 Abs 2, §§ 15, 20, 39, 76, 82 GmbHG; zur formlosen Abtretung OGH RS0060256).

<!-- ABSCHNITT formular_text -->
Ein Entwurf für die erfundene „Donaustahl Werkzeuge GmbH“, ohne Notariatsakt und mit vier unzulässigen Klauseln:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Entwurf`). `formularText` erzeugt die Feldübersicht oben direkt aus `beispielEntwurf`. Zusammen mit `entwurfKapitalMaengel` und `entwurfLeer` treten alle elf Mängel der Stufe 1 auf (Satz `entwuerfe_alle_elf_mangelarten`), mit `entwurfAlleKlauseln` alle sechs Klauselarten der Stufe 2 (Satz `alle_klauselarten`).

<!-- ABSCHNITT bericht_1 -->
Formmangel in Stufe 1 (nur schriftlich statt Notariatsakt) und vier unzulässige Klauseln in Stufe 2 mit ihren unterschiedlichen Rechtsfolgen.

<!-- ABSCHNITT bericht_2 -->
Der zulässige Muster-Gesellschaftsvertrag der „Donaustahl Werkzeuge GmbH“: tauglich in Stufe 1, keine beanstandete Klausel in Stufe 2.

<!-- ABSCHNITT bericht_3 -->
Alle Kapital-, Einlagen- und Baranteil-Mängel der Stufe 1 in einem Entwurf.

<!-- ABSCHNITT bericht_4 -->
Ein unvollständiger Entwurf ohne Firma, Sitz, Gegenstand, Stammkapital und Stammeinlagen.

<!-- ABSCHNITT bericht_5 -->
Stufe 1 tauglich, aber alle sechs zwingend unzulässigen Klauseln der Stufe 2 mit den drei Rechtsfolgen (wirkungslos, nur im Innenverhältnis, Bestellung nicht möglich). Bei der formlosen Abtretung nennt der Bericht die Rechtsfolge für die Übertragung selbst: ohne Notariatsakt unwirksam (§ 76 Abs 2 GmbHG, OGH RS0060256).

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Gesellschaftsvertrag` importiert, `musterVertrag` oder `muster` abwandelt und `bericht` aufruft. Der Satz `klauseln_aendern_stufe1_nicht` gilt für jeden Vertrag.
