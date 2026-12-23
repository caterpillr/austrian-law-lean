<!-- ABSCHNITT einleitung -->
Eine erfundene Rechnung einer GmbH an eine andere, die Checkliste aller Pflichtangaben, der Befehl, der sie prüft, und die
vollständige Ausgabe. Wie bei allen Seiten unter [Ausprobieren](../ausprobieren.html) erzeugt Lean die Ausgabe bei jedem Bau der
Webseite neu aus der Datei; ändert sich das Modell, ändert sich auch diese Seite.

<!-- ABSCHNITT gesetze -->
Die Prüfung gilt dem § 11 UStG 1994 (Pflichtangaben einer Rechnung, Kleinbetragsrechnung, Reverse Charge) in der Fassung, die
das Modul nennt, und dem § 14 UGB (Angaben auf Geschäftsbriefen). Die beiden Vorschriften haben **verschiedene Folgen**: Fehlt eine
Angabe nach § 11 UStG, kann der Empfänger im Modell keine Vorsteuer abziehen (VwGH Ra 2026/13/0071: formal mangelhafte Rechnung).
Fehlt eine Angabe nach § 14 UGB, nennt der Text eine Zwangsstrafe des Firmenbuchgerichts (Abs 5), und am Vorsteuerabzug ändert
sich im Modell nichts. Jeder Bericht zeigt deshalb zwei Teile, A für das UStG und B für das UGB. Teil B gilt unter einer **Lesart**, die seine Überschrift nennt: Die Rechnung gilt als Geschäftsbrief an einen bestimmten Empfänger, und ein Rechnungsformular gilt nicht als Vordruck nach Abs 4; beides sind im Modell Wertungen, der Text sagt es nicht.

Grenze der Prüfung: Die vereinfachte Rechnung ist in Sonderfällen ausgeschlossen, unabhängig vom Betrag, etwa bei innergemeinschaftlichen Lieferungen (`UStG.Rechnung.sonderfall_schliesst_klein_aus`). Die Berichte rechnen keinen dieser Fälle durch; sie gelten für Rechnungen im Inland ohne Sonderfall.

<!-- ABSCHNITT formular_text -->
Die Donaustahl Werkzeuge GmbH (erfunden) stellt der Alpenbau Hoch- und Tiefbau GmbH eine Rechnung aus, mit den
Angaben des Firmenbuchs. Der Text unten wird aus dem Lean-Wert erzeugt und sagt deshalb nur, welche Angaben vorhanden sind
(etwa „Name und Anschrift vorhanden“), nicht, wie Name, Anschrift oder Ware lauten:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert: `Umstaende` sagt, unter welchen Umständen die Rechnung ausgestellt wird, `Rechnung`
erfasst für jede Pflichtangabe nur, ob sie vorhanden ist (nicht ihren Inhalt: Name und Anschrift, die Bezeichnung der
Ware und die Daten stehen im Wert nicht), und die Firmenbuchangaben stehen in den Werten für § 14 UGB. Der Rechnungstext
oben entsteht direkt aus diesen Werten über `formularText`; der Satz `stufenText_kleinbetrag` hält fest, dass die
Prüfstufenzeile des Berichts und der Text für jede Rechnung dieselbe Stufe nennen. Ob eine vorhandene Angabe inhaltlich
genügt (etwa ob die Anschrift stimmt), prüft das Modell nicht.

<!-- ABSCHNITT bericht_1 -->
Die Checkliste ist kein Text von Hand, sondern wird aus der Liste `checkliste` in der Lean-Datei erzeugt. Jede der 14 Zeilen ist
mit dem Prüfer nachgerechnet (Satz `checkliste_stimmt`): Die Rechnung mit allen Angaben hat keinen Mangel, ohne die Angabe genau
den genannten Mangel, und als Kleinbetragsrechnung über 300 Euro hat sie ihn genau dann, wenn die Zeile „Kleinbetrag: verlangt“
sagt. Jede Art von Mangel kommt vor (`checkliste_deckt_alle_maengel`). Zu jeder Zeile gehört ein benannter Satz mit einem
Gegenbeispiel, das die Folge für den Vorsteuerabzug festhält.

<!-- ABSCHNITT bericht_2 -->
Die Musterrechnung besteht beide Prüfungen: Teil A (UStG) ohne Mangel, der Empfänger kann 200 Euro Vorsteuer abziehen; Teil B
(UGB) mit allen Angaben des § 14 Abs 1.

<!-- ABSCHNITT bericht_3 -->
Drei Pflichtangaben fehlen (lit a, lit c, lit g). Das UStG meldet drei Mängel in der Reihenfolge des Gesetzes, und der Empfänger
kann im Modell keine Vorsteuer abziehen. Teil B bleibt in Ordnung: Die Firmenbuchangaben stehen auf dem Papier.

<!-- ABSCHNITT bericht_4 -->
Die Gegenprobe: Die Rechnung ist nach dem UStG in Ordnung, die Firmenbuchnummer fehlt. Teil B meldet die fehlende Angabe und die
Folge nach § 14 Abs 5 UGB (Zwangsstrafe des Firmenbuchgerichts, bei einer Gesellschaft gegen die Mitglieder des vertretungsbefugten
Organs); der Vorsteuerabzug im Teil A bleibt unberührt (Satz `gegenbeispiel_firmenbuchnummer`). Ob eine Rechnung überhaupt ein
„Geschäftsbrief“ im Sinn des § 14 ist und ob ein Rechnungsformular ein Vordruck nach Abs 4 ist, sagt der Text nicht; das Modell entscheidet beide Wertungen ausdrücklich (Lesart, Rechtsprechung gesucht, keine gefunden); mit `offen` wäre das Ergebnis offen.

<!-- ABSCHNITT bericht_5 -->
Bis einschließlich 400 Euro genügen die Angaben des Abs 6: Der Beleg über 300 Euro hat weder Nummer noch Empfänger noch
gesonderten Steuerbetrag und ist trotzdem in Ordnung. Die Checkliste oben zeigt in der Zeile „Kleinbetrag“, welche Angaben
bleiben.

<!-- ABSCHNITT bericht_6 -->
Bei Steuerschuld des Empfängers (hier eine Bauleistung über 8 000 Euro) verlangt Abs 1a die UID des Empfängers ohne Betragsgrenze.
Fehlt sie, meldet die Prüfung den Mangel; der Vorsteuerabzug aus der geschuldeten Steuer bleibt im Modell möglich, weil bei Reverse
Charge keine ordnungsgemäße Rechnung als Voraussetzung gilt (§ 12 Abs 1 Z 3 UStG, im Modul `UStG.Vorsteuer`).

<!-- ABSCHNITT nachwort -->
## 4. Was sich ändern lässt

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Rechnung` importiert, `muster` mit `{ muster with … }` abwandelt (etwa
`leistungsdatum := false`) und `bericht` aufruft. Die Sätze am Ende von `Pruefungen/Rechnung.lean` gelten dagegen für **jeden**
Fall, den sie nennen, etwa dass die Checkliste jede Art von Mangel enthält (`checkliste_deckt_alle_maengel`).
