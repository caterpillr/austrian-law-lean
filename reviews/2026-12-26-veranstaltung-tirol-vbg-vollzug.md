# Review: Veranstaltungsgesetze Tirol und Vorarlberg (Begriffe, Pflichten, Vollzug, Verfahren, Fragen)

Geprüft gegen den RIS-Text (Stand 26. Dezember 2026). Klassen: 1 = falsches Ergebnis, 2 = irreführend oder unbelegt, 3 = klein, 4 = kosmetisch.

## Befunde

1. **Klasse 1, `TirVAG.Vollzug.ueberwachung`, Annahme 2, `Behoerde.nichtBenannt`:** In Innsbruck liefern betriebstechnische Angelegenheiten „nicht benannt“. § 25 Abs 2 lit a nennt aber „der nach Abs. 1 zuständigen Behörde“ und gibt sie nur „mit Ausnahme der betriebstechnischen Angelegenheiten“ an die LPD. Diese bleiben also bei der Behörde nach Abs 1 (Stadtmagistrat); § 10 Abs 6 setzt das voraus. Auch in lit b führt § 25 Abs 1 („soweit … im Abs. 2 nichts anderes bestimmt“) zum Stadtmagistrat (dort als Schluss zu kennzeichnen).
2. **Klasse 1, `VbgVAG.Verfahren` (`ueberwachung`, `wirkungsbereich`, `anordnungsbehoerde`):** § 11 Abs 2 (Hoher See des Bodensees: BH Bregenz) fehlt und steht nicht unter „Nicht modelliert“. Eine bewilligungsfreie Veranstaltung dort erhält „Gemeinde“.
3. **Klasse 2, `Fragen.frage_aufsichtsperson`:** Gefragt ist, ob volljährig, verlässlich und vertraut genügt. Die Antwort beginnt mit „Ja“, verlangt dann aber zwei weitere Eigenschaften. Richtig ist „Nein“ (§ 16 Abs 1).
4. **Klasse 2, `fahrdienstZulaessig`, `vorfuehrerZulaessig`, `inGebaeudeZulaessig`:** „darf nur … die“ (§ 16 Abs 2, 6) und „dürfen nur“ (Abs 5) nennen notwendige Bedingungen, das Ergebnis ist aber `ja`. `VbgVAG.bewilligung` behandelt denselben Satzbau mit `offen`. Entweder `offen` oder als „Voraussetzungen dieses Absatzes erfüllt“ benennen (auch in `frage_altfahrer`).
5. **Klasse 2, `TirVAG.Begriffe.veranstalter`:** § 2 Abs 4 lit a verlangt „eine von ihr angemeldete Veranstaltung“. `.anmeldepflichtig false` liefert `anmelder`, auch wenn nie angemeldet wurde (der Fall des § 26 Abs 1 lit a). Die Eingabe „angemeldet“ fehlt.
6. **Klasse 2, `TirVAG.Begriffe.einstufung`:** § 2 Abs 6 lit a verlangt „nur der Unterhaltung … dient“. Jedes entgeltliche Gerät ohne Leistung (etwa ein Warenautomat) wird `spielautomat`.
7. **Klasse 2, `TirVAG.Begriffe.beispielVereinsfest`:** Der Docstring sagt, ein Vereinsfest nur für Mitglieder sei „nicht öffentlich“. Das gilt nur, wenn alle vom Veranstalter persönlich geladen sind (§ 2 Abs 2 lit a); sonst ist es öffentlich.
8. **Klasse 2, `TirVAG.Begriffe`, Abschnitt „Rechtsprechung“:** VwGH 2005/05/0062 behandelt § 2 Abs 7 in der alten Fassung (Geldspielautomat). Heute definiert Abs 7 den Glücksspielautomaten. Die alte Fassung ist nicht gekennzeichnet.
9. **Klasse 2, `VbgVAG.Verfahren.nachweispflicht`:** § 4 steht im Abschnitt über bewilligungsfreie Veranstaltungen. Anders als `auskunftspflicht` fragt die Funktion danach nicht und bejaht die Pflicht auch bei bewilligungspflichtigen.
10. **Klasse 2, `VbgVAG.Verfahren.nachgekommen`:** Das Fristende wird mit `Datum.le` verglichen. Ob sich ein Ende an Samstag, Sonntag oder Feiertag verschiebt (§ 33 Abs 2 AVG), ist still verneint; die Lesart ist weder offen noch genannt.
11. **Klasse 2, `TirVAG.Vollzug.massgeblichFuerStandDerTechnik`:** § 33 Abs 5 sagt „zumindest“ (Mindeststand, Übergangsrecht) und nur für die technischen Erfordernisse. Der Docstring („Auf welchen Zeitpunkt kommt es an?“) liest daraus den allein maßgeblichen Zeitpunkt, obwohl § 13 Abs 5 spätere Auflagen nach dem Stand der Technik zulässt.
12. **Klasse 2, `VbgVAG.Verfahren`, „Befunde“ und `verwendung_nur_wiederherstellung`:** Der Satz beweist nur `min(s, 0) = 0`. Dass andere Auflagen nichts nehmen, steckt in der Benennung der Eingabe, nicht im Beweis.
13. **Klasse 2, `TirVAG.Vollzug`, „Befunde“:** Die Aussage zum entfallenen Jugendzutritt stützt sich auf `einstellung_gruende`, der darüber nichts beweist. Der Halbsatz „eine Befristung dafür nennt Abs 1 nicht“ ist unverständlich.
14. **Klasse 2, `Fragen.frage_selbstbelastung`:** Die Frage spricht allgemein von „die Behörde verlangt Unterlagen“. Die Ausnahme des § 10 Abs 4 gilt nur für Verlangen der Organe nach lit b, nicht etwa für Unterlagen nach § 5 Abs 5. Die Frage sollte die Kontrolle nennen.
15. **Klasse 2, Prüfblatt und neue Modulköpfe:** § 1 TirVAG steht als „no effect“. § 1 Abs 2 und 3 entscheiden aber, ob das Gesetz überhaupt gilt (Kirchen, Wahlwerbung, Schulen). `Begriffe`, `Pflichten` und `Vollzug` nennen diese Voraussetzung nicht; so bejaht `mussEinstellen` auch für ausgenommene Veranstaltungen.
16. **Klasse 3, `TirVAG.Vollzug.tatort`:** § 32 Abs 6 setzt eine Teilnahme in Tirol voraus. Ohne diese Eingabe liefert jeder Fall außerhalb Tirols `teilnahmeort`.
17. **Klasse 3, `TirVAG.Vollzug.ueberwachung`, `behoerde`:** Innsbruck mit `mehrereGemeinden` ohne `mehrereBezirke` ist unmöglich (Statutarstadt) und wird nicht abgefangen (lit a liefert die BH).
18. **Klasse 3, `TirVAG.Pflichten.verhuellung_ohne_zweck_erlaubt` und Modultabelle:** Bewiesen ist nur „kein Verstoß gegen § 17 Abs 2“, nicht „erlaubt“ (andere Verbote, etwa das Anti-Gesichtsverhüllungsgesetz; § 18).
19. **Klasse 3, `TirVAG.Pflichten.rauchverbot`:** `nein` bei geeigneter Anlage sagt nur, dass § 16 Abs 8 nicht verbietet; andere Rauchverbote bleiben. Der Docstring sollte das sagen.
20. **Klasse 3, `TirVAG.Vollzug.zutritt`:** § 10 Abs 1 verlangt „zur Wahrnehmung ihrer Aufgaben“ und „im erforderlichen Ausmaß“; beides fehlt und ist nicht als Annahme genannt.
21. **Klasse 3, Identitätsfunktionen** (`altesRechtAufrecht`, `inGebaeudeZulaessig`, `sicherheitsdienstPflicht`, `auflagenPflicht`, `unterlagenPflicht`, `zurueckzustellen`): Sie sind kein Modell. `altesRechtAufrecht` lässt die Fortbetriebsrechte und Satz 2 weg.
22. **Klasse 3, `TirVAG.Begriffe.einstufung`, Lesart 3:** Mit bloßer Gewinnerwartung und `zufall = .nein` entsteht `spielautomat`, obwohl lit b dann nicht greifen soll und lit a („nicht der Erzielung einer vermögenswerten Leistung“) fraglich ist.
23. **Klasse 4:** Der Kommentar im Zweig `.nein` von `einstufung` („ohne … Leistung“) passt nicht, denn dort liegt Leistung oder Erwartung vor.
24. **Klasse 4:** Die Köpfe sagen „Jede Funktion nimmt den Tag“, `massgeblichFuerStandDerTechnik` nimmt keinen. „Am welchen Ort“ bei `Tatort` ist ein Tippfehler.
25. **Klasse 4:** `TirVAG.Anmeldung`, „Nicht modelliert“, führt modellierte Stellen (§ 32 Abs 4 und 6) mit auf. `Pflichten.anwesenheit` doppelt `Veranstalter.aufsichtErfuellt`.

## Gegenproben ohne Befund

* §§ 20 und 26b TirVAG sowie § 12 Vbg („no effect“ bzw. nicht modelliert) nachgelesen: § 20 ist als Eingabe in § 26 Abs 1 lit d berücksichtigt, die anderen ändern kein Ergebnis.
* Rechtsprechungsabfrage ‚VeranstaltungsG Vlbg‘ (VwGH) wiederholt: 1 Treffer (Ra 2016/02/0181), Zitat wortgetreu.
* Die Zitate aus 2005/05/0192, 2005/05/0150 und 2005/05/0062 stimmen wörtlich (zur Fassung siehe Befund 8).
* §§ 25 und 26 in den früheren Fassungen verglichen: Die Angaben in den Köpfen treffen zu.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 | § 25 Abs 2: betriebstechnische Angelegenheiten in Innsbruck bleiben bei der Behörde der Grundregel (bei lit b als Lesart); `nichtBenannt` entfernt. |
| 2 | § 11 Abs 2 modelliert: `anordnungsbehoerde` und `ueberwachung` fragen den Hohen See ab (`bhBregenz`), mit Beispielen. |
| 3 | Antwort auf „Nein“ geändert; Frage nutzt das vorhandene `Veranstalter.aufsichtErfuellt`. |
| 4 | `fahrdienstVoraussetzungen`, `vorfuehrerVoraussetzungen` (nur Voraussetzungen); `inGebaeudeZulassen` liefert `nein` oder `offen`; Frage umformuliert. |
| 5 | `Art.anmeldepflichtig` hat die Eingabe `angemeldet`; `anmelder` nur, wenn angemeldet und nicht untersagt. |
| 6 | Neue Eingabe `dientNurUnterhaltung`; ein Warenautomat ist `keiner`. |
| 7 | Docstring nennt die persönliche Ladung aller Gäste. |
| 8 | Als frühere Fassung (Geldspielautomat) gekennzeichnet. |
| 9 | Neue Eingabe `bewilligungsfrei`. |
| 10 | `nachgekommen` rechnet das Fristende mit `Grundlagen.Fristende.fristendeAvg33`; Beispiel mit Ende am Samstag. |
| 11 | `massgeblichFuerStandDerTechnik` entfernt; § 33 Abs 5 steht unter „Nicht modelliert“. |
| 12 | Satz `verwendung_nur_wiederherstellung` entfernt; Befund stützt sich auf `verwendung_hoechstens_sicherheit`. |
| 13 | Befund als Ergebnis des Fassungsvergleichs neu geschrieben, unverständlicher Halbsatz gestrichen. |
| 14 | Frage nennt die Kontrolle nach § 10 Abs 4 lit b. |
| 15 | Annahme 0 (Geltung, § 1 Abs 2 und 3 nicht modelliert) in den drei Tiroler Köpfen. |
| 16 | `tatort` fragt `teilnahmeInTirol` ab; sonst `nichtGeregelt`. |
| 17 | Unmögliche Lage in Innsbruck liefert `none`, mit Beispiel. |
| 18 | Umbenannt in `verhuellung_ohne_zweck_nicht_verboten`. |
| 19 | Docstring sagt, dass `nein` nur § 16 Abs 8 betrifft. |
| 20 | `zutritt` fragt, ob der Zutritt zur Aufgabe im erforderlichen Ausmaß nötig ist. |
| 21 | Identitätsfunktionen entfernt und unter „Nicht modelliert“ genannt; `inGebaeudeZulassen` neu gefasst; `altesRechtAufrecht` unterscheidet Bewilligung oder Anmeldung, Fortbetriebsrecht und sonstige Anordnung (Satz 2). |
| 22 | Gewinnerwartung ohne Glücksspielautomat liefert `offen`; Lesart im Kopf. |
| 23 | Zweige neu gefasst, der unpassende Kommentar ist entfallen. |
| 24 | Funktion ohne Stichtag entfernt, Tippfehler berichtigt. |
| 25 | Zeile in `TirVAG.Anmeldung` bereinigt; `Pflichten.anwesenheit` entfernt, die Frage nutzt `Veranstalter.aufsichtErfuellt`. |
