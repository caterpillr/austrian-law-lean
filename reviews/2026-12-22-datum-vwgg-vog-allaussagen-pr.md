# Review: Allaussagen Jahresfristen, VwGG §§ 47 bis 51, VOG § 10, 22. 12. 2026

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: die Sätze (Aussagen, nicht Beweise) gegen Docstrings, Modulköpfe, `site/befunde.md`
und Fragen in

* `Grundlagen/DatumJahreObergrenze.lean`, `Grundlagen/DatumJahreUntergrenze.lean`, `Fragen/Jahresfrist.lean`, `Fragen/JahresfristObergrenze.lean`
* `VwGG/AufwandersatzAllaussagen.lean`, `Fragen/VwGGAufwandersatzAllaussagen.lean`
* `VOG/AntragAllaussagen.lean`, `Fragen/VerbrechensopferAntrag.lean`

dazu die Basismodule `Grundlagen/DatumJahre.lean`, `VwGG/Aufwandersatz.lean`, `VOG/Antrag.lean`. Lean nicht gebaut, RIS nicht abgefragt
(Wortlaut aus den Modulköpfen, `.ris-cache/NOR40148087.txt` und dem gespeicherten Text von VOG § 10).

## Klasse 1 (verdrehte Ungleichung, falsche Rundungsrichtung)

Keine Funde.

## Klasse 2 (direkter sachlicher Widerspruch)

**2.1 § 51 VwGG: Bei der außerordentlichen Revision reicht dem Modell schon die Vorlage.**
`VwGG/Aufwandersatz.lean`, `massgeblicherAusgang` (`nachVorlage || (aoRevision && vorverfahrenEingeleitet)`); fortgeschrieben in
`traeger_anspruch_gdw`, `mitbeteiligter_anspruch_gdw` und `frage_zurueckziehung_nach_vorlage`.
§ 51: „die Revision nach der Vorlage an den Verwaltungsgerichtshof **oder die außerordentliche Revision nach der Einleitung des Vorverfahrens**“.
Auch die außerordentliche Revision wird vorgelegt, und zwar vor dem Vorverfahren (§ 30a Abs 7 Satz 2, § 36 Abs 1, zitiert in anderen Modulen
des Verzeichnisses `VwGG/`). Für sie zählt daher die Einleitung des Vorverfahrens; sonst hätte der zweite Halbsatz keinen Anwendungsfall.
Gegenbeispiel: `anspruchNach47bis51 .mitbeteiligter .zurueckweisung true true false false = .besteht`, also Aufwandersatz bei Zurückweisung
einer vorgelegten außerordentlichen Revision ohne Vorverfahren. Die neuen Äquivalenzen behaupten das für alle Eingaben (`nachVorlage = true ∨ …`).
Vorschlag: Bedingung `(!aoRevision && nachVorlage) || (aoRevision && vorverfahrenEingeleitet)`; `traeger_anspruch_gdw` und
`mitbeteiligter_anspruch_gdw` entsprechend ändern, ein Beispiel `(true, true, false)` mit `.nichtBegruendet` ergänzen; in der Frage „die
ordentliche Revision“ schreiben (die Eingabe dort ist `aoRevision = false`). Die vorhandenen Sätze des Basismoduls bleiben dabei richtig.

**2.2 „nur bis 104 Jahre scharf“ ist falsch.** `site/befunde.md`, Eintrag „Frist von `k` Jahren, obere Schranke scharf“.
`schalttageMax_eq_bis_196` beweist `schalttageMax k = (k + 3) / 4` für alle `k ≤ 196`; zusammen mit `jahre_obergrenze_scharf` ist die einfache
Formel bis 196 Jahre scharf (Gegenbeispiel zum Befund: `k = 150`). Vorschlag: „bis 196 Jahre scharf“.

**2.3 Untergrenzen-Modul bestreitet, was das Obergrenzen-Modul beweist.** `Grundlagen/DatumJahreUntergrenze.lean`, „Nicht modelliert“:
„Die obere Schranke ist für `k` über 103 nicht als scharf bewiesen“; Befund „Die obere Schranke bleibt wie in `DatumJahre.lean` … zwischen
`jahreUntergrenzeAlle k` und `jahreObergrenze k`“. `jahre_laenge_obergrenze_alle` und `jahre_obergrenze_scharf` geben die scharfe Schranke für
jedes `k`. Vorschlag: beide Stellen auf `jahreObergrenzeAlle` und `DatumJahreObergrenze.lean` umstellen, den Punkt unter „Nicht modelliert“
streichen. Ebenso `Fragen/Jahresfrist.lean`, `frage_400_jahre` („gibt nur 146 100“): auf `jahre_laenge_obergrenze_alle` (146 097) verweisen.

## Klasse 3 (überzogen, nicht mitbewiesen, verschwiegene Einschränkung)

**3.1 Befund VOG ohne Modellgrenze.** `site/befunde.md`, „VOG § 10 (Allaussagen, im Modell)“: „`Beginn.nichtGeregelt` genau bei verspätetem
Antrag ohne Abs 1a und außerhalb der Satz-2-Liste“. Darunter fällt die Krisenintervention, für die § 10 Abs 1 Satz 4 gar keine Frist kennt
(Anträge nach § 4 Abs 5). Der Modulkopf sagt das, der Befund nicht. Vorschlag: Halbsatz ergänzen („für die Krisenintervention weicht das
Modell vom Gesetz ab: Satz 4, keine Frist“).

## Klasse 4 (kleinere Unschärfen)

**4.1** `DatumJahreObergrenze.lean`, „Nicht modelliert“: „`n` Monate …, scharfe Schranken ab 85 Monaten“. Offen ist nur die untere; die obere
ist bis 240 Monate scharf bewiesen (`monate_obergrenze_scharf_erreicht`). Vorschlag: „untere Schranke ab 85 Monaten“.

**4.2** `schalttage_alle_beispiel`: „100 Jahre ab 2101 … (2100 und 2200 fehlen)“. 2100 liegt nicht in 2101 bis 2200. Vorschlag: „(2200 fehlt)“.
`schalttage_max_beispiel`: „zwischen den Jahren 100 und 500“ meint die Jahre 2100 bis 2499.

**4.3** `DatumJahreUntergrenze.lean`, Kopf: `DatumJahre.lean` nenne „als nicht bewiesen, dass sich die Verhältnisse alle 400 Jahre wiederholen“.
Die Periode ist dort bewiesen (`schaltjahreBis_periodisch`); nicht bewiesen ist dort, dass die Formel auch ab 1 000 Jahren versagt.

**4.4** `schalttageMax`, Docstring: Die Formel steht zweimal, und „gegen die Auszählung … bis 1 199 geprüft“ verweist auf nichts im
Repository. Kürzen auf Formel, `schaltjahre_obergrenze_alle`, `schalttageMax_erreicht`.

**4.5** `AntragAllaussagen.lean`, Befund „genau vier Ausgänge“: `beginn` hat zwei Ausgänge (`abMonat`, `nichtGeregelt`) und vier Zweige.
Ebenso im Befund in `site/befunde.md`.

**4.6** `pauschale_spaet_beantragt`: „Nicht dasselbe, und das Gesetz sagt es nicht“ widerspricht sich. Vorschlag: „Offen: Satz 2 nennt die
Pauschale nicht …“. Bei Abs 1a fehlt „bei Erfüllung der sonstigen Voraussetzungen“.

**4.7** Beide VOG-Fragen rechnen die Frist ab dem „Monat der Tat“. § 10 Abs 1 Satz 1 knüpft an die Körperverletzung oder
Gesundheitsschädigung (bzw. den Tod) an; nur Abs 1a spricht von der Tatbegehung. Vorschlag: „Monat der Verletzung“.

**4.8** `frage_drei_mitbeteiligte`: „Erhält jeder 333 Cent …? Ja“ und zugleich „Wer ihn erhält, sagt § 49 Abs 6 Satz 2 nicht“. Vorschlag:
„Im Modell: je 333 Cent, ein Cent ist nicht zugeteilt“ statt „Ja“.

## Ohne Fund

* Datum: Richtung der Schranken, die Zahlenbeispiele (37 984, 73 049, 146 097, 292 194, 365 242) und die vier Antworten der beiden
  Fragen-Dateien passen zu den Sätzen.
* VwGG: `revisionswerber_anspruch_gdw`, die Sätze zu getrennten Seiten, Abs 4, Teilen, Innenanteil, größter Entfernung und Fahrkosten.
* VOG: Zitate Satz 1 und 2 wortgleich; `verspaetet_beginn_monoton`, `abs1a_grenze`, `fristgerecht_antragsmonat_gleichgueltig` und das
  Gegenbeispiel; die fest verdrahtete Lesart ist als solche ausgewiesen.

## Zahl der Funde

Klasse 1: 0. Klasse 2: 3. Klasse 3: 1. Klasse 4: 8.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, Nr. 1 (§ 51, außerordentliche Revision) | Behoben: `VwGG.Aufwandersatz.massgeblicherAusgang` verlangt bei der außerordentlichen Revision die Einleitung des Vorverfahrens; Beispiele, die beiden Äquivalenzen in `VwGG.AufwandersatzAllaussagen` und die Frage angepasst. |
| Klasse 2, Nr. 2 (104 statt 196 Jahre) | Behoben in `site/befunde.md`. |
| Klasse 2, Nr. 3 (veraltete Angaben zur oberen Schranke) | Behoben in `DatumJahreUntergrenze` und `Fragen/Jahresfrist`. |
| Klasse 3 (VOG, § 4 Abs 5) | Modellgrenze im Befund ergänzt. |
| Klasse 4, Nr. 1 bis 8 | Texte berichtigt. |
