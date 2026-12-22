<!-- ABSCHNITT einleitung -->
Ein erfundener Wohnungseigentumsvertrag für ein kleines Haus in Wien, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei.

**Das Muster ist kein Vertragsentwurf zum Verwenden und keine Rechtsauskunft.** Personen, Firmen und Adresse sind erfunden.

<!-- ABSCHNITT gesetze -->
Geprüft werden die Begründung des Wohnungseigentums (§§ 2, 3, 5 WEG), Klauseln zu Kostenschlüssel, Benützungsregelung und unwirksame Vereinbarungen (§§ 32, 17, 38 WEG), die Verwaltung (§§ 19, 21 WEG) und vier Zusatzklauseln:

* **Kurzzeitvermietung**, auch privat über Plattformen. Zwei Ebenen: Im Haus braucht die Widmungsänderung die Zustimmung aller Wohnungseigentümer (§ 16 Abs 2 WEG, OGH 5 Ob 2/25t). Die Bauordnung für Wien entscheidet getrennt davon, ob die Nutzung erlaubt ist (§§ 7a, 119, 129). Die Klausel im Vertrag erlaubt nichts, was die Bauordnung verbietet, und ohne Klausel hilft die Bauordnung im Haus nicht.
* **Satellitenantennen** (§ 16 Abs 2 Z 2 WEG): Die Klausel stimmt vorweg zu; das Gesetz allein gibt keine Zustimmungsfiktion.
* **Balkonkraftwerk** zum Einstecken, bis 800 Watt (§ 16 Abs 2 und 5 WEG, ElWG).
* **Klimagerät** mit Außengerät: Das WEG erleichtert hier nichts. Ein Dezibelwert im Vertrag ist eine Vereinbarung, keine Grenze des Gesetzes; daneben gilt § 364 Abs 2 ABGB.

Nicht geprüft werden Grundbuch und Nutzwertgutachten, Ortstaxe, Gewerberecht, die Aufgaben der Verwaltung und die Gewährleistung des Bauträgers. Offen sind unter anderem, ob eine Bestellung der Verwaltung allein durch den Bauträger gegen die Käufer wirkt und ob die Vermietung bis 90 Tage auch in einer Wohnzone erlaubt ist.

<!-- ABSCHNITT formular_text -->
Ein Entwurf mit typischen Mängeln. Die Feldübersicht wird direkt aus dem Lean-Wert erzeugt:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Entwurf`). Das Muster hat keinen Mangel (Satz `muster_ohne_mangel`); zu jeder Mangelart gibt es ein Gegenbeispiel als Satz, etwa `gegenbeispiel_zehn_jahre`, `gegenbeispiel_nur_bautraeger`, `gegenbeispiel_baufirma`, `gegenbeispiel_wohnzone`, `gegenbeispiel_balkon` und `gegenbeispiel_laermmassstab`.

<!-- ABSCHNITT bericht_1 -->
Der Entwurf mit Mängeln: Die Meldungen nennen je die Norm und die Rechtsfolge. Darunter steht zu jeder Zusatzklausel, was sie bewirkt und was trotzdem nötig bleibt.

<!-- ABSCHNITT bericht_2 -->
Das Muster: keine Mängel. Trotzdem bleibt etwas zu tun, etwa für die Bauordnung.

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Wohnungseigentumsvertrag` importiert, `muster` mit `{ muster with … }` abwandelt und `bericht` aufruft.
