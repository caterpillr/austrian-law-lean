# Review p1230-1: Abstände und Personenaufzug (Oö. BauTG, Sbg. BGG)
Schritt 1 nur mit Gesetzestext, Fragen und Signaturen, dann Vergleich. Kein Lean-Lauf; Befunde aus dem Code gelesen. Keine neuen RIS-Abrufe.

## Klasse 1 (falsches Rechtsergebnis)
1. `OoeBauTG/Abstaende.lean`, `ergebnis`/`Vorhaben.weitereAusnahmen`: § 40 Z 4 ist keine Ausnahme, sondern erlaubt der Behörde GRÖSSERE Abstände. `{muster with weitereAusnahmen := true}` mit vorgeschriebenem größerem Abstand gibt `eingehalten` (der Zahlentest läuft vorher). Umgekehrt gibt Z 4 bei zu kleinem Abstand `offen` statt `unterschritten`. Abhilfe: eigenes Feld für die Z-4-Vorschreibung, vor `eingehalten` geprüft (Vorschreibung → `offen` oder vorgeschriebener Abstand als Eingabe).

## Klasse 2 (irreführend)
2. `Abstaende.lean`, Annahme 3b, Feld-Docstring `weitereAusnahmen`, `frage_ooe_abstand_zehn_meter`: „Ausnahmen Z 4 (Brandschutz), Z 4a (Gewässer, Alm)“ vermischt § 40 Z 4 mit § 41 Abs 1 Z 4 (Gewässer) und 4a (Alm).
3. `frage_ooe_abstand_zehn_meter`: „Mit 3,33 m reicht es nicht“ nennt die Ausnahmen des § 41 Abs 1 Z 1, 2, 3, 5 nicht (etwa geschlossen bebautes Gebiet: dann kein Abstand nötig).
4. `OoeBauTG` (`Abstaende`, `Aufzug`): § 53 Abs 3 Satz 2 fehlt: bei Zu- und Umbauten von am 1.7.2013 bestehenden Anlagen kann die Behörde „weitere Ausnahmen“ zulassen (nicht auf Abs 1 Z 1 bis 6 beschränkt; technisch unmöglich, Denkmal/Ortsbild, unverhältnismäßig). `ergebnis` gibt für einen solchen Zubau sicher `unterschritten`, `aufzugsPflicht` sicher `ja`; weder Eingabe noch „Nicht modelliert“. PRUEFBLATT („Abs 1 nennt Abstände nicht“) übersieht Abs 3.
5. `frage_sbg_garage_neun_meter`: „Unter 2 m braucht es die formgerechte Zustimmung der Nachbarn; die Antwort ist dann Nein“ ist widersprüchlich; mit Zustimmung ist es erlaubt. Richtig: „ohne Zustimmung Nein“.
6. `SbgBebauungsG/Abstaende.lean`, Kopf und `unterirdisch`: „Feststellung als Eingabe (`unterirdisch`)“ bzw. „Die Eingabe „unterirdisch““: eine solche Eingabe gibt es nicht; `unterirdisch` ist der Funktionsname, die Eigenschaft ist stillschweigend vorausgesetzt. (L02 sagt zudem „grundsätzlich“.)

## Klasse 3 (kleiner)
7. `ergebnis`: `unterschreitungAbs2`, `aufstockung` geben `offen`, auch wenn der Verstoß feststeht (Wand zu nah neben einem Balkon; Aufstockung mit Teil über 9 m, § 41 Abs 1 Z 6 Schlusssatz).
8. `z5Erfuellt`/`laengeSummeCm`: Summe über alle Nachbarseiten ist eine fest verdrahtete Lesart von lit c („im jeweiligen Abstand“), nicht als Lesart genannt. Zusätzlich verlangt der Code `0 < laengeSummeCm` ohne Erklärung.
9. `Abstaende.lean`: § 1 Abs 3 (nur soweit die Oö. BauO 1994 gilt) steht nicht im Dateikopf (PRUEFBLATT sagt, doch).
10. `Aufzug.lean`, Befunde/„Nicht modelliert“: § 31 Abs 2 sagt, die Aufzugspflicht besteht (anpassbarer Wohnbau) „nur im Rahmen des § 25 Abs. 3“; der Verweis auf eine mögliche Pflicht aus § 31 ist insoweit überholt. Annahme 1 nennt § 2 Z 7/8 nicht (Dachgeschoß zählt, Dachraum nicht).
11. Beispiel „Fluchtniveau“: 10 m hohes Gebäude mit Fluchtniveau über 22 m ist unmöglich. Beispiel „Firstlinie“: First bei 0 cm trotz äußerster Teile bei 200 cm ebenso. Modell fängt beides nicht ab.
12. `nebenanlageDarf`: `anderesRegeltAbstand` gibt `offen`, auch wenn Z 1, 3, 4 oder 5 feststehend verletzt sind (dann `nein`). `nachbarStimmtHoeheZu` nennt die Form (Schlussteil) nicht.
13. `unterirdisch`: Voraussetzungen von Abs 5 Satz 2 sind keine Eingabe (Ergebnis nie `unterschritten`; im Kopf nur knapp genannt). `unterirdisch_zwei_meter`: „darunter nur Bewilligung“ beweist der Satz nicht.
14. `grenzabstand_breite_monoton`: Docstring „nie unter 4 m, sie hilft aber“; bewiesen ist nur Monotonie.
15. `frage_sbg_abstand_acht_meter`: es fehlen „nicht gegen eine Verkehrsfläche“ (dort Baufluchtlinie) und dass die 8 m bis Gesimse/Traufe ab gewachsenem Gelände zählen.
16. § 27 Abs 1 und 3 Sbg. (Bestand, rechtskräftige Bewilligungen): `grenzabstand` sagt `unterschritten`; nur im Kopf vermerkt, keine Eingabe.

## Geprüft ohne Befund
Zitate (§ 40, § 41, § 25 Abs 3, 5, 7a) stimmen; Grenzen 300/900/901, 400, 3/4-Formel, Firstlinie, 10/4 m stimmen. VwGH Ro 2023/06/0014 (J01) und Ra 2025/06/0197 (L02): ECLI und wörtliche Stellen stimmen mit dem Cache. § 29 Abs 7 (Stichtag, anhängige Verfahren) passt. Alle vier Antworten beginnen mit „Ja“ und sind im Grundfall richtig.

## Gelesene Abschnitte und Wirkung (für das Prüfblatt)
- Oö § 1, § 2 (alle Z): § 1 Abs 3 und Z 7/8, 13, 14, 27 berühren Eingaben (Befunde 9, 10).
- Oö § 25, § 31: § 31 Abs 2 stützt das `nein` (Befund 10). § 26–30, § 32 Abs 1: kein Einfluss.
- Oö § 40, § 41: Befunde 1–3, 7, 8. § 42–§ 52: kein Einfluss auf modellierte Ergebnisse (§ 49 Einfriedungen nicht erfasst).
- Oö § 53: Abs 3 ändert Ergebnisse (Befund 4). § 86–88: kein neuer Einfluss.
- Sbg § 1 Abs 3, § 2, § 26, § 26a, § 28: kein Einfluss. § 25: oben. § 25a: ändert das Front-Ergebnis nicht (nur vortretende Teile; „Nicht modelliert“). § 27: Befund 16. § 29: passt. Im BGG-Teil gelesen keine Höhendefinition außer § 25 Abs 3.
- Nicht gelesen: Oö § 3–24, § 32 Abs 2–§ 39, § 54–85; Sbg § 3–24a, § 30 ff.; ROG 2009.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1, 2 | behoben: eigene Eingabe `groessererAbstandVorgeschrieben` (§ 40 Z 4), dann nie `eingehalten` |
| 3, 5, 15 | behoben: die Antworten der Fragen nennen die Bedingungen |
| 4 | beschrieben: § 53 Abs 3 als Annahme und unter „Nicht modelliert“; `unterschritten` gilt vorbehaltlich |
| 6, 9, 10, 14 | behoben: Kopf und Docstrings |
| 7, 12 | offen gelassen: `offen` statt eines feststehenden Verstoßes ist zurückhaltend, nicht falsch |
| 8, 11, 13, 16 | offen gelassen: Lesart zur Summe der 15 m, unmögliche Eingaben in Beispielen, Voraussetzungen des Abs 5 Satz 2 und Bestand nach § 27 stehen im Kopf oder sind geringfügig |
