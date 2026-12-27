# Review NÖ Bestattungsgesetz 2007, Rest, Teil B (27. Dezember 2026)

Umfang: `NOeBestG/Grabstellen.lean`, `NOeBestG/Gebuehren.lean`, `Fragen/BestattungNoeRest.lean`, die Kopfänderungen in `Grab.lean` und
`Bestimmung.lean`. Erst eigene Antworten aus dem Gesetzestext, dann Vergleich. Geprüft gegen die zwischengespeicherte Fassung heute,
2015 und 2019 und die Entscheidungstexte; ohne RIS-Abfrage, ohne `lake`.

Klassen: 1 = falsches Ergebnis, 2 = fehlende Bedingung oder falsche Behauptung, 3 = kleiner.

| Nr | Kl. | Stelle | Befund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Grabstellen.denkmalEigentum`, Konstruktor `Denkmal.bleibtDerPerson`; Sätze `covid_offen`, `denkmal_bleibt_bei_rechtzeitiger_entfernung` | `uebertragen = true` ergibt `.bleibtDerPerson`. Nach § 29 Abs 4 wurde das Eigentum dann nachweislich an die **neue** benützungsberechtigte Person übertragen; die bisherige behält es gerade nicht. Gegenbeispiel: `denkmalEigentum ⟨2026,3,2⟩ none true`. Die Ausnahme verhindert nur den Übergang auf die Gemeinde. | Eigener Ausgang `neueBerechtigtePerson`; Docstrings und die beiden Sätze anpassen. |
| 2 | 2 | `Fragen.frage_sperre_gemeindemitglied`; `Grabstellen.gemeindemitglied_nie_abgelehnt` (auch Modultabelle) | Antwort „Bei einem Gemeindemitglied darf der Antrag nicht abgelehnt werden“ und Name „nie abgelehnt“ gelten nicht allgemein: § 26 Abs 5 erlaubt bei mehreren Friedhöfen die Ablehnung für einen bestimmten Friedhof (Auflassung, Raummangel, Teilgebiet), auch bei Gemeindemitgliedern (`bestimmterFriedhofAblehnbar` kennt keine Bindung). Außerdem „Ihr Vater **war** Gemeindemitglied“: Ein früheres Mitglied zählt nur als langjähriges. | „Ihr verstorbener Vater war bis zu seinem Tod Gemeindemitglied … Nein, wegen der Sperre nicht. Für einen bestimmten von mehreren Friedhöfen kann es andere Gründe geben.“ Satz etwa `…_trotz_sperre`. |
| 3 | 2 | `Grabstellen.bestimmterFriedhofAblehnbar` | Ergibt `some false`, wenn kein Grund des Abs 5 vorliegt. Für Gemeindefremde bei kundgemachter Sperre (Abs 4 Satz 2) darf der Antrag trotzdem abgelehnt werden; „darf … abgelehnt werden“ in Abs 5 schließt andere Gründe nicht aus. Die Antwort auf „Darf das Ansuchen abgelehnt werden?“ ist dann falsch. | Docstring und Name auf „nach Abs 5“ einschränken oder `ablehnbar` mit einbeziehen. |
| 4 | 2 | `Fragen.frage_verlaengerungsgebuehr`, `frage_eigenleistung`, `frage_rueckerstattung` | §§ 34 bis 39 gelten nur für Bestattungsanlagen **der Gemeinde**. Keine der drei Fragen sagt „Gemeindefriedhof“; auf einem konfessionellen Friedhof sind „Nein“/„Ja, die Gemeinde hat … zurückzuzahlen“ falsch. | „auf einem Gemeindefriedhof in Niederösterreich“ in jede Frage. |
| 5 | 2 | `Gebuehren.guthabenSpanne`, Satz `rueckerstattung_faelle` | Verzicht im Jahr der Begründung (oder der Zahlung vor Beginn des neuen Zeitraums; § 27 Abs 8: Lauf ab nächstem 1. Jänner) ergibt `none`: `guthabenSpanne ⟨2025,3,1⟩ 10000 10 2035`. Der Anspruch besteht (`rueckerstattungAnspruch` = ja), und nach der im Kopf genannten Lesart (Anteil der noch nicht begonnenen Kalenderjahre) wäre die Untergrenze die ganze Gebühr. Code und Kopf widersprechen sich. | Für `verzicht.jahr + dauerJahre = endeJahr` die Spanne `⟨g, g⟩` liefern (oder die Lücke im Kopf als offen begründen). |
| 6 | 2 | Kopf `Grabstellen`, „Nicht modelliert“ | „§ 31 Abs 1 Satz 2 außer als Person der Anzeige“: Im Modul gibt es zu § 31 Abs 1 gar nichts (keine Funktion zur anzeigenden Person). Behauptung falsch. | „§ 31 Abs 1 (Anzeige der Bestattung; Strafe in `Strafen`)“. |
| 7 | 3 | `denkmalEigentum`, `umbettungZulaessig`, `untersagungRechtzeitig` mit `covidZeit` | Offen, wo das Ergebnis feststeht: Eine Unterbrechung könnte nur verlängern. Bescheid am 20. 3. 2020 nach Anzeige am 2. 3. (18 Tage) ist jedenfalls rechtzeitig; Entfernung am 1. 6. 2020 bei Kundmachung 1. 3. liegt im rechnerischen Zeitraum; Umbettung vor dem rechnerischen Ende ist jedenfalls unzulässig. Satz `covid_offen` schreibt das fest. | Zuerst das rechnerische Ende prüfen, `offen` nur danach. |
| 8 | 3 | `Gebuehren.verlaengerungFaelligBis` | Fester 31. Dezember ohne Fristbaustein. 31. 12. 2028 ist ein Sonntag; die Gebühr ist eine Gemeindeabgabe (§ 108 Abs 3 BAO, so in `Grab.entzugMitEndeVon`). Auch § 27 Abs 7 (Zahlung noch binnen eines Monats nach Verständigung) fehlt im Docstring „Letzter Tag“. | Verschiebung als offene Lesart oder benennen; auf § 27 Abs 7 hinweisen. |
| 9 | 3 | `Gebuehren.vorschreibbar` | Docstring „darf nur vorgeschrieben werden, wenn“ (notwendige Bedingung), Ergebnis aber `some true` = „vorschreibbar“, ohne Gebührenart, Tatbestand (§ 38) usw. | Umbenennen (`vorschreibungsGrundlage`) oder Docstring einschränken. |
| 10 | 3 | `anteiligeGebuehrNoetig`, `beerdigungsgebuehrCent` | Identität bzw. Konstante (AGENTS.md, „keine Scheinparameter“); für die Eigenleistung nur ein Zahlenbeispiel statt Satz `f … a = f … b`. | Satz ergänzen; Identität streichen. |
| 11 | 3 | Kopf `Gebuehren` „Eigenleistungen“, `frage_eigenleistung` | LVwG-AV-592/001-2019 betraf vom beauftragten Bestatter und Steinmetz erbrachte Arbeit, nicht eigenes Mithelfen, und verweist einen Ersatzanspruch als zivilrechtliche Forderung ab vom Abgabenverfahren. Die Antwort „keine Grundlage“ gilt für die Gebühr. | „… für die Gebühr keine Grundlage; ein zivilrechtlicher Ersatzanspruch ist damit nicht entschieden.“ |
| 12 | 3 | `frage_selbst_ueberfuehren` | „ist vorher anzuzeigen“: § 18 Abs 1 sagt „spätestens am Tag der Überführung“; Abs 3 Z 1 nimmt Anatomie, angeordnete Obduktion und Thanatopraxie auch über Gemeindegrenzen aus. | „zur Bestattung in eine andere Gemeinde … spätestens am Tag der Überführung“. |
| 13 | 3 | `frage_verlaengerungsgebuehr` | „die Gebühr, mit der das Recht begründet wird“ liest ein Laie als den einst selbst bezahlten Betrag; § 36 Abs 3 vergleicht Gebührensätze („die Grabstellengebühr“). | „höher als die Grabstellengebühr der Gebührenordnung“. |
| 14 | 3 | Docstring `Grabstellen.denkmal_grenze` | Stehengebliebene Arbeitsnotiz („Endet die Frist an einem Samstag (… 7. Juli, Dienstag; … 11. August, Dienstag …)“, „4. April/5. April“ ohne Aussage im Satz). | Nur den 15. April / 15. August / 17. August beschreiben. |
| 15 | 3 | Kopf `Bestimmung`, „Rechtsprechung“ | „`urneBewilligungW` ist nur für diesen Fall gemeint (`NOeBestG.Anlagen`)“: Die Funktion steht in `Bestimmung` selbst; die Klammer führt irre. | „(die Anlage selbst: `NOeBestG.Anlagen`)“. |

Ohne Befund: Wortlautzitate in beiden Köpfen (§§ 26 Abs 4, 31 Abs 2 und 3, 32 Abs 2, 33 Abs 3 und 4, 34, 36 Abs 3, 38 Abs 2, 39);
Geltungsbeginn (§ 26 Abs 1, §§ 29 Abs 1, 33 Abs 5, 35 bis 38 gegenüber 2015 und 2019); Grenztage 2. 7./3. 7. 2026, 15./17./18. 8. 2026,
30./31. 3. und 4./7. 4. 2026; LVwG-AV-639/001-2019 und AV-1073/001-2018; VwGH Ro 2023/11/0017 Rz 39; Antworten zu Krankenhaus,
Obduktion, Hausaufbahrung, Erdgrab, Urne und (im Ergebnis) Grabstein; die Verweise im Kopf von `Grab.lean`.

## Erledigung

| Nr | Stand | Änderung |
|---|---|---|
| 1 | behoben | Neuer Ausgang `Denkmal.neueBerechtigtePerson`. |
| 2 | behoben | Frage neu gefasst; Satz heißt `sperre_wirkt_nicht_bei_bindung`. |
| 3 | behoben | Funktion heißt `friedhofAblehnbarNachAbs5`; Docstring verweist auf Abs 4. |
| 4 | behoben | Die drei Fragen nennen den Gemeindefriedhof. |
| 5 | behoben | Verzicht im Jahr vor Beginn der Dauer gibt die ganze Gebühr. |
| 6 | behoben | § 31 Abs 1 als nicht modelliert genannt. |
| 7 | behoben | Bis zum rechnerischen Ende feststehend, danach `offen`; ein nicht entferntes Denkmal geht auf die Gemeinde über. |
| 8 | behoben | `verlaengerungRechtzeitig` mit dem Fristbaustein; Hinweis auf § 27 Abs 7. |
| 9 | behoben | Umbenannt in `vorschreibungsGrundlage`. |
| 10 | behoben | Identität gestrichen; Satz `eigenleistung_unerheblich`. |
| 11 | behoben | Kopf und Frage auf die Gebühr beschränkt. |
| 12 | behoben | ‚zur Bestattung‘ und ‚spätestens am Tag der Überführung‘. |
| 13 | behoben | ‚Grabstellengebühr der Gebührenordnung‘. |
| 14 | behoben | Docstring neu. |
| 15 | behoben | Klammer berichtigt. |
