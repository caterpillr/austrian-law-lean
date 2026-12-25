# Review: ZivMediatG Ausbildung, Antrag, Einrichtungen, Gremien (25. 12. 2026, zweite Lesung)

Gegenstand: `ZivMediatG/Antrag`, `Ausbildung`, `Ausbildungseinrichtung`, `Gremien`, die Textänderungen in `Eintragung` und `Pflichten` und die
neuen Fragen in `Fragen/Mediation`. Geprüft gegen den RIS-Text im Zwischenspeicher (ZivMediatG §§ 3 bis 13, 20, 22 bis 34; ZivMediat-AV §§ 3 bis
6, Anlagen 1 bis 4). Inoffiziell, keine Rechtsauskunft.

Nachgerechnet und bestätigt: alle Werte und Summen der Anlagen samt Fußnote zu Anlage 3, die Antworten der acht neuen Fragen, die Randtage zu
§ 11 Abs 2, § 20 mit § 33 Abs 6, § 27 und § 34, die wörtlichen Rechtssatzzitate (VwGH 2006/06/0220, X03 bis X05). `tools/zitate.py` ist für die
vier neuen Module grün. Die Abschnitte §§ 3, 23, 26 und 30 („no effect“ im Prüfblatt) enthalten keine fehlende Rechenregel.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `ZivMediatG/Ausbildungseinrichtung.lean`, `berichtRechtzeitig` (§ 27, `NOR40041432`): Der Kopf sagt unter „Lesarten“, § 27 nenne nur die
   Einrichtung und „das Modell gibt für Lehrgänge `none`“. Die Funktion hat gar keinen Parameter `Art`; auch für den Bericht eines Lehrgangs
   antwortet sie `some .ja` oder `some .nein`. Behebung: `(art : Art)` ergänzen, `.lehrgang => none`, Sätze (`bericht_grenzen`) und
   `frage_jahresbericht` anpassen, dazu ein Satz für den Lehrgang.

## Klasse 3: überzogen oder nicht mitbewiesen

1. `ZivMediatG/Pflichten.lean`, `Verstoss`, `sanktion` und „Nicht modelliert“ (§ 32 Z 2, `NOR40041437`): Die Liste nennt ausdrücklich § 27; wer
   als eingetragene Einrichtung nicht berichtet, begeht eine Verwaltungsübertretung. Weder `Verstoss` noch `Ausbildungseinrichtung` hat diese
   Folge; der geänderte Satz verweist für die Berichtspflicht auf ein Modul, das nur Frist und Streichung kennt. Behebung: Konstruktor
   `.bericht` (`.verwaltung`), in `verwaltung_ausgaenge` und Doc-Kommentar aufnehmen, „Nicht modelliert“ berichtigen.
2. `Ausbildungseinrichtung.lean`, `Lage.aufrechterhaltung` (§ 25, `NOR40041430`): `(sauber .einrichtung).aufrechterhaltung .ja = some .ja`, ohne
   dass ein schriftliches, rechtzeitiges Begehren (Abs 1) Eingabe wäre; auch der Verzicht (§ 28 Abs 2, von Abs 2 „keine der Voraussetzungen nach
   § 28“ mit erfasst) kommt nicht vor. Behebung: beides als Eingabe (verspätet oder Verzicht: `nein` bzw. `none`), oder im Doc-Kommentar als
   vorausgesetzt ausweisen.
3. `Ausbildungseinrichtung.lean`, `streichungAbs2` (§ 28 Abs 2, `NOR40041433`): Für den Lehrgang wird ein anhängiger Antrag fest übergangen
   (`ablauf_grenzen`: `.lehrgang … true = true`, Docstring „Lehrgänge haben keinen“). Das entscheidet die Frage, die der Kopf und
   `antragRechtzeitig` als nicht geregelt offen lassen. § 28 Abs 2 spricht zudem bei „Ausbildungseinrichtung oder … Lehrgang“ vom „Ablaufs der
   Frist (§ 25 Abs. 1)“; diese Stelle fehlt in der Lesart. Behebung: Ergebnis `Wertung`, für Lehrgang mit anhängigem Antrag nach Ablauf `.offen`;
   die Gegenlesart aus § 28 Abs 2 nennen; den Parameter `fristgerechterAntragUnentschieden` nennen (Abs 1 Satz 2 verlangt Fristwahrung).

## Klasse 4: kleinere Unschärfen

1. `Ausbildungseinrichtung.lean`, `lehrgang_nicht_geregelt` (§ 25): `rfl` über die eigene Definition, steht aber als Befund. Als ausgewiesen
   kennzeichnen; der Befund ist der Wortlaut von § 24 Abs 3 gegen § 25 Abs 1.
2. `berichtRechtzeitig`: `some .nein` allein nach dem Tag des Einlangens, obwohl bei Postaufgabe (§ 33 Abs 3 AVG) rechtzeitig sein kann. Der Kopf
   sagt es; in den Doc-Kommentar übernehmen („Tag der persönlichen Einbringung; Postlauf nicht modelliert“).
3. `Ausbildung.lean`, `uebergang34` und „Rechtsprechung“ (§ 34, `NOR40041439`): VwGH 2006/06/0220, X02 (Auslegung im Sinn der Grundsätze des
   § 5 ZivMediat-AV „auch und gerade“ bei § 34) ist nicht angeführt. Ob das die 200 Einheiten berührt, bleibt nach X02 allein unklar (X03 spricht
   von 200). Rechtssatz nennen und sagen, dass das Modell keine Anrechnung auf die 200 vornimmt (**Lesart**).
4. `Antrag.lean`, `nichtZuAlt` (§ 11 Abs 2, `NOR40041416`): Lesart „Antragstag“ ohne Satz, der den Unterschied zur Gegenlesart (Tag der
   Entscheidung) an einem Beispiel zeigt.
5. `Antrag.lean`, `wirksamAb` (§ 33 Abs 4, `NOR40240417`): Bewilligung vor dem 1. März 2004 ist nach dem Text nicht möglich, liefert aber still
   den 1. Mai 2004. `Option` mit `none`, wie bei `funktionsende`.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2, 1 (`berichtRechtzeitig`) | Behoben: Parameter `art`, für Lehrgänge `none`; Sätze und Frage angepasst. |
| Klasse 3, 1 (`Verstoss`, § 27) | Behoben: Konstruktor `bericht` (Verwaltungsübertretung), Satz `verwaltung_ausgaenge` und „Nicht modelliert“ angepasst. |
| Klasse 3, 2 (`aufrechterhaltung`) | Behoben: Eingaben `begehren` (Wertung) und `verzicht`; fehlt das Begehren oder wurde verzichtet, `nein`. |
| Klasse 3, 3 (`streichungAbs2`) | Behoben: Ergebnis `Wertung`, für den Lehrgang mit anhängigem Antrag nach Fristende `offen`; Gegenlesart aus § 28 Abs 2 genannt, Parameter umbenannt. |
| Klasse 4, 1 (`lehrgang_nicht_geregelt`) | Als ausgewiesen gekennzeichnet. |
| Klasse 4, 2 (Postlauf) | Im Doc-Kommentar von `berichtRechtzeitig` genannt. |
| Klasse 4, 3 (VwGH X02) | Rechtssatz im Kopf von `ZivMediatG/Ausbildung.lean` angeführt, mit der Lesart (keine Anrechnung auf die 200). |
| Klasse 4, 4 (Antragstag) | Satz `lesart_antragstag` ergänzt. |
| Klasse 4, 5 (`wirksamAb`) | Behoben: `none` für Bewilligungen vor dem 1. März 2004. |
