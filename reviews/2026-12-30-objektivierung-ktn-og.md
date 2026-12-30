# Review: K-OG, Objektivierung bei der Aufnahme (30. 12. 2026)

Geprüft: `AustrianLawLean/KtnOG/Objektivierung.lean` (M) und `AustrianLawLean/Fragen/Objektivierung.lean` (F). Zwei Schritte: zuerst eigene Antworten allein aus dem
Gesetzestext (samt früheren Fassungen der §§ 4, 6, 10), dann Vergleich mit dem Modell. Nur gelesen, nichts gebaut. Klassen: 1 Ergebnis ohne Grundlage im Gesetz,
2 fehlende Voraussetzung oder Fall, 3 Aussage weiter als der Text, 4 nur Prosa.

## Befunde

1. **F:22-23, Klasse 1.** § 4 Abs 5: „Die Ausschreibung darf weiters unterbleiben, wenn a) ein projektbezogenes, zeitlich befristetes Dienstverhältnis begründet werden soll“.
   Modell: „Nein … ohne sie darf das Land nicht von der Ausschreibung absehen.“ Abs 4, 5 und 6 erlauben das auch ohne Abs 3. Fix: Frage und Antwort auf § 4 Abs 3 beschränken („Nach § 4 Abs 3 nicht“), Abs 4 bis 6 nennen.
2. **M:200-216, 295-296, 75-77, Klasse 1.** lit b: „dieses Objektivierungsverfahren oder das Ende eines … begründeten Dienstverhältnisses nicht länger als zwei Jahre zurückliegt“.
   Modell: `offen`, wenn nur das Dienstverhältnisende in der Frist liegt. Lesart B (nur das Verfahren) streicht den zweiten Halbsatz; so ist er nicht lesbar. Fix: nur Lesart A (`ja`), `zeitB` und Befund entfernen.
3. **M:186-216, 72-74, Klasse 2.** § 4 Abs 3: „Die Ausschreibung darf aus wichtigen dienstlichen Gründen, wie insbesondere bei dringendem Personalbedarf, unterbleiben“.
   Modell: `ja` allein aus lit a bis c. Fix: Feld `wichtigeGruende : Wertung` ohne Voreinstellung in `und` aufnehmen; Beispiele, Docstring und Befund anpassen.
4. **M:136-141, Klasse 1.** § 10 Abs 1: „hat binnen drei Tagen nach Erhalt dieser Information (§ 8 Abs.6) die Möglichkeit“.
   Modell: Ist das Ende kein Werktag, ist jeder spätere Tag `offen`, auch Monate danach (23. 12. 2026, Anfrage im März 2027). Eine Verschiebung reicht höchstens bis zum nächsten Werktag.
   Fix: nach dem nächsten Werktag `nein` (Baustein `Grundlagen/Fristende`), Beispiel dazu.
5. **M:127-141, 83-84, Klasse 1.** § 8 Abs 6: „längstens jedoch innerhalb einer Woche nach dem letzten Verfahrensschritt“.
   Modell: Endet die Frist am Karfreitag oder 24. Dezember, ist der Tag danach `nein`, obwohl die Verschiebungsregel als ungelesen bezeichnet wird (Ende 3. 4. 2026, Handlung 7. 4.; Ende 24. 12. 2026, Handlung 28. 12.).
   Fix: diese Tage wie in `AGENTS.md` als offenes Ende zwischen zwei Tagen rechnen.
6. **M:242-244, 320-322, Klasse 1.** § 8 Abs 5: „darf dieser Verfahrensschritt insgesamt nur dann positiv bewertet werden, wenn jeder einzelne Teilbereich positiv beurteilt wurde“.
   Modell: alle Teile `ja` ergibt `ja`; auch `[]` ergibt `ja`. Der Text nennt nur eine notwendige Bedingung. Fix: `nein` bei einem negativen Teil, sonst `offen` (oder umbenennen in eine Sperre `positivAusgeschlossen`), `[]` abfangen.
7. **M:133-141, 246-255, Klasse 2.** § 8 Abs 6: „Jedem einzelnen Bewerber ist unverzüglich, längstens jedoch innerhalb einer Woche nach dem letzten Verfahrensschritt, schriftlich mitzuteilen“.
   Modell: `ja` ohne „unverzüglich“; auch eine Mitteilung vor dem letzten Schritt oder ein Begehren vor Erhalt ist `ja`. Fix: Funktion als Höchstfrist benennen oder Wertung `unverzueglich` ergänzen; `tag` vor `ereignis` abfangen.
8. **M:257-260, Klasse 2.** § 10 Abs 3: „Beträgt der Durchschnittswert eines Bewerbers, der Informationen nach Abs. 1 begehrt, mindestens 3“ (Abs 1: „nicht in Betracht kommt“).
   Modell: „begehrbar“ = `ja` nur aus Wert und Frist. Fix: Eingaben für „nicht in Betracht kommend“ und „Information begehrt“.
9. **M:152-182, Klasse 2.** § 4 Abs 6 lit b: „die befristet für die Dauer dieser Funktion in den Landesdienst aufgenommen werden“.
   Modell: Die Konstruktoren und ihre Docstrings lassen die Voraussetzungen weg (Befristung bei b, c, d, e, g, i; besondere Eignung des Arbeitsplatzes bei f; Dauer der Ausbildung bei h).
   `ausschreibungEntfaellt .sekretariat` gilt so auch für eine unbefristete Aufnahme. Fix: Docstrings vollständig und als Annahme ausweisen, oder Bedingungen als Eingaben.
10. **M:21-24, Klasse 3.** Art V Abs 2 LGBl 74/2022: „Die Bestimmungen des Art. II dieses Gesetzes finden keine Anwendung auf die Aufnahme … wenn zum Zeitpunkt des Inkrafttretens dieses Gesetzes bereits eine Ausschreibung erfolgt ist.“
    Modell: Die Übergangsbestimmungen „betreffen §§ 4 bis 11 nicht“. Das ist falsch: Diese Novelle brachte lit h; LGBl 117/2020 regelt zudem eine Abweichung von § 4 Abs 5 lit b, LGBl 26/2025 hat ebenfalls eine Regel für laufende Ausschreibungen.
    Fix: Satz streichen und die Regeln nennen; Wirkung auf lit h prüfen.
11. **M:18-19, 223-224, 236-238, Klasse 3.** § 6 Abs 3 (Fassung 2021): „als die fünf besten Bewerber“.
    Modell: Funktionen mit Ausschreibungstag antworten vor 2022 mit `none`; `bewerbungsfristMindestens` liefert dennoch `Bool`, `weiterBeteiligte` stets die Zahlen ab 2022. Fix: Stichtag ergänzen oder die Aussage einschränken.
12. **M:99-108, Klasse 3.** § 8 Abs 4: „so ist jener Bewerber vorzuziehen, der bei den … besonders zu gewichtenden Kriterien die bessere Durchschnittsnote erhalten hat.“
    Modell: Abs 4 stehe in der Verordnung; Abs 4/5 des § 4 seien ohne Rechenregel (Abs 5 lit b nennt ein halbes Jahr, Abs 4 eine frühere Ausschreibung ohne Empfehlung); Abs 6 heißt „Befugnis“, ist aber Pflicht.
    Auch § 6 Abs 1a/1b (sieben Jahre, sechs Monate) und § 10 Abs 2/6 (eine, zwei Wochen) sind rechenbar. Fix: Gründe berichtigen („noch nicht modelliert“).
13. **F:34-35, Klasse 4.** § 10 Abs 1: „binnen drei Tagen nach Erhalt dieser Information“. Die Frage mischt „Bis wann“ mit „wenn Sie am … fragen“; „Regel des Kärntner Verfahrensrechts“ ist unbelegt (auch M:82-83; in Betracht kommt etwa Art 5 EuFrÜb).
    Fix: „Ist eine Anfrage am Montag, 28. Dezember, noch rechtzeitig?“ und „welche Verschiebungsregel gilt, ist nicht geprüft“.
14. **M:131, Klasse 4.** Kein Normsatz. Kommentar „Datum.toTag zählt ab 2000“ ist falsch (es zählt ab 1600); auch „Fristen auf sie geben `offen`“ trifft nur das Ereignisjahr. Fix: Kommentar und unnötige Grenze 2000 streichen.
15. **M:53-54, 107, Klasse 4.** § 11 Abs 1: „gilt … hinsichtlich der Aufnahme des an erster Stelle gereihten Bewerbers als Aufnahmeempfehlung“. `aufnahmeempfehlung` rechnet das, „Nicht modelliert“ nennt Abs 1.
    Im Zitat zu § 10 Abs 1 steht zudem ein „…“, wo der geltende Text nichts auslässt. Fix: beides berichtigen.

## Nach Prüfung verworfen

* § 10 Abs 3 „mindestens 3“ als Zahlenwert ab 3,00: entspricht dem Wortlaut.
* Grenzen 13/14 Tage, 3,00/3,01, lit h ab 1. 9. 2022, lit i ab 1. 1. 2024: stimmen mit meinen Antworten überein.
* Übrige Wortlaut-Zitate im Kopf: beim Lesen wortgleich.

## Erledigung

| Nr | Klasse | Was geschah |
|---|---|---|
| 1 | 1 | Frage „Darf das Land ohne neue Ausschreibung aufnehmen?“ auf § 4 Abs 3 beschränkt; Ausnahmen Abs 4 bis 6 ausdrücklich nicht geprüft (`Fragen/Objektivierung.lean`). |
| 2 | 1 | Gegenlesart B („nur das Verfahren“) gestrichen; gelesen wird nur „einer der beiden Zeitpunkte“ (`zweiJahreFrist`), mit Begründung im Befund. |
| 3 | 2 | „wichtige dienstliche Gründe“ als eigene Wertung `wichtigeGruende` ohne Voreinstellung in `unterbleibenAbs3`; Beispiele angepasst. |
| 4 | 1 | `fristGewahrt`: Verschiebung reicht nur bis zum nächsten Werktag; danach `nein` (`naechsterWerktag`, Beispiele 2027-01-08 und 2026-12-29). |
| 5 | 1 | Karfreitag und 24. 12. sind `offen` (`unsicherTag`); Befund nennt, dass Landesfeiertage nicht geprüft sind. |
| 6 | 1 | `schrittPositiv` ersetzt durch `schrittPositivErlaubt`: alle Teile positiv ergeben nur `offen` (notwendige Bedingung), `[]` ist nicht mehr `ja`. |
| 7 | 2 | `mitteilungRechtzeitig` heißt `mitteilungInHoechstfrist`; „unverzüglich“ ist ausdrücklich nicht gerechnet. |
| 8 | 2 | `ueberpruefungBegehrbar` verlangt die Tatsachen „nicht in Betracht“ und „Information begehrt“; ohne sie `nein`. |
| 9 | 2 | `ausschreibungEntfaellt` nimmt die Voraussetzungen der lit als Eingabe `voraussetzungen` an; Docstrings nennen sie. |
| 10 | 3 | Geltungsbeginn neu gefasst: die Übergangsregel von 2022 (lit h, Ausschreibung vor Inkrafttreten) ist benannt; die Novellen 2020 und 2025 sind als nicht gelesen genannt. |
| 11 | 3 | `weiterBeteiligte` liefert `none` vor 2022; `bewerbungsfristMindestens` braucht keinen Stichtag, weil § 5 Abs 2 seit 1992 unverändert ist (Geltungsbeginn). |
| 12 | 3 | „Nicht modelliert“ berichtigt: § 8 Abs 4 ist Gesetzestext, nicht Verordnung; § 4 Abs 5 lit b, § 6 Abs 1a bis 1c und § 10 Abs 2/6 als rechenbar genannt. |
| 13 | 4 | Frage 4 neu gefasst (Anfrage am Montag, 28. 12.; Verschiebung nicht geprüft), nennt Kärnten. |
| 14 | 4 | Kommentar „zählt ab 2000“ ersetzt. Die Grenze 2000 bleibt als Prüfgrenze der Tageszählung (ab 2000 geprüft), nicht als Behauptung über `Datum.toTag`. |
| 15 | 4 | § 11 Abs 1 im Befund als nur über Abs 2 gerechnet genannt; Zitat § 10 Abs 1 ohne „…“ (wortgleich). |

Zitatprüfung nach der Änderung: `tools/zitate.py` OK. Die Gegenprobe der Sätze erfolgte nicht durch den Review, sondern durch die Lean-Beispiele (`decide`); der Review wird nicht erneut gelesen.
