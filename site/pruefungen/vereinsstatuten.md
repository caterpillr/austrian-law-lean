<!-- ABSCHNITT einleitung -->
Kann ein Verein mit diesen Statuten gegründet werden?

<!-- ABSCHNITT gesetze -->
Die Prüfung hat zwei Stufen. **Vollständigkeit:** Sind alle elf Pflichtpunkte des § 3 Abs 2 VerG 2002 da? **Rechtskonformität:** Widerspricht etwas den §§ 1, 4, 5, 6, 8 und 21 VerG 2002 oder der Rechtsprechung (OGH RS0134379, RS0094154, RS0121457, RS0122426)?

<!-- ABSCHNITT formular_text -->
Die Gründer eines Schachvereins in München haben einen Entwurf geschrieben. Er enthält typische Fehler:

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Statuten`), und der Entwurfstext oben entsteht direkt daraus über `formularText`: Jedes Feld, das `pruefe` liest, kommt im Text vor, und der Satz `rechtswegArt_unzulaessig` hält fest, dass der Text die Rechtswegklausel genau dann als unzulässig ausgeschlossen einordnet, wenn `pruefeSchlichtung` den entsprechenden Mangel meldet. `beispielEntwurf`
ist `wsdvStatuten` mit den Fehlern aus dem Text; `entwurfObmann` hat nur einen Fehler; `entwurfWeitere` und `entwurfLeer` führen die übrigen Mängel vor. Wo ein Pflichtpunkt fehlt (`none`, hier § 10 Auflösung), meldet der Text dies ausdrücklich.

<!-- ABSCHNITT bericht_1 -->
Neun Mängel: Die Auflösung ist nicht geregelt, und acht Klauseln sind unzulässig. Zwei davon ergeben sich erst aus der Rechtsprechung (Mitgliederversammlung als Schlichtungsstelle, Ausschluss des Rechtswegs ohne Schiedsgericht).

<!-- ABSCHNITT bericht_2 -->
Die zulässigen Musterstatuten des „Wiener Schach- und Denksportvereins (WSDV)“: weder bei der Vollständigkeit noch bei der
Rechtskonformität ein Mangel.

<!-- ABSCHNITT bericht_3 -->
Ein einzelner Fehler: Die Statuten lassen den Obmann die Schlichter allein bestellen. Im Modell ist das ein Mangel: Nach
OGH RS0094154 verstößt eine solche einseitige Besetzung gegen Art 6 EMRK und ist nach § 879 Abs 1 ABGB nichtig (dort hatte
der Obmann zwei der Schiedsrichter zu benennen).

<!-- ABSCHNITT bericht_4 -->
Ein zweiter Entwurf mit den elf Mängeln der Rechtskonformität, die der erste nicht hat.

<!-- ABSCHNITT bericht_5 -->
Ein leerer Entwurf: Alle elf Pflichtpunkte des § 3 Abs 2 VerG fehlen.

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Vereinsstatuten` importiert, `wsdvStatuten` mit
`{ wsdvStatuten with … }` abwandelt und `bericht` aufruft. Die Sätze am Ende von `Pruefungen/Vereinsstatuten.lean` gelten
dagegen für **jeden** Entwurf, etwa dass kein Entwurf zulässig ist, dem auch nur einer der elf Pflichtpunkte fehlt
(`fehlender_pflichtpunkt_nie_zulaessig`).
