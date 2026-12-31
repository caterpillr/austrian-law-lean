# Review: SchUG-BKV, Aufnahme, Beurteilung, Prüfungen, Verfahren, 28. 12. 2026

Geprüft: `SchUGBKV/Aufnahme.lean`, `SchUGBKV/Beurteilung.lean`, `SchUGBKV/Pruefungen.lean`, `SchUGBKV/Verfahren.lean`,
`Fragen/SchuleFuerBerufstaetige.lean` (nicht `SchUGBKV/Dauer.lean`) und das Prüfblatt. Zuerst wurden Gesetzestext, Fragen und Grenztage
für sich gelesen, dann die Modelle. Nicht mit Lean nachgerechnet; die Ergebnisse folgen aus den Definitionen. Kein Mensch hat die
rechtliche Richtigkeit geprüft.

Die Antworten auf die neun Fragen und die Grenztage zu § 35 Abs 4, § 38 Abs 2, § 40 Abs 3, §§ 62 und 63 stimmen mit der eigenen Lösung
überein. Die Dreijahresregel des § 38 Abs 2 fehlt in der Fassung vom 2. Dezember 2026 (`NOR40240079`) tatsächlich.

## Gate

0. **Die Stellenprüfung läuft für die vier Module leer und wäre danach rot.** Die „Fassung“-Absätze schreiben „§ 5 `NOR…`“ statt
   „§ 5 (`NOR…`)“; in `Beurteilung` steht zudem „Gesetzesnummer“ am Zeilenende vor der Nummer. `integrieren.py --eintraege` legt deshalb
   „0 Bestimmungen“ an, und `stellen.py` warnt nur „steht nicht in stand.json“. In einer Kopie mit berichtigter Schreibweise meldet
   `stellen.py` fünf Fehler: § 45 (`Beurteilung`) und § 61 Abs 1 bis 4 (`Verfahren`) ohne `@key` oder `@nicht-modelliert`, dazu Warnungen
   für einzelne Sätze (§ 6 Abs 2 Satz 1, § 7 Abs 1 Satz 1, § 35 Abs 4, § 38 Abs 2 Satz 1 und Abs 5 Satz 1, § 40 Abs 3 Satz 2 und 3).

## Klasse 1: falsches Ergebnis

1. **`Beurteilung.endeZ5` / `endeZ5_gdw`, Kolloquium vor der Modulwiederholung.** § 32 Abs 1 Z 5: „mit dem Zeitpunkt, in dem die
   Leistungen … bei der letztmöglichen Ablegung oder Wiederholung eines Kolloquiums“ negativ beurteilt wurden. Die Funktion vergleicht nur
   die Summe der negativen Antritte mit dem heutigen Stand. Beispiel: zwei negative Kolloquien, als noch drei Antritte offen waren, danach
   Modulwiederholung negativ: `endeZ5 .ersteWiederholungNegativ 2 = true`. Ebenso ein einziges früheres Kolloquium und danach die weitere
   Wiederholung negativ: `endeZ5 .weitereWiederholungNegativ 1 = true`. In beiden Fällen war kein Kolloquium bei seiner Ablegung das
   letztmögliche. Ob die Eigenschaft dann mit der Modulnote endet, sagt Z 5 nicht.
   Vorschlag: eigene Eingabe, ob der letzte negative Antritt nach dem letzten Modulbesuch lag; sonst `offen`.
2. **`Beurteilung.endeFernbleiben`, Fristende zu Weihnachten.** Das Fenster `offen` reicht nur bis Tag 16. Zustellung Donnerstag,
   11. Dezember 2025: Tag 14 ist der 25. Dezember, der nächste Werktag Montag, der 29. (Tag 18). `endeFernbleiben 18 false .nein = .ja`,
   bei einer Verschiebung wäre die Frist noch offen. Ebenso Tag 17 bei Tag 14 am Freitag, dem 25. Dezember 2026. Ursache: Die Frist ist von
   Hand gerechnet. Vorschlag: Zustellungsdatum als Eingabe und `Grundlagen.Fristende` wie in `Verfahren`. Dasselbe Muster „+3 Tage“ steht
   in `arbeitNichtBeurteilt` und `alteVorschriften`.
3. **`Pruefungen.vorgezogenZulaessig`, Voraussetzung fehlt.** § 35 Abs 3: „vor dem Prüfungstermin der erstmaligen Zulassung zur
   Hauptprüfung“. Keine Eingabe dafür; auch nach diesem Termin ist das Ergebnis `true`.
4. **`Verfahren.widerspruchGewahrt`, Einbringungsstelle fehlt.** § 62 Abs 1: „bei der Schule, im Falle der Externistenprüfungen bei der
   Prüfungskommission“. Ein schriftlicher Widerspruch an die Schulbehörde gilt im Modell als gewahrt (`ja`).

## Klasse 2: Lücke

5. **`Aufnahme.privatvertragUnwirksamFestgestellt`** gibt für jede Privatschule ohne „Voraussetzungen“ `true`, auch für die Aufnahme als
   außerordentlicher Studierender nach § 6 Abs 1 Z 2, die gerade fehlende Voraussetzungen verlangt. Welche „schulrechtlichen
   Aufnahmsvoraussetzungen“ § 7 Abs 4 dann meint, ist eine Lesart; sie steht nirgends.
6. **`Aufnahme.ausserordentlich`, einzelne Module.** § 6 Abs 2 Satz 1 („nur unter Beachtung der Bestimmungen des § 32 Abs. 1 Z 5“) ist
   keine Eingabe; das Ergebnis ist trotzdem `ja`. Der Punkt steht unter ‚Nicht modelliert‘, dann darf das `ja` aber nicht sicher sein.
7. **`Beurteilung.kolloquiumOffen .nichtBeurteilt = true` ohne § 27 Abs 2 Satz 2.** Wer im praktischen Unterricht zu viel versäumt und
   nicht nachgeholt hat, ist „in diesem Modul nicht zu beurteilen“; § 23 Abs 1 gäbe ihm sonst das Kolloquium, das § 27 Abs 2 an die
   Nachholung bindet. Vorschlag: Ausnahme als Eingabe oder wenigstens im Doc-Kommentar.
8. **`endeFernbleiben`, teilweise Antwort.** `gemeldet` verlangt Rechtfertigung und Bleibeerklärung. Wer nur eines davon abgibt, bekommt
   `ja`; § 32 Abs 1 Z 6 spricht vom „ungenützten Ablauf“. Das ist offen.
9. **`Pruefungen.externistenAnBerufstaetigenform false = true`.** § 42 Abs 1: „nur dann …, wenn“ ist notwendig, nicht hinreichend. Der
   Name sagt nicht, dass `true` nur „nicht ausgeschlossen“ heißt.
10. **`Pruefungen.alteVorschriften`** gilt nach § 40 Abs 3 Satz 1 nur für die Vorprüfung und nicht standardisierte Prüfungsgebiete. Das ist
    keine Eingabe; auch für eine standardisierte Klausur kommt `ja` oder `nein`.
11. **§ 63, sichere Daten ohne Verschiebung.** `organfristEnde`, `behoerdenfristEnde` und `gerichtsfristEnde` liefern auch auf Sonn- und
    Feiertagen einen festen letzten Tag. Das ist eine Höchstfrist mit Handlung am Ende (AGENTS.md: offene Lesart, Bausteine mit Kalender).
12. **Stichtage.** Nach § 69 Abs 25 Z 3 ändert sich am 1. September 2027 bei § 62 nur Abs 3. `widerspruchStichtag` (Abs 1 und 2) gibt
    dennoch ab dann `none`, `behoerdenfristStichtag true` (hängt an § 62 Abs 3) hat keine Obergrenze. §§ 6, 21 und 23a in der Fassung
    BGBl. I Nr. 53/2010 gelten nach § 69 Abs 6 je Schule ab 2010/11 oder erst 2011/12; die Stichtage antworten schon ab 1. September 2010
    sicher.

## Klasse 3: kleiner

13. **§ 27 Abs 1 verweist ins Leere:** Die Befreiung steht in § 13 Abs 5, nicht in Abs 4 (Wahlmöglichkeiten). `Beurteilung` übernimmt
    „Befreiungen (§ 13 Abs 4)“ ungeprüft. Nach AGENTS.md 8a: Fassungsgeschichte prüfen, dann Issue und Seite unter ‚Fehler‘.
14. **`@key` zu weit:** `10010057/p36/abs2` deckt auch Antrag (Satz 1) und Kompensationsprüfung (Satz 2), modelliert ist nur Satz 3.
    `10010057/p42/abs1` deckt die ganze Aufzählung, modelliert ist nur der Schlussteil. Beim Fernbleiben von der mündlichen
    Kompensationsprüfung geht nach § 36 Abs 2 diese verloren, keine Wiederholung; das sagt der Doc-Kommentar zu
    `verbleibendeWiederholungen` nicht.
15. **Wertungen als `Bool`:** Eignung (`ordentlich`), Verschulden und Facheinschlägigkeit (`versaeumnisfolge`).

## Klasse 4: Prosa

16. **Rechtsprechung:** VwGH 4. 7. 2018, Ra 2017/10/0007, fehlt. Es ist unter den drei Treffern zu § 32 und betrifft genau Z 4: Ob das
    Fehlen „auf rücksichtswürdige Gründe zurückzuführen ist“, ist eine Einzelfallbeurteilung und keine Ermessensentscheidung. Die Zahl 10
    je Halbjahr oder zusammen entscheidet es nach dem Gelesenen nicht.
17. **BVwG W129 2317269-1** stützt die Unzulässigkeit der E-Mail auf § 71 SchUG und § 13 AVG, nicht auf § 62 SchUG-BKV. Das gehört zum
    Zitat in `Verfahren`.
18. **Mehr behauptet als modelliert:** Modultabelle von `Verfahren` und Prüfblatt nennen § 61 Abs 3, es gibt keine Deklaration dazu.
    `Beurteilung` nennt „Z 4 bis 7“, Z 7 fehlt.
19. **`versaeumnisfolge`:** „Ein Versäumnis mit Verschulden regelt der Satz nicht“. Satz 2 spricht vom „Versäumnis des Unterrichtes im
    genannten Ausmaß“ ohne Verschulden; dass er den verschuldeten Fall nicht erfasst, ist eine Lesart. `none` bleibt richtig.

## Prüfblatt, Stichprobe

* §§ 8 bis 10 „ohne Wirkung“: nachvollziehbar (Ergebnis der Prüfung ist Eingabe).
* § 13 „ohne Wirkung“: Die Begründung übergeht die Auflage eines Kolloquiums in Abs 5 Schlussteil, eine eigene Rechtsfolge.
* §§ 33, 34 „ohne Wirkung“: Für § 34 Abs 3 (Anwesenheit aller, unbedingte Mehrheit, Stimme des Vorsitzes) trägt das nicht; die Regel ist
  rechenbar und entscheidet über die Beurteilung.
* Rechtsprechungsabfrage „SchUG-BKV § 32“ (VwGH, Volltext) am 28. 12. 2026 wiederholt: dieselben drei Treffer, siehe Befund 16.

## Erledigung

| Fund | Was getan |
|---|---|
| 0 | Fassungs-Absätze in „§ n (`NOR…`)“; §§ 45 und 61 modelliert oder als nicht modelliert begründet, die genannten Sätze zugeordnet. |
| 1 | `endeZ5` nimmt „letzter war der letztmögliche“ als Eingabe und ist dreiwertig; `endeZ5_gdw` angepasst. |
| 2 | `endeFernbleiben`, `arbeitNichtBeurteilt`, `alteVorschriften` rechnen mit `Grundlagen.Fristende` und Kalender statt „+2“ bzw. „+3 Tage“. |
| 3 | `vorgezogenZulaessig`: Eingabe `vorHaupttermin`. |
| 4 | `widerspruchGewahrt`: Eingabe `richtigeStelle`; falsche Stelle innerhalb der Frist `offen`. |
| 5 | `privatvertragUnwirksam` dreiwertig; außerordentlich nach § 6 Abs 1 Z 2 `offen`, Lesart im Kopf. |
| 6 | `Bewerbung.z5Beachtet` (Wertung) für § 6 Abs 2 Satz 1. |
| 7 | `kolloquiumOffen` mit Eingabe `nachholungFehlt` (§ 27 Abs 2), dann `offen`. |
| 8 | Rechtfertigung und Erklärung getrennte Eingaben; nur eines von beiden `offen`. |
| 9 | Umbenannt in `externistenAnBerufstaetigenformNichtAusgeschlossen`, Docstring nennt die notwendige Bedingung. |
| 10 | `alteVorschriften`: Eingabe `standardisiert`, dafür `none`. |
| 11 | Fristen des § 63 sind `Ende` mit offener Verschiebung. |
| 12 | §§ 6, 21, 23a antworten ab 1. September 2011; `widerspruchStichtag` ohne Obergrenze; Kolloquiumsfall des § 63 Abs 4 bis 31. August 2027. |
| 13 | Verweis in § 27 Abs 1 auf § 13 Abs 4 im Kopf von `Beurteilung` genannt. Eine Seite unter ‚Fehler‘ braucht ein Issue und die Fassungsgeschichte und ist hier nicht angelegt. |
| 14 | `@key` auf `p36/abs2/satz3` und `p42/abs1/s1` verengt, Rest begründet; Kompensationsprüfung im Docstring. |
| 15 | Unverändert: Eignung, Verschulden und Facheinschlägigkeit sind festgestellte Tatsachen (Ergebnis der Prüfung bzw. Beurteilung), im Docstring von `versaeumnisfolge` gesagt. |
| 16 | VwGH Ra 2017/10/0007 aufgenommen. |
| 17 | Bei BVwG W129 2317269-1 die Stützung auf § 71 SchUG und § 13 AVG genannt (Analogie). |
| 18 | `ausfertigungVerlangbar` und `ausfertigungVollstaendig` (§ 61 Abs 3 und 4) ergänzt; Kopf nennt Z 4 bis 6, Z 7 unter ‚Nicht modelliert‘. |
| 19 | Als Lesart formuliert. |
