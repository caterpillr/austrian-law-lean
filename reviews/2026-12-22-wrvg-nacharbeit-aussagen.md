Inoffiziell, keine Rechtsauskunft.

# Review der Aussagen: Wiener Veranstaltungsgesetz 2020 (WrVG, Fragen, Fall), 22. 12. 2026

Geprüft sind nur die Aussagen der Sätze (nicht die Beweise), ihre Docstrings, die Befunde, die Fragen und der letzte Eintrag in
`site/befunde.md`. Ohne Build, RIS und Web; das Gesetz wurde offline nachgelesen. Klassen nach
`.agents/skills/semantische-pruefung/SKILL.md`: 1 verdrehte Ungleichung oder Rundung, 2 direkter Widerspruch, 3 überzogene
Behauptung, 4 kleinere Unschärfe.

## Klasse 1

Kein Fund.

## Klasse 2

**2.1 24. 12. 2027: „Spielapparate bis 3 Uhr“ stimmt nach dem eigenen Modell nicht.** `AustrianLawLean/WrVG/Betrieb.lean`,
`beispiel_heiliger_abend_freitag`. Der Satz übergibt für den Folgetag dieselbe Tagesart wie für den Beginn (`hf hf`). Auf Freitag, den
24. 12. 2027, folgt aber Samstag, der 25. 12. (Feiertag). Mit diesem Folgetag (`⟨false, true, true, false⟩`) liefert
`sperrzeit .raeume` `.zwischen` 3 und 4 Uhr, also offen. Vorschlag: richtigen Folgetag einsetzen und Docstring auf „offen zwischen 3 und
4 Uhr“ ändern, oder das Datum streichen.

**2.2 „Mehrere Ziffern geben `konflikt`“ gilt nicht immer.** `WrVG/Betrieb.lean`, Befund „Mehrere Ziffern“ (ebenso die Lesart unter
„Nicht modelliert“). Buschenschank in der Silvesternacht erfüllt § 24 Abs 2 Z 2 und Z 4; das Modell gibt `.keine`
(`beispiel_sperrzeit_sonderfaelle`, `Sonderfaelle.anzahl`). Der zitierte `konflikt_mehrere_ziffern` zeigt nur einen Fall. Vorschlag:
Ausnahme im Befund nennen und „zum Beispiel“ schreiben.

## Klasse 3

**3.1 Offene Ausnahme.** `WrVG/Anmeldung.lean`, Docstring von `ausnahme_offen_laesst_anmeldung_offen`: „Ist die Ausnahme … offen, ist die
Anmeldepflicht … `offen`.“ Der Satz verlangt zusätzlich öffentlich, nicht befreit und eine feste Schwelle oder einen festen Fall.
Gegenbeispiel: `muster` mit offener Ausnahme und 0 Personen ergibt `.nein`. Vorschlag: Voraussetzungen nennen.

**3.2 Monotonie nicht für jede Wertung.** `anmeldepflicht_monoton`: Der Docstring beginnt mit „Wird eine offene Wertung entschieden“.
`hb : v.befreit = v'.befreit` schließt das Entscheiden von `betriebsanlageMitGenehmigung` und `buschenschankMusik` aus, soweit sich
`befreit` ändert. Vorschlag: auf die fünf genannten Wertungen einschränken (die Aufzählung in der Klammer nennt nur vier).

**3.3 Einfacher Bau, Fall `nein`.** Docstring von `einfacherBau_anzeige`: „ist sie `nein`, Anmeldepflicht“. Die Aussage enthält diesen
Fall nicht. `schaustellerei_ohne_einfachen_bau_anmeldepflichtig` prüft `.nein` nur außerhalb eines Volksbelustigungsorts. Der Verweis im
Abschnitt „Rechtsprechung“ (Ra 2023/02/0015) deckt die Kindereisenbahn mit `.nein` also nicht. Vorschlag:
`{ kb with einfacherBau := .nein }.anmeldepflichtW = .ja` ergänzen.

**3.4 Aufstellung von Spielapparaten ohne Aussage.** `Anmeldung.lean`, Befund „Anmelden und anzeigen schließen sich nur bei der Musik
aus“: Dass auch Spielapparate bei Anmeldepflicht anzuzeigen sind, zeigt kein Satz und kein Beispiel (nur das Beispiel zur mobilen
Anlage). Ein allgemeiner Satz zu § 5 Z 2 und 3 fehlt.

**3.5 Vorlauf am freien Tag.** `WrVG/Verfahren.lean`, Befund „Vorlaufzeiten sind Rückwärtsfristen“: „Fällt der rechnerisch letzte Tag auf
einen Sonntag oder Feiertag, ist eine Anzeige an diesem Tag offen (`grenze_vorlauf_sonntag`)“. Der Satz ist ein einzelner Sonntag.
Vorschlag: „zum Beispiel“ oder einen allgemeinen Satz.

**3.6 `site/befunde.md`, letzter Eintrag, ohne Voraussetzungen.** „Eine öffentliche Veranstaltung wird ab 300 Personen …
anmeldepflichtig“ gilt nicht bei Ausnahme oder Befreiung nach § 2 (500 Personen in genehmigter Betriebsanlage:
`beispiel_betriebsanlage`). „Musik im Freien ohne festgestellte Eignung der Stätte ist darunter anzuzeigen“ gilt nicht, wenn die
Grenzwerte überschritten werden sollen oder ein anderer Fall des § 4 Abs 2 vorliegt (dann Anmeldung), und nicht bei Befreiung oder
Ausnahme.

**3.7 Unter 400 m².** `WrVG/Spielapparate.lean`, Docstring von `unter_400_hoechstens_drei`: Die Voraussetzung „nicht im
Volksbelustigungsort“ (`hv`) fehlt. Gegenbeispiel: 50 m² im Volksbelustigungsort, sieben Geräte zulässig.

## Klasse 4

**4.1 Sätze, die nur die Definition entfalten, ohne „Ausgewiesen“, teils als Befund geführt.** `drei_immer_zulaessig`,
`volksbelustigungsort_ohne_grenze`, `gross_offen`, `durchfuehrung_nie_ja`, `verbrechen_keine_nachsicht`,
`nicht_oeffentlich_nie_anmeldepflichtig`, `befreit_nie_anmeldepflichtig`, `strafenGrund_nein_und_offen`. `tickets_statt_ware` heißt
Rechtsprechungssatz, beide Hälften folgen aber unmittelbar aus der Definition.

**4.2 Falscher oder unvollständiger Satzname im Befund.** `site/befunde.md`: „nie“ bei Tickets belegt `tickets_nie`;
`tickets_statt_ware` gilt nur bis 1 Euro Einsatz und 5 Euro Wert. `Betrieb.lean`, „im Freien (und im Zelt) 22 Uhr“: Das Zelt steht in
keinem der zwei genannten Sätze, nur in `zelt_offen` (ein Werktag). `Verfahren.lean`, „Ohne Eignungsfeststellung … darf nicht
durchgeführt werden“: Diesen Teil zeigt `beispiel_durchfuehrung`, nicht `durchfuehrung_nie_ja`.

**4.3 Nicht-Leerheit von `anmeldepflicht_monoton` nur trivial.** Das Beispiel nimmt `v = v'`. Ein Beispiel mit `.offen` nach `.ja` oder
`.nein` fehlt an dieser Stelle.

**4.4 „Nie“ aus einem Wert.** `grenze_pruefung_500`: „ohne Bewilligung auf Dauer nie“ ist nur für Fassungsraum 800 gezeigt.

**4.5 Fragen.** `frage_gartenfest_22_uhr`: Die Antwort nennt auch Zelte, die Aussage prüft nur `.freies`. Bei anmeldepflichtigen
Veranstaltungen kann der Bescheid eine andere Sperrzeit festlegen (§ 24 Abs 5); genannt ist nur Abs 4. `frage_strafe_ohne_anmeldung`: Zu
§ 43 Abs 11 fehlt, dass die Veranstalterin bei Vorwissen oder mangelnder Sorgfalt daneben verantwortlich ist.

**4.6** `schwelle_mono_besucher` handelt von allen drei Schwellen bei steigender Gesamtzahl; der Befund spricht nur von § 4 Abs 1 Z 1.
`beispiel_betriebsanlage`: „dasselbe gilt für Buschenschankmusik“ (weder Anmeldung noch Anzeige) ist nur für die Anzeige gezeigt.

## Ohne Fund

Keine unerfüllbaren Voraussetzungen. Ungleichungsrichtungen (`vereinfacht_nie_spaeter`, `grossveranstaltung_nie_frueher`,
`frueher_anzeigen_wahrt`, `zu_spaet_nein`, `mehr_als_drei_braucht_alle`, `mindeststrafe_unter_hoechststrafe`) passen zur Prosa. Die
Antworten der Fragen (Ja, Nein, Offen) passen zu den Aussagen. Im Fall `AustrianLawLean/Faelle/Veranstaltung.lean` kein Fund.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Folgetag im Beispiel berichtigt: offen zwischen 3 und 4 Uhr. |
| 2.2 | Ausnahme (Buschenschank in der Silvesternacht) im Befund und in der Lesart genannt. |
| 3.1, 3.2, 3.7 | Docstrings nennen die Voraussetzungen. |
| 3.3 | Fall `.nein` in `einfacherBau_anzeige` bewiesen. |
| 3.4 | Beispiel zu § 5 Z 3 ergänzt; Befund sagt, dass es kein allgemeiner Satz ist. |
| 3.5, 4.4 | Als Beispiel bezeichnet. |
| 3.6, 4.2 | `site/befunde.md` mit Voraussetzungen; Tickets mit `tickets_nie`; Verweis in `WrVG.Verfahren` ergänzt. |
| 4.5 | Fragen um Annahmen und § 43 Abs 11 ergänzt. |
| 4.1, 4.3, 4.6 | Nicht geändert: Entfaltungssätze sind Grenz- und Belegsätze, kein eigener Befund. |
