# Review: ASVG, Paket 16 (§§ 352 bis 369, 408 bis 416), Commit 8cb39a1ba

**K1: 2 · K2: 7 · K3: 2 · K4: 4.** Nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

### K1-1 Rechtsweg nach Zurückweisung gemäß § 362: § 68 ASGG übersehen
`AustrianLawLean/ASVG/Verfahrensarten354.lean:37,43` (Spannung und Befund, Satz `asvg_sperrfrist_bescheid_verwaltung`)

Behauptet: „geht der Weg zum Bundesverwaltungsgericht und nicht zum Arbeits- und Sozialgericht“, „nicht vor Gericht anfechtbar“.

§ 68 Abs 1 ASGG: „Hat der Versicherungsträger in den Fällen des § 362 ASVG den Antrag zurückgewiesen und vermag der Versicherte dem Gericht eine wesentliche Änderung des zuletzt festgestellten Gesundheitszustandes glaubhaft zu machen, so hat es das gerichtliche Verfahren ohne Rücksicht auf den § 67 Abs. 1 Z 1 durchzuführen und in der Sache selbst zu entscheiden. Der § 67 Abs. 2 ist sinngemäß anzuwenden.“

Wer dem Befund folgt, versäumt die Klagefrist (drei Monate bei Pension, sonst vier Wochen). `ASGG.Sozialklage67.gerichtEntscheidetInDerSache` rechnet das schon, `Leistungsantrag361` verweist sogar darauf. Auch RS0116712 (Schwestersatz zu RS0116711) sagt das.

Vorschlag: Befund streichen oder ersetzen (Zurückweisung nach § 362: Klage beim Arbeits- und Sozialgericht, wenn die Änderung glaubhaft gemacht wird, Frist nach § 67 Abs 2). Spannung auf RS0085496/RS0130078/RS0084076 im Wortlaut beschränken (Verwaltungssache) und „nicht anfechtbar“ streichen. Bei `art` die Zurückweisung nach § 362 von anderen Zurückweisungen trennen oder auf § 68 ASGG verweisen; Satz mit `gerichtEntscheidetInDerSache`.

### K1-2 „Ein Unfall im Kindergarten wird schon bei jeder Verletzung gemeldet“
`site/beitraege/befunde/ASVG-16.md:4`; `AustrianLawLean/ASVG/Unfallverfahren363.lean:28`

§ 363 Abs 4 gilt nur für „eine nach § 8 Abs. 1 Z 3 lit. h, i oder l unfallversicherte Person“. Lit l: „Kinder, die im letzten Jahr vor Schulpflicht eine institutionelle Kinderbetreuungseinrichtung […] im Ausmaß von 16 Stunden oder mehr besuchen“. Für jüngere Kinder (Krippe, erste Kindergartenjahre) und Kinder unter 16 Stunden gibt es diese Meldepflicht nicht; der Unfall muss zudem unter § 175 Abs 4 oder 5 bzw. § 176 Abs 1 Z 11 oder 12 fallen.

Vorschlag: „im letzten Kindergartenjahr vor der Schulpflicht (ab 16 Stunden)“ in Befund, Befundtitel, Modulbefund und in die Frage (`Fragen/VerfahrenSozialversicherung.lean:50`, „wenn Ihr Kind dort unfallversichert ist“ sagt dem Laien nicht, wann das so ist).

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2-1 Krankenversicherung: Bescheid und Säumnisklage ohne Bedingung
`Entscheidungsfristen368.lean:33,209`; `Fragen/VerfahrenSozialversicherung.lean:27`; Befunde Zeile 2

§ 367 Abs 1: in der Krankenversicherung ein Bescheid nur bei Ablehnung und ausdrücklichem Verlangen (Z 2), Anstaltspflege ohne Einwilligung (Z 1) oder grenzüberschreitender Versorgung (Z 3). § 67 Abs 1 Z 2 lit a ASGG: die drei Monate laufen dann „nach dem Eingang des Antrags auf Erlassung eines Bescheides“. Der Befund und die Frage („zwei Wochen ab Ihrem Antrag“, „frühestens nach drei Monaten“) klingen nach Antrag auf die Leistung; wer keinen Bescheid verlangt, kann nie klagen. Der Satz rechnet `saeumig` mit dem Leistungsantrag statt `saeumigAb`. Die Fristen-Seite sagt es im Sozialversicherungs-Punkt richtig, das Paket widerspricht ihr also in der Kurzfassung. Vorschlag: „Verlangen Sie zuerst einen Bescheid; die drei Monate zählen ab diesem Verlangen“; Satz mit `saeumigAb`.

### K2-2 Frage „Bescheid nur, wenn Sie ihn verlangen“
`Fragen/VerfahrenSozialversicherung.lean:35` – „nur“ ist falsch: § 367 Abs 1 Z 1 und Z 3 verlangen kein Verlangen (`bescheid (.krankenversicherung true)` ergibt ja). Vorschlag: „in der Regel“ samt den zwei Fällen.

### K2-3 RS0116711 öffnet jede Sperre
`Leistungsantrag361.lean:340` – `erleichtert` wirkt auf alle vier `Fruehere`, auch Versehrtenrente (Abs 1) und Klagsrücknahme (Abs 3). Der Rechtssatz (10 ObS 40/02h) betrifft „§ 362 Abs 2 ASVG und […] § 68 Abs 1 ASGG“, eine „Pensionsleistung“ mit erleichterten Voraussetzungen, damals mit Jahresfrist; er begründet die Reduktion damit, dass das Fehlen der Voraussetzungen „rechtskräftig festgestellt wurde“, was nach Klagsrücknahme nicht zutrifft. Vorschlag: nur bei den Abs-2-Fällen anwenden, sonst `offen`. Die Spannung selbst trägt der Rechtssatz.

### K2-4 Sperrfrist-Befund ohne Ausnahmen
`site/beitraege/befunde/ASVG-16.md:2`, `Leistungsantrag361.lean` (Befunde) – „wird zurückgewiesen“ ohne § 362 Abs 4 (Rehabilitationsgeld mit Feststellung; AMS-Auffassung auch ohne Rehabilitationsgeld) und RS0116711; das Modul beweist diese Ausnahmen selbst. Vorschlag: „außer in den Fällen des Abs 4“ in den ersten Satz.

### K2-5 Kein unterer Geltungstag, Kopf behauptet das Gegenteil
`Leistungsantrag361.lean:59`, `Entscheidungsfristen368.lean:48`, `Unfallverfahren363.lean:44`, `Verwaltungsverfahren410.lean:42`, `Verfahrensarten354.lean:57`: „für Zeiten davor gibt das Modul keine Antwort“. Die Funktionen mit Datum (`zurueckweisen`, `eingang`, `bescheidBis`, `widerspruchGueltig`, `einklagbar`, `rechtzeitigGemeldet`, `wirktKv`, `senatsantragRechtzeitig`, `giltAlsBeitragszeit`) antworten für jedes Datum. Bei § 362 ist das Ergebnis dann falsch: In der Fassung zum 1. Juni 2010 galt für Pensionen Abs 1 „entsprechend“, also ein Jahr statt 18 Monaten; Abs 4 gab es noch nicht. `widerspruchGueltig` antwortet auch für Zustellungen im Frühjahr 2020 (Unterbrechung nicht gerechnet) und vor 2020. Vorschlag: `offen`/`none` vor dem jeweiligen Stand (bei § 362 Abs 2 bis 4 nach `ab` bzw. `antrag`), Sätze mit Nachbartag. Der Bericht nennt das unter „Offen“, die Modulköpfe sagen es falsch.

### K2-6 § 415: Zuständigkeit bei beiden Ressorts
`Verwaltungsverfahren410.lean:311` – @key `p415/t1/satz3`, aber nicht gerechnet: „In Angelegenheiten, die in den Wirkungsbereich beider Bundesminister fallen, hat der Bundesminister für Arbeit, Soziales und Konsumentenschutz vor der Revisionserhebung das Einvernehmen mit dem Bundesminister für Gesundheit herzustellen.“ Bei `krankenOderUnfall := true` kommt immer „Gesundheitsminister“. Vorschlag: eigener Fall „beide“ (Sozialminister mit Einvernehmen). Der Docstring „Wer kann Revision erheben?“ sollte auf die Ministerrevision beschränkt werden (`none` heißt nicht, dass niemand Revision erheben kann).

### K2-7 Bedingungen fehlen
* `barauslagenVonPartei` (`:303`): § 414 Abs 4 gilt nur im Verfahren „gegen Bescheide der Versicherungsträger“; ohne diesen Parameter auch `nein` bei Minister-Bescheid oder Säumnisbeschwerde.
* `vorschuss` (`Entscheidungsfristen368.lean:109`): „Hat der Versicherungsträger einen Bescheid zu erlassen“ fehlt als Eingabe, obwohl der Docstring es nennt (in der Krankenversicherung oft nicht der Fall). Nach Fristablauf ohne Unklarheit nennt Satz 2 („schon vor Ablauf“) kein Ermessen; die Funktion sagt `.ermessen`.

## K3: fehlende Prüfung / Übersicht

* **K3-1 Meldepflichten und Fristen:** Die Berufskrankheit einer beschäftigten Person melden auch kleine Betriebe „binnen fünf Tagen nach dem Beginn der Krankheit“ (§ 363 Abs 1 Satz 2; bei Überlassung der Beschäftiger). Beide Seiten haben nur den Arbeitsunfall (und die Ärzte-Zeile). Der Bericht („§ 363 Abs 1 stand schon“) stimmt nur zum Teil.
* **K3-2 Fristen:** Klage nach Zurückweisung gemäß § 362 (§ 68 Abs 1 ASGG, § 67 Abs 2: drei Monate bei Pension, sonst vier Wochen) im Sozialversicherungs-Punkt ergänzen, samt Glaubhaftmachung.

## K4: Text

* `Verwaltungsverfahren410.lean:27`: Titel „Ob selbständig oder angestellt, stellt die Krankenkasse bindend fest“ ist zu weit: nur im Zuordnungsverfahren, bindend ist der rechtskräftige Bescheid (Beschwerde möglich); bei Einigkeit ergeht kein Bescheid.
* `Fragen/VerfahrenSozialversicherung.lean:20`: „sonst wird der neue Antrag zurückgewiesen“ ohne Hinweis, dass man dagegen beim Arbeits- und Sozialgericht klagen kann.
* `site/beitraege/meldepflichten/ASVG-16.md`: 440 € ohne „bei Uneinbringlichkeit bis zwei Wochen Freiheitsstrafe“.
* `Verwaltungsverfahren410.lean:190`: @key `p412/abs4/satz1`, aber die Übertragung vorläufiger Durchführung und Leistungen wird nicht gerechnet (die Funktion ist nur die Konjunktion zu Satz 3); Schlüssel auf `@nicht-modelliert` oder rechnen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `teilGilt`, `art` | §§ 352, 354 bis 356 | stimmt nach Wortlaut; Zurückweisung siehe K1-1 |
| `bescheidrecht`, `amtshilfePflicht`, `barauslagenErstatten`, `anspruchAusRegisteraenderung`, `gemeinsamerHaushaltAusAbfrage`, `auskunftAnGerichtPflicht` | §§ 369, 360, 360a | stimmt |
| `abweichenVomGeburtsdatum`, `kostenfolge`, `kostenbescheid`, `kostenBeschwerde` | §§ 358, 359 | stimmt (anderes Datum in der Urkunde als Teil der Eingabe) |
| `avgAusgeschlossen` | § 360b Abs 1 | stimmt |
| `einleitung`, `pensionsantragGiltAls`, `antragsberechtigt`, `entgeltbestaetigungNoetig`, `eingang` | § 361 | stimmt (zwei Monate „nicht mehr als“, 14 Jahre) |
| `sperrfristMonate`, `ausnahmeAbs4`, `zurueckweisen` | § 362 | Fristen ab Rechtskraft bzw. Zurückziehung, 12/18/12, Abs 4 nur Abs 2: stimmt; `erleichtert` K2-3, Zeitgrenze K2-5 |
| `meldepflichtig`, `meldender`, `rechtzeitigGemeldet`, `arztStrafrahmen`, `weiterleitenAn`, `formGenuegt` | § 363 | stimmt |
| `gerichtMussVernehmen`, `erhebungsbehoerde`, `zuVerstaendigen`, `darfNachAktenlage`, `weitereErmittlungenPflicht`, `berufskundlicheBeurteilung`, `giltAlsFeststellungsantrag` | §§ 362a, 365, 366 | stimmt |
| `bescheidBis`, `bescheidUeberfaellig` | § 368 Abs 1 | 14 Tage, 6 Monate, Aussetzung, Beginn je Zweig: stimmt |
| `vorschuss` | § 368 Abs 2 | K2-7 |
| `bescheidAnKrankenversicherung`, `widerspruch*`, `ausschussBefassen`, `aussetzen`, `einklagbar` | §§ 368a, 367a | stimmt |
| `fortsetzen`, `nurFuerDenTeil` | § 408 | Reihenfolge, Gemeinschaft für alle Ränge, Erben: stimmt |
| `zustaendig`, `bescheidPflicht`, `parteistellung`, `ministerEntscheidet`, `einvernehmenNoetig`, `wirktKv`, `aussetzenImLeistungsverfahren`, `abrechnungBis` | §§ 409 bis 412 | stimmt |
| `eingeleitet`, `gebunden`, `bescheidDerKasseNoetig`, `zustellempfaenger` | §§ 412a bis 412e | stimmt (Bindung Abs 1 bei Einigkeit, Abs 2 erst mit Rechtskraft, Wegfall Abs 5) |
| `ministerinUeberStreit`, `zahlungGehemmtDurch413`, `beschwerdeBvwg`, `senat`, `senatsantragRechtzeitig`, `nichtigerklaerungMoeglich`, `giltAlsBeitragszeit` | §§ 413, 414, 416 | stimmt |
| `barauslagenVonPartei`, `revisionMinister`, `vorlaeufigerTraegerBeklagt` | §§ 414 Abs 4, 415, 412 Abs 4 | K2-7, K2-6, K4 |

## Werkzeuge

`vorpruefung.py`: zwei Hinweise [durchreichen] (begründet, kein Fund). `stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0. `zitate.py --offline`: OK. `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: kein Fund zu diesem Paket.

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate, keine Links. Rechtssätze am Text nur RS0116711, RS0122170, RS0130560, RS0085496 (dazu gesehen: RS0085504, RS0116712); die übrigen zitierten Rechtssätze (u. a. RS0130078, RS0084076, RS0085514, RS0135220, RS0128857, RS0106849) nicht nachgelesen. VwGH und VfGH nicht abgefragt. Vorfassungen nur § 362 zu 2010 und 2012. `ASGG.Sozialklage67` und `ASVG.Bescheid367` nur an den benutzten Stellen gelesen.

## Zu PAKET.md

K1-1 geht zum Teil auf die Kurzfassung zurück: Sie verlangt die Suche nach Gesetzen, die einen Paragraphen abwandeln („ist so anzuwenden, dass“), nicht aber nach anderen Gesetzen, die an ihn Rechtsfolgen knüpfen (hier § 68 ASGG „in den Fällen des § 362 ASVG“); die übrigen Funde sind von vorhandenen Regeln gedeckt.
