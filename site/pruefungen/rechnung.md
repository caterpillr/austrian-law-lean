<!-- ABSCHNITT einleitung -->
Was muss auf einer Rechnung stehen, und was passiert, wenn etwas fehlt?

<!-- ABSCHNITT gesetze -->
Zwei Gesetze, zwei Folgen:

* **Teil A, Umsatzsteuer (§ 11 UStG 1994):** Fehlt eine Angabe, kann der Empfänger keine Vorsteuer abziehen (VwGH Ra 2026/13/0071).
* **Teil B, Unternehmensrecht (§ 14 UGB):** Fehlt eine Angabe, droht eine Zwangsstrafe des Firmenbuchgerichts. Der Vorsteuerabzug bleibt. Teil B nimmt an, dass eine Rechnung ein Geschäftsbrief ist und ein Rechnungsformular kein Vordruck; das Gesetz sagt es nicht ausdrücklich.

Die Beispiele sind Rechnungen im Inland. In Sonderfällen, etwa bei Lieferungen in andere EU-Staaten, gibt es keine vereinfachte Rechnung für kleine Beträge.

<!-- ABSCHNITT formular_text -->
Die Donaustahl Werkzeuge GmbH stellt der Alpenbau Hoch- und Tiefbau GmbH eine Rechnung (beide erfunden). Gezeigt wird nur, welche Angaben vorhanden sind:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert: `Umstaende` sagt, unter welchen Umständen die Rechnung ausgestellt wird, `Rechnung`
erfasst für jede Pflichtangabe nur, ob sie vorhanden ist (nicht ihren Inhalt: Name und Anschrift, die Bezeichnung der
Ware und die Daten stehen im Wert nicht), und die Firmenbuchangaben stehen in den Werten für § 14 UGB. Der Rechnungstext
oben entsteht direkt aus diesen Werten über `formularText`; der Satz `stufenText_kleinbetrag` hält fest, dass die
Prüfstufenzeile des Berichts und der Text für jede Rechnung dieselbe Stufe nennen. Ob eine vorhandene Angabe inhaltlich
genügt (etwa ob die Anschrift stimmt), prüft das Modell nicht.

<!-- ABSCHNITT bericht_1 -->
Alle 14 Angaben, die geprüft werden. Zu jeder ist nachgerechnet, was passiert, wenn genau sie fehlt.

<!-- ABSCHNITT bericht_2 -->
Die Musterrechnung besteht beide Prüfungen: Teil A (UStG) ohne Mangel, der Empfänger kann 200 Euro Vorsteuer abziehen; Teil B
(UGB) mit allen Angaben des § 14 Abs 1.

<!-- ABSCHNITT bericht_3 -->
Drei Pflichtangaben fehlen (lit a, lit c, lit g). Das UStG meldet drei Mängel in der Reihenfolge des Gesetzes, und der Empfänger
kann keine Vorsteuer abziehen. Teil B bleibt in Ordnung: Die Firmenbuchangaben stehen auf dem Papier.

<!-- ABSCHNITT bericht_4 -->
Die Gegenprobe: Umsatzsteuerlich ist alles in Ordnung, aber die Firmenbuchnummer fehlt. Es droht eine Zwangsstrafe des Firmenbuchgerichts (§ 14 Abs 5 UGB), bei einer Gesellschaft gegen die Mitglieder des vertretungsbefugten Organs. Der Vorsteuerabzug bleibt. Rechtsprechung dazu, ob eine Rechnung ein Geschäftsbrief ist, wurde gesucht und nicht gefunden.

<!-- ABSCHNITT bericht_5 -->
Bis einschließlich 400 Euro genügen die Angaben des Abs 6: Der Beleg über 300 Euro hat weder Nummer noch Empfänger noch
gesonderten Steuerbetrag und ist trotzdem in Ordnung. Die Checkliste oben zeigt in der Zeile „Kleinbetrag“, welche Angaben
bleiben.

<!-- ABSCHNITT bericht_6 -->
Schuldet der Empfänger die Steuer (hier eine Bauleistung über 8 000 Euro), muss seine UID immer auf der Rechnung stehen (Abs 1a). Fehlt sie, ist das ein Mangel; der Vorsteuerabzug bleibt trotzdem möglich, weil er hier keine ordnungsgemäße Rechnung voraussetzt (§ 12 Abs 1 Z 3 UStG).

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Rechnung` importiert, `muster` mit `{ muster with … }` abwandelt (etwa
`leistungsdatum := false`) und `bericht` aufruft. Die Sätze am Ende von `Pruefungen/Rechnung.lean` gelten dagegen für **jeden**
Fall, den sie nennen, etwa dass die Checkliste jede Art von Mangel enthält (`checkliste_deckt_alle_maengel`).
