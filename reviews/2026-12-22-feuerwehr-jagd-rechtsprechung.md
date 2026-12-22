# Semantische Prüfung: Feuerwehr- und Jagdgesetze, Nacharbeit Rechtsprechung (22. 12. 2026)

Geprüft: die Änderungen an `WrFwG`, `TirLFG`, `SbgFwG`, `BgldFwG`, `SbgJagdG`, `KtnJG`, `WrJagdG`, `Fragen/Feuerwehr.lean`,
`Fragen/Jagdgesetze.lean` und `Faelle/Feuerwehreinsatz.lean`. Aussagen zu Entscheidungen wurden mit den gespeicherten RIS-Seiten
verglichen, der Normtext mit dem Zwischenspeicher. Es wurde nichts neu vom RIS geholt, kein Gesamtbau und kein Code geändert.

## Ergebnis

Gerichte, Geschäftszahlen, Daten und ECLI stimmen mit den gespeicherten Seiten überein. Die wörtlichen Zitate in »…« aus 83/05/0009
stehen so auf der Seite. Die geänderten Sätze (`ersatz_alle_dann_ausrueckung`, `ersatz_verschulden_sonstige_nein`,
`ersatz_beispiele`, `aufnahme_nach_reservealter`, `pruefung_abzusehen`, `keller_kosten`) sagen, was ihre Docstrings sagen.
`ersatzMoeglich` reicht so weit wie der Rechtssatz: Er beschränkt nur den Ersatz wegen Verschuldens auf die Fälle des § 15 Abs 2,
der Missbrauch bleibt unberührt. Klasse 1 wurde nicht gefunden. Unter den gespeicherten Entscheidungen widerspricht keine einer
modellierten Antwort mit `offen` oder `nein`.

## Klasse 2: sachliche Widersprüche

1. **`KtnJG/Jagdkarte.lean`, Dateikopf „Rechtsprechung“, zu 2011/03/0067 (X02, X03): der Rechtssatz ist verkürzt und dadurch
   schief.** Kopf: „den Fällen des § 38 Abs 1 lit i und j fehlt eine zeitliche Befristung“. Der Rechtssatz X03 sagt, dem
   waffenrechtlichen **Bescheid** fehle eine „unmittelbare zeitliche Befristung“, und fährt fort: »Dies bedeutet aber nicht etwa, dass
   einer einst ausgesprochenen Entziehung keine zeitlichen Grenzen gesetzt wären«. Er lässt eine neue Antragstellung nach
   Wohlverhalten zu und nennt mehr als fünf Jahre als regelmäßig wesentliche Änderung. Der Kopf lässt das Gegenteil erwarten.
   Vorschlag: „unmittelbar“ ergänzen und die zeitlichen Grenzen nennen.

2. **`KtnJG/Jagdkarte.lean`, derselbe Abschnitt: falsches Feld.** Zweimal steht, lit j bzw. lit i und j seien „Teil der Tatsache
   `ausgeschlossenNach38`“. Dieses Feld gehört zur Struktur `Gast` (Jagdgastkarte). Für die Jagdkarte, um die es in den
   Entscheidungen geht, ist es `Bewerber.ausschliessungFakten` (lit d, e, g bis j).

3. **`Faelle/Feuerwehreinsatz.lean`, „Nicht modelliert“:** „Gerichtsentscheidungen zu den Bestimmungen fanden sich nicht (siehe die
   Köpfe der Module).“ Das ist nach dieser Änderung falsch: `WrFwG/Betrieb.lean` führt Entscheidungen zu § 15 W-FWG, und derselbe
   Fall zitiert VwGH 83/05/0009.

## Klasse 3: überzogene oder nicht vollständig belegte Aussagen

4. **`WrFwG/Betrieb.lean`, `ersatzMoeglich` und „Spannungen“:** Die Regel von 1984 ist als harte Regel verdrahtet
   (`.sonstige` gibt beim Verschulden `.nein`). Das ist vertretbar, weil der Rechtssatz eindeutig ist und seine Aufzählung zu § 15
   Abs 2 zum geltenden Text passt. Ob § 15 Abs 2 und 4 damals gleich lauteten, ist aber nicht geprüft; der Kopf sagt nur „in der
   damaligen Fassung“. Außerdem fehlt der im Format der Spannungen verlangte Satz, der den Unterschied an einem Beispiel zeigt:
   Die Wortlaut-Lesart ist nirgends gerechnet. Vorschlag: „Wortlautvergleich mit der Fassung von 1984 nicht erfolgt“ ergänzen und
   eine kleine Wortlaut-Funktion mit `wortlaut ≠ modell` für `.sonstige` beisteuern.

5. **`SbgJagdG/Jagdkarte.lean`, „Rechtsprechung“, 86/03/0171:** Die Entscheidung stammt vom 21. 1. 1987 und kann nicht zum
   Jagdgesetz 1993 ergangen sein. Der Kopf ordnet sie ohne Hinweis § 42 Abs 2 Z 4 JG 1993 zu. Vorschlag: „zur früheren Rechtslage;
   § 42 Abs 2 Z 4 sagt heute Entsprechendes“.

6. **`KtnJG/Jagdkarte.lean`, 2003/03/0035:** „Ein Kursbesuch ohne Nachweis der Jagdprüfung und eine Tiroler Jagdkarte genügen
   angesichts der anderen Voraussetzungen in Kärnten nicht“ zieht zwei Rechtssätze zusammen. Die „anderen Voraussetzungen“ nennt
   X03 nur für die Tiroler Jagdkarte. X02 sagt, es wäre am Beschwerdeführer gelegen, das verlangte Prüfungszeugnis vorzulegen.
   Vorschlag: beide Sätze trennen.

## Klasse 4: kleinere Unschärfen

7. **`KtnJG/Jagdkarte.lean`, `pruefung_abzusehen`:** Das Beispiel ist 50 Jahre alt und soll vor Inkrafttreten des Gesetzes von 1978
   eine Jahresjagdkarte besessen haben. Das ist heute nicht möglich. Vorschlag: Alter 75.

8. **`WrFwG/Betrieb.lean`, `ersatzMoeglich`:** Dass Verschulden auch bei `befreiungZwangslage`, `andererNotstand` und
   `leichenbergung` Ersatz tragen kann, hält kein Satz fest; nur `brand` ist belegt. Eine Mutation, die etwa `leichenbergung` auf
   `.nein` setzt, überlebt voraussichtlich (nicht gelaufen). Vorschlag:
   `h ≠ .sonstige → ersatzMoeglich h .alleKosten .ja m = .ja`. Ebenso fehlt ein Beispiel für `.sonstige`, `.ausrueckung`,
   Missbrauch `.ja`.

9. **`WrFwG/Betrieb.lean`, `ersatzMoeglich`:** Nach dem Kopf (0925/66) meint die Eingabe `vorsatzOderGrobeFahrlaessigkeit` auch die
   festgestellte Verursachung. Das steht nicht im Docstring der Funktion, und der Name sagt es nicht.

10. **`Fragen/Feuerwehr.lean`, `frage_wien_anzeige` und `frage_wien_hoechstalter`:** Die Antworten beginnen mit „Offen nach dem
    Wortlaut“, die Sätze liefern feste Werte nach der gewählten Lesart. Die Lesart wird genannt, die Gegenlesart aber nicht
    gerechnet.

11. **`BgldFwG/Kosten.lean`, „Rechtsprechung“:** Gespeichert sind zwei Rechtssätze VwGH 12. 12. 2013, 2012/06/0172, zum Bgld.
    Feuerwehrgesetz 1994 (Kostenersatz als zivilrechtlicher Anspruch). Der Kopf nennt sie nicht. Sie widersprechen dem Modell nicht
    (§ 64 Abs 6 des geltenden Gesetzes sieht einen Bescheid vor), ein Hinweis zur Vorgängerregel wäre aber nützlich.

12. **`SbgJagdG/Jagdkarte.lean`, „Nicht modelliert“:** Der neue Punkt zu § 44 Abs 2 steht mitten im Punkt zu § 48; der Satz zur
    Vorlaufzeit des § 48 Abs 3 hängt nun am Punkt zu § 44.

13. **`SbgFwG/Kosten.lean`, „Nicht modelliert“:** „§ 39 Abs 2“ steht jetzt doppelt.

14. **Befunde-Überschriften ohne Satznamen:** Nach dem Streichen der Namen blieb ein Leerzeichen vor dem Doppelpunkt
    (`SbgFwG/Mitglieder.lean` „Ein Zug hat 22 Personen :“, `TirLFG/Kosten.lean`, `WrFwG/Mitglieder.lean` „Austritt :“,
    `SbgJagdG/Jagdkarte.lean` „Zwei Geltungsarten :“, `WrJagdG/Jagdkarte.lean` „Gastkarte nur zwei Wochen :“).

15. **`WrJagdG/Jagdkarte.lean`, Befund „Gastkarte: nur die beiden Wege“:** „nur“ sagt mehr als `gast_ohne_berechtigung`, das für
    andere Personen `none` liefert. Der Fließtext darunter sagt es richtig. Vorschlag: „Gastkarte: zwei Berechtigungswege“, wie bei
    Kärnten.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Kopf von `KtnJG/Jagdkarte` berichtigt: „unmittelbare“ Befristung, zeitliche Grenzen genannt. |
| 2 | Feld `ausschliessungFakten` genannt. |
| 3 | Satz im Fall angepasst. |
| 4 | Vergleich mit der Fassung von 1984 als nicht geprüft vermerkt; `ersatzNachWortlaut`, `wortlaut_ne_modell`. |
| 5 | Als Entscheidung zur früheren Rechtslage gekennzeichnet. |
| 6 | Die beiden Rechtssätze getrennt wiedergegeben. |
| 7 | Beispiel mit 75 Jahren. |
| 8 | `ersatz_verschulden_abs2_ja` mit Beispiel. |
| 9 | Im Docstring ergänzt. |
| 10 | Nicht geändert: Die Lesart steht in Antwort und Modul, die Antwort beginnt mit „Offen“. |
| 11 | Hinweis zur Vorgängerregel im Kopf von `BgldFwG/Kosten`. |
| 12, 13, 14, 15 | Behoben. |
