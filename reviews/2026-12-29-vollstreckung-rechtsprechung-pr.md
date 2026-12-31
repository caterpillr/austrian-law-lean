# Semantische Prüfung: Nacharbeit Rechtsprechung und Kundmachung (VVG, KraftlG, VEG)

Stand 29. Dezember 2026. Geprüft: die Änderung an `AustrianLawLean/VVG/Zwangsmittel.lean`, `KraftlG/Aufgebot.lean`, `VEG/Einziehung.lean`,
`Fragen/Verwaltungsvollstreckung.lean` und die neuen Zeilen in `site/fristen.md`, `site/betraege.md`, `site/befunde.md`. Quellen: die
Gesetzestexte im Zwischenspeicher und die gespeicherten RIS-Seiten, keine neue Abfrage. Ausgeführt: ein `#eval` zu Fund 1 und
`verify/test_uebersicht_fristen.py` und `…_betraege.py` (beide OK). Build und übriges Gate wurden nicht ausgeführt.

## Ergebnis vorab aus den Quellen

**(a) Zwangsgeld und Haft.** Der VfGH (G 164/2020) hob die Haft mit Ablauf des 31. Dezember 2021 auf, frühere Bestimmungen leben nicht
auf. BGBl. I Nr. 14/2022 wurde am 28. Februar 2022 kundgemacht und gilt nach § 13 Abs 8 ab 1. Jänner 2022. Am 15. Jänner und am
28. Februar 2022 war kundgemacht: 726 Euro, keine Haft; rückwirkend angeordnet sind 2 000 Euro und Haft. Ab 1. März 2022 gelten
2 000 Euro und Haft. Das Modell (`none`, Haft `offen`, über 2 000 Euro `nein`) passt dazu.

**(b) Abweichende Frist im Edikt.** 2 Ob 515/92: Die Frist des Edikts erwächst in Rechtskraft. 6 Ob 506/92: Bei der Kraftloserklärung wäre
das Gericht an eine **zu kurze** Frist nicht gebunden. 6 Ob 130/04t: Eine nach zu kurzer Frist ausgesprochene Kraftloserklärung wird
rechtskräftig. Bei zu kurzer Frist ist der Bereich zwischen beiden Enden deshalb vertretbar `offen`. Zu einer **zu langen** Frist sagt
keine der drei Entscheidungen, sie dürfe unterschritten werden.

## Klasse 2: sachliche Widersprüche

### 1. `KraftlG.Aufgebot.aufgebotsfristEnde`: eine längere Ediktsfrist wird als offen behandelt

Das Intervall wird symmetrisch gebildet (`min`/`max`). Beispiel: sonstige Urkunde, Beginn 15. März 2026, Edikt 12 Monate, Tag
15. Jänner 2027. `anmeldungFristgerecht` und `kraftloserklaerungFristAbgelaufen` ergeben beide `offen` (nachgerechnet). Nach den Quellen
ist die Anmeldung rechtzeitig und die Frist nicht abgelaufen: Die Frist des Edikts ist rechtskräftig (2 Ob 515/92), und § 12 Abs 2
verlangt ihren fruchtlosen Ablauf. Der Satz aus 6 Ob 506/92 betrifft nur die zu kurze Frist. In OLG Innsbruck 3 R 28/25d brauchte es
einen Rekurs, um ein Jahr auf sechs Monate zu verkürzen. Vorschlag: Bei `ediktMonate ≥` gesetzlicher Frist gilt das Ende nach dem Edikt,
nur bei kürzerer Ediktsfrist das Intervall; dazu ein Satz für den langen Fall. Kopf („## Spannungen“, „Modell“), Docstring und
`site/befunde.md` sind mitzuziehen.

### 2. `KraftlG/Aufgebot.lean`, „## Befunde“, „Der Beschluss kommt erst nach dem Ablauf“

Dort steht: „nur bei den 2020 unterbrochenen Fristen liegt dazwischen ein Zeitraum `offen`“. Seit dieser Änderung gibt es `offen` auch bei
abweichender Ediktsfrist (`anmeldung_edikt_abweichend`, letzter Teil).

## Klasse 3: überzogene oder nicht mitbewiesene Aussagen

### 3. „Gerichte“ uneinig (`KraftlG/Aufgebot.lean`, „## Spannungen“; `site/befunde.md`)

2 Ob 515/92 (keine nachträgliche Änderung der Frist auf Antrag) und 6 Ob 506/92 (keine Bindung an eine zu kurze Frist, nebenbei gesagt)
widersprechen sich nicht; 2 Ob 515/92 grenzt sich nur bei der Beschwer ab und lässt die Richtigkeit der Frist ausdrücklich unerörtert.
`site/befunde.md` sagt „die Rechtsprechung ist nicht einheitlich“. Belegt ist eine Spannung zwischen § 7 und der rechtskräftigen Frist des
Edikts. Die Überschrift „gebunden ist man an die des Edikts“ behauptet außerdem mehr, als das Modell (`offen`) annimmt. Dem Eintrag fehlen
die Daten und wörtliche Zitate in »…« (AGENTS.md, Punkt 8; 2 Ob 515/92 hat RS0006961 und RS0065879).

### 4. 6 Ob 506/92 im Kopf („## Rechtsprechung“)

„nicht beschwert, **weil** das Gericht … nicht gebunden wäre“: Tragender Grund ist, dass die Antragstellerin mit ihrem weiteren Antrag
(§ 11) einfach bis zum Ablauf der gesetzlichen Frist warten kann. Die fehlende Bindung folgt mit „zumal auch“ als Zusatz. So sollte es dort
stehen.

### 5. Suchangaben

* `KraftlG/Aufgebot.lean`: „die §§ 11 und 13 sind nicht nach der Norm abgefragt“. Abgefragt wurden nach RIS-WEB nur §§ 7, 8, 9, 10, 12
  und 14; auch §§ 1, 2, 17 (im Modell verwendet) und § 5 fehlen.
* `VVG/Zwangsmittel.lean`: „Zum … Haftfristen … ist damit keine Entscheidung gelesen“. G 164/2020 betrifft gerade die Dauer der Haft, und
  VfGH E 76/2019 (Leitsatz gespeichert: keine Entscheidung über die Haft binnen einer Woche, vgl. § 10a Abs 3) fehlt ganz.

### 6. `anmeldung_edikt_abweichend`

Der Docstring sagt, die Frist sei „bis zum 15. Mai nicht abgelaufen, danach `offen`“. Bewiesen ist für
`kraftloserklaerungFristAbgelaufen` nur der 15. September (`offen`); `nein` am 15. Mai und `ja` am 16. September fehlen.

## Klasse 4: kleinere Unschärfen

7. `KraftlG/Aufgebot.lean`: „Die ECLI der Entscheidungen steht nicht im gelesenen Seitentext“, gleich darunter steht die gelesene ECLI von
   3 R 28/25d. Gemeint sind die OGH-Entscheidungen.
8. Ebenda, 8 Ob 206/02f: „nur abhanden gekommene Urkunden“ lässt die vernichteten (§ 1 Abs 1) weg. Vorschlag: „Nicht kraftlos erklärt
   werden können Urkunden in fremden, aber bekannten Händen“.
9. `VVG.Zwangsmittel.entscheidungRechtzeitig`: Die neue Grenze (Eingang 28. Februar/1. März 2022) sichert kein Satz; ohne
   `vorKundmachung2022 eingang` gingen die vorhandenen Sätze weiter durch.
10. `VVG/Zwangsmittel.lean`, Kopf (älterer Text): §§ 2, 4, 7, 10 seien „nicht im Zwischenspeicher“. `NOR40132455`, `NOR12063180`,
    `NOR40148240` und `NOR40242648` liegen in `.ris-cache/`.
11. `site/betraege.md`, neue Zeile: „je Fall höchstens (Haft stattdessen höchstens vier Wochen), wenn …“ ist schwer lesbar; der Zusatz zur
    Haft gehört hinter den Satz.

## Geprüft ohne Befund

* 2 Ob 515/92, 6 Ob 130/04t, 3 R 28/25d (Ergebnis, Instanz, ECLI), 8 Ob 206/02f (Kernaussage), G 164/2020 (Spruch, Datum, ECLI).
* BGBl. I Nr. 118/2020 (16. November 2020) und Nr. 14/2022 (28. Februar 2022); Wortlaut von `NOR40227355`, `NOR40095510`, `NOR40242646`.
* Trefferzahlen zu KEG (3, 3, 1, 3; 0; 18, 15), VEG (7 Entscheidungen, ein Rechtssatz) und VwGH (271, 187, 0).
* 9 Ob 36/13d, 6 Ob 1/12h, 4 Ob 119/11w wenden § 18 Abs 2 so an, wie das Modul ihn wiedergibt.
* Die Fragen und die neuen Zeilen in `site/fristen.md`.
* Nicht an RIS-WEB prüfbar (stammt aus dem früheren Abruf): die Titelsuche „VVG“ und die Titelsuche zum VEG bei VwGH, LVwG und VfGH.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 | Längere oder gleiche Ediktsfrist gilt; Intervall nur bei kürzerer. Satz `anmeldung_edikt_laenger`; Kopf, Docstring, Befunde nachgezogen. |
| 2 | Befund im Kopf nennt beide Fälle mit `offen`. |
| 3 | Spannung neu gefasst (Art Ergänzung, mit Daten); befunde.md ohne ‚nicht einheitlich‘. |
| 4 | 6 Ob 506/92: tragender Grund und Nebenbemerkung getrennt. |
| 5 | Nicht abgefragte Paragraphen genannt; VVG-Satz berichtigt, E 76/2019 ergänzt. |
| 6 | Docstring auf den Satz beschränkt. |
| 7 | ECLI-Satz auf die OGH-Entscheidungen beschränkt. |
| 8 | Vernichtete Urkunden genannt. |
| 9 | Satz `entscheidung_kundmachung`. |
| 10 | Aussage zum Zwischenspeicher gestrichen. |
| 11 | Zeile in betraege.md gekürzt, Haft im Satz darunter. |

