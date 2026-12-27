# Review: PThG 2024, Einwilligung, Verschwiegenheit, Strafen (27. 12. 2026)

Gegenstand: `PsychThG/{Einwilligung,Entbindung,Berufsstrafen}.lean`, `Fragen/PsychotherapiePatienten.lean`. Zuerst Gesetzestext, dann Modell.
Klassen: 1 falsches Ergebnis, 2 falsche Aussage im Text, 3 Lücke, 4 Prosa. Die Befunde 1 bis 3 und 8 sind mit Testwerten nachgerechnet.

1. **(1) Gerichtliche Ersetzung der Zustimmung wird ignoriert.** `beiFaehig`, `beiUnfaehig` (ohne Uneinigkeit) und `erwachsenReicht` (`.vertreter`,
   `.vertreterMitGericht`) geben „nein“, obwohl das Gericht entschieden hat (`gerichtDafuer`, `gericht`). § 181 Abs 1 ABGB: „Im Einzelfall kann das
   Gericht auch eine gesetzlich erforderliche Einwilligung oder Zustimmung ersetzen“; § 254 Abs 2 ABGB: „so kann das Gericht die Zustimmung des
   Vertreters ersetzen“. Beispiel: 9 Jahre, unfähig, Eltern verweigern, Gericht ersetzt: `some .nein`. Der Modulkopf nennt die Ersetzung ausdrücklich
   Eingabe. Vorschlag: eigene Eingabe „Zustimmung gerichtlich ersetzt“, die in diesen Zweigen „ja“ trägt, mit Beispielen.
2. **(1) Uneinigkeit hebt die Aufklärung auf.** `beiUnfaehig` gibt bei `uneinig` und `fall181` nicht `.ja` „offen“, auch wenn niemand aufgeklärt ist
   oder einwilligt. § 46 Abs 3: „setzt deren umfassende Aufklärung gemäß § 42 voraus“. Feststehend ist „nein“. Der Befund „`ohne_aufklaerung_nie` …
   Ausgenommen ist nur die Gefahr in Verzug“ ist damit falsch (der Satz verlangt `uneinig = false`). Vorschlag: ohne `elternGueltig` „nein“, außer das
   Gericht hat entschieden oder ersetzt; Befund anpassen.
3. **(1) Meldepflicht des § 17 vor dem 1. 10. 2026.** § 67 Abs 2 (`NOR40271125`): „Die §§ 9 bis 19 treten mit 1. Oktober 2026 in Kraft.“
   `strafrahmen .meldepflicht17` gibt für Tattage ab 1. 1. 2025 „offen“ (auch `muster`, 1. 3. 2026), obwohl es die Pflicht noch nicht gab.
   Vorschlag: vor dem 1. 10. 2026 `none`, Grenzbeispiele 30. 9. und 1. 10.; in den drei Köpfen den Satz zu § 17 Abs 3 mit diesem Datum versehen.
4. **(1) `offenbarenErlaubt` sagt „nein“, wo das Gesetz die Mitteilung verlangt oder offenlässt.** § 43 Abs 3 verpflichtet zur Auskunft an
   Kostenträger („diesen Auskunft zu erteilen“); `Einwilligung.auskunft` sagt „ja“, `Offenbarung` hat dafür (und für §§ 43 Abs 2, 44 Abs 2) keinen
   Grund. § 45 Abs 6 letzter Satz („kann … die Anzeige unterbleiben“): `Pflichten.anzeigepflicht` ist dort „nein“, mit `anzeige := .nein` folgt ein
   Verbot auch der freiwilligen Anzeige. Vorschlag: Felder für gesetzliche Auskunftspflicht und Anzeigebefugnis (mindestens `.offen`), sonst
   das „nein“ im Docstring und unter „Nicht modelliert“ auf die abgebildeten Gründe beschränken und hier `.offen` geben.
5. **(2, 3) Auskunft an die Vertretung: Materialien verkürzt, § 46 Abs 5 Satz 1 fehlt.** Die Spannung in `Entbindung.lean` zitiert ‚grundsätzlich alle
   Auskünfte‘, lässt aber den nächsten Satz weg: ‚Diese Auskunftspflicht ist allerdings insbesondere auf Art, Umfang und Entgelt, nicht aber auf
   Geheimnisse der Behandlung oder Betreuung, reduziert.‘ § 46 Abs 5 Satz 1 ordnet Verschwiegenheit auch gegenüber den Obsorgeberechtigten
   „hinsichtlich der … anvertrauten Geheimnisse“ an; er ist weder modelliert noch als nicht modelliert geführt, und `auskunft
   (.gesetzlicheVertretung .nein)` ist ein unbeschränktes „ja“. Vorschlag: Satz ergänzen; Eingabe „Geheimnis“ wie in `Pflichten.einsicht`.
6. **(2) Spannung zur Meldepflicht ist einseitig.** Dieselben Erläuterungen zu § 55 sagen auch, erfasst seien ‚den Bezeichnungsschutz,
   Meldepflichten sowie anderer Berufspflichten (Abs. 4)‘, und nennen beim Ausschluss keinen Paragraphen. Vorschlag: beide Sätze zitieren; dass § 47
   gemeint ist, als Lesart kennzeichnen. Das Ergebnis (`meldepflicht47`, Wortlaut) bleibt.
7. **(2) `aufnahmeDarfBleiben`:** Der Docstring fragt „Muss die Aufnahme … noch aufbewahrt werden?“. § 44 Abs 5 gibt nur eine Höchstdauer („längstens
   bis Ablauf“). Vorschlag: „Darf die Aufnahme noch aufbewahrt werden?“.
8. **(2) Mindeststrafe ohne § 20 VStG:** `betragImRahmen` gibt für 125 bis 249 Euro `some false`, `unter_250_nie` heißt „gilt für jede Tat“. § 20
   VStG: „so kann die Mindeststrafe bis zur Hälfte unterschritten werden“. § 55 Abs 5 weicht nur von §§ 10 und 13 ab. Der Kopf nennt § 20 als nicht
   modelliert, das Ergebnis trägt es nicht. Vorschlag: 125 bis 249 Euro `none`; Frage und Docstring „in der Regel mindestens“.
9. **(3) § 39 Abs 1 (Online-Psychotherapie)** verlangt Notwendigkeit und „im Einvernehmen mit Patientinnen bzw. Patienten“ samt Dokumentation
   (Abs 2). Nicht modelliert und nicht als solches geführt. Vorschlag: unter „Nicht modelliert“ mit Grund oder modellieren.
10. **(4)** `Empfaenger.kostentraeger` lässt die Voraussetzung des § 43 Abs 3 weg (Patientin will Leistungen in Anspruch nehmen). Das Feld
    `voraussetzungen250` nennt die Ablehnung nach § 250 Abs 2 ABGB nicht, die laut „Nicht modelliert“ darin enthalten ist.

Geprüft ohne Fund: 31. 12. 2024 / 1. 1. 2025; Alter 13/14 und 17/18; 30. 6. / 1. 7. 2035; 249/250 und 5 000/5 001 Euro (abgesehen von 8); eine gegen zwei
Vorstrafen; Gefahr in Verzug mit und ohne Entscheidungsfähigkeit; Tod der Patientin; § 22 VStG. Die Normzitate der Köpfe stimmen nach Augenschein.
Der Verweis in § 55 Abs 4 Z 2 auf „§ 17 Abs. 5“ ist bestätigt (Pflicht steht in Abs 4, Abs 5 ordnet die Streichung an; Regierungsvorlage ebenso).
Die Spannungen zu §§ 45 und 46 halten am Volltext der Erläuterungen.

Prüfblatt: § 5 und § 37 selbst gelesen, ‚no effect‘ trifft zu. § 39 trifft nicht zu (Befund 9; ‚adds nothing to consent‘ ist falsch).
Abfragen wiederholt: ‚PsychotherapieG §15‘ VwGH 1 Rechtssatz (2006/11/0170), ‚PsychotherapieG 2024 §46‘ Justiz 0; wie angegeben.

## Erledigung

Acht Befunde der Klassen 1 und 2 sind für ein Paket zu viele. Der schwächste Teil, das Modul zu den Strafrahmen
(`PsychThG/Berufsstrafen.lean`, samt der Frage zur unbefugten Berufsausübung), ist aus dem Paket genommen; die Befunde 3, 6 und 8
betreffen nur ihn. Für eine spätere Fassung gilt: § 17 erst ab 1. 10. 2026, § 20 VStG im Ergebnis tragen, beide Sätze der
Materialien zur Meldepflicht zitieren.

| Befund | Erledigung |
|---|---|
| 1 | Behoben: `Minderjaehrigenfall.gerichtErsetzt` und `Erwachsenenfall.ersetzt`, mit Beispielen; die Einwilligung der fähigen Person selbst bleibt nötig. |
| 2 | Behoben: `beiUnfaehig` gibt ohne aufgeklärte Einwilligung und ohne Gericht ‚nein‘; `ohne_aufklaerung_nie` ohne die Annahme der Einigkeit; Kopf und Frage angepasst. |
| 3 | Modul entfernt. In den Köpfen steht bei § 17 Abs 3 das Datum 1. Oktober 2026. |
| 4 | Behoben: `Offenbarung.auskunft` und `Offenbarung.anzeigeWahlweise`; die zweite ist als Lesart gekennzeichnet; ‚nein‘ ist auf die abgebildeten Gründe beschränkt. |
| 5 | Behoben: `Empfaenger.gesetzlicheVertretung` hat das Merkmal `geheimnis`, Satz `geheimnis_nie`; die Spannung zitiert auch den einschränkenden Satz. |
| 6 | Modul entfernt. |
| 7 | Behoben: Docstring von `aufnahmeDarfBleiben` fragt, ob aufbewahrt werden darf. |
| 8 | Modul entfernt. `PsychThG/Berechtigung.lean` (schon im Bestand, hier nicht geändert) rechnet die Mindeststrafe ebenfalls ohne § 20 VStG. |
| 9 | Unter ‚Nicht modelliert‘ in `PsychThG/Einwilligung.lean` mit Grund geführt; Prüfblatt berichtigt. |
| 10 | Behoben: Docstrings von `Empfaenger.kostentraeger` und `Erklaerung.voraussetzungen250`. |
