# Review: OoeSFG/Fristen, VbgSFG/Fristen, Fragen/StiftungenOoeVbg (Stand der Texte 30.12.2026)
Geprüft nur gegen die Gesetzestexte, Grundlagen/Fristende.lean und Datum.lean; kein lake, kein RIS.

## Befunde
1. **Kl. 1** | Fragen `frage_ooe_kommissaer`; Ooe `Frist.kommissaerVorschlag` (Docstring), Kopf | § 14 Abs 2 OÖ | Frage „ein Stiftungskommissär wurde bestellt“, Antwort „Ja, acht Wochen“. Die Pflicht besteht nur „im Fall des Abs. 1 Z. 1“ (Organe fehlen), nicht bei Bestellung wegen Pflichtwidrigkeit (Z 2). Erwartet: Frage und Antwort auf Z 1 beschränken, Z 2 „nein/keine solche Frist“; Vorbehalt in Docstring, Kopf, § 29 Abs 2. (ABGLEICH.md nennt die Einschränkung, der Code nicht.)
2. **Kl. 1** | Vbg `zweckaenderungErlaubt`, `zweckaenderung_alternativen` | § 12 Abs 4 und Abs 1 | „darf nur dann erfolgen, wenn“ ist notwendige Bedingung; eine erfüllte Bedingung liefert trotzdem `.ja` unter dem Namen „Erlaubt“. Es fehlen Organbeschluss, Stifterwille, Genehmigung, § 5 sinngemäß. Erwartet (AGENTS „nur wenn“): keine → `nein`, sonst `offen`; oder umbenennen in `…BedingungFestgestellt`. Der Befundtext sagt selbst „nicht schon die Änderung“.
3. **Kl. 1** | Vbg `abschlussRechtzeitig` | § 11 Abs 2 | Der Kopf sagt: Frist, die 22.3. bis 30.4.2020 berührt, ist `offen`. `abschlussRechtzeitig` prüft das nicht: Jahr 2019 (Frist läuft über das Frühjahr 2020 bis 30.6.2020) gibt am 1.7.2020 `nein`. Erwartet: `offen`, oder die Regel im Kopf begründet auf Ereignisfristen beschränken.
4. **Kl. 1** (vorsichtig falsch: `offen` statt `ja`) | beide `rechtzeitig`, `abschlussRechtzeitig`, Kopf „Verschiebung“ | Art 5 EuFrÜb | Das Modul sagt, das Gesetz ordne keine Verschiebung an, und erwähnt das EuFrÜb nicht. Art 5 gilt für gesetzliche Fristen des Verwaltungsrechts, vor deren Ablauf zu handeln ist (Österreich nimmt nur Wahlen/Volksbegehren aus; siehe Kopf von Grundlagen/Fristende). Beispiel: Vbg-Unterlagen 2028, Ende Sa 30.6.2029, Vorlage Mo 2.7.2029 gibt `offen`, erwartet `ja` (Regel.art5; Karfreitag/24.12. gesondert). Mindestens als Gegenlesart nennen.
5. **Kl. 2** | Vbg `vermoegenGrenze`, Kopf | §§ 5 Abs 1 lit c, 16 | Die 50.000 Euro gelten für Stiftungen. Für Fonds ersetzt § 16 das durch „hinreichend“ (bei Gründung Erfüllung zu erwarten). Weder Docstring noch Kopf sagen das; der Kopf nennt nur, dass „die Zahlen“ für §§ 8, 9, 11, 12 gelten. Erwartet: „nur Stiftung“ und Fonds-Abweichung nennen.
6. **Kl. 2** | Fragen `frage_ooe_umwandlung` | § 17 Abs 1 | „Bei 20 Jahren ist die Umwandlung nach beiden Lesarten nötig“ stimmt nur, wenn die Erträge (auch nach Satzungsänderung) nicht reichen und der Stifterwille nichts anderes will. Der Beweis prüft nur `umwandlungDauer`. Erwartet: Bedingungen nennen.
7. **Kl. 2** | Ooe `umwandlungPflicht` (Docstring), Befund „Erträge, die reichen“ | § 17 Abs 1 | Die Klausel „auch wenn die Stiftungssatzung geändert würde (§ 16 Abs. 3)“ fehlt. Reichen die Erträge nur nach Änderung, muss `ertraegeReichen = true` sein; das sagt niemand (Vbg-Docstring hat die Klausel).
8. **Kl. 2** | Ooe Kopf „Befunde“ | — | „Die Fristen in Kärnten … sind im Kärntner Modul gerechnet“ und der Verweis auf WrLSFG: In diesem Baum gibt es weder KtnSFG noch WrSFG (kein Modul mit 10000097 oder Gesetzesnummer 20000164 für Wien). Entweder vor dem Commit belegen (anderer Zweig) oder streichen.
9. **Kl. 2** | Ooe `Frist.kuratorSatzung` | § 6 Abs 5 | Der Organvorschlag ist „zugleich mit der Stiftungssatzung“ vorzulegen, hat also dieselben sechs Monate; fehlt (Vbg nennt beides).
10. **Kl. 2** | „Nicht modelliert“ Ooe und Vbg | OÖ § 16 (ganz), § 31; Vbg § 12 Abs 1 und 3, § 2 | § 16 OÖ (Voraussetzungen der Satzungsänderung, Gegenstück zum modellierten Vbg § 12 Abs 4) fehlt in der Liste; ebenso Vbg § 12 Abs 3 (Name, „nur dann“).
11. **Kl. 4** | Vbg Kopf, Befunde | — | Zwei Listenpunkte in einer Zeile („… nicht gegeben. * **Zweckänderung …“). „nicht fünf oder zwölf“ ist sinnlos.
12. **Kl. 4** | Ooe Kopf „Geltungsbeginn“ | § 37 Abs 1 | „16. Juni 1988 (Kundmachung …)“: In Kraft tritt das Gesetz „mit Ablauf des Tages“ der Kundmachung; der 16.6. ist laut INDEX der erste Geltungstag, nicht der Kundmachungstag.

## Ohne Fund geprüft
Zahlen (6 Monate, 2 Wochen, 8 Wochen, 8 Wochen; 3 Monate, 2 Wochen, 30.6.; 5 000 000 Cent inklusiv; 10 Jahre inklusiv; 15/20 offen), Fristbeginn und Monatsklemme, Wochentage der Beispiele, Fonds-Verweise §§ 24, 26, 29 Abs 2, 30 und Vbg § 16 (§§ 8, 9, 11, 12; § 13 nicht), Geltungstage laut INDEX (19.7.2024, 4.8.2018, 18.4.2020), 29. Februar/Monatsletzter über `plusMonate`.

## Antworten auf die Fragen
- OÖ Kurator 15.9.2027: Ja, sechs Monate (§ 6 Abs 4 Z 3); 15.9. ist ein Mittwoch, 16.9. zu spät.
- OÖ Kommissär acht Wochen: Nur bei Bestellung nach § 14 Abs 1 Z 1; bei Z 2 keine solche Frist. **Abweichung (Befund 1).**
- OÖ 15 Jahre: offen („15 bis 20“), und nur wenn Erträge nicht reichen und Stifterwille nicht entgegensteht.
- Vbg Kurator 15.6.2027: Ja, drei Monate (§ 8 Abs 2 lit b).
- Vbg Abschluss 2027 am 30.6.2028: Ja (Freitag).
- Vbg 49.999 Euro: Nein für die Stiftung (§ 5 Abs 1 lit c); von Todes wegen dann Fonds (§ 5 Abs 4).

„Nicht modelliert“ halte ich in beiden Modulen nicht für vollständig (Befunde 9 und 10).

## Erledigung

| Nr | Klasse | Befund | Erledigung |
| --- | --- | --- | --- |
| 1 | 1 | Kommissär-Frist ohne Z-1-Einschränkung | Doc der Frist und Frage nennen § 14 Abs 1 Z 1; Z 2 hat keine Frist. Behoben. |
| 2 | 1 | Zweckänderung als `.ja` = erlaubt | Umbenannt in `zweckaenderungKeinHindernis`; `ja` heißt „steht nicht entgegen“, Organbeschluss und Genehmigung ausdrücklich außerhalb. Behoben. |
| 3 | 1 | Abschluss 2019 ohne Frühjahr-2020-Regel | `abschlussRechtzeitig` gibt `offen`, wenn die Frist die Zeit 22. 3. bis 30. 4. 2020 berührt; Beispiel im Satz `abschluss_30_juni`. Behoben. |
| 4 | 1 | Art 5 EuFrÜb nicht erwähnt | Nicht modelliert: Ob das Übereinkommen Stiftungsorgane erfasst, ist nicht geprüft. Im Kopf als offene Frage genannt; das Modell rechnet keine Verschiebung nach Art 5. Offen (nicht entschieden). |
| 5 | 2 | 50 000-Euro-Grenze gilt für Fonds nicht | Im Docstring und Befund genannt (§ 16 ersetzt sie). Behoben. |
| 6 | 2 | Umwandlungs-Antwort ohne Bedingungen | Frage um Erträge und Stifterwille ergänzt. Behoben. |
| 7 | 2 | `ertraegeReichen` ohne Satzungsänderung | Docstring und Kopf nennen § 16 Abs 3. Behoben. |
| 8 | 2 | Verweis auf Kärntner und Wiener Modul | Entfernt; Vorarlberg nur mit Modul-Verweis. Behoben. |
| 9 | 2 | § 6 Abs 5 Organvorschlag fehlt | Im Kopf als Annahme mit derselben Frist genannt. Behoben. |
| 10 | 2 | „Nicht modelliert“ unvollständig | OÖ § 16 und § 31 ergänzt. Vbg § 12 Abs 1 und 3 sowie § 2 (Vermögensgrenze bei Verwendung) ergänzt. Behoben. |
| 11 | 4 | Listenpunkte in einer Zeile; „fünf oder zwölf“ | Getrennt; Satz entfernt. Behoben. |
| 12 | 4 | Kundmachung statt erster Geltungstag | Kopf und Docstring korrigiert. Behoben. |
