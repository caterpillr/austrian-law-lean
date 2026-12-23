<!-- ABSCHNITT einleitung -->
Welche Klauseln darf ein Online-Shop gegenüber Verbrauchern verwenden?

<!-- ABSCHNITT gesetze -->
Die Prüfung hat zwei Stufen. **Stufe 1:** Pflichtangaben (§ 4 Abs 1 Z 8 und 9, §§ 12, 15 FAGG). **Stufe 2:** unzulässige Klauseln (§§ 11, 14, 15, 18 FAGG, §§ 3, 10, 12 VGG, § 9 KSchG; OGH RS0065562 und RS0135514).

<!-- ABSCHNITT formular_text -->
AGB eines Elektronik-Shops mit verbreiteten unzulässigen Klauseln (Gutscheinzwang, Bearbeitungsgebühr, Originalverpackung):

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`FAGG.Verbraucherkauf.OnlineShopAGB`). `formularText` erzeugt die Feldübersicht oben direkt aus denselben Feldern. `entwurfGutscheinUndGebuehr`, `entwurfGewaehrleistungGekuerzt` und `entwurfWeitere` zeigen zusammen alle zehn Mangelarten des Prüfers (Satz `entwuerfe_alle_mangelarten`).

<!-- ABSCHNITT bericht_1 -->
Drei Verstöße in Stufe 2 gegen §§ 11, 14 und 15 FAGG: Gutscheinzwang, Bearbeitungsgebühr und Zwang zur ungeöffneten Originalverpackung.

<!-- ABSCHNITT bericht_2 -->
Die zulässigen Muster-AGB der frei erfundenen „AlpenKlang Elektronik GmbH“: weder in Stufe 1 noch in Stufe 2 ein Mangel.

<!-- ABSCHNITT bericht_3 -->
Zwei Verstöße gegen zwingendes Gewährleistungsrecht (§§ 3, 10, 12 VGG, § 9 KSchG; einschlägig: OGH RS0065562): Verkürzung der Gewährleistung und Einschränkung des Wahlrechts zwischen Verbesserung und Austausch.

<!-- ABSCHNITT bericht_4 -->
Die übrigen fünf Mängel in einem Entwurf: fehlende Widerrufsbelehrung, fehlende Rücksendekosten-Information, Rücktrittsfrist unter 14 Tagen, Rückzahlungsfrist über 14 Tagen und unzulässiger Ausschluss wegen Produktinformationen (OGH RS0135514).

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.OnlineShopAGB` importiert, `musterAGB` mit `{ musterAGB with … }` abwandelt und `bericht` aufruft.
