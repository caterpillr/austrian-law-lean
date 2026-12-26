# Zweites Review: HGG 2001, Sachleistungen, ärztliche Behandlung und Pflichten (25. 12. 2026)

## Umfang

* `AustrianLawLean/HGG/Sachleistungen.lean`, `AustrianLawLean/HGG/Gesundheit.lean`, `AustrianLawLean/HGG/Pflichten.lean`
* `AustrianLawLean/Fragen/HeeresgebuehrenLeistungen.lean`
* Verweisänderungen in `HGG/Besoldung.lean`, `Bezuege.lean`, `Familienunterhalt.lean`

## Methode

Zuerst Gesetzestexte, Fragen ohne Antworten und Funktionsnamen gelesen und eigene Antworten samt Grenztagen notiert, danach
der Vergleich mit dem Code; das erste Review erst zuletzt. Zusätzlich gelesen: §§ 1, 7, 8, 24, 43 und 60 HGG. Abgefragt:
Rechtssätze und Entscheidungen des BVwG zu §§ 8a, 12, 14, 15, 17 bis 21, 33, 34, 49b, 50 und des VfGH zu §§ 17, 21, 34. Die
Gegenbeispiele zu den Funden 1, 2, 3 und 6 und die Ausgabe zu Fund 5 sind mit `#eval` nachgerechnet.

## Eigene Antworten vorab

Netzkarte: Nein (außer § 7 Abs 1 Z 2, § 8 Abs 5). Pflegesachen: Nein bei Wiederholung, offen beim ersten Ausbildungsdienst
nach dem Grundwehrdienst. Anwaltskosten: nicht ganz (Deckel 10 567,05 Euro unter der genannten Annahme). Privatarzt: Nein.
Zahnersatz im Juli 2027: Nein; Fristende Montag, 31. 5. 2027. Familienunterhalt: Nein. Meldung nach drei Wochen: Nein; fällt
der 14. Tag auf Samstag, 19. 6. 2027, ist Montag, 21. 6., noch rechtzeitig. Vorsorgekasse: Ja. Abweichungen vom Code: die
Montage nach einem Fristende am Wochenende (Fund 1) und der 29. 2. bei § 49b (Fund 2).

## Funde

Klassen nach dem Prüfskill: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder
fehlender Fall, 4 kleinere Unschärfe. **Klasse 1: keine Funde.**

### Klasse 2

**1. Handlungsfristen: am nächsten Werktag `offen` statt rechtzeitig.**
`HGG/Gesundheit.lean`, `rechtzeitig` (Z. 100), `zahnersatz_wochenende`, Lesart 1; `HGG/Pflichten.lean`,
`mitteilungInHoechstfrist` (Z. 169), `mitteilung_grenzen`, Lesart 2.
§ 33 Abs 2 AVG und Art 5 EuFrÜb verschieben ein Ende am Samstag oder Sonntag beide auf den Montag:
`endeAvgOderArt5` liefert für den 30. 5. 2027 früh wie spät den 31. 5., für den 19. 6. 2027 den 21. 6. Das `offen` entsteht
allein aus einer dritten Lesart ‚gar nicht‘, für die weder Text noch Rechtssatz genannt sind. Bei § 18 Abs 4 (geltend
machen) und § 34 Abs 1 (mitteilen) ist eine Handlung vor Fristablauf vorzunehmen; das ist der Fall des Art 5 EuFrÜb
(vgl. den Kopf von `Grundlagen/Fristende.lean`, VwGH 95/18/0786 zu einer materiellrechtlichen Frist).
*Vorschlag:* in beiden Funktionen `(endeAvgOderArt5 r).rechtzeitig` verwenden (offen bleiben nur 24. 12. und Karfreitag),
Sätze, Lesarten anpassen. Für § 21 Abs 2 (`rueckersatz`) kann das `offen` als Lesart zu einer Ausschlussfrist bleiben, wie
in `HGG/Verjaehrung.lean`; dort ist aber § 33 Abs 2 AVG der falsche Rahmen (Rückersatz nach dem AHG ist kein
Verwaltungsverfahren), zu nennen wären § 903 Satz 3 ABGB und Art 5 EuFrÜb.

**2. § 49b und § 19 Abs 5 beginnen den 13. Monat an verschiedenen Tagen.**
`HGG/Pflichten.lean`, `vorsorgebeitrag` (Z. 213): `le (plusMonate a 12) stichtag`. `HGG/Gesundheit.lean`,
`dreizehnterMonat` mit Sonderfall für den 29. 2. Gegenbeispiel: Beginn 29. 2. 2028, Stichtag 28. 2. 2029:
`freieBehandlung = some true` (noch zwölfter Monat), `vorsorgebeitrag` bei 1 000 Euro `= some 1530` (schon 13. Monat).
Dieselben Worte ‚ab dem 13. Monat‘. Im ersten Review (Fund 14) war `vorsorgebeitrag` mitgenannt, berichtigt ist nur
`dreizehnterMonat`.
*Vorschlag:* `dreizehnterMonat` an eine gemeinsame Stelle ziehen und in `vorsorgebeitrag` verwenden; Grenzbeispiel 29. 2.

**3. `zulaessig` sagt „nicht zulässig“, wo § 19 Abs 2 die Behandlung erlaubt.**
`HGG/Gesundheit.lean`, `zulaessig` (Z. 152). `zulaessig … true true .andererArzt = some false`, obwohl der Soldat in der
dienstfreien Zeit oder mit Zustimmung zu einem anderen Arzt darf (`extern`). Die Funktion bildet nur § 19 Abs 1 ab (was auf
diesem Weg durchzuführen ist). Außerdem steht der Doc-Kommentar samt `@key` an `Behandlungsort`, `zulaessig` hat keinen.
*Vorschlag:* umbenennen (etwa `behandlungNachAbs1`), Doc-Kommentar an die Funktion, auf `extern` verweisen.

**4. Befund „in der dienstfreien Zeit selbst zu zahlen“ ist zu weit.**
`HGG/Gesundheit.lean`, `## Befunde`, erster Punkt (Z. 62). Das gilt nur für § 19 Abs 2 Z 1 ohne schriftliche Zustimmung. Im
Fall des Abs 1 (Militärarzt nicht möglich) trägt der Bund die Kosten auch in der dienstfreien Zeit, und dienstfrei mit
Zustimmung führt das Modell selbst als offen (Lesart 3, `bundErsetztAbs2 … true true = none`). Der genannte Satz
`zustimmung_hoechstens` beweist nur den Teil zur Zustimmung.
*Vorschlag:* „außerhalb der Fälle des Abs 1, ohne schriftliche Zustimmung“; für den ersten Halbsatz einen Satz nennen.

**5. Lesart 0 verweist für die Kenntnis ohne Antrag auf eine Regel, die sie nicht trifft.**
`HGG/Pflichten.lean`, Lesart 0 (Z. 50) und `beginnVonAmtsWegen`. § 24 Abs 3 nennt die Kenntnisnahme nur „im Falle des
Abs. 2“ (Änderung bei einem **zuerkannten** Anspruch). Für erstmals während des Dienstes entstandene Voraussetzungen, von
denen die Behörde ohne Antrag erfährt, sagen § 24 Abs 1 und 3 nichts Entsprechendes; `beginnBeiAenderung` rechnet mit dem
Antragstag. Der Wortlaut des § 33 Abs 2 Satz 2 unterscheidet nicht, wann die Voraussetzungen entstanden sind. Die Funktion
hat dafür keine Eingabe und liefert auch für diesen Fall den Monatsersten.
*Vorschlag:* Lesart als offen beschreiben (Wortlaut § 33 Abs 2 gegen § 24 Abs 1) und entweder als Eingabe mit `none` führen
oder die Annahme „Voraussetzungen lagen bei Antritt vor“ im Doc-Kommentar der Funktion nennen.

### Klasse 3

**6. `ueberfuehrung_ganz` lässt den im Docstring genannten Hauptfall aus.**
`HGG/Gesundheit.lean` (Z. 349). Behauptet: „aus dienstlichen Gründen im Ausland stirbt und im Inland … bestattet wird“. Die
erste Aussage verlangt `amFrueherenHauptwohnsitz = true`, die zweite `todImAusland = false`. Der Fall (Tod im Ausland,
dienstlich, Bestattung im Inland, nicht am früheren Hauptwohnsitz) `true true false false` ist nicht bewiesen (er ergibt
richtig `⟨false, false⟩`).
*Vorschlag:* `∀ t a, ueberfuehrung s t true false a = some ⟨false, false⟩` dazunehmen.

**7. Frage zu den Pflegesachen entscheidet eine offene Lesart.**
`Fragen/HeeresgebuehrenLeistungen.lean`, `frage_pflegemittel_zweimal`. „schon früher Grundwehr- **oder** Ausbildungsdienst“
schließt den ersten Ausbildungsdienst nach dem Grundwehrdienst ein; ob § 12 Abs 2 „erstmaligen Antritt des
Grundwehrdienstes oder Ausbildungsdienstes“ je Dienstart oder insgesamt zählt, ist offen. Der Modulkopf nennt die Lesart
nicht.
*Vorschlag:* Frage auf „dieselbe Dienstart oder erneuter Grundwehrdienst“ verengen und die Lesart in den Kopf setzen.

**8. „Keine Rechtsprechung“ ohne BVwG.**
`HGG/Gesundheit.lean`, `## Rechtsprechung`. BVwG 14. 3. 2017, W203 2121787-1 (ECLI:AT:BVWG:2017:W203.2121787.1.00) betrifft
§ 18 Abs 4: Zahnschaden bei eintägiger Waffenübung, Zahnarzt erst am Folgetag, kein Anspruch (Dienstzeit, kein Sonderfall
nach § 19). BVwG 2. 8. 2018, W208 2200828-1 lässt die Sechsmonatsfrist des § 43 Abs 1 bei lückenlos anschließenden
Wehrdiensten erst mit dem Ende des letzten laufen; § 18 Abs 4 sagt „aus diesem Wehrdienst“, die Übertragung wäre Analogie.
*Vorschlag:* beide nennen (letztere als Analogie) und „OGH, VwGH und BVwG abgefragt“ schreiben.

**9. `rueckersatz` ohne Amtshaftungsschaden ist `none`.**
`HGG/Gesundheit.lean` (Z. 375). Steht fest, dass die Voraussetzung des § 21 Abs 2 fehlt, gibt es den Rückersatz nach
dieser Bestimmung nicht (AGENTS.md: feststehende Ausschlüsse sind „nein“).
*Vorschlag:* `some nein`; `none` nur vor dem 1. 1. 2010.

### Klasse 4

10. `wohnkosten_ohne_aussage` (`rfl`), `verspaetete_kenntnis_monatserster` und `ausbildungsdienst_ab_dem_13_monat` entfalten
    nur Definitionen, sind nicht so ausgewiesen und stehen als Schlüsselsätze in der Modultabelle (der erste auch im
    Befund). AGENTS.md schließt das aus. *Vorschlag:* ausweisen und durch Sätze mit Gehalt ersetzen (etwa
    `mitteilung_grenzen`, `zahnersatz_wochenende`).
11. `frage_netzkarte`: Die Antwort nennt § 8 und § 8 Abs 5, der Satz prüft nur die beiden Werte zu § 7. *Vorschlag:* um
    `.freifahrtP8` und `.freifahrtP8Abs5` ergänzen. `frage_privatarzt_freizeit`: „ist zu melden“ steht nicht im Satz;
    `meldepflicht` dazunehmen.
12. `unentgeltlicheUnterkunft` liest die Person nicht; `organDarfUnentgeltlichTeilnehmen` und
    `bestandsverhaeltnisDurchZuweisung` sind Konstanten, `meldepflicht`, `zurueckzufuehren`, `anstaltspflege`,
    `bestattungskosten` Weitergaben. Sie tragen nur den Geltungstag; im Kopf so ausweisen.

## Geprüft ohne Fund

§ 8a, § 10, § 12 Abs 1, 3 und 5, § 13 Abs 3 und 4, § 14, § 15, § 17 (Deckel, Ausgänge, Beträge 10 567,05 und
10 229,49 Euro), § 19 Abs 3 und 4, § 20 Sätze 2 und 3, § 21 Abs 1, § 33 Abs 3 mit § 51 Abs 5, § 49b (acht Bezugsarten,
Satz, Rundung nach § 54 Abs 3, BV-Kasse), § 50, § 52, § 61 Abs 5; Geltungstage gegen § 60; Verweisänderungen in den drei
Bestandsmodulen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | §§ 18 Abs 4 und 34 Abs 1 rechnen mit `endeAvgOderArt5` (Wochenende verschiebt); § 21 Abs 2 bleibt offen, Rahmen § 903 ABGB und Art 5 EuFrÜb. |
| 2 | `vorsorgebeitrag` verwendet `Gesundheit.dreizehnterMonat`; Beispiele zum 29. Februar. |
| 3 | Umbenannt in `behandlungNachAbs1`, Doc-Kommentar an die Funktion. |
| 4 | Befund auf Behandlungen außerhalb § 19 Abs 1 ohne Zustimmung eingeschränkt. |
| 5 | Lesart 0 als offen beschrieben, Annahme im Doc-Kommentar von `beginnVonAmtsWegen`. |
| 6 | Dritter Fall in `ueberfuehrung_ganz`. |
| 7 | Frage verengt, Lesart zu § 12 Abs 2 im Kopf. |
| 8 | Beide BVwG-Entscheidungen im Kopf (W208 nicht übertragen). |
| 9 | `rueckersatz` ohne Amtshaftungsschaden ist `some nein`. |
| 10 | Entfaltungssätze gekennzeichnet, Modultabelle geändert. |
| 11 | Sätze der beiden Fragen ergänzt. |
| 12 | Weitergaben im Kopf von `Sachleistungen.lean` ausgewiesen. |
