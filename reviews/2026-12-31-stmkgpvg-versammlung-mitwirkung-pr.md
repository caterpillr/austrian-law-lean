# Unabhängiges Review: StmkGPVG (Versammlung, Mitwirkung, Ausschuss, Freistellung, Wahlverfahren, Fragen, Fristzeilen)

Maßstab: Gesamtfassung 31. 12. 2026 (Gesetzesnummer 20000442). Zuerst wurden die Fragen und Signaturen allein am Text beantwortet, dann mit den Modellen verglichen. Kein Build, kein RIS, kein Web. Zeilen und Ergebnisse sind gelesen und von Hand gerechnet.

## Ergebnis

Kein Fund der Klasse 1. Alle acht Antworten der Fragen stimmen mit der Blindlösung überein (Umlage 6/15 Euro, Enthebung nein, Einspruch bis 15. März, Sofortfall nein, Karenz offen, 15 Tage, Anfechtung bis 21. Juni, zwei Freigestellte). Schwellen und Mehrheiten (§§ 8, 12, 13, 15, 16, 19, 20, 38, 39, 45, 47, 48, 50) stimmen.

Klassen: 1 falsches Ergebnis, 2 irreführend oder zu weit, 3 fehlende Bedingung oder fehlender Test, 4 Wortlaut.

## Funde

1. **Klasse 3**, `Mitwirkung.lean`, `kommissionZuBefassen`. § 10 Abs 8: „sind die Abs.2 bis 6 nicht anzuwenden.“ Die Befassung der Kommission ist Abs 5. Bei einer Sofortmaßnahme (oder einer unaufschiebbaren Maßnahme der Z 4/11, Abs 3) und fehlendem Einvernehmen sagt die Funktion `some .ja`. Die Nacharbeit hat `sofort` nur in `befassungRechtzeitig` und `einspruchVorzulegen` ergänzt. Abhilfe: Eingabe `sofort` (und `unaufschiebbar` wie in `einvernehmenVorher`) oder Vorbehalt im Docstring.
2. **Klasse 3**, `Mitwirkung.lean`, `befassungRechtzeitig`. § 10 Abs 3: unaufschiebbare Maßnahmen der Z 4 und 11 sind möglich, „ohne daß das vorgesehene Einvernehmen anzustreben ist“. Die Funktion kennt das nicht und sagt `nein` (Frist verletzt). Abhilfe: Eingabe `unaufschiebbar` mit Ziffer, oder im Docstring ausschließen.
3. **Klasse 3**, `Ausschuss.lean`, `neuwahlAusschreibung`. § 21 Satz 2 gilt nur „In den Fällen des § 20 Abs.2 Z.2 bis 5“. Die Funktion hat keine Eingabe für den Grund; bei Auflassung (Z 1) oder Aufsichtsauflösung (§ 46a) liefert sie nach 42 Tagen `nein`, obwohl der Text dort keine Frist nennt. Abhilfe: Grund als Eingabe, sonst `offen`.
4. **Klasse 3**, `Wahlverfahren.lean`, `zentralvorschlagZulaessig`. § 32 gilt „in den Gemeinden mit bis zu 2000 Bediensteten“; darüber wird der Zentralausschuss gewählt (§ 13 Abs 1). Die Funktion sagt auch dort `ja`. Abhilfe wie bei `anhebungBeschlossen` (Gemeindegröße, sonst `none`/`offen`).
5. **Klasse 3**, `site/beitraege/fristen/StmkGPVG.md`, Zeile Einspruch (auch `frage_stmk_gemeinde_einspruch`). § 10 Abs 6: dem Dienststellenausschuss (Dienststellenpersonalvertreter), „wenn ein Zentralausschuß nicht besteht“; sonst handelt der Zentralausschuss (§ 14 Abs 1 Z 4). Die Zeile nennt nicht, wer handeln darf (nicht die betroffene Person), und „Mitteilung an den Ausschuss“ passt weder zum einzelnen Personalvertreter noch zeigt es den Zentralausschuss. Abhilfe: „(nur die Personalvertretung, nicht die betroffene Person; mit Zentralausschuss dieser)“, Beginn „Mitteilung an die Personalvertretung“; in der Antwort ein Satz zum Zentralausschuss. Beim Ändern Prüfsumme und `ab_wann` in `verify/beitraege/fristen/StmkGPVG.json` mitziehen.
6. **Klasse 3**, `Ausschuss.lean`, `ruhtBeiKarenzOderDienst`. § 19 Abs 6 nennt „Krankheit verhindert“ oder „beurlaubt“. Ein Präsenz- oder Zivildienst ist keine Beurlaubung; zwischen sechs Wochen und drei Monaten liefert die Funktion dafür dennoch `offen`, und der Docstring begründet das mit der Beurlaubung. Abhilfe: Art der Abwesenheit als Eingabe (Dienst: `nein`) oder die Lesart ausdrücklich nennen.
7. **Klasse 4**, `Freistellung.lean`, `Anspruch.keine`. § 39 Abs 2: Ausdehnung „bis zu fünf Wochen“. `bildungsfreistellung 5 15 11 .ja .ja` gibt `keine` („Keine Freistellung nach § 39“), obwohl der Dienstgeber bis zu 10 Tage davon gewähren kann. Abhilfe: Docstring „nicht in diesem Umfang“.
8. **Klasse 4**, `frage_stmk_gemeinde_bildung`. § 39 Abs 2 verlangt neben dem Ausnahmefall das „Vorliegen eines Interesses an einer besonderen Ausbildung“; die Antwort nennt nur den Ausnahmefall.
9. **Klasse 4**, `Wahlverfahren.lean`, `zaehlendeBewerber`. § 32 Abs 1: „die dreifache Anzahl der zu vergebenden Mandate“, also alle Mandate im Zentralausschuss. Der Parameter `mandate` bedeutet in `zentralvorschlagZulaessig` die Mandate der Wählergruppe; der Docstring sollte sagen, welche Zahl gemeint ist.
10. **Klasse 4**, `Wahl.lean`, „Nicht modelliert“: Die Aufzählung zu `StmkGPVG.Wahlverfahren` nennt „§§ 27 bis 29, 34, 36“, § 32 fehlt.
11. **Klasse 4**, `PRUEFBLATT.md`, „ohne Wirkung“:
    - Zeile „30, 33, 35, 36a, 37 | keine Rechenregel“: § 36a (AVG) wirkt auf gerechnete Ergebnisse (Postlauf, Frühjahr 2020 in `Wahlverfahren`). § 30 Abs 2 (Briefwahl nur bei dienstlichen Gründen, Krankheit, Urlaub) ist eine Regel: als „nicht modelliert“ führen.
    - Zeile „1-5 | Eingaben“: § 5 Abs 2 (mindestens 21 Bedienstete je Teil), § 5 Abs 6 und § 1 Abs 4 (fünf Bedienstete) sind Zahlenregeln: nicht modelliert statt wirkungslos.
    - Zeile „40-44“: richtig für die gerechneten Ergebnisse; § 42 Abs 2 (Zustimmung zur Versetzung, Kündigung) ist aber eine Regel mit Rechtsfolge, also nur „nicht modelliert“.

## Nachprüfung der letzten Korrekturen (Review vom 31. 12.)

| Fund dort | Ergebnis |
| --- | --- |
| 1 | Umgesetzt; 42 Tage `nein`, 43 Tage `offen`, drei Monate richtig. Rest: oben Fund 6. |
| 2 | Umgesetzt (`none` ohne Ausschuss). Rest: oben Fund 1. |
| 3 | Umgesetzt (`teilweise`, Satz neu). Rest: oben Fund 7. |
| 4 | Umgesetzt; 1. Juni `nein`, 2. Juni `ja`, verspäteter Beschluss zählt nicht. |
| 5 | Umgesetzt (beide Eingaben, Beispiele). |
| 6 | Umgesetzt (`none` über 2 000 und für `neuerlich`). |
| 7 | Umgesetzt in den zwei genannten Funktionen; siehe Funde 1 und 2. |
| 8, 9 | Umgesetzt. |
| 10, 11 | Im Kopf ausgewiesen. |
| 12 | Drei neue Funktionen stimmen (12, 3 und 2 Wochen; Verfügung nach § 5 Abs 2; mindestens fünf). |
| 13 | Bewusst offen, im Kopf genannt. |
| 14, 15 | Berichtigt. |

## Ohne Befund

Zeile Wahlanfechtung (§ 36: Berechtigte, zwei Wochen, Folge); Fristtage 2027 der Fragen und Zeilen; Umlage und Anhebung; Enthebung; Größe von Zentralausschuss und Kommission; Stufen der Dienstfreistellung; §§ 19 Abs 3, 20 Abs 2, 53b.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: Eingabe `sofort` in `kommissionZuBefassen`; unaufschiebbare Maßnahmen als nicht erfasst genannt. |
| 2 | Im Docstring als nicht erfasst genannt: Abs 3 nimmt nur vom Einvernehmen aus, zur Frist des Abs 4 sagt er nichts. |
| 3 | Behoben: Eingabe `fallMitFrist`, sonst `offen`. |
| 4 | Behoben: über 2 000 Bedienstete `offen`. |
| 5 | Behoben: Zeile nennt, wer handeln darf; die Frage setzt voraus, dass es keinen Zentralausschuss gibt. |
| 6 | Als offene Frage im Docstring genannt. |
| 7 bis 10 | Behoben (Docstrings, Frage zur Bildungsfreistellung, Kopf). |
| 11 | Im Prüfblatt nachgetragen. |
