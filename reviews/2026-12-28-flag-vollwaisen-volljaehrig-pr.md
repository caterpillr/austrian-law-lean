# Review flag-vollwaisen-volljaehrig (§ 6 Abs 2, 3, 5 FLAG), unabhängige Durchsicht

Geprüft: Diff, `.ris-cache` (NOR40269645, NOR40280887, NOR40269644, NOR40280955, Gesamtfassung für §§ 10–14, 25, 26, 53), wiederverwendete Module (Verlaengerung, Ueberbrueckung, Kalender, Waisen, Ausschluss). Nichts gebaut, nichts aus dem RIS geholt. `reviews/` nicht gelesen.

**Ergebnis:** Kein Fehler in Richtung, Altersgrenze oder Grenztag (24./25. Geburtstag, Geburt am Ersten über `Vollendung`, 29. Februar, vier Monate nach der Schule). Keine leeren Sätze gefunden. Zwei Funde Klasse 2, ein Fund Klasse 3, zwei Klasse 4.

## Funde

**1. Klasse 2: sicheres `nein` bei ständigem Aufenthalt im EWR (§ 53 Abs 1 fehlt).**
`FLAG/WaisenVolljaehrig.lean`, `Person.staendigImAusland`, `abs1`, `anspruch`; Lesart „§ 5 Abs 3 … gilt neben dem Wohnsitz“.
§ 53 Abs 1 Satz 2: „Hiebei ist der ständige Aufenthalt eines Kindes in einem Staat des Europäischen Wirtschaftsraums nach Maßgabe der gemeinschaftsrechtlichen Bestimmungen dem ständigen Aufenthalt eines Kindes in Österreich gleichzuhalten.“
Fall: Waise mit Wohnsitz im Inland (`wohnsitzOderAufenthaltInland := true`), hält sich ständig in Deutschland auf, `staendigImAusland := true`: Das Modell gibt `nein`, das Gesetz schließt über § 5 Abs 3 nicht aus.
Vorschlag: Feld dreiteilen (nein / EWR oder Schweiz / Drittstaat): Drittstaat `nein`, EWR/Schweiz `offen` (wie `auslandErgebnis`); ein Beispiel dazu. Mindestens Feld und Lesart als „außerhalb EWR und Schweiz“ fassen. Prüfblatt-Zeile „§ 53“ nachziehen (nennt nur die Staatsangehörigkeit).

**2. Klasse 2: Frage 6 sagt „noch nicht“, das Modell rechnet „keine“.**
`Fragen/FamilienbeihilfeWaisen.lean`, letzte Frage („wollen noch nicht weiterlernen“, `.nachSchule … .keine`).
§ 6 Abs 2 lit b: „bis zum Beginn einer weiteren Berufsausbildung, wenn die weitere Berufsausbildung zum frühestmöglichen Zeitpunkt nach Abschluss der Schulausbildung begonnen wird“. Wer „noch nicht“ weiterlernt, aber zum frühestmöglichen Zeitpunkt beginnt (etwa erst im März möglich), hat im November rückblickend Anspruch (`.begonnen ⟨2027,3,1⟩ .ja` gibt `ja`, so im eigenen Beispiel des Moduls).
Vorschlag: Frage „… und wollen nicht weiterlernen“; in der Antwort ein Satz: „Beginnen Sie doch zum frühestmöglichen Zeitpunkt, kann der Anspruch bis dahin bestehen.“

**3. Klasse 3: Schlüsselsatz entfaltet nur die Definition.**
`litD_haushalt_statt_unterhalt` (Beweis `simp [litD]`) steht in der Modultabelle und als „Rechtsprechungssatz“. Nach AGENTS.md („Sätze, die nur eine Definition entfalten“) als ausgewiesen kennzeichnen und in der Tabelle durch `strafvollzug_vollwaise_nie_ja`/`ab25_nur_litD` genügen lassen.

**4. Klasse 4: neue Zeile in `site/betraege.md` sprachlich kaputt.**
„wird ab dem Jahr nach dem 19. Geburtstag überschritten, wird um den Mehrbetrag gekürzt“ hat kein Subjekt. Vorschlag: „Wird sie ab dem Kalenderjahr nach dem 19. Geburtstag überschritten, wird die Familienbeihilfe um den Mehrbetrag gekürzt“.
Inhalt stimmt mit § 5 Abs 1 und § 6 Abs 3 (17 212 €, Jahr nach dem 19. Lebensjahr, Waisenpension außer Ansatz).

**5. Klasse 4: Modell-Link der Zeile.** Er zeigt nur auf `WaisenVolljaehrig`; die Grenze für Kinder (§ 5 Abs 1) liegt in `FLAG/Ausschluss.lean` / `FLAG/Familienbeihilfe.lean`. Zweiten Link ergänzen.

## Prüfblatt, drei „ohne Wirkung“-Einträge nachgeprüft
* § 6 Abs 2 lit e aufgehoben: stimmt (Anmerkung im Text).
* §§ 25, 26 (Meldung, Rückzahlung) und §§ 12–14 (Mitteilung, Auszahlung): stimmt, kein Anspruchsgrund. § 10 Abs 3 (fünf Jahre rückwirkend) wirkt für Monate ab 2026 derzeit nicht.
* § 53 „in der Eingabe zur Staatsangehörigkeit“: **stimmt nicht ganz**, siehe Fund 1.

## Nicht nachprüfbar
Die Wortlaute AB 292 BlgNR (Kopf, ‚…‘) und VwGH Ro 2019/16/0015 J08, 2009/16/0087, Ra 2014/16/0010 liegen nicht in `.ris-cache`; Ro 2020/16/0048, Ra 2024/16/0063, Ra 2025/16/0041 passen zum gespeicherten Text (`w25-jud-6Abs5.txt`).
`PR.md` ist stellenweise veraltet („Overview-page rows … not applied“, die Zeile ist im Diff).

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 § 53 Abs 1 | `Person.aufenthalt` statt Ja/Nein: EWR wie Inland, Schweiz `offen`, Drittstaat `nein`, mit Beispielen |
| 2 Frage zur Zeit nach der Schule | Wortlaut geändert, späterer Beginn genannt |
| 3 Schlüsselsatz | als ausgewiesen gekennzeichnet und aus der Modultabelle genommen |
| 4, 5 Zeile in `site/betraege.md` | Subjekt ergänzt, zweiter Modell-Link |
