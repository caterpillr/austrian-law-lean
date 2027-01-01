# Review: K-OG, Leitungsfunktionen, KABEG und Wechsel ohne neues Verfahren (31. 12. 2026)

Umfang: `KtnOG/Leitungsfunktionen.lean`, `Fragen/LeitungsfunktionenKaernten.lean`, Änderung in `KtnOG/Objektivierung.lean` (§ 6 Abs 1a bis 1c, §§ 12 bis 21, 23).

Methode: (1) Blind nur aus Gesetzestext, älteren Fassungen und den öffentlichen Fragen eigene Antworten und Grenztage. (2) Vergleich mit Änderung und Code,
Proben mit `#eval`, § 6 in den Fassungen zum 1. 3. 2022 und 1. 6. 2023 und eine Judikaturabfrage (§ 16, VwGH) neu im RIS.

## Blinde Grenztage (Vergleich mit dem Modell)

1. Ablauf 14. 6. 2027: Mitteilung 12. 3. rechtzeitig, 14. 3. (So) nach Wortlaut rechtzeitig, 15. 3. zu spät. Modell: 14. 3. `offen`, sonst gleich.
2. Ablauf 30. 6. 2027: 30. 12. 2026 rechtzeitig, 31. 12. Zweifel (Monatsende), 4. 1. 2027 zu spät. Gleich.
3. Ausschreibung 1. 3. 2027: Frist bis 28. 3. zu kurz, bis 29. 3. genug. Gleich.
4. Ende 31. 8. 2027: 29. 2. 2028 ja, 1. 3. 2028 nein, mit 30 Tagen Zivildienst ja. Gleich.
5. Frei am 29. 2. 2028: äußerste Grenze 29. 4. 2028 (Sa), Verschiebung offen. Gleich.
6. 31. 12. 2025 altes Recht (drei Beurteilungen, ohne Persönlichkeitstest), 1. 1. 2026 vier Schritte. Gleich.
7. Sieben Jahre seit 1. 1. 2020: 31. 12. 2026 Zweifel, 1. 1. 2027 ja. § 21 Abs 2: 28. 2. 2029 ja, 1. 3. 2029 nein. Gleich.

## Funde (Klasse 1 falsches Ergebnis, 2 irreführend, 3 klein, 4 Prosa)

1. **Klasse 1, Hemmung vor 2024** (`lehrlingOhneVerfahren`, Kopf „Geltungsbeginn“): § 6 Abs 1c steht erst seit `LKT40018542` (1. 1. 2024) im Gesetz. `LKT40015957`
   (Fassung 2022/2023) hat Abs 1a und 1b, aber keinen Abs 1c. Der Kopf sagt „Abs 1a bis 1c ab 1. 1. 2022“. Probe: Ende 31. 8. 2022, Bewerbung 1. 4. 2023, 90 Diensttage ergibt `ja`.
   Vorschlag: vor 2024 `dienst` nicht anrechnen oder bei `0 < dienst` `none`.
2. **Klasse 1, Landeshauptmann** (`Fragen.frage_ktn_anregung`, `anregungZulaessig`, Befund `lh_nur_stellungnahme`): § 17 Abs 2 lit b nennt das nach der Referatseinteilung zuständige
   Regierungsmitglied. Ist das der Landeshauptmann selbst, darf er anregen. Die Antwort „Nein“ und „darf nur … Stellung nehmen“ sind dann falsch; das Modell führt beide als getrennte
   Organe ohne Hinweis. Vorschlag: „nur, wenn die Abteilung zu seinem Referat gehört“, auch im Docstring und Befund.
3. **Klasse 2, „während“ fehlt** (`lehrlingOhneVerfahren`): Jede Bewerbung bis `ende` ergibt `ja`, auch Jahre vor Beginn der Weiterverwendungszeit (Probe: Ende 31. 8. 2027, Bewerbung 1. 3. 2024).
   § 6 Abs 1b verlangt „während“ oder binnen sechs Monaten danach. Vorschlag: Beginn der Weiterverwendungszeit als Eingabe (`absolventOhneVerfahren` prüft die Untergrenze bereits).
4. **Klasse 2, Antwort gegen Satz** (`Fragen.frage_ktn_mitteilung_spaet`): Die Antwort sagt, „spätestens am 14. März 2027 wäre rechtzeitig gewesen“, derselbe Satz beweist für den 14. 3. `.offen`.
   Zudem ist im Modell auch Samstag, 13. 3., `ja`. Vorschlag: „am Sonntag, 14. März, ist es unsicher, bis Samstag, 13. März, rechtzeitig“.
5. **Klasse 2, notwendige Bedingung als Ja** (`bewerbungNurRechtskundig`): `ja` für jede rechtskundige Person beim Landesamtsdirektor. „beschränkt auf rechtskundige Personen“ ist nur notwendig
   (dazu § 14 Abs 4 lit a, Abs 6). Richtig: `nein` ohne Rechtskunde, sonst `offen`.
6. **Klasse 3, Unterbrechungen** (`siebenJahre`, Befund „Siebenjährige Verwendung“): Der Text verlangt „eine siebenjährige erfolgreiche Verwendungsdauer“, nicht ununterbrochen. Mit `beginn` = Beginn der
   letzten ununterbrochenen Zeit kommt ein falsches `nein` heraus. Die Annahme sollte eine Lesart mit Gegenlesart sein oder die Dauer Eingabe.
7. **Klasse 3, Ausnahme in der Antwort** (`frage_ktn_sekretariat`, auch `wechselOhneVerfahren`, `lehrlingOhneVerfahren`): „Nein“ gilt nicht, wenn die neue Stelle selbst unter § 4 Abs 6 fällt (etwa ein
   anderes Sekretariat oder ein Klub) oder nach § 4 Abs 3 bis 5 nicht ausgeschrieben wird (§ 6 Abs 1). Die Funktionen geben bei ausgenommener Zielstelle `offen`, auch wenn keine andere Voraussetzung erfüllt
   ist; der Docstring fragt aber, ob ein Verfahren nötig ist. Antwort ergänzen, `offen` als „Abs 1a/1b regelt das nicht“ benennen.
8. **Klasse 3, Umkehrschluss** (`facharztStelleOhneAusschreibung`): Kein Landesbediensteter und `dienstende = none` ergibt `nein`. § 23 Abs 5 Satz 2 begrenzt nur den Abstand zum Ende eines Dienstverhältnisses;
   für Personen ohne früheres Dienstverhältnis sagt er nichts Ausdrückliches. `offen` oder als Lesart nennen.
9. **Klasse 3, fehlende Voraussetzung** (`betrauungNachAblauf`): § 16 Abs 2c verlangt „nachweislich schriftlich“; „nachweislich“ ist weder Eingabe noch Annahme. Die Antwort zu `frage_ktn_keine_mitteilung` lässt es ebenfalls weg.
10. **Klasse 3, Weiterbestellung** (`ausschreibungsorte`, `ausschreibungLeitungRechtzeitig`): § 14 Abs 1 nimmt die Weiterbestellung nach § 16 Abs 2a von der Ausschreibung aus; beide Funktionen haben weder Eingabe noch Hinweis
    (`@key p14/abs1/satz1`).
11. **Klasse 3, nicht eingebunden:** `AustrianLawLean.lean` und `site/module.md` fehlen die neuen Module (`python3 tools/module_erzeugen.py --pruefen` scheitert), `stand/K-OG-10000149.json` hat keine Einträge für §§ 12 bis 23.
    `tools/stellen.py` kann deren Text offline nicht prüfen (63 Meldungen „kein Text im Zwischenspeicher“).
12. **Klasse 4, Kopf „Geltungsbeginn“:** „Jede Funktion rechnet erst ab dem Tag der gelesenen Fassung“ stimmt nicht; u. a. `verfahrenErfuellt`, `befristungJahre`, `stellungnahmeOrgane`, `anregungsOrgane`, `kabegAusnahmeGilt`,
    `gutachterMindestErfuellt`, `landtagInformieren` haben keinen Stichtag.
13. **Klasse 3, Rechtsprechung im Kopf:** „alle zur Fassung vor 2018“ ist falsch: VfGH G 3/2020 zu §§ 15 und 16 erging zur Fassung LGBl 50/2019 (das nennt auch `Objektivierung.lean`). AW 2009/12/0013 ist ein Beschluss über die
    aufschiebende Wirkung, das fehlt; „zu § 16 in der Fassung vor 2009“ ist nicht belegt. Zum Hearing gibt es VwGH 2009/12/0083 (Rechtssatz X05, dieselben Fragen), das `hearingChancengleichheit` stützt und nicht genannt ist.
    Das wörtliche Zitat aus dem Rechtssatz A02 stimmt.
14. **Klasse 4, Tags:** `@key p16/abs4` deckt auch Satz 2 (2. Abschnitt gilt nicht), der nirgends abgebildet ist; `neuesDienstverhaeltnis` gibt nur `Bool`, „privatrechtlich, befristet“ steht nur im Docstring.

Ohne Fund: Organlisten (§ 16 Abs 2b, § 17 Abs 2), Befristung und Mehrheit (§ 16 Abs 2, 2a), § 15 Abs 1a samt Übergang, § 20, § 23 Abs 3, 4, 6, Antworten zu Mitteilung allein, vier Wochen und Ablauf ohne Mitteilung (bis auf Fund 9).

Keine Rechtsauskunft.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | `lehrlingOhneVerfahren` rechnet die Hemmung nicht für vor 2024 abgelaufene Fristen; über den Stichtag laufende Fälle `offen`; Kopf berichtigt. |
| 2 | `anregungZulaessig` hat die Eingabe `lhReferent`; Frage und Befund nennen die Ausnahme. |
| 3 | Beginn der Weiterverwendungszeit ist Eingabe; davor `nein`. |
| 4 | Antwort berichtigt; zurückgerechnet wird jetzt mit dem Werktag nach § 33 AVG, das Wochenende ist `offen`. |
| 5 | `bewerbungNurRechtskundig` sagt nur `nein` oder `offen`. |
| 6 | Eingabe `fruehereZeiten`: dann ist ein noch nicht erreichter Jahrestag `offen`. |
| 7 | Antwort zum Sekretariat und Docstring ergänzt. |
| 8 | Ohne früheres Dienstverhältnis `offen`. |
| 9 | Docstring und Antwort nennen den Nachweis: eine nicht nachweisliche Mitteilung zählt als keine. |
| 10 | `ausschreibungsorte` hat die Eingabe `weiterbestellung`; `ausschreibungLeitungRechtzeitig` nennt die Abgrenzung. |
| 11 | Mit der Integration erledigt (Module, Modultabelle, Stand). |
| 12 | Abschnitt „Geltungsbeginn“ neu gefasst. |
| 13 | Rechtsprechung im Kopf berichtigt, Rechtssatz zum Hearing ergänzt. |
| 14 | `@key` nur noch für Satz 1, Satz 2 als nicht modelliert geführt. |
