# Zweite Prüfung: Auslandsunterhaltsgesetz 2014 (29. 12. 2026)

Geprüft: `AUG/Verfahren.lean`, `Fragen/AuslandBeglaubigung.lean`, Befund in `site/befunde.md`, `stand/AUG-20008846.json` gegen den Gesetzestext (§§ 1 bis 22, § 9 in beiden Fassungen). Nur gelesen, nicht gebaut.

## Funde

1. **Klasse 1**, `AUG/Verfahren.lean:177-191` (`verbesserung`), Befund 2: § 8 Abs 1 Satz 3 „§ 17 Satz 3 und 4 AußStrG, BGBl. I Nr. 111/2003, sind sinngemäß anzuwenden.“ § 17 Satz 3 (im Repo zitiert, `AussStrG/Verfahrensfuehrung.lean`): „Die Aufforderung zur Äußerung sowie die Ladung haben einen Hinweis auf diese Rechtsfolge zu enthalten und sind wie eine Klage zuzustellen.“ `verbesserung true true` gibt `zurueckgenommen` ohne Hinweis und ohne Zustellung; Satz 3 steht weder im Kopf noch unter „Nicht modelliert“. Auch die Angemessenheit der Frist wird als erfüllt behandelt. Kleinste Korrektur: Eingaben `hinweisErteilt`, `wieKlageZugestellt`, `angemesseneFrist : Wertung` (Muster `einwendungsverzicht`, RS0130917); ohne Hinweis oder Zustellung keine Zurücknahme; Satz 3 zitieren. Satz 4 (kein Rechtsmittel) nennen.
2. **Klasse 1**, `site/befunde.md`, „Unterhalt aus dem Ausland“: „die Verfahrenshilfe ohne Einkommensprüfung gilt nur für Kinder unter 21 im Eltern-Kind-Verhältnis“. Falsch: § 10 Abs 1 bewilligt in Gegenseitigkeitsverfahren jedem im Ausland aufhältigen Antragsteller nach § 6 Abs 1 Verfahrenshilfe „ohne Rücksicht auf die Voraussetzungen des § 63 Abs. 1 ZPO“, ohne Altersgrenze (außer es ist schon früher ein Anwalt im Inland bestellt oder beauftragt); auch Abs 4 verzichtet auf die Einkommensprüfung. Korrektur: „Nach § 10 Abs 2 gibt es sie für Unter-21-Jährige in Eltern-Kind-Sachen; daneben gewähren Abs 1 und 4 sie in anderen Fällen ohne Altersgrenze.“
3. **Klasse 2**, `Verfahren.lean:199-216` (`einbehaltZulaessig`), Befund 3: § 9 Abs 2 Satz 6 „dürfen höchstens 25 v. H. … einbehalten werden“ ist nur eine Obergrenze. `true` („zulässig“) kommt auch, wenn sonst nichts zum Einbehalt berechtigt, etwa nach Satz 5 bei bewilligter Verfahrenshilfe (Kosten trägt der Antragsteller dann nicht vorläufig selbst). Korrektur: Name `einbehaltInnerhalbGrenze`; Doc, Befund und Beispiele sagen „von dieser Grenze her nicht ausgeschlossen“ statt „zulässig“.
4. **Klasse 2**, `Verfahren.lean:237` (`offenbarMutwilligOderAussichtslos : Bool`): § 10 Abs 2 „nicht offenbar mutwillig oder aussichtslos“ ist eine Wertung. AGENTS.md verlangt den Typ `Wertung`, nie `Bool`; so gibt es keinen offenen Ausgang. Korrektur: Feld `Wertung`, Ergebnis `Wertung` (im Anerkennungs- und Vollstreckungsverfahren unbeachtlich).
5. **Klasse 2**, `Verfahren.lean:275-279` (`aufschubErgebnis`): Der 91. Tag ist sicher `nein`, auch wenn der 90. auf Samstag, Sonntag oder Feiertag fällt. Am Ende hängt eine Handlung (Benachrichtigung); ob sich die Höchstfrist verschiebt, sagt der Kopf nicht. Korrektur: als Lesart benennen (keine Verschiebung, Gegenlesart) oder dort `offen`.
6. **Klasse 3**, Kopf „Nicht modelliert“/Fristen: Keine Zeile zum Frühjahr 2020 (1. COVID-19-JuBG, Verbesserungsfrist § 8 Abs 1). Eine Zeile: „ungenützt verstrichen“ ist Eingabe samt Unterbrechung.
7. **Klasse 3**, `Verfahren.lean:37-41`: „die Abfragen zu den einzelnen Bestimmungen stehen im Prüfblatt“: Das Prüfblatt ist nicht im Repo. Die genannte Titelabfrage bei Justiz steht auch dort nicht (dort Norm- und Suchwortabfragen). Satz auf das Belegte ändern.
8. **Klasse 3**, `Verfahren.lean:148-165`: „zwei Ausländer“, `zwei_auslaender_…`: § 4 Abs 1 Z 1 stellt auf Aufenthalt und Gerichtsbarkeit ab, nicht auf Staatsangehörigkeit. Ebenso Befund 1 „ob der Staat des Antragsgegners … Gegenseitigkeitsstaat“: im zweiten Fall ist es der Aufenthaltsstaat des Antragstellers.
9. **Klasse 3**, Modultabelle (`Verfahren.lean`, `site/module.md`): `uebereinkommen_immer_weg`, `grenze_10_01_euro`, `grenze_21_jahre`, `aufschub_91_nein` entfalten nur Definitionen; AGENTS.md will solche nicht als Schlüsselsätze ohne Ausweis. Im Doc-Kommentar ausweisen.
10. **Klasse 3**, `Fragen/AuslandBeglaubigung.lean`: Keine Frage sagt, dass das Ersuchen ab 1. 8. 2014 eingelangt sein muss (§ 19 Abs 5). In Frage 1 ist die Annahme „nicht um Anerkennung oder Vollstreckung“ überflüssig (dort erst recht Ja). Der Dateiname nennt „Beglaubigung“, die nicht im Paket ist.
11. **Klasse 3**, „Nicht modelliert“: § 17 Z 2 (vier Monate) ist eine berechenbare Frist; so als bewusst offen begründen oder modellieren.

## Fragen (eigene Antwort vor dem Modell)
- F1: Ja (§ 10 Abs 2, 20 Jahre, Zentrale Behörde eines EU-Staats, nicht mutwillig). Modell Ja.
- F2: Nein (300 über 250, § 9 Abs 2 Satz 6). Modell Nein.

## Was geprüft wurde

| Punkt | Ergebnis |
| --- | --- |
| Übergang, Inkrafttreten | § 19 Abs 1 bis 6 gelesen; Abs 5 nur in `verfahrensweg` (Fund 10); § 9 alt/neu: Abs 2 gleich |
| Fristenende | § 15 Abs 2 (Fund 5); § 8 Abs 1 Frist als Eingabe (Funde 1, 6) |
| Reichweite der Erlaubnisse | § 9 Abs 2 (Fund 3); § 10 Abs 1 bis 4 (Fund 2); § 4 `beide` richtig |
| Nur-Definition-Sätze | Fund 9 |
| Zitate | §§ 4, 8, 9, 10, 15 im Kopf gegen den Text: wörtlich |
| Grenzwerte | 25 % (250/251 Cent), 20/21 Jahre, 90/91 Tage, Stichtag 1. 8. 2014: richtig |
| Rechtsprechung | Kein Rechtsprechungssatz (keine Treffer behauptet); nicht nachgeprüft (RIS-Fenster zu) |

## Erledigung
1: behoben: `verbesserung` verlangt Hinweis, Zustellung wie eine Klage und eine angemessene Frist, sonst `offen`; § 17 Satz 3 zitiert. 2: Befundtext berichtigt. 3: umbenannt in `einbehaltInnerhalbGrenze`. 4: `Wertung`. 5: Tage 91 bis 94 `offen`. 6, 7, 8, 9, 10, 11: im Text ergänzt bzw. berichtigt. Der Dateiname `AuslandBeglaubigung` bleibt (Name der Fragengruppe).

## Schlusskontrolle
**Klasse 1**, `aufschubErgebnis`: Die längste Folge freier Tage nach § 33 Abs 2 AVG hat fünf Tage, nicht vier (24. bis 28. Dezember 2025, Mittwoch bis Sonntag). Der 95. Tag war deshalb zu Unrecht sicher `nein`. Behoben: Tage 91 bis 95 `offen`, ab dem 96. Tag `nein` (`ueber_95_immer_nein`).
