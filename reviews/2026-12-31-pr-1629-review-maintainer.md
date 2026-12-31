# Review PR #1629 (unabhängige Lesung, 31. 12. 2026)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

## Zahl je Klasse

| Klasse | Zahl |
|---|---|
| K1 falsches Rechtsergebnis | 0 |
| K2 Widerspruch zum Text / unehrlich | 2 |
| K3 fehlende Prüfung oder Ausnahme | 4 |
| K4 Text | 9 |

Vor dem Merge beheben: Befunde 1, 2, 3, 7, 8 und 10.

## K2

**1. `NOeStrG/Laerm.lean:166` `meldungBis` für Stufe 2 liefert ein unmögliches Datum.**
§ 19 Abs 3: „… jeweils spätestens binnen einem Monat nach den in Abs. 1 genannten Terminen …“.
Das Modell nimmt für `.feststellungStufe2` den Abs-1-Termin mit demselben n. Für n = 0 ergibt das den 30. 6. 2010. Festzustellen ist nach Abs 2 aber erst bis 31. 5. 2013, gemeldet würde also drei Jahre vor der Feststellung. Die Behebung aus der früheren Gegenlesung ist damit unvollständig.
Vorschlag: der erste Abs-1-Termin nach dem Abs-2-Termin (2015, 2020, …) oder `offen`, die Lesart im Kopf nennen, das Beispiel „Stufe2 3 = Stufe1 3“ anpassen. Kandidat für eine Fehlerseite: §§ 20 Abs 5 und 21 Abs 5 nennen „Abs. 1 und 2“.

**2. `OoeGO/Sitzung.lean:41` Kopfsatz ist falsch.**
Behauptet: „der Beginn der Wochenfrist des § 45 Abs 2 ist seither das Einlangen beim Gemeindeamt“.
§ 45 Abs 2 neu: „… unter Anschluss des schriftlichen Verlangens binnen einer Woche einzuberufen. Spätestens innerhalb eines Monats ab dem Einlangen des Verlangens beim Gemeindeamt hat die Sitzung des Gemeinderats stattzufinden.“
Das Einlangen beim Gemeindeamt ist beim Monat genannt, bei der Wochenfrist nennt der Text keinen Beginn.
Vorschlag: „neu ist die Monatsfrist ab Einlangen beim Gemeindeamt, in der die Sitzung stattfinden muss“.

## K3

**3. `NOeStrG/Bewilligung.lean:233` `parteistellungErloschen` und die Fristenzeile ohne Postlauf.**
`einwendung` ist „der Tag, an dem die Einwendungen eingebracht wurden“. Wer am letzten Tag zur Post gibt, ist nach § 33 Abs 3 AVG rechtzeitig. Gibt ein Aufrufer den Eingangstag an, erlischt die Parteistellung fälschlich.
Vorschlag: im Docstring und in `site/beitraege/fristen/NOeStrG.md` „Aufgabe zur Post genügt“ ergänzen oder `postAufgabe` wie bei den Bauprodukten führen.

**4. Bauprodukte: die Verordnung (EU) 2024/3110 kommt nirgends vor.**
Burgenland § 2a Abs 4 und Vorarlberg § 3 Abs 4 verweisen laut den Modulen auf die Verordnung (EU) Nr. 305/2011. Deren Nachfolgerin wird stufenweise anwendbar. Der Text von 2024/3110 wurde für dieses Review nicht gelesen.
Vorschlag: eine Annahme in den Modulköpfen („Verhältnis zur VO (EU) 2024/3110 nicht geprüft“).

**5. `BgldBauprodG/Zulassung.lean:141` `registrierungVoraussetzungen`.**
Die Bedingung des § 8 Abs 5 („für die harmonisierte technische Spezifikationen nicht vorliegen“) ist weder Eingabe noch ausgewiesene Annahme.
Vorschlag: im Docstring als Annahme nennen oder als Parameter führen.

**6. `WrSBBG/Anerkennung.lean` § 16 Abs 10, Viermonatsfrist.**
Der Kopf sagt: „Eine Rechtsfolge des Versäumens nennt der Text nicht“. Für Betroffene ist der nächste Schritt die Säumnisbeschwerde (§ 8 Abs 1 VwGVG, gesetzliche Entscheidungsfrist).
Vorschlag: im Kopf und in der Antwort darauf hinweisen.

## K4

**7. `site/beitraege/befunde/APneu.md`, neue Zeilen.**
„Ob das Produkt dann verkauft werden darf, lässt das Modell offen“ ist eine Aussage über das Modell. Befunde sollen am Text hängen: „Ob das Produkt dann verkauft werden darf, ergibt sich aus dem Text nicht eindeutig.“ Außerdem „gibt es seit 2027“ besser „ab 2027“.

**8. `Fragen/NOeLvbgRegeln.lean`: Personenkreis fehlt.**
`frage_noe_stellungnahme_spaet` (Z. 45), `frage_noe_schweigen_ende` (51), `frage_noe_hoeherversicherung_beginn` (57) und `frage_noe_lehrer_urlaub` (63) sagen nicht, dass das alte Vertragsbedienstetenrecht gemeint ist. § 1 Abs 1 NÖ LBG erfasst privatrechtliche Dienstverhältnisse zum Land; andere NÖ-LVBG-Module sagen das unter „Für wen“. „Seit 2010“ als Vertragslehrperson ist ohne diesen Zusatz zweifelhaft.
Vorschlag: „nach dem alten Vertragsbedienstetenrecht“ in die vier Fragen und den Abschnitt „Für wen“ in die Köpfe von `Freistellung`, `Gesundheit`, `Nebengebuehren`, `Sondergruppen`. `frage_noe_dienstpruefung_frist` (69) setzt eine Aufnahme nach altem Recht im Jahr 2027 voraus, die im Alltag kaum vorkommt: streichen.

**9. `Fragen/BauprodukteZulassung.lean` `frage_bgld_ohne_zeichen`.**
Die Antwort „Offen“ verschweigt, dass § 26 Abs 1 Z 5 bestraft, wer „bereitstellt oder verwendet“. Dasselbe sagt der Kopf von `BgldBauprodG` unter „Spannungen“ nur für den Verkauf.
Vorschlag: „Verwendung ohne vorgeschriebenes Zeichen ist strafbar.“

**10. `Fragen/OoeGemeindeNovelle2027.lean`.**
Keine Frage nennt den Personenkreis (nicht Linz, Wels, Steyr); er steht nur im Kopf. Die Fragen zu Arrest und Höchststrafe setzen still voraus, dass die Verordnung die Verletzung zur Verwaltungsübertretung erklärt.
Vorschlag: beides in die Fragen schreiben.

**11. `Fragen/GemeindeOrganeOberoesterreich.lean`.**
Auf 2026 datierte Fragen (Vergabe, Anfrage vom 3. 9. 2026) sind ab morgen ohne Nutzen; es gibt Gegenstücke für 2027. Vorschlag: streichen.

**12. `Fragen/WrSBBG.lean:49`** „Klemmregel“ ist für Laien unverständlich. Vorschlag: den Rechenweg in Alltagssprache nennen.

**13. `WrSBBG/Ausbildung.lean:59`, `WrSBBG/Uebergang.lean:52`** „die Verordnung steht aus“: Ob sie fehlt, ist nicht belegt. Vorschlag: „nicht gelesen“.

**14. `stand/`** `Bgld-BPMG`, `NOe-BPMG`, `Stmk-BPMG` führen je zwei Schreibweisen von `kurz` („Bgld. BPMG“ und „Bgld-BPMG“ usw.). Bei Oö. GemO fehlt in `notiz` der Hinweis auf LGBl. Nr. 121/2026. Ein `bekannt` ist derzeit nicht möglich, das RIS führt für §§ 45 und 56 am 2. 1. 2027 noch die alte Fassung.

**15. Fristenzeile NÖ Straßengesetz.** Vorschlag: „nicht für UVP-pflichtige Vorhaben (eigenes Verfahren)“.

## Übersichtsseiten: fehlende Zeilen

1. Fristen: Oö. Gemeinden ab 2027, schriftliche Einwendungen gegen den Entwurf des Voranschlags (§ 76 Abs 3) und des Rechnungsabschlusses (§ 92 Abs 9) innerhalb der Einsichtsfrist von mindestens einer Woche, bei berechtigtem Interesse. § 76 Abs 3 ist bisher nicht modelliert.
2. Fristen: Bautechnische Zulassung (fünf Länder), Verlängerungsantrag vor Ablauf, Befristung höchstens fünf Jahre.

Die 16 Hinweise von `vorpruefung.py` betreffen überwiegend Behörden- oder Organfristen; dafür halte ich keine Zeile für nötig.

## Wortvergleich (Stichprobe des Gesetzestexts gegen die Funktionen)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `bewilligungNoetig`, `unterlagenVollstaendig`, `anschlagZulaessig` | NÖ StraßenG §§ 12, 12a, 27 Abs 3 | stimmt |
| `parteistellungErloschen` | § 12 Abs 3, 4 | Befund 3 |
| `verhandlungPflicht`, `zuLaden`, `kundmachungRechtzeitig`, `bescheid` | §§ 12, 13 | stimmt |
| `oeffentlichesInteresse`, `parteistellung` | §§ 12, 13 | stimmt |
| §§ 8, 8a, 10, 13a | NÖ StraßenG | stimmt |
| `stufen`, `auflegungAusreichend`, `anhoerung`, Stellungnahme | §§ 19–22 | stimmt („mindestens 28“ Tage als gesetzte Frist ist Lesart) |
| `meldungBis` | § 19 Abs 3 | Befund 1 |
| Verwendung, Bereitstellung, Registrierung, Zulassung | Bauprodukte Bgld, NÖ, Stmk, Vbg, Wien samt Strafbestimmungen | stimmt, außer Befunde 5 und 9 |
| Wertgrenzen, §§ 16, 32–36, 41, 45, 51–58, 63a, 78, 84, 92 | LGBl. Oö. Nr. 121/2026 | stimmt; Art VI Abs 1–3 richtig |
| Berufsberechtigung, Ausbildung, Anerkennung, Übergang | WSBBG §§ 3, 10–16, 18, 18a; LGBl. Wien Nr. 55/2025 | stimmt (in Kraft 19. 11. 2025) |
| `anspruch`, `weiterbeschaeftigung`, `bezuege`, `freigestelltBezug` | NÖ LVBG § 50 | stimmt |
| `angebotspflicht`, `rechtzeitig`, `endetNachLitE` | §§ 58, 60 Abs 1 lit e | stimmt |
| `erfuellt`, `ersatzbeginn`, `ersatzbetrag`, `abfindung` | § 59 | stimmt |
| Nebengebühren | § 36 Abs 2, 4, 9–13 | stimmt |
| § 5, Vertragslehrer | §§ 5, 69 | stimmt |

## Stichprobe behobener Funde

| Fund der früheren Gegenlesung | Stand |
|---|---|
| NÖ StraßenG, `meldungBis` Stufe 2 | unvollständig (Befund 1) |
| NÖ StraßenG, § 13a Schweigen | behoben |
| NÖ StraßenG, „subjektiv-öffentliche“ Rechte | behoben |
| WSBBG, altes Recht „in der Fassung LGBl. 49/2018“ | behoben |
| WSBBG, Untersagung nach § 3 Abs 7 ausgewiesen | behoben |
| NÖ LVBG, Ursachenzusammenhang beim Dienstunfall und Frage zur Kürzung | behoben |

## Werkzeuge

- `stellen.py`: 0 Fehler. `stellen.py --streng` auf den geänderten Modulen: 225/225 Absätze, 449/449 Sätze, 0 Fehler, 0 Warnungen.
- `hinweise.py`: 1 Namenshinweis (`fristablauf_nicht_berufbar`).
- `zitate.py --offline`: 6 nicht gefunden, darunter nur ein Titel aus den geänderten Modulen (`WrSBBG/Berufsberechtigung.lean:44`); viele Dokumente ohne Text im Zwischenspeicher.
- `verify/kernlogik.py`: keine harten Verstöße. Doppelte Sätze: keine in geänderten Dateien.
- `stand/`: kein Eintrag verloren, keine Dokumentnummer ersetzt; gleiche Gesetzesnummern anderer Länder liegen in getrennten Dateien.

## Nicht geprüft

- Lean-Build, Beweise, Mutation, Gate.
- Zitierte Gerichtsentscheidungen (nicht neu abgerufen).
- Text der VO (EU) 2024/3110, des UVP-G, der StVO und des BStG.
- NÖ LVBG § 31 Abs 7 und 8; ältere Fassungen vor 2015.
- Eine Verordnungssuche zu den Gesetzen war nur eine Titelsuche (NÖ Lärm, NÖ Baustoffliste, Wien Sozialbetreuung), ohne Treffer mit Ausnahmen oder abweichenden Fristen.
- RIS-Indizes in `stand/` nur flüchtig angesehen.
