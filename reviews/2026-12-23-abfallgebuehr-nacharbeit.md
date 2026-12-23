# Semantische Gegenprüfung: Abfallgebühren, Nacharbeit (23. Dezember 2026)

Geprüft: `GemeindeAbg/Abfall.lean` (Änderungen), `GemeindeAbg/AbfallAllaussagen.lean`, `Fragen/Abfallgebuehren.lean`, gegen die gespeicherten Texte `LTI40051380`, `LNO40062560`, `LKT40015052`, `LBG40020635`, `LSB40020664`, `LWI40013912`. Keine RIS-Abfragen, kein Lean-Build (die Beweise sind hier nicht nachgeprüft); die Angaben zur Rechtsprechung und zu Vorarlberg § 17 wurden nicht geprüft. Die sechs Texte enthalten, soweit gelesen, keine Übergangs- oder Inkrafttretensregel, die die Änderungen berührt. Keine Rechtsauskunft.

## Klasse 1 (falsches Rechtsergebnis)

Keiner gefunden. `noeGebuehrPruefen`, `tirolPruefen` ohne Verband und mit allen Aufgaben, die 70-vH-Grenze und die Wiener Zahlen stimmen mit dem Wortlaut überein.

## Klasse 2 (irreführend oder unbewiesen)

1. **Kärnten, ganzes Jahr Leerstand** (`ktnMitLeerstand`, `ktn_ganzes_jahr`, `frage_kaernten_leerstand`). „Höchstens Grundgebühr und ein Viertel“ und „90 Euro der höchste Betrag für das Jahr“ setzen voraus, dass der Leerstand mit Jahresbeginn anfängt. Dauert er schon länger als drei Monate an, ist nach § 56 Abs 4 im ganzen Jahr nur die Bereitstellungsgebühr zulässig (60 statt 90 Euro). Die Schranke des Satzes bleibt richtig, ist dann aber nicht der höchste zulässige Betrag. Die Annahme fehlt in Docstring, Kopf und Frage.
2. **Tirol, Teilaufgaben** (`tirolPruefen`, Docstring). „Lässt der Wortlaut offen“ ist zu stark: Die Bedingung des Abs 4 („zur Besorgung von Aufgaben der Entsorgung von Abfällen oder der Abfallberatung“) erfasst nach dem Wortlaut auch den Teilverband, und die Rechtsfolge deckelt „die Abfallgebühren“. Wörtlich gelesen wäre jedes Aufkommen über dem Anteil unzulässig. Offen ist es erst wegen des Zwecks (ein Verband nur für die Beratung würde die ganze Gebühr auf den Beratungsanteil begrenzen). So benennen: Wortlautlesart gegen einschränkende Lesart.
3. **Tirol, `.nein` bei Teilaufgaben** (`tirolPruefen`). „Über beiden Grenzen: nein“ gilt nur, wenn `erfordernis` den Verbandsanteil bereits enthält. Enthält es nur die eigenen Kosten, ließe eine Aufteilungslesart (Anteil einfach, eigener Aufwand doppelt) mehr zu als beide Grenzen. Die Annahme steht nirgends; das Beispiel `tirolPruefen 100 201 (.teilAufgaben 300)` mit Anteil über dem Erfordernis widerspricht ihr.
4. **Kopf von `Abfall`, Befund Tirol**: „Dort gilt also nicht das Doppelte, sondern der einfache Anteil“ steht ohne die Einschränkung auf den Verband mit allen Aufgaben. `tirolPruefen` gibt bei Teilaufgaben zwischen den Grenzen `.offen`.
5. **`tirol_verband_enger`**: Docstring und Kopf sagen „jedes Aufkommen über dem Anteil“ sei unzulässig. Der Satz hat die zusätzliche Voraussetzung `a ≤ 2 * e` und deckt Beträge über dem Doppelten nicht. Voraussetzung in der Prosa nennen oder den ersten Teil ohne `h2` beweisen.
6. **Niederösterreich, Förderungen** (`frage_noe_ertraege`, `noeGebuehrPruefen`). Die Frage antwortet „Ja“ genau an der Grenze. § 24 Abs 3 Satz 2 verlangt, Förderungen zu berücksichtigen; jede angerechnete Förderung könnte das Ergebnis kippen. Die Antwort braucht „ohne Förderungen“ als Annahme, nicht nur „nicht berücksichtigt“.

## Klasse 3 (Lücke)

7. **Wien, System** (`frage_wien_zwei_tonnen`, `wien_zwei_mal_120_ist_240`, `wien_nicht_monoton_im_volumen`, Befund). Die fiktiven Fassungsvermögen stehen in § 36 Abs 1 (Umleersystem); das Abholsystem (Abs 2) hat keine. Frage und Sätze nennen das Umleersystem nicht; im Abholsystem wäre der Betrag der Frage nicht 343,20 Euro.
8. Die neuen Module stehen noch nicht in `AustrianLawLean.lean` (vor dem Commit `tools/module_erzeugen.py`).

## Klasse 4 (Wortlaut, Unschärfen)

9. `frage_noe_ertraege`: „Erträgnisse aus der Verwertung“; der Text sagt „aus der Erfassung und Behandlung“. „Der Bereitstellungsanteil ist nicht berücksichtigt“ klingt, als zähle er nicht zu den 120.000 Euro. Er ist Teil der Gebühr (§ 24 Abs 1); ungeprüft ist nur die 40-%-Grenze (Abs 2 Z 2).
10. `AbfallAllaussagen`, Kopf: „verliert … genau ihren Betrag“ gilt nur für Erträgnisse größer null und höchstens gleich dem Aufwand (`noe_abzug_zu_streng`).
11. `AbfallAllaussagen`, Kopf: „Aussagen mit `∀`“ führt auch `wien_nicht_monoton_im_volumen`, ein Zahlenbeispiel.
12. `frage_burgenland_einfach`: § 64 Abs 7 begrenzt auf die Kosten „bei einer sparsamen, wirtschaftlichen und zweckmäßigen Führung“, nicht auf die Kosten, die der Verband tatsächlich hat. Abs 3 (Jahresertrag gegen jährliches Erfordernis) wäre mitzunennen.
13. `frage_kaernten_leerstand`: Die Antwort „Offen“ trägt der Satz nicht; er rechnet nur den Höchstbetrag. Die Kurzfassung im Kopf von `Abfall` lässt „zumindest drei Monate ununterbrochen“ und „bebaut“ weg (der Docstring von `ktnMitLeerstand` hat beides).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Annahme „Leerstand beginnt mit dem Jahr“ in Docstring `ktnMitLeerstand`, Modulkopf und `frage_kaernten_leerstand`. |
| 2 | Docstring `tirolPruefen`: Der Wortlaut erfasst auch den Teilverband, offen ist es aus dem Zweck (Lesart). |
| 3 | Annahme (Erfordernis enthält den Anteil) genannt; `tirol_teil_offen_gdw` mit `v ≤ e`; widersprechendes Beispiel gestrichen. |
| 4 | Befund in `Abfall` auf den Verband mit allen Aufgaben eingeschränkt. |
| 5 | Kopftext auf die Voraussetzungen des Satzes eingeschränkt. |
| 6 | Keine Förderungen als Annahme in der Frage. |
| 7 | Umleersystem in Kopf und Frage genannt. |
| 8 | Die Modulliste wird im Integrationsschritt erzeugt. |
| 9 bis 13 | Formulierungen angepasst; die Kärntner Frage beginnt nun mit „Nein“. |
