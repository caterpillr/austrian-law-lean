<!-- ABSCHNITT einleitung -->
Ein erfundener Statutenentwurf eines Schachvereins, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen
Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei;
ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung ist zweistufig: **Vollständigkeit** (sind alle elf Pflichtpunkte des § 3 Abs 2 VerG 2002 vorhanden?) und
**Rechtskonformität** (§§ 1, 4, 5, 6, 8 und 21 VerG 2002 samt den OGH-Rechtssätzen RS0134379, RS0094154, RS0121457 und
RS0122426, soweit das Modul sie nennt). Wertende Merkmale wie „irreführender Name“ sind Parameter der Datenstruktur.
Der Bericht nennt je Mangel die Stufe, die Norm mit RIS-Dokumentnummer und den Rechtssatz.

<!-- ABSCHNITT formular_text -->
Die Gründer eines Schachvereins in München haben einen Entwurf für die Statuten geschrieben. Er
enthält mehrere Fehler, wie sie in der Praxis vorkommen:

<!-- ABSCHNITT lean_text -->
Geprüft wird nicht der Text, sondern dieser Wert. Die Übersetzung vom Text in den Wert ist von Hand gemacht und gehört
zum Modell; dass beide dasselbe sagen, hält kein Satz fest, die Ausgabe zeigt es. Die Statuten sind ein ausgefülltes Formular (`Statuten`). `beispielEntwurf`
ist `wsdvStatuten` mit den Fehlern aus dem Text; `entwurfObmann` hat nur einen Fehler; `entwurfWeitere` und `entwurfLeer` haben keinen Text und führen die übrigen Mängel vor. Der erfundene Text oben lässt den
Paragraphen zur Auflösung weg, im Wert ist das Feld `none`.

<!-- ABSCHNITT bericht_1 -->
Neun Mängel, einer davon bei der Vollständigkeit (die Auflösung fehlt), acht bei der Rechtskonformität. Bei zwei Mängeln
nennt der Bericht einen Rechtssatz des OGH (Mitgliederversammlung als Schlichtungseinrichtung, Rechtswegausschluss ohne
Schiedsgericht); bei den übrigen genügt der Gesetzestext. Dass es genau neun sind, beweist der Satz
`beispiel_entwurf_neun_maengel`.

<!-- ABSCHNITT bericht_2 -->
Die zulässigen Musterstatuten des „Wiener Schach- und Denksportvereins (WSDV)“: weder bei der Vollständigkeit noch bei der
Rechtskonformität ein Mangel (Satz `wsdv_vollstaendig_und_rechtskonform`).

<!-- ABSCHNITT bericht_3 -->
Ein einzelner Fehler: Die Statuten lassen den Obmann die Schlichter allein bestellen. Im Modell ist das ein Mangel: Nach
OGH RS0094154 verstößt eine solche einseitige Besetzung gegen Art 6 EMRK und ist nach § 879 Abs 1 ABGB nichtig (dort hatte
der Obmann zwei der Schiedsrichter zu benennen).

<!-- ABSCHNITT bericht_4 -->
Ein zweiter Entwurf, nur als Lean-Wert und ohne Text (`entwurfWeitere`), mit den elf Mängeln der Rechtskonformität, die der erste
nicht hat; so kommen alle Arten von Mangel des Prüfers auf dieser Seite vor. Die Mängel nennt der Satz
`entwuerfe_weitere_und_leer`.

<!-- ABSCHNITT bericht_5 -->
Ein leerer Entwurf (`entwurfLeer`): Keiner der elf Pflichtpunkte des § 3 Abs 2 VerG ist vorhanden. Der Bericht zählt sie der Reihe
nach auf (ebenfalls im Satz `entwuerfe_weitere_und_leer`).

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Vereinsstatuten` importiert, `wsdvStatuten` mit
`{ wsdvStatuten with … }` abwandelt und `bericht` aufruft. Die Sätze am Ende von `Pruefungen/Vereinsstatuten.lean` gelten
dagegen für **jeden** Entwurf, etwa dass kein Entwurf zulässig ist, dem auch nur einer der elf Pflichtpunkte fehlt
(`fehlender_pflichtpunkt_nie_zulaessig`).
