# Review: Wiener Veranstaltungsgesetz 2020 (WrVG, Fall, Fragen), 22. 12. 2026

Semantische Prüfung gegen die konsolidierte Fassung vom 20. 12. 2026 (offline; Rechtsprechung nur, soweit im Modulkopf zitiert; kein Build).
Klassen: 1 falsch, 2 irreführend, 3 Verbesserung, 4 Prosa.

## Klasse 1

**1.1 Anzeige nach § 5 Z 2 und 3 entfällt bei Anmeldepflicht.** `WrVG/Anmeldung.lean`, `anzeigepflichtW` (ebenso
`anmeldepflicht_und_anzeigepflicht_nie_beide`, `anzeigepflicht_feststehend_nein`, `example` zur Lesart § 5 Z 2, Befund „nie beides“).
Nur § 5 Z 1 sagt „die nicht anmeldepflichtig sind“. § 14 Abs 3: „Die Aufstellung einer mobilen Anlage ist spätestens vier Wochen vorher
… anzuzeigen“; § 15 Abs 3: Aufstellung und Entfernung von Spielapparaten „mindestens eine Woche vorher schriftlich anzuzeigen“. Beide
gelten ohne Vorbehalt. Gegenbeispiel: Spielapparate bei einer Veranstaltung mit 300 Personen: Modell `.nein`; bei offenem
Gefahrenpotenzial `.offen`. Vorschlag: `nicht anmeldeGrundW` nur auf Z 1 (höchstens noch Z 4, als Lesart) anwenden; Sätze, Befund und
Lesart anpassen.

**1.2 § 24 Abs 3 wird auf Zelte angewendet.** `WrVG/Betrieb.lean`, `Ort.freiesOderZelt`, `sperrzeit`. Abs 1 nennt „im Freien oder in
Zelten“, Abs 3 nur „Für Veranstaltungen im Freien“ (Abs 2 nur „in Räumlichkeiten“). Für ein Zelt gibt das Modell in der Silvesternacht
2 Uhr, im Volksbelustigungsort 1 Uhr, bei Heurigenmusik 23 bzw. 23:30 Uhr, obwohl der Wortlaut dort keine Abweichung von 22 Uhr
nennt. Vorschlag: `Ort.zelt` eigens führen; ohne Sonderfall 22 Uhr, mit Sonderfall des Abs 3 offen (Lesart im Kopf).

**1.3 § 15 Abs 5 ohne seine erste Voraussetzung.** `WrVG/Spielapparate.lean`, `Betriebsstaette`, `anzahlZulaessig`. Text: „In
Betriebsstätten **für den Betrieb von Unterhaltungsspielapparaten** können auch mehr als drei Apparate aufgestellt werden“; Abs 4 gilt
für „jede Betriebsstätte (Gewerbebetrieb, Veranstaltungsstätte, etc.)“. Gegenbeispiel: ein Gasthaus mit 500 m², WC, Eignung und
Barrierefreiheit darf nach dem Modell vier Geräte aufstellen. Die im Kopf erklärte Lesart streicht ein Tatbestandsmerkmal. Vorschlag:
Pflichtfeld `betriebsstaetteFuerSpielapparate` (oder Wertung) ergänzen.

## Klasse 2

**2.1 „Dem Verein droht“ der Strafrahmen.** `Faelle/Veranstaltung.lean`, Sachverhalt, Docstring `faell_sperrzeit`. Nach § 43 Abs 11
obliegen bei rechtswirksam bestelltem Geschäftsführer (hier Pflicht) die Pflichten diesem, und die Strafen sind gegen ihn zu verhängen;
die Veranstalterin ist nur bei Vorwissen oder mangelnder Sorgfalt „neben“ ihm verantwortlich. Vorschlag: so formulieren.

**2.2 Personenzahl: dritte Lesart fehlt.** `WrVG/Verfahren.lean`, `gross`. § 16 Abs 5 und § 17 Abs 3 sagen „Personenzahl“, nicht
„Besucher“; § 16 Abs 2 Z 1 lit c unterscheidet Besucher und „sonst anwesende Personen“. 4 990 Besucher und 50 weitere Personen ergeben
im Modell sicher `.nein`. Vorschlag: sonst Anwesende als Eingabe (dann `.offen`) oder die Lesart „nur Besucher“ ausweisen.

**2.3 Freispiele zwischen 1 und 2 Euro: Gegenlinie im Rechtssatz verschwiegen.** `WrVG/Spielapparate.lean`, Befund „Einsatz und
Gewinn“, `grenzenEingehalten`. Der selbst zitierte Rechtssatz Ra 2021/02/0172 nennt 1 Euro Höchsteinsatz als Voraussetzung auch neben
den fünf Freispielen. `.offen` ist vertretbar (Fall betraf Waren), der Kopf sagt aber nur „lässt der Text offen“. Vorschlag: den
Rechtssatz als Argument für `nein` nennen.

## Klasse 3

**3.1 Nachsicht für bestimmte Veranstaltungsarten.** `WrVG/Zuverlaessigkeit.lean`, `nachsicht`. § 9 Abs 1: „für alle oder bestimmte
Veranstaltungsarten“. Ist die Wiederholung nur bei manchen Arten nicht zu befürchten, besteht die Pflicht insoweit; `.nein` →
`keinePflicht` bildet das nicht ab. Vorschlag: Funktion je Veranstaltungsart lesen und so dokumentieren.

**3.2 Fristbeginn in § 17 Abs 3.** `WrVG/Verfahren.lean`, `entscheidungsTag`. Abs 3 nennt kein auslösendes Ereignis; „ab Einlangen der
vollständigen Anmeldung“ ist aus § 16 Abs 5 übernommen. Als Lesart ausweisen.

**3.3 Unmögliche Zahlen.** `Verfahren.Besucher`: `gleichzeitig > insgesamt` wird nicht abgefangen (`gross ⟨6000, 0⟩ = .ja`).

**3.4 Ausland.** `ausschlussgrundW`: § 6 Abs 4 (vergleichbare ausländische Straftatbestände) steht nur unter „Nicht modelliert“; im
Docstring von `Verurteilung` sagen, dass solche Verurteilungen mit einzutragen sind, sonst wirkt `.nein` zu weit.

## Klasse 4

**4.1** `Anmeldung.lean`, Befund „Wertung offen“: Es fehlen die Bedingungen öffentlich und nicht befreit (§ 2 Abs 3 und 4).
**4.2** `Anmeldung.lean`, `staetteGeeignetFestgestellt`: § 23 Abs 8 verlangt „dafür“ (für die Musikdarbietung) als geeignet festgestellt.
**4.3** `Spielapparate.lean`: § 15 Abs 4 Satz 2 (was eine Betriebsstätte ist) steht weder im Modell noch unter „Nicht modelliert“.
**4.4** `Faelle/Veranstaltung.lean`: § 9 spricht vom Ausschluss „von der Durchführung einer Veranstaltung“; ob Person A als
Geschäftsführung Nachsicht erhalten kann, sagt er nicht.

## Ohne Fund

Schwellen § 4 (300, 200, 120, mehr als 50), § 6 Abs 3 Z 1 (mehr als 3 Monate, mehr als 180 Tagessätze), Strafrahmen § 43 samt
Mindeststrafe, Entscheidungsfristen (Zahlen, Spanne nach § 33 Abs 2 AVG), Rückwärtsfristen, Wochentagslesarten der Sperrzeit, § 21.
Alle Fragen beginnen mit Ja, Nein oder Offen. § 47 ist im Kopf zutreffend wiedergegeben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 § 5 Z 2 bis 4 | „nicht anmeldepflichtig“ gilt nur noch für Z 1; `anmeldepflicht_und_anzeigepflicht_nie_beide` ersetzt durch `musik_nie_beide`, `anzeigepflicht_feststehend_nein` mit den Voraussetzungen; Gegenlesart § 3 Abs 1 im Docstring von `anzeigepflichtW`. |
| 1.2 Zelte | `Ort.zelt`: ohne Sonderfall 22 Uhr, mit Sonderfall des Abs 3 offen (`zelt_offen`). |
| 1.3 § 15 Abs 5 | Pflichtfeld `fuerSpielapparate`. Zusätzlich beim Nachlesen: § 36 Abs 3 (in Volksbelustigungsorten gelten Abs 4 und 5 nicht) fehlte, ergänzt (`volksbelustigungsort_ohne_grenze`). |
| 2.1 Strafe trifft wen | Fall und Frage nennen § 43 Abs 11. |
| 2.2 sonst anwesende Personen | Feld `Besucher.sonstige`; `nein` nur, wenn auch mit ihnen nicht mehr als 5 000. |
| 2.3 Freispiele | Bleibt `offen`; Gegenargument aus Ra 2021/02/0172 im Kopf. |
| 3.1 Teil-Nachsicht | Docstring: je Veranstaltungsart zu lesen. |
| 3.2 Fristbeginn § 17 | Als Lesart ausgewiesen. |
| 3.3 gleichzeitig > insgesamt | Als Voraussetzung am Feld benannt, nicht abgefangen. |
| 3.4 Ausland | Docstring von `Verurteilung`. |
| 4.1, 4.2, 4.4 | Befund, Feldbeschreibung und Falltext berichtigt. |
| 4.3 Betriebsstätte | Unter „Nicht modelliert“: Was eine Betriebsstätte ist, ist Eingabe. |
