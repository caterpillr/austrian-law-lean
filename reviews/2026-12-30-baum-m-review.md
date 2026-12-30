# Review Thema M „Schule und Studium“ (Branch baum-m, Stand 30. 12. 2026)

Unabhängiger Leser. Inoffiziell, keine Rechtsauskunft.
**Zahl der Befunde: K1: 7 · K2: 5 · K3: 7 · K4: 5.** Vor dem PR zu beheben: alle K1 und K2.

## K1: falsches Rechtsergebnis

**1. `aufsteigen-frist`, Frage „schon“ → `k-warten` (falsche Entwarnung, Fristverlust).**
„Haben Sie schon schriftlich Widerspruch bei der Schule eingebracht?“ → ja: „Die Entscheidung der Schule gilt nicht mehr. Sie dürfen die nächste Stufe besuchen.“ Ohne Prüfung von Rechtzeitigkeit und Form. § 71 Abs 2 SchUG: „schriftlich (in jeder technisch möglichen Form, nicht jedoch mit E-Mail) innerhalb von fünf Tagen bei der Schule“. Wer ein E-Mail geschickt hat (für Laien „schriftlich“), wartet, statt binnen der Frist neu einzubringen. Ebenso: nur das Kind hat eingebracht (§§ 67, 68). Dass ein verspäteter Widerspruch nichts außer Kraft setzt, ist meine Lesart von Abs 2 und 2a.
Vorschlag: „Haben Sie binnen 5 Tagen schriftlich, nicht per E-Mail, bei der Schule Widerspruch eingebracht (unter 18: die Eltern)?“; weiß nicht → Fristfrage. In der Pflichttabelle des Autors steht zu `warten` nur § 73; diese Merkmale fehlen.

**2. `beihilfe-wechsel`, „fest“: „gleich nach der Matura (ohne Beihilfe vorher) gewechselt“ → kein Studienwechsel.**
§ 17 Abs 2 Z 3 StudFG: „… unmittelbar nach Absolvierung der Reifeprüfung …, wenn für das **während des Besuchs der höheren Schule betriebene Studium** keine Studienbeihilfe bezogen wurde“. Wer nach der Matura Jus beginnt und bald wechselt, antwortet ja und hält den Wechsel für unschädlich. Auch das bestehende Modell (`StudFG/Studienwechsel.lean`, Feld `nachReifepruefung` und Befundtext) lässt das Merkmal weg.
Vorschlag: „ein Studium, das Sie schon während der Schulzeit betrieben haben, gleich nach der Matura gewechselt“; Modell und CORRECTIONS.md nachziehen.

**3. `beihilfe-wechsel`, „fest“: „Master oder Doktorat begonnen“ → kein Studienwechsel.**
§ 17 Abs 2 Z 4, 5: nur „die Aufnahme eines Masterstudiums … gemäß § 15 Abs. 2“ bzw. „… gemäß § 15 Abs. 3“, also nach abgeschlossenem Vorstudium und in den Fristen. Ein Wechsel Master A → Master B (oder Doktorat → Doktorat) ist ein Studienwechsel; der Kasten führt zum Antrag.
Vorschlag: „Nach abgeschlossenem Studium erstmals in den Master oder das Doktorat (Fristen wie Bild 2)“.

**4. `beihilfe-wechsel-folge`, „oft“: „mindestens Ihr dritter Studienwechsel?“ → „Keine Studienbeihilfe“ (falsche Verneinung).**
Frühere Wechsel nach § 17 Abs 2 (volle Anrechnung, zwingendes Ereignis, Master, Doktorat, Z 3) zählen nicht; das wird nicht gesagt.
Vorschlag: „… Wechsel nach Abs 2 (Bild 5a) nicht mitzählen“.

**5. `beihilfe-bachelor`, „Bachelor/Diplom“: 90 bzw. 120 ECTS → „kein günstiger Studienerfolg“ (falsche Verneinung bei Diplomstudien mit Abschnitten).**
§ 20 Abs 1 Z 4: 90 ECTS nur „jeder Studienrichtung, die nicht in Studienabschnitte gegliedert ist oder deren vorgesehene Studienzeit im ersten Studienabschnitt mindestens sechs Semester umfasst“; Z 4a: 120 ECTS nur ungegliedert. Das Modell (`Beihilfe.nachweisFuer`) sagt selbst „ohne Studienabschnitte“, das Bild nicht.
Vorschlag: vorher „Ist Ihr Studium in Abschnitte gegliedert?“ → eigener Weg (30 ECTS, Diplomprüfung je Abschnitt, offen).

**6. `beihilfe-rueckzahlung`: Abbruch nach dem ersten Semester → „zurückzuzahlen“ (falsche Verneinung).**
§ 48 Abs 3, § 51 Abs 1 Z 6: Wer im ersten Semester bezogen hat und nicht unmittelbar weiter studiert, braucht nur **7 ECTS**. Mit z. B. 8 ECTS: „halb“ (15) nein → „spaeter“ nein → „Die Beihilfe … ist zurückzuzahlen“.
Vorschlag: eigene Frage „nach dem 1. Semester aufgehört oder unterbrochen? → 7 ECTS“.

**7. `beihilfe-abschluss`, Master: zweiter Master → „Weiter mit Bild 3“ (falsche Entwarnung).**
§ 15 Abs 2: Anspruch „trotz Absolvierung eines Bachelorstudiums oder eines gleichwertigen Studiums“; wer schon Master oder Diplom hat, fällt unter § 6 Z 2 / § 13. Gefragt wird nur nach Fristen ab dem Bachelor.
Vorschlag: vorher „Haben Sie schon einen Master oder ein Diplom?“ → nein-Kasten bzw. offen.

## K2

**8. `beihilfe-gehoere` → `k-einr-nein`:** verlangt „ordentliches Studium“. § 5 Abs 1 und 2 stellt Personen in Vorbereitung auf die Studienberechtigungsprüfung bzw. FH-Zulassung nach Verordnung gleich. „Keine Studienbeihilfe nach diesem Gesetz“ ist für sie zu hart. Die Verordnungen habe ich nicht gelesen. Vorschlag: im Kasten nennen.

**9. `beihilfe-*`, fehlende Merkmale vor „erbracht“/Antrag:** § 20 Abs 2 (erste Diplomprüfung binnen doppelter Studienzeit plus ein Semester, auch im Vorstudium; im Modell `diplomFristEingehalten`, in keinem Bild) und § 15 Abs 4 (Beihilfe für den 2./3. Abschnitt eines Vorstudiums → kein Anspruch außer § 17 Abs 2; weder Bild noch Modell). Folge: falsche Entwarnung.

**10. `beihilfe-dauer`, `k-verlaengern`:** „Sonst bis zur Prüfung keine Beihilfe“ nach einer Liste ohne Unterhaltsverfahren (§ 19 Abs 3 Z 5), unvorhergesehenes Ereignis (Abs 2 Z 3) und Auslandsstudium oder aufwendige Arbeit (Abs 6 Z 1). Für Abs 6 Z 1 gilt eine Frist: Antrag in der Antragsfrist des folgenden Semesters, „Verspätet eingebrachte Anträge sind zurückzuweisen“ (Abs 9). Sie fehlt.

**11. `beitrag-herkunft`, Person ganz ohne Aufenthaltstitel** (Visum, Studium vom Ausland aus): „Bewilligung Student?“ nein → Bild 3 → eventuell „Kein Studienbeitrag“. § 91 Abs 1 erfasst Drittstaatsangehörige, „die über eine **andere Aufenthaltsberechtigung** … verfügen“, Abs 2 nur Inhaber der Bewilligung Studierende. Der Fall ist offen; der Kasten gibt nicht den vorsichtigen Weg. Vorschlag: dritte Kante „gar keinen Titel“ → `k-gruppe-offen`.

**12. Seite Studienbeihilfe, „Was bewiesen ist“:** „Studienerfolg bei Bachelor und Diplom für jede Semester- und ECTS-Zahl“. Modell und Satz gelten nur ohne Studienabschnitte (siehe 5).

## K3

13. Erlass-Kästen (`beitrag-erlass`, `-student`, `-ausserordentlich`): nennen nur „bis 30. September (Winter)“. Heute ist diese Frist für das Wintersemester 2026/27 vorbei; Rückerstattung bis Ende Februar (§ 4 Abs 7 VO; bei Ukraine „zu erlassen bzw. rückzuerstatten“, § 4b) fehlt im Kasten, der zu Bild 7 statt 8 verweist.
14. `beitrag-zeit`: mehrere Studien. Die Seite liest „Überschreitung in einem genügt“, die Frage sagt das nicht; mit „nein“ → „Kein Studienbeitrag“. Vorschlag: „in irgendeinem Ihrer Studien“ oder offen-Kante.
15. `beitrag-ausserordentlich`/`-erlass`, Ukraine im Sommersemester 2027: „nein → Zahlen“ ohne Hinweis im Kasten, dass noch keine Regel kundgemacht ist. Zahlen ist der sichere Weg; Hinweis auf Nachsehen/Rückerstattung ergänzen.
16. `aufsteigen-schule`: Ausnahme nennt nur Landesfachschulen; land- und forstwirtschaftliche Berufsschulen (Landesrecht, § 1 SchUG erfasst sie nicht) antworten „ja“.
17. `aufsteigen-pruefung`, „ueb“: „Stehen höchstens 2 davon einem geplanten Wechsel … im Weg?“ ist auch ohne geplanten Wechsel (null) mit ja beantwortbar. § 23 Abs 2 setzt ein entgegenstehendes Hindernis voraus. Vorschlag: „Planen Sie einen Wechsel …, und stehen ihm nur ein oder zwei dieser Fünfer entgegen?“
18. `aufsteigen-zeugnis`, `k-nachtrag`: „Nicht bestanden? Wiederholung binnen 2 Wochen“ gilt für die Nachtragsprüfung (§ 20 Abs 3), nicht für die Praxisprüfung (Abs 4).
19. `beitrag-zurueck`: vor Semesterbeginn (nicht „unerwartet“) beurlaubt, aber schon gezahlt → „Keine Rückerstattung aus diesen Gründen“, obwohl nach § 92 Abs 5 Satz 1 nichts geschuldet war.

## K4

20. `aufsteigen-wiederholen`, `k-pflicht`: „… Berufsschule bis die Lehre endet. Sonst Wiederholen: Fragen Sie“ ist unverständlich.
21. `aufsteigen-niveau`, `k-hoeher`: „Dieser Fünfer hindert nicht“ und im selben Kasten die letzte Klasse, in der er den Abschluss hindert (§ 25 Abs 1 Satz 2). Letzte Klasse zuerst nennen.
22. `aufsteigen-pruefung`, `k-keinfuenfer`/`k-zuviele`: „Keine Wiederholungsprüfung“, obwohl in Freigegenständen eine möglich ist (§ 23 Abs 4): „in Pflichtfächern“ ergänzen.
23. `beitrag-erlass`: „Kind bis 7 Jahre“; Gesetz: „bis zum 7. Geburtstag oder einem allfälligen späteren Schuleintritt“.
24. Seite Studienbeihilfe, Beträge: beim Erhöhungsbetrag fehlt „eingetragene Partnerschaft“.

## Pflichttabelle (eigene, Blätter mit Entwarnung oder Verneinung)

| Kasten | Ergebnis |
|---|---|
| Aufsteigen `k-ja`, `k-ja-wdh`, `k-s-ja`, `k-s-eins`, `k-anfang`, `k-ausland` | Merkmale gefragt oder genannt |
| `k-hoeher` | siehe 21 |
| `k-zwei`, `k-nein-vorjahr`, `k-nein-fach`, `k-nichtbeurteilt`, `k-s-nein`, `k-s-drei`, `k-praktikum` | stimmt, nächster Schritt genannt |
| `k-gs`, `k-keinfuenfer`, `k-zuviele`, `k-nachtrag-nein` | stimmt (22) |
| `k-wh-ja`, `k-matura`, `k-semester-pruefung`, `k-neuer-termin` | stimmt |
| `k-uebertritt` | 17 |
| `k-fw-ja`/`-nein`/`-kein`, `k-wdh-ja`, `k-nicht`, `k-vier` | stimmt („dem Unterricht folgen“ stützt sich auf VwGH laut Modul) |
| `k-warten` | **falsch (1)** |
| `k-widersprechen`, `k-spaet`, `k-b5`, `k-b2` | stimmt; „Verkündung … (unter 18: an die Eltern)“ für mündliche Verkündung an das Kind unsicher, Kasten rät vorsichtig |
| Beihilfe `k-einr-nein` | 8 |
| `k-ewr-nein`, `k-dritt-nein`, `k-zweit-nein`, `k-zu-alt` | stimmt (Vorbehalt 7 im Master-Weg) |
| `k-ects-nein` | **falsch bei Abschnitten (5)** |
| `k-kein-wechsel` | **falsch (2, 3)** |
| `k-zu-oft` | **falsch (4)** |
| `k-sperre`, `k-erfolg-alt`, `k-antrag-spaet` | stimmt; niemand wird vom Antrag abgehalten |
| `k-rueckzahlung` / `k-keine-rueck` | **6** / stimmt |
| `k-zuv-ok` | stimmt (Grenze 2026) |
| Beitrag `k-url` | stimmt, ÖH genannt |
| `k-kein` | ÖH genannt; 11, 14 |
| `k-zahlen`, `k-zahlen-dritt`, `k-erlass` | Beträge und Gründe stimmen; 13, 15 |
| `k-erloschen`, `k-sofort`, `k-gemeldet` | stimmt |
| `k-rueck-nein` | 19 |

## Korrektur am Modell Studienbeitrag
§ 92 Abs 1 („ordentlichen Studierenden“) und Abs 2a am Wortlaut geprüft: die Korrektur stimmt; § 4b VO („Studierenden … an Universitäten“) erfasst auch Außerordentliche. In Fragen, Fällen und Seiten habe ich per Suche keine Stelle gefunden, die noch das alte Ergebnis nennt.

## Nicht geprüft
Lean, Gate, Mutation, gerenderte Seiten und Verlinkung `ris=` je Kasten (nur stichprobenhaft über die DOT-Texte), Sätze im Einzelnen (nur Namen und Reichweite), Personengruppenverordnung, Liste der ärmsten Länder, § 1/§ 2 HSG und § 38 HSG im Wortlaut (nur Zitate im Modul), Verordnungen zu § 5 StudFG, Fassung 1. 9. 2027 nicht selbst verglichen, die Normtexte SchUG nur zum 30. 12. 2026. Vorhandene Fragen zu Schule, Studium, Familienbeihilfe nur per Suche.
