# Semantisches Review vom 26. Dezember 2026: Tiroler Mindestsicherung, sonstige Leistungen, Verfahren, Kostentragung (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitte 3 und 4.

## Gegenstand

`AustrianLawLean/TMSG/Sonstige.lean`, `AustrianLawLean/TMSG/Verfahren.lean`, `AustrianLawLean/TMSG/Kostentragung.lean`,
`AustrianLawLean/Fragen/TirMindestsicherungVerfahren.lean`.

## Prüfumfang

* Zuerst Normtext, Fragen, Signaturen und Grenztage, dann Vergleich mit Definitionen, Sätzen, Docstrings und Antworten.
* Gelesen wurden die 20 Normtexte zu den Modulen aus dem Zwischenspeicher.
* Die Rechtssätze und Entscheidungen der Modulköpfe wurden nicht nachgeprüft (Text nicht im Zwischenspeicher).
* Kein `lake build`, kein Gate: Beispiele und Wochentage sind von Hand nachgerechnet.

## Gesamturteil

Die Grenztage (Entscheidungsfrist, Anzeigefrist, Säumnisfrist, Terminverlust, Beschlussfähigkeit) stimmen mit der eigenen Rechnung überein.
Zu beheben sind fehlende Voraussetzungen bei der Abstimmung und beim Anspruchsübergang, der Tag der Aufgabe bei Anträgen und Anzeigen,
die Fragen ohne Land und einige Docstrings.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 6, Klasse 4: 6.**

## Klasse 3: Überzogen oder fehlende Voraussetzung

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 3.1 | `TMSG/Kostentragung.lean`, `abstimmung` | § 40 Abs 10: Einen Beschluss gibt es nur im beschlussfähigen Beirat. Die Funktion prüft das nicht: ein Anwesender mit einer Ja-Stimme ergibt `angenommen`, ebenso 20 Anwesende (mehr als die 15 Mitglieder, wo `beschlussfaehig` `none` gibt). | Ergebnis von `beschlussfaehig` als Voraussetzung (Eingaben Einladung und Vorsitz) oder Ausgang `nichtBeschlussfaehig`; mehr als 15 als `unmoeglich`. |
| 3.2 | `TMSG/Sonstige.lean`, `uebergang` | § 24 Abs 1 erfasst Ansprüche auf Leistungen nach § 17 Abs 1. § 17 Abs 1 Satz 2: „Leistungen, die in einer Verordnung nach § 15 Abs. 2 genannt sind, sind davon nicht umfasst.“ `mussVerfolgen` beachtet das, `uebergang` lässt auch solche Ansprüche übergehen. | Parameter `inVerordnung`; dann 0 (Stichtag ab 1. April 2025; davor nach der früheren Fassung). |
| 3.3 | `TMSG/Kostentragung.lean`, `rueckstandsausweis`, `stundungMoeglich`; `TMSG/Verfahren.lean`, `anzeigeRechtzeitig`; `frage_tmsg_anzeige` | Wird nach der Regel des AVG gerechnet, so zählt nach § 33 Abs 3 AVG der Postenlauf nicht: Eine am letzten Tag zur Post gegebene Eingabe ist rechtzeitig, auch wenn sie später einlangt. Die Docstrings sagen nicht, welcher Tag zu übergeben ist. Wer den Tag des Einlangens übergibt, bekommt ein falsches `nein` bzw. einen vollstreckbaren Ausweis. Die Frage sagt nur ‚gemeldet‘. | In den Docstrings und der Antwort den Tag der Aufgabe (bei persönlicher Abgabe den Tag der Abgabe) nennen. Ob § 33 Abs 3 AVG für § 21 Abs 10 (‚vor dem Fälligkeitszeitpunkt‘) passt, als offen ausweisen. |
| 3.4 | `TMSG/Verfahren.lean`, `beizubringen` | § 33 Satz 3 nimmt nur „Nachweise und Unterlagen“ von der Mitwirkung aus, nicht die Angaben nach § 29a Abs 1 lit a. Der Docstring fragt nach Angaben und Unterlagen; `abfragbar = true` ergibt auch für eine Angabe `nein`. | Eingabe, ob es um eine Angabe oder um einen Nachweis geht; `abfragbar` nur bei Nachweisen und Unterlagen wirken lassen, oder die Funktion so benennen und beschreiben. |
| 3.5 | `TMSG/Verfahren.lean`, `einbringungstag_gemeinde` und `## Befunde` | Der Befund sagt, der Antrag zähle mit dem Tag bei der Gemeinde. Der Satz zeigt nur, dass das Ergebnis nicht vom Tag beim Organ abhängt, und das auch für Stichtage mit `none`. Als ausgewiesener Entfaltungssatz soll er nach `AGENTS.md` nicht im Befund stehen. | Satz `einbringungstag s (some g) o = some g` unter `ab juli2017 s`, oder den Befund streichen. |
| 3.6 | `Fragen/TirMindestsicherungVerfahren.lean` | Acht der zehn Fragen nennen Tirol nicht (Selbstbehalt, Gemeinde, Entscheidungsfrist, Verzicht, Selbstantrag, Anzeige, Säumnis, Beirat); für sich gelesen gelten sie scheinbar für ganz Österreich. Die Antwort zur Entscheidungsfrist sagt außerdem nicht, dass für Grundleistungen an Fremde nach § 3 Abs 3 nicht im Verwaltungsweg entschieden wird und die Höchstfrist dort nicht gilt (§ 27 Abs 2 lit a, § 30 Abs 1). | ‚in Tirol‘ bzw. ‚Tiroler Mindestsicherung‘ in jede Frage; die Ausnahme in der Antwort nennen. |

## Klasse 4: Kleinere Unschärfen

| Nr. | Datei, Deklaration | Fund | Vorschlag |
|---|---|---|---|
| 4.1 | `TMSG/Kostentragung.lean`, Kopf, Lesarten zu § 40 Abs 10 | Abgebrochener Satz: ‚Ob die Beschlussfähigkeit: Der Vorsitzende zählt …‘. | ‚Ob die‘ streichen oder den Satz vollenden. |
| 4.2 | `TMSG/Kostentragung.lean`, `beiratsmitglieder`; `frage_tmsg_beirat` | Die Zahl 15 setzt voraus, dass Mindestsicherung, Finanzen und Gemeinden bei drei verschiedenen Mitgliedern der Landesregierung liegen (§ 40 Abs 3 lit a). Bei 14 Mitgliedern würden sieben reichen. | Als Annahme im Kopf und in der Antwort nennen. |
| 4.3 | `TMSG/Sonstige.lean`, `lohnzuschuss_lesart`; `frage_lohnzuschuss` | Der Docstring nennt 7 200 Euro in zwölf Monaten; bewiesen ist nur der Wert des zwölften Monats, die dritte Teilaussage rechnet ohne die Funktion. Die Antwort sagt nicht, dass 400 Euro je Monat gemeint sind und die Grenze von 75 Prozent je Monat eine Lesart ist. | Summe über die Monate 1 bis 12 beweisen; ‚je Monat (Lesart)‘ in die Antwort. |
| 4.4 | `TMSG/Verfahren.lean`, Kopf ‚Geltungsbeginn‘ und `organ` | Auch der geltende § 27 Abs 4 spricht noch vom „Bezieher von Rehabilitationsmaßnahmen“; der Kopf stellt das als Wortlaut nur der früheren Fassung dar, der Docstring ersetzt es still durch Teilhabe. | Die gemischte Wortwahl und die Lesart ‚Teilhabemaßnahmen‘ nennen. |
| 4.5 | `TMSG/Sonstige.lean`, `vorausleistung`, `verfolgung_entfaellt_gdw`, `anrechenbareForderung`; `Verfahren.lean`, `verzichtWirksam` | Schwer lesbar bzw. zu weit: ‚Verneint der Text das nicht‘; ‚entfällt die Pflicht genau dann mit „ja“‘ (bewiesen ist `nein` der Pflicht); ‚wird der Anspruch auf Mindestsicherung um `betrag` gekürzt‘ (der Rechtssatz sagt nur, wann die Forderung zu den eigenen Mitteln zählt); ‚§ 31 Abs 1 und 2‘ beim Verzicht (nur Abs 1). | Sätze klarstellen; ‚zählt mit `betrag` zu den eigenen Mitteln‘; ‚§ 31 Abs 1‘. |
| 4.6 | `frage_entscheidung`, Antworttext | ‚die Höchstfrist von drei Monaten laufen … und verschieben sich‘. | ‚läuft … und verschiebt sich‘ bzw. ‚die drei Monate laufen‘. |

## Ohne Fund geprüft

* § 8 Abs 1: beide Lesarten als Spanne; § 11 Abs 2 nie `ja`; § 17 Abs 1 und 2; § 30 Abs 2 und 5; § 31; § 32 samt Randtagen 24. und 28.
  Dezember 2026; § 47 Abs 1.
* § 21: Außerkrafttreten mit Ablauf des 31. Dezember 2028 (§ 53 Abs 4), fünf Werktage bis 4. Jänner 2027, Terminverlust.
* § 40 Abs 7 und 10 (Hälfte, Enthaltung, Stimmengleichheit), § 41 Abs 2, § 50 Abs 10.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 3.1 | behoben: `abstimmung` verlangt Einladung, Vorsitz und die Hälfte der Mitglieder (neuer Ausgang `nichtBeschlussfaehig`); mehr als 15 Anwesende sind `unmoeglich`. |
| 3.2 | behoben: `uebergang` hat die Eingabe `inVerordnung`; ab 1. April 2025 geht dann nichts über (als Lesart im Kopf). |
| 3.3 | behoben: Docstrings und Frage nennen den Tag der Aufgabe, Versendung oder persönlichen Abgabe; § 33 Abs 3 AVG (NOR40254631) nachgelesen. Für § 21 Abs 10 als offen ausgewiesen. |
| 3.4 | behoben: `beizubringen` unterscheidet Angaben von Nachweisen und Unterlagen. |
| 3.5 | behoben: Satz auf `= some g` geändert, als Entfaltungssatz ausgewiesen, Befund gestrichen. |
| 3.6 | behoben: jede Frage nennt Tirol; die Antwort zur Entscheidungsfrist nennt die Ausnahme für Fremde nach § 3 Abs 3. |
| 4.1 | behoben: Satz vervollständigt. |
| 4.2 | behoben: Annahme im Kopf und in der Antwort. |
| 4.3 | behoben: `lohnzuschuss_lesart` beweist die Summe der zwölf Monate; die Antwort nennt die Lesart je Monat. |
| 4.4 | behoben: Lesart zu § 27 Abs 4 im Kopf und im Docstring. |
| 4.5 | behoben: Docstrings klargestellt. |
| 4.6 | behoben: Antworttext neu gefasst. |

Nachgeprüft bei der Erledigung: die im Kopf der Module genannten VwGH-Rechtssätze (Ro 2020/10/0030, 2012/10/0111, Ro 2019/10/0031,
Ro 2014/10/0004, 2011/10/0201, Ro 2016/10/0041, 2011/10/0147, Ra 2021/10/0170) wurden im RIS am 26. Dezember 2026 gelesen; sie tragen
die Wiedergabe. Die Entscheidung des LVwG Tirol LVwG-2026/23/0385-6 ist im RIS vorhanden, aber wie im Modul angegeben nicht
ausgewertet.

## Schlussdurchsicht

* `abstimmung`: Stimmen alle Anwesenden dafür, der Vorsitzende aber nicht, ist die Eingabe `unmoeglich` (vorher `angenommen`).
* `selbstantrag` nennt die Annahme der Entscheidungsfähigkeit; `frage_entscheidung` spricht vom Einlangen des Antrags.
