# Review: Wiener Sozialbetreuungsberufegesetz (§§ 3, 10 bis 13, 16, 18, 18a), 31. 12. 2026

Geprüft: Diff (`AustrianLawLean/WrSBBG/*.lean`, `Fragen/WrSBBG.lean`) gegen den Gesamttext in der Fassung am 1. 1. 2027.
Nur gelesen; kein `lake`, keine RIS-Abfrage. Keine Rechtsauskunft.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine. Mindestalter, Stunden, Einheiten, Jahre, 120/80, 16/32, drei und vier Monate, ein/zwei Wiederholungen,
470 UE, 360 Stunden, zwei Semester und die und/oder-Struktur von § 16 Abs 6 stimmen mit dem Text.

## Klasse 2 (Widerspruch zu Text oder Theorem)

1. `Fragen/WrSBBG.lean`, `frage_wien_altes_recht`: Die Antwort nennt das alte Recht „in der Fassung LGBl. für Wien
   Nr. 4/2008“. § 18a sagt: WSBBG, LGBl. Nr. 4/2008, **in der Fassung LGBl. Nr. 49/2018**. Die Antwort verweist damit
   auf die Stammfassung. Behebung: „LGBl. für Wien Nr. 4/2008 in der Fassung LGBl. für Wien Nr. 49/2018“.
2. `WrSBBG/Ausbildung.lean`, `beispiel_heimhelferin_aufteilung`: Der Docstring („1 200 UE und 1 200 Stunden in zwei
   Jahren erfüllen die Fach-Ausbildung“) gehört zu `beispiel_fach_erfuellt`. Der Satz darunter handelt von der
   Heimhelferin (200/200, Aufteilung 200/0 `nein`, 120/80 `ja`). Docstring verschieben und einen eigenen schreiben.

## Klasse 3 (überzogen, nicht mitbewiesen, fehlende Ausnahmen)

1. `Anerkennung.lean`, „Nicht modelliert“: Die Gleichwertigkeit stecke „als Eingabe in `EWRFall`“. `EWRFall` hat nur
   die drei Felder des Abs 6, keine Gleichwertigkeit (Abs 1).
2. Ebenda: § 16 Abs 3 Satz 2 und 3 (Berechtigung in der Pflegeassistenz; Nachweis der Inhalte „Unterstützung bei der
   Basisversorgung“) sind harte Voraussetzungen der Erteilung, keine Wertung über Gleichwertigkeit. Sie fehlen in der
   Begründung und in jeder Funktion; eigens nennen.
3. `Berufsberechtigung.lean`, `berechtigt`: Nach einer Untersagung (§ 3 Abs 7) gibt es die Berechtigung erst wieder
   auf Antrag und ohne Bedenken (Abs 9). `berechtigt` gibt bei vier `ja` trotzdem `ja`. Abs 7 bis 9 stehen unter „Nicht
   modelliert“, aber nicht, dass sie das Ergebnis ändern. Annahme „nicht untersagt“ im Docstring ausweisen.
4. Ebenda: § 4 (Berufsbezeichnung für EWR-Berechtigte und vorübergehende Dienstleistung) fehlt in allen Modulen und
   Listen, obwohl er neben § 3 zur Führung einer Bezeichnung berechtigt. Auch §§ 5 bis 9 und 19 bis 21 sind nirgends genannt.
5. `Anerkennung.lean`, `nachweisFrisch`: Am Ende hängt eine Handlung (Vorlage). Nach AGENTS.md wäre bei einem Ende am
   freien Tag die Gegenlesart (§ 33 Abs 2 AVG) `offen`; das Modell sagt am 1. 3. 2027 `nein`. Die Lesart ist genannt,
   ein Satz mit beiden Lesarten fehlt. Entweder `rechtzeitigMitOderOhneVerschiebung` nehmen oder begründen.
6. `Ausbildung.lean`: Der Stichtag 19. 11. 2025 gilt auch für die Heimhelferin, obwohl § 10 seit 2014 unverändert ist
   (nur §§ 11 und 12 sind neu). `umfangErfuellt .heimhelfer` gibt für 2020 begonnene Kurse `offen`, mit der falschen
   Begründung, die Zahlen „der früheren Fassung“ seien nicht gelesen. Nur `.fach`/`.diplom` sperren oder § 18a als Grund nennen.

## Klasse 4 (Unschärfen)

1. `entscheidung_fruehjahr_2020_offen`: „auch am rechnerischen Tag“, geprüft wird der 14. 5. 2020; das Ende ist der 15. 5.
2. `fruehjahr2020Von` nennt „COVID-19-VwBG § 1, § 2“, die laut Modulkopf nicht gelesen sind: Paragraphen streichen.
3. `entscheidungFristGewahrt`: Ein Entscheidungstag vor der vollständigen Vorlage gibt `ja` (`nachweisFrisch` fängt den
   entsprechenden Eingabefehler ab). `bestaetigungBis` hat keinen Satz; Grenzsatz ergänzen oder streichen.
4. `whhg_grenze_stichtag` rechnet den 27. 7. 2009 mit einem Text, den der Kopf erst ab 1. 1. 2014 führt. Annahme nennen.
5. `Uebergang.lean`, Befunde: „dreijährig“ steht in Abs 4 **und Abs 6**, genannt ist nur Abs 4.
6. `Fragen/WrSBBG.lean`, Kopf: „Fassung am 31. Dezember 2026“ neben „Fassung ab 1. Jänner 2027“.
7. Abschnitte „Rechtsprechung“ nennen Suchen je Paragraph; der Themenindex belegt nur die Titelsuche. Prüfen oder kürzen.
8. § 16 Abs 6 „wahlweise“ (Wahl des Antragstellers) gegen Abs 7 „eine oder beide“ (Behörde) wird nicht erwähnt.

## Zweiter Durchgang: Blindrechnung und Lean-Aussagen

Die fünf Fragen wurden ohne die Antworten aus dem Gesetzestext beantwortet; alle fünf Urteile stimmen mit dem Modell überein.
Funde zu den Aussagen: falsche Fassungsangabe in `frage_wien_altes_recht` (wie Klasse 2), vertauschter Docstring in `Ausbildung`,
ungenaue Sätze in den Köpfen von `Ausbildung`, `Anerkennung` und `Uebergang`, reine Konstantenvergleiche als Befunde, fehlende
Grenzbeispiele (§ 18 Abs 4, § 16 Abs 6 lit b, § 18 Abs 5, Diplom).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2.1, 2.2 | Fassungsangabe ergänzt, Docstring verschoben. |
| Klasse 3.1, 3.2 | Kopf von `Anerkennung` berichtigt und § 16 Abs 3 Satz 2 und 3 genannt. |
| Klasse 3.3, 3.4 | Annahme ‚nicht untersagt‘ im Docstring; §§ 4 bis 9 und 19 bis 21 unter ‚Nicht modelliert‘. |
| Klasse 3.5 | `nachweisFrisch` gibt am Werktag nach einem freien Fristende `offen`. |
| Klasse 3.6 | § 10 hat eine eigene Grenze (1. Jänner 2014), § 18a als Befugnis benannt. |
| Klasse 4 und zweiter Durchgang | Texte berichtigt, Konstantenvergleiche als ausgewiesen gekennzeichnet, `whhg_nie_ja` und Grenzbeispiele ergänzt. |
| Entscheidungstag vor Vorlage, `heimhelferUmfang` mit mehr Teilstunden als Gesamtstunden | Unmögliche Eingaben, nicht abgefangen; beim Entscheidungstag im Kopf genannt. Sie ändern kein Ergebnis einer möglichen Eingabe. |
