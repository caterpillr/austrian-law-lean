<!-- ABSCHNITT einleitung -->
Ist dieser Kaufvertrag gültig, und reicht er für das Grundbuch?

<!-- ABSCHNITT gesetze -->
Die Prüfung ist zweistufig: **Stufe 1** prüft den Kaufvertrag als zivilrechtlichen Titel (ABGB §§ 1053–1055), **Stufe 2** prüft die Voraussetzungen für die Einverleibung im Grundbuch (GBG §§ 26, 27, 31, 32, 33; einschlägig sind OGH RS0010950 und RS0060642). Ein unbeglaubigter Vertrag kann als Titel gültig sein, taugt aber nicht für die Verbücherung.

Nicht geprüft werden der Nutzwert und die weiteren Regeln des Wohnungseigentums (WEG), die Treuhandabwicklung über Notar oder Rechtsanwalt, Grunderwerbsteuer und Eintragungsgebühr sowie die Genehmigungen nach dem Grundverkehrsrecht. Den Wohnungseigentumsvertrag selbst, mit den Klauseln zu Kurzzeitvermietung, Satellitenantenne, Balkonkraftwerk und Klimagerät, prüft die Seite [Wohnungseigentumsvertrag](ausprobieren/wohnungseigentumsvertrag.html).

<!-- ABSCHNITT formular_text -->
Ein Entwurf ohne Ort und Datum, ohne Beglaubigung und ohne Aufsandungserklärung (die Zustimmung des Verkäufers zur Eintragung):

<!-- ABSCHNITT lean_text -->
Geprüft wird dieser Wert (`Entwurf`). `formularText` erzeugt die lesbare Fassung oben direkt aus den Feldern von `beispielEntwurf`. Zusammen mit `entwurfWeitereMaengel` zeigt er neun der zehn Grundbuch-Mängel (Satz `entwuerfe_neun_gbg_maengelarten`); der zehnte, `.rechtsgrund` (§ 26 Abs 2 GBG), ist im Prüfer nicht erreichbar, weil ein ungültiger Kaufvertrag schon in Stufe 1 endet (Satz `rechtsgrund_im_pruefer_nie_gemeldet`). Die vier Gründe, aus denen der Kaufvertrag ungültig ist, zeigen `entwurfPreisUnbestimmt`, `entwurfNichtInGeld`, `entwurfPreisGesetzwidrig` und `entwurfSonstigerMangel` (Satz `entwuerfe_stufe1_alle_gruende`).

<!-- ABSCHNITT bericht_1 -->
Der Vertrag ist gültig, die Käuferin oder der Käufer kann also die Wohnung verlangen. Für das Grundbuch fehlen aber Ort und Datum, Beglaubigung und Aufsandungserklärung.

<!-- ABSCHNITT bericht_2 -->
Der Muster-Kaufvertrag mit allen Pflichtinhalten, Aufsandungserklärung und notarieller Beglaubigung samt Geburtsdatum im Vermerk: verbücherungsfähig.

<!-- ABSCHNITT bericht_3 -->
Die übrigen sechs Grundbuch-Mängel in einem Entwurf: Form, sichtbare Mängel, Lesbarkeit, fehlendes Geburtsdatum des Käufers, fehlende Liegenschaftsbezeichnung und Beglaubigungsvermerk ohne Geburtsdatum.

<!-- ABSCHNITT bericht_4 -->
Stufe 1 greift vor Stufe 2: Bei unbestimmtem Kaufpreis ist schon der Kaufvertrag als Titel ungültig (§ 1054 Satz 2 ABGB).

<!-- ABSCHNITT bericht_5 -->
Stufe 1 bei einem Kaufpreis, der nicht in Geld besteht: Als Kauf ist der Vertrag dann nicht gültig (§ 1054 Satz 2 ABGB). Ob ein Tausch oder ein gemischter Vertrag nach § 1055 ABGB vorliegt, prüft das Modell nicht; der Bericht sagt deshalb nur, dass der Vertrag als Kauf nicht verbücherbar ist.

<!-- ABSCHNITT bericht_6 -->
Stufe 1 bei gesetzwidrigem Kaufpreis (§ 1054 Satz 2 ABGB).

<!-- ABSCHNITT bericht_7 -->
Stufe 1 bei einem sonstigen Mangel nach den Regeln über Verträge, etwa fehlende Geschäftsfähigkeit (§ 1054 Satz 1 ABGB).

<!-- ABSCHNITT nachwort -->
### Selbst ändern

Man legt eine Datei an, die `AustrianLawLean.Pruefungen.Wohnungskaufvertrag` importiert, `musterKaufvertrag` mit `{ musterKaufvertrag with … }` abwandelt und `bericht` aufruft. Der Satz `ohne_aufsandung_nie_verbuecherungsfaehig` gilt für jeden Entwurf.
