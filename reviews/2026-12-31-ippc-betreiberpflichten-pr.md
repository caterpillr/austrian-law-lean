# Semantische Prüfung: Burgenländisches IPPC-Anlagengesetz und Kärntner IPPC-Anlagengesetz

Geprüft: `BgldIPPC/` (Geltung, Aenderung, Betreiberpflichten, Seveso), `KrntIPPC/` (Geltung, Aenderung, Betreiberpflichten) und
`Fragen/IPPCAnlagen.lean` gegen den RIS-Wortlaut (Gesetzesnummern 20000607 und 20000115, Fassung 29. 12. 2026). Die Zitate bestehen
`tools/zitate.py`. Kein Build. Keine Rechtsauskunft.

Ergebnis: Kein Fund der Klasse 1. Schwellen und ihre Grenzen, § 2 Abs 6 Ktn. (25 %, Summe), Fristdauern, die Sechswochenfiktion,
die neun Monate und die Seveso-Abstände stimmen mit dem Text überein.

## Klasse 2 (irreführend)

1. `Fragen/IPPCAnlagen.lean`, `bgld_seveso_drei_monate` und `bgld_seveso_untere_kein_bericht`: Die Fragen setzen nur voraus, dass der
   Betrieb „unter Seveso III“ fällt bzw. „ein Seveso-Betrieb“ im Burgenland ist. § 2a Abs 3 Bgld. IAG nimmt aber Betriebe aus, die der
   GewO 1994, dem EG-K, dem AWG 2002 oder dem MinroG unterliegen; das ist vermutlich der häufige Fall. Für sie beantwortet das
   Bgld. IAG die Frage nicht (auch das „Nein“ zum Sicherheitsbericht folgt nicht daraus). Vorschlag: In beide Fragen aufnehmen
   „und der unter das Bgld. IAG fällt (nicht etwa unter die Gewerbeordnung)“.

## Klasse 3 (fehlt)

2. `BgldIPPC`: § 3 Abs 2 Z 5 (wesentliche Änderung: „erhebliche nachteilige Auswirkungen … haben kann oder für sich genommen einen
   Schwellenwert nach § 2 Abs. 1 erreicht“) ist weder modelliert noch als nicht modelliert ausgewiesen. Er entscheidet, ob § 4 Abs 1
   (Bewilligung) oder § 4 Abs 3 (Anzeige) gilt; Kärnten hat dafür `KrntIPPC.Aenderung.wesentlich`. Vorschlag: eigene Funktion (nur die
   Einzelschwelle mit „erreicht“, ohne Kärntner Fünfjahressumme) oder ein Eintrag unter „Nicht modelliert“.
3. `BgldIPPC`: § 12 Abs 2 (Beginn der Auflassung und Vorkehrungen der Behörde „vorher anzuzeigen“) fehlt und ist nicht unter „Nicht
   modelliert“ genannt, obwohl das Kärntner Gegenstück (`stilllegungRechtzeitig`) modelliert ist. Vorschlag: analog zu
   `fertigstellungRechtzeitig` modellieren (gleicher Tag `offen`) oder ausweisen.
4. `KrntIPPC.Geltung.analyseNoetig`: Ein neues Fernwärmenetz (`.netzNeu`) ergibt `ja`, ein Netz ist aber keine Anlage des § 1 Abs 1,
   und `energieAbschnittGilt` antwortet für eine Anlage ohne Schwelle und Anhang I `nein`. Das Verhältnis von § 1 zu § 9c Abs 1 Z 2 ist
   nirgends genannt. Vorschlag: als Lesart im Kopf festhalten (§ 9c erfasst die Vorhaben unabhängig vom Katalog des § 1 Abs 1, oder
   das Ergebnis ist offen) und im Docstring sagen, dass `analyseNoetig` den Geltungsbereich nicht prüft.

## Klasse 4 (kosmetisch)

5. `Fragen`, `krnt_hoechste_stufe_jaehrlich`: Die Frage „mehr als ein Jahr“ und die Antwort „Nein“ sind allgemein, der Satz zeigt nur zwei
   Jahre; am freien Fristende antwortet das Modell `offen`. „zum Beispiel zwei Jahre“ ergänzen.
6. `KrntIPPC/Geltung.lean`, Befunde: Die Aussage zur Gewerbeordnung gilt laut `gewerbe_bleibt_bei_energie` nur ohne sonstiges
   Bundesrecht; im Befund ergänzen.
7. `BgldIPPC.Aenderung.mitteilungRechtzeitig` und `anpassungRechtzeitig`: `none` für Veröffentlichungen vor dem 27. 4. 2021 ist
   vorsichtig, aber § 33 Abs 8 nennt § 9 Abs 5, 7a und 7b nicht unter den 2021 geänderten Stellen. Die BVT-Schlussfolgerungen für
   Geflügel und Schweine (2017) bleiben so unbeantwortet. Die Fassung davor prüfen oder die Grenze im Befund nennen.
8. `BgldIPPC.Seveso.erprobungRechtzeitig`: Der `@key`-Tag auf § 14 Abs 7 fehlt an dieser Funktion.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Beide Seveso-Fragen nennen, dass der Betrieb unter das Bgld. IAG fällt. |
| 2, 3 | § 3 Abs 2 Z 5 und § 12 Abs 2 unter „Nicht modelliert“. |
| 4 | Lesart zum Fernwärmenetz und fehlende Prüfung des Geltungsbereichs im Docstring. |
| 5 | Antwort nennt das Beispiel. |
| 6 bis 8 | Nicht geändert: Befundtext, vorsichtige `none`-Grenze und Tag ohne Einfluss auf ein Ergebnis. |
