<!-- ABSCHNITT einleitung -->
Ein erfundener Wohnungseigentumsvertrag für ein kleines Haus in Wien, der Befehl, der ihn prüft, und die vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der Webseite neu aus der Datei.

**Das Muster ist kein Vertragsentwurf zum Verwenden und keine Rechtsauskunft.** Personen, Firmen und Adresse sind erfunden.

<!-- ABSCHNITT gesetze -->
Geprüft werden die Begründung des Wohnungseigentums (§§ 2, 3, 5 WEG), Klauseln zu Kostenschlüssel, Benützungsregelung und unwirksame Vereinbarungen (§§ 32, 17, 38 WEG), die Verwaltung (§§ 19, 21 WEG) und vier Zusatzklauseln. Der Bericht trennt **rechtliche Mängel** von **Hinweisen zur Gestaltung**.

* **Kurzzeitvermietung**, auch privat über Plattformen (siehe unten).
* **Satellitenantenne** (§ 16 Abs 2 Z 2 WEG): Die Klausel stimmt vorweg zu. Ohne sie gibt es keine Zustimmungsfiktion.
* **Balkonkraftwerk** zum Einstecken, bis 800 Watt (§ 16 Abs 2 und 5 WEG, ElWG).
* **Klimagerät** mit Außengerät: Das WEG erleichtert hier nichts. Ein Dezibelwert im Vertrag ist eine Vereinbarung, keine Grenze des Gesetzes. Daneben gilt § 364 Abs 2 ABGB.

### Kurzzeitvermietung: zwei Ebenen

Zuerst das Haus (WEG), dann die Stadt (Bauordnung für Wien). Die Klausel im Vertrag wirkt nur im Haus. Sie erlaubt nichts, was die Bauordnung verbietet. Als Bild: [Entscheidungsbaum zur Kurzzeitvermietung](kurzzeitvermietung-diagramm.md).

| | Im Haus (WEG) | Bauordnung für Wien |
|---|---|---|
| Bis 90 Tage im Kalenderjahr in der eigenen Wohnung (Voraussetzungen des § 119 Abs 2a lit b: Ortstaxe, Sie wohnen dort weiter, keine andere Wohnung in Wien so vermietet) | Alle anderen stimmen zu, etwa durch die Vertragsklausel; ob sie bestimmt genug ist, hängt vom Einzelfall ab. Das Gericht kann eine Zustimmung unter Voraussetzungen ersetzen (§ 16 Abs 2, § 52 Abs 1 Z 2). | Keine Bewilligung nötig. In einer Wohnzone ist das offen. |
| Darüber hinaus (mehr Tage oder eine Voraussetzung fehlt) | Wie oben. | Dazu eine Ausnahmebewilligung für höchstens fünf Jahre (§ 129 Abs 1a). Alle Miteigentümer stimmen dem konkreten Vorhaben eigens schriftlich zu; die Vertragsklausel genügt dafür nicht (VwGH Ra 2025/05/0007). |

Die Ausnahmebewilligung ist ausgeschlossen (§ 129 Abs 1a Z 1 bis 4), wenn die Wohnung in einer Wohnzone oder auf bestimmten Kleingartenflächen liegt, wenn für ihre Errichtung Wohnbaufördermittel genommen wurden, wenn nicht mehr die Mehrzahl der Wohnungen zum Wohnen dient oder wenn mehr als die Hälfte der Einheiten der Beherbergung dient. Dann geht die Vermietung über die 90 Tage hinaus gar nicht. Nicht geprüft sind die Ausnahmen von der Wohnzone (§ 7a Abs 5) und ob eine nicht gewerbliche Vermietung übliche Wohnnutzung ist (§ 119 Abs 2a lit a).

Die Bedingungen gelten auch für Wohnungen, die schon vermietet werden: Die Novelle vom November 2026 lässt nur anhängige Verfahren nach altem Recht (LGBl. für Wien Nr. 40/2026). Ab 1. Jänner 2027 kommt die Registrierung im Wiener Register für Kurzzeitvermietungen dazu, für schon angebotene Unterkünfte bis 1. April 2027.

Nicht geprüft werden Grundbuch und Nutzwertgutachten, Ortstaxe, Gewerberecht, die Aufgaben der Verwaltung und die Gewährleistung des Bauträgers. Offen ist unter anderem, ob eine Bestellung der Verwaltung allein durch den Bauträger gegen die Käufer wirkt.

<!-- ABSCHNITT formular_text -->
Ein Entwurf mit typischen Mängeln. Die Feldübersicht wird direkt aus dem Lean-Wert erzeugt:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Entwurf`). Das Muster hat keinen Mangel und keinen Hinweis (Satz `muster_ohne_mangel`); zu den Mangel- und Hinweisarten gibt es Gegenbeispiele als Satz, etwa `gegenbeispiel_zehn_jahre`, `gegenbeispiel_nur_bautraeger`, `gegenbeispiel_baufirma`, `gegenbeispiel_wohnzone`, `gegenbeispiel_balkon` und `gegenbeispiel_laermmassstab`.

<!-- ABSCHNITT klauseln -->
Der Wortlaut entsteht aus dem Muster: Tage, Watt, Dezibel, Maße, Beginn, Ende, Honorar und Namen stehen als Felder in Lean, so dass Text und geprüfter Wert nicht auseinanderlaufen.

**Das ist kein Vertrag zum Verwenden.** Er soll nur zeigen, was die Klauseln regeln können.

<!-- ABSCHNITT bericht_1 -->
Der Entwurf mit Mängeln: Erst die rechtlichen Mängel mit Norm und Rechtsfolge, dann die Hinweise zur Gestaltung. Darunter steht zu jeder Zusatzklausel, was sie bewirkt und was trotzdem nötig bleibt.

<!-- ABSCHNITT bericht_2 -->
Das Muster: keine Mängel und keine Hinweise. Trotzdem bleibt etwas zu tun, etwa die Registrierung.

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Wohnungseigentumsvertrag` importiert, `muster` mit `{ muster with … }` abwandelt und `bericht` aufruft.
