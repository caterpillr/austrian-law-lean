# Review: KapitalertragsteuerAbfuhrAllaussagen und Fragen/KapitalertragsteuerAbfuhr (§ 96 EStG 1988)

Geprüft: `AustrianLawLean/EStG/KapitalertragsteuerAbfuhrAllaussagen.lean`, `AustrianLawLean/Fragen/KapitalertragsteuerAbfuhr.lean` gegen das unveränderte Ausgangsmodul `EStG.KapitalertragsteuerAbfuhr`. Beide Module bauen mit `--wfail`. Zahlen nachgerechnet: lit d und Z 2: Schranke 43 (31. 1. 2027 bis 15. 3. 2027, Februar mit 28 Tagen) und 76 (1. 12. 2026 bis 15. 2. 2027; ebenso 1. Juli) sind richtig und scharf, andere Monate liegen dazwischen. lit c und Z 3: 46 (31. 12.) und 411 (1. 1. 2028 bis 15. 2. 2029, 366 + 45) richtig, und scharf. Verschiebung wird im Kopf und in den Fragen als Annahme genannt.

## Klasse 1 (Aussage falsch oder durch den Beweis nicht gedeckt)

Keine.

## Klasse 2 (Prosa verweist auf Beweise, die es nicht gibt; Lücke zwischen Behauptung und Satz)

* **Kopf, Befunde, Zeile „Anmeldung“:** `anmeldung_begruendung_gdw` und `anmeldung_verspaetet_gdw` gibt es nicht. Vorhanden sind `anmeldung_ohne_maengel_gdw` und `anmeldung_maengel_einzeln` (dieser ist drei Äquivalenzen in einem Satz, Name ohne `_gdw`). Die Namen stehen in Code-Schrift und scheitern bei der Auflösung der Namen im Bau.
* **Kopf, Befunde, Zeile „Vorauszahlung und Rest“:** `vorauszahlung_mono`, `rest_mono` und `rest_zehntel` gibt es nicht. Vorhanden sind `vorauszahlung_rest_mono` und `vorauszahlung_plus_rest` (der zweite Teil `restzahlung s = (s + 9) / 10` ist dort enthalten).
* **`termin_jahresende_tage_scharf`:** Der Satz behauptet nach Docstring und Befund, dass die Schranken 46 und 411 vom Termin nach lit c bzw. Z 3 „erreicht“ werden, beweist aber nur eine Gleichung über `toTag` zweier Konstanten, ohne `abfuhrTermin`. Anders als `termin_litd_tage_scharf` ist die Verbindung zum Modell (`abfuhrTermin .zinsenBeschraenkt ⟨2026, 12, 31⟩ = some ⟨2027, 2, 15⟩`, ebenso `.krypto`, und für 2028 / 2029) nicht im Satz; ein Mutant, der den Termin ändert, bricht ihn nicht.

## Klasse 3 (Ungenauigkeit, die ein Leser falsch verstehen kann)

* **Frage `frage_rest_bleibt`:** Die Antwort nennt nur die Abrundung der Vorauszahlung als Annahme. Dass der Rest als „Jahressteuer minus Vorauszahlung“ gerechnet wird, ist eine Lesart (`restzahlung`; der Text sagt „die restliche Kapitalertragsteuer“, und das kann auch die tatsächlich einbehaltene Steuer abzüglich der Vorauszahlung meinen). Der Kopf nennt das, die Frage nicht. Ein Satz „Ja“ ohne diese Lesart liest sich wie Gesetzesinhalt.
* **Frage `frage_mehr_als_sechs_wochen`:** Die Frage spricht allgemein von der Bank „nach dem Einbehalten“; der Satz gilt nur für lit d und Z 2 (lit a: sieben Tage, lit b: zwei andere Termine). Die Antwort „Ja“ steht vor der Einschränkung; die Frage sollte die Ertragsart nennen (Derivate und Wertsteigerungen, Z 2).
* **Befund „Termine der Vorauszahlung … nach den Stichtagen der Werte“ und `stichtage_vor_vorauszahlung`:** Es gibt nur zwei Stichtage (Zinssatz, Zinsaufwand); der Bestand hat keinen (`stichtag j .bestand = none`). „Der Werte“ sagt zu viel; besser „der beiden Werte mit Stichtag“.
* **Befunde, Zeile „Schätzung der Jahressteuer“:** Das fettgedruckte Ergebnis steht ohne den Hinweis „Lesart“; er folgt erst im Text. Überschrift und Text sollten dieselbe Lesart nennen.
* **Befunde, „Der Termin hängt nur vom Monat ab“:** Nur `termin_litd_ein_monat_nach_101` beweist das Unabhängigsein vom Tag in seiner Form (alle `t`); `termin_litd_fuenfzehnter` beweist Tag 15 und den Monatsindex, woraus es folgt. Der Name `termin_litd_fuenfzehnter` trägt die Aussage; passt, aber die Behauptung stützt sich auf den anderen Satz mit. Kein Fehler, nur der Verweis im Befund sollte beide nennen.
* **Kopf, Befunde: „um 15 %“ in „…“:** Der Gesetzeswortlaut ist „um 15% zu erhöhen“ (ohne Leerzeichen); die Form „…“ ist dem Wortlaut vorbehalten. Besser ‚um 15 %‘ oder wörtlich „um 15%“.
* **`termin_lita_sieben_tage` und `termin_mono`, die Beispiele (`example`):** Beide beweisen nur `toTag` auf Konstanten (`toTag ⟨2027, 3, 17⟩ = toTag ⟨2027, 3, 10⟩ + 7` bzw. `toTag ⟨2027, 3, 7⟩ ≤ toTag ⟨2027, 3, 8⟩`), nicht den Termin des Modells. Der Docstring zu `termin_mono` nennt „lit a: die Termine sind der 7. und der 8. März“, das Beispiel zeigt aber `abfuhrTermin` nicht. Als Nicht-Leerheits-Beispiel wertlos; besser `abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter ⟨2027, 2, 28⟩ = some ⟨2027, 3, 7⟩`.

## Klasse 4 (Form, Hausstil)

* **Ausweisung:** `vorauszahlung_plus_rest`, `rest_positiv`, `vorauszahlung_rest_mono` entfalten nur die Definitionen `vorauszahlung` und `restzahlung` (Beweis `unfold … omega`); echte Rechenaussagen, aber der Rest ist eine in diesem Modul eingeführte Lesart. Die Sätze sind nicht als „ausgewiesen“ gekennzeichnet; ihr Wert liegt in der Rechnung (Rundung), nicht in einer Gesetzesaussage. Im Docstring sagen, dass sie aus der Lesart folgen. Der Teil `stichtage_vor_vorauszahlung` (ersten drei Konjunkte) rechnet Konstanten aus; nur der letzte ist als „ausgewiesen“ gekennzeichnet.
* **Mutationstest im Kopf:** „14 Mutanten von Hand, 13 getötet, einer überlebte“ ist nicht nachprüfbar (Mutanten nicht abgelegt). Sachlich in Ordnung, aber ohne Liste nicht reproduzierbar; Hinweis, wo `tools/mutiere.py` mit den Sätzen des neuen Moduls als `--saetze-in` zu verwenden wäre, würde helfen.
* **Frage `frage_lit_d_gegen_101`:** Der Beweis zeigt `abfuhrMonat 2026 11 = (2026, 12)`; „bis 15. Dezember 2026“ folgt aus dem Docstring von `abfuhrMonat` („Jahr und Monat, in dem der 15. liegt“), nicht aus dem Satz. Das ist der gewollte Vergleichsmaßstab, sollte in der Frage so benannt sein.

## Geprüft ohne Beanstandung

* Alle Allquantoren tragen ihre Voraussetzungen (gültiger Tag, ab 2000) im Satz und im Befund. `_gdw`-Namen (`anmeldung_ohne_maengel_gdw`, `bescheinigungspflicht_entfaellt_gdw`) sind echte Äquivalenzen. „nie früher als sechs Wochen und einen Tag“ stimmt für 43 Tage.
* Rundung nach unten der Vorauszahlung, Rest als Lesart und rechnerische Termine ohne Verschiebung sind im Kopf und in den Befunden gekennzeichnet; Fragen nennen die Verschiebung als Annahme. Der Gegenfall „bei Aufrundung wäre der Rest bei einem Cent null“ stimmt (0,9 Cent aufgerundet = 1).
* Antworten Nein/Ja der Fragen stimmen mit Modell und Wortlaut von Z 1 lit d und Z 2 überein (Termin 15. des übernächsten Monats).
* `termin_z2_wie_litd`, `aufschlag_gleich`, `bescheinigungspflicht_entfaellt_gdw` sind als „ausgewiesen“ gekennzeichnet.

## Gesamturteil

Inhaltlich richtig und scharf (Schranken 43/76 und 46/411 nachgerechnet, Beispiele erreichen sie), keine Klasse-1-Fehler. Vor dem Merge beheben: die nicht vorhandenen Satznamen im Kopf (Klasse 2, sonst bricht der Namensbau), `termin_jahresende_tage_scharf` an `abfuhrTermin` binden, Fragen um die Lesart des Rests und die Ertragsart ergänzen. Der Rest ist Politur.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: Satznamen `anmeldung_begruendung_gdw`, `anmeldung_verspaetet_gdw` im Kopf | ersetzt durch `anmeldung_maengel_einzeln` |
| Klasse 2: `vorauszahlung_mono`, `rest_mono`, `rest_zehntel` im Kopf | ersetzt durch `vorauszahlung_rest_mono`, `vorauszahlung_plus_rest`; als ausgewiesen gekennzeichnet |
| Klasse 2: `termin_jahresende_tage_scharf` ohne `abfuhrTermin` | an `abfuhrTermin .zinsenBeschraenkt` und `.krypto` gebunden |
| Klasse 3: `frage_rest_bleibt` nennt die Lesart `restzahlung` nicht | ergänzt |
| Klasse 3: `frage_mehr_als_sechs_wochen` ohne Ertragsart | Ertragsart (Z 2, ebenso lit d; lit a eine Woche) in die Frage aufgenommen |
| Klasse 3: Bestand hat keinen Stichtag | Befund angepasst |
| Klasse 3: Lesart nicht in der Überschrift der Jahressteuer-Zeile | Überschrift ergänzt |
| Klasse 3: „um 15 %“ in „…“ | als eigene Wörter ohne Anführung |
| Klasse 3: `example`s ohne `abfuhrTermin` | an `abfuhrTermin` gebunden |
| Klasse 4: nicht als ausgewiesen gekennzeichnet | Docstrings ergänzt |
| Klasse 4: Mutationstest nicht reproduzierbar | bleibt: im Modulkopf als Handprüfung beschrieben, Mutanten nicht abgelegt |
| Klasse 4: `frage_lit_d_gegen_101` | unverändert; der Satz zeigt `abfuhrMonat`, der Termin steht im ersten Konjunkt |
