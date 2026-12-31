# Review: Saatgutgesetz 1997 und Düngemittelgesetz 2021 (saatgut-duenger-rest)

## Schritt 1: eigene Antworten
- a) Bis 31. 12. 2036 (Grenztage 31. 12. 2036 / 1. 1. 2037), vorbehaltlich Verlängerung oder vorzeitigem Ende.
- b) 31. 12. 2034, ein Sonntag; Verschiebung bei Rückwärtsfrist offen (Grenztage 29. 12., 31. 12. 2034, 2. 1. 2035).
- c) Anerkennung/Zulassung und Inverkehrbringen von Saatgut längstens bis 30. 6. 2043 (30. 6. / 1. 7. 2043).
- d) Drei Monate ab Veröffentlichung, Monatsende-Klemmung (30. 11. → Februar), Wochenende nach § 33 Abs 2 AVG; vor Veröffentlichung nicht in der Frist.
- e) Z 1: 14 530 / 21 800 €; Z 2: 3 630 / 7 270 €; Vorrang von Gerichtsdelikt und strengerer Strafe.
- f) Höchstens zehn Jahre; bei zwölf festgesetzten erlischt sie spätestens nach zehn.
- g) Vor Aufnahme; selber Tag offen.
- h) Bis 1. 1. 2025 (1./2. 1. 2025), Kennzeichnung und Zusammensetzung wie zugelassen. EG-Düngemittel: 15./16. 7. 2022; Beginn 30. 9./1. 10. 2021.
- i) Z 1: 15 000 €; Z 2: 4 000 €.

## Befunde
1. **Klasse 1**, `DuengMG/Zulassung.lean`, `altzulassungInVerkehr`. § 22 Abs 2: „dürfen mit der der Zulassung entsprechenden Kennzeichnung und Zusammensetzung bis 1. Jänner 2025 in Verkehr gebracht werden“. Das Modell prüft nur die Kennzeichnung. Fall: geänderte Zusammensetzung, richtige Kennzeichnung, 2024 → `.ja`.
2. **Klasse 1**, `DuengMG/Zulassung.lean`, `zulassungsEnde`. § 9 Abs 5: „Die Zulassung erlischt mit dem Ablauf der festgesetzten Frist, spätestens jedoch nach zehn Jahren.“ Satz 3 fehlt: bei 12 Jahren `none` statt Ende nach zehn. `none` steht zugleich für „vor 1. 10. 2021“, die beiden Fälle sind nicht unterscheidbar (auch in `frage_duenger_befristung`).
3. **Klasse 1**, `SaatG/Strafen.lean`, `wiederholung_nie_niedriger`. Docstring: „Der Wiederholungsfall hebt den Höchstbetrag nie an, er senkt ihn nie.“ Das Erste ist falsch (14 530 → 21 800 €); der Satz zeigt `false ≤ true`. Richtig: „senkt ihn nie“.
4. **Klasse 1**, `SaatG/Strafen.lean`, `subsidiaritaet`. § 71 Abs 1: „Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet oder nach anderen Bestimmungen mit strengerer Strafe bedroht ist“. Einzige Eingabe ist `andereStrengere`; die erste Alternative fehlt. Fall: gerichtlich strafbare Tat ohne strengere Verwaltungsnorm → `.nein` eingegeben → `.ja` (§ 71 gilt).
5. **Klasse 1**, `SaatG/Sortenzulassung.lean`, `einwendungAusgang`/`ausgang`. § 55 Abs 1: „innerhalb von drei Monaten nach Veröffentlichung der Sortenbezeichnung“. Kein Vergleich mit dem Beginn: `einwendungAusgang ⟨2027,8,14⟩ ⟨2027,1,1⟩ = .rechtzeitig`. Mindestens `offen`.
6. **Klasse 2**, `antragAusgang`, `antragsfrist_zwei_jahre`, `frage_saatgut_verlaengerung`. § 60 Abs 3: „spätestens zwei Jahre vor Ablauf“. Nur die Lesart „nach früher“ ist offen; die Verschiebung nach § 33 Abs 2 AVG auf den nächsten Werktag (2. 1. 2035) gibt sicher `.verspaetet`, obwohl der Kopf die Geltung des AVG „nicht entschieden“ nennt. Die Gegenlesart ist nicht genannt. Zudem meint „nach vorne“ im Docstring von `antragAusgang` „früher“, im Satz-Docstring „später“.
7. **Klasse 2**, `antragAusgang`, `einwendungAusgang`. Beide werten nur den Tag des Eingangs. Ob der Postlauf nach § 33 Abs 3 AVG nicht zählt, ist weder offen gehalten noch als Annahme genannt: eine rechtzeitig aufgegebene, später einlangende Eingabe gilt als `.verspaetet`.
8. **Klasse 2**, `einwendungAusgang`/`covidBeruehrt`. Veröffentlicht 21. 12. 2019: Ende 21. 3. 2020 (Samstag), nach der eigenen Offen-Lesart bis 23. 3., also in der behaupteten Hemmung. `covidBeruehrt` prüft nur das unverschobene Ende: Eingang 24. 3. → `.verspaetet`.
9. **Klasse 2**, `verlaengerungZulaessig`, `endeNachVerlaengerung`, Modultabelle. § 60 Abs 1 Z 1, 2, Abs 2 und Abs 4 („Die Sortenzulassung gilt bis zur rechtskräftigen Erledigung des Antrages weiter.“) sind nicht modelliert und nirgends als ausgelassen genannt; „zulässig“ prüft nur `um ≤ 10`. Abs 4 ändert das Ablaufdatum und damit § 59 Abs 3.
10. **Klasse 2**, `frage_saatgut_dauer`. § 59 Abs 1: „sofern sie nicht verlängert oder vorzeitig beendet wird“. Antwort „Ja, ohne Verlängerung“ lässt Aufhebung und Verzicht weg.
11. **Klasse 2**, `SaatG/Strafen.lean`, `Tatbestand.z2f`. Gesetz: „Saatgut, das nicht den in den Methoden festgesetzten Anforderungen an die Beschaffenheit entspricht“. Docstring: „Saatgut mit nicht festgesetzter Beschaffenheit“, ein anderer Tatbestand.
12. **Klasse 2**, `DuengMG/Zulassung.lean`, Modulkopf. „jeder Stichtag vor dem 1. Oktober 2021 gibt `offen`“: `zulassungsEnde` gibt `none`; `zulassungPflicht` und `StrafZiffer.hoechstbetrag` haben keinen Stichtag.
13. **Klasse 2**, `meldungVorAufnahme`, `meldungStrafbar`. `meldung = none` („noch nicht erstattet“) gibt `.nein`/strafbar auch bei einer erst künftigen Aufnahme; der Prüfungstag fehlt und die Annahme „Tätigkeit wurde aufgenommen“ ist nicht genannt.
14. **Klasse 3**, `einwendung_covid_2020`. Docstring „endet am 15. April 2020“ widerspricht der Verschiebung durch die Hemmung; umgekehrt bleibt auch ein Eingang Jahre später `.offen`.
15. **Klasse 3**, `antragAusgang`. Ablauf 2003: Fristende 31. 12. 2001 liegt vor der Fassung (20. 7. 2002), trotzdem `.verspaetet` nach ihr (Eingang 1. 8. 2002).
16. **Klasse 3**, `frage_duenger_meldung`. Zwei Fragen in einer: „Offen“ passt nur zur zweiten; die erste (vorher melden) ist „Ja“.
17. **Klasse 3**, `letzteAbgabe`. Dass bei Ablauf am 31. 12. das Erlöschensjahr dieses Jahr ist (nicht das folgende), ist nicht als Lesart genannt.
18. **Klasse 3**, Wortlaut: „zu allen Punkten davor“ (`letzteAbgabe`) ist eine RIS-Gliederungsmarke, kein Gesetzeszitat; in `einwendung_drei_monate_ausgang` muss „Am 31. August 2027“ heißen „Bei Veröffentlichung am 31. August 2027“. Den Modulköpfen fehlen `## Nicht modelliert` (SaatG/Sortenzulassung), `## Befunde` und `## Rechtsprechung`.

## Gegengeprüft
- § 59 Abs 1: `endeOhneVerlaengerung` 2026 → 31. 12. 2036, richtig.
- § 59 Abs 3: Umfang Z 1 bis 3, Aufhebung von Amts wegen `none`, 30. 6. des dritten Jahres, richtig.
- § 55: 14. 8. → 14. 11. 2027, 31. 8. → 30. 11. 2027, richtig.
- § 71: vier Beträge und Zuordnung aller Buchstaben zu Z 1/Z 2 richtig.
- § 9 Abs 2: fehlende Voraussetzung `offen` statt „nein“, richtig. § 9 Abs 5: 10 zulässig, 11 nicht.
- § 16: selber Tag `offen`, davor `ja`, danach `nein`. § 19: 15 000 / 4 000 €.
- § 22 Abs 2 und 3: Stichtage 1. 1. 2025 und 15. 7. 2022 eingeschlossen; fehlende Tatsachen `offen`.
- Übrige Zitate in „…“ (§§ 9, 16, 19, 22, 55, 59, 60, 71) stimmen mit dem Text; Auslassungen sind markiert.
- Nicht geprüft: COVID-19-VwBG (Text nicht vorhanden), ältere Fassungen, Dokumentnummern; kein Build.
