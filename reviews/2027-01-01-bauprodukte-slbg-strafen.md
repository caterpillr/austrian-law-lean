# Review 1. 1. 2027: Salzburger Bauproduktegesetz, Strafrahmen und Zulassungsdauer

Zuerst wurden nur die Gesetzestexte gelesen, dann Module, Fragen und Prüfblätter. Klassen: 1 = falsches Ergebnis oder falsche Lesart, 2 = Überbehauptung oder fehlende Bedingung, 3 = Wortlaut oder Darstellung.
Kürzel: S = `SlbgBauprodG/Strafen.lean`, Z = `SlbgBauprodG/Zulassung.lean`, F = `Fragen/SlbgBauprodG.lean`, AB = `ABGLEICH.md`, PB = `PRUEFBLATT.md`.

## Klasse 1

1. Z Kopf „Geltungsbeginn“ und Doc `befristungZulaessig`: Alte Zulassungen blieben „nach § 20 Abs 4“ gültig. Abs 4 nennt nur „Österreichische Technische Zulassungen und Übereinstimmungszeugnisse“, nicht die Bautechnische Zulassung. Vorschlag: Behauptung streichen; zu Befristungen von vor 2015 ist nichts geprüft (Ergebnis bleibt `offen`; § 20 Abs 3 betrifft nur anhängige Verfahren).
2. S Kopf „Rechtsprechung“, „Übergangsrecht“, Doc `rahmenFuer`: § 1 Abs 2 VStG „gilt hier für § 20 Abs 7“. § 20 Abs 7 stellt auf das Recht „zur Zeit der Erlassung des Bescheides in erster Instanz“ ab, § 1 Abs 2 VStG auf die „Entscheidung“ (laut VwGH Ra 2019/11/0017 auch die Rechtsmittelentscheidung; gespeichert in `ris/vstg1-vwgh.txt`). Vorschlag: Abweichung nennen (Spannung; ob das Land abweichen darf, offen), `neuGuenstiger` mit seinem Zeitpunkt beschreiben, statt „Entscheidungstag“.
3. Z `verlaengerungAntragRechtzeitig`: Ein Antrag nach dem Ablauf ist stets `.nein`, auch wenn der Ablauf auf Samstag, Sonntag oder Feiertag fällt (Ablauf 31. 12. 2033, ein Samstag; Antrag 2. 1. 2034). § 8 Abs 4 („vor Ablauf der Frist“) regelt die Verschiebung nicht, am Ende hängt eine Handlung; nach AGENTS.md („Fristen: Rahmen, Beginn, Richtung“) ist das `offen`. Vorschlag: diesen Fall `offen` (Kalenderbaustein), und sagen, ob `antrag` Einlangen oder Postaufgabe ist.

## Klasse 2

4. S `rahmenFuer`, `.ja`-Zweig, `altes_recht_neu_guenstiger_beispiel`: Eine Mindeststrafe bei gleicher Obergrenze macht den Rahmen nie günstiger. Günstiger kann das neue Recht nur am Tatbestand sein (etwa Z 13, jetzt enger: „energieverbrauchsrelevantes“); dann wäre „2.500 € Mindeststrafe“ die falsche Folge. Vorschlag: bei `.ja` nicht den Rahmen mit Mindeststrafe ausgeben (eigener Ausgang bzw. `offen`) und das Beispiel ändern.
5. S Kopf, `rahmenFuer`: Vorausgesetzt ist, dass die Tat schon nach der Fassung zur Tatzeit strafbar war (§ 1 Abs 1 VStG, § 18 Abs 2 „nach Abs 1“). Z 20a und 20b sind neu, Z 6 („oder verwendet“) und Z 7 bis 11 („in Verkehr bringt“) erweitert. Vorschlag: als Eingabe oder ausdrückliche Annahme führen.
6. S „Befunde“ (auch `befund` in `uebergabe.json`): „gilt nur für Taten ab 1. 8. 2025“ widerspricht dem `.ja`-Zweig; `ab_mindeststrafe_2500` beweist nur den einen Tag 1. 8. 2025, der Doc-Kommentar sagt „Ab dem“. Vorschlag: Satz über alle Tage ab `mindeststrafeBeginn` beweisen oder „am 1. 8. 2025“ schreiben.
7. S `untergrenzeMitMilderung`: Rundet auf ganze Euro auf; § 20 VStG erlaubt „bis zur Hälfte“, bei 2.501 € also 1.250,50 €. AGENTS.md verlangt Geld in Cent. Vorschlag: in Cent rechnen, Rundungslesart entfällt.
8. S `untergrenzeMitMilderung`: Eine einzige Wertung für zwei Merkmale (beträchtliches Überwiegen, Jugendlicher). Ein feststehend Jugendlicher darf bei offener Milderung nicht `none` ergeben. Vorschlag: zwei Eingaben (Tatsache und Wertung).
9. Z `befristungZulaessig`, `verlaengerungZulaessig`: Ein Ende vor dem Beginn (bzw. `neuesEnde` vor `ablauf`) ergibt `.ja`. Vorschlag: unmögliche Eingaben abfangen.
10. Z `befristung_grenze_beispiel`, `hoechstesEnde`: Das Ende am 1. 1. 2032 wird fest `.nein`, obwohl § 8 Abs 4 keine Zählweise nennt (eine Zählung wie § 32 Abs 2 AVG endet am 1. 1. 2032). Vorschlag: dieser eine Tag `offen`; auch nennen, dass die Frist nicht am Tag der Erteilung beginnen muss.
11. F `frage_slbg_ohne_ce_2025`: „Mindestens 2 500 Euro“ ohne den Vorbehalt des § 20 VStG (bis 1.250 €), den das Modul selbst führt. Vorschlag: Halbsatz ergänzen.
12. AB Zeile § 18 Abs 2: Die Inklusivität von „mindestens“ und „bis zu“ sei durch `untergrenze_beispiel` und `ab_mindeststrafe_2500` geprüft; keine Funktion prüft einen Strafbetrag gegen den Rahmen. Vorschlag: Behauptung streichen.
13. AB Zeile § 20 Abs 1 und PB § 4: Grenztag 31. 12. 2014 sei durch `befristung_vor_2015_offen` gedeckt; der Satz rechnet mit 1. 6. 2014. Auch 31. 7. / 1. 8. 2021 hat keinen Satz (AB sagt das). Vorschlag: Beispiele ergänzen.
14. PB Schlussabsatz: „im Kopf offen gelassen“ zur Wochenend- und Feiertagsfrage; der Kopf von Z sagt dazu nichts (siehe 3). AB Schlusssatz: „im Kopf als solche genannt“ zur Lesart beim Mindestbetrag; der Kopf von S nennt keine. Vorschlag: berichtigen.
15. PB § 3: Suche ohne Stichwort auch bei „Justiz“ mit 0 Treffern; gespeichert sind ohne Stichwort nur VwGH und LVwG, und der Kopf von S nennt nur diese. Vorschlag: „Justiz“ streichen oder nachholen.

## Klasse 3

16. Z Doc `hoechstdauerJahre` („Satz 2 und 4“), AB (Satz 2, Satz 4), PB („Sätze 2 bis 4“): Befristung und Verlängerung sind § 8 Abs 4 Satz 4 und 5; Satz 2 ist die Erteilung.
17. Z Doc `fassungBeginn`: „Kundmachung 2015“; es ist LGBl Nr 75/2014, nur das Inkrafttreten ist 2015.
18. S Kopf: Die Ziffern hätten sich „verschoben“; sie sind nicht umnummeriert, sondern inhaltlich geändert, 20a und 20b eingefügt.
19. S Doc `vor_mindeststrafe_kein_mindest` und `altes_recht_ohne_mindest_beispiel`, Z Doc `befristung_sieben_jahre_nein`: widersprüchlich bzw. unverständlich formuliert („gleich wie die Wertung ausfällt, wenn …“). Neu fassen.
20. S `Ergebnis.nichtGeregelt`: Vor 2021 ist die Fassung nur nicht gelesen. Vorschlag: `nichtModelliert`.
21. F `frage_slbg_alt_ohne_mindest`: „hängt vom Bescheid ab“; maßgeblich ist das zur Zeit des erstinstanzlichen Bescheides geltende Recht. „in Verkehr gebracht“ besser „auf dem Markt bereitgestellt“ (Wortlaut Z 5).

## Geprüft ohne Befund

- Strafrahmen: 31. 7. 2025 und 15. 3. 2024 (bei nicht günstigerem neuen Recht) bis 50.000 € ohne Mindestbetrag; 1. 8. 2025 2.500 bis 50.000 €; Richtung und Grenztag stimmen.
- Beginn 1. 8. 2021 (§ 20 Abs 5) und 1. 8. 2025 (§ 20 Abs 7, RIS-Datum der Fassung); `offen` bei offener Günstigkeit.
- Zitate aus § 18 Abs 2 (beide Fassungen), § 20 Abs 7, § 8 Abs 4 und § 1 Abs 2 VStG sind wörtlich; »sogar ungünstiger war« steht im gespeicherten Rechtssatz Ra 2023/03/0103, der das COVID-19-Maßnahmengesetz betrifft.
- Höchstens fünf Jahre (inklusive 31. 12. 2031), Verlängerung bis 31. 12. 2036 ja und bis 31. 12. 2037 nein, Antrag am 31. 12. 2031 ja; 29. Februar `offen`.
- Antworten der Fragen zu sieben Jahren und zum Antrag am 10. 1. 2032 folgen aus § 8 Abs 4 (unter der genannten Annahme zum Ablauf).

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | erledigt: Satz zu § 20 Abs 4 gestrichen; Befristung vor 2015 bleibt `offen`, § 20 Abs 4 nur für ÖTZ und Übereinstimmungszeugnisse genannt (Kopf Zulassung) |
| 2 | erledigt: Zeitpunkt § 20 Abs 7 (erstinstanzlicher Bescheid) und § 1 Abs 2 VStG („Entscheidung“) getrennt genannt; Abweichung offen (Kopf Strafen). Der Rechtssatz Ra 2019/11/0017 ist nicht geprüft und nicht zitiert |
| 3 | teilweise: Ablauf an Samstag oder Sonntag ergibt `offen`; Feiertage als Fristende sind nicht gerechnet und stehen offen im Kopf. Das bleibt eine offene Stelle |
| 4 | erledigt: Beispiel `altes_recht_neu_guenstiger_beispiel` ausdrücklich als Beispiel am Tatbestand gekennzeichnet; eine Mindeststrafe ist kein Günstigkeitsgrund |
| 5 | erledigt: Annahme „Tat nach der Fassung zur Tatzeit strafbar“ im Kopf |
| 6 | erledigt: `am_1_8_2025_mindest_2500` (vorher `ab_mindeststrafe_2500`), Befunde angepasst |
| 7 | erledigt: Untergrenze in Cent (`mindest * 50`, `mindest * 100`), `untergrenze_ungerade` = 125 050 Cent |
| 8 | offen: die zwei Voraussetzungen des § 20 VStG bleiben eine Wertung; im Kopf unter Nicht modelliert genannt |
| 9 | erledigt: Ende vor Stichtag und unmögliche Verlängerungsdaten ergeben `offen` (`befristung_ende_vor_stichtag_offen`) |
| 10 | erledigt: Tag nach dem Höchstende (1. 1. 2032) ist `offen`, nicht `nein` (`befristung_grenze_beispiel`) |
| 11 | erledigt: Antwort der Frage zur Milderung bis 1 250 Euro (§ 20 VStG) ergänzt |
| 12 | erledigt: ABGLEICH neu gefasst, ohne Behauptung zur Strafbetragsprüfung |
| 13 | erledigt: Grenztage im Prüfblatt und ABGLEICH richtig benannt; 31. 7./1. 8. 2021 ist nicht als Satz gefasst |
| 14 | erledigt: Schlusssätze in PRUEFBLATT und ABGLEICH neu gefasst |
| 15 | erledigt: Justiz ohne Stichwort steht als „nicht abgefragt“ im Prüfblatt |
| 16 | erledigt: Satzzählung § 8 Abs 4 (Befristung Satz 4, Verlängerung Satz 5) |
| 17 | erledigt: „Kundmachung 2015“ durch „in Kraft seit 1. 1. 2015“ ersetzt |
| 18 | erledigt: „verschoben“ durch „geändert“ (Z 6 und 7 bis 11 erweitert, Z 20a und 20b neu) |
| 19 | erledigt: Docs der Beispiele neu gefasst |
| 20 | erledigt: `nichtGeregelt` → `nichtModelliert` |
| 21 | erledigt: Frage zum Bescheid neu gefasst, „auf dem Markt bereitgestellt“ |
