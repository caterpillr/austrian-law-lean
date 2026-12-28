# Gegenprüfung: TKBG §§ 11, 15, 18, 21, 21a, 31a, 43, 44, 49 (Inklusion, Flexibel, Oeffnungszeiten, Tagesbetreuung, Fragen)

Geprüft gegen den Gesamttext (Fassung 27. 12. 2026) und die gespeicherten früheren Fassungen. Die „…“-Zitate der neuen Dateien stehen wörtlich im Text. Die nachgerechneten Grenztage (10./11. 11. 2026; 14./16./17. 11. 2026; 1./2. 7. und 1./2. 9. 2027; 2./3. 9. 2024) stimmen. Rechtsprechung: ‚Stützstunden‘ gegen die gespeicherten Listen wiederholt (LVwG ein Treffer, LVwG-2024/32/2621-3; VwGH keiner), bestätigt.

## Klasse 1 (falsches Ergebnis)
1. `TKBG/Flexibel.lean`, `aufnahmeZulaessig .kindergarten .krippenalter = true` (`aufnahme_grenzen`, `wald_altersregel`, Befund 1). § 2 Abs 7: alterserweitert werden andere Altersgruppen betreut, „und zwar ab dem vollendeten zweiten Lebensjahr bis zum Ende der allgemeinen Schulpflicht“. Ein einjähriges Kind darf nicht in die Kindergartengruppe; `krippenalter` umfasst es. § 2 Abs 7 wirkt in § 21 hinein und fehlt ganz. Vorschlag: Alter ab vollendetem 2. Jahr als Eingabe (oder eigene Stufe „unter zwei“), für fremde Gruppen `false`; Befund anpassen.

## Klasse 2 (Lesart unmarkiert oder zu weit)
2. `TKBG/Tagesbetreuung.lean`, `genehmigungZuErteilen`, `ohne_analyse_nein`, `frage_risikoanalyse`. § 43 Abs 1 Satz 3: „Sie ist unter Bedingungen und/oder mit Auflagen zu erteilen, soweit dies zur Erfüllung dieser Erfordernisse notwendig ist.“ Zu „diesen Erfordernissen“ gehört auch die Risikoanalyse; „ist nie zu genehmigen“ ist zu weit. Der Satz fehlt im Zitat und im Modell. Ebenso bleibt die Nachsicht nach Abs 2 ohne Wirkung auf die Funktion. Vorschlag: ohne Analyse bzw. ohne Gewährleistung `.offen`, wenn eine Auflage abhelfen kann (Eingabe), sonst Lesart im Kopf und in der Antwort nennen.
3. `TKBG/Flexibel.lean`, Befund „Anzeige am letzten Tag“ (allgemein formuliert, bewiesen nur 1. 7./1. 9. 2027). § 21 Abs 7: Zustimmung genehmigt sofort; am Monatsende stimmt es auch sonst nicht: Beginn 30. 4. 2027, Anzeige 28. 2. 2027, Frist bis 28. 4., am 30. 4. gilt die Fiktion. Vorschlag: „zum Beispiel“, ohne Zustimmung und Bescheid.
4. `TKBG/Flexibel.lean`, Alterserweiterung: § 2 Abs 7 lit a/b (Anteil unter einem Drittel bzw. unter der Hälfte der genehmigten Plätze) ist weder modelliert noch unter „Nicht modelliert“ genannt; `aufnahmeZulaessig` liest sich als vollständige Zulässigkeit. Vorschlag: nennen oder als Eingabe führen.
5. `TKBG/Flexibel.lean`, `waldKinderzahl`: Eine Wald-Integrationsgruppe ist eine Kindergartengruppe (§ 2 Abs 6, § 21a Abs 2); § 10 Abs 1 lit d: höchstens 15, darunter höchstens drei Kinder mit erhöhtem Förderbedarf. Ob § 21a Abs 4 (16/20) auch diese Grenze verdrängt, ist offen; das Modell sagt `.ja` für 16 bis 20. Vorschlag: Eingabe Integrationsgruppe, über 15 dann `.offen`, oder ausdrücklich ausnehmen.
6. `TKBG/Tagesbetreuung.lean`, `altbewilligungGilt`: liest nur das Datum, `⟨1995,1,1⟩` gibt `.ja`. § 49 Abs 5 gilt nur für Bewilligungen „nach dem Tiroler Jugendwohlfahrtsgesetz 2002 … in der Fassung des Gesetzes LGBl. Nr. 27/2010“. Vorschlag: diese Tatsache als Pflichtfeld, sonst `.offen`.
7. `TKBG/Tagesbetreuung.lean`, `gemeindeBeitrag`, `gesamtbetrag`, Befund 2: § 44 Abs 4 sagt zweimal, alle Gemeinden leisten 35 v. H. („der von allen Gemeinden zu leistende Gesamtbetrag in der Höhe von 35 v. H.“), die Rechnung der letzten Sätze ergibt bei fremden Kindern weniger. Der Befund stellt eine Seite als Ergebnis hin und nennt die Spannung im Text nicht; `gesamtbetrag` widerspricht `anteil_ohne_tiroler_wohnsitz`. Vorschlag: als Spannung im Wortlaut benennen (Lesart: Stundensatz wörtlich).

## Klasse 3 (klein)
8. `TKBG/Inklusion.lean`, `stuetzstunden_lesarten`: lit c („keine anderen Maßnahmen …, die die Erfüllung … ermöglichen“) spricht dafür, dass der Auftrag sonst unerfüllbar sein muss; die Eingaben `auftragSonstUnerfuellbar := .nein` und `keineAnderenMassnahmen := .ja` sind nicht unabhängig. `offen` ist vertretbar, der Zusammenhang gehört in den Befund.
9. `TKBG/Inklusion.lean`: § 18 Abs 1 verstärkt nur „während der Kernzeit (§ 11 Abs. 3)“; weder Eingabe noch „Nicht modelliert“.
10. `TKBG/Oeffnungszeiten.lean`, `mittagessenPflicht`, `frage_mittagessen`: Der Text sagt nur, wann anzubieten ist („erst“ ist Umkehrschluss). Antwort auf „nach § 11 Abs 2 keine Pflicht“ beschränken.
11. `TKBG/Flexibel.lean`, `waldraeumeErfuellt`: „bei mehrgruppigen Einrichtungen“ (lit f) wird nur auf den Bürobereich bezogen; Lesart nennen.
12. `TKBG/Flexibel.lean`, `entzugPflicht`: Identität, ohne Satz (Kernlogik-Regel „Identität ist kein Modell“). Streichen oder mit § 21 Abs 4 lit a/b als Tatbestand führen.
13. `TKBG/Tagesbetreuung.lean`, `gemeindeBeitrag`: Bei den Gemeindestunden steht nicht „in Tirol“; „mehr Gemeindestunden als gesamt ist unmöglich“ ist eine Lesart, markieren.

## Klasse 4 (Prosa)
14. `TKBG/Flexibel.lean`, `wald_hoechstens_kindergarten`: „immer unter … mit dritter Person genau darauf“; bewiesen ist nur `≤`. „Nie über“ schreiben.
15. `TKBG/Tagesbetreuung.lean`, `zwei_gemeinden_voll`: Docstring allgemein, bewiesen ein Zahlenfall („zum Beispiel“).
16. `TKBG/Tagesbetreuung.lean`, „Nicht modelliert“: § 42 Abs 1 und 2 (Mängelbehebung, Untersagung), über § 43 Abs 3 anwendbar, fehlen.
17. Prüfblatt: nachgelesen §§ 1–4, 16, 19. §§ 16 und 19 ohne Wirkung, richtig. §§ 1–4 „ohne Wirkung“ ist falsch (§ 2 Abs 7, Funde 1 und 4). Außerdem wirkt § 49 Abs 9 sehr wohl auf § 11 (nur vor dem gerechneten Zeitraum).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Neue Altersstufe `unterZwei`; fremde Gruppen und Waldgruppe nehmen sie nicht auf (`unter_zwei_nur_krippe`); § 2 Abs 7 zitiert. |
| 2 | § 43 Abs 1 Satz 3 zitiert; Eingabe `auflageGenuegt`; Satz, Beispiel und Frage auf den Fall ohne abhelfende Auflage beschränkt. |
| 3 | Befund als Beispiel ohne Bescheid und ohne Zustimmung formuliert. |
| 4 | `anteilZulaessig` mit `anteil_grenzen`; Docstring von `aufnahmeZulaessig` verweist darauf. |
| 5 | `waldKinderzahl` hat die Eingabe `integrationsgruppe`; über 15 Kindern `offen`; Dreiergrenze unter ‚Nicht modelliert‘. |
| 6 | `altbewilligungGilt` verlangt `nachJwg2002`, sonst `offen`. |
| 7 | Als Wortlautfrage unter ‚Spannungen‘ benannt; Befund und Docstrings angepasst. |
| 8 | Zusammenhang der Eingaben im Befund genannt. |
| 9 | Kernzeit unter ‚Nicht modelliert‘. |
| 10 | Docstring und Antwort auf ‚nach § 11 Abs 2 keine Pflicht‘ beschränkt. |
| 11 | Lesart zu lit f im Dateikopf. |
| 12 | `entzugPflicht` gestrichen. |
| 13 | Lesart im Docstring von `gemeindeBeitrag`. |
| 14, 15 | Docstrings auf das Bewiesene zurückgenommen. |
| 16 | § 42 Abs 1 und 2 unter ‚Nicht modelliert‘. |
| 17 | Prüfblatt berichtigt (Arbeitsakte, nicht im Repository). |
