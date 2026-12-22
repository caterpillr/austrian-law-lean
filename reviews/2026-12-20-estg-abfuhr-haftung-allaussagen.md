Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Allaussagen zu §§ 79 bis 82a EStG 1988 (Abfuhr, Haftung, Bauleistungen)

Geprüft: `AustrianLawLean/EStG/AbfuhrHaftungAllaussagen.lean` und `AustrianLawLean/Fragen/AbfuhrHaftungAllaussagen.lean` gegen `AustrianLawLean/EStG/AbfuhrHaftung.lean` (Definitionen, Wortlaut-Zitate im Kopf, Rechtssätze RS0030848, RS0115086, RS0123007). Nur Repository gelesen, kein RIS-Abruf, nichts gebaut, nichts am Code geändert. Die Zitate wurden nur gegen den Kopf des Ausgangsmoduls gelesen.

## Gesamtbild

Die Sätze selbst stimmen: Ich habe jede Aussage gegen die Definitionen nachvollzogen (Richtung der Ungleichungen, Rundung, Randfälle) und finde keine verdrehte Ungleichung. Die Fehler liegen in der Prosa um die Sätze herum (zwei falsche Angaben im Kopf und im Docstring) und in zwei Fragen, deren Antwort weiter reicht als der Fragensatz.

Von Hand nachgerechnet, alle richtig:
* Fälligkeit: Ende Mai plus 15 Tage ist der 15. Juni; 29. 2. 2028 plus 15 Tage ist der 15. 3. 2028; 15. 12. 2026 liegt vor 15. 1. 2027.
* `einbehaltungsmonat`: 15. 1. 2027 regelmäßig für den Vormonat gibt (2026, 12), der 16. 1. gibt (2027, 1), ohne Regelmäßigkeit (2027, 1); 15. 5. 2026 gibt Fälligkeit 15. 5. 2026 (am selben Tag, `le` wahr), 16. 5. nicht.
* Vorjahresbezüge: 15. 1. `none`, 16. 1. und 15. 2. `some`, 16. 2. und 1. 3. `none`.
* Betriebsstätte: 1. 2. bis 1. 3. 2027 (28 Tage Abstand, Februar hat 28 Tage) `true`; 1. 1. bis 31. 1. (30 Tage) `false`.
* Höchstbetrag: 19·5/100 = 0, 20·5/100 = 1, 1250·8/100 = 100, 1249·8/100 = 99; Teilung 10 + 10 gibt 0 + 0 gegen 1 bei 20, 50 + 50 gibt 2 + 2 = 4 gegen 5 bei 100.
* Haftung: 3 000 bei Höchstbetrag 5 000 gibt 3 000, 9 000 gibt 5 000 (Bau) bzw. 8 000 (AÜ), Abgaben genau 5 000 gibt 5 000.
* Entfallen: 4 999 gibt `offen`, 5 000 gibt `ja` (Werklohn 100 000); 1 000 Euro sind 100 000 Cent, 5 % sind 5 000 Cent, 49,99 Euro sind 4 999 Cent.
* Aufteilung: 1 001 gibt (800, 201) (20,08 %); `aufteilung_lohnsteueranteil` stimmt: `a = ⌊4b/5⌋` gibt `5a ≤ 4b ≤ 5a + 4` und `b ≤ 5l`.
* `haftbar_machen_gdw` stimmt mit der Kleene-Auswertung von `haftbarMachen` überein; die drei Fälle schöpfen alle Eingaben aus.
* Alle Fragen beginnen mit Ja/Nein/Offen und die Antworten stimmen mit dem Zahlenbeispiel im Fragensatz überein.

## Klasse 1 (verdrehte Ungleichung / falsche Rundungsrichtung)

Keine.

## Klasse 2 (direkte sachliche Widersprüche)

1. **`EStG/AbfuhrHaftungAllaussagen.lean`, Kopf, Zeile 18 (Betriebsstätte): „28 Tage Abstand genügen nicht, 31 genügen immer“.** Der Satz `mehr_als_ein_monat_tage` beweist `toTag bis < toTag von + 28 → mehrAlsEinMonat von bis = false`, also: höchstens 27 Tage Abstand genügen nicht. Bei 28 Tagen Abstand ist nichts bewiesen, und das eigene Beispiel im Docstring und im `example` (1. 2. 2027 bis 1. 3. 2027, 28 Tage Abstand) liefert `true`. Der Kopf widerspricht damit dem Satz und dem Beispiel. Vorschlag: „weniger als 28 Tage Abstand genügen nicht, 31 Tage und mehr genügen immer, dazwischen hängt es vom Monat ab“.

2. **`EStG/AbfuhrHaftungAllaussagen.lean`, `aufteilung_lohnsteueranteil`, Docstring: „um höchstens vier Zehntelcent abgerundet“.** Aus `4 * b ≤ 5 * a + 4` folgt `0,8·b − a ≤ 4/5`, also um höchstens 0,8 Cent (acht Zehntelcent) abgerundet; das Beispiel 1 001 Cent gibt 800,8 gegen 800, also genau 0,8 Cent Rundungsrest. Vier Zehntelcent wäre die halbe Spanne. Vorschlag: „um weniger als einen Cent (höchstens 0,8 Cent)“.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

1. **`Fragen/AbfuhrHaftungAllaussagen.lean`, `frage_haftbarmachung_erinnerung_erfolgreich`: Umkehrschluss „Nein“.** Die Frage lautet „Kann es mich … haftbar machen?“, die Antwort „Nein … verlangt die Haftbarmachung, dass die besondere Erinnerung erfolglos blieb“. Der Wortlaut des § 79 Abs 3 sagt „hat … haftbar zu machen …, wenn …“; das ist eine Pflicht des Finanzamts mit hinreichenden Voraussetzungen, kein „nur wenn“. Der Text schweigt dazu, ob das Finanzamt ohne Erinnerung nicht haften lassen darf (AGENTS.md: Schweigen des Textes ist nicht „nein“; Bedingungswörter genau lesen). Dazu kommt, dass der Rechtssatz RS0115086 im Kopf des Ausgangsmoduls das Haftungsschuldverhältnis nach § 82 an „Nichtabfuhr bei Fälligkeit“ und bescheidmäßige Geltendmachung knüpft, nicht an eine Erinnerung. Der Satz `haftbar_machen_gdw` (Teil 1) beweist nur, dass das Modell `.nein` liefert (die Pflicht nach Abs 3 tritt nicht ein); die Befugnis („kann“) beurteilt es nicht. Gleiches gilt für den Befund im Kopf („Ohne erfolglose Erinnerung ist das Ergebnis `nein`“) und den Docstring von `haftbar_machen_gdw`, die aber ausdrücklich vom Ergebnis des Modells sprechen. Vorschlag für die Frage: „Muss das Finanzamt mich nach § 79 Abs 3 haftbar machen?“ mit der Antwort „Nein, die Voraussetzung des Abs 3 fehlt; ob eine Inanspruchnahme nach § 82 auf anderem Weg zulässig bleibt, sagt Abs 3 nicht, das Modell führt es nicht“, oder Antwort „Offen“ für „kann“.

2. **`Fragen/AbfuhrHaftungAllaussagen.lean`, `frage_haftung_bauleistung_raten`: Antwort „Nein“ trägt über den Satz hinaus.** Gefragt ist, ob der Auftraggeber bei zwei Raten „für mehr Lohnabgaben“ haftet. Der Fragensatz beweist nur: Summe der abgerundeten Höchstbeträge der Raten ≤ Höchstbetrag auf die Summe ≤ Summe + 1. Das betrifft die Höhe der Deckelung, nicht den Umfang der erfassten Abgaben. Nach § 82a Abs 2 Satz 1 und Satz 3 (im Modell `haftungUmfasstAbgabe`) hängt der Umfang vom Monat der Leistung jeder Teilleistung ab: Zahlt der Auftraggeber die zweite Rate erst im Folgemonat, werden Abgaben bis zum 15. des übernächsten Monats erfasst, die bei einmaliger Zahlung nicht erfasst wären. Gegenbeispiel im Modell: `haftungUmfasstAbgabe 2026 5 ⟨2026, 7, 1⟩ = false`, aber `haftungUmfasstAbgabe 2026 6 ⟨2026, 7, 1⟩ = true`. Die Klammer „Die Frage betrifft den Höchstbetrag“ steht erst nach dem Nein, die Frage selbst nennt keinen Höchstbetrag. Außerdem rechnet der Satz mit einer Lesart (je Rate abrunden und die Höchstbeträge addieren), die in den Ausgangsdefinitionen nicht vorkommt: `haftungCent` nimmt den gesamten geleisteten Werklohn, eine Rate gibt es dort nicht; die Lesart steht nur im Docstring von `hoechstbetrag_teilung`, nicht in der Antwort. Vorschlag: Frage auf den Höchstbetrag eingrenzen („Ist die Summe der Höchstbeträge zweier Raten höher als der Höchstbetrag bei einmaliger Zahlung?“), die Lesart nennen und den Zeitpunkt der Raten (gleicher Monat) als Annahme setzen oder die Antwort „Offen“ geben.

3. **`EStG/AbfuhrHaftungAllaussagen.lean`: Rundung der Aufteilung (zugunsten der Lohnsteuer) nicht als Lesart gekennzeichnet.** Der Befund („Der Rest geht an die Lohnsteuer; deren Anteil ist nie kleiner als 20 %“) und der Docstring von `aufteilung_lohnsteueranteil` stellen das als Eigenschaft hin. Im Kopf unter „Lesarten und Annahmen“ steht nur das Abrunden des Höchstbetrags. Das Ausgangsmodul führt unter „Spannungen“ ausdrücklich: „Die Rundung der 80 % und 20 % sagt der Text nicht; das Modell rundet den ersten Teil ab und gibt den Rest dem zweiten.“ Rundete man den ASVG-Anteil auf, wäre der Lohnsteueranteil kleiner als 20 % (1 001 Cent: 801 und 200). Der Satz „nie kleiner als 20 %“ gilt also nur in der Lesart. Vorschlag: im Kopf als Lesart (2) nennen und im Befund „im Modell (Rest an die Lohnsteuer)“ ergänzen.

4. **`EStG/AbfuhrHaftungAllaussagen.lean`, `mehr_als_ein_monat_tage`: Zählweise nicht als Lesart genannt.** Die Schwellen (28 und 31 Tage) und das Beispiel „1. 2. bis 1. 3. 2027: ja“ gelten nur, weil das Modell beide Tage mitzählt (`mehrAlsEinMonat`: `plusMonate von 1 ≤ bis`). Das Ausgangsmodul führt das unter „Spannungen“ als Wortlautfrage („ob der letzte Tag mitzählt, sagt der Text nicht“). Zählte der letzte Tag nicht mit, wäre 1. 2. bis 1. 3. genau ein Monat, also „nein“. Der Kopf nennt die Zählweise unter „Lesarten und Annahmen“ nicht, und das Beispiel steht als Tatsache da. Vorschlag: im Kopf als Lesart und im Docstring „im Modell (beide Tage zählen)“.

## Klasse 4 (kleinere Unschärfen)

1. **`EStG/AbfuhrHaftungAllaussagen.lean`, Abschnittstitel Zeile 58 und Kopf, Zeile 11: „§ 80 Abs 1 Satz 2“.** Es gibt keinen Satz über `anmeldungFrist` (nur über `abfuhrFaelligkeit`). Die Gleichheit beider ist Definition (`anmeldungFrist` ist `fuenfzehnterDesFolgemonats`). Entweder `anmeldungFrist` einbeziehen (z. B. `anmeldungFrist j m = abfuhrFaelligkeit j m`, als Entfaltung ausgewiesen) oder den Verweis auf § 80 streichen.

2. **`haftbar_machen_gdw`: Name `_gdw` ohne Äquivalenz.** Der Satz ist eine Konjunktion dreier Implikationen (die zusammen alle Eingaben abdecken). AGENTS.md: `…_gdw` nur bei einer Äquivalenz. Vorschlag: `haftbar_machen_faelle` oder die Fallunterscheidung als `↔` formulieren. Der Beweis (`cases … <;> decide`) ist außerdem eine ausgewiesene Tabelle der Definition und wäre im Docstring als solche zu kennzeichnen.

3. **Entfaltungssätze nicht als „ausgewiesen“ gekennzeichnet.** `anmeldung_nicht_angefordert_gdw`, `haftung_geltend_machbar_gdw`, `aufteilung_none_gdw`, `haftungsbetrag_gdw`, `schuld_nach_haftungsbetrag`, `verrechnung_summe` und `faelligkeit_gueltig` entfalten im Kern eine Definition (`unfold`/`omega`/`cases … simp`). Die ersten drei stehen ohne Hinweis. Keiner steht in Befund oder Modultabelle (richtig so), aber AGENTS.md verlangt die Kennzeichnung im Docstring. Auch `haftung_entfaellt_gdw` (Teil 1) und `haftung_geltend_machbar_gdw` sind Entfaltungen, tragen aber mit „nie `nein`“ eine echte Aussage; das genügt, sollte im Docstring stehen.

4. **Satznamen nicht projektweit eindeutig.** `haftung_hoechstens` (auch in `ABGB/BuergschaftVertrag.lean`) und `verrechnung_summe` (auch in `EStG/Mitunternehmerverluste.lean`, `EStG/Einkunftsarten.lean`) kommen in anderen Namensräumen vor; AGENTS.md verlangt eindeutige Satznamen im ganzen Projekt. Vorschlag: `abfuhr_haftung_hoechstens`, `lohnabgaben_verrechnung_summe` o. Ä.

5. **Hausstil: Zitatform.** Zeile 234 (`mehr_als_ein_monat_tage`): `„mehr als einen Monat“` steht in „…“, der Wortlaut des § 81 ist „mehr als einem Monat“ (Dativ); das Gate prüft „…“ gegen den Normtext und wird es als Fehlzitat melden. Entweder den Wortlaut („für die Dauer von mehr als einem Monat“) übernehmen oder ‚…‘ verwenden.

6. **Befund „Teilung“ ohne „in zwei“.** Kopf (Zeile 19–20) und Befund zu § 82a sagen „die Teilung des Werklohns ändert ihn um höchstens einen Cent“. Bewiesen ist es für zwei Teile; bei n Teilen sind es bis zu n − 1 Cent (jede Rate rundet bis zu knapp 1 Cent ab). Vorschlag: „Teilung in zwei Teilleistungen“.

7. **Beispiele: Grenzen nur auf einer Seite.**
   * `abfuhr_rechtzeitig_abwaerts`: das `example` zeigt nur `true`-Fälle (15. 6., 1. 6., 31. 5.); der 16. 6. (`false`) fehlt (steht im Ausgangsmodul). Für die Richtung des Satzes („nach unten abgeschlossen“, keine Aussage über die Grenze) ist das unschädlich, zeigt aber nicht, dass die Menge nicht alles umfasst.
   * `mehr_als_ein_monat_tage`: die bewiesenen Schwellen sind 27/28 und 30/31 Tage; das `example` zeigt 28 Tage (`true`) und 30 Tage (`false`), nicht aber 27 (`false`) und 31 (`true`).
   * `hoechstbetrag_mono` hat kein Rechenbeispiel im `example`-Block (nur im Docstring: 5 000 gegen 8 000).

8. **`einbehaltungsmonat_vormonat_gdw`: „sonst bleibt es beim Monat der Auszahlung“.** § 79 Abs 1 Satz 2 sagt nur, wann die Lohnsteuer als die des Vormonats gilt; dass sie sonst die des Auszahlungsmonats ist, folgt aus dem Modell (und der hier nicht zitierten Einbehaltungsnorm § 78), nicht aus dem zitierten Text. Als „genau dann“ im Modell stimmt der Satz; im Docstring „im Modell“ ergänzen.

9. **Befund 2 ohne Hypothesen.** „Die Abfuhr ist nie vor der Auszahlung fällig (`einbehaltungsmonat_faelligkeit_nicht_vor_zahlung`)“ gilt für Auszahlungsdaten ab 2000 mit Monat 1 bis 12 (Hypothesen des Satzes). Lesart (2) im Kopf nennt das allgemein, der Befund selbst nicht; die Antwort in `frage_abfuhr_nie_vor_auszahlung` ebenso nicht („ab 2000, Monat 1 bis 12“ nur im Satz).

10. **Frage 4 (`frage_haftung_entfaellt_ein_cent_weniger`): „Werklohn von 1 000 Euro“.** Die Haftungsbetrag-Rechnung hängt am zu leistenden (gesamten) Werklohn (Abs 3 Z 2), nicht am schon geleisteten; die Frage sagt nicht, welcher gemeint ist. Vorschlag: „Auftragssumme von 1 000 Euro“ (das gesamte Entgelt).

11. **Erzeugte Dateien.** `AustrianLawLean.lean` und `site/module.md` nennen das neue Modul noch nicht (`python3 tools/module_erzeugen.py` fehlt noch); `module_erzeugen.py --pruefen` wird im Gate rot sein. Vermutlich ist das der Integrationsschritt des Hauptagenten, hier nur der Vollständigkeit halber.

## Zahl der Funde

Klasse 1: 0. Klasse 2: 2. Klasse 3: 4. Klasse 4: 11.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| K2-1 | Kopf: „weniger als 28 Tage Abstand genügen nicht, 31 Tage und mehr genügen immer“. |
| K2-2 | `aufteilung_lohnsteueranteil`: „um höchstens 0,8 Cent abgerundet“. |
| K3-1 | Frage 2 auf die Pflicht des Abs 3 umgestellt („Muss es …“), Antwort sagt, dass andere Wege nicht geführt werden; Kopf und Befund sprechen vom Ergebnis des Modells. |
| K3-2 | Frage 3 auf den Höchstbetrag eingegrenzt, Lesart (je Rate abrunden) und Annahme (gleicher Monat) genannt, Hinweis auf `haftungUmfasstAbgabe`. |
| K3-3 | Kopf: Lesart (0b) zur Rundung der Aufteilung; Befund „im Modell“. |
| K3-4 | Kopf: Lesart (0) zur Zählweise der Betriebsstätte; Docstring „im Modell zählen beide Tage mit“. |
| K4-1 | Verweis auf § 80 im Kopf und Abschnittstitel gestrichen. |
| K4-2 | `haftbar_machen_gdw` umbenannt in `haftbar_machen_faelle`, als Tabelle ausgewiesen. |
| K4-3 | Entfaltungssätze im Docstring als „ausgewiesen“ gekennzeichnet. |
| K4-4 | `haftung_hoechstens` zu `abfuhr_haftung_hoechstens`, `verrechnung_summe` zu `lohnabgaben_verrechnung_summe`. |
| K4-5 | Kein Fehlzitat: Der Wortlaut in `EStG.AbfuhrHaftung` (§ 81 Satz 1) lautet „für mehr als einen Monat unterhaltene“; das Zitatgate meldet OK. Unverändert. |
| K4-6 | „in zwei Teilleistungen“ im Kopf. |
| K4-7 | Beispiele ergänzt (16. 6. `false`, 27 und 31 Tage, Rechenbeispiel Höchstbetrag). |
| K4-8 | „im Modell“ ergänzt. |
| K4-9 | Hypothesen (ab 2000, Monat 1 bis 12) im Befund genannt. |
| K4-10 | Frage 4: „Auftragssumme (gesamtes Entgelt)“. |
| K4-11 | Erzeugte Dateien im Integrationscommit. |
