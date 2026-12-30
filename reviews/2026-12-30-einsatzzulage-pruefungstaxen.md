# Review: Einsatzzulagengesetz und Prüfungstaxengesetz (30. 12. 2026)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-einsatzzulage-pruefungstaxen-pr.md`.

Unabhängige Prüfung (Schritt 1 blind, dann Modellvergleich). Keine Rechtsauskunft. Gelesen: `Bund-10005814.txt` (ganz),
`Bund-10009421.txt` (§§ 0 bis 7, Anfang Anlage I), `/tmp/ezg-s5-alt.log` (§ 5 alt, `NOR40048896`); danach `EZulG/Einsatzzulage.lean`,
`PrTaxG/Entschaedigung.lean`, `Fragen/ZulagenBund.lean`. Kl. 1 = falsches Ergebnis/falsche Aussage, 2 = reicht zu weit, 3 = Stil/Benennung.

## Funde

| Nr | Datei, Stelle | Kl. | Was falsch ist | Was das Gesetz sagt (Behebung) |
|---|---|---|---|---|
| 1 | PrTaxG, `zuschlagCent`, Kopf „Lesart“, `frage_pruefung_teilung` | 1 | 130/20 Cent werden als Betrag 2026 ausgegeben; die „Lesart“, § 5 Abs 1 erfasse die Zuschläge nicht, ist vom Text widerlegt. | § 6 Abs 19 Satz 2 (zur Novelle, die § 3 Abs 7 nennt): „Auf die in der Novelle angeführten Beträge, welche dem Stand des Jahres 1976 entsprechen, ist § 5 Abs. 1 des Bundesgesetzes BGBl. Nr. 314/1976 anzuwenden.“ (Beträge als Basis 1976 führen, Endbetrag offen.) |
| 2 | PrTaxG, Kopf „Geltungsbeginn“ | 1 | Fundstelle „§ 9 Abs 19“ gibt es in diesem Gesetz nicht. | Es ist § 6 Abs 19. |
| 3 | PrTaxG, Kopf Zeile zu § 3 Abs 1 Satz 2/Abs 5; `teilen` | 1 | „bei mehreren Prüfern nach deren Anzahl geteilt“ ohne Einschränkung; `teilen` hat keine Eingabe für mündlich, abschließende Arbeit, Sonderbestimmung; „beteiligte Personen“. | Satz 2 gilt „bei allen mündlichen Prüfungen“ und nur „Soweit in Anlage I oder Ia nicht Sonderbestimmungen bestehen“; schriftlich/grafisch/praktisch nach Zeitanteil (Satz 3); Abs 5 nur Korrektur und Beurteilung abschließender Arbeiten. (Bedingungen als Eingaben.) |
| 4 | `frage_pruefung_teilung` | 1 | Frage nennt keine mündliche Prüfung, Antwort „Ja, je 60 Euro“; mit Zuschlag wären es nicht 60. Ob der Zuschlag vor oder nach der Teilung wirkt, ist nicht offen ausgewiesen; der Satz verbindet beides nicht. | Teilung nach Anzahl nur mündlich; § 3 Abs 7: „erhöht sich die jeweilige Prüfungstaxe“. (Frage auf mündlich stellen, Reihenfolge offen.) |
| 5 | `frage_gefahrenzuschlag` | 1 | Die Frage setzt die außergewöhnliche Gefährdung als gegeben, die Antwort ist „offen“. Der Satz beweist das nur für die Eingabe `.offen`. | Bei lit b und gegebener Gefährdung gebühren 40 %, also 1.408,94 Euro (§ 2a). (Antwort oder Frage ändern.) |
| 6 | EZulG, `tagesabzug`, Kopf Zeile 18 | 1 | Abzug vom Gehalt statt von der Zulage wird als unauffällig geführt („unterscheidet sich nur im Wort“). Folge: lit a, 3.000 Euro, ganzer Monat ohne Anspruch: Abzug 3.000 von 9.000, Rest 6.000. | § 5 Abs 3 sagt „der verhältnismäßige Teil des Monatsbezugs“ (alt: „Monatsbetrages“). Wortlaut und Zweck stehen in Spannung; auch beim Gefahrenzuschlag. (Als Spannung/Fehlerkandidat führen, Ergebnis offen.) |
| 7 | `ergebnis`, `frage_einsatz_litA`, `frage_vorbereitung_litBC` | 2 | Voller Monatsbetrag ohne ausgewiesene Annahme eines vollen Kalendermonats; Alarmierung am 10. März, Antwort „3.000 Euro im Monat“, für März stimmt das nicht. | § 5 Abs 1 und 3: Anspruch ab Verfügung, sonst Abzug je Kalendertag. (Annahme nennen.) |
| 8 | EZulG, `Lage.bezug`, Kopf, Fragen („Bedienstete“) | 2 | Vertragsbedienstete fehlen ganz, auch unter „Nicht modelliert“; ihre Basis ist nicht der Monatsbezug. | § 2 Abs 2: „das Monatsentgelt zuzüglich allfälliger Zulagen nach § 8a“ VBG. (Ausweisen.) |
| 9 | EZulG, `gefahrenzuschlag` | 2 | Setzt still voraus: Personenkreis (§ 1 Abs 1), keine Krisenvorsorge (§ 1 Abs 4), Einsatz statt Vorbereitung, Zeitpunkt; auch § 5 Abs 2 (Dauer der Gefährdung) fehlt. | § 2a Abs 1 „im Falle eines Einsatzes“; § 1 Abs 4 schließt den Anspruch auf Einsatzzulage aus, Wirkung auf den Zuschlag nicht ausgewiesen. (Annahmen nennen.) |
| 10 | EZulG, `Lage.stichtag`, Kopf „Geltungsbeginn“ | 2 | Beginn des Einsatzes als „maßgebend für die Fassung“ ist eine Lesart; ein 2025 begonnener, 2026 laufender Einsatz heißt `nichtModelliert`. | § 9 Abs 9 Z 2 setzt nur „mit 1. Jänner 2026“ in Kraft, ohne Anknüpfung an den Einsatzbeginn (anders § 8 Abs 1). (Als Modellgrenze benennen.) |
| 11 | EZulG, Lesarten Divisor und Hälfte nach Deckel | 3 | Kein Satz zeigt den Unterschied zur Gegenlesart (30 Tage; Hälfte vor dem Deckel). | AGENTS 3.2 verlangt ein Beispiel. |
| 12 | EZulG, `Ergebnis.offen`; `tagesabzug` | 3 | `offen` wird von `ergebnis` nie erreicht; `tagesabzug` nimmt Monate mit z. B. 1 Tag an. | Konstruktor streichen, Tage auf 28 bis 31 begrenzen. |
| 13 | PrTaxG, „Nicht modelliert“, `zuschlagCent`-Doc, `teilen`-Doc, `runde10` | 3 | Teilprüfungen stehen unter „§ 3 Abs 2 bis 4 und 6“ (sie sind Abs 1 Satz 1, der als nicht modelliert fehlt); `none` mischt „nicht geregelt“ und „vor 2022“; „ordnet keine Rundung an“ übergeht § 5 Abs 2; `runde10` nimmt ganze Cent, die Basis ist „ungerundet“. | Texte genauer fassen. |

Ohne Fund: Faktoren 3 und 2, Deckel 4 × Referenzbetrag, Hälfte in der Vorbereitung, 40 %, Grenzfall 469.646/469.647 Cent, Rundung 1.234/1.235.

## Schritt 1 Ergebnisse (blind)

(a) Bezug 3.000, Referenz 3.522,35: lit a 9.000, lit b/c 6.000, Deckel 14.089,40 für beide; Vorbereitung 4.500 bzw. 3.000.
Gefahrenzuschlag nur lit b/c bei zu erwartender außergewöhnlicher Gefährdung, 1.408,94; zu lit a sagt das Gesetz nichts Zusprechendes.
§ 5 Abs 3: je Tag ohne Anspruch der verhältnismäßige Teil „des Monatsbezugs“ (alt „des Monatsbetrages“); kein Divisor genannt.
(b) Mündlich nach Zahl der Prüfer (ohne Sonderregel), sonst Zeitanteil; abschließende Arbeiten nach Personen; Zuschlag 1,30 bzw. je 0,20 Euro;
Rest unter 5 Cent weg, ab 5 Cent auf 10 Cent, spätere Erhöhung vom ungerundeten Betrag. Die Valorisierung der Zuschläge (Fund 1) hatte ich blind übersehen.
(c) Neues Recht ab 1. 1. 2026 nach Zeitraum, nicht nach Einsatzbeginn. Deckel 1.408.940 Cent: lit a größter Bezug ohne Kappung 469.646 (1.408.938),
ab 469.647 erreicht; lit b/c genau 704.470. 1.234 → 1.230, 1.235 → 1.240.

## Nicht geprüft

Anlagen I, Ia, II, III (außer Anfang von I); Dokumentnummern und ältere Fassungen außer § 5 Abs 3 EZG; GehG-Referenzbetrag (nur Existenz von
`referenzbetrag_2026`); Rechtsprechung und Materialien; Build und Gate (nicht ausgeführt); `stand/`, `site/`.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben als offene Lesart: Der Zuschlag gilt als Betrag nach dem Stand 1. 11. 2022; ob § 5 Abs 1 ihn erfasst (§ 6 Abs 19 Satz 2), steht im Kopf als offen. Die Lesart „nicht erfasst“ ist entfernt. |
| 2 | Behoben: Fundstelle ist § 6 Abs 19 Satz 1 des Prüfungstaxengesetzes (nicht § 9). |
| 3 | Behoben in der Beschreibung: `teilen` gilt für mündliche Prüfungen ohne Sonderbestimmung (Satz 2) und für die Korrektur (Abs 5); die Zeitteilung (Satz 3) steht unter „Nicht modelliert“. |
| 4 | Behoben: Frage auf mündliche Prüfung eingeschränkt; Zuschlag mit Stand 1. 11. 2022 und offener Valorisierung. |
| 5 | Behoben: Frage nennt die Gefährdung als nicht geklärt; Antwort bleibt offen und nennt den Betrag bei Bejahung. |
| 6 | Teilweise: Kopf und Doku sagen jetzt, dass die Kürzung ein Abzug vom Monatsbezug ist und der Divisor eine Lesart; Beispiel mit 30 Tagen ergänzt. Die Wortlaut-Spannung (Abzug von der Zulage oder vom Bezug) bleibt offen und ist nicht entschieden. |
| 7 | Behoben: Antworten nennen die Annahme „voller Kalendermonat, ohne Kürzung“. |
| 8 | Behoben: § 2 Abs 2 (Vertragsbedienstete) steht im Kopf unter „Nicht modelliert“. |
| 9 | Behoben in der Doku: `gefahrenzuschlag` nennt die übrigen Voraussetzungen als Annahmen des Aufrufers. |
| 10 | Behoben: Modellgrenze (Beginn des Einsatzes bestimmt die Fassung) steht im Kopf als Lesart. |
| 11 | Behoben: Beispiel mit 30 Tagen (10.000 Cent statt 9.677 Cent) zeigt den Unterschied. Die Hälfte-nach-Deckel-Lesart steht im Kopf. |
| 12 | Behoben: `Ergebnis.offen` entfernt (nie erreicht); `tagesabzug` nur für Monate mit 28 bis 31 Tagen. |
| 13 | Teilweise: Satz 1 und 3 des § 3 Abs 1 stehen unter „Nicht modelliert“; `none` ist in den Docs für Stichtag und Ausschluss getrennt beschrieben. Nicht geändert: die Rundung von `runde10` setzt ganze Cent voraus (Eingaben sind Cent); die Basis „ungerundet“ steht unter „Nicht modelliert“. |

Schritt 1 (blinde Berechnung des Prüfers) stimmt mit dem Modell überein, außer bei den Zuschlägen (Fund 1) und der Kürzung (Fund 6).
Nicht erledigt: Fund 6 Wortlaut-Spannung (offen, siehe Kopf); keine Rechtsprechung neu abgefragt.
