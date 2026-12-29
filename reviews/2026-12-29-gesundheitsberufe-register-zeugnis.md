# Review: GBRG-Registrierung und MMHm-Zeugnisverordnung (29. 12. 2026)

Gelesen, nicht gebaut; ohne RIS-Abfrage, Vergleich mit den Gesamttexten 20009644 und 20005139. `R` = `GBRG/Registrierung.lean`, `Z` = `MMHmZV/Zeugnis.lean`, `F` = `Fragen/GesundheitsberuferegisterZeugnis.lean` (alle unter `AustrianLawLean/`).

## Befunde

1. **Klasse 1, R:174-185, F:18.** `ruhtW` gibt während der ganzen Gültigkeit `offen` (etwa `ruhtW ⟨2020,1,2⟩ none ⟨2021,1,2⟩`). § 18 Abs 1: „Die Registrierung ist fünf Jahre gültig“; Abs 2 lässt erst ruhen, wenn „keine Verlängerung der Registrierung innerhalb der Toleranzfrist“ erfolgt. Vor deren Ende steht `nein` fest; dass eine Verlängerung „noch kommen kann“ (R:68), ändert daran nichts. Ändern: bis zum Ende `nein` (bei Wochenendende zwischen den Enden `offen`).
2. **Klasse 1, R:140-185.** Es wird nur die erste Periode gerechnet; jedes `verlaengertAm ≤ heute` gibt für immer `nein`. § 18 Abs 1: „binnen jeweils fünf Jahren … zu verlängern“. `ruhtW ⟨2018,7,2⟩ (some ⟨2023,7,3⟩) ⟨2029,1,1⟩ = nein`, obwohl ohne zweite Verlängerung Ruhen eingetreten ist. Auch eine „Verlängerung“ weit vor dem Fenster (`some ⟨2019,1,1⟩`) beendet das Ruhen. Der neue Stichtag nach Wiederaufleben (Abs 2 Satz 3) fehlt ganz. Ändern: Periode als Eingabe (maßgeblicher Stichtag), Verlängerung vor `verlaengerungAb` nicht zählen, sonst `offen`.
3. **Klasse 1, R:66-67, 177-185.** § 18 Abs 1: die Verlängerung „kann … bis zum Ablauf des dritten darauffolgenden Monats ohne Auswirkung auf den Stichtag und die Berufsberechtigung beantragt werden“. Der Kopf sagt, das Gesetz lasse offen, ob Antrag oder Eintragung zählt, und nimmt den Tag der Wirksamkeit. Antrag am 29. 4. 2025, Eintragung am 20. 5.: `ruhtW … ⟨2025,5,10⟩ = ja`. Ändern: Antragstag als Eingabe (oder bei rechtzeitigem Antrag `nein`/`offen`).
4. **Klasse 1, Z:165-187, F:30.** Der 29. 3. 2027 ist Ostermontag. `ausfolgungEingehalten ⟨2027,3,1⟩ ⟨2027,3,30⟩ = false`, obwohl die Verordnung zur Verschiebung schweigt (§ 2 Abs 4 nur „spätestens vier Wochen nach“; § 903 ABGB läge nahe). Der Kopf nennt das Lesart, ein Satz zum Unterschied fehlt. Ändern: `Wertung` mit beiden Enden (30. 3. `offen`, 31. 3. `nein`), Frage anpassen.
5. **Klasse 1, R:219-223, 267.** § 15 Abs 3/4: „nicht älter als drei Monate“. Rückwärts gerechnet gilt ein Nachweis vom 28. 2. 2027 am 31. 5. 2027 als `ja`; vom Ausstellungstag gezählt (`plusMonate 3` = 28. 5.) ist er am 29., 30. und 31. 5. älter. Ändern: diese Tage `offen` (beide Zählrichtungen), Beispiel R:267 anpassen.
6. **Klasse 2, R:187-191.** `einstellungFiktionAb` („kraft Gesetzes“): § 22 Abs 1a verlangt Z 1 **und** Z 2 (Aufforderung ohne Mitteilung) und dann: „hat die Registrierungsbehörde die Berufseinstellung mit Bescheid festzustellen“. Keine Fiktion, kein Eintritt allein durch Zeitablauf. Umbenennen („frühester Tag, an dem Z 1 erfüllt ist“) oder Z 2 als Eingabe.
7. **Klasse 2, R:110-111.** „§ 9 Abs 5: spätestens zwei Jahre nach der Übermittlung“ ist falsch: die Löschfrist steht in **§ 12 Abs 5**; § 9 Abs 5 betrifft Forschung und Statistik.
8. **Klasse 2, Z:21-22, 99-100.** „§ 1 Abs 1 … sieben Ausbildungen“: § 1 Abs 1 nennt **sechs** (Z 1 bis 6). Die verkürzte Ausbildung steht nur in § 3.
9. **Klasse 2, Z:31-33, 85, 150-154.** „vor diesem Tag“ meint im Text den 23. 9. 2015, der Code prüft `basisAb` = 1. 9. 2015 (am 10. 9. 2015: `bestaetigungUndZeugnis`). Für `verkuerzt` vor dem 23. 9. 2015 sagt der Kopf „keine Gewähr“, die Funktion antwortet trotzdem bestimmt. Ändern: Satz berichtigen, für `verkuerzt` `offenVorFassung` geben (Docstring erweitern).
10. **Klasse 2, R:63-65, 88-89.** „Das Modell schiebt keine Frist still … zeigt zwischen den beiden Enden `offen`“ gilt nicht für §§ 15 Abs 10 und 17: `meldungRechtzeitigW ⟨2027,1,14⟩ ⟨2027,2,15⟩ = ja` (beide Regeln verschieben, keine Lesart ohne Verschiebung). Befund einschränken.
11. **Klasse 2, R:60-62, 153-161.** Die COVID-Schranke ist für echte Registrierungen unerreichbar: Eintragung frühestens ab 1. 7. 2018 (§ 29 Abs 3), Fenster also frühestens 2023. `covidBerueht` ist wortlautlogisch richtig, greift aber nur bei unmöglichen Stichtagen. Streichen oder so sagen.
12. **Klasse 2, R:246-247.** „Vor dem Stichtag 1. 7. 2018 gibt das Modell kein Ergebnis“: geprüft wird `heute`, nicht der Stichtag. `ruhtW ⟨2010,1,2⟩ none ⟨2019,1,1⟩ = ja`, ein unmöglicher Stichtag wird nicht abgefangen. Ändern: `stichtag < fassung18Ab` → `offen`.
13. **Klasse 2, R:71-72, 201-205.** § 15 Abs 10 Satz 3 („längstens binnen eines Monats nachreichen“) nennt keinen Beginn. Das Modell zählt ab Abschluss, ohne das als Lesart zu nennen (R:71 spricht von „Vorlage bzw. … Änderung“). Lesart nennen; R:201 auch „österreichisch“.
14. **Klasse 2, F:20-22.** Die Frage sagt „1 Monat zu spät eingereicht“; das Beispiel (14. 1. → 14. 2.) liegt genau innerhalb eines Monats. Frage neu fassen („einen Monat nach dem Abschluss“).
15. **Klasse 2, Z:61.** „Die vier Wochen sind eine Ordnungsvorschrift“ ist eine rechtliche Einordnung ohne Beleg; der Text schweigt nur zur Folge. So schreiben.
16. **Klasse 3, Z:69 und 157.** `p3/abs2` ist zugleich `@key` und `@nicht-modelliert`. Z:42 spricht für alle Fälle von „kommissioneller Prüfung“; § 3 kennt keine. Z:92 „§§ 1 bis 9“, §§ 8 und 9 sind nicht modelliert.
17. **Klasse 3, R:93-121, 271.** In „Nicht modelliert“ fehlen § 26 (Bestandsregistrierung), § 15 Abs 10 Sätze 1 und 2 (Berufsaufnahme ab vollständigem Antrag) und die Sechsmonatsregel in Abs 3 Satz 1. Der Docstring R:271 ist unverständlich.

## Schritt 1 (eigene Antworten)

- Fristen: § 15 Abs 3/4 Nachweise höchstens 3 Monate alt; Abs 9 Erledigung 3 Monate ab vollständiger Vorlage; Abs 10 Nachreichen 1 Monat; § 17 Abs 1 Meldung 1 Monat; § 18 gültig 5 Jahre, Fenster 3 Monate davor bis Ende des dritten Folgemonats, sonst Ruhen; § 22 Abs 1a 3 Jahre plus Aufforderung; § 24 Ruhen solange keine Verlängerung im Fenster. ZeugnisV §§ 2 bis 7a: Ausstellung nach Erfolg, ohne Erfolg Bestätigung auf Verlangen; Ausfolgung in 4 Wochen.
- Eintragung 2. 1. 2020: Toleranzende 30. 4. 2025. Nachweis 15. 12. 2026, Antrag 15. 3. 2027: rechtzeitig. Antrag 1. 3. 2027: 1. 6. ja, 2. 6. nein. Änderung 14. 1. 2027: 14. 2. ist Sonntag; 14./15. 2. ja, 16. 2. nein (mit Verschiebung). Abschluss 1. 3. 2027: 29. 3. (Ostermontag) ja, 30. 3. je nach Verschiebung.
- Ohne Befund: `toleranzEnde` bei Monatsenden 29 bis 31 (`plusMonate`, `monatsende`), die übrigen Grenztage, gleiche Behandlung der sieben Fälle in `ausstellung`, die Angaben zu § 29 Abs 3, 8, 10.

## Offen

- Aus den Texten nicht prüfbar: Dokumentnummern, „Fassung vom 1. 12. 2006“ und 23. 9. 2015 (Z), Inhalt des COVID-19-VwBG, Kundmachungstag BGBl. I Nr. 49/2021.
- Ob § 33 Abs 2 AVG/Art 5 EuFrÜb auf die Meldepflicht und das Nachreichen passen und wie ein Höchstalter von Nachweisen am Monatsende zählt, sagt der Gesetzestext nicht. Rechtsprechung war nicht Teil der Prüfung.

## Erledigung

| Nr | Klasse | Was geschehen ist |
| --- | --- | --- |
| 1 | 1 | `ruhtW`: während der Gültigkeit und bis zum rechnerischen Ende der Toleranzfrist `nein`; zwischen den Enden `offen`; danach `ja`. Beispiele 2024 und 30. 4. 2025. |
| 2 | 1 | Teilweise: das Modell rechnet eine Periode, deren Stichtag der Aufrufer nennt; eine Verlängerung vor dem Fenster dieser Periode zählt nicht (`offen`). Spätere Perioden nach dem Wiederaufleben sind nicht modelliert und stehen im Kopf unter „Lesarten“. |
| 3 | 1 | Eingabe ist der Tag der Antragstellung (§ 18 Abs 1 „beantragt werden“); die Zurückwirkung der Entscheidung ist als offen im Kopf benannt. |
| 4 | 1 | `ausfolgungW`: Frist 28 Tage, Ende am Feiertag oder Wochenende zwischen dem rechnerischen und dem verschobenen Tag `offen` (29. 3. 2027 ja, 30. 3. offen, 31. 3. nein). Die Frage wurde nicht geändert: sie nennt keine Verschiebung. |
| 5 | 1 | `nachweisAktuellW`: zwei Zählrichtungen (rückwärts vom Antrag, vorwärts von der Ausstellung); widersprechen sie einander, `offen`. Beispiel Antrag 31. 5., Ausstellung 28. 2. 2027: `offen`. |
| 6 | 2 | Umbenannt in `zeitablaufAb`; Z 2 und der Bescheid nach § 22 Abs 1a sind nicht modelliert und im Kopf genannt. |
| 7 | 2 | Löschfrist steht in § 12 Abs 5 (zwei Jahre); § 9 Abs 5 betrifft Forschung. Korrigiert. |
| 8 | 2 | § 1 Abs 1 nennt sechs Ausbildungen; die verkürzte Ausbildung steht in § 3. Kopf und Typ korrigiert. |
| 9 | 2 | `verkuerzungAb` 23. 9. 2015 eingeführt; verkürzte Ausbildung davor `offenVorFassung`. Kopf korrigiert. |
| 10 | 2 | Befund auf die Entscheidungsfrist (§ 15 Abs 9) eingeschränkt; für § 15 Abs 10 und § 17 gilt die Verschiebung nach beiden Regeln. |
| 11 | 2 | COVID-Schranke: Kopf sagt, dass sie für Eintragungen ab 2018 nicht greift; sie bleibt als Schranke für frühere Stichtage. |
| 12 | 2 | Vor-2018-Gate prüft jetzt den Stichtag, nicht `heute`; `ruhtW ⟨2010,1,2⟩ … ⟨2017,1,1⟩ = offen` als Beispiel. |
| 13 | 2 | Lesart für das Nachreichen (Beginn: Abschluss) im Kopf benannt; „österreichisch“ im Docstring. |
| 14 | 2 | Frage neu gefasst (Nachreichen, unmittelbarer Berufseinstieg), Beispiel mit `offen` für den anderen Weg. |
| 15 | 2 | Satz „Ordnungsvorschrift“ gestrichen; die Verordnung nennt nur keine Folge. |
| 16 | 3 | `@key` für `p3/abs2` entfernt (die Unterschrift bleibt `@nicht-modelliert`). Modultabelle nennt §§ 1 bis 7a und 10 (§§ 8, 9 nicht modelliert). |
| 17 | 3 | Teilweise: § 26 (Bestandsregistrierung) ergänzt. § 15 Abs 10 Sätze 1 und 2 (Berufsaufnahme ab vollständigem Antrag) und die Sechsmonatsregel stehen noch nicht unter „Nicht modelliert“; offen für die nächste Runde. |
